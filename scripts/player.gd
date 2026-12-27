extends CharacterBody3D

const WALK_SPEED := 5.2
const JUMP_VELOCITY := 5.0
const GRAVITY := 18.0
var vehicle: CharacterBody3D
var driving := false
var camera: Camera3D
var model: MeshInstance3D
var status_label: Label

func _ready() -> void:
	var capsule := CapsuleMesh.new()
	capsule.radius = 0.38
	capsule.height = 1.7
	model = MeshInstance3D.new()
	model.mesh = capsule
	model.position.y = 0.85
	var material := StandardMaterial3D.new()
	material.albedo_color = Color("#41b7d8")
	model.material_override = material
	add_child(model)
	var collider := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = 0.38
	shape.height = 1.7
	collider.shape = shape
	collider.position.y = 0.85
	add_child(collider)
	camera = Camera3D.new()
	camera.position = Vector3(0, 3.2, 6.5)
	camera.current = true
	add_child(camera)
	camera.look_at(global_position + Vector3(0, 1.2, 0), Vector3.UP)

func set_vehicle(target: CharacterBody3D) -> void:
	vehicle = target

func _physics_process(delta: float) -> void:
	var move := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if GameState.virtual_move.length() > 0.12:
		move = GameState.virtual_move
	if driving:
		_drive(move, delta)
	else:
		_walk(move, delta)
		if Input.is_action_just_pressed("interact") or GameState.mobile_interact:
			_toggle_vehicle()
	_update_camera()
	GameState.mobile_jump = false
	GameState.mobile_interact = false

func _walk(move: Vector2, delta: float) -> void:
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	if (Input.is_action_just_pressed("jump") or GameState.mobile_jump) and is_on_floor():
		velocity.y = JUMP_VELOCITY
	var direction := Vector3(move.x, 0, move.y)
	if direction.length() > 1.0:
		direction = direction.normalized()
	velocity.x = direction.x * WALK_SPEED
	velocity.z = direction.z * WALK_SPEED
	if direction.length() > 0.05:
		rotation.y = atan2(-direction.x, -direction.z)
	move_and_slide()

func _drive(move: Vector2, delta: float) -> void:
	if vehicle == null:
		driving = false
		return
	var throttle := -move.y
	var steering := move.x
	vehicle.rotation.y -= steering * delta * clampf(absf(throttle) + 0.25, 0.25, 1.0) * 1.8
	var forward := -vehicle.global_basis.z
	vehicle.velocity.x = move_toward(vehicle.velocity.x, forward.x * throttle * 15.0, delta * 9.0)
	vehicle.velocity.z = move_toward(vehicle.velocity.z, forward.z * throttle * 15.0, delta * 9.0)
	vehicle.velocity.y -= GRAVITY * delta
	vehicle.move_and_slide()
	global_position = vehicle.global_position + Vector3.UP * 0.1
	if Input.is_action_just_pressed("interact") or GameState.mobile_interact:
		_toggle_vehicle()

func _toggle_vehicle() -> void:
	if vehicle == null:
		return
	if driving:
		driving = false
		model.visible = true
		global_position = vehicle.global_position + vehicle.global_basis.x * 2.0 + Vector3.UP * 0.2
	else:
		if global_position.distance_to(vehicle.global_position) > 4.5:
			if status_label:
				status_label.text = "Move closer to the car, then tap INTERACT."
			return
		driving = true
		model.visible = false
		global_position = vehicle.global_position

func _update_camera() -> void:
	if driving and vehicle:
		global_position = vehicle.global_position + Vector3.UP * 0.15
	camera.look_at(global_position + Vector3(0, 1.1, 0), Vector3.UP)
