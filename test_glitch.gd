extends Node2D


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_1, KEY_KP_1:
				Glitch.play("kecil")
			KEY_2, KEY_KP_2:
				Glitch.play("sedang")
			KEY_3, KEY_KP_3:
				Glitch.play("besar")
