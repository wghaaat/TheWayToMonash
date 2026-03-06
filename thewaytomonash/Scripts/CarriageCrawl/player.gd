extends CharacterBody2D
@onready var anim = $AnimatedSprite2D
@onready var interact_down = get_node("InteractionArea1")
@onready var interaction = interact_down
@onready var rotated = $RotationNode
@onready var player = $"."
@onready var camera = $Camera2D
@onready var shaketimer = $TimerShake
var shake_timer = 0.0
var shake_duration = 0.5
var shake_amount = 4.0
var shaking = false
var original_pos = Vector2.ZERO
var noise = FastNoiseLite.new()
var noise_offset = 0.0

const FAILURE_COST = 2  #adds 2 minutes

const SHAKE_TIME = 5

const ARRIVAL_TIME = 120

@onready var timer_shake = $TimerShake
@onready var timer_arrival = $TimerArrival
@onready var shake_timer_label = $Camera2D/Control/UntilShake
@onready var money_label = $Camera2D/Control/Money
@onready var arrival_timer_label = $Camera2D/Control/ArrivalTime

func start_shake(duration = 0.5, amount = 4.0):
	shake_duration = duration
	shake_amount = amount
	shake_timer = duration
	noise_offset = randf() * 1000
	shaking = true

const SPEED: float = 300.0
var dir: Vector2 = Vector2.ZERO
var facing_dir: Vector2 = Vector2.DOWN
var state: String = "idle" # 0 idle, 1 walk, 2 run
var interactions_in_range: Array = []

var target_pos: Vector2 = Vector2.ZERO
var moving: bool = false
var sit: bool = false
var can_sit: bool = false
var is_sitting: bool = false
var targetting = null
var has_sat = false
var old_pos = null
var change_collision = null

var hit = false
var goal = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Interact"):
		if interactions_in_range.size() > 0:
			interact_with(interactions_in_range[0])
			
func interact_with(interactable: Area2D):
	var staticbody = interactable
	# centers of rects
	var staticbody_center = staticbody.global_position + staticbody.get_node("CollisionShape2D").shape.extents
	var interactable_center =  interactable.global_position + interactable.get_node("CollisionShape2D").shape.extents
	var interactable_dis = (interactable_center - staticbody_center).normalized()
	if interactable.is_in_group("Seats") and not is_sitting and interactable.get_global_rotation_degrees() == rotated.get_global_rotation_degrees() and interactions_in_range.size() > 0:
		if	interactable.is_in_group("Goal"):
			goal = true
		player.collision_mask = 4

		old_pos = global_position
		is_sitting = true
		targetting = staticbody.global_position
	elif interactable.is_in_group("Seats") and is_sitting:
		if not goal:
			change_collision = player
			targetting = old_pos
			is_sitting = false
			has_sat = false
	
		

func sit_down() -> void:
	dir = target_pos - global_position
	var dis = dir.length()

func _ready() -> void:
	add_to_group("player")
	interaction.area_entered.connect(add_interaction)
	interaction.area_exited.connect(remove_interaction)
	original_pos = camera.position
	noise.seed = randi()
	noise.noise_type = FastNoiseLite.NoiseType.TYPE_SIMPLEX_SMOOTH
	noise.frequency = 1.0
	noise.fractal_octaves = 2
	timer_shake.wait_time = SHAKE_TIME
	timer_arrival.wait_time = ARRIVAL_TIME
	timer_arrival.start()
	anim = load(Global.charAnimations).instantiate()
	add_child(anim)
	
func _process(delta: float) -> void: # called every frame -> delta is elapsed time since last frame
	shake_timer_label.text = "Next Shake: " + str(snapped(timer_shake.time_left,0.01)) + " s"
	money_label.text = "Money: " + str(Global.money)
	arrival_timer_label.text = "Arrival: " + str(snapped(timer_arrival.time_left,1)) + " s"
	if shaking:
		if shake_timer > 0:
			shake_timer -= delta
			noise_offset += delta * 5.0
			var offset_x = noise.get_noise_1d(noise_offset) * shake_amount
			var offset_y = noise.get_noise_1d(noise_offset + 100) * shake_amount
			camera.position = original_pos + Vector2(offset_x, offset_y)
		else:
			camera.position = original_pos
			shaking = false
	else:
		if _update_state() || _update_dir(): 
			_set_animation()
		if goal:
			print("GOAL")
			GameState.game_over()
			# bonus on time left?

