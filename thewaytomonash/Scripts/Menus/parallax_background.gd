extends ParallaxBackground

@export var base_scroll_speed: Vector2 = Vector2(0.2, 0)

# Predefined array of motion scales for each ParallaxLayer (5 layers)
var motion_scales := [
	Vector2(0.02, 0),
	Vector2(0.01, 0),
	Vector2(0.05, 0),
	Vector2(0.07, 0),
	Vector2(0.1, 0)
]

# Keep track of uv offsets per layer
var uv_offsets := []

func _ready():
	# Initialize uv_offsets for each layer to zero
	uv_offsets.resize(get_child_count())
	for i in range(get_child_count()):
		uv_offsets[i] = Vector2.ZERO

func _process(delta):
	# Loop over all ParallaxLayer children
	for i in range(get_child_count()):
		var layer = get_child(i)
		if layer is ParallaxLayer:
			# Get Sprite2D child (assuming the first child is Sprite2D)
			var sprite = layer.get_child(0) if layer.get_child_count() > 0 else null
			if sprite and sprite is Sprite2D and sprite.material:
				# Calculate scroll speed for this layer
				var scale
				if i < motion_scales.size():
					scale = motion_scales[i]
				else:
					scale = Vector2(1, 0)
				uv_offsets[i] += base_scroll_speed * scale * delta
				# Wrap uv_offsets to 0..1 to avoid large values (optional)
				uv_offsets[i].x = fmod(uv_offsets[i].x, 1)
				uv_offsets[i].y = fmod(uv_offsets[i].y, 1)
				# Update shader parameter
				sprite.material.set_shader_parameter("uv_offset", uv_offsets[i])
