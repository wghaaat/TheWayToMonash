extends Control

@onready var stats_label: RichTextLabel = $Panel/StatsLabel
@onready var restart_btn: Button = $Panel/RestartBtn
@onready var back_btn: Button = $Panel/BackBtn

func _ready() -> void:
	# calculate final score
	AudioPlayer.win_screen()
	var final_score = Global.money * 20 + Global.time * 100 - Global.carbonFootprint * 50
	var grades = ['P', 'C', 'D', 'HD']
	var grade = grades[min(round(final_score/10000), 3)]
	# display state
	stats_label.text = """You made it to Monash!

Time: %.1f
Money: %.1f
CO₂: %.1f
Final Score: %.1f
Final Grade: %.s""" % [
		Global.time, Global.money, Global.carbonFootprint, final_score, grade
	]

	
	restart_btn.pressed.connect(_on_restart_pressed)
	back_btn.pressed.connect(_on_back_pressed)


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/Menus/character_select.tscn")
	queue_free()


func _on_back_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/Menus/main_menu.tscn")
	queue_free()
