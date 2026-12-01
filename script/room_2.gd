extends Node2D
@onready var label_pintu_kerja = $Pintu_ruang_kerja/Label
@onready var label_pintu_kamar = $Pintu_kamar/Label
var to_ruang_kerja = false
var to_ruang_kamar = false

var scene_to_ruang_kerja = "res://scene/ruang_kerja.tscn"
var scene_to_kamar = "res://scene/kamar.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label_pintu_kerja.visible = false
	label_pintu_kamar.visible = false
	if GameState.target_spawn_marker != "":
		var marker = get_node_or_null(GameState.target_spawn_marker)
		if marker:
			$player.global_position = marker.global_position
		
		
		GameState.target_spawn_marker = ""


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if to_ruang_kerja and Input.is_action_just_pressed("interact"):
		AnimasiUi.ganti_scene(scene_to_ruang_kerja, "Pintu/Pintu_dalam_ruang_kerja_marker")
		
	if to_ruang_kamar and Input.is_action_just_pressed("interact"):
		AnimasiUi.ganti_scene(scene_to_kamar, "pintu_dalam_ruang_kamar_marker")


func _on_ruang_kerja_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		to_ruang_kerja = true
		label_pintu_kerja.visible = true

func _on_ruang_kerja_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		to_ruang_kerja = false
		label_pintu_kerja.visible = false


func _on_area_pintu_kamar_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		label_pintu_kamar.visible = true
		to_ruang_kamar = true


func _on_area_pintu_kamar_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		label_pintu_kamar.visible = false
		to_ruang_kamar = false
