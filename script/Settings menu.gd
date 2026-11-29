class_name SettingsMenuUI
extends CanvasLayer
## Menu Settings dengan posisi dan ukuran tetap (sesuai spesifikasi desain 1920x1080).
## Seluruh UI dibuat lewat kode, tidak perlu scene.
## Pakai: var m := SettingsMenuUI.new(); add_child(m)

signal closed

# Ganti dengan lokasi file-mu (klik kanan file di FileSystem > Copy Path)
const THEME_PATH := "res://Asset/UI UX/Setting/settings_theme.tres"
const BG_PATH := "res://Asset/UI UX/Setting/BG.png"

# Ukuran kanvas desain. Harus sama dengan Project Settings > Display > Window > Size
# (Viewport Width 1920, Viewport Height 1080, Stretch Mode = canvas_items).
const DESIGN_SIZE := Vector2(1920, 1080)

# Semua posisi di bawah adalah titik TENGAH elemen pada kanvas 1920x1080.
const MUSIC_SLIDER_CENTER := Vector2(960, 350)
const SFX_SLIDER_CENTER := Vector2(960, 630)
const SLIDER_SIZE := Vector2(670, 32)

const BACK_CENTER := Vector2(960, 832)
const BACK_SIZE := Vector2(210, 90)

# Posisi tulisan "Music Volume" / "SFX Volume": rata kiri dengan slider,
# dan sekian piksel di atas titik tengah slider. Ubah kalau kurang pas.
const LABEL_ABOVE := 70

# Ukuran gagang slider (belah ketupat) dalam piksel
const GRABBER_SIZE := 42


var _first_slider: HSlider


func _ready() -> void:
	layer = 30   # di atas main menu dan pause menu
	process_mode = Node.PROCESS_MODE_ALWAYS   # tetap jalan saat game di-pause

	var viewport_size := get_viewport().get_visible_rect().size
	if viewport_size != DESIGN_SIZE:
		push_warning("SettingsMenuUI: ukuran viewport %s tidak sama dengan %s. " % [viewport_size, DESIGN_SIZE]
				+ "Atur Project Settings > Display > Window supaya posisi pas.")

	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(root)

	# Pasang Theme kalau filenya ada
	if ResourceLoader.exists(THEME_PATH):
		root.theme = load(THEME_PATH)

	# Latar: pakai gambar kalau ada, kalau tidak pakai warna gelap
	if ResourceLoader.exists(BG_PATH):
		var bg := TextureRect.new()
		bg.texture = load(BG_PATH)
		bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		bg.set_anchors_preset(Control.PRESET_FULL_RECT)
		root.add_child(bg)
	else:
		var dim := ColorRect.new()
		dim.color = Color(0, 0, 0, 0.65)
		dim.set_anchors_preset(Control.PRESET_FULL_RECT)
		root.add_child(dim)

	_first_slider = _add_slider(root, "Music Volume", MUSIC_SLIDER_CENTER,
			AudioSettings.music_volume, AudioSettings.set_music_volume)
	_add_slider(root, "SFX Volume", SFX_SLIDER_CENTER,
			AudioSettings.sfx_volume, AudioSettings.set_sfx_volume)

	var back := Button.new()
	back.text = "Back"
	back.pressed.connect(_close)
	root.add_child(back)
	_place(back, BACK_CENTER, BACK_SIZE)

	_first_slider.grab_focus()


# Taruh sebuah Control dengan titik tengahnya di 'center'.
# Ukuran tidak akan lebih kecil dari ukuran minimal bawaannya.
func _place(control: Control, center: Vector2, wanted_size: Vector2) -> void:
	var s := wanted_size.max(control.get_combined_minimum_size())
	control.size = s
	control.position = center - s / 2.0


func _add_slider(parent: Control, label_text: String, center: Vector2,
		start_value: float, on_change: Callable) -> HSlider:
	var label := Label.new()
	label.text = label_text
	label.position = Vector2(center.x - SLIDER_SIZE.x / 2.0, center.y - LABEL_ABOVE)
	parent.add_child(label)

	var slider := HSlider.new()
	slider.min_value = 0.0
	slider.max_value = 1.0
	slider.step = 0.05
	slider.value = start_value   # diset sebelum connect supaya tidak memicu callback
	slider.value_changed.connect(on_change)
	slider.drag_ended.connect(func(_changed: bool): AudioSettings.save_settings())
	parent.add_child(slider)
	_shrink_grabber(slider)
	_place(slider, center, SLIDER_SIZE)
	return slider


# Perkecil gambar gagang dari Theme ke GRABBER_SIZE tanpa mengubah file aslinya.
# Pakai interpolasi Nearest supaya tetap tajam untuk pixel art.
func _shrink_grabber(slider: HSlider) -> void:
	for icon_name in ["grabber", "grabber_highlight", "grabber_disabled"]:
		if not slider.has_theme_icon(icon_name):
			continue
		var tex := slider.get_theme_icon(icon_name)
		var img := tex.get_image() if tex != null else null
		if img == null:
			continue
		if img.is_compressed():
			img.decompress()
		img.resize(GRABBER_SIZE, GRABBER_SIZE, Image.INTERPOLATE_NEAREST)
		slider.add_theme_icon_override(icon_name, ImageTexture.create_from_image(img))


func _close() -> void:
	AudioSettings.save_settings()
	closed.emit()
	queue_free()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_close()
		get_viewport().set_input_as_handled()
