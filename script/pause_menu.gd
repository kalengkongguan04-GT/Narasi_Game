extends CanvasLayer
# Didaftarkan sebagai Autoload dengan nama "PauseMenu"
#
# Tekan Esc (ui_cancel) saat bermain untuk membuka/menutup menu pause.
# Menu ini otomatis tidak aktif di scene yang ada di NO_PAUSE_SCENES.

const MAIN_MENU_SCENE := "res://scene/mainmenu.tscn"

# Ganti dengan lokasi file-mu (klik kanan file di FileSystem > Copy Path).
# Kalau file tidak ditemukan, menu tetap jalan dengan tampilan polos.
const THEME_PATH := "res://Asset/UI UX/Pause Menu/PAUSE.tres"
const BG_PATH := "res://Asset/UI UX/Pause Menu/Asset 10.png"

# --- Ukuran dan posisi (ubah angkanya sambil dicoba) ---
const BUTTON_WIDTH := 400       # lebar tombol (piksel)
const BUTTON_HEIGHT := 68      # tinggi tombol
const BUTTON_SPACING := 32     # jarak antar tombol
const TITLE_GAP := 40           # jarak antara tulisan PAUSE dan tombol pertama
const CONTENT_OFFSET_Y := 0     # geser seluruh isi ke bawah (negatif = ke atas)
const SHOW_SETTINGS_BUTTON := false   # desainmu hanya punya Continue, Restart, Back

# Scene yang tidak boleh di-pause. Tambahkan path scene lain di sini,
# misalnya layar ending: "res://scene/Eding_.tscn"
const NO_PAUSE_SCENES: Array[String] = [
	MAIN_MENU_SCENE,
]

var _root: Control
var _continue_button: Button
var _is_closing: bool = false


func _ready() -> void:
	layer = 20
	process_mode = Node.PROCESS_MODE_ALWAYS   # tetap jalan saat game di-pause
	_build_ui()
	_root.visible = false


func _build_ui() -> void:
	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_root)

	# Pasang Theme (tombol, font, warna) kalau filenya ada
	if ResourceLoader.exists(THEME_PATH):
		_root.theme = load(THEME_PATH)

	# Latar: pakai gambar kalau ada, kalau tidak pakai warna gelap
	if ResourceLoader.exists(BG_PATH):
		var bg := TextureRect.new()
		bg.texture = load(BG_PATH)
		bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		bg.set_anchors_preset(Control.PRESET_FULL_RECT)
		_root.add_child(bg)
	else:
		var dim := ColorRect.new()
		dim.color = Color(0, 0, 0, 0.7)
		dim.set_anchors_preset(Control.PRESET_FULL_RECT)
		_root.add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	center.offset_top = CONTENT_OFFSET_Y * 2   # dikali 2 karena isi berada di tengah area
	_root.add_child(center)

	var vbox := VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(BUTTON_WIDTH, 0)
	vbox.add_theme_constant_override("separation", BUTTON_SPACING)
	center.add_child(vbox)

	var title := Label.new()
	title.text = "PAUSE"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(title)

	var gap := Control.new()
	gap.custom_minimum_size = Vector2(0, TITLE_GAP)
	vbox.add_child(gap)

	_continue_button = _add_button(vbox, "Continue", resume)
	_add_button(vbox, "Restart", _on_restart_pressed)
	if SHOW_SETTINGS_BUTTON:
		_add_button(vbox, "Settings", _on_settings_pressed)
	_add_button(vbox, "Back", _on_back_pressed)


func _add_button(parent: Control, text: String, callback: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(BUTTON_WIDTH, BUTTON_HEIGHT)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.pressed.connect(callback)
	parent.add_child(button)
	return button


# --- Buka / tutup ---
func open_pause() -> void:
	_root.visible = true
	get_tree().paused = true
	_continue_button.grab_focus()


func resume() -> void:
	_root.visible = false
	get_tree().paused = false


func _can_pause() -> bool:
	var scene := get_tree().current_scene
	if scene == null:
		return false
	return not NO_PAUSE_SCENES.has(scene.scene_file_path)


func _unhandled_input(event: InputEvent) -> void:
	if _is_closing or not event.is_action_pressed("ui_cancel"):
		return
	if _root.visible:
		resume()
		get_viewport().set_input_as_handled()
	elif _can_pause():
		open_pause()
		get_viewport().set_input_as_handled()


# --- Tombol ---
func _on_restart_pressed() -> void:
	if _is_closing:
		return
	_is_closing = true
	resume()
	Act1Progress.cancel_active_flows()
	_stop_effects(false)
	await _stop_dialogic()
	get_tree().reload_current_scene()
	_is_closing = false


func _on_settings_pressed() -> void:
	var menu := SettingsMenuUI.new()
	menu.closed.connect(func(): _continue_button.grab_focus())
	add_child(menu)


func _on_back_pressed() -> void:
	if _is_closing:
		return
	_is_closing = true
	resume()
	Act1Progress.reset_progress()
	_stop_effects(true)
	await _stop_dialogic()
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)
	_is_closing = false


func _stop_effects(stop_music: bool) -> void:
	var glitch := get_node_or_null("/root/Glitch")
	if glitch != null and glitch.has_method("stop_all"):
		glitch.stop_all()
	if stop_music:
		var audio_manager := get_node_or_null("/root/AudioManager")
		if audio_manager != null and audio_manager.has_method("stop_bgm"):
			audio_manager.stop_bgm(0.2)


func _stop_dialogic() -> void:
	var dialogic := get_node_or_null("/root/Dialogic")
	if dialogic == null:
		return
	if "paused" in dialogic:
		dialogic.paused = false
	if dialogic.has_method("end_timeline"):
		await dialogic.end_timeline(true)
	if dialogic.has_method("clear"):
		await dialogic.clear(1)
	if "Styles" in dialogic and dialogic.Styles != null and dialogic.Styles.has_method("get_layout_node"):
		var layout: Node = dialogic.Styles.get_layout_node()
		if is_instance_valid(layout):
			if layout.get_parent() != null:
				layout.get_parent().remove_child(layout)
			layout.queue_free()
