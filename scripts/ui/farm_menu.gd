extends Control

@onready var _pause_panel: PanelContainer = $Center/PausePanel
@onready var _help_panel: PanelContainer = $Center/HelpPanel
@onready var _resume: Button = $Center/PausePanel/Padding/Items/Resume
@onready var _help_close: Button = $Center/HelpPanel/Padding/Items/Close
@onready var _music: HSlider = $Center/PausePanel/Padding/Items/Music
@onready var _effects: HSlider = $Center/PausePanel/Padding/Items/Effects

func _ready() -> void:
	_resume.pressed.connect(_close)
	_help_close.pressed.connect(_close)
	_music.value_changed.connect(_set_volume.bind(&"Music"))
	_effects.value_changed.connect(_set_volume.bind(&"SFX"))

func show_help() -> void:
	_open(true)

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		if visible:
			_close()
		else:
			_open(false)
		get_viewport().set_input_as_handled()

func _open(help: bool) -> void:
	_pause_panel.visible = not help
	_help_panel.visible = help
	show()
	get_tree().paused = true
	var button := _help_close if help else _resume
	button.grab_focus()

func _close() -> void:
	hide()
	get_tree().paused = false

func _set_volume(value: float, bus_name: StringName) -> void:
	var bus := AudioServer.get_bus_index(bus_name)
	if bus < 0:
		return
	AudioServer.set_bus_mute(bus, is_zero_approx(value))
	AudioServer.set_bus_volume_db(bus, linear_to_db(maxf(value, 0.001)))
