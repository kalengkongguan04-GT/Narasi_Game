extends Node2D

const PINTU_TIMELINE := "res://dialog/act1/pintu_ruang_kerja.dtl"

@onready var label_kalender = $kalender/Label
@onready var label_pintu = $Pintu/Label

var has_kalender_dialog = false
var has_pintu = false


func _ready() -> void:
	label_kalender.visible = false
	label_pintu.visible = false
	DoorNavigator.apply_spawn_marker(self, $player)
	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)


func _exit_tree() -> void:
	if Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _process(_delta: float) -> void:
	if DoorNavigator.is_busy():
		return

	if has_kalender_dialog and Input.is_action_just_pressed("interact"):
		Dialogic.start("kalender")

	if has_pintu and Input.is_action_just_pressed("interact"):
		DoorNavigator.start_door_dialog(PINTU_TIMELINE)


func _on_dialogic_signal(argument: Variant) -> void:
	DoorNavigator.handle_signal(argument)


#============== code node area =====================
func _on_area_2d_body_entered_kalender(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_kalender_dialog = true
		label_kalender.visible = true


func _on_area_2d_body_exited_kalender(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_kalender_dialog = false
		label_kalender.visible = false


#============= code node pintu
func _on_area_2d_body_entered_pintu(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_pintu = true
		label_pintu.visible = true


func _on_area_2d_body_exited_pintu(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_pintu = false
		label_pintu.visible = false
