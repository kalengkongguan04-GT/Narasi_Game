extends Node2D

const TIMELINE_BANGUN := "res://dialog/act1/kamar_pilihan.dtl"
const TIMELINE_BANGUN_LOOP2 := "res://dialog/act1/bangun_loop2.dtl"
const TIMELINE_BANGUN_LOOP3 := "res://dialog/act1/bangun_loop3.dtl"
const TIMELINE_BANGUN_LOOP4 := "res://dialog/act1/bangun_loop4.dtl"
const TIMELINE_ENDING_TIDUR := "res://dialog/act1/ending_tidur.dtl"


func _ready() -> void:
	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)

	if GameState.target_spawn_marker != "":
		var marker = get_node_or_null(GameState.target_spawn_marker)
		print("Hasil pencarian marker: ", marker)
		if marker:
			$player.global_position = marker.global_position
		GameState.target_spawn_marker = ""
	elif not Act1Progress.is_act1():
		return
	elif Act1Progress.sedang_monolog_kamar:
		Act1Progress.sedang_monolog_kamar = false
	elif Act1Progress.sedang_kabur_reload:
		Act1Progress.sedang_kabur_reload = false
	else:
		var is_awal_loop := Act1Progress.awal_loop
		Act1Progress.awal_loop = false
		await _wait_dialogic_idle()
		if is_inside_tree():
			if is_awal_loop:
				var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
				if current_loop == 4:
					Dialogic.start(TIMELINE_BANGUN_LOOP4)
				elif current_loop == 3:
					Act1Progress.mulai_loop3_kamar(TIMELINE_BANGUN_LOOP3)
				elif current_loop == 2:
					Dialogic.start(TIMELINE_BANGUN_LOOP2)
				elif current_loop == 1:
					Dialogic.start(TIMELINE_BANGUN)
				else:
					Dialogic.start(TIMELINE_BANGUN, "pilihan")
			else:
				Dialogic.start(TIMELINE_BANGUN)


func _wait_dialogic_idle() -> void:
	while AnimasiUi.is_transitioning or Dialogic.current_timeline != null or Dialogic.Animations.is_animating() or Dialogic.Styles.has_active_layout_node():
		await get_tree().process_frame


func _exit_tree() -> void:
	if Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _on_dialogic_signal(argument: Variant) -> void:
	if not Act1Progress.is_act1():
		return
	match str(argument):
		"tidur_ulang":
			Act1Progress.awal_loop = false
			AnimasiUi.ganti_scene("res://scene/kamar.tscn")
		"mulai_ending_tidur":
			await _wait_dialogic_idle()
			if is_inside_tree():
				Dialogic.start(TIMELINE_ENDING_TIDUR)
		"ending_tidur_selesai":
			Act1Progress.reset_progress()
			AnimasiUi.ganti_scene("res://scene/mainmenu.tscn")
