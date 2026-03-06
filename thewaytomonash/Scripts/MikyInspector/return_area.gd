extends Area2D

var dont_fine_user: bool = true
var object_count: int = 0

func fine_card():
	dont_fine_user = false

func check_decision(validity: bool):
	var correct = validity == dont_fine_user
	dont_fine_user = true
	return correct
