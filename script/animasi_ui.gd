extends Control

signal on_animation_finished
@onready var colorReact = $transition/ColorRect
@onready var anim = $transition/AnimationPlayer
var is_transitioning = false

func _ready() -> void:
	colorReact.visible = false
	anim.animation_finished.connect(_on_animation_player_animation_finished)

func transition():
	is_transitioning = true
	colorReact.visible = true
	anim.play("fade_close")

func fade_open():
	colorReact.visible = true
	anim.play("fade_open")
	await anim.animation_finished
	
func fade_close():
	colorReact.visible = true
	anim.play("fade_close")
	await anim.animation_finished
	
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_close":
		on_animation_finished.emit()
	elif anim_name == "fade_open":
		colorReact.visible = false
		is_transitioning = false

# Fungsi untuk pindah scene + spawn marker
func ganti_scene(target_scene: String, marker_path: String = "") -> void:
	if is_transitioning:
		return
		
	is_transitioning = true
	await fade_close() # Tunggu 0.3 detik layar gelap
	
	GameState.target_spawn_marker = marker_path
	get_tree().change_scene_to_file(target_scene)
	
	await fade_open()  # Tunggu 0.3 detik layar terang kembali
