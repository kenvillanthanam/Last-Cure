extends StaticBody2D

@onready var shop_menu = preload("res://scene/safe_house_menu.tscn") as PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"Enter countdown".visible = false
	$SafeHouseCollisionArea.connect("body_entered", Callable(self, "_on_body_entered"))
	

func _on_safe_house_collision_area_body_entered(body:Node2D) -> void:
	if body is CharacterBody2D and body.is_in_group("player"):
		$unlcok.play()
		$"Enter countdown".visible = true
		await get_tree().create_timer(1.5).timeout
		$"door open".play()
		await get_tree().create_timer(1.5).timeout
		GameData.Score = 0.0
		get_tree().change_scene_to_packed(shop_menu)
