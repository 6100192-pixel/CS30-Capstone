extends CharacterBody2D

@export var blood: Node
@export var progress_bar: ProgressBar
@export var pathfindTarget: Node
@export var bgm: Node

const MOVEMENTSPEED = 13000
var maxHealth = 50
var health = maxHealth
var detectHealthChange = health
var isDead = false
var deathDuration = 0
var spawnLocations = [Vector2(100, 100), Vector2(1050, 100), Vector2(100, 600), Vector2(1050, 600)]

func _ready() -> void:
	visible = true
	$NavigationAgent2D.target_position = pathfindTarget.global_position


func _physics_process(delta: float) -> void:
	if not $NavigationAgent2D.is_target_reached():
		var nav_point_dir = to_local($NavigationAgent2D.get_next_path_position()).normalized()
		velocity = nav_point_dir * MOVEMENTSPEED * delta
		move_and_slide()

func _on_timer_timeout() -> void:
	$NavigationAgent2D.target_position = pathfindTarget.global_position
	$Timer.start()

func _process(delta: float) -> void:
	$AnimatedSprite2D.look_at(pathfindTarget.position)
	$AnimatedSprite2D.rotation_degrees -= 90
	if detectHealthChange != health:
		detectHealthChange = health
		blood.restart()
		bgm.bgm_combat = 600
	if health <= 0 and not isDead: # for running exactly once, when it runs out of health
		isDead = true
		$CollisionShape2D.disabled = true
		bigBlood.restart()
		$respawnTimer.start()
	if isDead: # for things that need to run perpetually when the nightbound is dead, mostly visual
		$ouchypad.canHit = false
		deathDuration += 1
		if deathDuration >= 70:
			$AnimatedSprite2D.modulate.a -= 0.01
			$HealthBar.modulate.a -= 0.01
	progress_bar.value = health #helth bar :D


func _on_respawn_timer_timeout() -> void:
	global_position = spawnLocations[randi_range(0, 3)]
	health = maxHealth
	isDead = false
	deathDuration = 0
	$AnimatedSprite2D.modulate.a = 1
	$Timer.start()
	$CollisionShape2D.disabled = false
	$HealthBar.modulate.a = 1
	$ouchypad.canHit = true
