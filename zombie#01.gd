extends CharacterBody2D


var run_speed = 50.0
var health = 30.0
var damage_giving = false

func _ready() -> void:
	$AnimatedSprite2D.play("default")
	#global_position = get_viewport_rect().size+Vector2(128,128)
	global_position = GameData.PlayerPosition + (get_viewport_rect().size/2+Vector2(128,128))*Vector2(float(pow(-1,randi_range(0,1))),float(pow(-1,randi_range(0,1))))
	pass

func _physics_process(delta):
	velocity = Vector2.ZERO
	velocity = position.direction_to(GameData.PlayerPosition) * run_speed
	move_and_slide()
	for i in get_slide_collision_count():	# this collision count always get 2 when zombie hits player, I am not sure how to fix it
		var collision = get_slide_collision(i)
		if collision.get_collider().name == "Survivor":
			collision.get_collider().Zombie_damage()
			damage_giving = true
			queue_free()
				

# Zombie health system. Removes preset health amount from health var. 
func takedamage(damage: int) -> void:
	self.health -= damage
	if health <= 0:
		self.queue_free()
