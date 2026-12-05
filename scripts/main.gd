extends Spatial

const SPEED_MAX = 25.0
const ACCELERATION = 17.0
const TURN_RATE = 1.85
const TRACK_HALF_X = 43.0
const TRACK_HALF_Z = 34.0
const ROAD_WIDTH = 13.0
const TOTAL_LAPS = 3

const CHARACTERS = [
	{"name":"CHANO", "color":Color(0.05,0.55,1.0), "style":"Pilote principal"},
	{"name":"KIKO", "color":Color(1.0,0.24,0.06), "style":"Pilote rapide"},
	{"name":"LUNA", "color":Color(0.72,0.22,0.95), "style":"Pilote technique"},
	{"name":"MAX", "color":Color(0.18,0.8,0.28), "style":"Pilote puissant"},
	{"name":"ZURI", "color":Color(1.0,0.72,0.08), "style":"Pilote agile"},
	{"name":"NOVA", "color":Color(0.08,0.85,0.82), "style":"Pilote futuriste"},
	{"name":"BOLT", "color":Color(0.9,0.9,0.95), "style":"Pilote turbo"},
	{"name":"ROCKY", "color":Color(0.55,0.32,0.18), "style":"Pilote robuste"}
]

const TRACKS = [
	{"name":"CHANO ISLAND", "desc":"Plage tropicale et palmiers", "ground":Color(0.12,0.36,0.20), "road":Color(0.18,0.19,0.23), "accent":Color(0.05,0.78,1.0), "prop":0},
	{"name":"CHANO CITY", "desc":"Ville futuriste et néons", "ground":Color(0.07,0.09,0.16), "road":Color(0.12,0.13,0.19), "accent":Color(0.85,0.12,0.95), "prop":1},
	{"name":"VOLCANO RACE", "desc":"Roches volcaniques", "ground":Color(0.25,0.10,0.07), "road":Color(0.16,0.13,0.13), "accent":Color(1.0,0.32,0.04), "prop":2},
	{"name":"MAGIC FOREST", "desc":"Forêt mystérieuse", "ground":Color(0.04,0.23,0.13), "road":Color(0.14,0.18,0.16), "accent":Color(0.35,0.95,0.48), "prop":3},
	{"name":"ICE MOUNTAIN", "desc":"Montagnes de glace", "ground":Color(0.42,0.58,0.72), "road":Color(0.20,0.29,0.38), "accent":Color(0.35,0.85,1.0), "prop":4},
	{"name":"DESERT SPEED", "desc":"Dunes et canyon", "ground":Color(0.58,0.34,0.13), "road":Color(0.25,0.20,0.16), "accent":Color(1.0,0.72,0.22), "prop":5}
]

var speed = 0.0
var kart = null
var camera = null
var hud = null
var menu_layer = null
var race_layer = null
var selected_character = 0
var selected_track = 0
var race_started = false
var ai_karts = []
var race_time = 0.0
var lap = 1
var last_player_z = 0.0
var lap_gate_armed = false

func _ready():
	_setup_input()
	_build_world()
	_show_menu()

func _setup_input():
	var actions = {
		"accelerate":[KEY_W,KEY_UP],
		"brake":[KEY_S,KEY_DOWN],
		"steer_left":[KEY_A,KEY_LEFT],
		"steer_right":[KEY_D,KEY_RIGHT]
	}
	for action in actions.keys():
		if not InputMap.has_action(action):
			InputMap.add_action(action)
		for code in actions[action]:
			var event = InputEventKey.new()
			event.scancode = code
			InputMap.action_add_event(action,event)

func _build_world():
	var world = WorldEnvironment.new()
	var env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.025,0.035,0.075)
	env.ambient_light_color = Color(0.68,0.74,1.0)
	env.ambient_light_energy = 0.85
	world.environment = env
	add_child(world)
	var sun = DirectionalLight.new()
	sun.rotation_degrees = Vector3(-55,-25,0)
	sun.light_energy = 0.85
	sun.shadow_enabled = false
	add_child(sun)

