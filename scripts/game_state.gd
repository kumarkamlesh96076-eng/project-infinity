extends Node

const SAVE_PATH := "user://project_infinity.cfg"
var intro_seen := false
var coins := 0
var music_volume := 0.7
var effects_volume := 0.8
var environment_volume := 0.7
var virtual_move := Vector2.ZERO
var mobile_jump := false
var mobile_interact := false
var mobile_pause := false

func _ready() -> void:
	load_game()

func load_game() -> void:
	var config := ConfigFile.new()
	var error := config.load(SAVE_PATH)
	if error != OK:
		if error != ERR_FILE_NOT_FOUND:
			push_warning("Could not load save file: %s" % error_string(error))
		return
	intro_seen = config.get_value("progress", "intro_seen", false)
	coins = config.get_value("progress", "coins", 0)
	music_volume = config.get_value("audio", "music", 0.7)
	effects_volume = config.get_value("audio", "effects", 0.8)
	environment_volume = config.get_value("audio", "environment", 0.7)

func save_game() -> void:
	var config := ConfigFile.new()
	config.set_value("progress", "intro_seen", intro_seen)
	config.set_value("progress", "coins", coins)
	config.set_value("audio", "music", music_volume)
	config.set_value("audio", "effects", effects_volume)
	config.set_value("audio", "environment", environment_volume)
	var error := config.save(SAVE_PATH)
	if error != OK:
		push_error("Could not save game: %s" % error_string(error))
