extends Node3D

signal selected(pig: Node3D)
signal growth_completed
signal growth_stage_reached(pig: Node3D, previous_stage: GrowthStage, stage: GrowthStage)

const TroughFeed = preload("res://scripts/systems/trough_feed.gd")
const IDLE: StringName = &"idle"
const WALK: StringName = &"walk"
const LYING_POSE_SOURCE: StringName = &"Death"
const PLAY_PUSH: StringName = &"attack"
const PLAY_MIN_DISTANCE: float = 0.30
const PLAY_MAX_DISTANCE: float = 0.75
const PLAY_CONTACT_DISTANCE: float = 0.25
const PLAY_APPROACH_SPEED: float = 0.55
const PLAY_DURATION: float = 1.25
const TURN_SPEED: float = 7.0
const ANIMATION_BLEND: float = 0.15
const FOOD_PER_SECOND: float = 0.34
const HUNGER_RELIEF_PER_PORTION: float = 30.0
const HUNGER_GAIN_PER_SECOND: float = 0.35
const MAX_HUNGER: float = 100.0
const MIN_HUNGER_TO_START_EATING: float = 35.0
const THIRST_GAIN_PER_SECOND: float = 0.45
const MIN_THIRST_TO_DRINK: float = 35.0
const REST_START_ENERGY: float = 25.0
const REST_END_ENERGY: float = 65.0
const ENERGY_DRAIN: float = 1.0
const ENERGY_RECOVERY: float = 4.0
const HAPPINESS_CHANGE: float = 2.0
const NEWBORN_LENGTH_CM: float = 28.0
const JUVENILE_LENGTH_CM: float = 60.0
const ADULT_LENGTH_CM: float = 135.0
const NEWBORN_WEIGHT_KG: float = 1.5
const JUVENILE_WEIGHT_KG: float = 20.0
const ADULT_WEIGHT_KG: float = 110.0
const BREEDING_WEIGHT_THRESHOLD_KG: float = 100.0

enum FeedingState { NONE, APPROACH, EAT }
enum GrowthStage { PIGLET, JUVENILE, ADULT }
enum Sex { FEMALE, MALE }

@export var route: PackedVector3Array
@export var stop_durations: PackedFloat32Array
@export_range(0.1, 2.0) var walk_speed: float = 0.42
@export_range(0.0, 5.0) var start_delay: float = 0.5
@export var model_forward_offset_degrees: float = 0.0
@export var feeding_trough_path: NodePath
@export var water_trough_path: NodePath = NodePath("../WaterTrough/WaterInteraction")
@export var display_name: String = "Heo"
var animal_id: StringName
var mother_id: StringName
var father_id: StringName
@export var sex: Sex = Sex.FEMALE
var breeding_enabled: bool = false:
	set(enabled):
		breeding_enabled = enabled and growth_stage() == GrowthStage.ADULT
@export_range(0.0, 100.0, 1.0) var breeding_min_happiness: float = 70.0
@export_range(0.0, 60.0, 0.5) var breeding_cooldown_days: float = 6.0
@export_range(0.0, 3650.0, 0.1) var starting_age_days: float = 4.0
@export_range(1.0, 365.0, 0.1) var piglet_duration_days: float = 9.0
@export_range(1.0, 365.0, 0.1) var juvenile_duration_days: float = 20.0
@export_range(0.0, 100.0, 0.1) var adult_model_scale: float = 0.0
@export_range(0.05, 1.0, 0.05) var minimum_growth_rate: float = 0.25
@export var play_partner_path: NodePath

@onready var _animation_player: AnimationPlayer = get_node_or_null("AnimationPlayer") as AnimationPlayer
@onready var _starting_model_scale: Vector3 = scale
@onready var _trough: TroughFeed = get_node_or_null(feeding_trough_path) as TroughFeed if not feeding_trough_path.is_empty() else null
@onready var _water: TroughFeed = get_node_or_null(water_trough_path) as TroughFeed
@onready var _play_partner: Node3D = get_node_or_null(play_partner_path) as Node3D if not play_partner_path.is_empty() else null

