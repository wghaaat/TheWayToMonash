extends AnimatedSprite2D

var target_position: Vector2
var walking: bool = false
var speed: float = 500.0  # pixels per second
signal walk_finished

func _ready() -> void:
	play('Idle')
	global_position = Vector2(1799.0, 380.0)

func _process(delta: float) -> void:
	if walking:
		var direction = (target_position - position).normalized()
		var distance = position.distance_to(target_position)
		var step = speed * delta

		if step < distance:
			position += direction * step
		else:
			position = target_position
			walking = false
			emit_signal("walk_finished")

func walk_in() -> void:
	target_position = Vector2(686.0, 380.0)
	walking = true
	play('Walk_Left')

func hand_card() -> void:
	play("Hand_Card")
	await animation_finished
	play("Return_Pocket")
	await animation_finished
	play("Idle")

func walk_out() -> void:
	target_position = Vector2(-200.0, 380.0)
	walking = true
	play('Walk_Left')
