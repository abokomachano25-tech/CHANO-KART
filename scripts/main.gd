extends Spatial

const TRACK_WIDTH = 12.0
const SPEED_MAX = 26.0
const ACCELERATION = 18.0
const TURN_RATE = 2.0

var speed = 0.0
var kart = null
var camera = null
var hud = null

func _ready():
	_setup_input()
	_build_world()
	_build_track()
	_build_kart()
	_build_camera()
	_build_hud()

func _setup_input():
	var actions = {
		"accelerate": [KEY_W, KEY_UP],
		"brake": [KEY_S, KEY_DOWN],
		"steer_left": [KEY_A, KEY_LEFT],
		"steer_right": [KEY_D, KEY_RIGHT]
	}
	for action in actions.keys():
		if not InputMap.has_action(action):
			InputMap.add_action(action)
		for code in actions[action]:
			var event = InputEventKey.new()
			event.scancode = code
			InputMap.action_add_event(action, event)

func _build_world():
	var world = WorldEnvironment.new()
	var env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.025, 0.04, 0.09)
	env.ambient_light_color = Color(0.65, 0.72, 1.0)
	env.ambient_light_energy = 0.8
	world.environment = env
	add_child(world)

	var sun = DirectionalLight.new()
	sun.rotation_degrees = Vector3(-55, -25, 0)
	sun.light_energy = 0.8
	sun.shadow_enabled = false
	add_child(sun)

	var ground = MeshInstance.new()
	var ground_mesh = PlaneMesh.new()
	ground_mesh.size = Vector2(180, 180)
	ground.mesh = ground_mesh
	ground.translation.y = -0.15
	var grass = SpatialMaterial.new()
	grass.albedo_color = Color(0.07, 0.24, 0.13)
	grass.flags_unshaded = true
	ground.material_override = grass
	add_child(ground)

func _build_track():
	var road_mat = _material(Color(0.12, 0.14, 0.19))
	var line_mat = _material(Color(0.1, 0.75, 1.0))
	_add_box(Vector3(0, -0.02, -34), Vector3(78, 0.25, TRACK_WIDTH), road_mat)
	_add_box(Vector3(0, -0.02, 34), Vector3(78, 0.25, TRACK_WIDTH), road_mat)
	_add_box(Vector3(-39, -0.02, 0), Vector3(TRACK_WIDTH, 0.25, 68), road_mat)
	_add_box(Vector3(39, -0.02, 0), Vector3(TRACK_WIDTH, 0.25, 68), road_mat)
	_add_box(Vector3(0, 0.12, -40.2), Vector3(78, 0.12, 0.35), line_mat)
	_add_box(Vector3(0, 0.12, 40.2), Vector3(78, 0.12, 0.35), line_mat)
	_add_box(Vector3(-45.2, 0.12, 0), Vector3(0.35, 0.12, 68), line_mat)
	_add_box(Vector3(45.2, 0.12, 0), Vector3(0.35, 0.12, 68), line_mat)
	_add_box(Vector3(0, 0.14, -34), Vector3(0.5, 0.08, 11.5), _material(Color(1, 1, 1)))

func _build_kart():
	kart = KinematicBody.new()
	kart.translation = Vector3(0, 0.55, 25)
	add_child(kart)

	var body = MeshInstance.new()
	var body_mesh = CubeMesh.new()
	body_mesh.size = Vector3(1.7, 0.65, 2.5)
	body.mesh = body_mesh
	body.material_override = _material(Color(0.05, 0.55, 1.0))
	kart.add_child(body)

	var nose = MeshInstance.new()
	var nose_mesh = CubeMesh.new()
	nose_mesh.size = Vector3(1.35, 0.25, 0.65)
	nose.mesh = nose_mesh
	nose.translation = Vector3(0, 0.38, -1.05)
	nose.material_override = _material(Color(0.8, 0.08, 0.85))
	kart.add_child(nose)

	for x in [-0.95, 0.95]:
		for z in [-0.8, 0.8]:
			var wheel = MeshInstance.new()
			var wheel_mesh = CylinderMesh.new()
			wheel_mesh.top_radius = 0.38
			wheel_mesh.bottom_radius = 0.38
			wheel_mesh.height = 0.28
			wheel.mesh = wheel_mesh
			wheel.rotation_degrees.z = 90
			wheel.translation = Vector3(x, -0.18, z)
			wheel.material_override = _material(Color(0.025, 0.025, 0.035))
			kart.add_child(wheel)

	var collision = CollisionShape.new()
	var shape = BoxShape.new()
	shape.extents = Vector3(0.9, 0.5, 1.3)
	collision.shape = shape
	kart.add_child(collision)

func _build_camera():
	camera = Camera.new()
	camera.translation = Vector3(0, 6, 10)
	camera.rotation_degrees = Vector3(-22, 0, 0)
	camera.current = true
	kart.add_child(camera)

func _build_hud():
	var layer = CanvasLayer.new()
	add_child(layer)
	hud = Label.new()
	hud.rect_position = Vector2(28, 22)
	hud.add_color_override("font_color", Color(0.35, 0.85, 1.0))
	hud.text = "CHANO KART  |  PRET A ROULER"
	layer.add_child(hud)

func _physics_process(delta):
	var throttle = Input.get_action_strength("accelerate") - Input.get_action_strength("brake")
	var steering = Input.get_action_strength("steer_right") - Input.get_action_strength("steer_left")
	speed = move_toward(speed, throttle * SPEED_MAX, ACCELERATION * delta)
	if abs(speed) > 0.5:
		kart.rotate_y(-steering * TURN_RATE * delta * sign(speed))
	var forward = -kart.global_transform.basis.z
	var velocity = forward * speed
	kart.move_and_slide(velocity, Vector3.UP)
	hud.text = "CHANO KART  |  VITESSE : %03d" % int(abs(speed) * 4.0)

func _material(color):
	var mat = SpatialMaterial.new()
	mat.albedo_color = color
	return mat

func _add_box(pos, size, mat):
	var item = MeshInstance.new()
	var mesh = CubeMesh.new()
	mesh.size = size
	item.mesh = mesh
	item.translation = pos
	item.material_override = mat
	add_child(item)
