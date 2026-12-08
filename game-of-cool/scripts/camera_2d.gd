extends Camera2D

@export var player: Node

func _process(delta: float) -> void: # gives the camera that creamy ui shake and panning to mouse.
	position = player.position
	var lookAmount = get_local_mouse_position() * 0.15
	position += lookAmount
