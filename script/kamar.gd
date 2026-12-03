extends Node2D

const TIMELINE_KASUR_LOOP1 := "res://dialog/act1/A1_3_kasur_loop1.dtl"
const TIMELINE_BANGUN_LOOP2 := "res://dialog/act1/A1_10_bangun_loop2.dtl"
const TIMELINE_KASUR_LOOP2 := "res://dialog/act1/A1_11_kasur_loop2.dtl"
const TIMELINE_BANGUN_LOOP3 := "res://dialog/act1/A1_14_bangun_loop3.dtl"
const TIMELINE_KASUR_LOOP3 := "res://dialog/act1/A1_14_kasur_loop3.dtl"
const TIMELINE_KABUR_LOOP4 := "res://dialog/act1/A1_18_kabur_loop4.dtl"
const TIMELINE_ENDING_TIDUR := "res://dialog/act1/A1_ending_tidur.dtl"

@onready var label_kasur: Label = $kasur/Label
var has_kasur := false


func _ready() -> void:
	label_kasur.visible = false
	var kasur_area := get_node_or_null("kasur/Area2D") as Area2D
	if kasur_area != null:
		if not kasur_area.body_entered.is_connected(_on_area_2d_body_entered_kasur):
			kasur_area.body_entered.connect(_on_area_2d_body_entered_kasur)
		if not kasur_area.body_exited.is_connected(_on_area_2d_body_exited_kasur):
			kasur_area.body_exited.connect(_on_area_2d_body_exited_kasur)

	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)

	if GameState.target_spawn_marker != "":
		var marker := get_node_or_null(GameState.target_spawn_marker) as Node2D
		if marker != null:
			$player.global_position = marker.global_position
		GameState.target_spawn_marker = ""

	if not Act1Progress.is_act1():
		return

	Act1Progress.set_npc_visible(self, ["Risa", "Ridi", "MCMasaLalu"], false)

	if Act1Progress.sedang_monolog_kamar:
		Act1Progress.sedang_monolog_kamar = false
		return

	var is_awal_loop := Act1Progress.awal_loop
	Act1Progress.awal_loop = false
	if is_awal_loop:
		var epoch := Act1Progress.flow_epoch
		var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
		if current_loop == 1:
			Act1Progress.jalankan_pembuka_loop1()
		elif current_loop == 2:
			await _wait_dialogic_idle()
			if epoch == Act1Progress.flow_epoch and is_inside_tree():
				Dialogic.start(TIMELINE_BANGUN_LOOP2)
		elif current_loop == 3:
			await _wait_dialogic_idle()
			if epoch == Act1Progress.flow_epoch and is_inside_tree():
				Dialogic.start(TIMELINE_BANGUN_LOOP3)
		elif current_loop == 4:
			await _wait_dialogic_idle()
			if epoch == Act1Progress.flow_epoch and is_inside_tree():
				Dialogic.start(TIMELINE_KABUR_LOOP4)
	else:
		var audio_manager := get_node_or_null("/root/AudioManager")
		if audio_manager != null and audio_manager.has_method("play_act_bgm"):
			audio_manager.play_act_bgm(1)


func _wait_dialogic_idle() -> void:
	while not Act1Progress.is_dialogic_idle():
		await get_tree().process_frame


func _exit_tree() -> void:
	if Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _process(_delta: float) -> void:
	if not Act1Progress.is_act1() or DoorNavigator.is_busy():
		return
	if has_kasur and Input.is_action_just_pressed("interact"):
		var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
		if current_loop == 1:
			Dialogic.start(TIMELINE_KASUR_LOOP1)
		elif current_loop == 2:
			Dialogic.start(TIMELINE_KASUR_LOOP2)
		elif current_loop == 3:
			Dialogic.start(TIMELINE_KASUR_LOOP3)


func _on_area_2d_body_entered_kasur(body: Node2D) -> void:
	if not Act1Progress.is_act1() or int(Dialogic.VAR.get_variable("loop", 1)) >= 4:
		return
	if body.is_in_group("player"):
		has_kasur = true
		label_kasur.visible = true


func _on_area_2d_body_exited_kasur(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_kasur = false
		label_kasur.visible = false


func _on_dialogic_signal(argument: Variant) -> void:
	if not Act1Progress.is_act1():
		return
	match str(argument):
		"tidur_ulang":
			Act1Progress.awal_loop = false
			AnimasiUi.ganti_scene("res://scene/kamar.tscn")
		"mulai_ending_tidur":
			var epoch := Act1Progress.flow_epoch
			await _wait_dialogic_idle()
			if epoch == Act1Progress.flow_epoch and is_inside_tree():
				Dialogic.start(TIMELINE_ENDING_TIDUR)
		"ending_tidur_selesai":
			Act1Progress.reset_progress()
			AnimasiUi.ganti_scene("res://scene/mainmenu.tscn")
		"mulai_eksplorasi":
			if not Act1Progress.ketukan_sudah_terjadi:
				Dialogic.VAR.set_variable("komputer_dibaca", false)
				Dialogic.VAR.set_variable("sudah_ruang_tamu", false)
				Act1Progress.komputer_loop_sudah = false
		"show_npc_risa":
			Act1Progress.set_npc_visible(self, ["Risa"], true)
		"hide_npc_risa":
			Act1Progress.set_npc_visible(self, ["Risa"], false)
