extends Area2D

@onready var fineButton = $FineButton
@onready var screen = $Screen
@onready var returnArea = $"../../ReturnArea"
@onready var cardHolder = $"../CardHolder"
var CardData = preload("res://Scripts/MikyInspector/card_data.gd")
var ConcessionCard = load("res://Scenes/MikyInspector/concession_card.tscn")
var readData: CardData = null
var scanning: bool = false

const READY_TEXT = "Hold card under device to scan"
const SCANNING_TEXT = "Scanning"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func reset() -> void:
	readData = null
	screen.text = READY_TEXT
	returnArea.visible = false
	returnArea.monitoring = false
	fineButton.disabled = true
	scanning = false

func check_validity(day: int, month: int, year: int) -> bool:
	if not readData:
		return false

	var valid = (readData.day == day and readData.month == month and readData.year == year)

	if valid and not readData.fullfare:
		var presented = year * 10000 + month * 100 + day
		var expiry = readData.expiry_year * 10000 + readData.expiry_month * 100 + readData.expiry_day
		valid = presented <= expiry  

	fineButton.disabled = valid
	return valid


func _on_area_entered(area: Area2D) -> void:
	if readData or not area.has_method("read_card"):
		return
	scanning = true
	scan_card(area)

func _on_area_exited(area: Area2D) -> void:
	if scanning:
		readData = null
		screen.text = READY_TEXT
		returnArea.visible = false
		returnArea.monitoring = false
		fineButton.disabled = true
		scanning = false
	
func scan_card(area: Area2D) -> void:
	screen.text = SCANNING_TEXT

	for i in 4:
		await Utils.sleep(0.3)
		if not scanning:
			return
		screen.text += '.'

	readData = area.read_card()
	var type = 'Full-Fare' if readData.fullfare else 'Concession'
	screen.text = '''Last touched off:
%d/%d/%d
Type:
%s''' % [readData.day, readData.month, readData.year, type]

	returnArea.visible = true
	returnArea.monitoring = true
	fineButton.disabled = false
	scanning = false

func _on_ask_button_pressed() -> void:
	if readData:
		if not readData.fullfare:
			var concessionCardObj = ConcessionCard.instantiate()
			cardHolder.add_child(concessionCardObj)
			concessionCardObj.setup(readData.expiry_day, readData.expiry_month, readData.expiry_year)
