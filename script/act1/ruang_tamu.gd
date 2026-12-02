extends Node2D

const PINTU_TIMELINE := "res://dialog/act1/pintu_ruang_tamu.dtl"
const MASUK_TIMELINE := "res://dialog/act1/ruang_tamu_masuk.dtl"
const TV_TIMELINE := "res://dialog/act1/tv.dtl"

@onready var label_pintu: Label = $Pintu/Label
@onready var label_tv: Label = $tv/Label

var has_pintu := false
var has_tv_dialog := false


func _ready() -> void:
	label_pintu.visible = false
	label_tv.visible = false
	DoorNavigator.apply_spawn_marker(self, $player)
	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)

	if not Act1Progress.is_act1():
		return

	var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
	var sudah_tamu := bool(Dialogic.VAR.get_variable("sudah_ruang_tamu", false))
	if current_loop <= 2 and not sudah_tamu:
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

	if has_tv_dialog and Input.is_action_just_pressed("interact"):
		Dialogic.start(TV_TIMELINE)
	elif has_pintu and Input.is_action_just_pressed("interact"):
		DoorNavigator.start_door_dialog(PINTU_TIMELINE)


func _on_dialogic_signal(argument: Variant) -> void:
	if not Act1Progress.is_act1():
		return
	var sig := str(argument)
	if sig == "cek_ketukan":
		Act1Progress.cek_ketukan()
	elif sig == "akhir_act1_selesai":
		Act1Progress.reset_progress()
		AnimasiUi.ganti_scene("res://scene/mainmenu.tscn")
	else:
		DoorNavigator.handle_signal(argument)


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


func _on_area_2d_body_entered_tv(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		has_tv_dialog = true
		label_tv.visible = true


func _on_area_2d_body_exited_tv(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_tv_dialog = false
		label_tv.visible = false
