extends Node2D
@onready var label_kalender = $kalender/Label
@onready var label_pintu = $Pintu/Label

var scene_lorong = "res://scene/Room_2.tscn"

var has_kalender_dialog = false
var has_pintu = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label_kalender.visible = false
	label_pintu.visible = false
	if GameState.target_spawn_marker != "":
		var marker = get_node_or_null(GameState.target_spawn_marker)
		if marker:
			$player.global_position = marker.global_position
		
		
		GameState.target_spawn_marker = ""


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if has_kalender_dialog and Input.is_action_just_pressed("interact"):
		Dialogic.start("kalender")
		
	if has_pintu and Input.is_action_just_pressed("interact"):
		AnimasiUi.ganti_scene(scene_lorong, "Pintu_ruang_kerja/pintu_masuk_ruang_kerja_marker")





#============== code node area =====================
func _on_area_2d_body_entered_kalender(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_kalender_dialog = true
		label_kalender.visible = true

func _on_area_2d_body_exited_kalender(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_kalender_dialog = false
		label_kalender.visible = false

#============= code node pintu
func _on_area_2d_body_entered_pintu(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_pintu = true
		label_pintu.visible = true


func _on_area_2d_body_exited_pintu(body: Node2D) -> void:
	if body.is_in_group("player"):
		has_pintu = false
		label_pintu.visible = false
