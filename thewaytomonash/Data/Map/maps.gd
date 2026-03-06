extends Node

var allEvents = ["ev1", "ev2", "ev3", "ev4", "ev5", "ev6"]

func getEvent():
	return allEvents.pick_random()

class MapNode:
	var x: int
	var y: int
	var nextNodes: Array = []
	var id: int
	var name: String

class CheckpointData extends MapNode:
	var type: String
	var distance: int
	var minigame: String

class EventData extends MapNode:
	var timeline: String

func cranbourne_map():
	var cpt0 = CheckpointData.new()
	cpt0.name = "Cranbourne"
	cpt0.type = "walking"
	cpt0.distance = 0
	cpt0.x = 200
	cpt0.y = 250
	cpt0.minigame = "res://Scenes/Run/start_screen.tscn"
	cpt0.id = 0
	
	var ev1 = EventData.new()
	ev1.timeline = getEvent()
	ev1.x = 400
	ev1.y = 200
	ev1.id = 1

	var cpt2 = CheckpointData.new()
	cpt2.name = "Merinda Park"
	cpt2.type = "walking"
	cpt2.distance = 20
	cpt2.x = 400
	cpt2.y = 300
	cpt2.minigame = "res://Scenes/Run/start_screen.tscn"
	cpt2.id = 2

	var cpt3 = CheckpointData.new()
	cpt3.type = "bus"
	cpt3.name = "Dandenong"
	cpt3.distance = 10
	cpt3.x = 700
	cpt3.y = 250
	cpt3.minigame = "res://Scenes/MikyInspector/myki_start_screen.tscn"
	cpt3.id = 3

	var cpt4 = CheckpointData.new()
	cpt4.name = "Aspendale"
	cpt4.type = "driving"
	cpt4.distance = 10
	cpt4.x = 690
	cpt4.y = 100
	cpt4.minigame = "res://Scenes/Parkingpanic/ParkingStart.tscn"
	cpt4.id = 4

	var ev5 = EventData.new()
	ev5.timeline = getEvent()
	ev5.x = 650
	ev5.y = 400
	ev5.id = 5
	
	var cpt6 = CheckpointData.new()
	cpt6.name = "Noble Park"
	cpt6.type = "train"
	cpt6.distance = 15
	cpt6.x = 800
	cpt6.y = 400
	cpt6.minigame = "res://Scenes/Train/CarriageCrawl/CarriageCrawlMenu.tscn"
	cpt6.id = 6
	
	var cpt7 = CheckpointData.new()
	cpt7.name = "Mentone"
	cpt7.type = "bus"
	cpt7.distance = 25
	cpt7.x = 850
	cpt7.y = 150
	cpt7.minigame = "res://Scenes/MikyInspector/myki_start_screen.tscn"
	cpt7.id = 7
	
	var cpt8 = CheckpointData.new()
	cpt8.name = "Springvale"
	cpt8.type = "walking"
	cpt8.distance = 15
	cpt8.x = 900
	cpt8.y = 270
	cpt8.minigame = "res://Scenes/Run/start_screen.tscn"
	cpt8.id = 8
	
	var ev9 = EventData.new()
	ev9.timeline = getEvent()
	ev9.x = 1000
	ev9.y = 400
	ev9.id = 9

	var ev10 = EventData.new()
	ev10.timeline = getEvent()
	ev10.x = 900
	ev10.y = 50
	ev10.id = 10

	var cpt11 = CheckpointData.new()
	cpt11.name = "Ormond"
	cpt11.type = "train"
	cpt11.distance = 20
	cpt11.x = 1000
	cpt11.y = 70
	cpt11.minigame = "res://Scenes/Train/CarriageCrawl/CarriageCrawlMenu.tscn"
	cpt11.id = 11

	var cpt12 = CheckpointData.new()
	cpt12.name = "Huntingdale"
	cpt12.type = "train"
	cpt12.distance = 15
	cpt12.x = 1200
	cpt12.y = 320
	cpt12.minigame = "res://Scenes/Train/CarriageCrawl/CarriageCrawlMenu.tscn"
	cpt12.id = 12

	var cpt13 = CheckpointData.new()
	cpt13.name = "Clayton"
	cpt13.type = "bus"
	cpt13.distance = 15
	cpt13.x = 1200
	cpt13.y = 220
	cpt13.minigame = "res://Scenes/MikyInspector/myki_start_screen.tscn"
	cpt13.id = 13

	var ev14 = EventData.new()
	ev14.timeline = getEvent()
	ev14.x = 1100
	ev14.y = 170
	ev14.id = 14
	
	var g15 = MapNode.new()
	g15.x = 1400
	g15.y = 270
	g15.id = 15
	g15.name = 'Monash Clayton Campus'
	
	cpt0.nextNodes = [1, 2]
	ev1.nextNodes = [3, 4]
	cpt2.nextNodes = [3, 5]
	cpt3.nextNodes = [6, 8]
	cpt4.nextNodes = [7, 10]
	ev5.nextNodes = [6]
	cpt6.nextNodes = [9]
	cpt7.nextNodes = [14]
	cpt8.nextNodes = [12]
	ev9.nextNodes = [12]
	ev10.nextNodes = [11]
	cpt11.nextNodes = [14]
	cpt12.nextNodes = [15]
	cpt13.nextNodes = [15]
	ev14.nextNodes = [13]

	return [cpt0, ev1, cpt2, cpt3, cpt4, ev5, cpt6, cpt7, cpt8, ev9, ev10, cpt11, cpt12, cpt13, ev14, g15]