@export_range(0.0, 100.0) var hunger: float = 65.0
var age_days: float = 0.0
var development_days: float = 0.0
var breeding_cooldown_remaining: float = 0.0
var litter_due_age: float = -1.0
var litter_sire: Node3D
var reserved_piglet_count: int = 0
@export_range(0.0, 100.0) var thirst: float = 25.0
@export_range(0.0, 100.0) var happiness: float = 60.0
var energy: float = 100.0
var _day_rest: bool = false
var _active_trough: TroughFeed
var _stop_index: int = 0
var _wait_remaining: float
var _walking: bool = false
var _feeding_state: FeedingState = FeedingState.NONE
var _play_cooldown: float = 8.0
var _play_remaining: float = 0.0
var _play_target: Node3D
var _play_destination: Vector3
var _selection_marker: Label3D
var _barn_route: PackedVector3Array
var _barn_stop: int
var _barn_departure: float
var _barn_walking: bool = false
var _night_rest: bool = false
var _growth_pulse: float = 1.0
var _growth_tween: Tween

func _ready() -> void:
	if animal_id.is_empty():
		animal_id = name
	age_days = maxf(0.0, starting_age_days)
	development_days = age_days
	_wait_remaining = start_delay
	_play_animation(IDLE)
	_create_selection_target()
	_update_visual_growth()
	set_physics_process(not route.is_empty() or _trough != null or _water != null)

func _physics_process(delta: float) -> void:
	if _active_trough != _water or _feeding_state != FeedingState.EAT:
		thirst = minf(100.0, thirst + THIRST_GAIN_PER_SECOND * delta)
	_update_wellbeing(delta)
	if _update_barn_route(delta):
		return
	if _update_play(delta):
		return

	if _active_trough != _trough or _feeding_state != FeedingState.EAT:
		hunger = minf(MAX_HUNGER, hunger + HUNGER_GAIN_PER_SECOND * delta)
	if is_instance_valid(_active_trough):
		var need := thirst if _active_trough.holds_water else hunger
		if need > 0.0 and _active_trough.food_amount > 0.0:
			_use_trough(delta)
			return
	if _feeding_state != FeedingState.NONE:
		_release_trough()
		_walking = false
		_wait_remaining = 0.6
		_play_animation(IDLE)
	if _try_trough(_water, thirst >= MIN_THIRST_TO_DRINK) or _try_trough(_trough, hunger >= MIN_HUNGER_TO_START_EATING):
		_day_rest = false
		_use_trough(delta)
		return
	if _day_rest or energy <= REST_START_ENERGY:
		if energy < REST_END_ENERGY:
			if not _day_rest:
				_day_rest = true
				_walking = false
				_show_lying_pose()
			return
		_day_rest = false
		_play_animation(IDLE)
	if _try_play(delta):
		return
	if route.is_empty():
		return
	if not _walking:
		_wait_remaining -= delta
		if _wait_remaining > 0.0:
			return
		_walking = true
		_play_animation(WALK)

	var destination := route[_stop_index]
	destination.y = position.y
	_face(destination, delta)
	position = position.move_toward(destination, walk_speed * delta)
	if position.is_equal_approx(destination):
		_wait_remaining = stop_durations[_stop_index] if _stop_index < stop_durations.size() else 1.0
		_stop_index = (_stop_index + 1) % route.size()
		_walking = false
		_play_animation(IDLE)

func _try_play(delta: float) -> bool:
	if not is_instance_valid(_play_partner):
		return false
	_play_cooldown -= delta
	if _play_cooldown > 0.0 or not can_play():
		return false
	_play_cooldown = 1.0
	var distance := position.distance_to(_play_partner.position)
	if distance < PLAY_MIN_DISTANCE or distance > PLAY_MAX_DISTANCE:
		return false
	if not _play_partner.call("can_play"):
		return false
	var midpoint := position.lerp(_play_partner.position, 0.5)
	var offset := (position - _play_partner.position).normalized() * PLAY_CONTACT_DISTANCE * 0.5
	_play_partner.call("start_play", self, midpoint - offset)
	start_play(_play_partner, midpoint + offset)
	_play_cooldown = randf_range(9.0, 15.0)
	return true

func can_play() -> bool:
	return happiness >= 40.0 and energy > REST_START_ENERGY and not _day_rest and not _night_rest and _barn_route.is_empty() and not is_instance_valid(_play_target) and _feeding_state == FeedingState.NONE

