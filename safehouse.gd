extends StaticBody2D

@onready var shop_menu = preload("res://safe_house_menu.tscn") as PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$SafeHouseCollisionArea.connect("body_entered", Callable(self, "_on_body_entered"))
	

func _on_safe_house_collision_area_body_entered(body:Node2D) -> void:
	print("collided")
	if body is CharacterBody2D and body.is_in_group("player"):
		print("Player collided")
		get_tree().change_scene_to_packed(shop_menu)
