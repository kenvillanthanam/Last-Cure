extends Node
var PlayerPosition : Vector2
var PlayerHealth = 100.0
var PlayerDeath = false
var Score = 0
var SafehouseSpawnTime = 30.0
var PlayerSpeed = 120
var BulletSpeed = 500
var Burst = 2
var BulletDamage = 10
var Fire_Rate = 0.5
var Balance = 0
var HighestScore = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Score > HighestScore:
		HighestScore = Score
