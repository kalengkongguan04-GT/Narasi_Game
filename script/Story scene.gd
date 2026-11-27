extends Control
## Script generik untuk SEMUA scene cerita.
## Isi narasi, teks pilihan, dan scene tujuan lewat Inspector.

@export_multiline var narasi: String = ""
@export var teks_pilihan: Array[String] = []
@export_file("*.tscn") var scene_tujuan: Array[String] = []

@onready var label_narasi: Label = $VBoxContainer/Narasi
@onready var kotak_pilihan: VBoxContainer = $VBoxContainer/Pilihan


func _ready() -> void:
	# Autosave: catat scene ini sebagai posisi terakhir player.
	# (Otomatis dilewati kalau game tidak dimulai dari main menu, mis. test pakai F6.)
	SaveManager.save_game(scene_file_path)

	if teks_pilihan.size() != scene_tujuan.size():
		push_error("Jumlah teks_pilihan dan scene_tujuan harus sama!")
		return

	label_narasi.text = narasi

	for i in teks_pilihan.size():
		var tombol := Button.new()
		tombol.text = teks_pilihan[i]
		tombol.pressed.connect(_on_pilihan_dipilih.bind(i))
		kotak_pilihan.add_child(tombol)


func _on_pilihan_dipilih(index: int) -> void:
	GameState.catat_pilihan(scene_file_path, teks_pilihan[index])
	get_tree().change_scene_to_file(scene_tujuan[index])
