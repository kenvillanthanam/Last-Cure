extends CharacterBody2D

<<<<<<< HEAD:boss_#1.gd
var run_speed = GameData.PlayerSpeed
var health = GameData.BulletDamage * 25 # change this value to determine how much health an enemy has. 
=======
var life_time = 60.0
var run_speed = 70
var health = 450 # change this value to determine how much health an enemy has. 
>>>>>>> e9b9284 (Added SFX, BGM. Refined animations, menu trees, and UI. Added balance system. Added safehouse entering delay. Added tutorial. Optimized performance. Reorgnized project folder. Tested and debugged the game):script/boss_#1.gd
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
	move_and_slide()
	for i in range(get_slide_collision_count()): # changed to search in the range of get_slide_collision_count()
		var collision = get_slide_collision(i)
		if collision.get_collider().name == "Survivor" and !damage_giving:
			collision.get_collider().Boss1_damage()
			damage_giving = true
			queue_free()
				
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
