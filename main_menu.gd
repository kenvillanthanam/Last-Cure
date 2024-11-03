class_name MainMenu
extends Control


@onready var start_button = $MarginContainer/HBoxContainer/VBoxContainer/PLAY as Button
@onready var end_button = $MarginContainer/HBoxContainer/VBoxContainer/QUIT as Button
@onready var start_state = preload("res://ZombieSurvivor.tscn") as PackedScene



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.button_down.connect(on_start_down)
	end_button.button_down.connect(on_quit_down)


func on_start_down() -> void:
	get_tree().change_scene_to_packed(start_state)

func on_quit_down() -> void:
	get_tree().quit()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
