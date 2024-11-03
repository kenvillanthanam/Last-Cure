class_name MainMenu
extends Control


@onready var start_button = $MarginContainer/HBoxContainer/VBoxContainer/PLAY as Button
@onready var end_button = $MarginContainer/HBoxContainer/VBoxContainer/QUIT as Button
@onready var start_state = preload("res://ZombieSurvivor.tscn") as PackedScene



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# these lines of code take the already creadted button in the onready's and then connect them to a specific action from the node tab
	start_button.button_down.connect(on_start_down)
	end_button.button_down.connect(on_quit_down)


func on_start_down() -> void:
	# if the button is pressed, we change the scene to the mani game scene. 
	get_tree().change_scene_to_packed(start_state)

func on_quit_down() -> void:
	# if the button is pressed, quit the game. 
	get_tree().quit()
