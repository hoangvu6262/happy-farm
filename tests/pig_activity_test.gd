extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var pen := (load("res://scenes/world/pig_pen.tscn") as PackedScene).instantiate()
	root.add_child(pen)
	var pigs: Array[Node3D] = []
	var starts: Array[Vector3] = []
	for pig_name: String in ["Pig_father", "PigAdult", "PigYoung", "Piglet"]:
		var pig := pen.get_node(pig_name) as Node3D
		pigs.append(pig)
		starts.append(pig.position)
		var player := pig.get_node("AnimationPlayer") as AnimationPlayer
		if player.current_animation != &"idle":
			_fail("%s did not start idle" % pig_name)
			return
	await create_timer(4.0).timeout
	for i in pigs.size():
		var pig := pigs[i]
		if pig.position.distance_to(starts[i]) < 0.05:
			_fail("%s did not move" % pig.name)
			return
		if not is_equal_approx(pig.position.y, starts[i].y):
			_fail("%s changed ground height" % pig.name)
			return
	print("All four pigs started idle and moved along the ground.")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
