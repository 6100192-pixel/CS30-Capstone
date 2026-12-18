extends CharacterBody2D

@export var gunHandler: Node

var maxHealth = 100
var currentHealth = maxHealth
var healthPercentage = remap(currentHealth, 0, maxHealth, 0, 100)
var isRegeneratingHealth = false
var healthRegenAmount = 0.0
const MAX_SPEED = 275.0
const ACCEL = 40
var speedMultiplier = 1.0

var cash = 0
var valuables = 0
var requisition = 0


func _physics_process(delta: float) -> void:
	# Handles movement on the X and Y, rotates player towards the cursor, and plays the animations when moving
	var directionX := Input.get_axis("move_left", "move_right")
	var directionY := Input.get_axis("move_up", "move_down")
	if directionX:
		velocity.x = move_toward(velocity.x, MAX_SPEED * directionX * speedMultiplier, ACCEL)
	else:
		velocity.x = move_toward(velocity.x, 0, ACCEL)

	if directionY:
		velocity.y = move_toward(velocity.y, MAX_SPEED * directionY * speedMultiplier, ACCEL)
	else:
		velocity.y = move_toward(velocity.y, 0, ACCEL)
	if directionX or directionY:
		$AnimatedSprite2D.animation = "walk"
	else:
		$AnimatedSprite2D.animation = "idle"
	look_at(get_global_mouse_position())
	move_and_slide()

func _process(delta:float) -> void:
	healthPercentage = remap(currentHealth, 0, maxHealth, 0, 100)
	if currentHealth < 0:
		currentHealth = 0
	if currentHealth > maxHealth:
		currentHealth = maxHealth
	if gunHandler.traumaPadInUse:
		speedMultiplier = 0.6
	if gunHandler.bandageInUse:
		speedMultiplier = 0.65
	elif gunHandler.isReloading:
		speedMultiplier = 0.7
	else:
		speedMultiplier = 1.0

func _on_health_regen_tick_timeout() -> void: #recover health while the trauma pad is active
	currentHealth += 1

func _on_trauma_pad_duration_timeout() -> void: #end the health regen of the trauma pad after 10 seconds
	$healthRegenTick.stop()
