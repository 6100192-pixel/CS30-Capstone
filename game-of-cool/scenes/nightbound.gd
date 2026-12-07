extends CharacterBody2D

# global variables
@export var blood: Node
@export var bigBlood: Node
@export var progress_bar: ProgressBar
@export var pathfindTarget: Node

const MOVEMENTSPEED = 8000
var maxHealth = 200
var health = maxHealth
var detectHealthChange = health
var isDead = false

func _ready() -> void: # make enemy visible and target player to chase
	visible = true
	$NavigationAgent2D.target_position = pathfindTarget.global_position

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
	if health <= 0 and not isDead: # spawn larger blood effect and disable enemy
		isDead = true
		$CollisionShape2D.disabled = true
		bigBlood.restart()
	progress_bar.value = health #helth bar :D
