extends Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameData.HighestScore > 0:
		visible = true
	text = "Highest Score:\n%d" %GameData.HighestScore
