extends AudioStreamPlayer

@export var player: Node

var oneshot = true

func _process(delta: float) -> void:
	if player.currentHealth <= 0 and oneshot:
		play()
		oneshot = false
