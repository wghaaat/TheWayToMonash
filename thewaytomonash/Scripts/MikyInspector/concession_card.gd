extends Area2D

@onready var expiry = $expiry

var dragging := false
var drag_offset := Vector2.ZERO

func setup(day: int, month: int, year: int) -> void:
	expiry.text = "EXP: %d/%d/%d" % [day, month, year]

func _ready():
	input_pickable = true

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				dragging = true
				drag_offset = global_position - event.position
			else:
				dragging = false

func _process(delta):
	if dragging:
		var target_pos = get_global_mouse_position() + drag_offset
		var screen_size = get_viewport_rect().size

		target_pos.x = clamp(target_pos.x, 0, screen_size.x)
		target_pos.y = clamp(target_pos.y, 0, screen_size.y)

		global_position = target_pos