func set_barn_route(path: PackedVector3Array, delay: float, staying_inside: bool) -> void:
	var was_lying_down := _night_rest and _barn_route.is_empty()
	_day_rest = false
	_release_trough()
	_play_target = null
	_play_remaining = 0.0
	_walking = false
	_wait_remaining = 0.5
	_barn_route = path
	_barn_stop = 0
	_barn_departure = delay
	_barn_walking = false
	_night_rest = staying_inside
	if staying_inside or not was_lying_down:
		_play_animation(IDLE)
	set_physics_process(true)

func _update_barn_route(delta: float) -> bool:
	if _barn_route.is_empty():
		return _night_rest
	if _barn_departure > 0.0:
		_barn_departure -= delta
		return true
	if not _barn_walking:
		_barn_walking = true
		_play_animation(WALK)
	var destination := _barn_route[_barn_stop]
	destination.y = position.y
	_face(destination, delta)
	position = position.move_toward(destination, walk_speed * delta)
	if position.is_equal_approx(destination):
		_barn_stop += 1
		if _barn_stop == _barn_route.size():
			_barn_route.clear()
			_barn_walking = false
			if _night_rest:
				_show_lying_pose()
			else:
				_play_animation(IDLE)
	return true

func _show_lying_pose() -> void:
	if _animation_player == null or not _animation_player.has_animation(LYING_POSE_SOURCE):
		_play_animation(IDLE)
		return
	# The model has no sleep clip. Sample only the final, settled pose.
	var clip := _animation_player.get_animation(LYING_POSE_SOURCE)
	_animation_player.play(LYING_POSE_SOURCE, 0.0)
	_animation_player.seek(maxf(0.0, clip.length - 0.03), true)
	_animation_player.pause()

func start_play(partner: Node3D, destination: Vector3) -> void:
	_play_target = partner
	_play_destination = Vector3(destination.x, position.y, destination.z)
	_play_remaining = 0.0
	_walking = false
	_face(partner.position, 1.0)
	_play_animation(WALK)

func _update_play(delta: float) -> bool:
	if not is_instance_valid(_play_target):
		_play_remaining = 0.0
		return false
	_face(_play_target.position, delta)
	if _play_remaining <= 0.0:
		position = position.move_toward(_play_destination, PLAY_APPROACH_SPEED * delta)
		if position.is_equal_approx(_play_destination) and position.distance_to(_play_target.position) <= PLAY_CONTACT_DISTANCE + 0.015:
			_play_remaining = PLAY_DURATION
			_play_animation(PLAY_PUSH)
		return true
	_play_remaining -= delta
	if _play_remaining > 0.0:
		return true
	_play_target = null
	_wait_remaining = 0.7
	_play_animation(IDLE)
	return true

func order_care(drink: bool) -> String:
	if _night_rest or not _barn_route.is_empty() or is_instance_valid(_play_target):
		return "Heo đang bận"
	if (thirst if drink else hunger) < 1.0:
		return "Heo chưa khát" if drink else "Heo đã no"
	var trough := _water if drink else _trough
	if not is_instance_valid(trough) or trough.food_amount <= 0.0:
		return "Hãy châm nước trước" if drink else "Hãy nạp cám trước"
	if _active_trough != trough:
		if not trough.claim_feeding_spot(self):
			return "Máng đang có heo khác"
		_release_trough()
		_active_trough = trough
		_day_rest = false
		_use_trough(0.0)
	return ""

func _try_trough(trough: TroughFeed, needs_refill: bool) -> bool:
	if not needs_refill or not is_instance_valid(trough) or trough.food_amount <= 0.0 or not trough.claim_feeding_spot(self):
		return false
	_active_trough = trough
	return true

func _release_trough() -> void:
	if is_instance_valid(_active_trough):
		_active_trough.release_feeding_spot(self)
	_active_trough = null
	_feeding_state = FeedingState.NONE

