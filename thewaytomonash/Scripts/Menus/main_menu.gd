extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MainMenu/StartBtn.grab_focus()
	AudioPlayer.menu_screen()


func _on_start_btn_pressed() -> void:
	# change starting sequence? E.g. Select static difficulty
	#get_tree().change_scene_to_file()
	Global.set_map("cranbourne_map")
	var packed_scene := preload("res://Scenes/Menus/character_select.tscn")
	get_tree().change_scene_to_packed(packed_scene)
	



func _on_options_btn_pressed() -> void:
	#var options_scene = load().instance()
	#get_tree().current_scene.add_child(options_scene)
	pass


func _on_exit_btn_pressed() -> void:
	get_tree().quit()


func _on_demo_btn_pressed() -> void:
	Global.set_map("demo_map")
	var packed_scene := preload("res://Scenes/Menus/character_select.tscn")
	get_tree().change_scene_to_packed(packed_scene)
