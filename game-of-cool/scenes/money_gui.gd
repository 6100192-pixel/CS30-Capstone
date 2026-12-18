extends Label

@export var player: Node


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = "Cash: " + str(player.cash) + "\n" + "Valuables: " + str(player.valuables) + "\n" + "Requisition: " + str(player.requisition)
