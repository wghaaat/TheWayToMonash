extends Control

var dragging := false
var drag_origin := Vector2()
var map_origin := Vector2()

var clamp_bounds := Rect2(Vector2(-500, 0), Vector2(2000, 1000))

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging = true
			drag_origin = get_global_mouse_position()
			map_origin = global_position
		else:
			dragging = false

	elif event is InputEventMouseMotion and dragging:
		var delta = get_global_mouse_position() - drag_origin
		var new_pos = map_origin + delta

		var half_size = size * 0.5
		var new_center = new_pos + half_size

		# Clamp the center to stay within the center of clamp_bounds
		var min_center = clamp_bounds.position + half_size
		var max_center = clamp_bounds.position + clamp_bounds.size - half_size

		new_center.x = clamp(new_center.x, min_center.x, max_center.x)
		new_center.y = clamp(new_center.y, min_center.y, max_center.y)

		global_position = new_center - half_size
