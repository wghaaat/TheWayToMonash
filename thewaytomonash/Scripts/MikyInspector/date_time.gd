extends Node2D

@onready var text = $RichTextLabel
var day: int
var month: int
var year: int

func set_datetime(current_day: int, current_month: int, current_year: int):
	day = current_day
	month = current_month
	year = current_year
	text.text = str(day)+'/'+str(month)+'/'+str(year)
