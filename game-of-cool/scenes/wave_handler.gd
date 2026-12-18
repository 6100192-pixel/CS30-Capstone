extends Label

@export var bgm: Node
@export var player: Node

var waveNumber = 0
var killsUntilEnd = 15
var currentlyAlive = 0
var peaceTime = 20
var shopTime = 60
var allowSpawning = true
var onlyDoItOnceYouFuckingIdiot = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = str(currentlyAlive) + "/" + str(killsUntilEnd)
	if killsUntilEnd <= currentlyAlive:
		allowSpawning = false
		if currentlyAlive == 0 and onlyDoItOnceYouFuckingIdiot:
			onlyDoItOnceYouFuckingIdiot = false
			bgm.bgm_combat = 100
			player.cash += 100
			player.valuables += 1000
			$wavePeaceTimer.wait_time = peaceTime
			$wavePeaceTimer.start()


func _on_wave_peace_timer_timeout() -> void:
	killsUntilEnd = randi_range(13, 19)
	allowSpawning = true
	onlyDoItOnceYouFuckingIdiot = true
