extends CharacterBody2D


const SPEED = 100.0
var health = 100
var death = false

@onready var end_state = preload("res://game_over_menu.tscn") as PackedScene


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
		$AnimatedSprite2D.play("Move")
	else:
		$AnimatedSprite2D.play("Stop")
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	move_and_slide()

# Survivor health system. Removes preset health amount from health var. 
func damage(damage: int) -> void:
	health = health - damage
	if health <= 0:
		death = true
		death_state()
		self.queue_free()

func Zombie_damage() -> void:
	damage(25)

func death_state() -> void:
	if death:
		get_tree().change_scene_to_packed(end_state)
	
		