func _use_trough(delta: float) -> void:
	var pen := get_parent() as Node3D
	var destination := pen.to_local(_active_trough.feeding_spot.global_position)
	destination.y = position.y
	if not position.is_equal_approx(destination):
		if _feeding_state != FeedingState.APPROACH:
			_feeding_state = FeedingState.APPROACH
			_play_animation(WALK)
		_face(destination, delta)
		position = position.move_toward(destination, walk_speed * delta)
		return
	if _feeding_state != FeedingState.EAT:
		_feeding_state = FeedingState.EAT
		_play_animation(IDLE)
	_face(pen.to_local(_active_trough.global_position), delta)
	var need := thirst if _active_trough.holds_water else hunger
	var portion := minf(FOOD_PER_SECOND * delta, need / HUNGER_RELIEF_PER_PORTION)
	var relief := _active_trough.consume(portion) * HUNGER_RELIEF_PER_PORTION
	if _active_trough.holds_water:
		thirst = maxf(0.0, thirst - relief)
	else:
		hunger = maxf(0.0, hunger - relief)

func _face(destination: Vector3, delta: float) -> void:
	var direction := destination - position
	if not is_zero_approx(direction.x) or not is_zero_approx(direction.z):
		var facing := atan2(direction.x, direction.z) + deg_to_rad(model_forward_offset_degrees)
		rotation.y = rotate_toward(rotation.y, facing, TURN_SPEED * delta)

func advance_age(days: float) -> void:
	if days <= 0.0:
		return
	age_days += days
	breeding_cooldown_remaining = maxf(0.0, breeding_cooldown_remaining - days)
	var adult_development := piglet_duration_days + juvenile_duration_days
	if development_days >= adult_development:
		return
	var previous_stage := growth_stage()
	development_days = minf(adult_development, development_days + days * growth_rate())
	_update_visual_growth()
	var current_stage := growth_stage()
	if current_stage != previous_stage:
		_celebrate_growth()
		growth_stage_reached.emit(self, previous_stage, current_stage)
	if development_days >= adult_development:
		growth_completed.emit()

func _celebrate_growth() -> void:
	if _growth_tween != null and _growth_tween.is_valid():
		_growth_tween.kill()
	_growth_tween = create_tween().set_trans(Tween.TRANS_SINE)
	_growth_tween.tween_method(_set_growth_pulse, _growth_pulse, 1.16, 0.28)
	_growth_tween.tween_method(_set_growth_pulse, 1.16, 1.0, 0.45)

func _set_growth_pulse(pulse: float) -> void:
	_growth_pulse = pulse
	_update_visual_growth()

func growth_rate() -> float:
	var nutrition := clampf(minf(fullness(), 100.0 - thirst) / 80.0, 0.0, 1.0)
	var comfort := clampf(happiness / 80.0, 0.0, 1.0)
	return lerpf(minimum_growth_rate, 1.0, nutrition * comfort)

func _update_visual_growth() -> void:
	var next_scale := _starting_model_scale
	if adult_model_scale > 0.0 and _starting_model_scale.x > 0.0:
		next_scale *= (adult_model_scale / _starting_model_scale.x) * (body_length_cm() / ADULT_LENGTH_CM)
	next_scale *= _growth_pulse
	if next_scale.is_equal_approx(scale):
		return
	# The selection area follows the same uniform growth as the model.
	scale = next_scale
	_selection_marker.pixel_size = 0.0025 / scale.x

func growth_stage() -> GrowthStage:
	if development_days < piglet_duration_days:
		return GrowthStage.PIGLET
	if development_days < piglet_duration_days + juvenile_duration_days:
		return GrowthStage.JUVENILE
	return GrowthStage.ADULT

func breeding_block_reason() -> String:
	if has_pending_litter():
		return "Đang có lứa heo con"
	if growth_stage() != GrowthStage.ADULT:
		return "Chưa trưởng thành"
	if weight_kg() <= BREEDING_WEIGHT_THRESHOLD_KG:
		return "Cần trên 100 kg"
	if not breeding_enabled:
		return "Đã tắt phối giống"
	if breeding_cooldown_remaining > 0.0:
		return "Đang hồi phục"
	if happiness < breeding_min_happiness:
		return "Hạnh phúc chưa đủ"
	return ""

func can_breed() -> bool:
	return breeding_block_reason().is_empty()

func start_breeding_cooldown() -> void:
	breeding_cooldown_remaining = breeding_cooldown_days

func has_pending_litter() -> bool:
	return litter_due_age >= 0.0

func litter_days_remaining() -> float:
	return maxf(0.0, litter_due_age - age_days)

func reserve_litter(sire: Node3D, duration_days: float, count: int) -> void:
	litter_sire = sire
	litter_due_age = age_days + duration_days
	reserved_piglet_count = count

