#BUAT NYIMPEN DATA GAME KIBALTNYA SYSTEM
extends Node

const GOOD_REQUIRED_ITEMS: Array[String] = []
const GOOD_MIN_SCORE := 5
const BAD_MAX_SCORE := 0

signal item_collected(id: String)
signal flag_changed(id: String, value: bool)

var items: Dictionary = {}
var flags: Dictionary = {}
var score: int = 0
var next_spawn: String = ""   # titik muncul pemain di ruangan berikutnya
var riwayat: Array[String] = []   # jejak pilihan di scene cerita bercabang


var target_spawn_marker: String = ""

func collect_item(id: String, value: int = 0) -> void:
	if items.has(id):
		return  # item yang sama tidak dihitung dua kali
	items[id] = true
	score += value
	item_collected.emit(id)

func has_item(id: String) -> bool:
	return items.has(id)

func set_flag(id: String, value: bool = true) -> void:
	flags[id] = value
	flag_changed.emit(id, value)

func get_flag(id: String) -> bool:
	return flags.get(id, false)

func get_ending() -> String:
	if get_flag("jujur_soal_surat") and score >= GOOD_MIN_SCORE:
		return "good"
	if get_flag("menyembunyikan_surat") or score <= BAD_MAX_SCORE:
		return "bad"
	return "neutral"
	
func reset() -> void:
	items.clear()
	flags.clear()
	score = 0
	next_spawn = ""
	riwayat.clear()

func add_score_once(id: String, value: int) -> void:
	if get_flag(id):
		return
	set_flag(id)
	score += value

# Dipakai story_scene.gd untuk mencatat pilihan player
func catat_pilihan(dari_scene: String, pilihan: String) -> void:
	riwayat.append("%s -> %s" % [dari_scene.get_file(), pilihan])


# --- Save / Load ---
# Kalau nanti menambah variabel baru yang harus tersimpan,
# tambahkan di dua fungsi ini saja.
func serialize() -> Dictionary:
	return {
		"spawn": next_spawn,
		"items": items.duplicate(true),
		"flags": flags.duplicate(true),
		"score": score,
		"riwayat": riwayat.duplicate(),
	}

func deserialize(data: Dictionary) -> void:
	reset()
	items = data.get("items", {}).duplicate(true)
	flags = data.get("flags", {}).duplicate(true)
	score = int(data.get("score", 0))   # JSON menyimpan angka sebagai float
	next_spawn = str(data.get("spawn", ""))
	for r in data.get("riwayat", []):
		riwayat.append(str(r))
