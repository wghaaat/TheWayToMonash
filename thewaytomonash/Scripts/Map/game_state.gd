extends Node2D

@onready var timeObj = $"Time"
@onready var moneyObj = $"Money"
@onready var carbonFootprintObj = $"CarbonFootprint"

var sceneData

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.connect("money_changed", Callable(self, "_on_money_changed"))
	Global.connect("time_changed", Callable(self, "_on_time_changed"))
	Global.connect("co2_changed", Callable(self, "_on_co2_changed"))
	timeObj.text = str(int(Global.time) / 60) + ":" + str(int(Global.time) % 60).pad_zeros(2)
	moneyObj.text = "$"+str(snapped(Global.money, 0.01))
	carbonFootprintObj.text = str(snapped(Global.carbonFootprint, 0.1))+"kg"

# Used to pass data between scenes
func set_data(data) -> void:
	sceneData = data
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_money_changed(new_value):
	moneyObj.text = "$"+str(snapped(Global.money, 0.01))

func _on_time_changed(new_value):
	timeObj.text = str(int(Global.time) / 60) + ":" + str(int(Global.time) % 60).pad_zeros(2)

func _on_co2_changed(new_value):
	carbonFootprintObj.text = str(snapped(Global.carbonFootprint, 0.1))+"kg"
