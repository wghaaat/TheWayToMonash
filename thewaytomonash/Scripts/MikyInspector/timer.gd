extends Node2D

@export var time_left := 20.0
var timer_running := false
@onready var label = $RichTextLabel

signal game_end

func _ready():
	label.text = format_time(time_left)

func start_timer():
	timer_running = true

func _process(delta):
	if timer_running:
		time_left -= delta
		if time_left <= 0:
			time_left = 0
			timer_running = false
			on_timer_finished()
		label.text = format_time(time_left)

func format_time(seconds: float) -> String:
	var mins := int(seconds) / 60
	var secs := int(seconds) % 60
	return "Time Left: %02d:%02d" % [mins, secs]

func on_timer_finished():
	emit_signal("game_end")


func _on_next_customer_pressed() -> void:
	if not timer_running:
		start_timer()
