extends CanvasLayer

signal pig_selected(pig: Node3D)

const PigActivity = preload("res://scripts/animals/pig_activity.gd")
const FarmClock = preload("res://scripts/systems/farm_clock.gd")
const TroughFeed = preload("res://scripts/systems/trough_feed.gd")
const FEED_CURSOR = preload("res://assets/ui/icons/feed_cursor.svg")
const WATER_CURSOR = preload("res://assets/ui/icons/water_cursor.svg")
const HEART_ICON = preload("res://assets/ui/icons/heart.png")
const GROWTH_STAGE_NAMES = ["Heo con", "Heo tơ", "Heo trưởng thành"]

enum Supply { NONE, FEED, WATER }

@onready var _card: Panel = $Card
@onready var _heading: LineEdit = $Card/Heading
@onready var _fullness: Label = $Card/Fullness/Value
@onready var _thirst: Label = $Card/Thirst/Value
@onready var _happiness: Label = $Card/Happiness/Value
@onready var _energy: Label = $Card/Energy/Value
@onready var _happiness_row: HBoxContainer = $Card/Happiness
@onready var _growth: Label = $Card/Growth
@onready var _measurements: Label = $Card/Measurements
@onready var _breeding_toggle: CheckButton = $Card/BreedingToggle
@onready var _breeding_status: Label = $Card/BreedingStatus
@onready var _breed_button: Button = $Card/Breed
@onready var _breeding_panel: PanelContainer = $BreedingPanel
@onready var _breeding_partners: OptionButton = $BreedingPanel/Content/Partners
@onready var _breeding_result: Label = $BreedingPanel/Content/Result
@onready var _breeding_confirm: Button = $BreedingPanel/Content/Actions/Confirm
@onready var _farm_clock: FarmClock = $"../FarmClock"
@onready var _feed_button: Button = $SupplyPicker/Choices/Feed
@onready var _water_button: Button = $SupplyPicker/Choices/Water
@onready var _cancel_button: Button = $SupplyPicker/Choices/Cancel
@onready var _activity: Label = $Card/Activity
@onready var _herd_panel: PanelContainer = $HerdPanel
@onready var _herd: Tree = $HerdPanel/Content/Pigs
@onready var _herd_refresh: Timer = $HerdRefresh
@onready var _growth_notice: PanelContainer = $GrowthNotice
@onready var _growth_notice_timer: Timer = $GrowthNoticeTimer
@onready var _growth_preview: Node3D = $GrowthNotice/Message/Preview/Viewport/Pig

var _selected_pig: PigActivity
var _held_supply := Supply.NONE
var _care_feedback: String = ""
var _care_feedback_remaining: float = 0.0
var _growth_messages: Array[Dictionary] = []
var _preview_tween: Tween

func _ready() -> void:
	_breeding_toggle.toggled.connect(_set_breeding_enabled)
	_breed_button.pressed.connect(_open_breeding)
	_breeding_confirm.pressed.connect(_confirm_breeding)
	$BreedingPanel/Content/Actions/Close.pressed.connect(_breeding_panel.hide)
	$HerdButton.pressed.connect(_toggle_herd)
	$HerdPanel/Content/Header/Close.pressed.connect(_close_herd)
	_herd.item_selected.connect(_select_herd_pig)
	_herd_refresh.timeout.connect(_refresh_herd)
	_growth_notice_timer.timeout.connect(_show_next_growth_notice)
	$GrowthNotice/Message/Header/Close.pressed.connect(_show_next_growth_notice)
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
			_connect_pig(pig)
	_farm_clock.pig_added.connect(_connect_pig)
	set_process(false)
	var hint: Label = $ControlsHint
	create_tween().tween_property(hint, "modulate:a", 0.0, 0.4).set_delay(8.0)

func _connect_pig(pig: Node3D) -> void:
	var animal := pig as PigActivity
	animal.selected.connect(_select)
	animal.growth_stage_reached.connect(_on_growth_stage_reached)
	if _herd_panel.visible:
		_close_herd()
		_toggle_herd()

func _on_growth_stage_reached(pig: Node3D, previous_stage: PigActivity.GrowthStage, stage: PigActivity.GrowthStage) -> void:
	var animal := pig as PigActivity
	_growth_messages.append({
		"name": animal.display_name,
		"transition": "%s  →  %s" % [GROWTH_STAGE_NAMES[previous_stage], GROWTH_STAGE_NAMES[stage]],
		"scale": animal.scale,
	})
	if _growth_notice_timer.is_stopped():
		_show_next_growth_notice()

