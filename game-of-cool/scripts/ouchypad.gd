extends Area2D

@export var player: Node
@export var bgm: Node

var canHit = true

func _process(delta: float) -> void:
	if overlaps_body(player) and canHit:
		player.currentHealth -= randi_range(8, 15)
		canHit = false
		$hitCooldown.start()
		bgm.bgm_combat = 600
		if player.currentHealth > player.maxHealth:
			player.currentHealth = player.maxHealth

func _on_timer_timeout() -> void:
	canHit = true
