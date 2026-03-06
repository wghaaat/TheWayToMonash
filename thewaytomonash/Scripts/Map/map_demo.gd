extends Node2D

@onready var player = $PlayerMap
@onready var nodeContainer = $Map/ClipMap/NodeContainer
@onready var fade_rect := $CanvasLayer2/ColorRect
@onready var canvas := $CanvasLayer2/ColorRect
# Called when the node enters the scene tree for the first time.

func _ready():
	AudioPlayer.map_screen()
	Global.connect("location_changed", Callable(self, "_on_location_changed"))
	call_deferred("set_player", nodeContainer.get_child(Global.location))
	var tween := create_tween()
	fade_rect.visible = true
	tween.tween_property(fade_rect, "modulate:a", 0.0, 1.0).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
	tween.finished.connect(func():
		start_intro()
	)

func start_intro():
	if Global.not_seen_intro:
		Dialogic.signal_event.connect(_on_dialogic_timeline_end)
		Dialogic.start('MapTutorial')
		Global.not_seen_intro = false
	else:
		_on_dialogic_timeline_end("done")

func set_player(checkpoint) -> void:
	player.set_place(checkpoint)

func _on_location_changed(new_value):
	player.place.set_active(false)
	set_player(nodeContainer.get_child(new_value))
	check_for_ending()
	
func check_for_ending():
	var current_place = Global.location
	var current_node = nodeContainer.get_child(current_place)
	print("Checking place:", current_node.name)
	
	if current_node.name == 'Goal':
		print("Player reached Monash Clayton Campus – showing ending screen!")
		_show_ending_screen()

func _show_ending_screen():
	print("Player reached Monash Clayton Campus – demo complete!")
	
	var fade = fade_rect
	fade.visible = true
	fade.modulate = Color(0,0,0,0)
	var tween = create_tween()
	tween.tween_property(fade, "modulate:a", 1.0, 1.0)
	tween.finished.connect(func():
		get_tree().paused = false
		get_tree().change_scene_to_file("res://Scenes/DEMO/ending_screen.tscn")
	)

func _on_dialogic_timeline_end(timeline_name: String):
	print("what")
	fade_rect.visible = false
	canvas.visible = false
