extends StaticBody2D


var foto_keluarga_interact = false

@onready var label = $Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not Act1Progress.is_act1():
		return
	if foto_keluarga_interact and Input.is_action_just_pressed("interact"):
		Dialogic.start("foto_keluarga")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		foto_keluarga_interact = true
		label.visible = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		foto_keluarga_interact = false
		label.visible = false
