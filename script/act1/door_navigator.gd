class_name DoorNavigator
extends RefCounted

## Pemetaan signal pilihan pintu Dialogic langsung ke scene tujuan (tanpa Room_2).
const DOOR_TARGETS := {
	"pergi_kamar": {
		"scene": "res://scene/kamar.tscn",
		"marker": "pintu_dalam_ruang_kamar_marker",
	},
	"pergi_ruang_kerja": {
		"scene": "res://scene/ruang_kerja.tscn",
		"marker": "Pintu/Pintu_dalam_ruang_kerja_marker",
	},
	"pergi_ruang_tamu": {
		"scene": "res://scene/act1/ruang_tamu.tscn",
		"marker": "Pintu/Pintu_dalam_ruang_tamu_marker",
	},
}


static func is_busy() -> bool:
	return not Act1Progress.is_act1() or Act1Progress.is_busy()


static func start_door_dialog(timeline_path: String) -> void:
	if is_busy():
		return
	Dialogic.start(timeline_path)


static func handle_signal(argument: Variant) -> void:
	if not Act1Progress.is_act1():
		return
	var key := str(argument)
	if not DOOR_TARGETS.has(key):
		return
	var target: Dictionary = DOOR_TARGETS[key]
	AnimasiUi.ganti_scene(target["scene"], target["marker"])


static func apply_spawn_marker(scene_root: Node, player_node: Node2D) -> void:
	if GameState.target_spawn_marker == "":
		return
	var marker := scene_root.get_node_or_null(GameState.target_spawn_marker) as Node2D
	if marker and player_node:
		player_node.global_position = marker.global_position
	GameState.target_spawn_marker = ""
