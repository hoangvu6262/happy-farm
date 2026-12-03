extends Camera3D

const PAN_SPEED: float = 2.6
const PAN_LIMIT: float = 3.0
const ZOOM_FACTOR: float = 1.15
const MIN_SIZE: float = 1.6
const MAX_SIZE: float = 8.0
const ORBIT_SENSITIVITY: float = 0.006
const KEYBOARD_ORBIT_SPEED: float = 1.5
const MIN_PITCH: float = -PI * 75.0 / 180.0
const MAX_PITCH: float = -PI * 20.0 / 180.0

@export var focus_height: float = 0.2

@onready var _home_transform: Transform3D = transform
@onready var _home_size: float = size
@onready var _orbit_distance: float = maxf(0.1, (position.y - focus_height) / maxf(transform.basis.z.y, 0.01))
@onready var _home_focus: Vector3 = position - transform.basis.z * _orbit_distance

var _pan_offset: Vector3 = Vector3.ZERO

func _process(delta: float) -> void:
	if get_viewport().gui_get_focus_owner() is LineEdit:
		return
	var orbit_axis := float(Input.is_physical_key_pressed(KEY_Q)) - float(Input.is_physical_key_pressed(KEY_E))
	if orbit_axis != 0.0:
		_orbit(orbit_axis * KEYBOARD_ORBIT_SPEED * delta, 0.0)
	var horizontal := _axis(KEY_D, KEY_RIGHT) - _axis(KEY_A, KEY_LEFT)
	var vertical := _axis(KEY_W, KEY_UP) - _axis(KEY_S, KEY_DOWN)
	if horizontal == 0.0 and vertical == 0.0:
		return
	var right := transform.basis.x
	var forward := -transform.basis.z
	right.y = 0.0
	forward.y = 0.0
	var motion := (right.normalized() * horizontal + forward.normalized() * vertical).normalized()
	_pan_offset += motion * PAN_SPEED * delta
	_pan_offset.x = clampf(_pan_offset.x, -PAN_LIMIT, PAN_LIMIT)
	_pan_offset.z = clampf(_pan_offset.z, -PAN_LIMIT, PAN_LIMIT)
	_update_orbit_position()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and (
		(event.button_mask & MOUSE_BUTTON_MASK_RIGHT) != 0 or Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT)
	):
		_orbit(-event.relative.x * ORBIT_SENSITIVITY, -event.relative.y * ORBIT_SENSITIVITY)
		get_viewport().set_input_as_handled()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		match event.button_index:
			MOUSE_BUTTON_WHEEL_UP:
				size = clampf(size / ZOOM_FACTOR, MIN_SIZE, MAX_SIZE)
			MOUSE_BUTTON_WHEEL_DOWN:
				size = clampf(size * ZOOM_FACTOR, MIN_SIZE, MAX_SIZE)
	elif event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_HOME:
		_pan_offset = Vector3.ZERO
		transform = _home_transform
		size = _home_size

func _orbit(yaw_delta: float, pitch_delta: float) -> void:
	rotation.y = wrapf(rotation.y + yaw_delta, -PI, PI)
	rotation.x = clampf(rotation.x + pitch_delta, MIN_PITCH, MAX_PITCH)
	_update_orbit_position()

func _update_orbit_position() -> void:
	position = _home_focus + _pan_offset + transform.basis.z * _orbit_distance

func _axis(letter: Key, arrow: Key) -> float:
	return float(Input.is_physical_key_pressed(letter) or Input.is_physical_key_pressed(arrow))
