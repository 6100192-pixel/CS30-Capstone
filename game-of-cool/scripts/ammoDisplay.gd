extends Label

@onready var eW: RayCast2D = $"../../Player/equippedWeapon"

func _ready() -> void:
	print("Weapon node: ", eW)

func _process(delta: float) -> void:
	if eW.canShoot:
		text = str(eW.bulletsLeft) + "/" + str(eW.spareBullets) + "\n" + str(eW.equippedGunName)
	else:
		text = "Reloading... \n" + str(eW.equippedGunName)
