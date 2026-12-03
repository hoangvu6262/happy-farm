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
	var piglet := pen.get_node("Piglet") as Node3D
	var young_scale := piglet.scale
	var adult_scale := pig.scale
	var ground_height := piglet.position.y
	var selection_area: Area3D
	for child in piglet.get_children():
		if child is Area3D:
			selection_area = child
			break
	if selection_area == null:
		_fail("The piglet has no clickable area.")
		return
	var young_pick_scale := selection_area.global_basis.get_scale()
	var day_seconds: float = clock.get("day_length_seconds")
	var initial_age: float = piglet.get("age_days")
	var adult_age: float = pig.get("age_days")
	piglet.set("piglet_duration_days", initial_age + 0.5)
	piglet.set("juvenile_duration_days", 1.0)
	piglet.emit_signal("selected", piglet)
	var growth_label := pen.get_node("FeedingHud/Card/Growth") as Label
	if not growth_label.text.contains("Nuôi ") or not growth_label.text.contains("Còn 12 giờ"):
		_fail("The selected piglet did not show time raised and time to its next stage.")
		return
	if int(piglet.call("growth_stage")) != 0 or int(pig.call("growth_stage")) != 2:
		_fail("The piglet and adult did not have distinct starting stages.")
		return
	clock.call("advance_time", -day_seconds)
	if float(piglet.get("age_days")) != initial_age:
		_fail("Negative time reversed the piglet's age.")
		return
	clock.call("advance_time", day_seconds * 0.5)
	if int(piglet.call("growth_stage")) != 1 or not is_equal_approx(float(pig.get("age_days")), adult_age + 0.5):
		_fail("Age did not follow the farm clock or respect the configured stage boundary.")
		return
	if piglet.scale.x <= young_scale.x or selection_area.global_basis.get_scale().x <= young_pick_scale.x or not is_equal_approx(piglet.position.y, ground_height):
		_fail("Growth did not enlarge the pig and its clickable area at the same ground height.")
		return
	clock.call("advance_time", day_seconds * 2.0)
	if int(piglet.call("growth_stage")) != 2 or float(piglet.call("growth_progress")) != 1.0:
		_fail("Stage or growth progress was invalid after adulthood.")
		return
	piglet.emit_signal("selected", piglet)
	if not growth_label.text.contains("Đã lớn"):
		_fail("The adult card still showed a growth countdown.")
		return
	var grown_scale := piglet.scale
	clock.call("advance_time", day_seconds)
	if not is_equal_approx(grown_scale.x, float(piglet.get("adult_model_scale"))) or not piglet.scale.is_equal_approx(grown_scale) or not pig.scale.is_equal_approx(adult_scale):
		_fail("Adult pigs did not hold their configured final size.")
		return
	print("Day/night routes, individual age, visual growth and stable adult sizes verified.")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
