extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var pen := (load("res://scenes/world/pig_pen.tscn") as PackedScene).instantiate()
	root.add_child(pen)
	var pig := pen.get_node("Pig_father")
	var trough := pen.get_node("trough/FeedInteraction")
	var piglet := pen.get_node("Piglet")
	var small_trough := pen.get_node("Trough03/FeedInteraction")
	var water := pen.get_node("WaterTrough/WaterInteraction")
	var initial_water: float = water.get("food_amount")
	var initial_hunger: float = pig.get("hunger")
	var initial_piglet_hunger: float = piglet.get("hunger")
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	var picker := pen.get_node("FeedingHud/SupplyPicker") as PanelContainer
	var feed_button := picker.get_node("Choices/Feed") as Button
	var water_button := picker.get_node("Choices/Water") as Button
	var cancel_button := picker.get_node("Choices/Cancel") as Button
	trough.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	if not picker.visible or float(trough.get("food_amount")) != 0.0:
		_fail("The toolbar must stay visible and clicking without a supply must not refill.")
		return
	var viewport := picker.get_viewport()
	for target_size in [Vector2i(640, 360), Vector2i(1280, 720)]:
		viewport.size = target_size
		await process_frame
		await process_frame
		if not viewport.get_visible_rect().encloses(picker.get_global_rect()):
			_fail("The supply picker extends beyond the viewport.")
			return
		if not picker.get_global_rect().encloses(cancel_button.get_global_rect()):
			_fail("The cancel button extends beyond the supply picker.")
			return
	if feed_button.icon == null or water_button.icon == null:
		_fail("The supply buttons are missing their icons.")
		return
	water_button.pressed.emit()
	trough.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	if float(trough.get("food_amount")) != 0.0:
		_fail("Wrong supplies must not refill the trough.")
		return
	trough.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	feed_button.pressed.emit()
	trough.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	small_trough.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	if not picker.visible or not feed_button.button_pressed or float(small_trough.get("food_amount")) <= 1.0:
		_fail("Feed must remain selected for consecutive refills.")
		return
	cancel_button.pressed.emit()
	small_trough.call("consume", 100.0)
	small_trough.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	if feed_button.button_pressed or float(small_trough.get("food_amount")) != 0.0:
		_fail("Cancel must clear the selection and stop refills.")
		return
	feed_button.pressed.emit()
	small_trough.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	var capacity: float = trough.get("food_amount")
	if capacity <= 1.0 or float(small_trough.get("food_amount")) <= 1.0:
		_fail("The selected feed did not refill both troughs.")
		return
	var piglet_water := pen.get_node("PigletWaterTrough/WaterInteraction")
	var hud := pen.get_node("FeedingHud")
	piglet.emit_signal("selected", piglet)
	(hud.get_node("Card/CareActions/Drink") as Button).pressed.emit()
	if piglet.get("_active_trough") != piglet_water:
		_fail("The selected piglet did not head to its own water trough.")
		return
	(hud.get_node("Card/CareActions/Eat") as Button).pressed.emit()
	if piglet.get("_active_trough") != small_trough:
		_fail("The selected piglet did not head to its own feed trough.")
		return
	var initial_thirst: float = pig.get("thirst")
	await create_timer(16.0).timeout
	if float(trough.get("food_amount")) <= 0.0 or float(trough.get("food_amount")) >= capacity:
		_fail("The first pig should eat and leave some food for later.")
		return
	if float(pig.get("hunger")) >= initial_hunger or float(piglet.get("hunger")) >= initial_piglet_hunger:
		_fail("Eating did not lower hunger.")
		return
	if float(pig.get("thirst")) <= initial_thirst:
		_fail("Thirst did not increase before drinking.")
		return
	pig.set("thirst", 75.0)
	await create_timer(16.0).timeout
	if float(water.get("food_amount")) >= initial_water or float(pig.get("thirst")) >= 75.0:
		_fail("Drinking did not consume water or reduce thirst.")
		return
	water.call("consume", initial_water)
	water.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	water_button.pressed.emit()
	water.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	if float(water.get("food_amount")) != initial_water:
		_fail("Clicking did not refill the empty water trough.")
		return
	trough.call("fill")
	trough.call("fill")
	if capacity <= 0.0 or float(trough.get("food_amount")) != capacity:
		_fail("Repeated refill did not preserve trough capacity.")
		return
	if float(trough.call("consume", -1.0)) != 0.0 or float(trough.call("consume", capacity * 2.0)) != capacity:
		_fail("Consumption did not respect the amount available.")
		return
	if float(trough.call("consume", 1.0)) != 0.0 or float(trough.get("food_amount")) != 0.0:
		_fail("An empty trough allowed further consumption.")
		return
	print("Supply picker, matching refills, food reserves, thirst and drinking verified.")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
