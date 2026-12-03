extends CharacterBody2D

@export var blood: Node
@export var progress_bar: ProgressBar
@export var pathfindTarget: Node

const MOVEMENTSPEED = 3000
var maxHealth = 200
var health = maxHealth
var detectHealthChange = health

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
	progress_bar.value = health
