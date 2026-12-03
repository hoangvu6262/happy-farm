extends CanvasLayer

signal pig_selected(pig: Node3D)

const PigActivity = preload("res://scripts/animals/pig_activity.gd")

@onready var _card: Panel = $Card
@onready var _heading: Label = $Card/Heading
@onready var _status: Label = $Card/HungerLabel
@onready var _bar: ProgressBar = $Card/FullnessBar

var _selected_pig: PigActivity

func _ready() -> void:
	for child in get_parent().get_children():
		var pig := child as PigActivity
		if pig != null:
			pig.selected.connect(_select)
	set_process(false)
	var hint: Label = $ControlsHint
	create_tween().tween_property(hint, "modulate:a", 0.0, 0.4).set_delay(8.0)

func _select(pig: Node3D) -> void:
	_clear_selection()
	_selected_pig = pig as PigActivity
	if _selected_pig == null:
		return
	_selected_pig.set_selected(true)
	_heading.text = _selected_pig.display_name
	_card.show()
	set_process(true)
	_process(0.0)
	pig_selected.emit(_selected_pig)

func _process(_delta: float) -> void:
	if not is_instance_valid(_selected_pig):
		_clear_selection()
		return
	var fullness := roundi(_selected_pig.fullness())
	_bar.value = fullness
	_status.text = "No %d%% · %s" % [fullness, _selected_pig.activity_text()]

func _clear_selection() -> void:
	if is_instance_valid(_selected_pig):
		_selected_pig.set_selected(false)
	_selected_pig = null
	_card.hide()
	set_process(false)