func finish_litter() -> void:
	litter_due_age = -1.0
	litter_sire = null
	reserved_piglet_count = 0
	start_breeding_cooldown()

func growth_progress() -> float:
	return clampf(development_days / (piglet_duration_days + juvenile_duration_days), 0.0, 1.0)

func body_length_cm() -> float:
	return _growth_measurement(NEWBORN_LENGTH_CM, JUVENILE_LENGTH_CM, ADULT_LENGTH_CM)

func weight_kg() -> float:
	return _growth_measurement(NEWBORN_WEIGHT_KG, JUVENILE_WEIGHT_KG, ADULT_WEIGHT_KG)

func _growth_measurement(newborn: float, juvenile: float, adult: float) -> float:
	if development_days < piglet_duration_days:
		return lerpf(newborn, juvenile, clampf(development_days / piglet_duration_days, 0.0, 1.0))
	var progress := clampf((development_days - piglet_duration_days) / juvenile_duration_days, 0.0, 1.0)
	return lerpf(juvenile, adult, progress)

func days_until_next_stage() -> float:
	match growth_stage():
		GrowthStage.PIGLET:
			return (piglet_duration_days - development_days) / growth_rate()
		GrowthStage.JUVENILE:
			return (piglet_duration_days + juvenile_duration_days - development_days) / growth_rate()
	return 0.0

func fullness() -> float:
	return MAX_HUNGER - hunger

func _update_wellbeing(delta: float) -> void:
	var active := _walking or not _barn_route.is_empty() or is_instance_valid(_play_target) or _feeding_state == FeedingState.APPROACH
	var resting := _day_rest or (_night_rest and _barn_route.is_empty())
	var energy_rate := ENERGY_RECOVERY if resting else (-ENERGY_DRAIN if active else 0.5)
	energy = clampf(energy + energy_rate * delta, 0.0, 100.0)
	var comfort := fullness() * 0.40 + (100.0 - thirst) * 0.40 + energy * 0.20
	happiness = move_toward(happiness, comfort, HAPPINESS_CHANGE * delta)

func low_happiness_reason() -> String:
	if thirst >= hunger and thirst >= 100.0 - energy:
		return "Khát nước"
	return "Đói" if hunger >= 100.0 - energy else "Thiếu năng lượng"

func activity_text() -> String:
	if not _barn_route.is_empty():
		return "Về chuồng" if _night_rest else "Ra sân"
	if _night_rest:
		return "Nghỉ trong chuồng"
	if _day_rest:
		return "Đang nằm nghỉ"
	match _feeding_state:
		FeedingState.APPROACH:
			return "Đến máng nước" if _active_trough == _water else "Đến máng ăn"
		FeedingState.EAT:
			return "Đang uống" if _active_trough == _water else "Đang ăn"
	if is_instance_valid(_play_target):
		return "Đang chơi"
	return "Đi dạo" if _walking else "Đang nghỉ"

func set_selected(is_selected: bool) -> void:
	_selection_marker.visible = is_selected

func _create_selection_target() -> void:
	get_viewport().physics_object_picking = true
	var area := Area3D.new()
	area.collision_mask = 0
	area.monitoring = false
	area.monitorable = false
	var hitbox := CollisionShape3D.new()
	var bounds := BoxShape3D.new()
	bounds.size = Vector3(0.019, 0.017, 0.026)
	hitbox.shape = bounds
	hitbox.position.y = 0.0085
	area.add_child(hitbox)
	add_child(area)
	area.input_event.connect(_select_on_click)

	_selection_marker = Label3D.new()
	_selection_marker.text = "▼"
	_selection_marker.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_selection_marker.fixed_size = true
	_selection_marker.font_size = 18
	_selection_marker.pixel_size = 0.0025 / absf(scale.x)
	_selection_marker.modulate = Color(1.0, 0.82, 0.35)
	_selection_marker.position.y = 0.024
	_selection_marker.hide()
	add_child(_selection_marker)

func _select_on_click(_camera: Node, event: InputEvent, _point: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		selected.emit(self)

func _play_animation(clip: StringName) -> void:
	if _animation_player == null:
		return
	if not _animation_player.has_animation(clip):
		clip = IDLE
	if _animation_player.has_animation(clip):
		_animation_player.play(clip, ANIMATION_BLEND)
