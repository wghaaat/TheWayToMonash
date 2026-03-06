extends Node2D

@onready var score_text: RichTextLabel = $RichTextLabel
const correct_sound = preload("res://Music/Sounds/Correct.mp3")
const wrong_sound = preload("res://Music/Sounds/Wrong.mp3")

var score: int = 0:
	set(value):
		var previous = score
		score = value
		score_text.text = "Score: %d" % score

		if score > previous:
			AudioPlayer.play_FX(correct_sound, 5)
			await flash_color(Color.GREEN)
			
		elif score < previous:
			AudioPlayer.play_FX(wrong_sound, 5)
			await flash_color(Color.RED)

func set_score(value: int) -> void:
	self.score = value

func increment_score(value: int) -> void:
	self.score += value

func flash_color(color: Color) -> void:
	score_text.modulate = color
	var tween := create_tween()
	tween.tween_property(score_text, "modulate", Color.WHITE, 0.5)
	await tween.finished
