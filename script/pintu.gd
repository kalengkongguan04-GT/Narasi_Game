extends Node2D

const PINTU_TIMELINE := "res://dialog/act1/pintu_kamar.dtl"
const KABUR_TIMELINE := "res://dialog/act1/kabur.dtl"

@onready var label = $Label
var door_interact = false


func _ready() -> void:
	label.visible = false
	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)


func _exit_tree() -> void:
	if Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _process(_delta: float) -> void:
	if not Act1Progress.is_act1() or DoorNavigator.is_busy():
		return
	if door_interact and Input.is_action_just_pressed("interact"):
		var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
		if current_loop == 4:
			Act1Progress.jalankan_kabur_loop4(KABUR_TIMELINE)
		else:
			DoorNavigator.start_door_dialog(PINTU_TIMELINE)


func _on_dialogic_signal(argument: Variant) -> void:
	if not Act1Progress.is_act1():
		return
	DoorNavigator.handle_signal(argument)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		label.visible = true
		door_interact = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		label.visible = false
		door_interact = false
