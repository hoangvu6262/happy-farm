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
	var initial_hunger: float = pig.get("hunger")
	var initial_piglet_hunger: float = piglet.get("hunger")
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	trough.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	small_trough.call("_input_event", null, click, Vector3.ZERO, Vector3.UP, 0)
	if float(trough.get("food_amount")) != 0.0 or float(small_trough.get("food_amount")) != 0.0:
		_fail("Food appeared before the farmer reached the trough.")
		return
	var sack := pen.get_node("Farmstead/Farmer/CarriedFeed") as Node3D
	await create_timer(0.5).timeout
	if not sack.visible:
		_fail("The farmer did not carry a feed sack after the refill request.")
		return
	await create_timer(21.5).timeout
	if not is_zero_approx(float(trough.get("food_amount"))) or not is_zero_approx(float(small_trough.get("food_amount"))):
		_fail("The pigs did not finish their food.")
		return
	if float(pig.get("hunger")) >= initial_hunger or float(piglet.get("hunger")) >= initial_piglet_hunger:
		_fail("Eating did not lower hunger.")
		return
	if (trough.get_node("Feed") as MeshInstance3D).visible or (small_trough.get_node("Feed") as MeshInstance3D).visible:
		_fail("An empty trough still shows food.")
		return
	print("Both pigs ate from their assigned troughs and hunger decreased.")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
