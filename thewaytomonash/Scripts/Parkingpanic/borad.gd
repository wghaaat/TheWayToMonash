extends Node2D

@export var tex_car: Texture2D
@export var tex_target: Texture2D
@export var tex_trunk: Texture2D

const CELL := 96
const CELL_X := CELL * 1.3
const CELL_Y := CELL

const pppuzzles = PPPuzzles.ALL
var rng := RandomNumberGenerator.new()
var _current_level: Dictionary = {}

var grid_w: int = 6
var grid_h: int = 6
var exit_side: String = "right"
var exit_row: int = 2

var occ: Array = []                 # 2D 占用表
var cars: Array[Car] = []
var moves: int = 0
var carbon_per_move: float = 0.1
var undo_stack: Array[Dictionary] = []

var _selected: Car = null

@onready var cars_root: Node2D = $Cars
@onready var move_label: Label = $"../UI/MoveLabel"

func _ready() -> void:
	# Input Map 小提示：确保有 "ui_left/right/up/down"、"undo"（比如 Return 或 Z）
	if not InputMap.has_action("undo"):
		InputMap.add_action("undo")
		InputMap.action_add_event("undo", InputEventKey.new())
	
	get_viewport().size_changed.connect(Callable(self, "_center_board"))
	rng.randomize()
	new_game()
	_update_ui()
	set_process_unhandled_input(true)

func new_game() -> void:
	_current_level = _pick_random_puzzle()
	_init_level(_current_level)


func _pick_random_puzzle():
	return pppuzzles[rng.randi_range(0, pppuzzles.size()-1)]
	
func _center_board() -> void:
	# 计算屏幕与棋盘像素尺寸，然后把左上角放到居中位置
	var vp: Vector2 = get_viewport().get_visible_rect().size
	var board_px: Vector2 = Vector2(grid_w * CELL_X, grid_h * CELL_Y)
	position = (vp - board_px) * 0.5
	queue_redraw()

func _init_level(level: Dictionary = {}) -> void:
	# 清空旧节点/状态
	for c in cars_root.get_children():
		c.queue_free()
	cars.clear()
	undo_stack.clear()
	moves = 0
	_selected = null

	# 读取关卡参数
	grid_w = int(level["grid_w"])
	grid_h = int(level["grid_h"])
	var ex = level["exit"]
	exit_side = String(ex["side"])
	exit_row = int(ex["row"])

	# 占用表：grid_h × grid_w，全部 null
	occ.clear()
	for _y in range(grid_h):
		var row: Array = []
		row.resize(grid_w)     # GDScript 正确姿势
		occ.append(row)

	# 生成车辆
	for data in level["cars"]:
		var car := Car.new()
		cars_root.add_child(car)
		var gp := Vector2i(int(data["x"]), int(data["y"]))
		var length_val = int(data["len"])
		var is_target := bool(data.get("target", false))
		var the_tex: Texture2D
		if is_target:
			the_tex = tex_target
		elif length_val == 2:
			the_tex = tex_trunk
		else:
			the_tex = tex_car
		#var the_tex := tex_target if is_target else tex_car
		car.setup(self, gp, String(data["dir"]), length_val, is_target, CELL_X, CELL_Y, the_tex)
		_mark_occupy(car, gp, true)
		cars.append(car)


	queue_redraw()
	_update_ui()
	_center_board()
	

func _mark_occupy(car: Car, gp: Vector2i, set_flag: bool) -> void:
	var dirv := Vector2i(1,0) if car.dir == "H" else Vector2i(0,1)
	for i in range(car.length):
		var p := gp + dirv * i
		if p.y >= 0 and p.y < grid_h and p.x >= 0 and p.x < grid_w:
			occ[p.y][p.x] = car if set_flag else null

func _in_bounds(p: Vector2i) -> bool:
	return p.x >= 0 and p.x < grid_w and p.y >= 0 and p.y < grid_h

func can_move(car: Car, step: Vector2i) -> bool:
		# 仅允许单步、非对角
	if abs(step.x) + abs(step.y) != 1:
		return false

	# len==1：四向自由移动
	if car.length == 1:
		var target := car.grid_pos + step
		if not _in_bounds(target):
			# 目标车允许从出口越界一格
			if car.is_target and _at_exit_edge(car.grid_pos, step):
				return true
			return false
		return occ[target.y][target.x] == null
		
	# 只允许沿自身方向
	if car.dir == "H" and step.y != 0:
		return false
	if car.dir == "V" and step.x != 0:
		return false

	var dirv := Vector2i(1,0) if car.dir == "H" else Vector2i(0,1)
	var front := car.grid_pos + dirv * (car.length - 1)
	var moving_forward := (step.x + step.y) > 0
	var target := (front + step) if moving_forward else (car.grid_pos + step)

	if not _in_bounds(target):
		# 目标车到达出口边缘允许越界一格
		if car.is_target and _at_exit_edge(front, step):
			return true
		return false

	return occ[target.y][target.x] == null

