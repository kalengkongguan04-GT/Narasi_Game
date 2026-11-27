extends Node
# Didaftarkan sebagai Autoload dengan nama "SaveManager"
# (Project > Project Settings > Globals > Autoload)
#
# Sistem save multi-slot (JSON). API lama tetap sama:
# has_save(), new_game(room), save_game(room), load_game(), get_saved_room()

const SLOT_COUNT := 3
const SAVE_VERSION := 1
const OLD_SAVE_PATH := "user://savegame.json"   # save lama (1 slot), otomatis dipindah ke slot 1

# Data save terakhir yang dibaca/ditulis
var data: Dictionary = {}

var current_slot: int = 1
# true setelah New Game / Load dari main menu. Selama false, save_game() tidak menulis apa-apa,
# jadi test scene dengan F6 tidak menimpa save-mu.
var session_active: bool = false


func _ready() -> void:
	_migrate_old_save()


# --- Pengecekan ---
func _slot_path(slot: int) -> String:
	return "user://save_slot_%d.json" % slot

func has_slot(slot: int) -> bool:
	return FileAccess.file_exists(_slot_path(slot))

# Cek apakah ada save di slot mana pun
func has_save() -> bool:
	for i in range(1, SLOT_COUNT + 1):
		if has_slot(i):
			return true
	return false

func _first_empty_slot() -> int:
	for i in range(1, SLOT_COUNT + 1):
		if not has_slot(i):
			return i
	return -1

# Slot dengan waktu simpan paling baru (0 kalau tidak ada save)
func get_latest_slot() -> int:
	var best_slot := 0
	var best_time := -1.0
	for i in range(1, SLOT_COUNT + 1):
		var d := _read_slot(i)
		if d.is_empty():
			continue
		var t: float = d.get("saved_unix", 0.0)
		if t > best_time:
			best_time = t
			best_slot = i
	return best_slot

# Info ringkas satu slot untuk menu Load
func get_slot_info(slot: int) -> Dictionary:
	var d := _read_slot(slot)
	if d.is_empty():
		return {"exists": false}
	var room: String = str(d.get("room", ""))
	return {
		"exists": true,
		"room": room,
		"title": room.get_file().get_basename().capitalize(),
		"time": str(d.get("saved_text", "")),
	}


# --- Aksi utama ---
# Mulai game baru: kosongkan GameState lalu simpan data awal.
# Tanpa argumen slot, dipakai slot kosong pertama (kalau penuh, slot terakhir dipakai ditimpa).
func new_game(first_room: String, slot: int = -1) -> void:
	if slot == -1:
		slot = _first_empty_slot()
		if slot == -1:
			slot = current_slot
	current_slot = slot
	GameState.reset()
	data = {}
	session_active = true
	save_game(first_room)

# Simpan kondisi GameState + ruangan tujuan ke slot yang sedang aktif.
# Panggil dengan nama scene ruangan yang akan dimasuki pemain.
func save_game(room: String = "") -> void:
	if not session_active:
		return
	if not room.is_empty():
		data["room"] = room
	if str(data.get("room", "")).is_empty():
		return

	data["version"] = SAVE_VERSION
	data.merge(GameState.serialize(), true)
	data["saved_unix"] = Time.get_unix_time_from_system()
	data["saved_text"] = Time.get_datetime_string_from_system(false, true)

	if not _write_slot(current_slot, data):
		push_error("Gagal menyimpan slot %d" % current_slot)

# Baca save lalu pulihkan ke GameState. Hasil true kalau berhasil.
# slot = 0: pakai slot yang sedang aktif, atau save terbaru kalau belum ada sesi.
func load_game(slot: int = 0) -> bool:
	if slot == 0:
		if session_active and has_slot(current_slot):
			slot = current_slot
		else:
			slot = get_latest_slot()
	if slot == 0:
		return false

	var parsed := _read_slot(slot)
	if parsed.is_empty():
		push_error("File save rusak atau formatnya salah.")
		return false

	data = parsed
	current_slot = slot
	GameState.deserialize(data)
	session_active = true
	return true

# Nama scene ruangan terakhir yang tersimpan ("" kalau belum ada)
func get_saved_room() -> String:
	return str(data.get("room", ""))

func delete_slot(slot: int) -> void:
	if has_slot(slot):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(_slot_path(slot)))


# --- Internal ---
func _read_slot(slot: int) -> Dictionary:
	if not has_slot(slot):
		return {}
	var file := FileAccess.open(_slot_path(slot), FileAccess.READ)
	if file == null:
		push_error("Gagal membaca save: " + str(FileAccess.get_open_error()))
		return {}
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	return parsed if parsed is Dictionary else {}

func _write_slot(slot: int, content: Dictionary) -> bool:
	var file := FileAccess.open(_slot_path(slot), FileAccess.WRITE)
	if file == null:
		push_error("Gagal menyimpan: " + str(FileAccess.get_open_error()))
		return false
	file.store_string(JSON.stringify(content))
	return true

# Kalau masih ada save lama (user://savegame.json) dan belum ada slot apa pun,
# pindahkan jadi Slot 1 supaya progres lama tidak hilang.
func _migrate_old_save() -> void:
	if not FileAccess.file_exists(OLD_SAVE_PATH) or has_save():
		return
	var file := FileAccess.open(OLD_SAVE_PATH, FileAccess.READ)
	if file == null:
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if not (parsed is Dictionary):
		return

	var old_time := FileAccess.get_modified_time(OLD_SAVE_PATH)
	var bias_minutes: int = Time.get_time_zone_from_system().get("bias", 0)
	parsed["saved_unix"] = float(old_time)
	parsed["saved_text"] = Time.get_datetime_string_from_unix_time(old_time + bias_minutes * 60, true)

	if _write_slot(1, parsed):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(OLD_SAVE_PATH))
