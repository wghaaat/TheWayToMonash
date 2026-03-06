extends Control

@export var game_scene_path: String = "res://Scenes/Parkingpanic/ParkingPanic.tscn"
@onready var startGameButton: Button = $StartButton
@onready var tutorialButton: Button  = $TutorialButton
@onready var backButton: Button      = $BackButton
@onready var tutorial: Control       = $Tutorial
@onready var Title: Control       = $Title


func _ready() -> void:
	get_tree().paused = false        # 确保不在暂停状态

	startGameButton.pressed.connect(_on_start_game_button_pressed)
	tutorialButton.pressed.connect(_on_tutorial_button_pressed)
	backButton.pressed.connect(_on_back_button_pressed)

func _on_start_game_button_pressed() -> void:
	get_tree().change_scene_to_file(game_scene_path)

func _on_tutorial_button_pressed() -> void:
	startGameButton.hide()
	tutorialButton.hide()
	Title.hide()
	backButton.show()
	tutorial.show()

func _on_back_button_pressed() -> void:
	tutorial.hide()
	startGameButton.show()
	tutorialButton.show()
	Title.show()
	backButton.hide()
