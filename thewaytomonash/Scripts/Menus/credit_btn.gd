extends Button

@onready var credits = $Panel2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	credits.show()

func _on_close_pressed() -> void:
	credits.hide()
