extends Node2D

@onready var nodeContainer = $"../ClipMap/NodeContainer"
@onready var checkpoint = preload("res://Scenes/Map/checkpoint.tscn")
@onready var event = preload("res://Scenes/Map/event.tscn")
@onready var goal = preload("res://Scenes/Map/goal_node.tscn")
@onready var checkpointData = "res://Data/Map/Checkpoints.json"
@onready var map = preload("res://Data/Map/maps.gd").new()
const DIVISIONS = 10
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	var get_map = Callable(map, Global.mapString)
	var nodes = get_map.call()
	generate_checkpoints(nodes)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func generate_checkpoints(nodes: Array) -> void:
	var jsonData = Utils.load_json_from_file(checkpointData)["type"]
	var first = true
	
	var nodeObjects = []
	
	for n in nodes:
		if is_instance_of(n, map.CheckpointData):
			var checkpointObj = checkpoint.instantiate()
			nodeContainer.add_child(checkpointObj)
			if n.minigame:
				checkpointObj.minigameScene = n.minigame
			checkpointObj.call_deferred("setup", jsonData[n.type], n.distance, n.name)
			checkpointObj.position = Vector2(n.x, n.y)
			checkpointObj.id = n.id
			nodeObjects.push_back(checkpointObj)
		elif is_instance_of(n, map.EventData):
			var eventObj = event.instantiate()
			nodeContainer.add_child(eventObj)
			if n.timeline:
				eventObj.timeline = n.timeline
			eventObj.call_deferred("setup")
			eventObj.position = Vector2(n.x, n.y)
			eventObj.id = n.id
			nodeObjects.push_back(eventObj)
		else: # No specific goal node, might be needed if it gets more complicated?
			var goalObj = goal.instantiate()
			nodeContainer.add_child(goalObj)
			goalObj.campusName = n.name
			goalObj.call_deferred("setup")
			goalObj.position = Vector2(n.x, n.y)
			goalObj.id = n.id
			nodeObjects.push_back(goalObj)
			

	var index = 0
	for n in nodes:
		var nObj = nodeObjects[index]
		for nextN in n.nextNodes:
			nObj.set_next(nodeObjects[nextN])
		index += 1
