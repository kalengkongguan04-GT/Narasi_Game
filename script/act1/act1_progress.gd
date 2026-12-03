class_name Act1Progress
extends RefCounted

const KAMAR_SCENE := "res://scene/kamar.tscn"
const RUANG_KERJA_SCENE := "res://scene/ruang_kerja.tscn"
const RUANG_TAMU_SCENE := "res://scene/act1/ruang_tamu.tscn"
const RUANG_TAMU_MARKER := "Pintu/Pintu_dalam_ruang_tamu_marker"

const A1_1_C1_TIMELINE := "res://dialog/act1/A1_1_C1_cutscene_pembuka.dtl"
const A1_2_TIMELINE := "res://dialog/act1/A1_2_gameplay_awal.dtl"
const A1_5_KETUKAN_TIMELINE := "res://dialog/act1/A1_5_ketukan.dtl"
const A1_6_C2_TIMELINE := "res://dialog/act1/A1_6_C2_pertemuan.dtl"
const A1_7_DIALOG_BERTIGA_TIMELINE := "res://dialog/act1/A1_7_dialog_bertiga.dtl"
const A1_8_MONOLOG_KAMAR_TIMELINE := "res://dialog/act1/A1_8_monolog_kamar.dtl"
const A1_9_C3_KENYATAAN_TIMELINE := "res://dialog/act1/A1_9_C3_kenyataan.dtl"
const A1_12_DIALOG_4_TIMELINE := "res://dialog/act1/A1_12_dialog_4.dtl"
const A1_13_MONOLOG_KAMAR_LOOP2_TIMELINE := "res://dialog/act1/A1_13_monolog_kamar_loop2.dtl"
const A1_14_DIALOG_6_TIMELINE := "res://dialog/act1/A1_14_dialog_6.dtl"
const A1_16_MENUNGGU_MALAM_TIMELINE := "res://dialog/act1/A1_16_menunggu_malam.dtl"
const A1_17_C4_CUTSCENE_TIMELINE := "res://dialog/act1/A1_17_C4_cutscene_glitch.dtl"
const A1_18_KABUR_LOOP4_TIMELINE := "res://dialog/act1/A1_18_kabur_loop4.dtl"
const A1_19_LEDAKAN_EMOSI_TIMELINE := "res://dialog/act1/A1_19_ledakan_emosi.dtl"
const A1_20_C5_TRANSISI_ACT2_TIMELINE := "res://dialog/act1/A1_20_C5_transisi_act2.dtl"
const A1_TRANSISI_LOOP_TIMELINE := "res://dialog/act1/A1_sys_transisi_loop.dtl"

# Penanda status kontrol & alur
static var ketukan_sudah_terjadi := false
static var _ketukan_sedang_berjalan := false
static var awal_loop := true
static var sedang_monolog_kamar := false
static var _sedang_pindah_loop := false
static var _pembuka_sedang_berjalan := false
static var flow_epoch := 0

# Penanda [ONCE - GLOBAL] (bertahan lintas Loop 1-4, di-reset hanya di reset_progress())
static var a1_1_c1_sudah := false
static var a1_2_sudah := false
static var a1_6_c2_sudah := false
static var a1_17_c4_sudah := false
static var a1_18_kabur_sudah := false
static var a1_19_emosi_sudah := false
static var a1_20_c5_sudah := false
static var cermin_sudah := false
static var foto_keluarga_sudah := false
static var jendela_sudah := false
static var kalender_sudah := false
static var lemari_sudah := false
static var jam_dinding_sudah := false

# Penanda [ONCE / MATI] per loop (ikut di-reset tiap pindah loop)
static var ml1_rk_sudah := false
static var ml1_rt_sudah := false
static var ml2_rt_sudah := false
static var ml2_rk_sudah := false
static var ml3_rt_sudah := false
static var komputer_loop_sudah := false


static func is_act1() -> bool:
	if not Dialogic.VAR.has("babak"):
		return true
	return int(Dialogic.VAR.get_variable("babak", 1)) == 1


