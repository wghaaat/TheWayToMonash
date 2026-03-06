extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")
@onready var label
# Called when the node enters the scene tree for the first time.

const button_text = "[Enter] "

var active_interaction_areas = []
var interactable = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Interact") && interactable:
		if active_interaction_areas.size() > 0:
			interactable = false
			label.hide()
			await active_interaction_areas[0].interact.call()
			interactable = true
			
func _ready():
	print("This script is attached to:", self.name)
	print("Children of this node:")
	for child in get_children():
		print(child.name)
	print(label)  # Should print something like [Label:xxx] or null
	label = Label.new()

	# Set text
	label.text = "Your Text Here"

	# Set z_index
	label.z_index = 20

	# Set alignment
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER

	# Set anchors (Center Top = anchors to top middle of parent)
	# Equivalent to the 'Center Top' anchor preset in the editor
	label.anchor_left = 0.5
	label.anchor_right = 0.5
	label.anchor_top = 0
	label.anchor_bottom = 0
	add_child(label)
	print(label)
	if label:
		label.hide()
	else:
		print("Label node not found!")
		

func set_interaction(area: Interaction):
	active_interaction_areas.push_back(area)
	
func remove_interaction(area: Interaction):
	var i = active_interaction_areas.find(area)
	if i != 1:
		active_interaction_areas.remove_at(i)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if active_interaction_areas.size() > 0 && interactable:
		active_interaction_areas.sort_custom(dis_sort)
		label.text = button_text + active_interaction_areas[0].interaction_name
		label.global_position = active_interaction_areas[0].global_position
		label.global_position.y += 16 #above
		label.global_position.x -= label.size.x / 2
		label.show()
		print("B")
	else:
		label.hide()

func dis_sort(area_1, area_2):
	var area_1_dis = player.global_position.distance_to(area_1.global_position)
	var area_2_dis = player.global_position.distance_to(area_2.global_position)
	return area_1_dis < area_2_dis # TRUE when closer -> sorts when closer
