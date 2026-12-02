class_name Act1Progress
extends RefCounted

const RUANG_TAMU_SCENE := "res://scene/act1/ruang_tamu.tscn"
const RUANG_TAMU_MARKER := "Pintu/Pintu_dalam_ruang_tamu_marker"
const DIALOG_BERTIGA_TIMELINE := "res://dialog/act1/dialog_bertiga.dtl"

static var ketukan_sudah_terjadi := false
static var _ketukan_sedang_berjalan := false


static func is_dialogic_idle() -> bool:
	return (
		not AnimasiUi.is_transitioning
		and Dialogic.current_timeline == null
		and not Dialogic.Animations.is_animating()
		and not Dialogic.Styles.has_active_layout_node()
	)


static func is_busy() -> bool:
	return _ketukan_sedang_berjalan or not is_dialogic_idle()


static func cek_ketukan() -> void:
	var kerja := bool(Dialogic.VAR.get_variable("sudah_ruang_kerja", false))
	var tamu := bool(Dialogic.VAR.get_variable("sudah_ruang_tamu", false))
	print("cek_ketukan | sudah_ruang_kerja=%s | sudah_ruang_tamu=%s" % [str(kerja), str(tamu)])

	if ketukan_sudah_terjadi or _ketukan_sedang_berjalan:
		return
	if not (kerja and tamu):
		return

	ketukan_sudah_terjadi = true
	_ketukan_sedang_berjalan = true

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_ketukan_sedang_berjalan = false
		return

	while not is_dialogic_idle():
		await tree.process_frame

	var current_scene_path := ""
	if tree.current_scene != null:
		current_scene_path = tree.current_scene.scene_file_path
	if current_scene_path != RUANG_TAMU_SCENE:
		AnimasiUi.ganti_scene(RUANG_TAMU_SCENE, RUANG_TAMU_MARKER)
		await tree.process_frame
		while not is_dialogic_idle():
			await tree.process_frame

	if tree.current_scene != null and tree.current_scene.scene_file_path == RUANG_TAMU_SCENE:
		Dialogic.start(DIALOG_BERTIGA_TIMELINE)
		await tree.process_frame
		while not is_dialogic_idle():
			await tree.process_frame
		print("4A selesai, lanjut ke 4B")

	_ketukan_sedang_berjalan = false
