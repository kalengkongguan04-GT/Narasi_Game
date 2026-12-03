class_name Act3Manager
extends RefCounted
## Pengelola alur Act 3 (A3.1 - A3.5: ruang putih, konfrontasi, vonis, 3 ending, TAMAT, reset).

const KAMAR_SCENE := "res://scene/kamar.tscn"
const MAINMENU_SCENE := "res://scene/mainmenu.tscn"

const TIMELINE_RUANG_PUTIH := "res://dialog/act3/A3_1_ruang_putih.dtl"
const TIMELINE_PEMBUKA := "res://dialog/act3/A3_2_pembuka_penghakiman.dtl"
const TIMELINE_KONFRONTASI := "res://dialog/act3/A3_3_konfrontasi.dtl"
const TIMELINE_VONIS := "res://dialog/act3/A3_4_vonis.dtl"
const TIMELINE_ENDING1 := "res://dialog/act3/A3_5_C1_ending1.dtl"
const TIMELINE_ENDING2 := "res://dialog/act3/A3_5_C2_ending2.dtl"
const TIMELINE_ENDING3 := "res://dialog/act3/A3_5_C3_ending3.dtl"
const TIMELINE_TAMAT := "res://dialog/act3/A3_6_tamat.dtl"

static var _sedang_berjalan := false


## Memulai alur Act 3 sesuai hasil_turning_point dari Act 2.
static func mulai() -> void:
	if _sedang_berjalan:
		return
	_sedang_berjalan = true
	var epoch := Act1Progress.flow_epoch

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_sedang_berjalan = false
		return

	await _wait_dialogic_idle(tree)
	if epoch != Act1Progress.flow_epoch:
		_sedang_berjalan = false
		return
	Dialogic.VAR.set_variable("babak", 3)

	var current_path := ""
	if tree.current_scene != null:
		current_path = tree.current_scene.scene_file_path
	if current_path != KAMAR_SCENE:
		AnimasiUi.ganti_scene(KAMAR_SCENE)
		await tree.process_frame
		await _wait_dialogic_idle(tree)
		if epoch != Act1Progress.flow_epoch:
			_sedang_berjalan = false
			return

	_hide_npcs(tree)

	var hasil_turning_point := str(Dialogic.VAR.get_variable("hasil_turning_point", ""))
	var ending_hasil := ""

	if hasil_turning_point == "pasrah":
		await _jalankan_timeline(tree, TIMELINE_ENDING2)
		if epoch != Act1Progress.flow_epoch:
			_sedang_berjalan = false
			return
		ending_hasil = "ending2"
	else:
		if hasil_turning_point != "hakim":
			push_warning("Act3Manager: hasil_turning_point tidak dikenali ('%s'), memakai jalur hakim." % hasil_turning_point)
		_play_act_bgm(tree, 3)
		for tl in [TIMELINE_RUANG_PUTIH, TIMELINE_PEMBUKA, TIMELINE_KONFRONTASI, TIMELINE_VONIS]:
			await _jalankan_timeline(tree, tl)
			if epoch != Act1Progress.flow_epoch:
				_sedang_berjalan = false
				return

		var hasil_akhir := str(Dialogic.VAR.get_variable("ending_akhir", "ending3"))
		if hasil_akhir == "ending1":
			await _jalankan_timeline(tree, TIMELINE_ENDING1)
			ending_hasil = "ending1"
		else:
			await _jalankan_timeline(tree, TIMELINE_ENDING3)
			ending_hasil = "ending3"
		if epoch != Act1Progress.flow_epoch:
			_sedang_berjalan = false
			return

	Dialogic.VAR.set_variable("ending_akhir", ending_hasil)
	print("Act3Manager selesai | ending_akhir=", ending_hasil)
	await _jalankan_timeline(tree, TIMELINE_TAMAT)
	if epoch != Act1Progress.flow_epoch:
		_sedang_berjalan = false
		return

	Dialogic.VAR.reset()
	Act1Progress.reset_progress()
	_sedang_berjalan = false
	AnimasiUi.ganti_scene(MAINMENU_SCENE)


static func _play_act_bgm(tree: SceneTree, act_number: int) -> void:
	var audio := tree.root.get_node_or_null("AudioManager")
	if audio != null and audio.has_method("play_act_bgm"):
		audio.play_act_bgm(act_number)


static func _hide_npcs(tree: SceneTree) -> void:
	if tree.current_scene == null:
		return
	var container := tree.current_scene.get_node_or_null("NPCs")
	if container == null:
		return
	for child in container.get_children():
		if child is CanvasItem:
			child.visible = false


static func _wait_dialogic_idle(tree: SceneTree) -> void:
	while (
		AnimasiUi.is_transitioning
		or Dialogic.current_timeline != null
		or Dialogic.Animations.is_animating()
		or Dialogic.Styles.has_active_layout_node()
	):
		await tree.process_frame


static func _jalankan_timeline(tree: SceneTree, timeline_path: String) -> void:
	await _wait_dialogic_idle(tree)
	if tree.current_scene == null:
		return
	Dialogic.start(timeline_path)
	await tree.process_frame
	await _wait_dialogic_idle(tree)
