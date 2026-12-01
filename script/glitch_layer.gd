extends CanvasLayer

@onready var rect: ColorRect = $ColorRect

# --- Pengaturan glitch pojok ---
const CORNER_AKTIF_AWAL := true   # false = pojok mati saat game mulai
const CORNER_DEFAULT := 0.5       # kekuatan pojok default (0.0 sampai 1.0)

const PRESET := {
	"kecil":  { "durasi": 0.4, "kekuatan": 0.35 },
	"sedang": { "durasi": 1.2, "kekuatan": 0.7 },
	"besar":  { "durasi": 3.0, "kekuatan": 1.0 },
}

var _tween: Tween
var _corner_tween: Tween
var _intensity := 0.0
var _corner := 0.0

func _ready() -> void:
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_intensity(0.0)
	_set_corner(CORNER_DEFAULT if CORNER_AKTIF_AWAL else 0.0)
	# Sambungkan ke signal Dialogic kalau Dialogic ada
	var d := get_node_or_null("/root/Dialogic")
	if d and d.has_signal("signal_event"):
		d.signal_event.connect(_on_dialogic_signal)

# --- Glitch tengah (per momen) ---
func play(nama: String = "sedang") -> void:
	var p: Dictionary = PRESET.get(nama, PRESET["sedang"])
	play_custom(p["durasi"], p["kekuatan"])

func play_custom(durasi: float, kekuatan: float) -> void:
	if _tween and _tween.is_valid():
		_tween.kill()
	_tween = create_tween()
	_tween.tween_method(_set_intensity, _intensity, kekuatan, durasi * 0.3)
	_tween.tween_method(_set_intensity, kekuatan, 0.0, durasi * 0.7)

# --- Glitch pojok (menetap) ---
# Contoh: Glitch.set_corner(0.8)       -> naikkan pelan
#         Glitch.set_corner(0.0)       -> matikan pelan
#         Glitch.set_corner(0.3, 0.0)  -> langsung, tanpa transisi
func set_corner(kekuatan: float, durasi: float = 0.5) -> void:
	if _corner_tween and _corner_tween.is_valid():
		_corner_tween.kill()
	if durasi <= 0.0:
		_set_corner(kekuatan)
		return
	_corner_tween = create_tween()
	_corner_tween.tween_method(_set_corner, _corner, kekuatan, durasi)

# --- Internal ---
func _set_intensity(v: float) -> void:
	_intensity = v
	rect.material.set_shader_parameter("intensity", v)
	_update_visible()

func _set_corner(v: float) -> void:
	_corner = v
	rect.material.set_shader_parameter("corner_strength", v)
	_update_visible()

func _update_visible() -> void:
	rect.visible = _intensity > 0.001 or _corner > 0.001

func _on_dialogic_signal(argument) -> void:
	var s := str(argument)
	if s.begins_with("glitch_"):
		play(s.trim_prefix("glitch_"))
	elif s == "pojok_on":
		set_corner(CORNER_DEFAULT)
	elif s == "pojok_off":
		set_corner(0.0)
