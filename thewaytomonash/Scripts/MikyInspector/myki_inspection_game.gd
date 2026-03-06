extends Node2D

@onready var cardScene = $WorkScreen/CardHolder
@onready var cardReader = $WorkScreen/CardScanner
@onready var dateTime = $DateTime
@onready var returnArea = $ReturnArea
@onready var scoreboard = $Score
@onready var nextCustomerButton = $NextCustomer
var CardData = preload("res://Scripts/MikyInspector/card_data.gd")
var FineScene = load("res://Scenes/MikyInspector/fine.tscn")
const DODGER_PROBABILITY = 0.4
const CONCESSION_PROBABILITY = 0.5
var correct_verdicts = 0
var incorrect_verdicts = 0
signal return_card

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	call_deferred("start_game")

func start_game() -> void:
	scoreboard.set_score(0)
	var day = (randi() % 27) + 1
	var month = (randi() % 12) + 1 
	dateTime.set_datetime(day, month, 25)
	#_on_next_customer_pressed()

func _on_area_2d_area_entered(area: Area2D) -> void:
	returnArea.object_count += 1
	if cardReader.readData and returnArea.object_count == cardScene.get_child_count():
		var outcome = cardReader.check_validity(dateTime.day, dateTime.month, dateTime.year)
		var correct = returnArea.check_decision(outcome)
		cardReader.reset()
		if correct:
			scoreboard.increment_score(50)
			correct_verdicts += 1
		else:
			scoreboard.increment_score(-100)
			incorrect_verdicts += 1
		for child in cardScene.get_children():
			cardScene.remove_child(child)
			child.queue_free()
		nextCustomerButton.disabled = false
		emit_signal("return_card")

func _on_return_area_area_exited(area: Area2D) -> void:
	returnArea.object_count -= 1

func _on_fine_button_pressed() -> void:
	cardReader.screen.text = "Customer fined."
	var fineObject = FineScene.instantiate()
	cardScene.add_child(fineObject)
	fineObject.position = Vector2(-940.0, 407.0)
	returnArea.fine_card()
	
func _on_next_customer_pressed() -> void:
	var next_card = CardData.new()
	var is_dodger = randf() <= DODGER_PROBABILITY

	# Set card issue date
	if not is_dodger:
		next_card.day = dateTime.day
		next_card.month = dateTime.month
		next_card.year = dateTime.year
	else:
		var day = dateTime.day
		var month = dateTime.month
		var year = dateTime.year

		while day == dateTime.day and month == dateTime.month and year == dateTime.year:
			day = (randi() % dateTime.day) + 1
			month = (randi() % dateTime.month) + 1
			year = (randi() % 2) + dateTime.year - 2

		next_card.day = day
		next_card.month = month
		next_card.year = dateTime.year

	next_card.fullfare = randf() > CONCESSION_PROBABILITY

	var expiry_day := 0
	var expiry_month := 0
	var expiry_year := 0
	
	var is_concession_dodger = randf() <= DODGER_PROBABILITY
	
	while true:
		expiry_day = randi() % 28 + 1  # Safe day range
		expiry_month = randi() % 12 + 1
		expiry_year = dateTime.year + (randi() % 3) - 1  # year -1 to year +1

		var expiry_value = expiry_year * 10000 + expiry_month * 100 + expiry_day
		var current_value = dateTime.year * 10000 + dateTime.month * 100 + dateTime.day

		if is_concession_dodger and expiry_value < current_value:
			break
		elif not is_concession_dodger and expiry_value > current_value:
			break

	next_card.expiry_day = expiry_day
	next_card.expiry_month = expiry_month
	next_card.expiry_year = expiry_year
	cardScene.generate_card(next_card)
	nextCustomerButton.disabled = true
	nextCustomerButton.visible = false
	nextCustomerButton.visible = true
		


func _on_timer_game_end() -> void:
	var end_screen = load("res://Scenes/MikyInspector/myki_end_screen.tscn").instantiate()
	get_tree().root.add_child(end_screen)
	end_screen.final_score(correct_verdicts, incorrect_verdicts, scoreboard.score)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = end_screen
