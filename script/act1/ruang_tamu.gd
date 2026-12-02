extends Node2D

const PINTU_TIMELINE := "res://dialog/act1/A1_sys_pintu_ruang_tamu.dtl"
const ML1_RT_TIMELINE := "res://dialog/act1/A1_ML1_RT.dtl"
const ML2_RT_TIMELINE := "res://dialog/act1/A1_ML2_RT.dtl"
const TV_TIMELINE := "res://dialog/act1/A1_obj_tv.dtl"
const JAM_DINDING_TIMELINE := "res://dialog/act1/A1_obj_jam_dinding.dtl"
const PINTU_TERKUNCI_TIMELINE := "res://dialog/act1/A1_obj_pintu_terkunci.dtl"
const ULANG_TIMELINE := "res://dialog/act1/A1_obj_ulang.dtl"

@onready var label_pintu: Label = $Pintu/Label
@onready var label_tv: Label = $tv/Label
@onready var label_pintu_keluar: Label = $PintuKeluar/Label
@onready var label_jam_dinding: Label = $jam_dinding/Label

var has_pintu := false
var has_tv_dialog := false
var has_pintu_keluar := false
var has_jam_dinding := false


func _ready() -> void:
	label_pintu.visible = false
	label_tv.visible = false
	label_pintu_keluar.visible = false
	label_jam_dinding.visible = false

	var jam_area := get_node_or_null("jam_dinding/Area2D") as Area2D
	if jam_area != null:
		if not jam_area.body_entered.is_connected(_on_area_2d_body_entered_jam_dinding):
			jam_area.body_entered.connect(_on_area_2d_body_entered_jam_dinding)
		if not jam_area.body_exited.is_connected(_on_area_2d_body_exited_jam_dinding):
			jam_area.body_exited.connect(_on_area_2d_body_exited_jam_dinding)

	DoorNavigator.apply_spawn_marker(self, $player)
	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)

	if not Act1Progress.is_act1():
		return

	Act1Progress.set_npc_visible(self, ["Risa", "Ridi", "Tamu", "DarkMC"], false)

	var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
	if current_loop == 1 and not Act1Progress.ml1_rt_sudah:
		Act1Progress.ml1_rt_sudah = true
		while not Act1Progress.is_dialogic_idle():
			await get_tree().process_frame
		if is_inside_tree():
			Dialogic.start(ML1_RT_TIMELINE)
	elif current_loop == 2 and not Act1Progress.ml2_rt_sudah:
		Act1Progress.ml2_rt_sudah = true
		while not Act1Progress.is_dialogic_idle():
			await get_tree().process_frame
		if is_inside_tree():
			Dialogic.start(ML2_RT_TIMELINE)
	elif current_loop == 3 and not Act1Progress.ml3_rt_sudah:
		Act1Progress.jalankan_loop3_ruang_tamu()


func _exit_tree() -> void:
	if Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _process(_delta: float) -> void:
	if not Act1Progress.is_act1() or DoorNavigator.is_busy():
		return

	if has_tv_dialog and Input.is_action_just_pressed("interact"):
		Dialogic.start(TV_TIMELINE)
	elif has_jam_dinding and Input.is_action_just_pressed("interact"):
		if not Act1Progress.jam_dinding_sudah:
			Act1Progress.jam_dinding_sudah = true
			Dialogic.start(JAM_DINDING_TIMELINE)
		else:
			Dialogic.start(ULANG_TIMELINE)
	elif has_pintu and Input.is_action_just_pressed("interact"):
		DoorNavigator.start_door_dialog(PINTU_TIMELINE)
	elif has_pintu_keluar and Input.is_action_just_pressed("interact"):
		var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
		if current_loop <= 3:
			Dialogic.start(PINTU_TERKUNCI_TIMELINE)
		elif current_loop == 4 and not Act1Progress.a1_18_kabur_sudah:
			label_pintu_keluar.visible = false
			has_pintu_keluar = false
			Act1Progress.jalankan_kabur_loop4()


func _on_dialogic_signal(argument: Variant) -> void:
	if not Act1Progress.is_act1():
		return
	var sig := str(argument)
	if sig == "cek_ketukan":
		Act1Progress.cek_ketukan()
	elif sig == "show_npc_tamu":
		Act1Progress.set_npc_visible(self, ["Risa", "Ridi"], true)
	elif sig == "hide_npc_tamu":
		Act1Progress.set_npc_visible(self, ["Risa", "Ridi"], false)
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


func _on_area_2d_body_entered_jam_dinding(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		has_jam_dinding = true
		label_jam_dinding.visible = true


func _on_area_2d_body_exited_jam_dinding(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_jam_dinding = false
		label_jam_dinding.visible = false


func _on_area_2d_body_entered_pintu_keluar(body: Node2D) -> void:
	if not Act1Progress.is_act1() or Act1Progress.a1_18_kabur_sudah:
		return
	if body.is_in_group("player"):
		has_pintu_keluar = true
		label_pintu_keluar.visible = true


func _on_area_2d_body_exited_pintu_keluar(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_pintu_keluar = false
		label_pintu_keluar.visible = false