func _at_exit_edge(front: Vector2i, step: Vector2i) -> bool:
	if exit_side == "right":
		return step == Vector2i(1,0) and front.y == exit_row and front.x == grid_w - 1
	if exit_side == "left":
		return step == Vector2i(-1,0) and front.y == exit_row and front.x == 0
	# 需要上/下出口时在此扩展
	return false

func request_move(car: Car, step: Vector2i) -> bool:
	if not can_move(car, step):
		# 检查越界取胜
		if car.is_target:
			var head := car.grid_pos + (Vector2i(car.length - 1, 0) if car.dir == "H" else Vector2i(0, car.length - 1))
			if _at_exit_edge(head, step):
				_on_win()
		return false

	# 执行一步
	_mark_occupy(car, car.grid_pos, false)
	car.grid_pos += step
	_mark_occupy(car, car.grid_pos, true)
	car._update_visual()

	undo_stack.append({
		"car": car,
		"from": car.grid_pos - step,
		"to": car.grid_pos
	})

	moves += 1
	_update_ui()

	# 目标车是否已经驶出
	if car.is_target:
		if car.length == 1:
			if exit_side == "right" and car.grid_pos.x == grid_w: _on_win()
			elif exit_side == "left" and car.grid_pos.x == -1:   _on_win()
		else:
			var dirv := Vector2i(1,0) if car.dir == "H" else Vector2i(0,1)
			var front := car.grid_pos + dirv * (car.length - 1)
			if exit_side == "right" and front.x == grid_w: _on_win()
			elif exit_side == "left" and front.x == -1:   _on_win()

	return true

func undo() -> void:
	if undo_stack.is_empty():
		return
	var rec: Dictionary = undo_stack.pop_back()
	var car: Car = rec["car"]
	_mark_occupy(car, car.grid_pos, false)
	car.grid_pos = rec["from"]
	_mark_occupy(car, car.grid_pos, true)
	car.queue_redraw()
	moves = max(0, moves - 1)
	_update_ui()

func _update_ui() -> void:
	if move_label:
		var carbon := moves * carbon_per_move
		move_label.text = "Moves: %d\nCO₂: %.2f kg" % [moves, carbon]

func reset() -> void:
	# 清空所有车子
	for c in cars_root.get_children():
		c.queue_free()
	cars.clear()
	# 清空撤销栈
	undo_stack.clear()
	# 步数归零
	moves = 0
	# 清空选中车
	_selected = null
	# 重新初始化关卡
	_init_level()
	# 更新UI
	_update_ui()

func _on_win() -> void:
	var money_gain = 15.0 - moves
	var time_used = moves * 1.5

	Global.change_money(money_gain)
	Global.change_time(-time_used)
	Global.change_co2(moves * carbon_per_move)

	var end = load("res://Scenes/Parkingpanic/ParkingEnd.tscn").instantiate()

	var current = get_tree().current_scene
	var parent = current.get_parent()
	parent.add_child(end)
	end.show_result(moves, moves * carbon_per_move)
	current.queue_free()

func _draw() -> void:
	# 画网格
	for y in range(grid_h + 1):
		draw_line(Vector2(0, y * CELL_Y), Vector2(grid_w * CELL_X, y * CELL_Y), Color(0,0,0), 2)
	for x in range(grid_w + 1):
		draw_line(Vector2(x * CELL_X, 0), Vector2(x * CELL_X, grid_h * CELL_Y), Color(0,0,0), 2)
	# 出口标记（右侧）
	if exit_side == "right":
		var ypix := exit_row * CELL_Y
		draw_line(Vector2(grid_w * CELL_X, ypix), Vector2(grid_w * CELL_X, ypix + CELL_Y), Color(1,0,0), 6)
	elif exit_side == "left":
		var ypix2 := exit_row * CELL_Y
		draw_line(Vector2(0, ypix2), Vector2(0, ypix2 + CELL_Y), Color(1,0,0), 6)

func _unhandled_input(event: InputEvent) -> void:
	# 左键选择
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var lp := to_local(event.position)                        # 把点击转换到 Board 的本地坐标
		var gp := Vector2i(int(floor(lp.x / CELL_X)), int(floor(lp.y / CELL_Y)))
		#print("click lp=", lp, "  gp=", gp)

		if _in_bounds(gp):
			var c: Car = occ[gp.y][gp.x]
			#print("occ[", gp, "] = ", c)
			if c != null:
				if _selected:
					_selected.selected = false
					_selected._update_visual()
				_selected = c
				_selected.selected = true
				_selected._update_visual()
			#else:
				#print("empty cell; not a car")

	# 方向键移动选中车
	if event.is_action_pressed("ui_left"):  _move_selected(Vector2i(-1, 0))
	if event.is_action_pressed("ui_right"): _move_selected(Vector2i(1, 0))
	if event.is_action_pressed("ui_up"):    _move_selected(Vector2i(0, -1))
	if event.is_action_pressed("ui_down"):  _move_selected(Vector2i(0, 1))
	if event.is_action_pressed("undo"):     undo()

func _move_selected(step: Vector2i) -> void:
	if _selected:
		_selected.try_move(step)
