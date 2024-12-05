class_name SafeHouseMenu
extends Control

@onready var start_button = $MarginContainer/HBoxContainer/VBoxContainer/PLAY as Button
@onready var end_button = $MarginContainer/HBoxContainer/VBoxContainer/QUIT as Button
@onready var health_button = $MarginContainer/Options1/VBoxContainer/health as Button
@onready var speed_button = $MarginContainer/Options1/VBoxContainer/speed as Button
@onready var fire_rate_button = $MarginContainer/Options1/VBoxContainer/fire_rate as Button
@onready var bullet_amount_button = $MarginContainer/Options2/VBoxContainer/bullet_amount as Button
@onready var bullet_damage_button = $MarginContainer/Options2/VBoxContainer/bullet_damage as Button
@onready var heal_on_kill_button = $MarginContainer/Options2/VBoxContainer/heal_on_kill as Button

@onready var start_state = preload("res://ZombieSurvivor.tscn") as PackedScene

func _ready() -> void:
	
	start_button.pressed.connect(_on_play_pressed)
	end_button.pressed.connect(_on_quit_pressed)
	health_button.button_down.connect(_on_health_button_down)
	speed_button.button_down.connect(_on_speed_button_down)
	fire_rate_button.button_down.connect(_on_fire_rate_button_down)
	bullet_amount_button.button_down.connect(_on_bullet_amount_button_down)
	bullet_damage_button.button_down.connect(_on_bullet_damage_button_down)
	heal_on_kill_button.button_down.connect(_on_heal_on_kill_button_down)
	

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://ZombieSurvivor.tscn")

func _on_quit_pressed() -> void:
	print("Quitted")
	get_tree().quit()
	
func _on_health_button_down() -> void:
	GameData.PlayerHealth = GameData.PlayerHealth * 1.50
	print("HEALED")

func _on_speed_button_down() -> void:
	print("SPEED")

func _on_fire_rate_button_down() -> void:
	print("FIRE-RATE")
	
func _on_bullet_amount_button_down() -> void:
	print("BULLET-AMOUNT")

func _on_bullet_damage_button_down() -> void:
	print("BULLET-DAMAGE")
	
func _on_heal_on_kill_button_down() -> void:
	print("HEAL-ON-KILL")
