extends CharacterBody2D

@export var blood: Node
@export var progress_bar: ProgressBar

var maxHealth = 50
var health = maxHealth
var detectHealthChange = health


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true
	blood.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if detectHealthChange != health:
		detectHealthChange = health
		blood.emitting = true
	progress_bar.value = health
