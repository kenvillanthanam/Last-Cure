extends Sprite2D

@export var bulletScene = preload("res://scene/bullet.tscn")
@export var mainNode : Node2D

var shooting = false
var fire_rate = GameData.Fire_Rate
var next_time_to_fire : float = 0.0
var burstInterval = 0.0
var burst = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !GameData.PlayerDeath:
		self.look_at(get_global_mouse_position())
		if !shooting and Time.get_unix_time_from_system() >= next_time_to_fire:
			shooting = true
			next_time_to_fire = Time.get_unix_time_from_system() + (1.0/fire_rate)
		if shooting:
			if burstInterval > 0.05:
				shoot()
				burst += 1
				burstInterval = 0.0
			else:
				burstInterval += delta
		if burst > GameData.Burst: # CHANGE THIS VALUE FOR MORE BULLETS. BULLET_COUNT = BurstNumber - 1
			shooting = false
			burst = 0
	

func shoot():
	$fire_sound.play()
	var bullet = bulletScene.instantiate()
	bullet.global_position = GameData.PlayerPosition
	bullet.bullet_direction = (global_position - get_global_mouse_position()).normalized()
	mainNode.add_child(bullet)
	pass
