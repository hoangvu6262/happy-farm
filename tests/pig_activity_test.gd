extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var pen := (load("res://scenes/world/pig_pen.tscn") as PackedScene).instantiate()
	root.add_child(pen)
	var hud := pen.get_node("FeedingHud")
	var first_pig := pen.get_node("Pig_father")
	var other_pig := pen.get_node("PigAdult")
	var other_name: String = other_pig.get("display_name")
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
	print("Pig selection, movement, care and rest verified.")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
