extends Node2D

var place = null;  # GDScript does not support typing that well. This is a Checkpoint btw.

func _ready() -> void:
	if place:
		place.set_active(true)

func set_place(checkpoint) -> void:
	place = checkpoint
	place.set_active(true)
