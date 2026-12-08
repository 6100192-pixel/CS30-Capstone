extends Area2D

@export var player: Node

var canHit = true

func _process(delta: float) -> void:
	if overlaps_body(player) and canHit:
		player.currentHealth -= randi_range(10, 20)
		canHit = false
		$hitCooldown.start()
		if player.currentHealth > player.maxHealth:
			player.currentHealth = player.maxHealth

func _on_timer_timeout() -> void:
	canHit = true
