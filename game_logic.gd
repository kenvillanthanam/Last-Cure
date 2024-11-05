extends Node

var newZombie = PackedScene

var next_time_to_spawn_ast : float = 0.0
var spawn_rate : float = 2.3  # CHANGED FROM 5.0 TO 2.3 FOR TESTING


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	next_time_to_spawn_ast = Time.get_unix_time_from_system() + (1.0/spawn_rate)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# check the player health
	if GameData.PlayerHealth <= 0:
		GameData.PlayerHealth = 100.0
		get_tree().change_scene_to_file("res://main_menu.tscn")
	# spawn zombie
	if Time.get_unix_time_from_system() >= next_time_to_spawn_ast:
		spawnZombie()
		next_time_to_spawn_ast = Time.get_unix_time_from_system() + (1.0/spawn_rate)


	
func spawnZombie() -> void:
	newZombie = preload("res://zombie#01.tscn").instantiate()
	add_child(newZombie)
	
