extends Label

@onready var eW: RayCast2D = $"../../Player/equippedWeapon"

func _ready() -> void:
	print("Weapon node: ", eW)

func _process(delta: float) -> void:
	if eW.traumaPadInUse:
		text = str("Using Trauma Pad... \n" + str(eW.equippedWeapon[6]))
	elif eW.bandageInUse:
		text = str("Using Bandage... \n" + str(eW.equippedWeapon[6]))
	elif eW.canShoot:
		text = str(eW.equippedWeapon[2]) + "/" + str(eW.equippedWeapon[4]) + "\n" + str(eW.equippedWeapon[6])
	else:
		text = "Reloading... \n" + str(eW.equippedWeapon[6])
