extends Node3D

const PLAYER_SCRIPT := preload("res://scripts/player.gd")
const HUD_SCRIPT := preload("res://scripts/mobile_hud.gd")
var sun: DirectionalLight3D
var elapsed := 0.0

func _ready() -> void:
	_make_environment()
	_make_city()
	var car := _make_car(Vector3(4, 0.15, 2))
	var player := CharacterBody3D.new()
	player.set_script(PLAYER_SCRIPT)
	player.position = Vector3(0, 0.2, 4)
	player.call("set_vehicle", car)
	add_child(player)
	var hud := CanvasLayer.new()
	hud.set_script(HUD_SCRIPT)
	add_child(hud)

func _process(delta: float) -> void:
	elapsed += delta * 0.035
	if sun:
		sun.rotation_degrees.x = -35.0 + sin(elapsed) * 22.0

func _make_environment() -> void:
	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	environment.sky = Sky.new()
	environment.sky.sky_material = ProceduralSkyMaterial.new()
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color("#9eb9d2")
	environment.ambient_light_energy = 0.65
	world_environment.environment = environment
	add_child(world_environment)
	sun = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-35, -28, 0)
	sun.light_energy = 1.2
	sun.shadow_enabled = true
	add_child(sun)

func _make_city() -> void:
	_add_box("Ground", Vector3(0, -0.55, 0), Vector3(180, 1, 180), Color("#38434a"), true)
	_add_box("Main avenue", Vector3(0, -0.03, 0), Vector3(14, 0.08, 180), Color("#252b32"), false)
	_add_box("Cross street", Vector3(0, 0.0, 0), Vector3(180, 0.08, 12), Color("#252b32"), false)
	for side in [-1, 1]:
		for i in range(8):
			var z := float(i - 4) * 19.0 + 8.0
			var x := float(side) * 23.0
			var height := 7.0 + float((i * 7 + side * 3) % 5) * 2.8
			var color := Color.from_hsv(0.56 + float(i % 4) * 0.025, 0.18, 0.36 + float(i % 3) * 0.06)
			_add_box("City block %02d" % i, Vector3(x, height * 0.5, z), Vector3(12, height, 12), color, true)
			_add_windows(x, z, height, i)
	for i in range(20):
		var z := -78.0 + float(i) * 8.0
		_add_box("Road marker", Vector3(0, 0.06, z), Vector3(0.22, 0.04, 3.6), Color("#e9d88d"), false)
	_make_park()
	_make_lamps()

func _add_windows(x: float, z: float, height: float, index: int) -> void:
	var window_material := _material(Color("#8bc3cf"), 0.5)
	for floor_index in range(maxi(1, int(height / 3.0))):
		for side in [-1, 1]:
			var pane := MeshInstance3D.new()
			var mesh := BoxMesh.new()
			mesh.size = Vector3(0.9, 0.8, 0.08)
			pane.mesh = mesh
			pane.position = Vector3(x + float(side) * 2.2, 2.1 + float(floor_index) * 2.6, z - 6.06)
			pane.material_override = window_material
			add_child(pane)

func _make_park() -> void:
	_add_box("Neighborhood park", Vector3(36, 0.03, -31), Vector3(30, 0.14, 34), Color("#45694c"), false)
	for i in range(16):
		var x := 25.0 + float((i * 7) % 27)
		var z := -44.0 + float((i * 11) % 28)
		var trunk := _make_cylinder(0.35, 3.0, Color("#5c4432"))
		trunk.position = Vector3(x, 1.5, z)
		add_child(trunk)
		var crown := _make_sphere(1.8 + float(i % 3) * 0.3, Color("#3b7549"))
		crown.position = Vector3(x, 3.8, z)
		add_child(crown)

func _make_lamps() -> void:
	for z in range(-70, 80, 24):
		for side in [-1, 1]:
			_add_box("Streetlight pole", Vector3(float(side) * 8.5, 3.1, float(z)), Vector3(0.14, 6.2, 0.14), Color("#303b46"), false)
			_add_box("Streetlight arm", Vector3(float(side) * 8.1, 6.0, float(z)), Vector3(0.9, 0.12, 0.14), Color("#303b46"), false)

func _make_car(at: Vector3) -> CharacterBody3D:
	var car := CharacterBody3D.new()
	car.name = "StarterCar"
	car.position = at
	var body := MeshInstance3D.new()
	var body_mesh := BoxMesh.new()
	body_mesh.size = Vector3(2.0, 1.0, 3.8)
	body.mesh = body_mesh
	body.position.y = 0.8
	body.material_override = _material(Color("#d35e49"))
	car.add_child(body)
	var cabin := MeshInstance3D.new()
	var cabin_mesh := BoxMesh.new()
	cabin_mesh.size = Vector3(1.65, 0.72, 1.8)
	cabin.mesh = cabin_mesh
	cabin.position = Vector3(0, 1.55, -0.15)
	cabin.material_override = _material(Color("#8bb9c7"), 0.25)
	car.add_child(cabin)
	for x in [-0.94, 0.94]:
		for z in [-1.25, 1.25]:
			var wheel := _make_cylinder(0.36, 0.22, Color("#171a20"))
			wheel.rotation_degrees.z = 90
			wheel.position = Vector3(x, 0.42, z)
			car.add_child(wheel)
	var collider := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(2, 1.5, 3.9)
	collider.shape = box
	collider.position.y = 0.8
	car.add_child(collider)
	add_child(car)
	return car

func _add_box(node_name: String, at: Vector3, dimensions: Vector3, color: Color, collidable: bool) -> void:
	var root: Node3D
	if collidable:
		root = StaticBody3D.new()
	else:
		root = Node3D.new()
	root.name = node_name
	root.position = at
	var mesh_node := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = dimensions
	mesh_node.mesh = mesh
	mesh_node.material_override = _material(color)
	root.add_child(mesh_node)
	if collidable:
		var collider := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = dimensions
		collider.shape = shape
		root.add_child(collider)
	add_child(root)

func _make_cylinder(radius: float, height: float, color: Color) -> MeshInstance3D:
	var node := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 8
	node.mesh = mesh
	node.material_override = _material(color)
	return node

func _make_sphere(radius: float, color: Color) -> MeshInstance3D:
	var node := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	mesh.radial_segments = 8
	mesh.rings = 5
	node.mesh = mesh
	node.material_override = _material(color)
	return node

func _material(color: Color, roughness: float = 0.85) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = roughness
	return material
