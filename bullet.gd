extends Area2D


const SPEED = 500.0
var bullet_direction : Vector2
var die_time = 10.0
var damage = 5.0 # change this value to determine how much damage the bullets deal. 


func _ready() -> void:
	$AnimatedSprite2D.play("default")

func _process(delta: float) -> void:
	position -= bullet_direction * SPEED * delta
	die_time -= delta
	if die_time < 0:
		self.queue_free()
	

# Som starter code, very simple damage checking and freeing. 
func _on_body_entered(body: Node2D) -> void:  
	if body.name!="Survivor" && body.has_method("takedamage"):
		body.takedamage(damage)
		self.queue_free()
	elif body.name != "Survivor":
		self.queue_free()
	
