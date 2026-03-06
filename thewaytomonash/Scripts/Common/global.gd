extends Node

signal money_changed(new_value)
signal time_changed(new_value)
signal co2_changed(new_value)
signal location_changed(new_value)
# These are for CHANGING variables, for constants use Constants.gd
var money = 20.00
var time = 300 # Measured in minutes
var carbonFootprint = 2*(Constants.co2PerKm) # Measured in kg
var location = 0
var not_seen_intro = true
var charAnimations = "res://Characters/man1/man1.tscn"
var failScene = "res://Scenes/DEMO/You failed!.tscn"
var mapString = "cranbourne_map"

func set_location(val):
	location = val
	emit_signal("location_changed", location)

func change_money(val):
	money += val
	emit_signal("money_changed", money)
	if money < 0:
		failure()

func change_time(val):
	time += val
	emit_signal("time_changed", time)
	if time <= 0:
		failure()

func change_co2(val):
	carbonFootprint += val
	emit_signal("co2_changed", carbonFootprint)

func change_anim(anim):
	charAnimations = anim

func set_map(str):
	mapString = str

func failure():
	get_tree().change_scene_to_file(failScene)
