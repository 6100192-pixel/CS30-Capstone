extends RayCast2D

@export var raycast: Node
@export var tracer: Node
@export var muzzleflash: Node
@export var player: Node

var isEquipped = true
var bulletShooted = false
var canShoot = true
var traumaPadInUse = false
var bandageInUse = false
var isReloading = false
var primaryIndex = 0
var secondaryIndex = 1

# STAT ORDER IS DAMAGE, MAX MAGAZINE SIZE, BULLETS REMAINING IN MAGAZINE, MAX SPARE AMMO, CURRENT SPARE AMMO, WEAPON NAME, RPM (IN DELAY PER SHOT),  IF THE WEAPON USES BIG MUZZLE FLASHES, IF THE WEAPON IS AUTOMATIC
#                 0            1                           2                     3                  4               5                6                              7                                     8
var weaponArray = [
	[17, 20, 20, 120, 120, 0.1, "H&K Universal Machine Pistol-45", false, true],
	[25, 12, 12, 48, 48, 0.1, "DCS MD95 10mm Service Pistol", false, false], # 10MM Pistol
	[100, 5, 5, 20, 20, 1.1, ".50 Caliber AWP", true, false], # AWP
	[14, 30, 30, 150, 150, 0.12, "KSO Combat Submachine Gun", false, true], # KSO SMG
	[20, 25, 25, 125, 125, 0.15, "DAN-1 AT-48", false, true], # AT-48
	[5, 40, 40, 360, 360, 0.03, "Glock 18", false, true] # Glock 18
]

var critChance = 5
var equippedWeapon = weaponArray[primaryIndex]


func _input(event):
	# This is used for semi-auto weapons that require individual clicks to fire.
	# On left click, fire a bullet if the gun has one loaded, otherwise make a click
	# On key R pressed, reload the gun for 2.3 seconds, during which the player cannot shoot
	if equippedWeapon[8] == false:
		if event.is_action_pressed("fire_gun") and canShoot:
			if equippedWeapon[2] > 0:
				bulletShooted = true
				match equippedWeapon[6]:
					"DCS MD95 10mm Service Pistol":
						var soundChoice = randi_range(1, 3)
						if soundChoice == 1:
							$gunFire1.play()
						elif soundChoice == 2:
							$gunFire2.play()
						else:
							$gunFire3.play()
					".50 Caliber AWP":
						$sniperFire.play()
				equippedWeapon[2] -= 1
				print("Shot fired! You shot" + str(get_collider()))
				_damage_target(get_collider(), equippedWeapon[0])
				$rpmFireDelay.wait_time = float(equippedWeapon[5])
				$rpmFireDelay.start()
				canShoot = false
			else:
				$gunDryfire.play()
				print("Gun is empty; Reload!")
	if event.is_action_pressed("reload_gun"):
		if equippedWeapon[2] != equippedWeapon[1] and equippedWeapon[4] > 0 and canShoot:
			match equippedWeapon[6]:
				"DCS MD95 10mm Service Pistol":
					$gunReload10mm.play()
					$reloadTimer.wait_time = 2.3
					$reloadTimer.start()
				".50 Caliber AWP":
					$sniperReload.play()
					$reloadTimer.wait_time = 3.5
					$reloadTimer.start()
				"KSO Combat Submachine Gun":
					$KSOReload.play()
					$reloadTimer.wait_time = 1.9
					$reloadTimer.start()
				"DAN-1 AT-48":
					$AT48Reload.play()
					$reloadTimer.wait_time = 3
					$reloadTimer.start()
				"Glock 18":
					$G18Reload.play()
					$reloadTimer.wait_time = 1.8
					$reloadTimer.start()
				"H&K Universal Machine Pistol-45":
					$umpReload.play()
					$reloadTimer.wait_time = 2.5
					$reloadTimer.start()
			canShoot = false
			isReloading = true
			print("Reloading!")
	if event.is_action_pressed("use_trauma_pad") and canShoot:
		canShoot = false
		traumaPadInUse = true
		$traumaPadUse.start()
	if event.is_action_pressed("use_bandage") and canShoot:
		canShoot = false
		bandageInUse = true
		$bandageUse.start()
	if event.is_action_pressed("equip_primary") and canShoot:
		equippedWeapon = weaponArray[primaryIndex]
	if event.is_action_pressed("equip_secondary") and canShoot:
		equippedWeapon = weaponArray[secondaryIndex]

func _process(delta: float) -> void:
	# contains code for firing automatic weapons.
	# draws the bullets tracer. tbh this is held together with duct tape and prayers but we ball
	if equippedWeapon[8] == true and Input.is_action_pressed("fire_gun") and canShoot:
		if equippedWeapon[2] > 0:
			bulletShooted = true
			match equippedWeapon[6]:
				"KSO Combat Submachine Gun":
					$KSOFire.play()
				"DAN-1 AT-48":
					$AT48Fire.play()
				"Glock 18":
					$G18Fire.play()
				"H&K Universal Machine Pistol-45":
					$umpFire.play()
			equippedWeapon[2] -= 1
			print("Shot fired! You shot" + str(get_collider()))
			_damage_target(get_collider(), equippedWeapon[0])
			$rpmFireDelay.wait_time = float(equippedWeapon[5])
			$rpmFireDelay.start()
			canShoot = false
		else:
			print("Gun is empty; Reload!")
	tracer.clear_points()

	tracer.add_point(Vector2(40, 0))

	if is_colliding():
		var collision_local = tracer.to_local(get_collision_point())
		tracer.add_point(collision_local)

	tracer.visible = bulletShooted
	$muzzleFlashBIG.visible = false
	$muzzleFlash.visible = false
	if equippedWeapon[7]:
		$muzzleFlashBIG.visible = bulletShooted
	else:
		$muzzleFlash.visible = bulletShooted
	bulletShooted = false
	

func _on_reload_timer_timeout() -> void:
	# Once the reload timer expires, let the player shoot again. also update bullet counters
	equippedWeapon[4] += equippedWeapon[2]
	if equippedWeapon[4] < equippedWeapon[1]:
		equippedWeapon[2] = equippedWeapon[4]
		equippedWeapon[4] = 0
	else:
		equippedWeapon[2] = equippedWeapon[1]
		equippedWeapon[4] -= equippedWeapon[1]
	canShoot = true
	isReloading = false

func _damage_target(target, dmg): # DAMAGE THE THINGS YOU SHOOT!!! VIOLENCE!!!
	if "health" in target:
		if randi_range(0, 100) <= critChance:
			target.health -= dmg * 1.5
			$criticalHit.play()
		else:
			target.health -= dmg


func _on_trauma_pad_use_timeout() -> void:
	canShoot = true
	traumaPadInUse = false
	player.currentHealth += 10
	$"../healthRegenTick".start()
	$"../traumaPadDuration".start()


func _on_rpm_fire_delay_timeout() -> void:
	canShoot = true


func _on_bandage_use_timeout() -> void:
	canShoot = true
	bandageInUse = false
	player.currentHealth += 40
