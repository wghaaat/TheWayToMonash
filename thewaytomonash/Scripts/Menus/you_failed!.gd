extends Control

@onready var stats_label: RichTextLabel = $Panel/StatsLabel
@onready var restart_btn: Button = $Panel/RestartBtn
@onready var back_btn: Button = $Panel/BackBtn

func _ready() -> void:
	AudioPlayer.fail_screen()
	# calculate final score
	var final_score = Global.money * 20 + Global.time * 100 - Global.carbonFootprint * 50
	# display state
	stats_label.text = """You failed to get to Monash!

Final Score: %.1f
Final Grade: N""" % [
		final_score]

	
	restart_btn.pressed.connect(_on_restart_pressed)
	back_btn.pressed.connect(_on_back_pressed)


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/Menus/character_select.tscn")


func _on_back_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/Menus/main_menu.tscn")
