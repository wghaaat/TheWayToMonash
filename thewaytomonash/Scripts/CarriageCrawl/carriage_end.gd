extends Node2D
@export var seat_scene: PackedScene
@export var seatNPC: PackedScene
@export var seat_positions: Array[Vector2] = []
@export var seat_rotations: Array[float] = []

const TILE_SIZE = 16
const NUM_FREE_SEATS = 8

var seat_map = [
	[null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null],
	[null,null,null,180,180,180,180,180,null,270,null,270,90,null,270,null,270,null,270,90,null,270,null,270,null,270,null,270,null],
	[null,null,null,null,null,null,null,null,null,270,null,270,90,null,270,null,270,null,270,90,null,270,null,270,null,270,null,270,null,null],
	[null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null],
	[null,null,null,null,null,null,null,null,null,270,null,270,90,
	null,270,null,270,null,270,90,null,270,null,270,null,270,null,270,null,null],
	[null,null,null,0,0,0,0,0,null,270,null,270,90,null,270,null,270,null,270,90,null,270,null,270,null,270,null,270,null]
]

func _ready():
	# Collect all seat positions
	var all_seat_indices: Array = []
	for y in range(seat_map.size()):
		for x in range(seat_map[y].size()):
			if seat_map[y][x] != null:
				all_seat_indices.append(Vector2(x, y))

	# Randomly select NUM_FREE_SEATS to be free seats
	var free_seat_indices: Array = []
	while free_seat_indices.size() < NUM_FREE_SEATS:
		var idx = randi() % all_seat_indices.size()
		if all_seat_indices[idx] not in free_seat_indices:
			free_seat_indices.append(all_seat_indices[idx])

	# Instantiate seats
	for pos in all_seat_indices:
		var x = pos.x
		var y = pos.y
		var rot = seat_map[y][x]
		var seat_instance: Node2D
		if pos in free_seat_indices:
			seat_instance = seat_scene.instantiate()
		else:
			seat_instance = seatNPC.instantiate()
		seat_instance.position = Vector2(x * TILE_SIZE + TILE_SIZE / 2, y * TILE_SIZE + TILE_SIZE / 2)
		seat_instance.rotation_degrees = rot
		add_child(seat_instance)
