extends Node2D

@export var group_name : String

var locs: Array
var temp_locs: Array
var curr_loc: Marker2D
var dir : Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	locs = get_tree().get_nodes_in_group(group_name)
	# get locs
	temp_locs = locs.duplicate()
	temp_locs.shuffle()
	# get next loc
	curr_loc = temp_locs.pop_front()
	dir = to_local(curr_loc.position).normalized()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
