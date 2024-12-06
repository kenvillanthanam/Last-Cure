extends CharacterBody2D

var SPEED = GameData.PlayerSpeed
var flash_flag = false

@onready var end_state = preload("res://scene/game_over_menu.tscn") as PackedScene
@onready var shop_menu = preload("res://scene/safe_house_menu.tscn") as PackedScene



func _ready() -> void:
	flash_flag = false

func _physics_process(delta: float) -> void:
	
	GameData.PlayerPosition = position

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Vector2(0.0,0.0)
	if Input.is_action_pressed("W"):
		direction += Vector2(0.0,-1.0)
	if Input.is_action_pressed("A"):
		direction += Vector2(-1.0,0.0)
	if Input.is_action_pressed("S"):
		direction += Vector2(0.0,1.0)
	if Input.is_action_pressed("D"):
		direction += Vector2(1.0,0.0)
		
	if !GameData.PlayerDeath:
		if direction:
			velocity = direction * SPEED
			$"Player animation".play("Move")
		else:
			$"Player animation".play("Stop")
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.y = move_toward(velocity.y, 0, SPEED)
		move_and_slide()
	
	# screen effect
	if 0 < GameData.PlayerHealth and GameData.PlayerHealth <= 10:
		$Camera2D/ColorRect.modulate.a = 1.0
	elif GameData.PlayerHealth > 10:
		$Camera2D/ColorRect.modulate.a = 0.0

# Survivor health system. Removes preset health amount from health var. 
func damage(damage: int) -> void:
	GameData.PlayerHealth = GameData.PlayerHealth - damage
	print(GameData.PlayerHealth)
	
	# player hit effect
	blood_particle()
	$"Player animation".modulate = Color.RED
	await get_tree().create_timer(0.1).timeout
	$"Player animation".modulate = Color.WHITE
	$ZombieBite.play()
	
	if GameData.PlayerHealth <= 0:
		GameData.PlayerDeath = true
		$"Player animation/Weapon".visible = false
		$"Player animation".play("death")
		if !$death_sound.playing:
			$death_sound.play()
		if !flash_flag:
			flash_flag = true
			$Camera2D/ColorRect.modulate.a = 255.0
			await get_tree().create_timer(0.05).timeout
			$Camera2D/ColorRect.modulate.a = 1.0
		
		for i in range(10):
			blood_particle()
			await get_tree().create_timer(0.2).timeout
			
		death_state()
		self.queue_free()

func Zombie_damage() -> void:
	damage(25)

func Ghoul_damage() -> void:
	damage(25)

func Troll_damage() -> void:
	damage(25)

func Boss1_damage() -> void:
	damage(60)

func death_state() -> void:
	if GameData.PlayerDeath:
		get_tree().change_scene_to_packed(end_state)
		
func blood_particle():
	var newblood = preload("res://scene/blood particle.tscn").instantiate()
	newblood.global_position = self.global_position
	get_parent().add_child(newblood)
	newblood.emitting = true

	
