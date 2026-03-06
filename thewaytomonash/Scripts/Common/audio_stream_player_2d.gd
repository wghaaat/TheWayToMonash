extends AudioStreamPlayer

const myki_game_music = preload("res://Music/MykiGameMusic.ogg")
const walking_game_music = preload("res://Music/WalkingMusic.ogg")
const carriage_game_music = preload("res://Music/CarriageMusic.ogg")
const parking_game_music = preload("res://Music/ParkingMusic.ogg")
const map_music = preload("res://Music/MapMusic.ogg")
const menu_music = preload("res://Music/MenuMusic.ogg")
const fail_music = preload("res://Music/FailMusic.ogg")
const win_music = preload("res://Music/WinMusic.ogg")
# Called when the node enters the scene tree for the first time.
	
func _play_music(music, volume):
	if stream == music:
		return
	
	music.loop = true
	stream = music
	volume_db = volume
	play()

func _process(delta):
	print("Volume:", volume_db, "Playing:", playing)


func play_FX(fx, volume):
	var fx_player = AudioStreamPlayer.new()
	fx_player.stream = fx
	fx_player.name = "FX_PLAYER"
	fx_player.volume_db = volume
	add_child(fx_player)
	fx_player.play()
	
	await fx_player.finished
	
	fx_player.queue_free()
	

func myki_game():
	_play_music(myki_game_music, 5)

func walking_game():
	_play_music(walking_game_music, 5)

func parking_game():
	_play_music(parking_game_music, 5)
	
func carriage_game():
	_play_music(carriage_game_music, 5)
	
func map_screen():
	_play_music(map_music, 5)

func menu_screen():
	_play_music(menu_music, 5)

func fail_screen():
	_play_music(fail_music, 5)

func win_screen():
	_play_music(win_music, 5)
