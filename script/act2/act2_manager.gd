class_name Act2Manager
extends RefCounted
## Pengatur alur Act 2 (POV MC sebagai hantu). Dimiliki Jalur B (Nopal).

const KAMAR_SCENE := "res://scene/kamar.tscn"
const RUANG_KERJA_SCENE := "res://scene/ruang_kerja.tscn"
const RUANG_TAMU_SCENE := "res://scene/act1/ruang_tamu.tscn"

const LANGKAH: Array[Dictionary] = [
	{
		"scene": KAMAR_SCENE,
		"timeline": "res://dialog/act2/a2_01_kamar_ibu.dtl",
	},
	{
		"scene": RUANG_KERJA_SCENE,
		"timeline": "res://dialog/act2/a2_02_kantor.dtl",
	},
	{
		"scene": KAMAR_SCENE,
		"timeline": "res://dialog/act2/a2_03_pagi.dtl",
	},
	{
		"scene": KAMAR_SCENE,
		"timeline": "res://dialog/act2/a2_04_malam.dtl",
	},
	{
		"scene": RUANG_TAMU_SCENE,
		"timeline": "res://dialog/act2/a2_05_ruang_tamu.dtl",
	},
	{
		"scene": "",
		"timeline": "res://dialog/act2/a2_06_turning_point.dtl",
	},
]

static var _sedang_berjalan := false


## Memulai rangkaian Act 2 secara berurutan lalu meneruskan ke Act3Manager.
static func mulai() -> void:
	if _sedang_berjalan:
		return
	_sedang_berjalan = true

	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		_sedang_berjalan = false
		return

	await _wait_idle(tree)
	Dialogic.VAR.set_variable("babak", 2)

	for step in LANGKAH:
		var scene_path: String = step["scene"]
		if not scene_path.is_empty():
			AnimasiUi.ganti_scene(scene_path)
			await tree.process_frame
			await _wait_idle(tree)

		Dialogic.start(step["timeline"])
		await tree.process_frame
		await _wait_idle(tree)

	_sedang_berjalan = false
	Act3Manager.mulai()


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
