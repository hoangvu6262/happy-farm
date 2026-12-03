extends Node

signal pig_added(pig: Node3D)

const PigActivity = preload("res://scripts/animals/pig_activity.gd")
const SUN_ICON = preload("res://assets/ui/icons/sun.png")
const MOON_ICON = preload("res://assets/ui/icons/moon.png")
const MINUTES_PER_DAY: float = 1440.0
const TICK_SECONDS: float = 0.2
const DAWN_HOUR: float = 6.0
const NIGHT_HOUR: float = 19.0
const NIGHT_LIGHT_COLOR: Color = Color(0.56, 0.67, 1.0)
const NIGHT_AMBIENT_COLOR: Color = Color(0.48, 0.59, 0.9)
const STAGGER_SECONDS: float = 0.65

@export_range(0.0, 23.99) var start_hour: float = 8.0
@export_range(30.0, 1200.0) var day_length_seconds: float = 180.0
@export var barn_entry: PackedVector3Array
@export var resting_spots: PackedVector3Array
@export_range(2, 100) var enclosure_capacity: int = 20
@export_range(0.1, 60.0, 0.1) var gestation_days: float = 12.0
@export_range(1, 10) var piglets_per_litter: int = 4
@export var newborn_model: PackedScene
@export var newborn_spawn_points: PackedVector3Array

@onready var _sun: DirectionalLight3D = $"../DirectionalLight3D"
@onready var _environment: Environment = $"../WorldEnvironment".environment
@onready var _lantern: OmniLight3D = $"../BarnLight"
@onready var _time_label: Label = $"../FeedingHud/Clock/Card/Row/Time"
@onready var _phase_icon: TextureRect = $"../FeedingHud/Clock/Card/Row/PhaseIcon"
@onready var _skip_button: Button = $"../FeedingHud/Clock/Card/Row/SkipNight"
@onready var _day_sun_energy: float = _sun.light_energy
@onready var _day_sun_color: Color = _sun.light_color
@onready var _day_ambient_energy: float = _environment.ambient_light_energy
@onready var _day_ambient_color: Color = _environment.ambient_light_color

var _pigs: Array[PigActivity] = []
var _elapsed_minutes: float
var _is_night: bool = false
var _next_newborn_number: int = 1

func _ready() -> void:
	_skip_button.pressed.connect(skip_night)
	for child in get_parent().get_children():
		var pig := child as PigActivity
		if pig != null:
			_pigs.append(pig)
	_elapsed_minutes = start_hour * 60.0
	_update_time()
	var tick := Timer.new()
	tick.wait_time = TICK_SECONDS
	add_child(tick)
	tick.timeout.connect(advance_time.bind(TICK_SECONDS))
	tick.start()

func advance_time(real_seconds: float) -> void:
	var days := maxf(real_seconds, 0.0) / day_length_seconds
	_advance_to(_elapsed_minutes + days * MINUTES_PER_DAY)

func skip_night() -> void:
	if not _is_night:
		return
	var dawn := floorf(_elapsed_minutes / MINUTES_PER_DAY) * MINUTES_PER_DAY + DAWN_HOUR * 60.0
	if dawn <= _elapsed_minutes:
		dawn += MINUTES_PER_DAY
	_advance_to(dawn)

func request_breeding(first: PigActivity, second: PigActivity) -> String:
	if not is_instance_valid(first) or not is_instance_valid(second) or first == second:
		return "Chọn hai con heo khác nhau."
	if not _pigs.has(first) or not _pigs.has(second) or first.sex == second.sex:
		return "Cần một heo đực và một heo cái trong trại."
	for pig: PigActivity in [first, second]:
		var reason := pig.breeding_block_reason()
		if not reason.is_empty():
			return "%s: %s." % [pig.display_name, reason]
	var occupied := 0
	for pig in _pigs:
		if is_instance_valid(pig):
			occupied += 1 + pig.reserved_piglet_count
	if occupied + piglets_per_litter > enclosure_capacity:
		return "Chuồng không đủ chỗ cho lứa heo con."
	var sow := first if first.sex == PigActivity.Sex.FEMALE else second
	var sire := second if sow == first else first
	sow.reserve_litter(sire, gestation_days, piglets_per_litter)
	sire.start_breeding_cooldown()
	return ""

