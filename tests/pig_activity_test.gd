extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var pen := (load("res://scenes/world/pig_pen.tscn") as PackedScene).instantiate()
	root.add_child(pen)
	if not _camera_covers_ground(pen):
		_fail("Camera rotation exposes the background at a viewport corner.")
		return
	var hud := pen.get_node("FeedingHud")
	(hud.get_node("HerdButton") as Button).pressed.emit()
	var herd := hud.get_node("HerdPanel/Content/Pigs") as Tree
	var rows := herd.get_root().get_children()
	var pig_count := 0
	for child in pen.get_children():
		if child.has_signal("selected"):
			pig_count += 1
	if rows.size() != pig_count or not herd.is_visible_in_tree():
		_fail("The herd panel did not list every pig.")
		return
	if rows[0].get_text(3) != "100%" or rows[-1].get_text(3) != "13%" or rows[0].get_icon(4) == null or rows[0].get_icon(5) == null or rows[0].get_icon(6) == null:
		_fail("The herd panel did not show growth progress and the three care icons.")
		return
	rows[0].select(0)
	herd.item_selected.emit()
	if herd.is_visible_in_tree() or not (hud.get_node("Card") as Panel).visible:
		_fail("Selecting a herd row did not open the pig card.")
		return
	var first_pig := pen.get_node("Pig_father")
	var other_pig := pen.get_node("PigAdult")
	var other_name: String = other_pig.get("display_name")
	first_pig.emit_signal("selected", first_pig)
	var breeding_toggle := hud.get_node("Card/BreedingToggle") as CheckButton
	var breeding_status := hud.get_node("Card/BreedingStatus") as Label
	await process_frame
	var card := hud.get_node("Card") as Panel
	var care_actions := card.get_node("CareActions") as HBoxContainer
	var care_rect := care_actions.get_global_rect()
	var status_rect := breeding_status.get_global_rect()
	var toggle_rect := breeding_toggle.get_global_rect()
	if care_rect.end.y >= status_rect.position.y or status_rect.end.y >= toggle_rect.position.y or not card.get_global_rect().encloses(toggle_rect):
		_fail("The care actions and breeding rows overlap or extend outside the pig card.")
		return
	if first_pig.call("can_breed") or not breeding_status.text.begins_with("Đực"):
		_fail("The boar did not show its sex or was eligible while breeding was disabled.")
		return
	breeding_toggle.button_pressed = true
	first_pig.set("happiness", 69.0)
	if first_pig.call("can_breed"):
		_fail("A pig below the happiness threshold was eligible.")
		return
	first_pig.set("happiness", 70.0)
	if not first_pig.call("can_breed"):
		_fail("An enabled, happy adult was not eligible.")
		return
	first_pig.call("start_breeding_cooldown")
	first_pig.call("advance_age", 5.5)
	if first_pig.call("can_breed"):
		_fail("A pig was eligible before its cooldown elapsed.")
		return
	first_pig.call("advance_age", 0.5)
	if not first_pig.call("can_breed"):
		_fail("Eligibility did not return when the cooldown elapsed.")
		return
	breeding_toggle.button_pressed = false
	var young_pig := pen.get_node("Piglet")
	young_pig.set("breeding_enabled", true)
	young_pig.set("happiness", 100.0)
	young_pig.emit_signal("selected", young_pig)
	if young_pig.get("breeding_enabled") or young_pig.call("can_breed") or not breeding_toggle.disabled:
		_fail("A piglet was eligible for breeding.")
		return
	assert(float(first_pig.call("weight_kg")) > 100.0)
	young_pig.set("breeding_enabled", false)
	first_pig.emit_signal("selected", first_pig)
	var name_field := hud.get_node_or_null("Card/Heading") as LineEdit
	if name_field == null or name_field.text != first_pig.get("display_name"):
		_fail("Selecting a pig did not open its editable name.")
		return
	name_field.text_submitted.emit("  Bông  ")
	name_field.text_submitted.emit("   ")
	if first_pig.get("display_name") != "Bông" or name_field.text != "Bông":
		_fail("Renaming did not trim the name or reject a blank value.")
		return
	other_pig.emit_signal("selected", other_pig)
	if name_field.text != other_name:
		_fail("Switching selection did not show the other pig's name.")
		return
	(hud.get_node("Card/Close") as Button).pressed.emit()
	if (hud.get_node("Card") as Panel).visible:
		_fail("Closing the card did not clear the selection.")
		return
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
	pen.get_node("WaterTrough/WaterInteraction").call("consume", 100.0)
	first_pig.set("hunger", 100.0)
	first_pig.set("thirst", 100.0)
	first_pig.set("energy", 10.0)
	first_pig.set("happiness", 50.0)
	first_pig.call("_physics_process", 0.1)
	if first_pig.call("activity_text") != "Đang nằm nghỉ":
		_fail("A tired pig did not stop to rest.")
		return
	var tired_energy: float = first_pig.get("energy")
	first_pig.call("_update_wellbeing", 2.0)
	if float(first_pig.get("energy")) <= tired_energy or float(first_pig.get("happiness")) >= 50.0:
		_fail("Rest did not restore energy or unmet needs did not lower happiness.")
		return
	var low_happiness: float = first_pig.get("happiness")
	first_pig.set("hunger", 0.0)
	first_pig.set("thirst", 0.0)
	first_pig.call("_update_wellbeing", 60.0)
	first_pig.call("_physics_process", 0.1)
	if float(first_pig.get("happiness")) <= low_happiness or float(first_pig.get("energy")) > 100.0 or first_pig.call("activity_text") == "Đang nằm nghỉ":
		_fail("Care did not restore happiness or the rested pig did not resume activity.")
		return
	first_pig.set("hunger", 15.0)
	first_pig.set("thirst", 15.0)
	if first_pig.call("order_care", false) != "Hãy nạp cám trước" or first_pig.call("order_care", true) != "Hãy châm nước trước":
		_fail("A care order did not report its empty trough.")
		return
	var menu := hud.get_node("FarmMenu") as Control
	var escape := InputEventKey.new()
	escape.keycode = KEY_ESCAPE
	escape.pressed = true
	menu.call("_unhandled_key_input", escape)
	if not paused or not menu.visible:
		_fail("Escape did not open the pause menu and stop the simulation.")
		return
	var paused_thirst: float = first_pig.get("thirst")
	var paused_age: float = first_pig.get("age_days")
	var paused_position: Vector3 = (first_pig as Node3D).position
	await create_timer(0.5, true).timeout
	if float(first_pig.get("thirst")) != paused_thirst or float(first_pig.get("age_days")) != paused_age or (first_pig as Node3D).position != paused_position:
		_fail("The pig continued to simulate while the game was paused.")
		return
	(menu.get_node("Center/PausePanel/Padding/Items/Resume") as Button).pressed.emit()
	await create_timer(0.5).timeout
	if paused or menu.visible or float(first_pig.get("thirst")) <= paused_thirst or float(first_pig.get("age_days")) <= paused_age:
		_fail("Resume did not restart the simulation.")
		return
	var demo := pen.get_node("Piglet02") as Node3D
	var notice := hud.get_node("GrowthNotice") as PanelContainer
	var detail := notice.get_node("Message/Details") as Label
	var transition := notice.get_node("Message/Transition") as Label
	var preview := notice.get_node("Message/Preview/Viewport/Pig") as Node3D
	demo.set("hunger", 0.0)
	demo.set("thirst", 0.0)
	demo.set("happiness", 100.0)
	if float(demo.call("days_until_next_stage")) > 1.0 or int(demo.call("growth_stage")) != 0:
		_fail("The demo piglet was not set up one day away from passing the stage.")
		return
	demo.call("advance_age", 1.0)
	if not notice.visible or detail.text != "Heo con 2" or transition.text != "Heo con  →  Heo tơ":
		_fail("The demo piglet did not show a named growth notification.")
		return
	var preview_start := preview.scale.x
	await create_timer(0.25).timeout
	if float(demo.get("_growth_pulse")) <= 1.0:
		_fail("The demo piglet did not play its growth animation.")
		return
	if preview.scale.x <= preview_start:
		_fail("The preview pig did not animate inside the notification.")
		return
	await create_timer(0.6).timeout
	if not is_equal_approx(float(demo.get("_growth_pulse")), 1.0):
		_fail("The growth animation did not settle back to normal size.")
		return
	var close_notice := notice.get_node("Message/Header/Close") as Button
	close_notice.pressed.emit()
	if notice.visible:
		_fail("Closing the growth notification did not hide it.")
		return
	demo.emit_signal("growth_stage_reached", demo, 0, 1)
	await process_frame
	var view_center := root.get_visible_rect().get_center()
	if notice.get_global_rect().get_center().distance_to(view_center) > 2.0:
		_fail("The growth notification was not centered.")
		return
	await create_timer(10.1, true, false, true).timeout
	if notice.visible:
		_fail("The growth notification did not close after ten seconds.")
		return
	print("Pig selection, care, pause/resume and growth celebration verified.")
	quit()

