extends Node2D

const PINTU_TIMELINE := "res://dialog/act1/A1_sys_pintu_ruang_kerja.dtl"
const ML1_RK_TIMELINE := "res://dialog/act1/A1_ML1_RK.dtl"
const KOMPUTER_LOOP1_TIMELINE := "res://dialog/act1/A1_obj_komputer_loop1.dtl"
const ML2_RK_TIMELINE := "res://dialog/act1/A1_ML2_RK.dtl"
const KOMPUTER_LOOP3_TIMELINE := "res://dialog/act1/A1_15_komputer_loop3.dtl"
const KALENDER_TIMELINE := "res://dialog/act1/A1_obj_kalender.dtl"
const LEMARI_TIMELINE := "res://dialog/act1/A1_obj_lemari.dtl"
const ULANG_TIMELINE := "res://dialog/act1/A1_obj_ulang.dtl"

@onready var label_kalender: Label = $kalender/Label
@onready var label_komputer: Label = $komputer/Label
@onready var label_pintu: Label = $Pintu/Label
@onready var label_lemari: Label = $lemari/Label

var has_kalender_dialog := false
var has_komputer_dialog := false
var has_pintu := false
var has_lemari_dialog := false


func _ready() -> void:
	label_kalender.visible = false
	label_komputer.visible = false
	label_pintu.visible = false
	label_lemari.visible = false

	var lemari_area := get_node_or_null("lemari/Area2D") as Area2D
	if lemari_area != null:
		if not lemari_area.body_entered.is_connected(_on_area_2d_body_entered_lemari):
			lemari_area.body_entered.connect(_on_area_2d_body_entered_lemari)
		if not lemari_area.body_exited.is_connected(_on_area_2d_body_exited_lemari):
			lemari_area.body_exited.connect(_on_area_2d_body_exited_lemari)

	DoorNavigator.apply_spawn_marker(self, $player)
	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)

	if not Act1Progress.is_act1():
		return

	Act1Progress.set_npc_visible(self, ["MCMasaLalu"], false)

	var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
	if current_loop == 1 and not Act1Progress.ml1_rk_sudah:
		Act1Progress.ml1_rk_sudah = true
		while not Act1Progress.is_dialogic_idle():
			await get_tree().process_frame
		if is_inside_tree():
			Dialogic.start(ML1_RK_TIMELINE)


func _exit_tree() -> void:
	if Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _process(_delta: float) -> void:
	if not Act1Progress.is_act1() or DoorNavigator.is_busy():
		return

	if has_komputer_dialog and Input.is_action_just_pressed("interact"):
		_interact_komputer()
	elif has_kalender_dialog and Input.is_action_just_pressed("interact"):
		if not Act1Progress.kalender_sudah:
			Act1Progress.kalender_sudah = true
			Dialogic.start(KALENDER_TIMELINE)
		else:
			Dialogic.start(ULANG_TIMELINE)
	elif has_lemari_dialog and Input.is_action_just_pressed("interact"):
		if not Act1Progress.lemari_sudah:
			Act1Progress.lemari_sudah = true
			Dialogic.start(LEMARI_TIMELINE)
		else:
			Dialogic.start(ULANG_TIMELINE)
	elif has_pintu and Input.is_action_just_pressed("interact"):
		DoorNavigator.start_door_dialog(PINTU_TIMELINE)


func _interact_komputer() -> void:
	if Act1Progress.komputer_loop_sudah:
		return
	var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
	if current_loop == 1:
		Act1Progress.komputer_loop_sudah = true
		has_komputer_dialog = false
		label_komputer.visible = false
		Dialogic.start(KOMPUTER_LOOP1_TIMELINE)
	elif current_loop == 2:
		Act1Progress.komputer_loop_sudah = true
		Act1Progress.ml2_rk_sudah = true
		has_komputer_dialog = false
		label_komputer.visible = false
		Dialogic.start(ML2_RK_TIMELINE)
	elif current_loop == 3 and Act1Progress.ketukan_sudah_terjadi:
		Act1Progress.komputer_loop_sudah = true
		has_komputer_dialog = false
		label_komputer.visible = false
		Dialogic.start(KOMPUTER_LOOP3_TIMELINE)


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
	if not Act1Progress.is_act1() or Act1Progress.komputer_loop_sudah:
		return
	var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
	if (current_loop == 3 and not Act1Progress.ketukan_sudah_terjadi) or current_loop >= 4:
		return
	if body.is_in_group("player"):
		has_komputer_dialog = true
		label_komputer.visible = true


func _on_area_2d_body_exited_komputer(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_komputer_dialog = false
		label_komputer.visible = false


func _on_area_2d_body_entered_lemari(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		has_lemari_dialog = true
		label_lemari.visible = true


func _on_area_2d_body_exited_lemari(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_lemari_dialog = false
		label_lemari.visible = false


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
