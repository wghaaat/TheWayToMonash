extends Node2D


var CardData = preload("res://Scripts/MikyInspector/card_data.gd")
var CardScene = load("res://Scenes/MikyInspector/card.tscn")

func generate_card(data: CardData):
	var cardObject = CardScene.instantiate()
	add_child(cardObject)
	cardObject.setup(data)
	cardObject.hide()
	
func show_card():
	var card = get_child(0)
	card.show()
