extends Node

@onready var quit_button = $"Survivor/Camera2D/Quit Button" as Button
@onready var resume_button = $"Survivor/Camera2D/Resume Button" as Button

# Preloaded enemy scenes
var zombie_scene = preload("res://scene/zombie#01.tscn")
var ghoul_scene = preload("res://scene/ghoul.tscn")
var troll_scene = preload("res://scene/troll.tscn")
var boss1_scene = preload("res://scene/boss_#1.tscn")

# Spawn control variables
var boss_1_spawned = false
var boss_1_spawn_threshold = 1000

var zombie_timer = 0.0
var ghoul_timer = 0.0
var troll_timer = 0.0
var score_accumulator = 0.0

var zombie_spawn_rate : float = 0.7
var ghoul_spawn_rate : float = 1.5
var troll_spawn_rate : float = 2.0

# Reduced spawn rates after boss spawns, higher numbers means a rarer spawn. 
var reduced_zombie_spawn_rate : float = 1.4
var reduced_ghoul_spawn_rate : float = 3.0
var reduced_troll_spawn_rate : float = 4.0

func _ready() -> void:
	GameData.Score = 0.0
	process_mode = Node.PROCESS_MODE_PAUSABLE
	resume_button.hide()
	quit_button.hide()
	

func _process(delta: float) -> void:
	if Input.is_action_pressed("Escape"):
		get_tree().paused = true
		resume_button.show()
		quit_button.show()
	# Adjusted spawn rates if boss is spawned
	if boss_1_spawned:
		spawn_enemies(delta, reduced_zombie_spawn_rate, reduced_ghoul_spawn_rate, reduced_troll_spawn_rate)
	else:
		spawn_enemies(delta, zombie_spawn_rate, ghoul_spawn_rate, troll_spawn_rate)

	# Score accumulation
	score_accumulator += delta
	if score_accumulator > 1.0:
		GameData.Score += 1
		score_accumulator = 0.0

	# Boss spawn logic
	if GameData.Score > boss_1_spawn_threshold:
		boss_spawn()
		boss_1_spawn_threshold += 1000 # Change this value to chabge when boss spawns. Higher is more rare
		boss_1_spawned = true

func spawn_enemies(delta: float, z_rate: float, g_rate: float, t_rate: float) -> void:
	# Zombie spawn timer
	zombie_timer += delta
	if zombie_timer >= z_rate:
		spawnZombie()
		zombie_timer = 0.0

	# Ghoul spawn timer
	ghoul_timer += delta
	if ghoul_timer >= g_rate:
		spawnGhoul()
		ghoul_timer = 0.0

	# Troll spawn timer
	troll_timer += delta
	if troll_timer >= t_rate:
		spawnTroll()
		troll_timer = 0.0


# code for all the spawning
func spawnZombie() -> void:
	var zombie_instance = zombie_scene.instantiate()
	add_child(zombie_instance)

func spawnGhoul() -> void:
	var ghoul_instance = ghoul_scene.instantiate()
	add_child(ghoul_instance)

func spawnTroll() -> void:
	var troll_instance = troll_scene.instantiate()
	add_child(troll_instance)

func boss_spawn() -> void:
	var boss_instance = boss1_scene.instantiate()
	add_child(boss_instance)
	print("Boss spawn check ")


func _on_quit_button_pressed() -> void:
	quit_button.hide()
	resume_button.hide()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scene/main_menu.tscn")


func _on_resume_button_pressed() -> void:
	quit_button.hide()
	resume_button.hide()
	get_tree().paused = false
