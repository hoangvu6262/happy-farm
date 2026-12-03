extends Node

const PigActivity = preload("res://scripts/animals/pig_activity.gd")
const OINK_INTERVAL_MIN: float = 7.0
const OINK_INTERVAL_MAX: float = 12.0
const HERD_VOICE_COUNT: int = 4
const SELECTED_REPEAT_DELAY: float = 1.0
const HERD_VOLUME: float = -7.0

@onready var _music: AudioStreamPlayer = $Music
@onready var _oink: AudioStreamPlayer3D = $PigOink
@onready var _oink_timer: Timer = $OinkTimer
@onready var _music_button: Button = $"../FeedingHud/MusicToggle"

var _pigs: Array[Node3D] = []
var _herd_voices: Array[AudioStreamPlayer3D] = []
var _selected_oink: Tween

func _ready() -> void:
	var music_loop := _music.stream.duplicate() as AudioStreamOggVorbis
	music_loop.loop = true
	_music.stream = music_loop
	_music.play()
	for child in get_parent().get_children():
		if child is PigActivity:
			_pigs.append(child as Node3D)
	for i in HERD_VOICE_COUNT:
		var voice := _oink.duplicate() as AudioStreamPlayer3D
		voice.volume_db = HERD_VOLUME
		voice.max_db = HERD_VOLUME
		add_child(voice)
		_herd_voices.append(voice)
	_oink_timer.timeout.connect(_play_herd_burst)
	_oink_timer.start(3.0)

func play_oink(pig: Node3D) -> void:
	if _selected_oink != null and _selected_oink.is_valid():
		_selected_oink.kill()
	_play_voice(_oink, pig)
	_selected_oink = create_tween()
	_selected_oink.tween_callback(_play_voice.bind(_oink, pig)).set_delay(SELECTED_REPEAT_DELAY)

func _play_herd_burst() -> void:
	_oink_timer.start(randf_range(OINK_INTERVAL_MIN, OINK_INTERVAL_MAX))
	var available := _pigs.filter(func(pig: Node3D) -> bool: return is_instance_valid(pig))
	if available.is_empty():
		return
	available.shuffle()
	var burst := create_tween().set_parallel(true)
	var group_size := mini(available.size(), randi_range(3, HERD_VOICE_COUNT))
	for i in group_size:
		var pig := available[i] as Node3D
		var voice := _herd_voices[i]
		var delay := float(i) * 0.13
		for call_index in randi_range(2, 3):
			var onset := delay + float(call_index) * randf_range(1.0, 1.15)
			burst.tween_callback(_play_voice.bind(voice, pig)).set_delay(onset)

func _play_voice(voice: AudioStreamPlayer3D, pig: Node3D) -> void:
	if not is_instance_valid(pig):
		return
	voice.stop()
	voice.global_position = pig.global_position + Vector3.UP * 0.1
	var body_pitch := remap(clampf(absf(pig.scale.x), 7.0, 19.0), 7.0, 19.0, 1.15, 0.94)
	voice.pitch_scale = body_pitch * randf_range(0.97, 1.04)
	voice.play()

func set_music_enabled(enabled: bool) -> void:
	_music.stream_paused = not enabled
	_music_button.text = "♫" if enabled else "♫ ×"
	_music_button.tooltip_text = "Tắt nhạc nền" if enabled else "Bật nhạc nền"
