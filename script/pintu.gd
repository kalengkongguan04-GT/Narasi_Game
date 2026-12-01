extends Node2D

@onready var label = $Label
var door_interact = false
var room2 = "res://scene/Room_2.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if door_interact and Input.is_action_just_pressed("interact"):
		AnimasiUi.ganti_scene(room2, "Pintu_kamar/pintu_masuk_ruang_kamar_marker")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		label.visible = true
		door_interact = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		label.visible = false
		door_interact = false
