extends Node
class_name PPPuzzles

const LEVEL1 := {
	"grid_w": 6, "grid_h": 6,
	"exit": {"side": "right", "row": 2},
	"cars": [
		{"x":0,"y":2,"len":1,"dir":"H","target":true}, # 目标车
		{"x":0,"y":0,"len":1,"dir":"H"},
		{"x":3,"y":0,"len":1,"dir":"H"},
		{"x":1,"y":5,"len":2,"dir":"H"},
		{"x":4,"y":2,"len":1,"dir":"H"},
		{"x":2,"y":4,"len":1,"dir":"H"},
	]
}

const LEVEL2 := {
	"grid_w": 10, "grid_h": 7,
	"exit": {"side": "right", "row": 6},
	"cars": [
		{"x":0,"y":3,"len":1,"dir":"H","target":true}, # 目标车
		{"x":6,"y":0,"len":1,"dir":"H"},
		{"x":3,"y":0,"len":1,"dir":"H"},
		{"x":1,"y":5,"len":1,"dir":"H"},
		{"x":4,"y":2,"len":1,"dir":"H"},
		{"x":6,"y":5,"len":1,"dir":"H"},
		{"x":2,"y":6,"len":1,"dir":"H"},
		{"x":6,"y":4,"len":1,"dir":"H"},
		{"x":4,"y":6,"len":1,"dir":"H"},
		{"x":7,"y":5,"len":1,"dir":"H"},
		{"x":0,"y":4,"len":1,"dir":"H"},
		{"x":1,"y":4,"len":1,"dir":"H"},
		{"x":1,"y":3,"len":1,"dir":"H"},
		{"x":1,"y":2,"len":1,"dir":"H"},
		{"x":0,"y":2,"len":1,"dir":"H"},
		{"x":2,"y":3,"len":1,"dir":"H"},
		{"x":4,"y":4,"len":1,"dir":"H"},
		{"x":3,"y":4,"len":1,"dir":"H"},
		{"x":8,"y":3,"len":1,"dir":"H"},
		{"x":9,"y":3,"len":1,"dir":"H"},
		{"x":7,"y":4,"len":2,"dir":"H"},
	]
}

const LEVEL3 := {
	"grid_w": 8, "grid_h": 3,
	"exit": {"side": "right", "row": 1},
	"cars": [
		{"x":0,"y":1,"len":1,"dir":"H","target":true},
		{"x":1,"y":1,"len":2,"dir":"H"},
		{"x":4,"y":1,"len":2,"dir":"H"},
		{"x":6,"y":1,"len":1,"dir":"H"},
		{"x":7,"y":1,"len":1,"dir":"H"},
		{"x":2,"y":0,"len":2,"dir":"H"},
		{"x":6,"y":0,"len":1,"dir":"H"},
		{"x":1,"y":2,"len":1,"dir":"H"},
		{"x":4,"y":2,"len":2,"dir":"H"}
	]
}

const LEVEL4 := {
	"grid_w": 10, "grid_h": 3,
	"exit": {"side": "right", "row": 1},
	"cars": [
		{"x":0,"y":1,"len":1,"dir":"H","target":true},
		{"x":1,"y":1,"len":2,"dir":"H"},
		{"x":4,"y":1,"len":2,"dir":"H"},
		{"x":7,"y":1,"len":1,"dir":"H"},
		{"x":8,"y":1,"len":2,"dir":"H"},
		{"x":2,"y":0,"len":2,"dir":"H"},
		{"x":6,"y":0,"len":1,"dir":"H"},
		{"x":0,"y":2,"len":2,"dir":"H"},
		{"x":5,"y":2,"len":1,"dir":"H"}
	]
}

const LEVEL5 := {
	"grid_w": 10, "grid_h": 3,
	"exit": {"side": "right", "row": 1},
	"cars": [
		{"x":0,"y":1,"len":1,"dir":"H","target":true},  
		{"x":1,"y":1,"len":2,"dir":"H"},            
		{"x":4,"y":1,"len":2,"dir":"H"},
		{"x":7,"y":1,"len":1,"dir":"H"},
		{"x":2,"y":0,"len":2,"dir":"H"},
		{"x":6,"y":0,"len":1,"dir":"H"},
		{"x":1,"y":2,"len":1,"dir":"H"},
		{"x":8,"y":2,"len":2,"dir":"H"}
	]
}

const ALL : Array[Dictionary] = [
	LEVEL1, LEVEL2, LEVEL3,
	LEVEL4, LEVEL5,
]

static func pick_random(rng: RandomNumberGenerator) -> Dictionary:
	return ALL[rng.randi_range(0, ALL.size()-1)]

static func bag_shuffled() -> Array[Dictionary]:
	var bag := ALL.duplicate()
	bag.shuffle()
	return bag
