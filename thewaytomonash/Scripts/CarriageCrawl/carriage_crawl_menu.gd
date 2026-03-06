extends Control

@export var game_scene: PackedScene
@onready var title = $"Title and game deets"
@onready var button = $StartEndButton

func _ready():
	update_ui()
	button.pressed.connect(button_pressed)
	
enum MenuState { START, GAME_OVER }

func button_pressed():
	if game_scene:
		if GameState.current_state == MenuState.GAME_OVER:
			var packed_scene := preload("res://Scenes/DEMO/map_demo.tscn")
			GameState.current_state = MenuState.START
			get_tree().change_scene_to_packed(packed_scene)
		else:
			AudioPlayer.carriage_game()
			var new_scene = game_scene.instantiate()
			get_tree().root.add_child(new_scene)
			get_tree().current_scene.queue_free()
			get_tree().current_scene = new_scene

func show_game_over():
	GameState.current_state = MenuState.GAME_OVER
	update_ui()

func update_ui():
	if GameState.current_state == MenuState.START:
		title.text = "CarriageCrawl"
		button.text = "Start Game"
	elif GameState.current_state == MenuState.GAME_OVER:
		title.text = "Game Over!"
		button.text = "Back to Menu"
