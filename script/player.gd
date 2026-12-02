extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -400.0

@onready var animated_sprite = $AnimatedSprite2D
var can_move = true
var dialog_lock_move = true

func _ready() -> void:
	add_to_group("player")
	Dialogic.timeline_started.connect(_on_dialog_start)
	Dialogic.timeline_ended.connect(_on_dialog_ended)
	if dialog_lock_move and Dialogic.current_timeline != null:
		can_move = false

func _on_dialog_start():
	if dialog_lock_move:
		can_move = false
		
func _on_dialog_ended():
	if dialog_lock_move:
		can_move = true

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if not Act1Progress.is_act1() or not can_move or AnimasiUi.is_transitioning or (dialog_lock_move and Act1Progress.is_busy()):
		velocity.x = move_toward(velocity.x, 0, SPEED)
		move_and_slide()
		if is_on_floor():
			animated_sprite.play("idle")
		return

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
		pass

	# Movement
	var direction := Input.get_axis("mundur", "maju")

	if direction != 0:
		velocity.x = direction * SPEED
		animated_sprite.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	# Animation
	if not is_on_floor():
		#animated_sprite.play("jump")
		pass
	elif direction != 0:
		animated_sprite.play("move")
	else:
		animated_sprite.play("idle")
