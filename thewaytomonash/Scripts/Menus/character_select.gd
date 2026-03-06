extends Panel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_game() -> void:
	var packed_scene := preload("res://Scenes/Events/intro_scene.tscn")
	# Reset everything
	Global.money = 10.00
	Global.time = 600 # Measured in minutes
	Global.carbonFootprint = 2*(Constants.co2PerKm) # Measured in kg
	Global.location = 0
	Global.not_seen_intro = true
	get_tree().change_scene_to_packed(packed_scene)


func _on_char_3_pressed() -> void:
	Global.change_anim("res://Characters/nb1/nb1.tscn")
	start_game()


func _on_char_2_pressed() -> void:
	Global.change_anim("res://Characters/woman1/woman1.tscn")
	start_game()


func _on_char_1_pressed() -> void:
	Global.change_anim("res://Characters/man1/man1.tscn")
	start_game()
