extends Control

# Pilih scene langsung di Inspector (klik node root menu, lihat bagian Script Variables).
@export_file("*.tscn") var game_scene: String = ""       # ruangan pertama saat New Game
@export_file("*.tscn") var credit_scene: String = ""     # opsional
@export_file("*.tscn") var settings_scene: String = ""   # opsional

@onready var popup: CanvasLayer = %startpopup
@onready var continue_button: Button = %continue
@onready var newgame_button: Button = %newgame

# Tombol "load" bersifat opsional: kalau belum ditambahkan di scene, script tetap jalan.
@onready var load_button: Button = get_node_or_null("%load")


func _ready() -> void:
	_clear_residual_dialogic()
	popup.visible = false

	%start.pressed.connect(_on_start_pressed)
	%exit.pressed.connect(_on_exit_pressed)
	%settings.pressed.connect(_on_settings_pressed)
	%Credit.pressed.connect(_on_credit_pressed)

	continue_button.pressed.connect(_on_continue_pressed)
	newgame_button.pressed.connect(_on_newgame_pressed)
	%back.pressed.connect(_close_popup)

	if load_button:
		load_button.pressed.connect(_open_load_menu)
		load_button.disabled = not SaveManager.has_save()

	%start.grab_focus()


func _clear_residual_dialogic() -> void:
	var dialogic := get_node_or_null("/root/Dialogic")
	if dialogic == null:
		return
	if "Styles" in dialogic and dialogic.Styles != null and dialogic.Styles.has_method("has_active_layout_node"):
		if dialogic.Styles.has_active_layout_node():
			var layout: Node = dialogic.Styles.get_layout_node()
			if is_instance_valid(layout):
				if layout.get_parent() != null:
					layout.get_parent().remove_child(layout)
				layout.queue_free()
	if dialogic.current_timeline != null and dialogic.has_method("end_timeline"):
		dialogic.end_timeline(true)


# --- Menu utama ---
func _on_start_pressed() -> void:
	if not SaveManager.has_save():
		# Belum ada save: langsung mulai game baru
		_start_new_game()
		return

	# Sudah ada save: tampilkan pilihan Continue / New Game
	popup.visible = true
	continue_button.grab_focus()


func _on_settings_pressed() -> void:
	var menu := SettingsMenuUI.new()
	menu.closed.connect(func(): %settings.grab_focus())
	add_child(menu)


func _on_credit_pressed() -> void:
	_go_to(credit_scene, "credit_scene")


func _on_exit_pressed() -> void:
	get_tree().quit()


# --- Menu Load (pilih slot) ---
func _open_load_menu() -> void:
	var menu := LoadMenuUI.new()
	menu.slot_selected.connect(_on_slot_selected)
	menu.closed.connect(func(): if load_button: load_button.grab_focus())
	add_child(menu)


func _on_slot_selected(slot: int) -> void:
	if not SaveManager.load_game(slot):
		push_error("mainmenu: gagal membaca save slot %d" % slot)
		return
	_go_to_saved_room()


# --- Popup Continue / New Game ---
func _on_continue_pressed() -> void:
	# Continue = save yang paling baru disimpan
	if not SaveManager.load_game(SaveManager.get_latest_slot()):
		# Save gagal dibaca: mulai dari awal saja
		_start_new_game()
		return
	_go_to_saved_room()


func _on_newgame_pressed() -> void:
	_start_new_game()


func _close_popup() -> void:
	popup.visible = false
	%start.grab_focus()


# --- Fungsi bantu ---
func _go_to_saved_room() -> void:
	var room: String = SaveManager.get_saved_room()
	if room.is_empty() or not ResourceLoader.exists(room):
		room = game_scene   # cadangan kalau ruangan tersimpan tidak ditemukan
	_go_to(room, "game_scene")


func _start_new_game() -> void:
	if game_scene.is_empty():
		push_error("mainmenu: 'game_scene' belum diisi di Inspector!")
		return
	Act1Progress.reset_progress()
	SaveManager.new_game(game_scene)
	_go_to(game_scene, "game_scene")


# Pindah scene dengan pengecekan supaya tidak error kalau kosong/salah
func _go_to(path: String, label: String) -> void:
	if path.is_empty():
		push_warning("mainmenu: '%s' belum diisi di Inspector." % label)
		return
	if not ResourceLoader.exists(path):
		push_error("mainmenu: file scene tidak ditemukan: " + path)
		return
	get_tree().change_scene_to_file(path)


# Esc menutup popup
func _unhandled_input(event: InputEvent) -> void:
	if popup.visible and event.is_action_pressed("ui_cancel"):
		_close_popup()
		get_viewport().set_input_as_handled()
