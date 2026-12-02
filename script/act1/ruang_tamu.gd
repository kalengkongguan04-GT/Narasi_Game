extends Node2D

const PINTU_TIMELINE := "res://dialog/act1/pintu_ruang_tamu.dtl"

@onready var label_pintu: Label = $Pintu/Label
var has_pintu := false


func _ready() -> void:
	label_pintu.visible = false
	DoorNavigator.apply_spawn_marker(self, $player)
	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)


func _exit_tree() -> void:
	if Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _process(_delta: float) -> void:
	if has_pintu and Input.is_action_just_pressed("interact"):
		DoorNavigator.start_door_dialog(PINTU_TIMELINE)


func _on_dialogic_signal(argument: Variant) -> void:
	DoorNavigator.handle_signal(argument)


func _on_area_2d_body_entered_pintu(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_pintu = true
		label_pintu.visible = true


func _on_area_2d_body_exited_pintu(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_pintu = false
		label_pintu.visible = false
