extends Control

@onready var buy_more_button =$"MarginContainer/HBoxContainer/VBoxContainer/BUY MORE" as Button
@onready var play_game_button =$"MarginContainer/HBoxContainer/VBoxContainer/PLAY GAME" as Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	buy_more_button.button_down.connect(_on_buy_more_button_down)
	play_game_button.button_down.connect(_on_play_game_button_down)



func _on_buy_more_button_down() -> void:
	print("presed")
	get_tree().change_scene_to_file("res://safe_house_menu.tscn")


func _on_play_game_button_down() -> void:
	get_tree().change_scene_to_file("res://ZombieSurvivor.tscn")
