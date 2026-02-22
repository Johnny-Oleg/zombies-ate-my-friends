extends Node2D

func _process(delta):
	if global.STORE_OPENED == "pistol":
		$pistolStore.visible = true
		$silencerStore.visible = false
		$machineStore.visible = false
	elif global.STORE_OPENED == "silencer":
		$pistolStore.visible = false
		$silencerStore.visible = true
		$machineStore.visible = false
	elif global.STORE_OPENED == "machine":
		$pistolStore.visible = false
		$silencerStore.visible = false
		$machineStore.visible = true
	elif global.STORE_OPENED == "":
		$pistolStore.visible = false
		$silencerStore.visible = false
		$machineStore.visible = false	
		
func close_store():
	global.STORE_OPENED == ""
		
func _on_button_buy_gun_pressed():
	if global.MONEY < 1500:
		return
	if global.current_items[1][0] == "":
		if global.STORE_OPENED == "pistol":
			global.current_items[1] = ["pistol", 12, 12, 120, 120]
		elif global.STORE_OPENED == "silencer":
			global.current_items[1] = ["pistol", 20, 20, 140, 140]
		elif global.STORE_OPENED == "machine":
			global.current_items[1] = ["machine", 40, 40, 200, 200]
	else:
		if global.STORE_OPENED == "pistol":
			global.current_items[global.current_slot] = ["pistol", 12, 12, 120, 120]
		elif global.STORE_OPENED == "silencer":
			global.current_items[global.current_slot] = ["pistol", 20, 20, 140, 140]
		elif global.STORE_OPENED == "machine":
			global.current_items[global.current_slot] = ["machine", 40, 40, 200, 200]
	global.MONEY -= 1500
	close_store()
	
func _on_button_buy_ammo_pressed():
	if global.current_items[0][0] == global.STORE_OPENED:
		if global.MONEY >= 1000:
			global.current_items[global.current_slot][3] = global.current_items[global.current_slot][4]
			global.MONEY -= 1000
			close_store()		
	elif global.current_items[1][0] == global.STORE_OPENED:
		if global.MONEY >= 1000:
			global.current_items[global.current_slot][3] = global.current_items[global.current_slot][4]
			global.MONEY -= 1000
			close_store()	
	
	
	
