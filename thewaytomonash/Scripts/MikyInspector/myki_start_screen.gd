extends Node2D

@onready var startGameButton = $StartGameButton
@onready var tutorialButton = $TutorialButton
@onready var backButton = $BackButton
@onready var tutorial = $Tutorial

func _on_start_game_button_pressed() -> void:
	AudioPlayer.myki_game()
	var packed_scene := preload("res://Scenes/MikyInspector/myki_inspection_game.tscn")
	get_tree().change_scene_to_packed(packed_scene)

func _on_tutorial_button_pressed() -> void:
	startGameButton.hide()
	tutorialButton.hide()
	backButton.show()
	tutorial.show()

func _on_back_button_pressed() -> void:
	startGameButton.show()
	tutorialButton.show()
	backButton.hide()
	tutorial.hide()
