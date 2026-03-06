extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const TIME_LOSS = 5

@onready var hitbox = $PlayerHitbox
@onready var timer = $"HealthBar/CountdownTimer/Timer"
@onready var invincibility = $"InvincibilityTimer"
@onready var anim = null

const file_location := "res://Assets/Walk/Run/Skins/"
const png := ".png"

var invincible = false
var remove = []

func _ready() -> void:
	anim = load(Global.charAnimations).instantiate()
	anim.position = Vector2(526.108, 239.7)
	anim.scale = Vector2(4.605, 4.605)
	add_child(anim)
	anim.play("idle_side")
	
	##random character sprite
	##randomize()
	##var random_number = randi_range(1, 2)
	##print(random_number)
	##var texture = load(file_location + str(random_number) + png)
	##$Sprite2D.texture = texture
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	remove = $DespawnArea.get_overlapping_bodies()
	for i in len(remove):
		if remove[i].get_name() != "WorldBarriers":
			remove[i].queue_free()
		
	
	if (len(hitbox.get_overlapping_areas()) != 0) and invincible == false:
		if timer.time_left > TIME_LOSS:
			var time_left = timer.time_left
			timer.start(time_left - TIME_LOSS)
			invincible = true
			invincibility.start()
		else:
			timer.start(0.1)
			invincible = true
			invincibility.start()
			
	if invincible == false:		
		if Input.is_action_pressed("ui_left"):
			anim.play("walk_side")
			anim.scale.x = abs(anim.scale.x)*-1
		elif Input.is_action_pressed("ui_right"):
			anim.play("walk_side")
			anim.scale.x = abs(anim.scale.x)
		elif Input.is_action_pressed("ui_up"):
			anim.play("walk_back")
		elif Input.is_action_pressed("ui_down"):
			anim.play("walk_front")
		else:
			if anim.animation == "walk_side":
				anim.play("idle_side")
			elif anim.animation == "walk_front":
				anim.play("idle_front")
			elif anim.animation == "walk_back":
				anim.play("idle_back")
	elif invincible == true:
		if Input.is_action_pressed("ui_left"):
			anim.play("damage_side")
			anim.scale.x = abs(anim.scale.x)*-1
		elif Input.is_action_pressed("ui_right"):
			anim.play("damage_side")
			anim.scale.x = abs(anim.scale.x)
		elif Input.is_action_pressed("ui_up"):
			anim.play("damage_back")
		elif Input.is_action_pressed("ui_down"):
			anim.play("damage_front")
	
func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var directionX := Input.get_axis("ui_left", "ui_right")
	if directionX:
		velocity.x = directionX * SPEED

	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		

	var directionY := Input.get_axis("ui_up", "ui_down")
	
	if directionY:
		velocity.y = directionY * SPEED
		
	else:
		velocity.y = move_toward(velocity.x, 0, SPEED)
		
		
	move_and_slide()


func _on_invincibility_timer_timeout() -> void:
	invincible= false
	if anim.animation == "damage_side":
		anim.play("idle_side")
	elif anim.animation == "damage_front":
		anim.play("idle_front")
	elif anim.animation == "damage_back":
		anim.play("idle_back")
	
		
