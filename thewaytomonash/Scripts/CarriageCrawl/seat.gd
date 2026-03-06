#extends Node2D
#
#@onready var interaction = $interaction
#@onready var player = get_tree().get_first_node_in_group("player")
#
#var old_pos
#
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#interaction.interact = Callable(self, "on_interact")
	#print("a")
	#player = get_tree().get_first_node_in_group("player")
	#print(player)
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
	#
#func on_interact():
	#print("d")
	#
	#player = get_tree().get_first_node_in_group("player")
	#print(player)
	#old_pos = player.global_position
	#player.move_to_position(interaction.global_position, 1)
	#interaction.interaction_name = "Get Up"
	#interaction.interact = Callable(self, "on_interact_again")
	#print("c")
#
#func on_interact_again():
	#player.move_to_position(old_pos, 0)
	#interaction.interaction_name = "Sit"
