extends SceneTree

var failures: Array[String] = []

func _initialize() -> void:
	_validate("project.godot", "res://project.godot")
	_validate("startup scene", "res://scenes/startup.tscn")
	_validate("world scene", "res://scenes/world.tscn")
	_validate("game state", "res://scripts/game_state.gd")
	_validate("player", "res://scripts/player.gd")
	_validate("world manager", "res://scripts/world.gd")
	_validate("mobile controls", "res://scripts/mobile_hud.gd")
	_validate("asset audio directory", "res://assets/audio")

	var project_text := FileAccess.get_file_as_string("res://project.godot")
	if not project_text.contains('run/main_scene="res://scenes/startup.tscn"'):
		failures.append("project.godot does not reference startup scene")
	if not project_text.contains("config/name=\"PROJECT INFINITY\""):
		failures.append("project name is missing")
	if not bool(ProjectSettings.get_setting("rendering/textures/vram_compression/import_etc2_astc", false)):
		failures.append("Android ETC2/ASTC texture import must be enabled")

	if failures.is_empty():
		print("PROJECT INFINITY validation: PASS")
		quit(0)
	else:
		for failure in failures:
			push_error(failure)
		print("PROJECT INFINITY validation: FAIL")
		quit(1)

func _validate(label: String, resource_path: String) -> void:
	if resource_path == "res://project.godot":
		if not FileAccess.file_exists(resource_path):
			failures.append("%s missing: %s" % [label, resource_path])
	elif not ResourceLoader.exists(resource_path):
		var absolute_path := ProjectSettings.globalize_path(resource_path)
		var is_directory := DirAccess.dir_exists_absolute(absolute_path)
		if not is_directory:
			failures.append("%s missing: %s" % [label, resource_path])
