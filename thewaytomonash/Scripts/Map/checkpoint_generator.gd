extends Node2D

@onready var generatorArea = $"GeneratorArea"
@onready var checkpointsContainer = $"../../CheckpointsContainer"
@onready var checkpoint = preload("res://Scenes/Map/checkpoint.tscn")
@onready var collisionShape = $"GeneratorArea/Rect"
@onready var rescale = collisionShape.global_scale
@onready var width = collisionShape.shape.extents.x * rescale.x * 2
@onready var height = collisionShape.shape.extents.y * rescale.y * 2
@onready var centre = collisionShape.global_position
@onready var checkpointData = "res://Data/Map/Checkpoints.json"
const DIVISIONS = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate_checkpoints(["cycling", "train", "bus", "walking"], [15, 20, 10, 10])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func generate_checkpoints(types: Array[String], distances: Array[float]) -> void:
	var jsonData = Utils.load_json_from_file(checkpointData)["type"]
	var count = len(types)

	var segment_height = height / DIVISIONS

	var positions: Array[float] = [0.0, height]

	var mid_slots = []
	for i in range(1, DIVISIONS):
		mid_slots.append(i * segment_height)

	while positions.size() < count:
		var rand_pos = mid_slots.pick_random()
		mid_slots.erase(rand_pos)
		positions.append(rand_pos)

	positions.shuffle()

	for i in range(count):
		var checkpointObj = checkpoint.instantiate()
		checkpointsContainer.add_child(checkpointObj)
		checkpointObj.setup(jsonData[types[i]], distances[i])

		var y_pos = centre.y + positions[i] - height / 2
		checkpointObj.position = Vector2(centre.x, y_pos)
