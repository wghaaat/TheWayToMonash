extends Control

@export var start_scene_path: String = "res://Scenes/Parkingpanic/ParkingStart.tscn"  # ← Start 场景路径

@onready var title: Label = $TitleLabel
@onready var stats: Label = $StatsLabel
@onready var restart_button: Button = $RestartButton
@onready var back_to_map_button: Button = $BackToMapButton

func show_result(moves:int, carbon:float) -> void:
	
	title.text = "Puzzle Solved!"
	stats.text = "Moves: %d\nCO₂: %.2f kg" % [moves, carbon]

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(start_scene_path)  # 回到 Start
	queue_free()                                       # 同时把自己移除
	
func _on_back_to_map_pressed() -> void:
	var packed_scene := preload("res://Scenes/DEMO/map_demo.tscn")
	get_tree().change_scene_to_packed(packed_scene)
	queue_free()

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # 暂停时也能按按钮
	restart_button.pressed.connect(_on_restart_pressed)
	back_to_map_button.pressed.connect(_on_back_to_map_pressed)
