extends Area2D
class_name Interaction

@export var interaction_name: String = "Interact"

var interact:Callable = func():
	pass


func _on_body_entered(body: Node2D) -> void:
	InteractionManager.set_interaction(self)


func _on_body_exited(body: Node2D) -> void:
	InteractionManager.remove_interaction(self)
