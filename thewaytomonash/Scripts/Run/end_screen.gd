extends Node2D

@onready var endscreen_text = $RichTextLabel


func final_score(time_left:float) -> void:
	var minute = floor(time_left / 60)
	var second = int(time_left) % 60
	Global.change_time(int(time_left) - 60)
	if time_left == 0:
		endscreen_text.text = '''
	Game Over!
	Time ran out!
		''' 
	else:
		endscreen_text.text = '''
	Made it on time!
	Time left: %d:%d
		''' % [minute, second]
	
		

func _on_return_pressed() -> void:
	var packed_scene := preload("res://Scenes/DEMO/map_demo.tscn")
	get_tree().change_scene_to_packed(packed_scene)
