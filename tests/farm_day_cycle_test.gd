extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var pen := (load("res://scenes/world/pig_pen.tscn") as PackedScene).instantiate()
	root.add_child(pen)
	var clock := pen.get_node("FarmClock")
	var pig := pen.get_node("Pig_father") as Node3D
	var label := pen.get_node("FeedingHud/Clock/Card/Row/Time") as Label
	var initial_position := pig.position
	clock.call("advance_time", 83.0)
	if not label.text.contains("Đêm") or pig.call("activity_text") != "Về chuồng":
		_fail("Dusk did not send the pig to the barn.")
		return
	await create_timer(10.0).timeout
	if pig.position.x >= 0.0 or pig.position.z >= -0.3 or pig.call("activity_text") != "Nghỉ trong chuồng":
		_fail("The pig did not reach its resting spot inside the barn.")
		return
	var player := pig.get_node("AnimationPlayer") as AnimationPlayer
	if player.assigned_animation != &"Death" or player.is_playing():
		_fail("The pig did not hold the lying pose.")
		return
	clock.call("advance_time", 76.0)
	if not label.text.contains("Ngày 2") or pig.call("activity_text") != "Ra sân":
		_fail("Dawn did not send the pig back outside.")
		return
	await create_timer(10.0).timeout
	if pig.position.z <= 0.0 or pig.position.distance_to(initial_position) > 2.0:
		_fail("The pig did not return to the pen.")
		return
	if player.assigned_animation == &"Death":
		_fail("The pig kept the lying pose after leaving the barn.")
		return
	print("Clock advanced from day to night and pigs returned to the yard at dawn.")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