func _show_next_growth_notice() -> void:
	_growth_notice_timer.stop()
	if _preview_tween != null and _preview_tween.is_valid():
		_preview_tween.kill()
	if _growth_messages.is_empty():
		_growth_notice.hide()
		return
	var message := _growth_messages.pop_front() as Dictionary
	$GrowthNotice/Message/Details.text = message["name"]
	$GrowthNotice/Message/Transition.text = message["transition"]
	var final_scale: Vector3 = message["scale"]
	_growth_preview.scale = final_scale * 0.64
	_growth_notice.show()
	_preview_tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_preview_tween.tween_property(_growth_preview, "scale", final_scale, 0.9)
	_growth_notice_timer.start()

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
		row.set_tooltip_text(2, "Ước tính theo mức chăm sóc hiện tại")
		row.set_tooltip_text(3, "Tiến độ trưởng thành theo mức chăm sóc")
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
	_breeding_toggle.set_pressed_no_signal(_selected_pig.breeding_enabled)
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
	var stage_index := _selected_pig.growth_stage()
	var stage: String = GROWTH_STAGE_NAMES[stage_index]
	_growth.text = "%s · %s" % [stage, next_stage] if remaining > 0.0 else stage
	_measurements.text = "Dài %d cm · %s kg" % [
		floori(_selected_pig.body_length_cm()),
		("%.1f" % (floorf(_selected_pig.weight_kg() * 10.0) / 10.0)).replace(".", ","),
	]
	var sex_name := "Đực" if _selected_pig.sex == PigActivity.Sex.MALE else "Cái"
	var blocked := _selected_pig.breeding_block_reason()
	var is_adult := _selected_pig.growth_stage() == PigActivity.GrowthStage.ADULT
	_breeding_toggle.disabled = not is_adult
	_breeding_toggle.tooltip_text = "Cho phép dùng con này để phối giống" if is_adult else "Chỉ heo trưởng thành mới bật được phối giống"
	if _selected_pig.has_pending_litter():
		var remaining_days := _selected_pig.litter_days_remaining()
		blocked = "Mang thai · %d ngày" % ceili(remaining_days) if remaining_days > 0.0 else "Đến ngày sinh"
	_breeding_status.text = "%s · %s" % [sex_name, "Đủ điều kiện" if blocked.is_empty() else blocked]
	_breeding_status.tooltip_text = "Cần trưởng thành, trên 100 kg, hạnh phúc từ %d%% và hết thời gian hồi phục." % roundi(_selected_pig.breeding_min_happiness)
	_breed_button.disabled = not blocked.is_empty()
	_growth.tooltip_text = "%s · Tuổi %d ngày game" % [stage, floori(_selected_pig.age_days)]
	if remaining > 0.0:
		_growth.tooltip_text += "\nƯớc tính theo mức chăm sóc hiện tại"
	_care_feedback_remaining = maxf(0.0, _care_feedback_remaining - delta)
	_activity.text = _care_feedback if _care_feedback_remaining > 0.0 else _selected_pig.activity_text()
	_happiness_row.tooltip_text = "Hạnh phúc"
	if _selected_pig.happiness < 40.0:
		_happiness_row.tooltip_text += " · " + _selected_pig.low_happiness_reason()

func _set_breeding_enabled(enabled: bool) -> void:
	if is_instance_valid(_selected_pig):
		_selected_pig.breeding_enabled = enabled

func _open_breeding() -> void:
	if not is_instance_valid(_selected_pig) or not _selected_pig.can_breed():
		return
	_breeding_partners.clear()
	for child in get_parent().get_children():
		var partner := child as PigActivity
		if partner == null or partner.sex == _selected_pig.sex:
			continue
		var reason := partner.breeding_block_reason()
		var caption := partner.display_name if reason.is_empty() else "%s · %s" % [partner.display_name, reason]
		_breeding_partners.add_item(caption)
		var i := _breeding_partners.item_count - 1
		_breeding_partners.set_item_metadata(i, partner)
		_breeding_partners.set_item_disabled(i, not reason.is_empty())
	_breeding_partners.select(-1)
	_breeding_confirm.disabled = false
	_breeding_result.text = "Chọn bạn phối cho %s." % _selected_pig.display_name
	_breeding_panel.show()

func _confirm_breeding() -> void:
	if _breeding_partners.selected < 0:
		_breeding_result.text = "Hãy chọn một con đủ điều kiện."
		return
	var partner := _breeding_partners.get_selected_metadata() as PigActivity
	var reason := _farm_clock.request_breeding(_selected_pig, partner)
	if not reason.is_empty():
		_breeding_result.text = reason
		return
	var sow := _selected_pig if _selected_pig.sex == PigActivity.Sex.FEMALE else partner
	_breeding_result.text = "%s đã mang thai. Dự sinh sau %d ngày." % [sow.display_name, ceili(sow.litter_days_remaining())]
	_breeding_confirm.disabled = true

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
	_breeding_panel.hide()
	if is_instance_valid(_selected_pig):
		_selected_pig.set_selected(false)
	_selected_pig = null
	_care_feedback_remaining = 0.0
	_card.hide()
	set_process(false)
