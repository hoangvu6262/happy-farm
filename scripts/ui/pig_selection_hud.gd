extends CanvasLayer

signal pig_selected(pig: Node3D)

const PigActivity = preload("res://scripts/animals/pig_activity.gd")
const TroughFeed = preload("res://scripts/systems/trough_feed.gd")
const FEED_CURSOR = preload("res://assets/ui/icons/feed_cursor.svg")
const WATER_CURSOR = preload("res://assets/ui/icons/water_cursor.svg")

enum Supply { NONE, FEED, WATER }

@onready var _card: Panel = $Card
@onready var _heading: LineEdit = $Card/Heading
@onready var _status: Label = $Card/HungerLabel
@onready var _bar: ProgressBar = $Card/FullnessBar
@onready var _feed_button: Button = $SupplyPicker/Choices/Feed
@onready var _water_button: Button = $SupplyPicker/Choices/Water
@onready var _cancel_button: Button = $SupplyPicker/Choices/Cancel
@onready var _activity: Label = $Card/Activity
@onready var _wellbeing: Label = $Card/Wellbeing

var _selected_pig: PigActivity
var _held_supply := Supply.NONE
var _care_feedback: String = ""
var _care_feedback_remaining: float = 0.0

func _ready() -> void:
	_heading.text_submitted.connect(_rename_selected)
	_heading.focus_exited.connect(_show_selected_name)
	_feed_button.pressed.connect(_choose_supply.bind(Supply.FEED))
	_water_button.pressed.connect(_choose_supply.bind(Supply.WATER))
	_cancel_button.pressed.connect(_clear_supply)
	$Card/CareActions/Eat.pressed.connect(_order_care.bind(false))
	$Card/CareActions/Drink.pressed.connect(_order_care.bind(true))
	for child in get_parent().get_children():
		var pig := child as PigActivity
		if pig != null:
			pig.selected.connect(_select)
	set_process(false)
	var hint: Label = $ControlsHint
	create_tween().tween_property(hint, "modulate:a", 0.0, 0.4).set_delay(8.0)

func _on_refill_clicked(target: Area3D) -> void:
	var trough := target as TroughFeed
	if trough == null or trough.food_amount >= trough.capacity:
		return
	if _held_supply == Supply.NONE:
		return
	if trough.holds_water != (_held_supply == Supply.WATER):
		return
	trough.complete_refill()

func _choose_supply(supply: Supply) -> void:
	_held_supply = supply
	_feed_button.set_pressed_no_signal(supply == Supply.FEED)
	_water_button.set_pressed_no_signal(supply == Supply.WATER)
	_cancel_button.disabled = false
	Input.set_custom_mouse_cursor(WATER_CURSOR if supply == Supply.WATER else FEED_CURSOR, Input.CURSOR_ARROW, Vector2(2, 2))

func _clear_supply() -> void:
	_held_supply = Supply.NONE
	_feed_button.set_pressed_no_signal(false)
	_water_button.set_pressed_no_signal(false)
	_cancel_button.disabled = true
	Input.set_custom_mouse_cursor(null)

func _input(event: InputEvent) -> void:
	if _held_supply == Supply.NONE:
		return
	if event.is_action_pressed("ui_cancel") or (
		event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT
	):
		_clear_supply()
		get_viewport().set_input_as_handled()

func _exit_tree() -> void:
	if _held_supply != Supply.NONE:
		Input.set_custom_mouse_cursor(null)

func _select(pig: Node3D) -> void:
	_clear_selection()
	_selected_pig = pig as PigActivity
	if _selected_pig == null:
		return
	_selected_pig.set_selected(true)
	_show_selected_name()
	_card.show()
	set_process(true)
	_process(0.0)
	pig_selected.emit(_selected_pig)

func _process(delta: float) -> void:
	if not is_instance_valid(_selected_pig):
		_clear_selection()
		return
	var fullness := roundi(_selected_pig.fullness())
	_bar.value = fullness
	_status.text = "No %d%%   ·   Khát %d%%" % [fullness, roundi(_selected_pig.thirst)]
	_care_feedback_remaining = maxf(0.0, _care_feedback_remaining - delta)
	_activity.text = _care_feedback if _care_feedback_remaining > 0.0 else _selected_pig.activity_text()
	_wellbeing.text = "Vui %d%%   ·   Sức %d%%" % [roundi(_selected_pig.happiness), roundi(_selected_pig.energy)]
	if _selected_pig.happiness < 40.0:
		_wellbeing.text += "\nKém vui: " + _selected_pig.low_happiness_reason()

func _order_care(drink: bool) -> void:
	if is_instance_valid(_selected_pig):
		_care_feedback = _selected_pig.order_care(drink)
		_care_feedback_remaining = 2.5 if not _care_feedback.is_empty() else 0.0

func _rename_selected(value: String) -> void:
	if not is_instance_valid(_selected_pig):
		return
	var new_name := value.strip_edges()
	if not new_name.is_empty():
		_selected_pig.display_name = new_name
	_show_selected_name()
	_heading.release_focus()

func _show_selected_name() -> void:
	if is_instance_valid(_selected_pig):
		_heading.text = _selected_pig.display_name

func _clear_selection() -> void:
	if is_instance_valid(_selected_pig):
		_selected_pig.set_selected(false)
	_selected_pig = null
	_care_feedback_remaining = 0.0
	_card.hide()
	set_process(false)
