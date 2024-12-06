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
	if GameData.Score >= 5:
		GameData.Score -= 500
		GameData.PlayerHealth *= 1.20
		print("HEALED")
		print(GameData.PlayerHealth)
		get_tree().change_scene_to_file("res://purchased_menu.tscn")
	else:
		get_tree().change_scene_to_file("res://youre_broke.tscn")
		print("too broke for health")

func _on_speed_button_down() -> void:
	if GameData.Score >= 500:
		GameData.Score -= 500
		GameData.PlayerSpeed *= 1.2
		GameData.BulletSpeed *= 1.2
		print(GameData.PlayerSpeed)
		print("SPEED")
	else:
		get_tree().change_scene_to_file("res://youre_broke.tscn")
		print("too broke for speed")

func _on_fire_rate_button_down() -> void:
	if GameData.Score >= 750:
		GameData.Score -= 750
		GameData.Fire_Rate *= 1.2
		print(GameData.Fire_Rate + 1)
		print("FIRE-RATE")
	else:
		get_tree().change_scene_to_file("res://youre_broke.tscn")
		print("too broke for fire rate")
	
func _on_bullet_amount_button_down() -> void:
	if GameData.Score >= 850:
		GameData.Score -= 850
		GameData.Burst += 1
		print(GameData.Burst)
		print("BULLET-AMOUNT")
	else:
		get_tree().change_scene_to_file("res://youre_broke.tscn")
		print("too broke bullet amount")

func _on_bullet_damage_button_down() -> void:
	if GameData.Score >= 400:
		GameData.Score -= 400
		GameData.BulletDamage *= 1.15
		print(GameData.BulletDamage)
		print("BULLET-DAMAGE")
	else:
		get_tree().change_scene_to_file("res://youre_broke.tscn")
		print("too broke for bullet damage")
	
func _on_heal_on_kill_button_down() -> void:
	if GameData.Score >= 850:
		GameData.Score -= 850
		GameData.PlayerHealth += 100
		print(GameData.PlayerHealth)
		print("HEAL-ON-KILL")
	else:
		get_tree().change_scene_to_file("res://youre_broke.tscn")
		print("too broke to heal")
