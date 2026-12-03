extends Area3D

signal refill_clicked(trough: Area3D)

@export var trough_title: String = "Máng ăn"
@export var holds_water: bool = false
@export_range(0.1, 20.0) var capacity: float = 8.0

@onready var _feed: MeshInstance3D = $Feed
@onready var _hint: Label3D = $Hint
@onready var _pour_sound: AudioStreamPlayer = $PourSound
@onready var _feed_base_y: float = _feed.position.y - (_feed.mesh as BoxMesh).size.y * 0.5
@onready var _feed_height: float = (_feed.mesh as BoxMesh).size.y
@onready var feeding_spot: Marker3D = $FeedingSpot

var food_amount: float = 0.0
var _feeding_pig: Node3D
var _is_eating: bool = false

func _ready() -> void:
	get_viewport().physics_object_picking = true
	_hint.global_position = global_position + Vector3.UP * 0.24
	_hint.global_basis = Basis.IDENTITY
	mouse_entered.connect(_hint.show)
	mouse_exited.connect(_hint.hide)
	if holds_water:
		var water_material := StandardMaterial3D.new()
		water_material.albedo_color = Color("#38aee0")
		_feed.material_override = water_material
		fill()
	_update_hint()

func _input_event(
	_camera: Camera3D, event: InputEvent, _position: Vector3, _normal: Vector3, _shape_idx: int
) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		refill_clicked.emit(self)

func complete_refill() -> void:
	if food_amount >= capacity:
		return
	if not holds_water and not _pour_sound.playing:
		_pour_sound.play()
	fill()

func fill() -> void:
	food_amount = capacity
	_update_feed()

func claim_feeding_spot(pig: Node3D) -> bool:
	if is_instance_valid(_feeding_pig) and _feeding_pig != pig:
		return false
	_feeding_pig = pig
	return true

func release_feeding_spot(pig: Node3D) -> void:
	if _feeding_pig == pig:
		_feeding_pig = null
		_is_eating = false
		_update_hint()

func consume(amount: float) -> float:
	var eaten := minf(food_amount, maxf(0.0, amount))
	_is_eating = eaten > 0.0
	food_amount -= eaten
	_update_feed()
	return eaten

func _update_feed() -> void:
	_feed.visible = food_amount > 0.0
	if _feed.visible:
		var fraction := food_amount / capacity
		_feed.scale.y = fraction
		_feed.position.y = _feed_base_y + _feed_height * fraction * 0.5
	_update_hint()

func _update_hint() -> void:
	var status := "Có cám" if food_amount > 0.0 else "Bấm để đổ cám"
	if food_amount > 0.0 and _is_eating and is_instance_valid(_feeding_pig):
		status = "Đang ăn"
	if holds_water:
		status = "Có nước" if food_amount > 0.0 else "Bấm để thêm nước"
		if food_amount > 0.0 and _is_eating and is_instance_valid(_feeding_pig):
			status = "Đang uống"
	var caption := "%s · %s" % [trough_title, status]
	if _hint.text != caption:
		_hint.text = caption
