extends CharacterBody2D
@onready var interact_down = get_node("InteractionArea1")
@onready var interaction = interact_down
@onready var rotated = $RotationNode
@onready var player = $"."

const SPEED: float = 300.0
var dir: Vector2 = Vector2.ZERO
var facing_dir: Vector2 = Vector2.DOWN
var state: String = "idle" # 0 idle, 1 walk, 2 run
var interactions_in_range: Array = []
var target_pos: Vector2 = Vector2.ZERO
var moving: bool = false
var enabled: bool = false
var anim = null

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
		


func _ready() -> void:
	add_to_group("player")
	interaction.area_entered.connect(add_interaction)
	interaction.area_exited.connect(remove_interaction)
	anim = load(Global.charAnimations).instantiate()
	add_child(anim)

	
func _process(delta: float) -> void: # called every frame -> delta is elapsed time since last frame
	if _update_state() || _update_dir(): 
		_set_animation()

func set_enabled(val: bool) -> void:
	enabled = val

# can be better implemented as a finite state machine -> not needed for two states idle and walk
func _physics_process(delta: float) -> void: # called every physics tick
	if enabled:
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
	print(interaction)
		
	if new_dir == facing_dir:
		return false
	facing_dir = new_dir
	# scale vs flip -> scale is modular for additional nodes/obj attached to sprite being fliped
	anim.scale.x = abs(anim.scale.x)*1 if facing_dir == Vector2.RIGHT else abs(anim.scale.x)*-1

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
	anim.play(state + "_" + _facing_dir2str()) 
