class_name Act2Manager
extends RefCounted
## Pengatur alur Act 2 (POV MC sebagai hantu, A2.1 - A2.12). Dimiliki Jalur C+B.

const KAMAR_SCENE := "res://scene/kamar.tscn"
const RUANG_KERJA_SCENE := "res://scene/ruang_kerja.tscn"
const RUANG_TAMU_SCENE := "res://scene/act1/ruang_tamu.tscn"

const LANGKAH: Array[Dictionary] = [
	{"scene": KAMAR_SCENE, "timeline": "res://dialog/act2/A2_1_kamar_hantu.dtl", "npcs": ["Risa", "Ridi"]},
	{"scene": "", "timeline": "res://dialog/act2/A2_2_risa_menenangkan_ridi.dtl", "npcs": ["Risa", "Ridi"]},
	{"scene": RUANG_KERJA_SCENE, "timeline": "res://dialog/act2/A2_3_kantor.dtl", "npcs": ["MCMasaLalu"]},
	{"scene": "", "timeline": "res://dialog/act2/A2_4_monolog_kantor.dtl", "npcs": ["MCMasaLalu"]},
	{"scene": KAMAR_SCENE, "timeline": "res://dialog/act2/A2_5_kamar_pagi.dtl", "npcs": ["Risa", "MCMasaLalu"]},
	{"scene": "", "timeline": "res://dialog/act2/A2_6_kepergian_risa.dtl", "npcs": ["Risa", "MCMasaLalu"]},
	{"scene": RUANG_TAMU_SCENE, "timeline": "res://dialog/act2/A2_7_kabar_kecelakaan.dtl", "npcs": ["Tamu"]},
	{"scene": "", "timeline": "res://dialog/act2/A2_8_C1_kematian_risa.dtl", "npcs": []},
	{"scene": KAMAR_SCENE, "timeline": "res://dialog/act2/A2_9_keterpurukan_kamar.dtl", "npcs": ["MCMasaLalu"]},
	{"scene": RUANG_TAMU_SCENE, "timeline": "res://dialog/act2/A2_10_ruang_tamu_hantu.dtl", "npcs": ["Ridi"]},
	{"scene": "", "timeline": "res://dialog/act2/A2_11_tangisan_ridi.dtl", "npcs": ["Ridi"]},
	{"scene": "", "timeline": "res://dialog/act2/A2_11_C2_pelukan_tak_sampai.dtl", "npcs": []},
	{"scene": "", "timeline": "res://dialog/act2/A2_11_C3_kilas_balik.dtl", "npcs": []},
	{"scene": "", "timeline": "res://dialog/act2/A2_12_turning_point.dtl", "npcs": ["DarkMC"]},
]

static var _sedang_berjalan := false


## Memulai rangkaian Act 2 secara berurutan lalu meneruskan ke Act3Manager.
static func mulai() -> void:
	if _sedang_berjalan:
		return
	_sedang_berjalan = true
	var epoch := Act1Progress.flow_epoch

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_sedang_berjalan = false
		return

	await _wait_idle(tree)
	if epoch != Act1Progress.flow_epoch:
		_sedang_berjalan = false
		return
	Dialogic.VAR.set_variable("babak", 2)
	_play_act_bgm(tree, 2)

	for step in LANGKAH:
		if epoch != Act1Progress.flow_epoch:
			_sedang_berjalan = false
			return
		var scene_path: String = step["scene"]
		if not scene_path.is_empty():
			AnimasiUi.ganti_scene(scene_path)
			await tree.process_frame
			await _wait_idle(tree)
			if epoch != Act1Progress.flow_epoch:
				_sedang_berjalan = false
				return

		var active_npcs: Array = step.get("npcs", [])
		_set_visible_npcs(tree, active_npcs)

		Dialogic.start(step["timeline"])
		await tree.process_frame
		await _wait_idle(tree)
		if epoch != Act1Progress.flow_epoch:
			_sedang_berjalan = false
			return

	_set_visible_npcs(tree, [])
	_sedang_berjalan = false
	if epoch == Act1Progress.flow_epoch:
		Act3Manager.mulai()


static func _play_act_bgm(tree: SceneTree, act_number: int) -> void:
	var audio := tree.root.get_node_or_null("AudioManager")
	if audio != null and audio.has_method("play_act_bgm"):
		audio.play_act_bgm(act_number)


static func _set_visible_npcs(tree: SceneTree, active_names: Array) -> void:
	if tree.current_scene == null:
		return
	var container := tree.current_scene.get_node_or_null("NPCs")
	if container == null:
		return
	for child in container.get_children():
		if child is CanvasItem:
			child.visible = child.name in active_names


static func _is_dialogic_idle() -> bool:
	return (
		not AnimasiUi.is_transitioning
		and Dialogic.current_timeline == null
		and not Dialogic.Animations.is_animating()
		and not Dialogic.Styles.has_active_layout_node()
	)


static func _wait_idle(tree: SceneTree) -> void:
	while not _is_dialogic_idle():
		await tree.process_frame
