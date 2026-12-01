extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if GameState.target_spawn_marker != "":
		var marker = get_node_or_null(GameState.target_spawn_marker)
		print("Hasil pencarian marker: ", marker)
		if marker:
			$player.global_position = marker.global_position
		
		
		GameState.target_spawn_marker = ""
	else:
		Dialogic.start("example1")
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
