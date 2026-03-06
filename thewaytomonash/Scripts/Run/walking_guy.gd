extends CharacterBody2D

class_name WalkingGuy

const SPEED = 400.0
const JUMP_VELOCITY = -400.0
var dir: Vector2
var random_number

func _ready() -> void:
	$Sprite2D/AnimationPlayer.play("animation/idle_left")
	randomize()

func _physics_process(delta):
	velocity = SPEED * dir 
	move_and_slide()
	
	
func _on_direction_timer_timeout():
	$DirectionTimer.wait_time = choose([0.5,0.75,1])
	random_number = randi_range(0,4)
	dir = [Vector2.LEFT,Vector2.RIGHT,Vector2.UP,Vector2.DOWN,Vector2(0,0)][random_number]
	
	if random_number == 0:
		$Sprite2D/AnimationPlayer.play("animation/walk_left")
	elif random_number == 1:
		$Sprite2D/AnimationPlayer.play("animation/walk_right")
	elif random_number == 2:
		$Sprite2D/AnimationPlayer.play("animation/walk_up")
	elif random_number == 3:
		$Sprite2D/AnimationPlayer.play("animation/walk_down")
	else:
		if $Sprite2D/AnimationPlayer.get_current_animation() == "animation/walk_left":
			$Sprite2D/AnimationPlayer.play("animation/idle_left")
		elif $Sprite2D/AnimationPlayer.get_current_animation() == "animation/walk_right":
			$Sprite2D/AnimationPlayer.play("animation/idle_right")
		elif $Sprite2D/AnimationPlayer.get_current_animation() == "animation/walk_up":
			$Sprite2D/AnimationPlayer.play("animation/idle_up")
		elif $Sprite2D/AnimationPlayer.get_current_animation() == "animation/walk_down":
			$Sprite2D/AnimationPlayer.play("animation/idle_down")

func select_skin(texture):
	$Sprite2D.texture = texture
	
func choose(array):
	array.shuffle()
	return array.front()
