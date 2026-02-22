extends Node2D

@onready var healthbar = $healthBar
@onready var ammo_label = $ammoText/LabelAmmo
@onready var money_text = $LabelMoney

func _process(delta):
	if global.GAME_OVER == true:
		return
	update_gun_name()
	update_reloading_text()
	
	var current_clip_value: int = global.current_items[global.current_slot][2]
	var current_ammo_value: int = global.current_items[global.current_slot][3]
	var current_clip = str("%02d" % current_clip_value)	
	var current_ammo = str("%03d" % current_ammo_value)	

	ammo_label.text = current_clip + "/" + current_ammo		
	money_text.text = "$" + str("%06d" % global.MONEY)
	
	if global.PLAYER_HEALTH < 90:
		global.PLAYER_HEALTH += 3 * delta
		global.PLAYER_HEALTH = min(global.PLAYER_HEALTH, 90.0)
		
	if global.PLAYER_HEALTH <= 0:
		global.GAME_OVER = true
		
	healthbar.value = global.PLAYER_HEALTH
	$LabelWave.text = "Wave" + str(global.wave)
	
func update_gun_name():
	if global.current_items[global.current_slot][0] == "pistol":
		$gunName/LabelPistol.visible = true
		$gunName/LabelSilencer.visible = false
		$gunName/LabelMachine.visible = false
	elif global.current_items[global.current_slot][0] == "silencer":
		$gunName/LabelPistol.visible = false
		$gunName/LabelSilencer.visible = true
		$gunName/LabelMachine.visible = false
	elif global.current_items[global.current_slot][0] == "machine":
		$gunName/LabelPistol.visible = false
		$gunName/LabelSilencer.visible = false
		$gunName/LabelMachine.visible = true

func update_reloading_text():
	if global.RELOADING == true:
		$ammoText/LabelReloading.visible = true
		$ammoText/LabelAmmo.visible = false
	else:
		$ammoText/LabelReloading.visible = false
		$ammoText/LabelAmmo.visible = true



	
