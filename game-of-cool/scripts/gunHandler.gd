extends RayCast2D

@export var raycast: Node
@export var tracer: Node
@export var muzzleflash: Node
@export var player: Node

var isEquipped = true
var bulletShooted = false
var canShoot = true
var traumaPadInUse = false
# STAT ORDER IS DAMAGE, MAX MAGAZINE SIZE, BULLETS REMAINING IN MAGAZINE, MAX SPARE AMMO, CURRENT SPARE AMMO, WEAPON NAME
#                 0            1                  2                 3                  4               5
var TenMMPistol = [20, 12, 12, 48, 48, "DCS MD95 10mm Service Pistol"]
var awp = [100, 5, 5, 20, 20, ".50 Caliber AWP"]
var equippedWeapon = awp

func _input(event):
	# On left click, fire a bullet if the gun has one loaded, otherwise make a click
	# On key R pressed, reload the gun for 2.3 seconds, during which the player cannot shoot
	if event.is_action_pressed("fire_gun") and canShoot and isEquipped:
		if equippedWeapon[2] > 0:
			bulletShooted = true
			match equippedWeapon[5]:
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
		else:
			$gunDryfire.play()
			print("Gun is empty; Reload!")
	if event.is_action_pressed("reload_gun") and isEquipped:
		if equippedWeapon[2] != equippedWeapon[1] and equippedWeapon[4] > 0 and canShoot:
			match equippedWeapon[5]:
				"DCS MD95 10mm Service Pistol":
					$gunReload10mm.play()
					$reloadTimer.wait_time = 2.3
					$reloadTimer.start()
				".50 Caliber AWP":
					$sniperReload.play()
					$reloadTimer.wait_time = 3.5
					$reloadTimer.start()
			canShoot = false
			print("Reloading!")
	if event.is_action_pressed("use_trauma_pad") and canShoot:
		canShoot = false
		traumaPadInUse = true
		$traumaPadUse.start()
	if event.is_action_pressed("equip_primary") and canShoot:
		equippedWeapon = awp
	if event.is_action_pressed("equip_secondary") and canShoot:
		equippedWeapon = TenMMPistol

func _process(delta: float) -> void:
	# draws the bullets tracer. tbh this is held together with duct tape and prayers but we ball
	tracer.clear_points()

	tracer.add_point(Vector2(40, 0))

	if is_colliding():
		var collision_local = tracer.to_local(get_collision_point())
		tracer.add_point(collision_local)

	tracer.visible = bulletShooted
	muzzleflash.visible = bulletShooted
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

func _damage_target(target, dmg): # DAMAGE THE THINGS YOU SHOOT!!! VIOLENCE!!!
	if "health" in target:
		target.health -= dmg


func _on_trauma_pad_use_timeout() -> void:
	canShoot = true
	traumaPadInUse = false
	player.currentHealth += 10
	$"../healthRegenTick".start()
	$"../traumaPadDuration".start()
