extends Node2D

const PINTU_TIMELINE := "res://dialog/act1/pintu_ruang_kerja.dtl"
const MASUK_TIMELINE := "res://dialog/act1/ruang_kerja_masuk.dtl"
const KOMPUTER_TIMELINE := "res://dialog/act1/komputer.dtl"
const KALENDER_TIMELINE := "res://dialog/act1/kalender.dtl"

@onready var label_kalender: Label = $kalender/Label
@onready var label_komputer: Label = $komputer/Label
@onready var label_pintu: Label = $Pintu/Label

var has_kalender_dialog := false
var has_komputer_dialog := false
var has_pintu := false


func _ready() -> void:
	label_kalender.visible = false
	label_komputer.visible = false
	label_pintu.visible = false
	DoorNavigator.apply_spawn_marker(self, $player)
	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)

	if not Act1Progress.is_act1():
		return

	var komputer_dibaca := bool(Dialogic.VAR.get_variable("komputer_dibaca", false))
	var kalender_dilihat := bool(Dialogic.VAR.get_variable("kalender_dilihat", false))
	if not komputer_dibaca and not kalender_dilihat:
		while not Act1Progress.is_dialogic_idle():
			await get_tree().process_frame
		if is_inside_tree():
			Dialogic.start(MASUK_TIMELINE)


func _exit_tree() -> void:
	if Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _process(_delta: float) -> void:
	if not Act1Progress.is_act1() or DoorNavigator.is_busy():
		return

	if has_komputer_dialog and Input.is_action_just_pressed("interact"):
		Dialogic.start(KOMPUTER_TIMELINE)
	elif has_kalender_dialog and Input.is_action_just_pressed("interact"):
		Dialogic.start(KALENDER_TIMELINE)
	elif has_pintu and Input.is_action_just_pressed("interact"):
		DoorNavigator.start_door_dialog(PINTU_TIMELINE)


func _on_dialogic_signal(argument: Variant) -> void:
	if not Act1Progress.is_act1():
		return
	var sig := str(argument)
	if sig == "cek_ketukan":
		Act1Progress.cek_ketukan()
	elif sig == "komputer_loop3_selesai":
		Act1Progress.jalankan_monolog_kamar_loop3()
	else:
		DoorNavigator.handle_signal(argument)


#============== code node area =====================
func _on_area_2d_body_entered_kalender(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		has_kalender_dialog = true
		label_kalender.visible = true


func _on_area_2d_body_exited_kalender(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_kalender_dialog = false
		label_kalender.visible = false


func _on_area_2d_body_entered_komputer(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		has_komputer_dialog = true
		label_komputer.visible = true


func _on_area_2d_body_exited_komputer(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_komputer_dialog = false
		label_komputer.visible = false


#============= code node pintu
func _on_area_2d_body_entered_pintu(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		has_pintu = true
		label_pintu.visible = true


func _on_area_2d_body_exited_pintu(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_pintu = false
		label_pintu.visible = false
