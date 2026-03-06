extends Button

# Outline Animation
@onready var outlineImg = $"CheckpointOutline"
@onready var infobox = $Infobox
@onready var placename = $PlaceName
@onready var checkpointAlt = load("res://Assets/Map/CheckpointAlt.png")
@onready var checkpointDisabled = load("res://Assets/Map/CheckpointDisabled.png")
var minigameScene = ""
const OUTLINE_ROTATION_DELTA = 360
const OUTLINE_MAX_SIZE = 4.895
const OUTLINE_MIN_SIZE = 4.195
const OUTLINE_SIZE_DELTA = 0.003
var outlineExpand = true
var data
var time
var cost
var co2
var km
var header
var next_checkpoints = []
var active = false
var id
@export var dot_texture: Texture2D
@export var spacing: float = 20

func setup(dataDict, kilometerData, name) -> void:
	data = dataDict
	km = kilometerData
	update_infobox(name)

func update_infobox(name) -> void:
	time = data.timePerKm*km
	cost = data.costPerKm*km
	cost += data.flatFee
	co2 = data.co2PerKm*km
	header = data.header
	infobox.text = "%s \n\nTime: %.1fh\nCost: %.2f\nCO2: %.1fkg" % [header, time, cost, co2]
	placename.text = name

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("pressed", Callable(self, "_on_button_pressed"))
	disabled = true
	active = false
	outlineImg.hide()
	infobox.hide()
	

func set_next(checkpoint) -> void:
	next_checkpoints.push_back(checkpoint)
	draw_dotted_line(global_position, checkpoint.global_position)
	
func set_active(active: bool) -> void:
	if active:
		for checkpoint in next_checkpoints:
			checkpoint.disabled = false
		active = true
		disabled = true
		var stylebox = StyleBoxTexture.new()
		stylebox.texture = checkpointAlt
		add_theme_stylebox_override("disabled", stylebox)
	else:
		for checkpoint in next_checkpoints:
			checkpoint.disabled = true
		active = false
		var stylebox = StyleBoxTexture.new()
		stylebox.texture = checkpointDisabled
		add_theme_stylebox_override("disabled", stylebox)
	outlineImg.hide()
	infobox.hide()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Hover animation
	if disabled:
		return
	if is_hovered():
		outlineImg.show()
		infobox.show()
		outlineImg.rotate(PI/OUTLINE_ROTATION_DELTA)
		if outlineExpand:
			outlineImg.scale = outlineImg.scale*(1+OUTLINE_SIZE_DELTA)
		else:
			outlineImg.scale = outlineImg.scale*(1-OUTLINE_SIZE_DELTA)
		if outlineImg.scale.x > OUTLINE_MAX_SIZE:
			outlineExpand = false
		if outlineImg.scale.x < OUTLINE_MIN_SIZE:
			outlineExpand = true
	else:
		outlineImg.hide()
		infobox.hide()

func draw_dotted_line(start: Vector2, end: Vector2) -> void:
	var center_offset = size * scale / 2
	var centred_start = start + center_offset
	var centred_end = end + center_offset
	
	var direction = (centred_end - centred_start).normalized()
	var distance = centred_start.distance_to(centred_end)
	var steps = int(distance / spacing)

	for i in range(1, steps):
		var dot = Sprite2D.new()
		dot.texture = dot_texture
		dot.scale.y *= 2
		dot.z_index = 1
		dot.rotation = direction.angle()
		add_child(dot)
		dot.global_position = centred_start + direction * spacing * i

func _on_button_pressed() -> void:
	Global.set_location(id)
	var packed_scene = load(minigameScene)
	get_tree().change_scene_to_packed(packed_scene)
	