static func cancel_active_flows() -> void:
	flow_epoch += 1
	_pembuka_sedang_berjalan = false
	_ketukan_sedang_berjalan = false
	_sedang_pindah_loop = false
	sedang_monolog_kamar = false


static func reset_progress() -> void:
	cancel_active_flows()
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

	_reset_per_loop_flags()
	awal_loop = true

	a1_1_c1_sudah = false
	a1_2_sudah = false
	a1_6_c2_sudah = false
	a1_17_c4_sudah = false
	a1_18_kabur_sudah = false
	a1_19_emosi_sudah = false
	a1_20_c5_sudah = false
	cermin_sudah = false
	foto_keluarga_sudah = false
	jendela_sudah = false
	kalender_sudah = false
	lemari_sudah = false
	jam_dinding_sudah = false


static func _reset_per_loop_flags() -> void:
	ketukan_sudah_terjadi = false
	_ketukan_sedang_berjalan = false
	ml1_rk_sudah = false
	ml1_rt_sudah = false
	ml2_rt_sudah = false
	ml2_rk_sudah = false
	ml3_rt_sudah = false
	komputer_loop_sudah = false


static func is_dialogic_idle() -> bool:
	return (
		not AnimasiUi.is_transitioning
		and Dialogic.current_timeline == null
		and not Dialogic.Animations.is_animating()
		and not Dialogic.Styles.has_active_layout_node()
	)


static func is_busy() -> bool:
	return (
		_pembuka_sedang_berjalan
		or _ketukan_sedang_berjalan
		or _sedang_pindah_loop
		or not is_dialogic_idle()
	)


static func set_npc_visible(scene_root: Node, npc_names: Array[String], is_visible: bool) -> void:
	if scene_root == null:
		return
	for npc_name in npc_names:
		var npc := scene_root.get_node_or_null("NPCs/" + npc_name) as CanvasItem
		if npc != null:
			npc.visible = is_visible


static func _play_and_wait(tree: SceneTree, timeline_path: String, label: String = "") -> void:
	if label.is_empty():
		Dialogic.start(timeline_path)
	else:
		Dialogic.start(timeline_path, label)
	await tree.process_frame
	while not is_dialogic_idle():
		await tree.process_frame


static func _wait_idle(tree: SceneTree) -> void:
	while not is_dialogic_idle():
		await tree.process_frame


static func jalankan_pembuka_loop1() -> void:
	if not is_act1() or a1_1_c1_sudah or _pembuka_sedang_berjalan:
		return
	_pembuka_sedang_berjalan = true
	var epoch := flow_epoch

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_pembuka_sedang_berjalan = false
		return

	await _wait_idle(tree)
	if epoch != flow_epoch or not is_act1():
		_pembuka_sedang_berjalan = false
		return
	a1_1_c1_sudah = true
	await _play_and_wait(tree, A1_1_C1_TIMELINE)
	if epoch != flow_epoch or not is_act1():
		_pembuka_sedang_berjalan = false
		return

	if not a1_2_sudah:
		a1_2_sudah = true
		await _play_and_wait(tree, A1_2_TIMELINE)

	if epoch == flow_epoch:
		_pembuka_sedang_berjalan = false


static func mulai_loop_berikutnya() -> void:
	if not is_act1() or _sedang_pindah_loop:
		return
	_sedang_pindah_loop = true
	var epoch := flow_epoch

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_sedang_pindah_loop = false
		return

	await _wait_idle(tree)
	if epoch != flow_epoch or not is_act1():
		_sedang_pindah_loop = false
		return

	var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
	Dialogic.VAR.set_variable("loop", current_loop + 1)
	Dialogic.VAR.set_variable("sudah_ruang_kerja", false)
	Dialogic.VAR.set_variable("sudah_ruang_tamu", false)
	Dialogic.VAR.set_variable("komputer_dibaca", false)
	Dialogic.VAR.set_variable("kalender_dilihat", false)
	_reset_per_loop_flags()

	await _play_and_wait(tree, A1_TRANSISI_LOOP_TIMELINE)
	if epoch != flow_epoch or not is_act1():
		_sedang_pindah_loop = false
		return

	awal_loop = true
	AnimasiUi.ganti_scene(KAMAR_SCENE)
	await tree.process_frame
	while AnimasiUi.is_transitioning:
		await tree.process_frame
		if epoch != flow_epoch:
			_sedang_pindah_loop = false
			return

	if epoch == flow_epoch:
		_sedang_pindah_loop = false


