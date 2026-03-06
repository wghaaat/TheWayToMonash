extends Node

@export var game_scene: PackedScene = load("res://Scenes/Train/CarriageCrawl/CarriageCrawlMenu.tscn")

enum MenuState { START, GAME_OVER }

var current_state = MenuState.START

func game_over():
	current_state = MenuState.GAME_OVER
	var new_scene = game_scene.instantiate()
	get_tree().root.add_child(new_scene)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = new_scene
