class_name GameOverMenu

extends Control

@onready var quit_button = $QUIT as Button
@onready var play_again_button = $PLAY as Button
@onready var start_state = preload("res://scene/ZombieSurvivor.tscn") as PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	quit_button.pressed.connect(_on_quit_pressed)
	play_again_button.pressed.connect(_on_play_again_pressed)

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_play_again_pressed() -> void:
	GameData.PlayerDeath = false
	GameData.PlayerHealth = 100.0
	GameData.Score = 0.0
	GameData.PlayerSpeed = 120
	GameData.BulletSpeed = 500
	GameData.Burst = 2
	GameData.BulletDamage = 10
	GameData.Fire_Rate = 0.5
	GameData.Balance = 0
	
	get_tree().change_scene_to_file("res://scene/ZombieSurvivor.tscn")
	
