extends Node2D

func _ready():
	$menu.visible = true
	$inGame.visible = false
	$gameOver.visible = false
	
func _process(delta):
	if global.STORE_OPENED == "":
		$store.visible = false
	elif global.STORE_OPENED != "":
		$store.visible = true
		
	if global.GAME_OVER == true:
		$gameOver.visible = true
		
func _on_button_play_pressed():
	global.GAME_ON = true
	$menu.visible = false
	$inGame.visible = true
	
func _on_button_menu_pressed():
	global.reset_game_values()
	get_tree().reload_current_scene()
	
