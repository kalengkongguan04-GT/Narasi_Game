extends Node
## Pengelola BGM dan SFX berbasis Dialogic Signal + pengaturan per Act.
## Didaftarkan oleh Jalur A sebagai Autoload "AudioManager" di bawah "Dialogic".

const DEFAULT_BGM_DIRS := [
	"res://assets/act1/audio/bgm/",
	"res://assets/audio/bgm/",
]
const DEFAULT_SFX_DIRS := [
	"res://assets/act1/audio/sfx/",
	"res://assets/audio/sfx/",
]
const AUDIO_EXTS := [".ogg", ".wav", ".mp3"]

@export var bgm_tracks: Dictionary = {
	"act1": "res://assets/act1/audio/bgm/act1.ogg",
	"act2": "res://assets/act1/audio/bgm/act2.ogg",
	"act3": "res://assets/act1/audio/bgm/act3.ogg",
	"kecelakaan": "res://assets/act1/audio/bgm/kecelakaan.ogg",
	"memori": "res://assets/act1/audio/bgm/memori.ogg",
	"error": "res://assets/act1/audio/bgm/error.ogg",
	"sunyi": "res://assets/act1/audio/bgm/sunyi.ogg",
}

@export var sfx_tracks: Dictionary = {
	"rem_benturan": "res://assets/act1/audio/sfx/rem_benturan.wav",
	"ketukan": "res://assets/act1/audio/sfx/ketukan.wav",
	"error_komputer": "res://assets/act1/audio/sfx/error_komputer.wav",
	"glitch": "res://assets/act1/audio/sfx/glitch.wav",
}

@export var act_default_bgm: Dictionary = {
	1: "act1",
	2: "act2",
	3: "act3",
}

@onready var _bgm_player: AudioStreamPlayer = $BGMPlayer

var _current_bgm_name: String = ""
var _bgm_should_loop: bool = true
var _bgm_tween: Tween = null
var _warned_missing: Dictionary = {}


func _ready() -> void:
	_bgm_player.bus = _resolve_bus("Music")
	_bgm_player.finished.connect(_on_bgm_finished)
	if Dialogic != null and not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)


func _exit_tree() -> void:
	if Dialogic != null and Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _on_dialogic_signal(argument: Variant) -> void:
	var sig := str(argument).strip_edges()
	if sig == "bgm_stop":
		stop_bgm(0.6)
	elif sig.begins_with("bgm_"):
		play_bgm(sig.substr(4))
	elif sig.begins_with("sfx_"):
		play_sfx(sig.substr(4))


func play_act_bgm(act_number: int) -> void:
	var key := str(act_default_bgm.get(act_number, "act%d" % act_number))
	play_bgm(key)


func play_bgm(track_name: String, fade_seconds: float = 0.4) -> void:
	var key := track_name.strip_edges()
	if key.is_empty():
		return
	if key == _current_bgm_name and _bgm_player.playing:
		return

	var stream := _load_audio_stream(key, bgm_tracks, DEFAULT_BGM_DIRS)
	if stream == null:
		return

	_current_bgm_name = key
	_bgm_should_loop = true
	if _bgm_tween != null and _bgm_tween.is_valid():
		_bgm_tween.kill()

	_bgm_player.bus = _resolve_bus("Music")
	_bgm_player.stream = stream
	if fade_seconds > 0.0:
		_bgm_player.volume_db = -30.0
		_bgm_player.play()
		_bgm_tween = create_tween()
		_bgm_tween.tween_property(_bgm_player, "volume_db", 0.0, fade_seconds)
	else:
		_bgm_player.volume_db = 0.0
		_bgm_player.play()


func stop_bgm(fade_seconds: float = 0.5) -> void:
	_bgm_should_loop = false
	_current_bgm_name = ""
	if not _bgm_player.playing:
		return
	if _bgm_tween != null and _bgm_tween.is_valid():
		_bgm_tween.kill()
	if fade_seconds > 0.0:
		_bgm_tween = create_tween()
		_bgm_tween.tween_property(_bgm_player, "volume_db", -40.0, fade_seconds)
		_bgm_tween.tween_callback(_bgm_player.stop)
	else:
		_bgm_player.stop()


func play_sfx(sfx_name: String) -> void:
	var key := sfx_name.strip_edges()
	if key.is_empty():
		return
	var stream := _load_audio_stream(key, sfx_tracks, DEFAULT_SFX_DIRS)
	if stream == null:
		return

	var player := AudioStreamPlayer.new()
	player.bus = _resolve_bus("SFX")
	player.stream = stream
	add_child(player)
	player.finished.connect(player.queue_free)
	player.play()


func _on_bgm_finished() -> void:
	if _bgm_should_loop and _bgm_player.stream != null:
		_bgm_player.play()


func _resolve_bus(preferred_bus: String) -> StringName:
	if AudioServer.get_bus_index(preferred_bus) != -1:
		return StringName(preferred_bus)
	return &"Master"


func _load_audio_stream(key: String, track_map: Dictionary, fallback_dirs: Array) -> AudioStream:
	if track_map.has(key):
		var mapped := str(track_map[key])
		if not mapped.is_empty() and ResourceLoader.exists(mapped):
			var res := ResourceLoader.load(mapped)
			if res is AudioStream:
				return res

	for dir_path in fallback_dirs:
		for ext in AUDIO_EXTS:
			var candidate := str(dir_path) + key + str(ext)
			if ResourceLoader.exists(candidate):
				var res := ResourceLoader.load(candidate)
				if res is AudioStream:
					return res

	if not _warned_missing.has(key):
		_warned_missing[key] = true
		print("AudioManager: file audio '%s' belum ditemukan (lewati)." % key)
	return null
