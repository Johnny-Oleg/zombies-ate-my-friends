extends Node2D

func _process(delta: float) -> void:
	if global.current_items[global.current_slot] == "pistol":
		$pistol.visible = true
		$silencer.visible = false
		$machine.visible = false
	elif global.current_items[global.current_slot] == "silencer":
		$pistol.visible = false
		$silencer.visible = true
		$machine.visible = false
	elif global.current_items[global.current_slot] == "machine":
		$pistol.visible = false
		$silencer.visible = false
		$machine.visible = true
		
	update_weapon_in_use()	
	
func update_weapon_in_use():
	if Input.is_key_pressed(KEY_1) and global.current_items[0][0] != "":
		global.current_slot = 0
	if Input.is_key_pressed(KEY_2) and global.current_items[0][0] != "":
		global.current_slot = 1
