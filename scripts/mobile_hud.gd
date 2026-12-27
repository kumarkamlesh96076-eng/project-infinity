extends CanvasLayer

var joystick: Control
var hint: Label

func _ready() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(root)
	joystick = Control.new()
	joystick.position = Vector2(38, 470)
	joystick.custom_minimum_size = Vector2(190, 190)
	joystick.gui_input.connect(_on_joystick_input)
	root.add_child(joystick)
	joystick.draw.connect(_draw_joystick)
	hint = Label.new()
	hint.text = "WASD / joystick: move  •  E / INTERACT: enter or exit car  •  SPACE / JUMP"
	hint.position = Vector2(20, 18)
	hint.add_theme_color_override("font_color", Color.WHITE)
	hint.add_theme_color_override("font_shadow_color", Color.BLACK)
	hint.add_theme_constant_override("shadow_offset_x", 2)
	hint.add_theme_constant_override("shadow_offset_y", 2)
	root.add_child(hint)
	_add_action_button(root, "JUMP", Vector2(1060, 555), func(): GameState.mobile_jump = true)
	_add_action_button(root, "INTERACT", Vector2(1090, 465), func(): GameState.mobile_interact = true)
	_add_action_button(root, "PAUSE", Vector2(1120, 25), _pause_game)

func _draw_joystick() -> void:
	var center := joystick.size / 2.0
	joystick.draw_circle(center, 76.0, Color(0.06, 0.12, 0.2, 0.48))
	joystick.draw_arc(center, 76.0, 0, TAU, 48, Color(0.55, 0.78, 0.92, 0.75), 3.0)
	joystick.draw_circle(center + GameState.virtual_move * 42.0, 28.0, Color(0.4, 0.76, 0.94, 0.7))

func _on_joystick_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if not event.pressed:
			GameState.virtual_move = Vector2.ZERO
	elif event is InputEventScreenDrag:
		var center := joystick.size / 2.0
		GameState.virtual_move = ((event.position - center) / 64.0).limit_length(1.0)
	joystick.queue_redraw()

func _add_action_button(root: Control, text: String, position: Vector2, action: Callable) -> void:
	var button := Button.new()
	button.text = text
	button.position = position
	button.custom_minimum_size = Vector2(128, 58)
	button.modulate = Color(0.82, 0.94, 1.0, 0.82)
	button.pressed.connect(action)
	root.add_child(button)

func _pause_game() -> void:
	get_tree().paused = true
	var dialog := AcceptDialog.new()
	dialog.title = "PAUSED"
	dialog.dialog_text = "PROJECT INFINITY\nExplore the city and try the starter car."
	dialog.process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	add_child(dialog)
	dialog.confirmed.connect(func():
		get_tree().paused = false
		dialog.queue_free()
	)
	dialog.popup_centered()
