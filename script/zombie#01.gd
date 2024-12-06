extends CharacterBody2D

var life_time = 60.0
var run_speed = 50.0
var health = 10 # change this value to determine how much health a zombie has. 
var damage_giving = false

func _ready() -> void:
	$"zombie anime".play("default")
	#global_position = get_viewport_rect().size+Vector2(128,128)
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
			collision.get_collider().Zombie_damage()
			damage_giving = true
			queue_free()
				
# Zombie health system. Removes preset health amount from health var. 
func takedamage(damage: int) -> void:
	self.health -= damage
	var newblood = preload("res://scene/blood particle.tscn").instantiate()
	newblood.global_position = self.global_position
	get_parent().add_child(newblood)
	newblood.emitting = true
	$"zombie anime".modulate = Color.RED
	await get_tree().create_timer(0.1).timeout
	$"zombie anime".modulate = Color.WHITE
	if health <= 0:
		GameData.Score += 20
		GameData.Balance += 10
		self.queue_free()
	
	
