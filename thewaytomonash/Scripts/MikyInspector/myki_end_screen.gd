extends Node2D

@onready var endscreen_text = $RichTextLabel
var score = 0

func final_score(correct_verdicts: int, incorrect_verdicts: int, final_score: int) -> void:
	endscreen_text.text = '''
Game Over!
Correct Verdicts: %d
Incorrect Verdicts: %d
Final Score: %d
	''' % [correct_verdicts, incorrect_verdicts, final_score]
	score = final_score

func _on_return_pressed() -> void:
	Global.change_money(score/50.0)
	var packed_scene := preload("res://Scenes/DEMO/map_demo.tscn")
	get_tree().change_scene_to_packed(packed_scene)
