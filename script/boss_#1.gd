extends CharacterBody2D

var life_time = 60.0
var run_speed = 70
var health = 450 # change this value to determine how much health an enemy has. 

var damage_giving = false

func _ready() -> void:
	$AnimatedSprite2D.play("BOSS_1_MOVEMENT")
	global_position = GameData.PlayerPosition + (get_viewport_rect().size/2+Vector2(128,128))*Vector2(float(pow(-1,randi_range(0,1))),float(pow(-1,randi_range(0,1))))
	pass

func _physics_process(delta):
	life_time -= delta
	if life_time < 0:
		queue_free()
	velocity = Vector2.ZERO
	velocity = position.direction_to(GameData.PlayerPosition) * run_speed
	if !damage_giving:
		move_and_slide()
	var collision = get_last_slide_collision()
	if collision != null:
		if collision.get_collider().name == "Survivor" and !damage_giving:
			collision.get_collider().Boss1_damage()
			damage_giving = true
			await get_tree().create_timer(2).timeout
			damage_giving = false

				
# Ghoul health system. Removes preset health amount from health var. 
func takedamage(damage: int) -> void:
	self.health -= damage
	var newblood = preload("res://scene/blood particle.tscn").instantiate()
	newblood.global_position = self.global_position
	get_parent().add_child(newblood)
	newblood.emitting = true
	$AnimatedSprite2D.modulate = Color.RED
	await get_tree().create_timer(0.1).timeout
	$AnimatedSprite2D.modulate = Color.WHITE
	if health <= 0:
		GameData.Score += 500
		GameData.Balance += 250
		self.queue_free()