func _show_menu():
	menu_layer = CanvasLayer.new()
	add_child(menu_layer)
	var panel = Panel.new()
	panel.rect_position = Vector2(250,75)
	panel.rect_size = Vector2(866,610)
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.025,0.045,0.10,0.96)
	style.border_color = Color(0.08,0.65,1.0)
	style.set_border_width_all(3)
	style.set_corner_radius_all(18)
	panel.add_stylebox_override("panel",style)
	menu_layer.add_child(panel)

	var title = Label.new()
	title.text = "CHANO KART"
	title.rect_position = Vector2(0,24)
	title.rect_size = Vector2(866,65)
	title.align = Label.ALIGN_CENTER
	title.add_color_override("font_color",Color(0.18,0.78,1.0))
	panel.add_child(title)

	var subtitle = Label.new()
	subtitle.text = "3D RACING EDITION  |  GRAND PRIX"
	subtitle.rect_position = Vector2(0,91)
	subtitle.rect_size = Vector2(866,34)
	subtitle.align = Label.ALIGN_CENTER
	subtitle.add_color_override("font_color",Color(0.85,0.45,1.0))
	panel.add_child(subtitle)

	var char_label = _menu_label("CHOISIS TON PILOTE",Vector2(90,155),panel)
	var char_select = OptionButton.new()
	char_select.rect_position = Vector2(90,195)
	char_select.rect_size = Vector2(300,52)
	for character in CHARACTERS:
		char_select.add_item(character.name + "  -  " + character.style)
	char_select.select(selected_character)
	char_select.connect("item_selected",self,"_on_character_selected")
	panel.add_child(char_select)

	var track_label = _menu_label("CHOISIS TON CIRCUIT",Vector2(475,155),panel)
	var track_select = OptionButton.new()
	track_select.rect_position = Vector2(475,195)
	track_select.rect_size = Vector2(300,52)
	for track in TRACKS:
		track_select.add_item(track.name)
	track_select.select(selected_track)
	track_select.connect("item_selected",self,"_on_track_selected")
	panel.add_child(track_select)

	var info = Label.new()
	info.text = "8 PILOTES  •  6 CIRCUITS  •  3 ADVERSAIRES IA\nCourse en 3 tours  |  Jeu hors ligne"
	info.rect_position = Vector2(60,290)
	info.rect_size = Vector2(746,80)
	info.align = Label.ALIGN_CENTER
	info.add_color_override("font_color",Color(0.75,0.83,1.0))
	panel.add_child(info)

	var start = Button.new()
	start.text = "COMMENCER LA COURSE"
	start.rect_position = Vector2(205,405)
	start.rect_size = Vector2(456,76)
	start.add_color_override("font_color",Color(1,1,1))
	start.connect("pressed",self,"_start_race")
	panel.add_child(start)

	var footer = Label.new()
	footer.text = "TELECOMMANDE : fleches / WASD pour piloter"
	footer.rect_position = Vector2(50,525)
	footer.rect_size = Vector2(766,40)
	footer.align = Label.ALIGN_CENTER
	footer.add_color_override("font_color",Color(0.45,0.65,0.85))
	panel.add_child(footer)
	start.grab_focus()

func _menu_label(value,pos,parent):
	var label = Label.new()
	label.text = value
	label.rect_position = pos
	label.rect_size = Vector2(300,32)
	label.add_color_override("font_color",Color(0.3,0.82,1.0))
	parent.add_child(label)
	return label

func _on_character_selected(index):
	selected_character = index

func _on_track_selected(index):
	selected_track = index

func _start_race():
	if menu_layer:
		menu_layer.queue_free()
		menu_layer = null
	race_started = true
	race_time = 0.0
	lap = 1
	speed = 0.0
	_build_track()
	_build_player()
	_build_ai()
	_build_race_hud()

func _build_track():
	var track = TRACKS[selected_track]
	var ground = MeshInstance.new()
	var plane = PlaneMesh.new()
	plane.size = Vector2(180,150)
	ground.mesh = plane
	ground.translation.y = -0.22
	var ground_mat = _material(track.ground)
	ground_mat.flags_unshaded = true
	ground.material_override = ground_mat
	add_child(ground)

	var road = _material(track.road)
	var accent = _material(track.accent)
	_add_box(Vector3(0,-0.02,-TRACK_HALF_Z),Vector3(TRACK_HALF_X*2,0.25,ROAD_WIDTH),road)
	_add_box(Vector3(0,-0.02,TRACK_HALF_Z),Vector3(TRACK_HALF_X*2,0.25,ROAD_WIDTH),road)
	_add_box(Vector3(-TRACK_HALF_X,-0.02,0),Vector3(ROAD_WIDTH,0.25,TRACK_HALF_Z*2),road)
	_add_box(Vector3(TRACK_HALF_X,-0.02,0),Vector3(ROAD_WIDTH,0.25,TRACK_HALF_Z*2),road)
	_add_box(Vector3(0,0.13,-TRACK_HALF_Z),Vector3(TRACK_HALF_X*2,0.10,0.35),accent)
	_add_box(Vector3(0,0.13,TRACK_HALF_Z),Vector3(TRACK_HALF_X*2,0.10,0.35),accent)
	_add_box(Vector3(-TRACK_HALF_X,0.13,0),Vector3(0.35,0.10,TRACK_HALF_Z*2),accent)
	_add_box(Vector3(TRACK_HALF_X,0.13,0),Vector3(0.35,0.10,TRACK_HALF_Z*2),accent)
	_add_box(Vector3(0,0.15,-TRACK_HALF_Z),Vector3(0.55,0.12,ROAD_WIDTH-0.5),_material(Color(1,1,1)))
	_add_scenery(track.prop,track.accent)

