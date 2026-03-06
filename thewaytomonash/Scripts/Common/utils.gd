extends Node

func load_json_from_file(path: String) -> Dictionary:  # Done by copilot
	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		var content = file.get_buffer(file.get_length()).get_string_from_utf8()
		var json = JSON.new()
		var result = json.parse(content)

		if result == OK:
			return json.get_data()
		else:
			push_error("Failed to parse JSON: %s" % json.get_error_message())
	else:
		push_error("Failed to open file: %s" % path)

	return {}

func sleep(seconds: float) -> void:
	var timer = Timer.new()
	timer.wait_time = seconds
	timer.one_shot = true
	add_child(timer)
	timer.start()
	await timer.timeout
	timer.queue_free()