# can be better implemented as a finite state machine -> not needed for two states idle and walk
func _physics_process(delta: float) -> void: # called every physics tick
	if targetting:
		var direction = (targetting - global_position).normalized()
		velocity = direction * SPEED
		if global_position.distance_to(targetting) <= 4:
			velocity = Vector2.ZERO
			targetting = null
			if change_collision:
				change_collision.collision_mask = 2
				change_collision = null
			if is_sitting:
				has_sat = true
		dir = Vector2.ZERO
		_update_state()
		_set_animation()
	elif is_sitting or shaking or hit:
		pass
	else:	
		# update keyboard inputs -> this is modular for controller inputs
		# if not moving to target pos
		dir.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
		dir.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
		dir = dir.normalized() # ensures speed does not increase when moving diagonally
	
		velocity = dir * SPEED
	
	move_and_slide()
		
func add_interaction(interactable: Area2D) -> void:
	if interactable.is_in_group("Seats"):
		interactions_in_range.append(interactable)
		
func remove_interaction(interactable: Area2D) -> void:
	interactions_in_range.erase(interactable)
		
func move_to_target(delta: float) -> void:
	dir = target_pos - global_position
	var dis = dir.length()
	
	if dis < SPEED * delta:
		global_position = target_pos
		moving = false
		velocity = Vector2.ZERO
		state = "idle"
		sit = false
		_set_animation()
	else:
		dir = dir.normalized()
		velocity = dir * SPEED
		move_and_slide()
		if _update_state() || _update_dir(): 
			_set_animation()

func move_to_position(pos: Vector2, sitting: bool) -> void:
	target_pos = pos
	moving = true
	sit = sitting

func _update_dir() -> bool:
	# modular for controller/non-key inputs
	var new_dir: Vector2 = facing_dir
	if dir == Vector2.ZERO:
		return false
	if dir.y == 0:
		new_dir = Vector2.LEFT if dir.x < 0 else Vector2.RIGHT
		rotated.set_rotation_degrees(270 if new_dir == Vector2.RIGHT else 90)
		interaction.get_node("CollisionShape2D").position = Vector2(-8,-4) if dir.x < 0 else Vector2(8,-4)
	elif dir.x == 0:
		new_dir = Vector2.UP if dir.y < 0 else Vector2.DOWN
		rotated.set_rotation_degrees(0 if new_dir == Vector2.DOWN else 180)
		interaction.get_node("CollisionShape2D").position = Vector2(0,-12) if dir.y < 0 else Vector2(0,4)
	#print(interaction)
		
	if new_dir == facing_dir:
		return false
	facing_dir = new_dir
	# scale vs flip -> scale is modular for additional nodes/obj attached to sprite being fliped
	if not sit:
		anim.scale.x = abs(anim.scale.x)*1 if facing_dir == Vector2.RIGHT else abs(anim.scale.x)*-1
	if is_sitting:
		anim.scale.x = abs(anim.scale.x)*-1 if facing_dir == Vector2.RIGHT else abs(anim.scale.x)
	return true

func _update_state() -> bool:
	var new_state: String = "idle" if dir == Vector2.ZERO else "walk"
	if new_state == state:
		return false
	state = new_state
	return true
	
func _facing_dir2str() -> String:
	if facing_dir == Vector2.DOWN:
		return "front"
	elif facing_dir == Vector2.UP:
		return "back"
	else:
		return "side"

func _opposite_dir2str() -> String:
	if facing_dir == Vector2.DOWN:
		return "back_sit"
	elif facing_dir == Vector2.UP:
		return "front_sit"
	else:
		return "side_sit"

func _set_animation() -> void:
	if not has_sat:
		anim.play(state + "_" + _facing_dir2str()) 
		anim.scale.y = abs(anim.scale.y)
	else:
		anim.play(state + "_" + _opposite_dir2str()) 
		anim.scale.y = abs(anim.scale.y)*-1 if facing_dir == Vector2.DOWN else abs(anim.scale.y)*1
		anim.scale.x = abs(anim.scale.x)*-1 if facing_dir == Vector2.RIGHT else abs(anim.scale.x)
#var curr_dir = "f"


func _on_timer_shake_timeout() -> void:
	var old_v = velocity
	velocity = Vector2.ZERO
	start_shake(0.5, 4.0)
	if not is_sitting:
		hit = true
		if Global.money > 0:
			Global.money -= 0.5
		var time = timer_arrival.time_left
		timer_arrival.stop()
		if time > 10:
			timer_arrival.wait_time = time - 10
			timer_arrival.start()
		else:
			timer_arrival.time_out.emit()
		anim.play("yeeouch")
		await get_tree().create_timer(1.5).timeout
		_set_animation()
		hit = false


func _on_timer_arrival_timeout() -> void:
	Global.time += FAILURE_COST
	GameState.game_over()
