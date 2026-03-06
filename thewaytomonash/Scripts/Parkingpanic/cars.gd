extends Node2D
class_name Car

@export var dir: String = "H"      # "H" 或 "V"
@export var length: int = 2
@export var is_target: bool = false

var grid_pos: Vector2i = Vector2i.ZERO
var cell_size: int = 96
var cell_x: float = 96
var cell_y: float = 96
var board: Node = null

var selected: bool = false
var sprite: Sprite2D
var texture: Texture2D = null

func setup(_board: Node, _grid_pos: Vector2i, _dir: String, _len: int, _is_target: bool, _cell_x: float, _cell_y: float, _tex: Texture2D=null) -> void:
	board = _board
	grid_pos = _grid_pos
	dir = _dir
	length = _len
	is_target = _is_target
	cell_x = _cell_x
	cell_y = _cell_y
	texture = _tex

	if sprite == null:
		sprite = Sprite2D.new()
		add_child(sprite)
		sprite.centered = false   # 左上角对齐格子
		if dir == "H":  # 横向车
			sprite.scale.x = 1.3  # 让车变长（1.0是原始大小）
			sprite.scale.y = 1.0
		sprite.z_index = 10
	
	sprite.texture = texture
	_update_visual()

func _update_visual() -> void:
	# 像素位置（左上角对齐格子）
	sprite.position = Vector2(grid_pos.x * cell_x, grid_pos.y * cell_y)

	var w := (length * cell_x) if dir == "H" else cell_x
	var h := cell_y if dir == "H" else (length * cell_y)

	if sprite.texture:
		sprite.rotation_degrees = 0 if dir == "H" else 90
		var tex_size := sprite.texture.get_size()
		if dir == "V":
			tex_size = Vector2(tex_size.y, tex_size.x)
		if tex_size.x > 0 and tex_size.y > 0:
			sprite.scale = Vector2(w / tex_size.x, h / tex_size.y)
	else:
		queue_redraw()  # 无贴图时走占位绘制

	sprite.modulate = Color(1,1,1,1) if not selected else Color(1.1,1.1,1.1,1)

func _draw() -> void:
	if sprite == null or sprite.texture != null:
		return
	var px := grid_pos.x * cell_size
	var py := grid_pos.y * cell_size
	var w := (length * cell_size) if dir == "H" else cell_size
	var h := cell_size if dir == "H" else (length * cell_size)
	var fill := Color(1, 0.25, 0.25) if is_target else Color(0.7, 0.7, 0.7)
	if selected:
		fill = fill.lightened(0.15)
	draw_rect(Rect2(px, py, w, h), fill, true)
	draw_rect(Rect2(px, py, w, h), Color.BLACK, false, 2)

func try_move(step: Vector2i) -> bool:
	# 单步非对角
	if abs(step.x) + abs(step.y) != 1:
		return false

	# len==1: 放开四向移动，不再按 H/V 限制
	if length == 1:
		return board != null and board.request_move(self, step)

	# len>1: 保持原有 H/V 方向限制
	if dir == "H" and step.y != 0: return false
	if dir == "V" and step.x != 0: return false
	return board != null and board.request_move(self, step)
