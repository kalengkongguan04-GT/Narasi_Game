extends Node

@export_range(0.0, 1.0) var kekuatan: float = 0.5
@export var durasi_masuk: float = 0.5
@export var durasi_keluar: float = 0.0

func _ready() -> void:
	Glitch.corner_masuk(self, kekuatan, durasi_masuk)

func _exit_tree() -> void:
	Glitch.corner_keluar(self, durasi_keluar)
