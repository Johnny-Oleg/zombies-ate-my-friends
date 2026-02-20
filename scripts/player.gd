extends CharacterBody2D

@export var speed: float = 400.0
@onready var idle_sprite = $body/idle
@onready var attack_sprites = $body/attackSprites
@onready var knife_sprite = $body/knife
@onready var muzzle = $aim
@onready var shoot_controller = $shootController
@onready var reload_timer = $TimerReloading
@onready var knife_attack_timer = $TimerKnifeAttack
@onready var hurting_animation = $AnimationPlayer
@onready var hurting_timer = $TimerHurting
@onready var hit_box_area = $Area2D
@onready var camera_shaker = $Camera2D

const ZOMBIE_DAMAGE: int = 30
const HURT_COOLDOWN: float = 2.0
var is_invunnerable: bool = false

func _ready():
	add_to_group("player")
	reload_timer.wait_time = global.RELOAD_TIME
	reload_timer.one_shot = true
	knife_attack_timer.one_shot = true
	hurting_timer.wait_time = HURT_COOLDOWN
	hurting_timer.one_shot = true
	
func _physics_process(delta):
	if global.GAME_OVER == true or global.GAME_ON == false:
		return
		
	rotate_towards_mouse()
	
	var input_vector = get_input_vector()
	velocity = input_vector * speed
	move_and_slide()
	
	shoot_controller.process_controller(delta)
	handles_sprite_state()
	
func rotate_towards_mouse() -> void:
	var mouse_position = get_global_mouse_position()
	look_at(mouse_position)
	
func get_input_vector() -> Vector2:
	var direction = Vector2.ZERO
	
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1
	return direction.normalized()
	
func handles_sprite_state():
	var is_knife_attacking = shoot_controller.is_knife_attacking
	var is_reloading = !reload_timer.is_stopped()
	var is_shooting = Input.is_action_pressed("left_click")
	
	if is_knife_attacking == true:
		attack_sprites.visible = false
		knife_sprite.visible = true
		idle_sprite.visible = false
	elif is_shooting == true or is_reloading == true:
		attack_sprites.visible = true
		knife_sprite.visible = false
		idle_sprite.visible = false
	else:
		attack_sprites.visible = false
		knife_sprite.visible = false
		idle_sprite.visible = true
	
func cancel_reload() -> void:
	if not reload_timer.is_stopped():
		reload_timer.stop()
		
func take_damage(damage: int) -> void:
	if is_invunnerable == true:
		return
		
	global.PLAYER_HEALTH -= damage
	is_invunnerable = true
	hurting_animation.play("hurting")
	$sounds/hurt.play()
	hurting_timer.start()
	

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("zombie") and not is_invunnerable and global.GAME_OVER == false:
		if camera_shaker:
			camera_shaker.start_shake(8.0, 0.2)
		if global.PLAYER_HEALTH <= 0:
			global.GAME_OVER = true
			return
		take_damage(ZOMBIE_DAMAGE)


func _on_timer_hurting_timeout():
	if global.GAME_OVER == true:
		return
	
	is_invunnerable = false
	hurting_animation.play("idle")
	
	var overlapping_areas = hit_box_area.get_overlapping_areas()
	
	for area in overlapping_areas:
		if area.is_in_group("zombie"):
			if camera_shaker:
				camera_shaker.start_shake(10.0, 0.1)
			take_damage(ZOMBIE_DAMAGE)
			return

	
	
	
