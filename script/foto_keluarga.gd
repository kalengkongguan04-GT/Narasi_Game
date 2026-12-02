extends StaticBody2D

const FOTO_TIMELINE := "res://dialog/act1/A1_obj_foto_keluarga.dtl"
const ULANG_TIMELINE := "res://dialog/act1/A1_obj_ulang.dtl"

var foto_keluarga_interact = false

@onready var label = $Label


func _ready() -> void:
	label.visible = false


func _process(_delta: float) -> void:
	if not Act1Progress.is_act1() or DoorNavigator.is_busy():
		return
	if foto_keluarga_interact and Input.is_action_just_pressed("interact"):
		if not Act1Progress.foto_keluarga_sudah:
			Act1Progress.foto_keluarga_sudah = true
			Dialogic.start(FOTO_TIMELINE)
		else:
			Dialogic.start(ULANG_TIMELINE)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		foto_keluarga_interact = true
		label.visible = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		foto_keluarga_interact = false
		label.visible = false
