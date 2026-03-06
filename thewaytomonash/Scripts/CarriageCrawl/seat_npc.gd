extends Sprite2D

@export var textures: Array[Texture2D]  # Add your textures in the Inspector
@export var frame_delay := 0.2          # Time between switches (in seconds)

var time_accum := 0.0

func _process(delta: float) -> void:
	time_accum += delta
	if time_accum >= frame_delay:
		time_accum = 0.0
		_randomize_texture()

func _randomize_texture():
	if textures.size() > 0:
		texture = textures[randi() % textures.size()]
