extends CharacterBody2D

var run_speed = GameData.PlayerSpeed
var health = GameData.BulletDamage * 25 # change this value to determine how much health an enemy has. 
var damage_giving = false

func _ready() -> void:
	$AnimatedSprite2D.play("BOSS_1_MOVEMENT")
	global_position = GameData.PlayerPosition + (get_viewport_rect().size/2+Vector2(128,128))*Vector2(float(pow(-1,randi_range(0,1))),float(pow(-1,randi_range(0,1))))
	pass

func _physics_process(delta):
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
	if health <= 0:
		GameData.Score += 500
		self.queue_free()


