extends Node2D

const TIMELINE_BANGUN := "res://dialog/act1/kamar_pilihan.dtl"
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
	else:
		await _wait_dialogic_idle()
		if is_inside_tree():
			Dialogic.start(TIMELINE_BANGUN)


func _wait_dialogic_idle() -> void:
	while AnimasiUi.is_transitioning or Dialogic.current_timeline != null or Dialogic.Animations.is_animating() or Dialogic.Styles.has_active_layout_node():
		await get_tree().process_frame


func _exit_tree() -> void:
	if Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.disconnect(_on_dialogic_signal)


func _on_dialogic_signal(argument: Variant) -> void:
	match str(argument):
		"tidur_ulang":
			AnimasiUi.ganti_scene("res://scene/kamar.tscn")
		"mulai_ending_tidur":
			await _wait_dialogic_idle()
			if is_inside_tree():
				Dialogic.start(TIMELINE_ENDING_TIDUR)
		"ending_tidur_selesai":
			Dialogic.VAR.reset()
			AnimasiUi.ganti_scene("res://scene/mainmenu.tscn")