func demo_map():
	var cpt0 = CheckpointData.new()
	cpt0.name = "Burwood East"
	cpt0.type = "walking"
	cpt0.distance = 0
	cpt0.x = 200
	cpt0.y = 250
	cpt0.minigame = "res://Scenes/Run/start_screen.tscn"
	cpt0.id = 0
	
	var ev1 = EventData.new()
	ev1.timeline = "ev1"
	ev1.x = 350
	ev1.y = 250
	ev1.id = 1

	var ev2 = EventData.new()
	ev2.timeline = "ev2"
	ev2.x = 500
	ev2.y = 250
	ev2.id = 2

	var cpt3 = CheckpointData.new()
	cpt3.name = "Glen Waverly"
	cpt3.type = "driving"
	cpt3.distance = 10
	cpt3.x = 650
	cpt3.y = 250
	cpt3.minigame = "res://Scenes/Parkingpanic/ParkingStart.tscn"
	cpt3.id = 3

	var cpt4 = CheckpointData.new()
	cpt4.name = "Mount Waverly"
	cpt4.type = "train"
	cpt4.distance = 15
	cpt4.x = 800
	cpt4.y = 250
	cpt4.minigame = "res://Scenes/Train/CarriageCrawl/CarriageCrawlMenu.tscn"
	cpt4.id = 4

	var cpt5 = CheckpointData.new()
	cpt5.type = "bus"
	cpt5.name = "Oakleigh East"
	cpt5.distance = 10
	cpt5.x = 950
	cpt5.y = 250
	cpt5.minigame = "res://Scenes/MikyInspector/myki_start_screen.tscn"
	cpt5.id = 5
	
	var cpt6 = CheckpointData.new()
	cpt6.name = "Clayton"
	cpt6.type = "walking"
	cpt6.distance = 15
	cpt6.x = 1100
	cpt6.y = 250
	cpt6.minigame = "res://Scenes/Run/start_screen.tscn"
	cpt6.id = 6

	
	var g7 = MapNode.new()
	g7.x = 1250
	g7.y = 250
	g7.id = 7
	g7.name = 'Monash Clayton Campus'
	
	cpt0.nextNodes = [1]
	ev1.nextNodes = [2]
	ev2.nextNodes = [3]
	cpt3.nextNodes = [4]
	cpt4.nextNodes = [5]
	cpt5.nextNodes = [6]
	cpt6.nextNodes = [7]

	return [cpt0, ev1, ev2, cpt3, cpt4, cpt5, cpt6, g7]