func _add_scenery(kind,accent_color):
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	for i in range(28):
		var x = rng.randf_range(-65,65)
		var z = rng.randf_range(-55,55)
		if abs(x) < 50 and abs(z) < 40:
			continue
		var prop = MeshInstance.new()
		if kind == 1:
			prop.mesh = CubeMesh.new()
			prop.mesh.size = Vector3(rng.randf_range(2,5),rng.randf_range(5,15),rng.randf_range(2,5))
		elif kind == 2:
			prop.mesh = CubeMesh.new()
			prop.mesh.size = Vector3(rng.randf_range(2,5),rng.randf_range(2,6),rng.randf_range(2,5))
		else:
			prop.mesh = SphereMesh.new()
			prop.mesh.radius = rng.randf_range(1.5,3.5)
			prop.mesh.height = prop.mesh.radius * 2.0
		prop.translation = Vector3(x,1.0,z)
		prop.material_override = _material(accent_color.darkened(rng.randf_range(0.0,0.55)))
		add_child(prop)

func _build_player():
	kart = KinematicBody.new()
	kart.translation = Vector3(0,0.65,TRACK_HALF_Z-5)
	add_child(kart)
	_make_kart_model(kart,CHARACTERS[selected_character].color)
	camera = Camera.new()
	camera.translation = Vector3(0,7,11)
	camera.rotation_degrees = Vector3(-24,0,0)
	camera.current = true
	kart.add_child(camera)
	last_player_z = kart.translation.z
	lap_gate_armed = false

func _build_ai():
	ai_karts.clear()
	var colors = [Color(1.0,0.22,0.08),Color(0.72,0.18,0.95),Color(0.18,0.82,0.28)]
	for i in range(3):
		var bot = Spatial.new()
		add_child(bot)
		_make_kart_model(bot,colors[i])
		bot.set_meta("phase",float(i)*0.13)
		bot.set_meta("speed",0.48 + float(i)*0.035)
		ai_karts.append(bot)

func _make_kart_model(parent,color):
	# Petit pilote stylise, construit avec des primitives legeres.
	var driver_body = MeshInstance.new()
	var driver_mesh = SphereMesh.new()
	driver_mesh.radius = 0.38
	driver_mesh.height = 0.76
	driver_body.mesh = driver_mesh
	driver_body.translation = Vector3(0,0.63,0.12)
	driver_body.material_override = _material(color.darkened(0.22))
	parent.add_child(driver_body)
	var helmet = MeshInstance.new()
	var helmet_mesh = SphereMesh.new()
	helmet_mesh.radius = 0.34
	helmet_mesh.height = 0.58
	helmet.mesh = helmet_mesh
	helmet.translation = Vector3(0,1.15,-0.05)
	helmet.material_override = _material(color.lightened(0.18))
	parent.add_child(helmet)
	var visor = MeshInstance.new()
	var visor_mesh = CubeMesh.new()
	visor_mesh.size = Vector3(0.42,0.12,0.12)
	visor.mesh = visor_mesh
	visor.translation = Vector3(0,1.16,-0.34)
	visor.material_override = _material(Color(0.025,0.045,0.08))
	parent.add_child(visor)
	var body = MeshInstance.new()
	var body_mesh = CubeMesh.new()
	body_mesh.size = Vector3(1.7,0.65,2.5)
	body.mesh = body_mesh
	body.material_override = _material(color)
	parent.add_child(body)
	var nose = MeshInstance.new()
	var nose_mesh = CubeMesh.new()
	nose_mesh.size = Vector3(1.25,0.22,0.65)
	nose.mesh = nose_mesh
	nose.translation = Vector3(0,0.38,-1.05)
	nose.material_override = _material(color.lightened(0.25))
	parent.add_child(nose)
	for x in [-0.95,0.95]:
		for z in [-0.8,0.8]:
			var wheel = MeshInstance.new()
			var wheel_mesh = CylinderMesh.new()
			wheel_mesh.top_radius = 0.36
			wheel_mesh.bottom_radius = 0.36
			wheel_mesh.height = 0.28
			wheel.mesh = wheel_mesh
			wheel.rotation_degrees.z = 90
			wheel.translation = Vector3(x,-0.18,z)
			wheel.material_override = _material(Color(0.025,0.025,0.035))
			parent.add_child(wheel)

