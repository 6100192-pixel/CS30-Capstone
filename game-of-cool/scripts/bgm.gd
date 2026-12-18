extends AudioStreamPlayer

@export var player: Node

var bgm_combat = -1
const combat = preload("res://assets/combatTheme.mp3")
const normal = preload("res://assets/normalTheme.mp3")


func _process(delta: float) -> void: # pitch music up or down based on player health
	#if player.healthPercentage < 50:
		#pitch_scale = 0.7 + (player.healthPercentage / 100)
	#else:
		#pitch_scale = 1.2
	if bgm_combat >= 0 and not stream == combat:
		stream = combat
	elif bgm_combat < 0 and not stream == normal:
		stream = normal
	if not playing:
		play()
	if bgm_combat <= 0:
		volume_db = clampf(-54 - bgm_combat, -50, -4)
	elif bgm_combat <= 50:
		volume_db = clampf(bgm_combat - 54, -50, -4)
	else:
		volume_db = -4
	print(volume_db, bgm_combat)
	bgm_combat -= 1