static func cek_ketukan() -> void:
	if not is_act1():
		return
	var checked_pc := bool(Dialogic.VAR.get_variable("komputer_dibaca", false))
	var entered_living_room := bool(Dialogic.VAR.get_variable("sudah_ruang_tamu", false))
	if checked_pc:
		Dialogic.VAR.set_variable("sudah_ruang_kerja", true)
	print("cek_ketukan | checked_pc=%s | entered_living_room=%s" % [str(checked_pc), str(entered_living_room)])

	if ketukan_sudah_terjadi or _ketukan_sedang_berjalan:
		return
	if not (checked_pc and entered_living_room):
		return

	var current_loop := int(Dialogic.VAR.get_variable("loop", 1))
	if current_loop > 2:
		return

	ketukan_sudah_terjadi = true
	_ketukan_sedang_berjalan = true
	var epoch := flow_epoch

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_ketukan_sedang_berjalan = false
		return

	await _wait_idle(tree)
	if epoch != flow_epoch or not is_act1():
		_ketukan_sedang_berjalan = false
		return

	var current_scene_path := ""
	if tree.current_scene != null:
		current_scene_path = tree.current_scene.scene_file_path
	if current_scene_path != RUANG_TAMU_SCENE:
		AnimasiUi.ganti_scene(RUANG_TAMU_SCENE, RUANG_TAMU_MARKER)
		await tree.process_frame
		await _wait_idle(tree)
		if epoch != flow_epoch or not is_act1():
			_ketukan_sedang_berjalan = false
			return

	if tree.current_scene != null and tree.current_scene.scene_file_path == RUANG_TAMU_SCENE:
		if current_loop == 1:
			await _play_and_wait(tree, A1_5_KETUKAN_TIMELINE)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return
			if not a1_6_c2_sudah:
				a1_6_c2_sudah = true
				await _play_and_wait(tree, A1_6_C2_TIMELINE)
				if epoch != flow_epoch or not is_act1():
					_ketukan_sedang_berjalan = false
					return
			await _play_and_wait(tree, A1_7_DIALOG_BERTIGA_TIMELINE)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return
			set_npc_visible(tree.current_scene, ["Risa", "Ridi"], false)

			sedang_monolog_kamar = true
			AnimasiUi.ganti_scene(KAMAR_SCENE)
			await tree.process_frame
			await _wait_idle(tree)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return

			await _play_and_wait(tree, A1_8_MONOLOG_KAMAR_TIMELINE)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return
			await _play_and_wait(tree, A1_9_C3_KENYATAAN_TIMELINE)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return
			_ketukan_sedang_berjalan = false
			await mulai_loop_berikutnya()
			return
		elif current_loop == 2:
			await _play_and_wait(tree, A1_12_DIALOG_4_TIMELINE)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return
			set_npc_visible(tree.current_scene, ["Risa", "Ridi"], false)

			sedang_monolog_kamar = true
			AnimasiUi.ganti_scene(KAMAR_SCENE)
			await tree.process_frame
			await _wait_idle(tree)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return

			await _play_and_wait(tree, A1_13_MONOLOG_KAMAR_LOOP2_TIMELINE)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return
			_ketukan_sedang_berjalan = false
			await mulai_loop_berikutnya()
			return

	if epoch == flow_epoch:
		_ketukan_sedang_berjalan = false


