class_name SettingsMenuUI
extends CanvasLayer
## Menu Settings sederhana: slider Music, slider SFX, tombol Back.
## Seluruh UI dibuat lewat kode, tidak perlu scene.
## Pakai: var m := SettingsMenuUI.new(); add_child(m)

signal closed

# Ganti dengan lokasi theme-mu (klik kanan file di FileSystem > Copy Path)
const THEME_PATH := "res://Asset/UI UX/Setting/settings_theme.tres"
const BG_PATH := "res://Asset/UI UX/Setting/BG.png"

# Ukuran gagang slider (belah ketupat) dalam piksel. Kecilkan/besarkan sesuai selera.
const GRABBER_SIZE := 42
# Ukuran tombol Back dalam piksel (lebar x tinggi minimal)
const BACK_WIDTH := 160
const BACK_HEIGHT := 44
# Jarak kosong antara slider terakhir dan tombol Back
const BACK_GAP := 24
# Geser seluruh isi menu ke bawah (piksel). Nilai negatif = geser ke atas.
const CONTENT_OFFSET_Y := 40

var _first_slider: HSlider


func _ready() -> void:
	layer = 30   # di atas main menu dan pause menu
	process_mode = Node.PROCESS_MODE_ALWAYS   # tetap jalan saat game di-pause

	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(root)

	# Pasang Theme kalau filenya ada
	var ui_theme: Theme = null
	if ResourceLoader.exists(THEME_PATH):
		ui_theme = load(THEME_PATH)
		root.theme = ui_theme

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

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(center)

	var panel := PanelContainer.new()
	center.add_child(panel)

	# Panel polos hanya dipakai kalau Theme belum punya gambar panel,
	# supaya menu tidak tembus pandang.
	var theme_has_panel := ui_theme != null and ui_theme.has_stylebox("panel", "PanelContainer")
	if ResourceLoader.exists(BG_PATH):
		# Gambar latar sudah berisi panel, jadi panel dari kode dibuat transparan
		panel.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	elif not theme_has_panel:
		var style := StyleBoxFlat.new()
		style.bg_color = Color(0.1, 0.1, 0.12, 0.95)
		style.set_corner_radius_all(8)
		panel.add_theme_stylebox_override("panel", style)

	var margin := MarginContainer.new()
	for side in ["left", "top", "right", "bottom"]:
		var amount := 24
		if side == "top":
			amount += CONTENT_OFFSET_Y * 2   # dikali 2 karena isi menu berada di tengah layar
		margin.add_theme_constant_override("margin_" + side, amount)
	panel.add_child(margin)

	var vbox := VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(380, 0)
	vbox.add_theme_constant_override("separation", 10)
	margin.add_child(vbox)

	_first_slider = _add_slider(vbox, "Music Volume", AudioSettings.music_volume,
			AudioSettings.set_music_volume)
	_add_slider(vbox, "SFX Volume", AudioSettings.sfx_volume,
			AudioSettings.set_sfx_volume)

	var gap := Control.new()
	gap.custom_minimum_size = Vector2(0, BACK_GAP)
	vbox.add_child(gap)

	var back := Button.new()
	back.text = "Back"
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	back.custom_minimum_size = Vector2(BACK_WIDTH, BACK_HEIGHT)
	back.pressed.connect(_close)
	vbox.add_child(back)

	_first_slider.grab_focus()


func _add_slider(parent: Control, label_text: String, start_value: float,
		on_change: Callable) -> HSlider:
	var label := Label.new()
	label.text = label_text
	parent.add_child(label)

	var slider := HSlider.new()
	slider.min_value = 0.0
	slider.max_value = 1.0
	slider.step = 0.05
	slider.value = start_value   # diset sebelum connect supaya tidak memicu callback
	slider.custom_minimum_size = Vector2(0, 24)
	slider.value_changed.connect(on_change)
	slider.drag_ended.connect(func(_changed: bool): AudioSettings.save_settings())
	parent.add_child(slider)
	_shrink_grabber(slider)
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
