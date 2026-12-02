class_name Act3Manager
extends RefCounted
## Pengelola alur Act 3 (ruang putih, penghakiman, 3 ending, TAMAT, reset ke menu).

const KAMAR_SCENE := "res://scene/kamar.tscn"
const MAINMENU_SCENE := "res://scene/mainmenu.tscn"

const TIMELINE_PEMBUKA := "res://dialog/act3/a3_01_pembuka.dtl"
const TIMELINE_PENGHAKIMAN := "res://dialog/act3/a3_02_penghakiman.dtl"
const TIMELINE_ENDING1 := "res://dialog/act3/a3_ending1.dtl"
const TIMELINE_ENDING2 := "res://dialog/act3/a3_ending2.dtl"
const TIMELINE_ENDING3 := "res://dialog/act3/a3_ending3.dtl"
const TIMELINE_TAMAT := "res://dialog/act3/a3_tamat.dtl"

static var _sedang_berjalan := false


## Memulai alur Act 3 sesuai hasil_turning_point dari Act 2.
static func mulai() -> void:
	if _sedang_berjalan:
		return
	_sedang_berjalan = true

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_sedang_berjalan = false
		return

	await _wait_dialogic_idle(tree)
	Dialogic.VAR.set_variable("babak", 3)

	var current_path := ""
	if tree.current_scene != null:
		current_path = tree.current_scene.scene_file_path
	if current_path != KAMAR_SCENE:
		AnimasiUi.ganti_scene(KAMAR_SCENE)
		await tree.process_frame
		await _wait_dialogic_idle(tree)

	var hasil_turning_point := str(Dialogic.VAR.get_variable("hasil_turning_point", ""))
	var ending_hasil := ""

	if hasil_turning_point == "pasrah":
		await _jalankan_timeline(tree, TIMELINE_ENDING2)
		ending_hasil = "ending2"
	else:
		if hasil_turning_point != "hakim":
			push_warning("Act3Manager: hasil_turning_point tidak dikenali ('%s'), memakai jalur hakim." % hasil_turning_point)
		await _jalankan_timeline(tree, TIMELINE_PEMBUKA)
		await _jalankan_timeline(tree, TIMELINE_PENGHAKIMAN)

		var jawaban_istri := str(Dialogic.VAR.get_variable("jawaban_istri", ""))
		var jawaban_anak := str(Dialogic.VAR.get_variable("jawaban_anak", ""))
		if jawaban_istri == "jujur" and jawaban_anak == "jujur":
			await _jalankan_timeline(tree, TIMELINE_ENDING1)
			ending_hasil = "ending1"
		else:
			await _jalankan_timeline(tree, TIMELINE_ENDING3)
			ending_hasil = "ending3"

	Dialogic.VAR.set_variable("ending_akhir", ending_hasil)
	print("Act3Manager selesai | ending_akhir=", ending_hasil)
	await _jalankan_timeline(tree, TIMELINE_TAMAT)

	Dialogic.VAR.reset()
	Act1Progress.reset_progress()
	_sedang_berjalan = false
	AnimasiUi.ganti_scene(MAINMENU_SCENE)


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