static func jalankan_loop3_ruang_tamu() -> void:
	if not is_act1() or ketukan_sudah_terjadi or _ketukan_sedang_berjalan or _sedang_pindah_loop:
		return
	ml3_rt_sudah = true
	ketukan_sudah_terjadi = true
	_ketukan_sedang_berjalan = true
	var epoch := flow_epoch

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_ketukan_sedang_berjalan = false
		return

	await _wait_idle(tree)
	if epoch != flow_epoch or not is_act1():
		_ketukan_sedang_berjalan = false
		return
	await _play_and_wait(tree, "res://dialog/act1/A1_ML3_RT.dtl")
	if epoch != flow_epoch or not is_act1():
		_ketukan_sedang_berjalan = false
		return
	await _play_and_wait(tree, A1_14_DIALOG_6_TIMELINE)
	if epoch != flow_epoch:
		_ketukan_sedang_berjalan = false
		return
	set_npc_visible(tree.current_scene, ["Risa", "Ridi"], false)
	_ketukan_sedang_berjalan = false


static func jalankan_monolog_kamar_loop3() -> void:
	if not is_act1() or _ketukan_sedang_berjalan or _sedang_pindah_loop:
		return
	_ketukan_sedang_berjalan = true
	var epoch := flow_epoch

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_ketukan_sedang_berjalan = false
		return

	await _wait_idle(tree)
	if epoch != flow_epoch or not is_act1():
		_ketukan_sedang_berjalan = false
		return

	sedang_monolog_kamar = true
	AnimasiUi.ganti_scene(KAMAR_SCENE)
	await tree.process_frame
	await _wait_idle(tree)
	if epoch != flow_epoch or not is_act1():
		_ketukan_sedang_berjalan = false
		return

	if tree.current_scene != null and tree.current_scene.scene_file_path == KAMAR_SCENE:
		await _play_and_wait(tree, A1_16_MENUNGGU_MALAM_TIMELINE)
		if epoch != flow_epoch or not is_act1():
			_ketukan_sedang_berjalan = false
			return
		set_npc_visible(tree.current_scene, ["Risa"], false)
		if not a1_17_c4_sudah:
			a1_17_c4_sudah = true
			await _play_and_wait(tree, A1_17_C4_CUTSCENE_TIMELINE)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return
		_ketukan_sedang_berjalan = false
		await mulai_loop_berikutnya()
		return

	if epoch == flow_epoch:
		_ketukan_sedang_berjalan = false


static func jalankan_kabur_loop4() -> void:
	if not is_act1() or a1_18_kabur_sudah or is_busy():
		return
	a1_18_kabur_sudah = true
	ketukan_sudah_terjadi = true
	_ketukan_sedang_berjalan = true
	var epoch := flow_epoch

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_ketukan_sedang_berjalan = false
		return

	await _play_and_wait(tree, A1_18_KABUR_LOOP4_TIMELINE, "kabur")
	if epoch != flow_epoch or not is_act1():
		_ketukan_sedang_berjalan = false
		return

	if tree.current_scene != null and tree.current_scene.scene_file_path == RUANG_TAMU_SCENE:
		var player := tree.current_scene.get_node_or_null("player") as Node2D
		if player != null:
			player.global_position = Vector2(960, 723)
		Glitch.play("besar")

		if not a1_19_emosi_sudah:
			a1_19_emosi_sudah = true
			await _play_and_wait(tree, A1_19_LEDAKAN_EMOSI_TIMELINE)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return
			set_npc_visible(tree.current_scene, ["Risa", "Ridi"], false)

		if not a1_20_c5_sudah:
			a1_20_c5_sudah = true
			await _play_and_wait(tree, A1_20_C5_TRANSISI_ACT2_TIMELINE)
			if epoch != flow_epoch or not is_act1():
				_ketukan_sedang_berjalan = false
				return

		_ketukan_sedang_berjalan = false
		await Act2Manager.mulai()
		return

	if epoch == flow_epoch:
		_ketukan_sedang_berjalan = false
