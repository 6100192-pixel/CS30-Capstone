extends CharacterBody2D

@export var blood: Node
@export var progress_bar: ProgressBar

var maxHealth = 200
var health = maxHealth
var detectHealthChange = health


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true
	blood.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if blood.self_modulate.a >= 0:
		blood.self_modulate.a -= 24
	else:
		blood.visible = false
	if detectHealthChange != health:
		detectHealthChange = health
		blood.visible = true
		blood.self_modulate.a = 255
	if health < 0:
		blood.visible = true
		blood.self_modulate.a = 255
	progress_bar.value = health
