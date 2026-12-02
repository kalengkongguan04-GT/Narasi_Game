extends StaticBody2D
@onready var label = $Label
var cermin_interact = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not Act1Progress.is_act1():
		return
	if cermin_interact and Input.is_action_just_pressed("interact"):
		Dialogic.start("cermin")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not Act1Progress.is_act1():
		return
	if body.is_in_group("player"):
		cermin_interact = true
		label.visible = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		cermin_interact = false
		label.visible = false