func _build_race_hud():
	race_layer = CanvasLayer.new()
	add_child(race_layer)
	hud = Label.new()
	hud.rect_position = Vector2(25,20)
	hud.rect_size = Vector2(900,50)
	hud.add_color_override("font_color",Color(0.35,0.86,1.0))
	race_layer.add_child(hud)
	var hint = Label.new()
	hint.text = "W / HAUT : ACCELERER     S / BAS : FREINER     A-D / FLECHES : TOURNER"
	hint.rect_position = Vector2(25,700)
	hint.rect_size = Vector2(1250,35)
	hint.add_color_override("font_color",Color(0.9,0.9,1.0))
	race_layer.add_child(hint)

func _process(delta):
	if not race_started:
		return
	race_time += delta
	for i in range(ai_karts.size()):
		var bot = ai_karts[i]
		var phase = float(bot.get_meta("phase")) + delta * float(bot.get_meta("speed"))
		bot.set_meta("phase",phase)
		var p = fposmod(phase,4.0)
		var x = 0.0
		var z = 0.0
		var rot = 0.0
		if p < 1.0:
			x = lerp(-TRACK_HALF_X+8,TRACK_HALF_X-8,p)
			z = -TRACK_HALF_Z
			rot = 0.0
		elif p < 2.0:
			x = TRACK_HALF_X
			z = lerp(-TRACK_HALF_Z,TRACK_HALF_Z,p-1.0)
			rot = PI/2.0
		elif p < 3.0:
			x = lerp(TRACK_HALF_X-8,-TRACK_HALF_X+8,p-2.0)
			z = TRACK_HALF_Z
			rot = PI
		else:
			x = -TRACK_HALF_X
			z = lerp(TRACK_HALF_Z,-TRACK_HALF_Z,p-3.0)
			rot = -PI/2.0
		bot.translation = Vector3(x,0.55,z)
		bot.rotation.y = rot
	if kart and hud:
		hud.text = "%s  |  %s  |  TOUR %d/%d  |  VITESSE %03d  |  TEMPS %02d:%02d" % [
			CHARACTERS[selected_character].name,TRACKS[selected_track].name,lap,TOTAL_LAPS,
			int(abs(speed)*4.0),int(race_time/60.0),int(fposmod(race_time,60.0))
		]

func _physics_process(delta):
	if not race_started or not kart:
		return
	var throttle = Input.get_action_strength("accelerate") - Input.get_action_strength("brake")
	var steering = Input.get_action_strength("steer_right") - Input.get_action_strength("steer_left")
	speed = move_toward(speed,throttle*SPEED_MAX,ACCELERATION*delta)
	if abs(speed) > 0.5:
		kart.rotate_y(-steering*TURN_RATE*delta*sign(speed))
	var forward = -kart.global_transform.basis.z
	kart.move_and_slide(forward*speed,Vector3.UP)
	_update_laps()

func _update_laps():
	var z = kart.translation.z
	if z < -TRACK_HALF_Z + 3:
		lap_gate_armed = true
	if lap_gate_armed and last_player_z > TRACK_HALF_Z-8 and z <= TRACK_HALF_Z-8:
		lap += 1
		lap_gate_armed = false
		if lap > TOTAL_LAPS:
			_finish_race()
	last_player_z = z

func _finish_race():
	race_started = false
	speed = 0.0
	var result = Label.new()
	result.text = "COURSE TERMINEE !\n%s\nTemps : %02d:%02d" % [
		CHARACTERS[selected_character].name,int(race_time/60.0),int(fposmod(race_time,60.0))
	]
	result.rect_position = Vector2(350,230)
	result.rect_size = Vector2(666,220)
	result.align = Label.ALIGN_CENTER
	result.add_color_override("font_color",Color(0.25,0.9,1.0))
	race_layer.add_child(result)
	var back = Button.new()
	back.text = "RETOUR AU MENU"
	back.rect_position = Vector2(515,480)
	back.rect_size = Vector2(330,70)
	back.connect("pressed",self,"_return_to_menu")
	race_layer.add_child(back)
	back.grab_focus()

func _return_to_menu():
	if race_layer:
		race_layer.queue_free()
		race_layer = null
	if kart:
		kart.queue_free()
		kart = null
	for bot in ai_karts:
		bot.queue_free()
	ai_karts.clear()
	for child in get_children():
		if child is MeshInstance or child is WorldEnvironment or child is DirectionalLight:
			child.queue_free()
	race_started = false
	_show_menu()

func _material(color):
	var mat = SpatialMaterial.new()
	mat.albedo_color = color
	return mat

func _add_box(pos,size,mat):
	var item = MeshInstance.new()
	var mesh = CubeMesh.new()
	mesh.size = size
	item.mesh = mesh
	item.translation = pos
	item.material_override = mat
	add_child(item)
