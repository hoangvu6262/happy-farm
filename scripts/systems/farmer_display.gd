extends Node3D

const TroughFeed = preload("res://scripts/systems/trough_feed.gd")
const FarmPaths = preload("res://scripts/systems/farm_paths.gd")
const WALK_SPEED: float = 1.05
const POUR_DELAY: float = 0.55

@export var yard_route: PackedVector3Array
@export var gate_path: NodePath
@export var farm_paths_path: NodePath

@onready var _player: AnimationPlayer = find_child("AnimationPlayer", true, false) as AnimationPlayer
@onready var _home: Vector3 = global_position
@onready var _home_yaw: float = rotation.y
@onready var _gate: Node3D = get_node_or_null(gate_path) as Node3D
@onready var _farm_paths: FarmPaths = get_node_or_null(farm_paths_path) as FarmPaths if not farm_paths_path.is_empty() else null
@onready var _sack: Node3D = get_node_or_null("CarriedFeed") as Node3D
@onready var _skeleton: Skeleton3D = find_child("Skeleton3D", true, false) as Skeleton3D

var _queue: Array[TroughFeed] = []
var _working: bool = false
var _clips: Dictionary = {}
var _wrist_index: int = -1

func _ready() -> void:
	set_process(false)
	if _skeleton != null:
		for i in _skeleton.get_bone_count():
			var bone := str(_skeleton.get_bone_name(i)).to_lower().replace(".", "_")
			if bone.ends_with("wrist_r"):
				_wrist_index = i
				break
	if _player != null:
		for clip in _player.get_animation_list():
			var clip_name := clip.to_lower().replace("|", "_").get_file()
			for action: String in ["idle", "walk", "interact"]:
				if clip_name == action or clip_name.ends_with("_" + action):
					_clips[action] = StringName(clip)
					if action != "interact":
						_player.get_animation(clip).loop_mode = Animation.LOOP_LINEAR
	_play("idle")

func _process(_delta: float) -> void:
	if _sack != null and _wrist_index >= 0:
		var wrist := _skeleton.get_bone_global_pose(_wrist_index).origin
		_sack.position = to_local(_skeleton.to_global(wrist)) + Vector3(0, -0.29, 0.14)

func queue_refill(target: Area3D) -> void:
	var trough := target as TroughFeed
	if trough == null:
		return
	_queue.push_back(trough)
	if not _working:
		_working = true
		call_deferred("_deliver_feed")

func _deliver_feed() -> void:
	while not _queue.is_empty():
		_set_carrying(true)
		var approach := _farm_paths.get_yard_approach(_home) if _farm_paths != null else PackedVector3Array()
		for point in approach:
			await _walk_to(point)
		await _turn_gate(true)
		for point in yard_route:
			await _walk_to(point)

		while not _queue.is_empty():
			var trough: TroughFeed = _queue.pop_front()
			if not is_instance_valid(trough):
				continue
			await _walk_to(trough.global_position + Vector3(0, 0, 0.32))
			_face(trough.global_position)
			_play("interact")
			if _sack != null:
				create_tween().tween_property(_sack, "rotation:x", 1.20, 0.38)
			await get_tree().create_timer(POUR_DELAY, false).timeout
			if is_instance_valid(trough):
				trough.complete_refill()
			if _sack != null:
				create_tween().tween_property(_sack, "rotation:x", 0.0, 0.30)
			await get_tree().create_timer(0.35, false).timeout

		_set_carrying(false)

		for i in range(yard_route.size() - 1, -1, -1):
			await _walk_to(yard_route[i])
		if not approach.is_empty():
			await _walk_to(approach[approach.size() - 1])
		await _turn_gate(false)
		for i in range(approach.size() - 2, -1, -1):
			await _walk_to(approach[i])
		await _walk_to(_home)
		rotation.y = _home_yaw
		_play("idle")
	_working = false

func _set_carrying(carrying: bool) -> void:
	if _sack == null:
		return
	_sack.visible = carrying
	_sack.rotation.x = 0.0
	set_process(carrying)

func _walk_to(point: Vector3) -> void:
	var destination := Vector3(point.x, global_position.y, point.z)
	var distance := global_position.distance_to(destination)
	if distance < 0.01:
		return
	_face(destination)
	_play("walk")
	var movement := create_tween()
	movement.tween_property(self, "global_position", destination, distance / WALK_SPEED)
	await movement.finished

func _turn_gate(open: bool) -> void:
	if not is_instance_valid(_gate):
		return
	_play("idle")
	var motion := create_tween()
	motion.tween_property(_gate, "rotation:y", PI * 0.5 if open else 0.0, 0.28)
	await motion.finished

func _face(point: Vector3) -> void:
	var direction := point - global_position
	rotation.y = atan2(direction.x, direction.z)

func _play(action: String) -> void:
	if _player == null:
		return
	var clip: StringName = _clips.get(action, _clips.get("idle", &""))
	if clip != &"":
		_player.play(clip, 0.12)
