extends ProgressBar

@onready var world = get_node("/root/World")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	value = 0 # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	value = world.progress * 100
