extends CharacterBody2D

# global variables
@export var player: Node
@export var blood: Node
@export var bigBlood: Node
@export var progress_bar: ProgressBar
@export var pathfindTarget: Node
@export var bgm: Node
@export var wave: Node


const MOVEMENTSPEED = 13000
var maxHealth = 50
var health = maxHealth
var detectHealthChange = health
var isDead = true
var deathDuration = 0
var spawnLocations = [Vector2(100, 100), Vector2(1050, 100), Vector2(100, 600), Vector2(1050, 600)]

func _ready() -> void: # make enemy visible and target player to chase
	visible = true
	$NavigationAgent2D.target_position = pathfindTarget.global_position
	$HealthBar.max_value = maxHealth
	$CollisionShape2D.disabled = true
	$AnimatedSprite2D.modulate.a = 0.0
	$HealthBar.modulate.a = 0.0
	$respawnTimer.start()

func _physics_process(delta: float) -> void: # get direction of next pathfind point and walk to it
	if not $NavigationAgent2D.is_target_reached() and not isDead:
		var nav_point_dir = to_local($NavigationAgent2D.get_next_path_position()).normalized()
		velocity = nav_point_dir * MOVEMENTSPEED * delta
		move_and_slide()

func _on_timer_timeout() -> void: # timer updates pathfinding
	if not isDead:
		$NavigationAgent2D.target_position = pathfindTarget.global_position
		$Timer.start()

func _process(delta: float) -> void: # handle rotation and visual effects
	# look at next pathfinding point (for aura)
	$AnimatedSprite2D.look_at($NavigationAgent2D.get_next_path_position())
	$AnimatedSprite2D.rotation_degrees -= 90
	if detectHealthChange != health: # spawn blood effects on hit
		detectHealthChange = health
		blood.restart()
		bgm.bgm_combat = 600
	if health <= 0 and not isDead: # for running exactly once, when it runs out of health
		isDead = true
		bigBlood.restart()
		$CollisionShape2D.disabled = true
		player.cash += 25
		player.requisition += 10
		$respawnTimer.start()
		wave.currentlyAlive -= 1
		wave.killsUntilEnd -= 1
	if isDead: # for things that need to run perpetually when the nightbound is dead, mostly visual
		$ouchypad.canHit = false
		deathDuration += 1
		if deathDuration >= 70:
			$AnimatedSprite2D.modulate.a -= 0.01
			$HealthBar.modulate.a -= 0.01
	progress_bar.value = health #helth bar :D


func _on_respawn_timer_timeout() -> void:
	if wave.allowSpawning:
		wave.currentlyAlive += 1
		respawn()
	else:
		$respawnTimer.start()
	
func respawn() -> void:
	wave.currentlyAlive += 1
	global_position = spawnLocations[randi_range(0, 3)]
	health = maxHealth
	isDead = false
	deathDuration = 0
	$AnimatedSprite2D.modulate.a = 1
	$Timer.start()
	$CollisionShape2D.disabled = false
	$HealthBar.modulate.a = 1
	$ouchypad.canHit = true
