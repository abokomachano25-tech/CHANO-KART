extends Node3D

const TRACK_WIDTH := 12.0
const SPEED_MAX := 26.0
const ACCELERATION := 18.0
const TURN_RATE := 2.0

var speed := 0.0
var kart: CharacterBody3D
var camera: Camera3D
var hud: Label

func _ready() -> void:
	_build_world()
	_build_track()
	_build_kart()
	_build_camera()
	_build_hud()

func _build_world() -> void:
	var environment := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.025, 0.04, 0.09)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.65, 0.72, 1.0)
	env.ambient_light_energy = 0.8
	environment.environment = env
	add_child(environment)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-55, -25, 0)
	sun.light_energy = 0.8
	sun.shadow_enabled = false
	add_child(sun)

	var ground := MeshInstance3D.new()
	var ground_mesh := PlaneMesh.new()
	ground_mesh.size = Vector2(180, 180)
	ground.mesh = ground_mesh
	ground.position.y = -0.15
	var grass := StandardMaterial3D.new()
	grass.albedo_color = Color(0.07, 0.24, 0.13)
	grass.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	ground.material_override = grass
	add_child(ground)

func _build_track() -> void:
	var road_mat := _material(Color(0.12, 0.14, 0.19))
	var line_mat := _material(Color(0.1, 0.75, 1.0))
	_add_box(Vector3(0, -0.02, -34), Vector3(78, 0.25, TRACK_WIDTH), road_mat)
	_add_box(Vector3(0, -0.02, 34), Vector3(78, 0.25, TRACK_WIDTH), road_mat)
	_add_box(Vector3(-39, -0.02, 0), Vector3(TRACK_WIDTH, 0.25, 68), road_mat)
	_add_box(Vector3(39, -0.02, 0), Vector3(TRACK_WIDTH, 0.25, 68), road_mat)
	_add_box(Vector3(0, 0.12, -40.2), Vector3(78, 0.12, 0.35), line_mat)
	_add_box(Vector3(0, 0.12, 40.2), Vector3(78, 0.12, 0.35), line_mat)
	_add_box(Vector3(-45.2, 0.12, 0), Vector3(0.35, 0.12, 68), line_mat)
	_add_box(Vector3(45.2, 0.12, 0), Vector3(0.35, 0.12, 68), line_mat)
	_add_box(Vector3(0, 0.14, -34), Vector3(0.5, 0.08, 11.5), _material(Color.WHITE))

func _build_kart() -> void:
	kart = CharacterBody3D.new()
	kart.position = Vector3(0, 0.55, 25)
	add_child(kart)

	var body := MeshInstance3D.new()
	var body_mesh := BoxMesh.new()
	body_mesh.size = Vector3(1.7, 0.65, 2.5)
	body.mesh = body_mesh
	body.material_override = _material(Color(0.05, 0.55, 1.0))
	kart.add_child(body)

	var nose := MeshInstance3D.new()
	var nose_mesh := BoxMesh.new()
	nose_mesh.size = Vector3(1.35, 0.25, 0.65)
	nose.mesh = nose_mesh
	nose.position = Vector3(0, 0.38, -1.05)
	nose.material_override = _material(Color(0.8, 0.08, 0.85))
	kart.add_child(nose)

	for x in [-0.95, 0.95]:
		for z in [-0.8, 0.8]:
			var wheel := MeshInstance3D.new()
			var wheel_mesh := CylinderMesh.new()
			wheel_mesh.top_radius = 0.38
			wheel_mesh.bottom_radius = 0.38
			wheel_mesh.height = 0.28
			wheel.mesh = wheel_mesh
			wheel.rotation_degrees.z = 90
			wheel.position = Vector3(x, -0.18, z)
			wheel.material_override = _material(Color(0.025, 0.025, 0.035))
			kart.add_child(wheel)

	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(1.8, 1.0, 2.6)
	collision.shape = shape
	kart.add_child(collision)

func _build_camera() -> void:
	camera = Camera3D.new()
	camera.position = Vector3(0, 6, 10)
	camera.rotation_degrees = Vector3(-22, 0, 0)
	camera.current = true
	kart.add_child(camera)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	hud = Label.new()
	hud.position = Vector2(28, 22)
	hud.add_theme_font_size_override("font_size", 28)
	hud.add_theme_color_override("font_color", Color(0.35, 0.85, 1.0))
	hud.text = "CHANO KART  |  PRET A ROULER"
	layer.add_child(hud)

func _physics_process(delta: float) -> void:
	var throttle := Input.get_action_strength("accelerate") - Input.get_action_strength("brake")
	var steering := Input.get_action_strength("steer_right") - Input.get_action_strength("steer_left")
	speed = move_toward(speed, throttle * SPEED_MAX, ACCELERATION * delta)
	if abs(speed) > 0.5:
		kart.rotate_y(-steering * TURN_RATE * delta * sign(speed))
	var forward := -kart.global_transform.basis.z
	kart.velocity = forward * speed
	kart.velocity.y = 0.0
	kart.move_and_slide()
	hud.text = "CHANO KART  |  VITESSE : %03d" % int(abs(speed) * 4.0)

func _material(color: Color) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	return mat

func _add_box(pos: Vector3, size: Vector3, mat: Material) -> void:
	var item := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	item.mesh = mesh
	item.position = pos
	item.material_override = mat
	add_child(item)
