extends CanvasLayer

@onready var rect: ColorRect = $ColorRect

var _tween: Tween

const PRESET := {
	"kecil":  { "durasi": 0.4, "kekuatan": 0.35 },
	"sedang": { "durasi": 1.2, "kekuatan": 0.7 },
	"besar":  { "durasi": 3.0, "kekuatan": 1.0 },
}

func _ready() -> void:
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_intensity(0.0)
	# Sambungkan ke signal Dialogic kalau Dialogic ada
	var d := get_node_or_null("/root/Dialogic")
	if d and d.has_signal("signal_event"):
		d.signal_event.connect(_on_dialogic_signal)

func play(nama: String = "sedang") -> void:
	var p: Dictionary = PRESET.get(nama, PRESET["sedang"])
	play_custom(p["durasi"], p["kekuatan"])

func play_custom(durasi: float, kekuatan: float) -> void:
	if _tween and _tween.is_valid():
		_tween.kill()
	rect.visible = true
	_tween = create_tween()
	_tween.tween_method(_set_intensity, 0.0, kekuatan, durasi * 0.3)
	_tween.tween_method(_set_intensity, kekuatan, 0.0, durasi * 0.7)

func _set_intensity(v: float) -> void:
	rect.material.set_shader_parameter("intensity", v)
	rect.visible = v > 0.001

func _on_dialogic_signal(argument) -> void:
	var s := str(argument)
	if s.begins_with("glitch_"):
		play(s.trim_prefix("glitch_"))
