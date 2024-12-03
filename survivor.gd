extends CharacterBody2D

var SPEED = 120.0

@onready var end_state = preload("res://game_over_menu.tscn") as PackedScene
@onready var shop_menu = preload("res://safe_house_menu.tscn") as PackedScene

func _ready() -> void:
	GameData.PlayerHealth = 100.0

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

	if direction:
		velocity = direction * SPEED
		$"Player animation".play("Move")
	else:
		$"Player animation".play("Stop")
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	move_and_slide()

# Survivor health system. Removes preset health amount from health var. 
func damage(damage: int) -> void:
	GameData.PlayerHealth = GameData.PlayerHealth - damage
	if GameData.PlayerHealth <= 0:
		GameData.PlayerDeath = true
		death_state()
		self.queue_free()

func Zombie_damage() -> void:
	damage(1)

func Ghoul_damage() -> void:
	damage(15)

func Troll_damage() -> void:
	damage(5)

func Boss1_damage() -> void:
	damage(60)

func death_state() -> void:
	if GameData.PlayerDeath:
		get_tree().change_scene_to_packed(end_state)
		
