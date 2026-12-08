extends AudioStreamPlayer

@export var player: Node

func _ready() -> void: # starts the music
	playing = true

func _process(delta: float) -> void: # pitch music up or down based on player health
	if player.healthPercentage < 50:
		pitch_scale = 0.7 + (player.healthPercentage / 100)
	else:
		pitch_scale = 1.2
