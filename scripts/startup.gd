extends Control

const WORLD_SCENE := "res://scenes/world.tscn"
const UI_CLICK_SOUND: AudioStream = preload("res://assets/audio/ui/click1.wav")
var content: VBoxContainer
var intro_label: Label
var skip_button: Button
var ui_audio: AudioStreamPlayer

func _ready() -> void:
	ui_audio = AudioStreamPlayer.new()
	ui_audio.stream = UI_CLICK_SOUND
	add_child(ui_audio)
	_build_backdrop()
	if GameState.intro_seen:
		_show_menu()
	else:
		_play_intro()

func _build_backdrop() -> void:
	var background := ColorRect.new()
	background.color = Color("#07101d")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)
	var glow := ColorRect.new()
	glow.color = Color(0.05, 0.38, 0.52, 0.18)
	glow.position = Vector2(0, 420)
	glow.size = Vector2(1280, 300)
	glow.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	add_child(glow)

func _play_intro() -> void:
	intro_label = Label.new()
	intro_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	intro_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	intro_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	intro_label.add_theme_font_size_override("font_size", 32)
	intro_label.add_theme_color_override("font_color", Color("#cbd8e8"))
	intro_label.modulate.a = 0.0
	add_child(intro_label)
	skip_button = _make_button("SKIP INTRO", Vector2(0.78, 0.9))
	skip_button.pressed.connect(_play_ui_click)
	skip_button.pressed.connect(_show_menu)
	_sequence_intro()

func _sequence_intro() -> void:
	await get_tree().create_timer(0.6).timeout
	if not is_instance_valid(intro_label):
		return
	intro_label.text = "MADE BY VIKALPA STUDIO"
	await _fade_label(1.0, 0.9)
	if not is_instance_valid(intro_label):
		return
	intro_label.text = "V I K A L P A   S T U D I O"
	intro_label.add_theme_font_size_override("font_size", 42)
	await _fade_label(1.0, 1.2)
	if not is_instance_valid(intro_label):
		return
	intro_label.text = "PROJECT INFINITY"
	intro_label.add_theme_font_size_override("font_size", 64)
	intro_label.add_theme_color_override("font_color", Color("#ecf7ff"))
	await _fade_label(1.0, 1.6)
	if not is_instance_valid(intro_label):
		return
	GameState.intro_seen = true
	GameState.save_game()
	_show_menu()

func _fade_label(alpha: float, duration: float) -> void:
	intro_label.modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(intro_label, "modulate:a", alpha, duration)
	await tween.finished
	await get_tree().create_timer(0.35).timeout

func _show_menu() -> void:
	if is_instance_valid(intro_label):
		intro_label.queue_free()
	if is_instance_valid(skip_button):
		skip_button.queue_free()
	if is_instance_valid(content):
		return
	content = VBoxContainer.new()
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 12)
	content.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	content.position = Vector2(-190, -245)
	content.custom_minimum_size = Vector2(380, 490)
	add_child(content)
	var studio := _make_label("MADE BY VIKALPA STUDIO", 16, Color("#79d4ff"))
	content.add_child(studio)
	var title := _make_label("PROJECT\nINFINITY", 52, Color("#f0f6ff"))
	content.add_child(title)
	var tagline := _make_label("ONE WORLD. INFINITE EXPERIENCES.", 14, Color("#a5b6ca"))
	content.add_child(tagline)
	for item in [
		["START GAME", _start_game],
		["CONTINUE", _start_game],
		["SETTINGS", _show_settings],
		["GARAGE", _show_garage],
		["PROFILE", _show_profile],
		["CREDITS", _show_credits],
		["EXIT", _exit_game]
	]:
		var button := Button.new()
		button.text = item[0]
		button.custom_minimum_size = Vector2(340, 42)
		button.pressed.connect(_play_ui_click)
		button.pressed.connect(item[1])
		content.add_child(button)

func _play_ui_click() -> void:
	ui_audio.play()

func _make_label(text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	return label

func _make_button(text: String, anchor: Vector2) -> Button:
	var button := Button.new()
	button.text = text
	button.anchor_left = anchor.x
	button.anchor_right = anchor.x
	button.anchor_top = anchor.y
	button.anchor_bottom = anchor.y
	button.position = Vector2(-85, -24)
	button.custom_minimum_size = Vector2(170, 48)
	add_child(button)
	return button

func _start_game() -> void:
	get_tree().change_scene_to_file(WORLD_SCENE)

func _show_settings() -> void:
	_show_notice("SETTINGS", "Audio and graphics controls are planned; current prototype uses mobile-friendly defaults.")

func _show_garage() -> void:
	_show_notice("GARAGE", "One starter car is available in the city. Vehicle ownership and customization are not implemented yet.")

func _show_profile() -> void:
	_show_notice("PROFILE", "Explorer profile\nCredits: %d\nProgress is saved locally." % GameState.coins)

func _show_credits() -> void:
	_show_notice("CREDITS", "PROJECT INFINITY\nMADE BY VIKALPA STUDIO\nOriginal procedural prototype.")

func _show_notice(title: String, message: String) -> void:
	var dialog := AcceptDialog.new()
	dialog.title = title
	dialog.dialog_text = message
	add_child(dialog)
	dialog.confirmed.connect(dialog.queue_free)
	dialog.popup_centered()

func _exit_game() -> void:
	GameState.save_game()
	get_tree().quit()
