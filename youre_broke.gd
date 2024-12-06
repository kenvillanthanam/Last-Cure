extends Control

@onready var return_button = $"MarginContainer/HBoxContainer/VBoxContainer/Return Button" as Button
@onready var playAgain_button = $MarginContainer/HBoxContainer/VBoxContainer/Button as Button
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	return_button.button_down.connect(_on_return_button_button_down)
	playAgain_button.button_down.connect(_on_button_button_down)
func _on_return_button_button_down() -> void:
	get_tree().change_scene_to_file("res://safe_house_menu.tscn")


func _on_button_button_down() -> void:
	get_tree().change_scene_to_file("res://ZombieSurvivor.tscn")
