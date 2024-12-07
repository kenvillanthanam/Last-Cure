class_name SafeHouseMenu
extends Control

@onready var start_button = $MarginContainer2/VBoxContainer/PLAY as Button
@onready var end_button = $MarginContainer2/VBoxContainer/QUIT as Button
@onready var health_button = $MarginContainer3/Options1/VBoxContainer/health as Button
@onready var speed_button = $MarginContainer3/Options1/VBoxContainer/speed as Button
@onready var fire_rate_button = $MarginContainer3/Options1/VBoxContainer/fire_rate as Button
@onready var bullet_amount_button = $MarginContainer4/Options2/VBoxContainer/bullet_amount as Button
@onready var bullet_damage_button = $MarginContainer4/Options2/VBoxContainer/bullet_damage as Button
@onready var heal_on_kill_button = $MarginContainer4/Options2/VBoxContainer/heal_on_kill as Button

@onready var start_state = preload("res://scene/ZombieSurvivor.tscn") as PackedScene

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
	GameData.Score = 0.0
	get_tree().change_scene_to_file("res://scene/ZombieSurvivor.tscn")

func _on_quit_pressed() -> void:
	GameData.Score = 0.0
	print("Quitted")
	get_tree().change_scene_to_file("res://scene/main_menu.tscn")
	
func _on_health_button_down() -> void:
	if GameData.Balance >= 300:
		GameData.Balance -= 300
		GameData.PlayerHealth += 20
		$buy_sfx.play()
	else:
		balance_flash()

func _on_speed_button_down() -> void:
	if GameData.Balance >= 500:
		GameData.Balance -= 500
		GameData.PlayerSpeed *= 1.2
		GameData.BulletSpeed *= 1.2
		$buy_sfx.play()
	else:
		balance_flash()

func _on_fire_rate_button_down() -> void:
	if GameData.Balance >= 750:
		GameData.Balance -= 750
		GameData.Fire_Rate *= 1.2
		$buy_sfx.play()
	else:
		balance_flash()
	
func _on_bullet_amount_button_down() -> void:
	if GameData.Balance >= 850:
		GameData.Balance -= 850
		GameData.Burst += 1
		$buy_sfx.play()
	else:
		balance_flash()

func _on_bullet_damage_button_down() -> void:
	if GameData.Balance >= 400:
		GameData.Balance -= 400
		GameData.BulletDamage *= 1.15
		$buy_sfx.play()
	else:
		balance_flash()
	
func _on_heal_on_kill_button_down() -> void:
	if GameData.Balance >= 850:
		GameData.Balance -= 850
		GameData.PlayerHealth += 100
		$buy_sfx.play()
	else:
		balance_flash()

func balance_flash():
	$Balance.modulate = Color.RED
	await get_tree().create_timer(0.25).timeout
	$Balance.modulate = Color.WHITE
