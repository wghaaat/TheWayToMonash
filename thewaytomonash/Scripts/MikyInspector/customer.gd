extends Node2D

@onready var basic_1 = preload("res://Scenes/MikyInspector/characters/basic_1.tscn")
@onready var basic_2 = preload("res://Scenes/MikyInspector/characters/basic_2.tscn")
@onready var basic_3 = preload("res://Scenes/MikyInspector/characters/basic_3.tscn")
@onready var basic_4 = preload("res://Scenes/MikyInspector/characters/basic_4.tscn")
@onready var basic_5 = preload("res://Scenes/MikyInspector/characters/basic_5.tscn")
@onready var cardHolder = $"../WorkScreen/CardHolder"
@onready var parent = $".."
var current_customer
var last_customer
var last_style: PackedScene = null

@onready var customer_styles = [basic_1, basic_2, basic_3, basic_4, basic_5]

func _ready() -> void:
	parent.connect("return_card", Callable(self, "_on_return_card"))

func _process(delta: float) -> void:
	pass

func _on_next_customer_pressed() -> void:
	var available_styles = customer_styles.filter(
		func(style): return style != last_style
	)

	var next_style = available_styles.pick_random()
	last_style = next_style

	current_customer = next_style.instantiate()
	add_child(current_customer)
	current_customer.walk_in()
	await current_customer.walk_finished
	current_customer.hand_card()
	await current_customer.animation_finished
	cardHolder.show_card()

func _on_return_card() -> void:
	last_customer = current_customer
	current_customer = null
	last_customer.walk_out()
	await last_customer.walk_finished
	remove_child(last_customer)
	last_customer = null
