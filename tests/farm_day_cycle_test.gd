extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var pen := (load("res://scenes/world/pig_pen.tscn") as PackedScene).instantiate()
	root.add_child(pen)
	var clock := pen.get_node("FarmClock")
	var pig := pen.get_node("Pig_father") as Node3D
	var label := pen.get_node("FeedingHud/Clock/Card/Row/Time") as Label
	var skip := pen.get_node("FeedingHud/Clock/Card/Row/SkipNight") as Button
	var daytime := label.text
	skip.pressed.emit()
	if not skip.disabled or label.text != daytime:
		_fail("Skip changed the clock during daytime.")
		return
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
	if skip.disabled:
		_fail("Skip was not available at night.")
		return
	skip.pressed.emit()
	if not label.text.contains("Ngày 2 · 06:00") or not skip.disabled or pig.call("activity_text") != "Ra sân":
		_fail("Skipping did not advance directly to dawn and send the pig back outside.")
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
	var other_piglet := pen.get_node("Piglet03")
	piglet.set("hunger", 0.0)
	piglet.set("thirst", 0.0)
	piglet.set("happiness", 100.0)
	other_piglet.set("hunger", 100.0)
	other_piglet.set("thirst", 100.0)
	other_piglet.set("happiness", 0.0)
	var well_cared_before: float = piglet.get("development_days")
	var poorly_cared_before: float = other_piglet.get("development_days")
	clock.call("advance_time", day_seconds)
	var well_cared_gain := float(piglet.get("development_days")) - well_cared_before
	var poorly_cared_gain := float(other_piglet.get("development_days")) - poorly_cared_before
	if not is_equal_approx(well_cared_gain, 1.0) or not is_equal_approx(poorly_cared_gain, 0.25) or not is_equal_approx(float(piglet.get("age_days")), float(other_piglet.get("age_days"))):
		_fail("Care did not change development independently of chronological age.")
		return
	var initial_age: float = piglet.get("age_days")
	var adult_age: float = pig.get("age_days")
	var initial_development: float = piglet.get("development_days")
	var initial_weight: float = piglet.call("weight_kg")
	var initial_length: float = piglet.call("body_length_cm")
	piglet.set("piglet_duration_days", initial_development + 0.5)
	piglet.set("juvenile_duration_days", 1.0)
	var maturity_events: Array[bool] = []
	piglet.connect("growth_completed", func() -> void: maturity_events.append(true))
	piglet.emit_signal("selected", piglet)
	var growth_label := pen.get_node("FeedingHud/Card/Growth") as Label
	if growth_label.text != "Heo con · Còn 12 giờ":
		_fail("The selected piglet did not show its stage and time to its next stage.")
		return
	if int(piglet.call("growth_stage")) != 0 or int(pig.call("growth_stage")) != 2:
		_fail("The piglet and adult did not have distinct starting stages.")
		return
	if float(piglet.call("body_length_cm")) >= 60.0 or float(piglet.call("weight_kg")) >= 20.0:
		_fail("A piglet reached the juvenile measurements too early.")
		return
	clock.call("advance_time", -day_seconds)
	if float(piglet.get("age_days")) != initial_age or float(piglet.get("development_days")) != initial_development:
		_fail("Negative time reversed the piglet's age or development.")
		return
	clock.call("advance_time", day_seconds * 0.5)
	if int(piglet.call("growth_stage")) != 1 or not is_equal_approx(float(pig.get("age_days")), adult_age + 0.5):
		_fail("Age did not follow the farm clock or respect the configured stage boundary.")
		return
	if piglet.scale.x <= young_scale.x or selection_area.global_basis.get_scale().x <= young_pick_scale.x or not is_equal_approx(piglet.position.y, ground_height):
		_fail("Growth did not enlarge the pig and its clickable area at the same ground height.")
		return
	if float(piglet.call("weight_kg")) <= initial_weight or float(piglet.call("body_length_cm")) <= initial_length:
		_fail("The measurements did not increase as the piglet grew.")
		return
	if not is_equal_approx(float(piglet.call("body_length_cm")), 60.0) or not is_equal_approx(float(piglet.call("weight_kg")), 20.0):
		_fail("The juvenile stage did not begin at the matching length and weight thresholds.")
		return
	clock.call("advance_time", day_seconds * 2.0)
	if int(piglet.call("growth_stage")) != 2 or float(piglet.call("growth_progress")) != 1.0:
		_fail("Stage or growth progress was invalid after adulthood.")
		return
	piglet.emit_signal("selected", piglet)
	if growth_label.text != "Heo trưởng thành":
		_fail("The adult card still showed a growth countdown.")
		return
	var measurements := pen.get_node("FeedingHud/Card/Measurements") as Label
	if measurements.text != "Dài 135 cm · 110,0 kg":
		_fail("The adult card did not show its final length and weight.")
		return
	var grown_scale := piglet.scale
	clock.call("advance_time", day_seconds)
	if maturity_events.size() != 1:
		_fail("Growth completion did not fire exactly once.")
		return
	if not is_equal_approx(grown_scale.x, float(piglet.get("adult_model_scale"))) or not piglet.scale.is_equal_approx(grown_scale) or not pig.scale.is_equal_approx(adult_scale):
		_fail("Adult pigs did not hold their configured final size.")
		return
	var sow := pen.get_node("PigAdult")
	pig.set("breeding_enabled", true)
	pig.set("happiness", 100.0)
	sow.set("happiness", 100.0)
	if clock.call("request_breeding", pig, sow) == "" or clock.call("request_breeding", pig, piglet) == "":
		_fail("An opted-out or same-sex pairing was accepted.")
		return
	sow.set("breeding_enabled", true)
	clock.set("enclosure_capacity", 7)
	if clock.call("request_breeding", pig, sow) == "" or sow.call("has_pending_litter"):
		_fail("A litter was reserved despite insufficient capacity.")
		return
	clock.set("enclosure_capacity", 11)
	var hud := pen.get_node("FeedingHud")
	pig.emit_signal("selected", pig)
	(hud.get_node("Card/Breed") as Button).pressed.emit()
	var choices := hud.get_node("BreedingPanel/Content/Partners") as OptionButton
	for index in choices.item_count:
		if choices.get_item_metadata(index) == sow:
			choices.select(index)
			break
	(hud.get_node("BreedingPanel/Content/Actions/Confirm") as Button).pressed.emit()
	if not sow.call("has_pending_litter") or int(sow.get("reserved_piglet_count")) != 4 or sow.get("litter_sire") != pig:
		_fail("A valid confirmed pair did not reserve a litter.")
		return
	if clock.call("request_breeding", pig, sow) == "":
		_fail("The same pair could submit a duplicate pregnancy.")
		return
	clock.call("advance_time", day_seconds * 11.75)
	if pen.has_node("Newborn_1") or not sow.call("has_pending_litter"):
		_fail("Piglets appeared before the due date.")
		return
	clock.call("advance_time", day_seconds * 0.25)
	if sow.call("has_pending_litter") or int(sow.get("reserved_piglet_count")) != 0 or float(sow.get("breeding_cooldown_remaining")) <= 0.0:
		_fail("Birth did not release the reservation and start the sow's recovery.")
		return
	var newborn_ids: Array[StringName] = []
	for number in range(1, 5):
		var newborn := pen.get_node_or_null("Newborn_%d" % number) as Node3D
		if newborn == null:
			_fail("The reserved litter did not spawn in full.")
			return
		var id: StringName = newborn.get("animal_id")
		if id.is_empty() or newborn_ids.has(id) or int(newborn.call("growth_stage")) != 0 or float(newborn.get("age_days")) != 0.0:
			_fail("A newborn lacked a unique ID or did not start at age zero.")
			return
		newborn_ids.append(id)
		if newborn.get("mother_id") != sow.get("animal_id") or newborn.get("father_id") != pig.get("animal_id"):
			_fail("The newborn did not retain both parent IDs.")
			return
		if not Rect2(0.79, 0.24, 0.93, 0.63).has_point(Vector2(newborn.position.x, newborn.position.z)):
			_fail("A newborn was placed outside the birthing area.")
			return
	var first_newborn := pen.get_node("Newborn_1") as Node3D
	first_newborn.emit_signal("selected", first_newborn)
	var name_field := hud.get_node("Card/Heading") as LineEdit
	if name_field.text != "Heo sơ sinh 1":
		_fail("A newborn could not be selected through its status card.")
		return
	var born_position := first_newborn.position
	await create_timer(3.0).timeout
	if first_newborn.position.distance_to(born_position) < 0.02 or pen.has_node("Newborn_5"):
		_fail("The newborn did not move independently or the litter was spawned again.")
		return
	print("Day/night, growth, pairing, and independent newborns verified.")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