func _advance_to(minutes: float) -> void:
	var days := (minutes - _elapsed_minutes) / MINUTES_PER_DAY
	_elapsed_minutes = minutes
	for pig in _pigs:
		if is_instance_valid(pig):
			pig.advance_age(days)
	_update_time()
	_spawn_due_litters()

func _spawn_due_litters() -> void:
	if newborn_model == null or newborn_spawn_points.is_empty():
		return
	for sow in _pigs.duplicate():
		if not is_instance_valid(sow) or not sow.has_pending_litter() or sow.litter_days_remaining() > 0.000001:
			continue
		var spots := _available_newborn_spots(sow.reserved_piglet_count)
		if spots.size() < sow.reserved_piglet_count:
			continue
		for spot in spots:
			_spawn_piglet(sow, spot)
		sow.finish_litter()

func _available_newborn_spots(count: int) -> PackedVector3Array:
	var spots := PackedVector3Array()
	for spot in newborn_spawn_points:
		var occupied := false
		for pig in _pigs:
			if is_instance_valid(pig) and Vector2(pig.position.x, pig.position.z).distance_to(Vector2(spot.x, spot.z)) < 0.22:
				occupied = true
				break
		if not occupied:
			spots.append(spot)
			if spots.size() >= count:
				break
	return spots

func _spawn_piglet(sow: PigActivity, spot: Vector3) -> void:
	var piglet := newborn_model.instantiate() as Node3D
	piglet.set_script(PigActivity)
	var newborn := piglet as PigActivity
	newborn.name = "Newborn_%d" % _next_newborn_number
	newborn.display_name = "Heo sơ sinh %d" % _next_newborn_number
	_next_newborn_number += 1
	newborn.mother_id = sow.animal_id
	var sire := sow.litter_sire as PigActivity
	if is_instance_valid(sire):
		newborn.father_id = sire.animal_id
	newborn.sex = PigActivity.Sex.MALE if _next_newborn_number % 2 == 0 else PigActivity.Sex.FEMALE
	newborn.starting_age_days = 0.0
	newborn.adult_model_scale = 17.0
	newborn.position = spot
	newborn.route = PackedVector3Array([spot, spot + Vector3(-0.32, 0.0, -0.18)])
	newborn.walk_speed = 0.3
	newborn.feeding_trough_path = NodePath("../Trough03/FeedInteraction")
	newborn.water_trough_path = NodePath("../PigletWaterTrough/WaterInteraction")
	get_parent().add_child(newborn)
	_pigs.append(newborn)
	pig_added.emit(newborn)

func _update_time() -> void:
	var day := floori(_elapsed_minutes / MINUTES_PER_DAY) + 1
	var minutes := fposmod(_elapsed_minutes, MINUTES_PER_DAY)
	var hour := minutes / 60.0
	var night := hour < DAWN_HOUR or hour >= NIGHT_HOUR
	_skip_button.disabled = not night
	var icon: Texture2D = MOON_ICON if night else SUN_ICON
	if _phase_icon.texture != icon:
		_phase_icon.texture = icon
	if night != _is_night:
		_is_night = night
		_dispatch_pigs()

	var phase := "Ngày"
	if night:
		phase = "Đêm"
	elif hour < 9.0:
		phase = "Sáng"
	elif hour >= 17.0:
		phase = "Chiều"
	var caption := "Ngày %d · %02d:%02d · %s" % [day, floori(hour), floori(minutes) % 60, phase]
	if _time_label.text != caption:
		_time_label.text = caption

	var daylight := smoothstep(5.5, 7.5, hour) * (1.0 - smoothstep(17.0, 20.0, hour))
	_sun.light_energy = lerpf(0.14, _day_sun_energy, daylight)
	_sun.light_color = NIGHT_LIGHT_COLOR.lerp(_day_sun_color, daylight)
	_environment.ambient_light_energy = lerpf(0.26, _day_ambient_energy, daylight)
	_environment.ambient_light_color = NIGHT_AMBIENT_COLOR.lerp(_day_ambient_color, daylight)
	_lantern.light_energy = (1.0 - daylight) * 0.65

func _dispatch_pigs() -> void:
	if barn_entry.is_empty() or resting_spots.is_empty():
		return
	for i in mini(_pigs.size(), resting_spots.size()):
		var path := barn_entry.duplicate()
		if _is_night:
			path.append(resting_spots[i])
		else:
			path.reverse()
		_pigs[i].set_barn_route(path, float(i) * STAGGER_SECONDS, _is_night)