func _camera_covers_ground(pen: Node) -> bool:
	var camera := pen.get_node("Camera3D") as Camera3D
	var ground := pen.get_node("MeshInstance3D") as MeshInstance3D
	var half_ground := (ground.mesh as PlaneMesh).size * 0.5
	var floor_plane := Plane(Vector3.UP, ground.global_position.y)
	var original_transform := camera.transform
	var original_size := camera.size
	var viewport_size := root.size
	root.size = Vector2i(1280, 720)
	camera.size = 8.0
	camera.set("_pan_offset", Vector3(3.0, 0.0, 3.0))
	camera.call("_orbit", 0.0, PI)
	var covered := true
	for turn in range(16):
		camera.call("_orbit", TAU / 16.0, 0.0)
		var screen_size := camera.get_viewport().get_visible_rect().size
		for corner in [Vector2.ZERO, Vector2(screen_size.x, 0), Vector2(0, screen_size.y), screen_size]:
			var hit: Variant = floor_plane.intersects_ray(camera.project_ray_origin(corner), camera.project_ray_normal(corner))
			if hit == null:
				covered = false
				continue
			var local_hit := ground.to_local(hit)
			if absf(local_hit.x) > half_ground.x or absf(local_hit.z) > half_ground.y:
				covered = false
	camera.set("_pan_offset", Vector3.ZERO)
	camera.transform = original_transform
	camera.size = original_size
	root.size = viewport_size
	return covered

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
