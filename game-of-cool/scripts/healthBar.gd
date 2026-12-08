extends ProgressBar

@export var player: Node

# make health bar display player health. duh
func _process(delta: float) -> void:
	value = player.healthPercentage
