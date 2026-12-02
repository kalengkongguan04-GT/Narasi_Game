extends Node2D


func _ready() -> void:
	Dialogic.signal_event.connect(_on_dialogic_signal)
	Dialogic.start("res://dialog/act1/pintu_kamar.dtl")


func _on_dialogic_signal(argument: Variant) -> void:
	print("SIGNAL DITERIMA: ", argument)
