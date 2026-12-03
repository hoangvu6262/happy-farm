extends CanvasLayer

signal pig_selected(pig: Node3D)

const PigActivity = preload("res://scripts/animals/pig_activity.gd")
const TroughFeed = preload("res://scripts/systems/trough_feed.gd")
const FEED_CURSOR = preload("res://assets/ui/icons/feed_cursor.svg")
const WATER_CURSOR = preload("res://assets/ui/icons/water_cursor.svg")
const HEART_ICON = preload("res://assets/ui/icons/heart.png")

enum Supply { NONE, FEED, WATER }

@onready var _card: Panel = $Card
@onready var _heading: LineEdit = $Card/Heading
@onready var _fullness: Label = $Card/Fullness/Value
@onready var _thirst: Label = $Card/Thirst/Value
@onready var _happiness: Label = $Card/Happiness/Value
@onready var _energy: Label = $Card/Energy/Value
@onready var _happiness_row: HBoxContainer = $Card/Happiness
@onready var _growth: Label = $Card/Growth
@onready var _feed_button: Button = $SupplyPicker/Choices/Feed
@onready var _water_button: Button = $SupplyPicker/Choices/Water
@onready var _cancel_button: Button = $SupplyPicker/Choices/Cancel
@onready var _activity: Label = $Card/Activity
@onready var _herd_panel: PanelContainer = $HerdPanel
@onready var _herd: Tree = $HerdPanel/Content/Pigs
@onready var _herd_refresh: Timer = $HerdRefresh

var _selected_pig: PigActivity
var _held_supply := Supply.NONE
var _care_feedback: String = ""
var _care_feedback_remaining: float = 0.0

func _ready() -> void:
	$HerdButton.pressed.connect(_toggle_herd)
	$HerdPanel/Content/Header/Close.pressed.connect(_close_herd)
	_herd.item_selected.connect(_select_herd_pig)
	_herd_refresh.timeout.connect(_refresh_herd)
	for i in _herd.columns:
		_herd.set_column_title(i, ["Tên", "Tuổi", "Mốc tới", "Phát triển", "No", "Khát", "Vui"][i])
		_herd.set_column_expand_ratio(i, [4, 2, 2, 2, 2, 2, 2][i])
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

func _toggle_herd() -> void:
	if _herd_panel.visible:
		_close_herd()
		return
	_herd.clear()
	var rows := _herd.create_item()
	for child in get_parent().get_children():
		if child is PigActivity:
			var row := _herd.create_item(rows)
			row.set_metadata(0, child)
			for column in range(1, _herd.columns):
				row.set_text_alignment(column, HORIZONTAL_ALIGNMENT_CENTER)
			row.set_icon(4, FEED_CURSOR)
			row.set_icon(5, WATER_CURSOR)
			row.set_icon(6, HEART_ICON)
			for column in range(4, 7):
				row.set_icon_max_width(column, 14)
	_refresh_herd()
	_herd_panel.show()
	_herd_refresh.start()

func _refresh_herd() -> void:
	for row in _herd.get_root().get_children():
		var pig := row.get_metadata(0) as PigActivity
		if not is_instance_valid(pig):
			row.free()
			continue
		var remaining := pig.days_until_next_stage()
		var values := [pig.display_name, "%d ngày" % floori(pig.age_days),
			"—" if remaining <= 0.0 else "%d ngày" % ceili(remaining) if remaining >= 1.0 else "%d giờ" % ceili(remaining * 24.0),
			"%d%%" % floori(pig.growth_progress() * 100.0),
			"%d%%" % roundi(pig.fullness()), "%d%%" % roundi(pig.thirst), "%d%%" % roundi(pig.happiness)]
		for i in values.size():
			row.set_text(i, values[i])
		row.set_tooltip_text(0, pig.display_name)
		row.set_tooltip_text(3, "Tiến độ đến tuổi trưởng thành")
		row.set_custom_color(3, Color("#cbe7a5"))
		row.set_custom_color(4, Color("#ffb695") if pig.hunger >= 70.0 else Color("#fff1d8"))
		row.set_custom_color(5, Color("#ffb695") if pig.thirst >= 70.0 else Color("#e4f5ff"))
		row.set_custom_color(6, Color("#ffe5d1"))

func _select_herd_pig() -> void:
	var row := _herd.get_selected()
	if row == null:
		return
	var pig := row.get_metadata(0) as PigActivity
	if is_instance_valid(pig):
		_close_herd()
		_select(pig)

func _close_herd() -> void:
	_herd_panel.hide()
	_herd_refresh.stop()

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
	_fullness.text = "%d%%" % roundi(_selected_pig.fullness())
	_thirst.text = "%d%%" % roundi(_selected_pig.thirst)
	_happiness.text = "%d%%" % roundi(_selected_pig.happiness)
	_energy.text = "%d%%" % roundi(_selected_pig.energy)
	var remaining := _selected_pig.days_until_next_stage()
	var next_stage := "Đã lớn"
	if remaining >= 1.0:
		next_stage = "Còn %d ngày" % ceili(remaining)
	elif remaining > 0.0:
		next_stage = "Còn %d giờ" % ceili(remaining * 24.0)
	_growth.text = "Nuôi %d ngày · %s" % [floori(_selected_pig.days_raised()), next_stage]
	var stage: String = ["Heo con", "Heo tơ", "Trưởng thành"][_selected_pig.growth_stage()]
	_growth.tooltip_text = "%s · Tuổi %d ngày game" % [stage, floori(_selected_pig.age_days)]
	_care_feedback_remaining = maxf(0.0, _care_feedback_remaining - delta)
	_activity.text = _care_feedback if _care_feedback_remaining > 0.0 else _selected_pig.activity_text()
	_happiness_row.tooltip_text = "Hạnh phúc"
	if _selected_pig.happiness < 40.0:
		_happiness_row.tooltip_text += " · " + _selected_pig.low_happiness_reason()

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
