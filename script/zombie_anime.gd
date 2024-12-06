extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var facing = sign(global_position.direction_to(GameData.PlayerPosition).x)
	if facing == sign(scale.x):
		scale.x = -scale.x
