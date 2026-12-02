extends StaticBody2D

const CERMIN_TIMELINE := "res://dialog/act1/A1_obj_cermin.dtl"
const ULANG_TIMELINE := "res://dialog/act1/A1_obj_ulang.dtl"

@onready var label = $Label
var cermin_interact = false


func _ready() -> void:
	label.visible = false


func _process(_delta: float) -> void:
	if not Act1Progress.is_act1() or DoorNavigator.is_busy():
		return
	if cermin_interact and Input.is_action_just_pressed("interact"):
		if not Act1Progress.cermin_sudah:
			Act1Progress.cermin_sudah = true
			Dialogic.start(CERMIN_TIMELINE)
		else:
			Dialogic.start(ULANG_TIMELINE)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		cermin_interact = true
		label.visible = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		cermin_interact = false
		label.visible = false
