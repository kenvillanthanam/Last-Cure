extends Node

var newZombie = PackedScene
var newGhoul = PackedScene
var newTroll = PackedScene

var next_time_to_spawn_zombie : float = 0.0
var next_time_to_spawn_ghoul : float = 0.0
var next_time_to_spawn_troll : float = 0.0
var zombie_spawn_rate : float = 2.3  # CHANGED FROM 5.0 TO 2.3 FOR TESTING
var ghoul_spawn_rate : float = 0.7
var troll_spawn_rate : float = 1.5
var score_accumulator = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	next_time_to_spawn_zombie = Time.get_unix_time_from_system() + (1.0/zombie_spawn_rate)
	next_time_to_spawn_ghoul = Time.get_unix_time_from_system() + (1.0/ghoul_spawn_rate)
	next_time_to_spawn_troll = Time.get_unix_time_from_system() + (1.0/troll_spawn_rate)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	boss_spawn()
	# Check the player health
	if GameData.PlayerHealth <= 0:
		GameData.PlayerHealth = 100.0
		get_tree().change_scene_to_file("res://main_menu.tscn")
	# Spawn Enemies
	if Time.get_unix_time_from_system() >= next_time_to_spawn_zombie:
		spawnZombie()
		next_time_to_spawn_zombie = Time.get_unix_time_from_system() + (1.0/zombie_spawn_rate)
	if Time.get_unix_time_from_system() >= next_time_to_spawn_ghoul:
		spawnGhoul()
		next_time_to_spawn_ghoul = Time.get_unix_time_from_system() + (1.0/ghoul_spawn_rate) 
	if Time.get_unix_time_from_system() >= next_time_to_spawn_troll:
		spawnTroll()
		next_time_to_spawn_troll = Time.get_unix_time_from_system() + (1.0/troll_spawn_rate)
	
	# Time-based score earning
	score_accumulator += delta
	if score_accumulator > 1.0:
		GameData.Score += 1
		score_accumulator = 0.0


#/////////////// DOUBLE CHECK THIS CODE ITS STARTER FOR BOSS SPAWN /////////////////////
func boss_spawn() -> void:
	if GameData.Score > 300:
		print("spawn the boss")
#//////////////////////////////////////////////////////////////////////////////////////
	
func spawnZombie() -> void:
	newZombie = preload("res://zombie#01.tscn").instantiate()
	add_child(newZombie)
	
func spawnGhoul() -> void:
	newGhoul = preload("res://ghoul.tscn").instantiate()
	add_child(newGhoul)

func spawnTroll() -> void:
	newTroll = preload("res://troll.tscn").instantiate()
	add_child(newTroll)

