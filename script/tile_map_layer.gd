extends TileMapLayer

var width = 128
var height = 128
var timer = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	place_tile(GameData.PlayerPosition, delta)
	timer += delta

func place_tile(position, delta):
	
	var newsafehouse = null
	var tile_pos = local_to_map(position)
	

	for x in range(width):
		for y in range(height):
			var set_pos = Vector2i(tile_pos.x-width/2+x, tile_pos.y-height/2+y)
			if get_cell_source_id(set_pos) == -1:
				if randi_range(0,20) == 0:
					set_cell(set_pos,0,Vector2i(12,12+randi_range(0,1)),0)
					if randi_range(0,50) == 0:
						place_obstacle(to_global(map_to_local(set_pos)))
				else:
					set_cell(set_pos,0,Vector2i(12,11),0)
			

func place_obstacle(pos):
	var newObstacle = null
	match randi_range(0,6):
		0:
			if timer > GameData.SafehouseSpawnTime:
				newObstacle = preload("res://scene/safehouse.tscn").instantiate()
				timer = 0.0
			else:
				newObstacle = preload("res://scene/truck.tscn").instantiate() # for placement
			
		1:
			newObstacle = preload("res://scene/truck.tscn").instantiate()
		2:  
			newObstacle = preload("res://scene/truck_2.tscn").instantiate()
		3:
			newObstacle = preload("res://scene/fence_1.tscn").instantiate()
		4:
			newObstacle = preload("res://scene/fence_2.tscn").instantiate()
		5:
			newObstacle = preload("res://scene/car_wreck.tscn").instantiate()
		6:
			newObstacle = preload("res://scene/car_wreck_2.tscn").instantiate()
	newObstacle.position = pos
	self.get_parent().add_child(newObstacle)
