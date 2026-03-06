extends Node2D

@onready var player = $Player
@onready var fade_rect := $CanvasLayer/ColorRect
@onready var tween := $CanvasLayer/Tween

func _ready() -> void:
	if Dialogic.current_timeline != null:
		return
	Dialogic.signal_event.connect(_on_dialogic_timeline_end)
	Dialogic.start('OpeningTutorial')
	AudioPlayer.stop()

	get_viewport().set_input_as_handled()

func _process(delta: float) -> void:
	pass

# Callback for when the Dialogic timeline ends
func _on_dialogic_timeline_end(timeline_name: String) -> void:
	Dialogic.signal_event.disconnect(_on_dialogic_timeline_end)
	player.global_position = Vector2(863.0, 356.0)
	player.enabled = true


func _on_area_2d_area_entered(area: Area2D) -> void:
	var tween := create_tween()
	player.enabled = false
	fade_rect.visible = true
	tween.tween_property(fade_rect, "modulate:a", 1.0, 1.0).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
	tween.finished.connect(func():
		var packed_scene := preload("res://Scenes/DEMO/map_demo.tscn")
		get_tree().change_scene_to_packed(packed_scene)
	)
