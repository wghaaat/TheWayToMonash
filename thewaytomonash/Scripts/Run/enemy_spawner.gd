extends Node2D

@onready var world = get_node("/root/World")

var rock1 := preload("res://Scenes/Run/rock1.tscn")
var rock2 := preload("res://Scenes/Run/rock2.tscn")
var walking_guy := preload("res://Scenes/Run/walking_guy.tscn")
var tree1 := preload("res://Scenes/Run/tree1.tscn")
var tree2 := preload("res://Scenes/Run/tree2.tscn")
var lamp := preload("res://Scenes/Run/lamp.tscn")
var spawn_points := []
var spawn_points_length
var random_number
var object

const file_location := "res://Assets/Walk/Run/Skins/"
const png := ".png"
const number_skins = 21

var objects := [walking_guy, walking_guy, walking_guy, tree1, tree2, lamp, rock1, rock2]
var objects_length


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	spawn_points = []
	for i in get_children():
		if i is Marker2D:
			spawn_points.append(i.position)
	spawn_points_length = len(spawn_points)
	objects_length = len(objects)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	spawn_points = []
	for i in get_children():
		if i is Marker2D:
			spawn_points.append(i.global_position)
	

func choose(array):
	array.shuffle()
	return array.front()
	
	
func _on_timer_timeout() -> void:
	
	if len(get_node("SpawnArea").get_overlapping_areas()) < 3:
		
		random_number = randi_range(0, spawn_points_length - 1)
		var spawn = spawn_points[random_number]
		random_number = randi_range(0, objects_length - 1)
		var temp = objects[random_number]
		
		if temp == walking_guy:
			random_number = randi_range(1, number_skins)
			var texture = load(file_location + str(random_number) + png)
			object = temp.instantiate()
			object.select_skin(texture)
		else:	
			object = temp.instantiate()
		
		object.position = spawn
		world.add_child(object)
