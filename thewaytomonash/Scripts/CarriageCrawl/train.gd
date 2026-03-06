extends Node2D

@export var carriage_middle: PackedScene
@export var carriage_end: PackedScene
@export var carriage_goal: PackedScene
@export var num_carriages: int = 5
@export var carriage_size: float = 464.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate_carriages() # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func generate_carriages():
	for i in range(num_carriages):
		if i != 0 && i != num_carriages -1: 
			var carriage_instance = carriage_middle.instantiate()
			carriage_instance.position = Vector2(i * carriage_size, 0)
			add_child(carriage_instance)
		elif i == 0:
			var carriage_instance = carriage_end.instantiate()
			carriage_instance.position = Vector2(i * carriage_size, 0)
			add_child(carriage_instance)
		elif i == num_carriages - 1:
			var carriage_instance = carriage_goal.instantiate()
			carriage_instance.position = Vector2(i * carriage_size, 0)
			add_child(carriage_instance)
			
