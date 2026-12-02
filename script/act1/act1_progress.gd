class_name Act1Progress
extends RefCounted

const KAMAR_SCENE := "res://scene/kamar.tscn"
const RUANG_TAMU_SCENE := "res://scene/act1/ruang_tamu.tscn"
const RUANG_TAMU_MARKER := "Pintu/Pintu_dalam_ruang_tamu_marker"
const DIALOG_BERTIGA_TIMELINE := "res://dialog/act1/dialog_bertiga.dtl"
const MONOLOG_KAMAR_TIMELINE := "res://dialog/act1/monolog_kamar.dtl"
const TRANSISI_LOOP_TIMELINE := "res://dialog/act1/transisi_loop.dtl"
const AKHIR_ACT1_TIMELINE := "res://dialog/act1/akhir_act1.dtl"

static var ketukan_sudah_terjadi := false
static var _ketukan_sedang_berjalan := false
static var awal_loop := true
static var sedang_monolog_kamar := false
static var sedang_kabur_reload := false
static var _sedang_pindah_loop := false


static func is_act1() -> bool:
	if not Dialogic.VAR.has("babak"):
		return true
	return int(Dialogic.VAR.get_variable("babak", 1)) == 1


static func reset_progress() -> void:
	Dialogic.VAR.reset()
	Dialogic.VAR.set_variable("babak", 1)
	Dialogic.VAR.set_variable("ending_akhir", "")
	Dialogic.VAR.set_variable("hasil_turning_point", "")
	Dialogic.VAR.set_variable("jawaban_anak", "")
	Dialogic.VAR.set_variable("jawaban_istri", "")
	Dialogic.VAR.set_variable("loop", 1)
	Dialogic.VAR.set_variable("tidur_count", 0)
	Dialogic.VAR.set_variable("sudah_ruang_kerja", false)
	Dialogic.VAR.set_variable("sudah_ruang_tamu", false)
	Dialogic.VAR.set_variable("komputer_dibaca", false)
	Dialogic.VAR.set_variable("kalender_dilihat", false)
	ketukan_sudah_terjadi = false
	_ketukan_sedang_berjalan = false
	awal_loop = true
	sedang_monolog_kamar = false
	sedang_kabur_reload = false
	_sedang_pindah_loop = false


static func is_dialogic_idle() -> bool:
	return (
		not AnimasiUi.is_transitioning
		and Dialogic.current_timeline == null
		and not Dialogic.Animations.is_animating()
		and not Dialogic.Styles.has_active_layout_node()
	)


static func is_busy() -> bool:
	return _ketukan_sedang_berjalan or _sedang_pindah_loop or not is_dialogic_idle()


static func mulai_loop_berikutnya() -> void:
	if not is_act1() or _sedang_pindah_loop:
		return
	_sedang_pindah_loop = true

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_sedang_pindah_loop = false
		return

	while not is_dialogic_idle():
		await tree.process_frame

	var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
	Dialogic.VAR.set_variable("loop", current_loop + 1)
	Dialogic.VAR.set_variable("sudah_ruang_kerja", false)
	Dialogic.VAR.set_variable("sudah_ruang_tamu", false)
	Dialogic.VAR.set_variable("komputer_dibaca", false)
	Dialogic.VAR.set_variable("kalender_dilihat", false)
	ketukan_sudah_terjadi = false

	Dialogic.start(TRANSISI_LOOP_TIMELINE)
	await tree.process_frame
	while not is_dialogic_idle():
		await tree.process_frame

	awal_loop = true
	AnimasiUi.ganti_scene(KAMAR_SCENE)
	await tree.process_frame
	while AnimasiUi.is_transitioning:
		await tree.process_frame

	_sedang_pindah_loop = false


static func cek_ketukan() -> void:
	if not is_act1():
		return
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

	await _jalankan_ketukan_internal(tree)


static func mulai_loop3_kamar(timeline_bangun: String) -> void:
	if not is_act1() or _ketukan_sedang_berjalan or _sedang_pindah_loop:
		return
	_ketukan_sedang_berjalan = true
	ketukan_sudah_terjadi = true

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_ketukan_sedang_berjalan = false
		return

	while not is_dialogic_idle():
		await tree.process_frame

	Dialogic.start(timeline_bangun)
	await tree.process_frame
	while not is_dialogic_idle():
		await tree.process_frame

	await _jalankan_ketukan_internal(tree)


static func jalankan_monolog_kamar_loop3() -> void:
	if not is_act1() or _ketukan_sedang_berjalan or _sedang_pindah_loop:
		return
	_ketukan_sedang_berjalan = true

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_ketukan_sedang_berjalan = false
		return

	while not is_dialogic_idle():
		await tree.process_frame

	await _putar_monolog_kamar_dan_lanjut(tree)


static func jalankan_kabur_loop4(timeline_kabur: String) -> void:
	if not is_act1() or is_busy():
		return
	_ketukan_sedang_berjalan = true
	ketukan_sudah_terjadi = true

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_ketukan_sedang_berjalan = false
		return

	Dialogic.start(timeline_kabur)
	await tree.process_frame
	while not is_dialogic_idle():
		await tree.process_frame

	Dialogic.start(TRANSISI_LOOP_TIMELINE)
	await tree.process_frame
	while not is_dialogic_idle():
		await tree.process_frame

	awal_loop = false
	sedang_kabur_reload = true
	AnimasiUi.ganti_scene(KAMAR_SCENE)
	await tree.process_frame
	while not is_dialogic_idle():
		await tree.process_frame

	sedang_kabur_reload = false
	await _jalankan_ketukan_internal(tree)


static func _jalankan_ketukan_internal(tree: SceneTree) -> void:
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

		var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
		if current_loop == 1 or current_loop == 2:
			await _putar_monolog_kamar_dan_lanjut(tree)
			return
		elif current_loop == 4:
			Dialogic.start(TRANSISI_LOOP_TIMELINE)
			await tree.process_frame
			while not is_dialogic_idle():
				await tree.process_frame
			_ketukan_sedang_berjalan = false
			await Act2Manager.mulai()
			return

	_ketukan_sedang_berjalan = false


static func _putar_monolog_kamar_dan_lanjut(tree: SceneTree) -> void:
	sedang_monolog_kamar = true
	AnimasiUi.ganti_scene(KAMAR_SCENE)
	await tree.process_frame
	while not is_dialogic_idle():
		await tree.process_frame

	if tree.current_scene != null and tree.current_scene.scene_file_path == KAMAR_SCENE:
		Dialogic.start(MONOLOG_KAMAR_TIMELINE)
		await tree.process_frame
		while not is_dialogic_idle():
			await tree.process_frame
		_ketukan_sedang_berjalan = false
		await mulai_loop_berikutnya()
		return

	_ketukan_sedang_berjalan = false
