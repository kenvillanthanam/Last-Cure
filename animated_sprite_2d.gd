extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mouse_position = get_viewport().get_mouse_position().x
	if mouse_position > 0:
		scale.x = scale.x*1
	elif mouse_position < 0:
		scale.x = scale.x*-1
