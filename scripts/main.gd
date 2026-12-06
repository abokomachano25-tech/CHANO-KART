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
	{"name":"ROCKY", "color":Color(0.55,0.32,0.18), "style":"Pilote robuste"},
	{"name":"VOLT", "color":Color(0.95,0.95,0.18), "style":"Pilote électrique"},
	{"name":"MIRA", "color":Color(1.0,0.35,0.62), "style":"Pilote étoile"},
	{"name":"TITAN", "color":Color(0.32,0.38,0.52), "style":"Pilote blindé"},
	{"name":"PIXEL", "color":Color(0.20,0.95,0.72), "style":"Pilote arcade"},
	{"name":"EMBER", "color":Color(1.0,0.24,0.08), "style":"Pilote flamme"},
	{"name":"AERO", "color":Color(0.35,0.72,1.0), "style":"Pilote aérien"},
	{"name":"SHADOW", "color":Color(0.22,0.18,0.32), "style":"Pilote furtif"},
	{"name":"COMET", "color":Color(0.95,0.82,0.42), "style":"Pilote cosmique"},
	{"name":"BERLIN", "color":Color(0.20,0.48,0.92), "style":"Pilote stratège"},
	{"name":"CAPRICE", "color":Color(0.98,0.36,0.62), "style":"Pilote audacieux"},
	{"name":"JUNIOR", "color":Color(0.28,0.82,0.48), "style":"Jeune pilote rapide"},
	{"name":"ESPÈRENT", "color":Color(0.98,0.76,0.22), "style":"Pilote lumineux"},
	{"name":"ESPEREL", "color":Color(0.55,0.36,0.92), "style":"Pilote mystique"},
	{"name":"ARCHANGE", "color":Color(0.82,0.90,1.0), "style":"Pilote céleste"},
	{"name":"VANN", "color":Color(0.95,0.32,0.18), "style":"Pilote intrépide"},
	{"name":"CAPRICIA", "color":Color(1.0,0.48,0.72), "style":"Pilote élégante"},
	{"name":"BODEL", "color":Color(0.30,0.88,0.82), "style":"Pilote aventurière"},
	{"name":"CHRISTELLE", "color":Color(0.76,0.52,1.0), "style":"Pilote étoile"},
	{"name":"ORION", "color":Color(0.22,0.72,1.0), "style":"Pilote des constellations"},
	{"name":"FROST", "color":Color(0.62,0.90,1.0), "style":"Pilote des glaces"},
	{"name":"RAVEN", "color":Color(0.28,0.24,0.40), "style":"Pilote de l'ombre"},
	{"name":"SAKURA", "color":Color(1.0,0.62,0.76), "style":"Pilote des fleurs"}
]

const TRACKS = [
	{"name":"CHANO ISLAND", "desc":"Plage tropicale et palmiers", "ground":Color(0.12,0.36,0.20), "road":Color(0.18,0.19,0.23), "accent":Color(0.05,0.78,1.0), "prop":0},
	{"name":"CHANO CITY", "desc":"Ville futuriste et néons", "ground":Color(0.07,0.09,0.16), "road":Color(0.12,0.13,0.19), "accent":Color(0.85,0.12,0.95), "prop":1},
	{"name":"VOLCANO RACE", "desc":"Roches volcaniques", "ground":Color(0.25,0.10,0.07), "road":Color(0.16,0.13,0.13), "accent":Color(1.0,0.32,0.04), "prop":2},
	{"name":"MAGIC FOREST", "desc":"Forêt mystérieuse", "ground":Color(0.04,0.23,0.13), "road":Color(0.14,0.18,0.16), "accent":Color(0.35,0.95,0.48), "prop":3},
	{"name":"ICE MOUNTAIN", "desc":"Montagnes de glace", "ground":Color(0.42,0.58,0.72), "road":Color(0.20,0.29,0.38), "accent":Color(0.35,0.85,1.0), "prop":4},
	{"name":"DESERT SPEED", "desc":"Dunes et canyon", "ground":Color(0.58,0.34,0.13), "road":Color(0.25,0.20,0.16), "accent":Color(1.0,0.72,0.22), "prop":5},
	{"name":"SKY BRIDGE", "desc":"Ponts suspendus au-dessus des nuages", "ground":Color(0.22,0.38,0.62), "road":Color(0.20,0.22,0.30), "accent":Color(0.55,0.88,1.0), "prop":4},
	{"name":"NEON HARBOR", "desc":"Port futuriste et lumières nocturnes", "ground":Color(0.025,0.12,0.20), "road":Color(0.08,0.13,0.20), "accent":Color(0.05,1.0,0.88), "prop":1},
	{"name":"CANDY CANYON", "desc":"Falaises pastel et virages sucrés", "ground":Color(0.48,0.22,0.40), "road":Color(0.25,0.16,0.25), "accent":Color(1.0,0.42,0.72), "prop":2},
	{"name":"SKY TEMPLE", "desc":"Ruines anciennes dans les hauteurs", "ground":Color(0.28,0.30,0.38), "road":Color(0.19,0.20,0.25), "accent":Color(1.0,0.78,0.38), "prop":3},
	{"name":"TOXIC SWAMP", "desc":"Marécage lumineux et brume verte", "ground":Color(0.10,0.20,0.12), "road":Color(0.14,0.18,0.14), "accent":Color(0.52,1.0,0.12), "prop":3},
	{"name":"COSMIC RING", "desc":"Circuit spatial aux couleurs galactiques", "ground":Color(0.035,0.025,0.12), "road":Color(0.12,0.10,0.22), "accent":Color(0.65,0.28,1.0), "prop":0},
	{"name":"TOYBOX TORNADO", "desc":"Jouets geants, cubes colores et virages en zigzag", "ground":Color(0.22,0.30,0.42), "road":Color(0.18,0.16,0.24), "accent":Color(1.0,0.28,0.52), "prop":6},
	{"name":"UPSIDE-DOWN METRO", "desc":"Ville renversee avec tours suspendues et rues impossibles", "ground":Color(0.10,0.12,0.22), "road":Color(0.16,0.17,0.25), "accent":Color(0.22,0.92,1.0), "prop":7},
	{"name":"MUSHROOM CLOUDS", "desc":"Foret de champignons geants et ilots pastel", "ground":Color(0.18,0.30,0.22), "road":Color(0.18,0.20,0.19), "accent":Color(1.0,0.45,0.72), "prop":8},
	{"name":"CLOCKWORK CARNIVAL", "desc":"Grande fete foraine mecanique et horloges geantes", "ground":Color(0.24,0.12,0.24), "road":Color(0.19,0.16,0.22), "accent":Color(1.0,0.72,0.18), "prop":9},
	{"name":"BUBBLE PLANET", "desc":"Planete de bulles geantes et plateformes flottantes", "ground":Color(0.08,0.18,0.34), "road":Color(0.14,0.20,0.31), "accent":Color(0.35,0.92,1.0), "prop":10},
	{"name":"MIRROR MAZE", "desc":"Labyrinthe de miroirs et couloirs lumineux", "ground":Color(0.12,0.12,0.20), "road":Color(0.17,0.17,0.24), "accent":Color(0.88,0.55,1.0), "prop":11},
	{"name":"LAVA FACTORY", "desc":"Usine brûlante, convoyeurs et coulées de lave", "ground":Color(0.22,0.055,0.025), "road":Color(0.18,0.13,0.12), "accent":Color(1.0,0.28,0.035), "prop":2},
	{"name":"CRYSTAL CAVES", "desc":"Grottes scintillantes et cristaux géants", "ground":Color(0.10,0.17,0.30), "road":Color(0.16,0.20,0.30), "accent":Color(0.35,0.82,1.0), "prop":4},
	{"name":"JUNGLE TEMPLE", "desc":"Ruines anciennes au cœur d'une jungle dense", "ground":Color(0.045,0.20,0.09), "road":Color(0.14,0.18,0.12), "accent":Color(0.38,0.92,0.28), "prop":3},
	{"name":"THUNDER CIRCUIT", "desc":"Métropole électrique sous un ciel d'orage", "ground":Color(0.045,0.07,0.16), "road":Color(0.12,0.14,0.22), "accent":Color(0.95,0.88,0.18), "prop":1},
	{"name":"CORAL COAST", "desc":"Route côtière turquoise et récifs colorés", "ground":Color(0.10,0.42,0.40), "road":Color(0.20,0.24,0.25), "accent":Color(0.12,0.95,0.88), "prop":0},
	{"name":"HAUNTED CARNIVAL", "desc":"Fête foraine mystérieuse et horloges hantées", "ground":Color(0.12,0.07,0.18), "road":Color(0.17,0.14,0.22), "accent":Color(0.72,0.38,1.0), "prop":9},
	{"name":"ROCKET STATION", "desc":"Base spatiale et rampes de lancement", "ground":Color(0.055,0.08,0.17), "road":Color(0.14,0.17,0.23), "accent":Color(0.25,0.72,1.0), "prop":7},
	{"name":"DRAGON VALLEY", "desc":"Vallée rocheuse aux couleurs de braise", "ground":Color(0.25,0.10,0.055), "road":Color(0.20,0.16,0.14), "accent":Color(1.0,0.42,0.08), "prop":2},
	{"name":"FROZEN LAKE", "desc":"Lac gelé, sapins et passages de glace", "ground":Color(0.45,0.65,0.78), "road":Color(0.19,0.30,0.40), "accent":Color(0.48,0.88,1.0), "prop":4},
	{"name":"WILD WEST RUSH", "desc":"Canyon du Far West et pistes poussiéreuses", "ground":Color(0.52,0.29,0.12), "road":Color(0.27,0.20,0.14), "accent":Color(1.0,0.68,0.25), "prop":5},
	{"name":"DREAM GARDEN", "desc":"Jardin fantastique et champignons lumineux", "ground":Color(0.14,0.32,0.20), "road":Color(0.17,0.22,0.18), "accent":Color(0.92,0.48,0.82), "prop":8},
	{"name":"STORM ISLAND", "desc":"Île sauvage balayée par les vents et les vagues", "ground":Color(0.08,0.22,0.28), "road":Color(0.16,0.20,0.23), "accent":Color(0.35,0.82,1.0), "prop":10}
]

var speed = 0.0
var kart = null
var camera = null
var kart2 = null
var camera2 = null
var second_viewport = null
var second_view = null
var hud = null
var hud2 = null
var game_mode = 1
var selected_character2 = 1
var speed2 = 0.0
var lap2 = 1
var kart2_vertical_speed = 0.0
var kart2_jump_previous = false
var lap2_gate_armed = false
var finish_player = 1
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
var http_server = null
var http_peer = null
var http_buffer = ""
var web_controls = {"gas":false,"brake":false,"left":false,"right":false,"jump":false,"drift":false,"item":false}
var web_controls2 = {"gas":false,"brake":false,"left":false,"right":false,"jump":false,"drift":false,"item":false}
var web_jump_previous = false
var web_item_previous = false
var web_item2_previous = false
var gamepad_last_input_ms = 0
var gamepad2_last_input_ms = 0
var kart_vertical_speed = 0.0
var gamepad_url = "Manette iPhone : démarrage..."
var boost_timer = 0.0
var boost_timer2 = 0.0
var turbo_cooldown = 0.0
var ramp_cooldown = 0.0
var turbo_positions = []
var ramp_positions = []
var track_hazard_positions = []
var shortcut_positions = []
var shortcut_cooldown1 = 0.0
var shortcut_cooldown2 = 0.0
var event_timer = 0.0
var event_remaining = 0.0
var event_active = false
var event_position = Vector3.ZERO
var event_mesh = null
var event_label = null
var hazard_cooldown1 = 0.0
var hazard_cooldown2 = 0.0
var bonus_items = []
var collected_items = 0
var wallet_coins = 0
var track_records = {}
var career_races = 0
var career_wins = 0
var career_podiums = 0
var unlocked_achievements = {}
var engine_level = 0
var turbo_level = 0
var handling_level = 0
var garage_layer = null
var garage_coins_label = null
var garage_engine_label = null
var garage_turbo_label = null
var garage_handling_label = null
var garage_engine_button = null
var garage_turbo_button = null
var garage_handling_button = null
var race_reward_awarded = false
var player1_finished = false
var player2_finished = false
var player1_finish_time = 0.0
var player2_finish_time = 0.0
var race_format = 0
var cup_active = false
var cup_continuing = false
var cup_race_index = 0
var cup_points_p1 = 0
var cup_points_p2 = 0
var cup_ai_points = [0,0,0,0,0,0,0]
var ai_difficulty = 1
var race_countdown = 0.0
var countdown_label = null
const CUP_RACES = 6
const CUP_POINTS_WIN = 10
const CUP_POINTS_SECOND = 6
const UPGRADE_MAX_LEVEL = 3
const KART_NAMES = ["CLASSIQUE","FUSEE","MUSCLE","AERO","BUGGY","SPEEDSTER","RACER","MONSTER","PHANTOM","VORTEX","TITAN X","DRAGON","STORM","NITRO GT","SHADOW","CYBER","BLAZE","FALCON","RHINO","COMET","VIPER","AURORA","THUNDER","GLACIER","JUNGLE","INFERNO","NEBULA","ROYAL","HYPERION","LEGEND"]
const KART_PRICES = [0,0,0,0,0,180,220,260,300,340,380,420,460,500,540,580,620,660,700,740,780,820,860,900,940,980,1020,1100,1200,1500]
const KART_PAINTS = [Color(0.05,0.55,1.0),Color(1.0,0.16,0.20),Color(0.15,0.9,0.42),Color(0.85,0.2,1.0),Color(1.0,0.72,0.08),Color(0.08,0.9,0.88),Color(0.95,0.95,1.0)]
var kart_paint_index = -1
var kart_body_index = 0
var kart_body_select = null
var garage_kart_button = null
var pending_kart_index = 0
var owned_kart_styles = [0,1,2,3,4]
var paint_select = null
var equipped_outfits = []
var owned_outfits = {}
var outfit_layer = null
var outfit_character_select = null
var outfit_style_select = null
var outfit_action_button = null
var outfit_info_label = null
var pending_outfit_character = 0
var pending_outfit_style = 0
const OUTFIT_NAMES = ["TENUE DE COURSE","COMBINAISON NEO","TENUE AVENTURE","ARMURE CHAMPION"]
const OUTFIT_PRICES = [0,80,140,220]
const OUTFIT_DESCRIPTIONS = ["Tenue originale du pilote","Combinaison sportive avec bandes neon","Veste d aventure avec protections","Combinaison premium de champion"]
const ITEM_NAMES = ["AUCUN","TURBO","BOUCLIER","ONDE","ORBE","PIEGE"]
var held_item = 0
var held_item2 = 0
var drift_charge = 0.0
var drift_charge2 = 0.0
var drift_boost_timer = 0.0
var drift_boost_timer2 = 0.0
var drift_boost_power1 = 1.35
var drift_boost_power2 = 1.35
var shield_timer = 0.0
var shield_timer2 = 0.0
var ai_slow_timer = 0.0
var collision_cooldown1 = 0.0
var collision_cooldown2 = 0.0
var coin_items = []
var projectiles = []
var item_traps = []
var collected_coins = 0
var item_inventory = [0,0,0,0,0,0,0,0,0,0,0]
var shop_layer = null
var shop_coin_label = null
var shop_item_labels = []
var shop_item_buttons = []
const SHOP_ITEM_COSTS = [0,0,0,0,0,0,25,30,35,40,15]
const SHOP_ITEM_NAMES = ["","","","","","","SURBOOST","SUPER BOUCLIER","ONDE DE CHOC","REPARATION EXPRESS","BONUS DE PIECES"]
const SHOP_ITEM_DESCRIPTIONS = ["","","","","","","Grande accélération temporaire","Protection renforcée pendant 8 secondes","Repousse et ralentit les concurrents proches","Récupère immédiatement de la vitesse","Ajoute 3 pièces à ta récompense"]

func _ready():
	# Profil de base prudent pour rester fluide sur les Android TV modestes.
	Engine.target_fps = 30
	_load_progress()
	_setup_input()
	_build_world()
	_start_gamepad_server()
	_show_menu()

func _setup_input():
	var actions = {
		"accelerate":[KEY_W,KEY_UP],
		"brake":[KEY_S,KEY_DOWN],
		"steer_left":[KEY_A,KEY_LEFT],
		"steer_right":[KEY_D,KEY_RIGHT],
		"jump":[KEY_SPACE],
		"drift":[KEY_SHIFT],
		"use_item":[KEY_ENTER]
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

func _start_gamepad_server():
	http_server = TCP_Server.new()
	var err = http_server.listen(8765)
	if err == OK:
		var address = _get_lan_ip()
		gamepad_url = "iPhone : http://" + address + ":8765"
	else:
		gamepad_url = "Manette iPhone indisponible"
		print("CHANO KART local gamepad server error: ", err)

func _get_lan_ip():
	for address in IP.get_local_addresses():
		if address.begins_with("192.168.") or address.begins_with("10.") or address.begins_with("172."):
			return address
	return "ADRESSE-TV"

func _poll_gamepad_server():
	if http_server == null:
		return
	if http_peer == null and http_server.is_connection_available():
		http_peer = http_server.take_connection()
		http_peer.set_no_delay(true)
		http_buffer = ""
	if http_peer == null:
		return
	if http_peer.get_status() != StreamPeerTCP.STATUS_CONNECTED:
		_close_gamepad_peer()
		return
	if OS.get_ticks_msec() - gamepad_last_input_ms > 650:
		web_controls.gas = false
		web_controls.brake = false
		web_controls.left = false
		web_controls.right = false
		web_controls.jump = false
		web_controls.drift = false
		web_controls.item = false
	if OS.get_ticks_msec() - gamepad2_last_input_ms > 650:
		web_controls2.gas = false
		web_controls2.brake = false
		web_controls2.left = false
		web_controls2.right = false
		web_controls2.jump = false
		web_controls2.drift = false
		web_controls2.item = false
	var available = http_peer.get_available_bytes()
	if available > 0:
		var packet = http_peer.get_partial_data(available)
		if packet[0] == OK:
			http_buffer += packet[1].get_string_from_utf8()
	var header_end = http_buffer.find("\r\n\r\n")
	if header_end < 0:
		return
	var header_text = http_buffer.substr(0,header_end)
	var lines = header_text.split("\r\n")
	if lines.empty():
		return
	var request_parts = lines[0].split(" ")
	if request_parts.size() < 2:
		_close_gamepad_peer()
		return
	var method = request_parts[0]
	var route = request_parts[1]
	var route_parts = route.split("?")
	var route_path = route_parts[0]
	var player_id = 1
	if route_parts.size() > 1 and route_parts[1].find("player=2") >= 0:
		player_id = 2
	var content_length = 0
	for line in lines:
		if line.to_lower().begins_with("content-length:"):
			content_length = int(line.substr(line.find(":") + 1).strip_edges())
	var body = http_buffer.substr(header_end + 4)
	if body.length() < content_length:
		return
	if method == "GET" and route_path == "/":
		var file = File.new()
		if file.file_exists("res://gamepad/index.html") and file.open("res://gamepad/index.html",File.READ) == OK:
			var page = file.get_as_text()
			file.close()
			_send_gamepad_response(200,"text/html; charset=utf-8",page)
		else:
			_send_gamepad_response(500,"text/plain; charset=utf-8","Page manette introuvable")
	elif method == "POST" and route_path == "/input":
		var parsed = JSON.parse(body)
		if parsed.error == OK and typeof(parsed.result) == TYPE_DICTIONARY:
			var values = parsed.result
			var target_controls = web_controls if player_id == 1 else web_controls2
			target_controls.gas = bool(values.get("gas",false))
			target_controls.brake = bool(values.get("brake",false))
			target_controls.left = bool(values.get("left",false))
			target_controls.right = bool(values.get("right",false))
			target_controls.jump = bool(values.get("jump",false))
			target_controls.drift = bool(values.get("drift",false))
			target_controls.item = bool(values.get("item",false))
			if player_id == 1:
				gamepad_last_input_ms = OS.get_ticks_msec()
			else:
				gamepad2_last_input_ms = OS.get_ticks_msec()
		_send_gamepad_response(204,"text/plain","")
	else:
		_send_gamepad_response(404,"text/plain; charset=utf-8","Not found")

func _send_gamepad_response(code,content_type,body):
	if http_peer:
		var status = "200 OK" if code == 200 else ("204 No Content" if code == 204 else ("404 Not Found" if code == 404 else "500 Internal Server Error"))
		var response = "HTTP/1.1 " + status + "\r\n"
		response += "Content-Type: " + content_type + "\r\n"
		response += "Content-Length: " + str(body.to_utf8().size()) + "\r\n"
		response += "Cache-Control: no-store\r\nConnection: close\r\n\r\n"
		response += body
		http_peer.put_data(response.to_utf8())
		_close_gamepad_peer()

func _close_gamepad_peer():
	if http_peer:
		http_peer.disconnect_from_host()
	http_peer = null
	http_buffer = ""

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

	_menu_label("NOMBRE DE JOUEURS",Vector2(90,260),panel)
	var mode_select = OptionButton.new()
	mode_select.rect_position = Vector2(90,298)
	mode_select.rect_size = Vector2(300,48)
	mode_select.add_item("SOLO")
	mode_select.add_item("2 JOUEURS - ECRAN PARTAGE")
	mode_select.select(game_mode - 1)
	mode_select.connect("item_selected",self,"_on_mode_selected")
	panel.add_child(mode_select)

	_menu_label("PILOTE DU JOUEUR 2",Vector2(475,260),panel)
	var char2_select = OptionButton.new()
	char2_select.rect_position = Vector2(475,298)
	char2_select.rect_size = Vector2(300,48)
	for character2 in CHARACTERS:
		char2_select.add_item(character2.name + "  -  " + character2.style)
	char2_select.select(selected_character2)
	char2_select.connect("item_selected",self,"_on_character2_selected")
	panel.add_child(char2_select)

	_menu_label("FORMAT DE COURSE",Vector2(90,355),panel)
	var format_select = OptionButton.new()
	format_select.rect_position = Vector2(90,390)
	format_select.rect_size = Vector2(300,42)
	format_select.add_item("COURSE UNIQUE")
	format_select.add_item("GRAND PRIX - 6 COURSES")
	format_select.select(race_format)
	format_select.connect("item_selected",self,"_on_format_selected")
	panel.add_child(format_select)

	_menu_label("DIFFICULTE IA",Vector2(475,355),panel)
	var difficulty_select = OptionButton.new()
	difficulty_select.rect_position = Vector2(475,390)
	difficulty_select.rect_size = Vector2(300,42)
	difficulty_select.add_item("FACILE")
	difficulty_select.add_item("NORMALE")
	difficulty_select.add_item("EXPERT")
	difficulty_select.select(ai_difficulty)
	difficulty_select.connect("item_selected",self,"_on_difficulty_selected")
	panel.add_child(difficulty_select)

	var info = Label.new()
	var achievement_count = 0
	for achievement_key in unlocked_achievements.keys():
		if bool(unlocked_achievements[achievement_key]):
			achievement_count += 1
	info.text = "30 PILOTES  •  30 CIRCUITS  •  7 IA EN SOLO / 6 A DEUX  |  HORS LIGNE\n%d PIECES  •  %d COURSES  •  %d VICTOIRES  •  %d SUCCES" % [wallet_coins,career_races,career_wins,achievement_count]
	info.rect_position = Vector2(55,420)
	info.rect_size = Vector2(756,42)
	info.align = Label.ALIGN_CENTER
	info.add_color_override("font_color",Color(0.75,0.83,1.0))
	panel.add_child(info)

	var start = Button.new()
	start.text = "COMMENCER LE GRAND PRIX" if race_format == 1 else "COMMENCER LA COURSE"
	start.rect_position = Vector2(205,465)
	start.rect_size = Vector2(456,60)
	start.add_color_override("font_color",Color(1,1,1))
	start.connect("pressed",self,"_start_race")
	panel.add_child(start)

	var garage_button = Button.new()
	garage_button.text = "GARAGE"
	garage_button.rect_position = Vector2(75,535)
	garage_button.rect_size = Vector2(205,54)
	garage_button.connect("pressed",self,"_open_garage")
	panel.add_child(garage_button)
	var shop_button = Button.new()
	shop_button.text = "BOUTIQUE OBJETS"
	shop_button.rect_position = Vector2(330,535)
	shop_button.rect_size = Vector2(205,54)
	shop_button.connect("pressed",self,"_open_item_shop")
	panel.add_child(shop_button)
	var outfit_button = Button.new()
	outfit_button.text = "TENUES PILOTES"
	outfit_button.rect_position = Vector2(585,535)
	outfit_button.rect_size = Vector2(205,54)
	outfit_button.connect("pressed",self,"_open_outfit_shop")
	panel.add_child(outfit_button)

	var footer = Label.new()
	footer.text = "TELECOMMANDE : fleches / WASD   |   " + gamepad_url
	footer.rect_position = Vector2(50,590)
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

func _on_character2_selected(index):
	selected_character2 = index

func _on_track_selected(index):
	selected_track = index

func _on_mode_selected(index):
	game_mode = index + 1

func _on_format_selected(index):
	race_format = index
	cup_active = race_format == 1

func _on_difficulty_selected(index):
	ai_difficulty = clamp(index,0,2)

func _load_progress():
	var save = ConfigFile.new()
	if save.load("user://chano_kart_save.cfg") == OK:
		wallet_coins = int(save.get_value("career","coins",0))
		career_races = int(save.get_value("career","races",0))
		career_wins = int(save.get_value("career","wins",0))
		career_podiums = int(save.get_value("career","podiums",0))
		unlocked_achievements = save.get_value("career","achievements",{})
		if typeof(unlocked_achievements) != TYPE_DICTIONARY:
			unlocked_achievements = {}
		track_records = save.get_value("records","tracks",{})
		engine_level = int(save.get_value("upgrades","engine",0))
		turbo_level = int(save.get_value("upgrades","turbo",0))
		handling_level = int(save.get_value("upgrades","handling",0))
		kart_paint_index = int(save.get_value("garage","paint",-1)
		kart_body_index = int(save.get_value("garage","body",0))
		owned_kart_styles = save.get_value("garage","owned_karts",owned_kart_styles)
		if not owned_kart_styles.has(0):
			owned_kart_styles.append(0)
		if not owned_kart_styles.has(kart_body_index):
			kart_body_index = 0
		item_inventory = save.get_value("shop","inventory",item_inventory)
		equipped_outfits = save.get_value("outfits","equipped",equipped_outfits)
		owned_outfits = save.get_value("outfits","owned",owned_outfits)
	_sanitize_outfit_progress()

func _sanitize_outfit_progress():
	# Protege les donnees de tenues contre une ancienne sauvegarde incomplete.
	if typeof(equipped_outfits) != TYPE_ARRAY:
		equipped_outfits = []
	if typeof(owned_outfits) != TYPE_DICTIONARY:
		owned_outfits = {}
	while equipped_outfits.size() < CHARACTERS.size():
		equipped_outfits.append(0)
	if equipped_outfits.size() > CHARACTERS.size():
		equipped_outfits.resize(CHARACTERS.size())
	for i in range(CHARACTERS.size()):
		var outfit_id = int(equipped_outfits[i])
		outfit_id = clamp(outfit_id,0,OUTFIT_NAMES.size()-1)
		var key = str(i) + "_" + str(outfit_id)
		owned_outfits[str(i) + "_0"] = true
		if not bool(owned_outfits.get(key,outfit_id == 0)):
			outfit_id = 0
		equipped_outfits[i] = outfit_id

func _save_progress():
	var save = ConfigFile.new()
	save.set_value("career","coins",wallet_coins)
	save.set_value("career","races",career_races)
	save.set_value("career","wins",career_wins)
	save.set_value("career","podiums",career_podiums)
	save.set_value("career","achievements",unlocked_achievements)
	save.set_value("records","tracks",track_records)
	save.set_value("upgrades","engine",engine_level)
	save.set_value("upgrades","turbo",turbo_level)
	save.set_value("upgrades","handling",handling_level)
	save.set_value("garage","paint",kart_paint_index)
	save.set_value("garage","body",kart_body_index)
	save.set_value("garage","owned_karts",owned_kart_styles)
	save.set_value("shop","inventory",item_inventory)
	save.set_value("outfits","equipped",equipped_outfits)
	save.set_value("outfits","owned",owned_outfits)
	save.save("user://chano_kart_save.cfg")

func _upgrade_cost(level):
	return 100 + level * 100

func _open_garage():
	if menu_layer:
		menu_layer.queue_free()
		menu_layer = null
	garage_layer = CanvasLayer.new()
	add_child(garage_layer)
	var panel = Panel.new()
	panel.rect_position = Vector2(250,35)
	panel.rect_size = Vector2(866,690)
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.025,0.045,0.10,0.98)
	style.border_color = Color(0.08,0.65,1.0)
	style.set_border_width_all(3)
	style.set_corner_radius_all(18)
	panel.add_stylebox_override("panel",style)
	garage_layer.add_child(panel)
	var title = Label.new()
	title.text = "GARAGE CHANO"
	title.rect_position = Vector2(0,18)
	title.rect_size = Vector2(866,55)
	title.align = Label.ALIGN_CENTER
	title.add_color_override("font_color",Color(0.18,0.78,1.0))
	panel.add_child(title)
	garage_coins_label = Label.new()
	garage_coins_label.rect_position = Vector2(70,82)
	garage_coins_label.rect_size = Vector2(720,38)
	garage_coins_label.align = Label.ALIGN_CENTER
	garage_coins_label.add_color_override("font_color",Color(1.0,0.78,0.18))
	panel.add_child(garage_coins_label)
	_add_garage_upgrade(panel,"MOTEUR","Vitesse maximale",150,"engine")
	_add_garage_upgrade(panel,"TURBO","Accélération",245,"turbo")
	_add_garage_upgrade(panel,"TENUE DE ROUTE","Virages plus précis",340,"handling")
	var paint_label = Label.new()
	paint_label.text = "PEINTURE DU KART"
	paint_label.rect_position = Vector2(70,410)
	paint_label.rect_size = Vector2(230,35)
	paint_label.add_color_override("font_color",Color(0.3,0.82,1.0))
	panel.add_child(paint_label)
	paint_select = OptionButton.new()
	paint_select.rect_position = Vector2(340,405)
	paint_select.rect_size = Vector2(445,42)
	paint_select.add_item("COULEUR DU PILOTE")
	var paint_names = ["BLEU ELECTRIQUE","ROUGE FLAMME","VERT NEON","VIOLET COSMIQUE","OR DORE","TURQUOISE","BLANC POLAIRE"]
	for paint_name in paint_names:
		paint_select.add_item(paint_name)
	paint_select.select(kart_paint_index + 1)
	paint_select.connect("item_selected",self,"_on_paint_selected")
	panel.add_child(paint_select)
	var note = Label.new()
	var kart_label = Label.new()
	kart_label.text = "MODELE DU KART"
	kart_label.rect_position = Vector2(70,465)
	kart_label.rect_size = Vector2(230,35)
	kart_label.add_color_override("font_color",Color(0.3,0.82,1.0))
	panel.add_child(kart_label)
	kart_body_select = OptionButton.new()
	kart_body_select.rect_position = Vector2(340,460)
	kart_body_select.rect_size = Vector2(445,42)
	for i in range(KART_NAMES.size()):
		var status = "  [POSSEDE]" if owned_kart_styles.has(i) else "  [%d PIECES]" % KART_PRICES[i]
		kart_body_select.add_item(KART_NAMES[i] + status)
	kart_body_select.select(clamp(kart_body_index,0,KART_NAMES.size()-1))
	pending_kart_index = kart_body_index
	kart_body_select.connect("item_selected",self,"_on_kart_body_selected")
	panel.add_child(kart_body_select)
	garage_kart_button = Button.new()
	garage_kart_button.text = "EQUIPE" if owned_kart_styles.has(kart_body_index) else "ACHETER - %d PIECES" % KART_PRICES[kart_body_index]
	garage_kart_button.rect_position = Vector2(340,510)
	garage_kart_button.rect_size = Vector2(445,42)
	garage_kart_button.connect("pressed",self,"_buy_or_select_kart")
	panel.add_child(garage_kart_button)
	var note = Label.new()
	note.text = "5 karts offerts. Les 25 autres se debloquent avec les pieces gagnees en course."
	note.rect_position = Vector2(50,560)
	note.rect_size = Vector2(766,30)
	note.align = Label.ALIGN_CENTER
	note.add_color_override("font_color",Color(0.72,0.82,1.0))
	panel.add_child(note)
	var back = Button.new()
	back.text = "RETOUR AU MENU"
	back.rect_position = Vector2(255,565)
	back.rect_size = Vector2(356,62)
	back.connect("pressed",self,"_close_garage")
	panel.add_child(back)
	_refresh_garage()

func _add_garage_upgrade(panel,title_text,description,y,kind):
	var label = Label.new()
	label.name = "label_" + kind
	label.rect_position = Vector2(70,y)
	label.rect_size = Vector2(420,72)
	label.add_color_override("font_color",Color(0.88,0.92,1.0))
	panel.add_child(label)
	var button = Button.new()
	button.name = "button_" + kind
	button.rect_position = Vector2(540,y+8)
	button.rect_size = Vector2(245,52)
	button.connect("pressed",self,"_buy_upgrade",[kind])
	panel.add_child(button)
	if kind == "engine":
		garage_engine_label = label
		garage_engine_button = button
	elif kind == "turbo":
		garage_turbo_label = label
		garage_turbo_button = button
	else:
		garage_handling_label = label
		garage_handling_button = button
	label.set_meta("title",title_text)
	label.set_meta("description",description)

func _refresh_garage():
	if garage_layer == null:
		return
	garage_coins_label.text = "PORTE-MONNAIE : %d PIECES" % wallet_coins
	var entries = [
		[garage_engine_label,garage_engine_button,engine_level,"engine"],
		[garage_turbo_label,garage_turbo_button,turbo_level,"turbo"],
		[garage_handling_label,garage_handling_button,handling_level,"handling"]
	]
	for entry in entries:
		var label = entry[0]
		var button = entry[1]
		var level = int(entry[2])
		var kind = entry[3]
		label.text = "%s  -  NIVEAU %d/%d\n%s" % [label.get_meta("title"),level,UPGRADE_MAX_LEVEL,label.get_meta("description")]
		if level >= UPGRADE_MAX_LEVEL:
			button.text = "NIVEAU MAX"
			button.disabled = true
		else:
			var cost = _upgrade_cost(level)
			button.text = "AMELIORER  -  %d" % cost
			button.disabled = wallet_coins < cost

func _buy_upgrade(kind):
	var level = engine_level if kind == "engine" else (turbo_level if kind == "turbo" else handling_level)
	if level >= UPGRADE_MAX_LEVEL:
		return
	var cost = _upgrade_cost(level)
	if wallet_coins < cost:
		return
	wallet_coins -= cost
	if kind == "engine":
		engine_level += 1
	elif kind == "turbo":
		turbo_level += 1
	else:
		handling_level += 1
	_save_progress()
	_refresh_garage()

func _on_paint_selected(index):
	kart_paint_index = index - 1
	_save_progress()

func _on_kart_body_selected(index):
	pending_kart_index = clamp(index,0,KART_NAMES.size()-1)
	if garage_kart_button:
		if owned_kart_styles.has(pending_kart_index):
			garage_kart_button.text = "EQUIPER CE KART"
			garage_kart_button.disabled = false
		else:
			garage_kart_button.text = "ACHETER - %d PIECES" % KART_PRICES[pending_kart_index]
			garage_kart_button.disabled = wallet_coins < KART_PRICES[pending_kart_index]

func _buy_or_select_kart():
	var selected = clamp(pending_kart_index,0,KART_NAMES.size()-1)
	if owned_kart_styles.has(selected):
		kart_body_index = selected
	else:
		var price = KART_PRICES[selected]
		if wallet_coins < price:
			return
		wallet_coins -= price
		owned_kart_styles.append(selected)
		kart_body_index = selected
		if kart_body_select:
			kart_body_select.set_item_text(selected,KART_NAMES[selected] + "  [POSSEDE]")
	_save_progress()
	if garage_kart_button:
		garage_kart_button.text = "KART EQUIPE : " + KART_NAMES[kart_body_index]
		garage_kart_button.disabled = false
	_refresh_garage()


func _open_outfit_shop():
	if menu_layer:
		menu_layer.queue_free()
		menu_layer = null
	outfit_layer = CanvasLayer.new()
	add_child(outfit_layer)
	var panel = Panel.new()
	panel.rect_position = Vector2(210,55)
	panel.rect_size = Vector2(900,610)
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.025,0.045,0.10,0.98)
	style.border_color = Color(0.72,0.25,1.0)
	style.set_border_width_all(3)
	style.set_corner_radius_all(18)
	panel.add_stylebox_override("panel",style)
	outfit_layer.add_child(panel)
	var title = Label.new()
	title.text = "BOUTIQUE DES TENUES"
	title.rect_position = Vector2(0,18)
	title.rect_size = Vector2(900,52)
	title.align = Label.ALIGN_CENTER
	title.add_color_override("font_color",Color(0.78,0.42,1.0))
	panel.add_child(title)
	var balance = Label.new()
	balance.name = "OutfitBalance"
	balance.text = "PORTE-MONNAIE : %d PIECES" % wallet_coins
	balance.rect_position = Vector2(80,78)
	balance.rect_size = Vector2(740,34)
	balance.align = Label.ALIGN_CENTER
	balance.add_color_override("font_color",Color(1.0,0.78,0.18))
	panel.add_child(balance)
	var pilot_label = Label.new()
	pilot_label.text = "CHOISIS TON PERSONNAGE"
	pilot_label.rect_position = Vector2(100,140)
	pilot_label.rect_size = Vector2(700,30)
	pilot_label.add_color_override("font_color",Color(0.3,0.82,1.0))
	panel.add_child(pilot_label)
	outfit_character_select = OptionButton.new()
	outfit_character_select.rect_position = Vector2(100,175)
	outfit_character_select.rect_size = Vector2(700,46)
	for character in CHARACTERS:
		outfit_character_select.add_item(character.name)
	outfit_character_select.select(clamp(pending_outfit_character,0,CHARACTERS.size()-1))
	outfit_character_select.connect("item_selected",self,"_on_outfit_character_selected")
	panel.add_child(outfit_character_select)
	var style_label = Label.new()
	style_label.text = "CHOISIS UNE TENUE"
	style_label.rect_position = Vector2(100,245)
	style_label.rect_size = Vector2(700,30)
	style_label.add_color_override("font_color",Color(0.3,0.82,1.0))
	panel.add_child(style_label)
	outfit_style_select = OptionButton.new()
	outfit_style_select.rect_position = Vector2(100,280)
	outfit_style_select.rect_size = Vector2(700,46)
	outfit_style_select.connect("item_selected",self,"_on_outfit_style_selected")
	panel.add_child(outfit_style_select)
	outfit_info_label = Label.new()
	outfit_info_label.rect_position = Vector2(90,350)
	outfit_info_label.rect_size = Vector2(720,90)
	outfit_info_label.align = Label.ALIGN_CENTER
	outfit_info_label.valign = Label.VALIGN_CENTER
	outfit_info_label.autowrap = true
	outfit_info_label.add_color_override("font_color",Color(0.82,0.88,1.0))
	panel.add_child(outfit_info_label)
	outfit_action_button = Button.new()
	outfit_action_button.rect_position = Vector2(245,455)
	outfit_action_button.rect_size = Vector2(410,54)
	outfit_action_button.connect("pressed",self,"_buy_or_equip_outfit")
	panel.add_child(outfit_action_button)
	var note = Label.new()
	note.text = "3 tenues alternatives par personnage • 90 tenues à collectionner • Achat avec les pièces gagnées en course"
	note.rect_position = Vector2(35,520)
	note.rect_size = Vector2(830,32)
	note.align = Label.ALIGN_CENTER
	note.add_color_override("font_color",Color(0.7,0.78,0.92))
	panel.add_child(note)
	var back = Button.new()
	back.text = "RETOUR AU MENU"
	back.rect_position = Vector2(300,560)
	back.rect_size = Vector2(300,40)
	back.connect("pressed",self,"_close_outfit_shop")
	panel.add_child(back)
	_refresh_outfit_shop()

func _on_outfit_character_selected(index):
	pending_outfit_character = clamp(index,0,CHARACTERS.size()-1)
	_refresh_outfit_shop()

func _on_outfit_style_selected(index):
	pending_outfit_style = clamp(index,0,OUTFIT_NAMES.size()-1)
	_refresh_outfit_shop()

func _refresh_outfit_shop():
	if outfit_layer == null:
		return
	pending_outfit_character = clamp(pending_outfit_character,0,CHARACTERS.size()-1)
	if outfit_character_select:
		outfit_character_select.select(pending_outfit_character)
	if outfit_style_select:
		outfit_style_select.clear()
		for i in range(OUTFIT_NAMES.size()):
			var status = "  [EQUIPEE]" if int(equipped_outfits[pending_outfit_character]) == i else ("  [POSSEDEE]" if bool(owned_outfits.get(str(pending_outfit_character) + "_" + str(i),i == 0)) else "  [%d PIECES]" % OUTFIT_PRICES[i])
			outfit_style_select.add_item(OUTFIT_NAMES[i] + status)
		outfit_style_select.select(clamp(pending_outfit_style,0,OUTFIT_NAMES.size()-1))
	var key = str(pending_outfit_character) + "_" + str(pending_outfit_style)
	var is_owned = bool(owned_outfits.get(key,pending_outfit_style == 0))
	var is_equipped = int(equipped_outfits[pending_outfit_character]) == pending_outfit_style
	outfit_info_label.text = "%s\n%s\nPrix : %d pieces\nPersonnage : %s" % [OUTFIT_NAMES[pending_outfit_style],OUTFIT_DESCRIPTIONS[pending_outfit_style],OUTFIT_PRICES[pending_outfit_style],CHARACTERS[pending_outfit_character].name]
	var balance = outfit_layer.get_node_or_null("Panel/OutfitBalance")
	if balance:
		balance.text = "PORTE-MONNAIE : %d PIECES" % wallet_coins
	if is_equipped:
		outfit_action_button.text = "TENUE DEJA EQUIPEE"
		outfit_action_button.disabled = true
	elif is_owned:
		outfit_action_button.text = "EQUIPER CETTE TENUE"
		outfit_action_button.disabled = false
	else:
		outfit_action_button.text = "ACHETER - %d PIECES" % OUTFIT_PRICES[pending_outfit_style]
		outfit_action_button.disabled = wallet_coins < OUTFIT_PRICES[pending_outfit_style]

func _buy_or_equip_outfit():
	pending_outfit_character = clamp(pending_outfit_character,0,CHARACTERS.size()-1)
	pending_outfit_style = clamp(pending_outfit_style,0,OUTFIT_NAMES.size()-1)
	var key = str(pending_outfit_character) + "_" + str(pending_outfit_style)
	if not bool(owned_outfits.get(key,pending_outfit_style == 0)):
		var price = OUTFIT_PRICES[pending_outfit_style]
		if wallet_coins < price:
			_refresh_outfit_shop()
			return
		wallet_coins -= price
		owned_outfits[key] = true
	equipped_outfits[pending_outfit_character] = pending_outfit_style
	_save_progress()
	_refresh_outfit_shop()

func _close_outfit_shop():
	if outfit_layer:
		outfit_layer.queue_free()
		outfit_layer = null
	_show_menu()

func _open_item_shop():
	if menu_layer:
		menu_layer.queue_free()
		menu_layer = null
	shop_layer = CanvasLayer.new()
	add_child(shop_layer)
	var panel = Panel.new()
	panel.rect_position = Vector2(183,55)
	panel.rect_size = Vector2(1000,650)
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.025,0.045,0.10,0.98)
	style.border_color = Color(0.85,0.35,1.0)
	style.set_border_width_all(3)
	style.set_corner_radius_all(18)
	panel.add_stylebox_override("panel",style)
	shop_layer.add_child(panel)
	var title = Label.new()
	title.text = "BOUTIQUE CHANO - OBJETS SPECIAUX"
	title.rect_position = Vector2(0,18)
	title.rect_size = Vector2(1000,52)
	title.align = Label.ALIGN_CENTER
	title.add_color_override("font_color",Color(0.85,0.45,1.0))
	panel.add_child(title)
	shop_coin_label = Label.new()
	shop_coin_label.rect_position = Vector2(70,75)
	shop_coin_label.rect_size = Vector2(860,32)
	shop_coin_label.align = Label.ALIGN_CENTER
	shop_coin_label.add_color_override("font_color",Color(1.0,0.78,0.18))
	panel.add_child(shop_coin_label)
	shop_item_labels.clear()
	shop_item_buttons.clear()
	for item_id in range(6,11):
		var y = 125 + (item_id-6)*78
		var label = Label.new()
		label.rect_position = Vector2(55,y)
		label.rect_size = Vector2(650,64)
		label.add_color_override("font_color",Color(0.9,0.93,1.0))
		panel.add_child(label)
		var button = Button.new()
		button.rect_position = Vector2(735,y+5)
		button.rect_size = Vector2(205,48)
		button.connect("pressed",self,"_buy_shop_item",[item_id])
		panel.add_child(button)
		shop_item_labels.append(label)
		shop_item_buttons.append(button)
	var back = Button.new()
	back.text = "RETOUR AU MENU"
	back.rect_position = Vector2(325,535)
	back.rect_size = Vector2(350,62)
	back.connect("pressed",self,"_close_item_shop")
	panel.add_child(back)
	_refresh_item_shop()

func _refresh_item_shop():
	if shop_layer == null:
		return
	shop_coin_label.text = "PORTE-MONNAIE : %d PIECES" % wallet_coins
	for index in range(5):
		var item_id = index + 6
		shop_item_labels[index].text = "%s\n%s  |  EN STOCK : %d" % [SHOP_ITEM_NAMES[item_id],SHOP_ITEM_DESCRIPTIONS[item_id],item_inventory[item_id]]
		shop_item_buttons[index].text = "ACHETER - %d" % SHOP_ITEM_COSTS[item_id]
		shop_item_buttons[index].disabled = wallet_coins < SHOP_ITEM_COSTS[item_id]

func _buy_shop_item(item_id):
	if item_id < 6 or item_id > 10:
		return
	var cost = SHOP_ITEM_COSTS[item_id]
	if wallet_coins < cost:
		return
	wallet_coins -= cost
	item_inventory[item_id] += 1
	_save_progress()
	_refresh_item_shop()

func _close_item_shop():
	if shop_layer:
		shop_layer.queue_free()
		shop_layer = null
	_show_menu()

func _close_garage():
	if garage_layer:
		garage_layer.queue_free()
		garage_layer = null
	_show_menu()

func _kart_max_speed():
	return SPEED_MAX + float(engine_level) * 2.0

func _kart_acceleration():
	return ACCELERATION + float(turbo_level) * 2.5

func _kart_turn_rate():
	return TURN_RATE + float(handling_level) * 0.12

func _start_race():
	if menu_layer:
		menu_layer.queue_free()
		menu_layer = null
	race_started = true
	if race_format == 1:
		cup_active = true
		if not cup_continuing:
			cup_race_index = 0
			cup_points_p1 = 0
			cup_points_p2 = 0
			_reset_cup_ai_points()
		cup_continuing = false
	else:
		cup_active = false
		cup_race_index = 0
		cup_points_p1 = 0
		cup_points_p2 = 0
		_reset_cup_ai_points()
	race_countdown = 3.5
	race_reward_awarded = false
	player1_finished = false
	player2_finished = false
	player1_finish_time = 0.0
	player2_finish_time = 0.0
	race_time = 0.0
	event_timer = 0.0
	event_remaining = 0.0
	event_active = false
	if is_instance_valid(event_mesh):
		event_mesh.queue_free()
	event_mesh = null
	shortcut_cooldown1 = 0.0
	shortcut_cooldown2 = 0.0
	boost_timer = 0.0
	collected_items = 0
	collected_coins = 0
	collision_cooldown1 = 0.0
	collision_cooldown2 = 0.0
	hazard_cooldown1 = 0.0
	hazard_cooldown2 = 0.0
	held_item = 0
	held_item2 = 0
	drift_charge = 0.0
	drift_charge2 = 0.0
	drift_boost_timer = 0.0
	drift_boost_timer2 = 0.0
	drift_boost_power1 = 1.35
	drift_boost_power2 = 1.35
	shield_timer = 0.0
	shield_timer2 = 0.0
	ai_slow_timer = 0.0
	lap = 1
	lap2 = 1
	speed = 0.0
	speed2 = 0.0
	finish_player = 1
	_build_track()
	_build_player()
	if game_mode == 2:
		_build_player2()
	_build_ai()
	_build_race_hud()
	countdown_label = Label.new()
	countdown_label.rect_position = Vector2(430,250)
	countdown_label.rect_size = Vector2(500,150)
	countdown_label.align = Label.ALIGN_CENTER
	countdown_label.add_color_override("font_color",Color(1.0,0.82,0.18))
	countdown_label.text = "3"
	race_layer.add_child(countdown_label)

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
	_build_track_route(road,accent)
	_add_shortcuts(track.road,track.accent)
	_add_scenery(track.prop,track.accent)
	_add_track_landmarks(track.prop,track.accent)
	_add_race_features(track.accent)

func _track_points():
	# Chaque circuit possède son propre tracé fermé, pas seulement une palette différente.
	match selected_track:
		0:
			return [Vector3(-32,0,-30),Vector3(20,0,-34),Vector3(43,0,-18),Vector3(39,0,22),Vector3(12,0,34),Vector3(-30,0,29),Vector3(-44,0,5)]
		1:
			return [Vector3(-38,0,-30),Vector3(0,0,-30),Vector3(38,0,-30),Vector3(38,0,-8),Vector3(12,0,-8),Vector3(12,0,12),Vector3(38,0,12),Vector3(38,0,32),Vector3(-38,0,32)]
		2:
			return [Vector3(-38,0,-30),Vector3(5,0,-30),Vector3(40,0,-8),Vector3(22,0,2),Vector3(40,0,28),Vector3(-8,0,30),Vector3(-42,0,8)]
		3:
			return [Vector3(-38,0,-28),Vector3(-12,0,-36),Vector3(20,0,-28),Vector3(40,0,-8),Vector3(25,0,12),Vector3(38,0,30),Vector3(0,0,36),Vector3(-40,0,18)]
		4:
			return [Vector3(-38,0,-30),Vector3(20,0,-34),Vector3(42,0,-12),Vector3(25,0,4),Vector3(42,0,27),Vector3(-18,0,34),Vector3(-42,0,10)]
		5:
			return [Vector3(-40,0,-30),Vector3(35,0,-30),Vector3(42,0,-5),Vector3(10,0,-5),Vector3(10,0,24),Vector3(40,0,30),Vector3(-40,0,30)]
		6:
			return [Vector3(-38,0,-30),Vector3(-5,0,-35),Vector3(35,0,-25),Vector3(40,0,0),Vector3(5,0,5),Vector3(-35,0,28),Vector3(10,0,35)]
		7:
			return [Vector3(-40,0,-28),Vector3(30,0,-32),Vector3(42,0,-5),Vector3(20,0,8),Vector3(42,0,30),Vector3(-25,0,30),Vector3(-42,0,5)]
		8:
			return [Vector3(-40,0,-30),Vector3(-5,0,-35),Vector3(38,0,-22),Vector3(20,0,0),Vector3(40,0,28),Vector3(-8,0,35),Vector3(-42,0,10)]
		9:
			return [Vector3(-38,0,-30),Vector3(38,0,-30),Vector3(38,0,0),Vector3(10,0,0),Vector3(10,0,30),Vector3(-38,0,30),Vector3(-38,0,0)]
		10:
			return [Vector3(-40,0,-28),Vector3(0,0,-35),Vector3(40,0,-22),Vector3(25,0,0),Vector3(40,0,28),Vector3(-5,0,34),Vector3(-42,0,12)]
		11:
			return [Vector3(-38,0,-28),Vector3(25,0,-34),Vector3(42,0,-5),Vector3(15,0,8),Vector3(38,0,30),Vector3(-22,0,34),Vector3(-42,0,4)]
		12:
			return [Vector3(-40,0,-30),Vector3(-12,0,-34),Vector3(8,0,-18),Vector3(38,0,-28),Vector3(42,0,8),Vector3(12,0,28),Vector3(-18,0,12),Vector3(-42,0,30)]
		13:
			return [Vector3(-40,0,-30),Vector3(0,0,-36),Vector3(40,0,-26),Vector3(30,0,-4),Vector3(5,0,-2),Vector3(5,0,22),Vector3(40,0,30),Vector3(-35,0,32)]
		14:
			return [Vector3(-40,0,-28),Vector3(-10,0,-36),Vector3(25,0,-28),Vector3(42,0,-5),Vector3(18,0,8),Vector3(40,0,30),Vector3(-5,0,34),Vector3(-42,0,8)]
		15:
			return [Vector3(-40,0,-30),Vector3(18,0,-34),Vector3(42,0,-10),Vector3(18,0,0),Vector3(42,0,26),Vector3(-8,0,34),Vector3(-42,0,12)]
		16:
			return [Vector3(-40,0,-28),Vector3(-5,0,-35),Vector3(35,0,-28),Vector3(42,0,0),Vector3(10,0,5),Vector3(35,0,30),Vector3(-10,0,35),Vector3(-42,0,8)]
		17:
			return [Vector3(-40,0,-30),Vector3(5,0,-35),Vector3(40,0,-20),Vector3(20,0,0),Vector3(42,0,28),Vector3(-5,0,34),Vector3(-42,0,12)]
		18:
			return [Vector3(-40,0,-30),Vector3(-5,0,-36),Vector3(35,0,-28),Vector3(42,0,-5),Vector3(20,0,12),Vector3(40,0,32),Vector3(-12,0,34),Vector3(-42,0,8)]
		19:
			return [Vector3(-42,0,-28),Vector3(18,0,-35),Vector3(42,0,-12),Vector3(15,0,2),Vector3(40,0,30),Vector3(-10,0,35),Vector3(-42,0,10)]
		20:
			return [Vector3(-40,0,-30),Vector3(0,0,-36),Vector3(38,0,-24),Vector3(24,0,-2),Vector3(42,0,24),Vector3(0,0,35),Vector3(-42,0,12)]
		21:
			return [Vector3(-42,0,-30),Vector3(-8,0,-35),Vector3(32,0,-30),Vector3(42,0,-4),Vector3(18,0,10),Vector3(40,0,32),Vector3(-18,0,34),Vector3(-42,0,6)]
		22:
			return [Vector3(-40,0,-32),Vector3(30,0,-32),Vector3(42,0,-8),Vector3(5,0,0),Vector3(-30,0,10),Vector3(-40,0,32),Vector3(28,0,34),Vector3(42,0,15)]
		23:
			return [Vector3(-42,0,-28),Vector3(0,0,-36),Vector3(42,0,-22),Vector3(30,0,4),Vector3(5,0,30),Vector3(-35,0,34),Vector3(-42,0,4)]
		24:
			return [Vector3(-40,0,-30),Vector3(20,0,-35),Vector3(42,0,-10),Vector3(12,0,0),Vector3(42,0,28),Vector3(-5,0,35),Vector3(-42,0,12)]
		25:
			return [Vector3(-42,0,-30),Vector3(10,0,-36),Vector3(40,0,-18),Vector3(20,0,0),Vector3(42,0,30),Vector3(-15,0,35),Vector3(-42,0,10)]
		26:
			return [Vector3(-40,0,-32),Vector3(32,0,-34),Vector3(42,0,-8),Vector3(12,0,5),Vector3(38,0,32),Vector3(-20,0,34),Vector3(-42,0,4)]
		27:
			return [Vector3(-42,0,-30),Vector3(-5,0,-36),Vector3(35,0,-30),Vector3(42,0,-4),Vector3(10,0,8),Vector3(40,0,32),Vector3(-8,0,35),Vector3(-42,0,10)]
		28:
			return [Vector3(-40,0,-30),Vector3(25,0,-36),Vector3(42,0,-10),Vector3(18,0,4),Vector3(42,0,30),Vector3(-18,0,34),Vector3(-42,0,8)]
		29:
			return [Vector3(-42,0,-30),Vector3(0,0,-36),Vector3(40,0,-25),Vector3(25,0,0),Vector3(42,0,28),Vector3(-5,0,35),Vector3(-42,0,12)]
		_:
			return [Vector3(-38,0,-28),Vector3(25,0,-34),Vector3(42,0,-5),Vector3(15,0,8),Vector3(38,0,30),Vector3(-22,0,34),Vector3(-42,0,4)]

func _build_track_route(road,accent):
	var points = _track_points()
	for i in range(points.size()):
		var a = points[i]
		var b = points[(i+1) % points.size()]
		var delta = b - a
		var segment = MeshInstance.new()
		var mesh = CubeMesh.new()
		mesh.size = Vector3(ROAD_WIDTH,0.25,delta.length()+ROAD_WIDTH*0.35)
		segment.mesh = mesh
		segment.translation = (a+b)*0.5 + Vector3(0,-0.02,0)
		segment.rotation.y = atan2(delta.x,delta.z)
		segment.material_override = road
		add_child(segment)
	# Bordures bicolores et pointillés centraux pour mieux lire la piste à distance.
	var curb_material = _material(accent.albedo_color.lightened(0.12))
	var dark_curb_material = _material(Color(0.92,0.94,1.0))
	for i in range(points.size()):
		var a = points[i]
		var b = points[(i+1)%points.size()]
		var delta = b-a
		var segment_length = delta.length()
		var yaw = atan2(delta.x,delta.z)
		var side = Vector3(cos(yaw),0,-sin(yaw))
		for edge in [-1,1]:
			var curb = MeshInstance.new()
			var curb_mesh = CubeMesh.new()
			curb_mesh.size = Vector3(0.62,0.16,segment_length+0.25)
			curb.mesh = curb_mesh
			curb.translation = (a+b)*0.5 + side*float(edge)*(ROAD_WIDTH*0.5-0.05) + Vector3(0,0.16,0)
			curb.rotation.y = yaw
			curb.material_override = curb_material if i%2==0 else dark_curb_material
			add_child(curb)
		var dash_count = int(segment_length/8.0)
		for dash_index in range(dash_count):
			var dash = MeshInstance.new()
			var dash_mesh = CubeMesh.new()
			dash_mesh.size = Vector3(0.16,0.035,2.2)
			dash.mesh = dash_mesh
			dash.translation = a.linear_interpolate(b,(float(dash_index)+0.5)/float(max(1,dash_count))) + Vector3(0,0.15,0)
			dash.rotation.y = yaw
			dash.material_override = dark_curb_material
			add_child(dash)
	var start = points[0]
	var direction = points[1] - start
	var line = MeshInstance.new()
	var line_mesh = CubeMesh.new()
	line_mesh.size = Vector3(ROAD_WIDTH-0.6,0.12,0.55)
	line.mesh = line_mesh
	line.translation = start + Vector3(0,0.15,0)
	line.rotation.y = atan2(direction.x,direction.z)
	line.material_override = _material(Color(1,1,1))
	add_child(line)

func _add_shortcuts(road_color,accent_color):
	# Les raccourcis secrets sont signalés par des bornes discrètes et donnent un mini-turbo.
	shortcut_positions.clear()
	if not (selected_track in [2,5,8,11,18,20,24,27]):
		return
	var route = _track_points()
	var road = _material(road_color.lightened(0.08))
	var marker = _material(accent_color.lightened(0.25))
	for start_index in [1,4]:
		var a = route[start_index % route.size()]
		var b = route[(start_index+2) % route.size()]
		var delta = b-a
		var shortcut = MeshInstance.new()
		var mesh = CubeMesh.new()
		mesh.size = Vector3(ROAD_WIDTH*0.58,0.27,delta.length()+2.0)
		shortcut.mesh = mesh
		shortcut.translation = (a+b)*0.5 + Vector3(0,0.02,0)
		shortcut.rotation.y = atan2(delta.x,delta.z)
		shortcut.material_override = road
		add_child(shortcut)
		var shortcut_midpoint = (a+b)*0.5
		shortcut_positions.append(shortcut_midpoint)
		for endpoint in [a,b]:
			_add_box(endpoint+Vector3(0,1.2,0),Vector3(0.55,2.4,0.55),marker)

func _add_race_features(accent_color):
	var route = _track_points()
	turbo_positions.clear()
	ramp_positions.clear()
	track_hazard_positions.clear()
	var turbo_material = _material(accent_color.lightened(0.25))
	for index in [1,4]:
		var a = route[index % route.size()]
		var b = route[(index+1) % route.size()]
		var middle = a.linear_interpolate(b,0.5)
		var direction = b-a
		var yaw = atan2(direction.x,direction.z)
		var strip = MeshInstance.new()
		var strip_mesh = CubeMesh.new()
		strip_mesh.size = Vector3(7,0.16,ROAD_WIDTH-1.0)
		strip.mesh = strip_mesh
		strip.translation = middle + Vector3(0,0.22,0)
		strip.rotation.y = yaw
		strip.material_override = turbo_material
		add_child(strip)
		turbo_positions.append(middle)
		var ramp = MeshInstance.new()
		var ramp_mesh = CubeMesh.new()
		ramp_mesh.size = Vector3(6,0.5,4)
		ramp.mesh = ramp_mesh
		var ramp_position = a.linear_interpolate(b,0.72)
		ramp.translation = ramp_position + Vector3(0,0.30,0)
		ramp_positions.append(ramp_position)
		ramp.rotation.y = yaw
		ramp.rotation.x = -0.12
		ramp.material_override = _material(accent_color.darkened(0.2))
		add_child(ramp)
	bonus_items.clear()
	coin_items.clear()
	if selected_track in [12,13,14,15,16,17,23,24,25,29]:
		for hazard_index in [2,5]:
			var hazard_position = route[hazard_index % route.size()]
			track_hazard_positions.append(hazard_position)
			var hazard_mesh = MeshInstance.new()
			var hazard_shape = CylinderMesh.new()
			hazard_shape.top_radius = 2.1
			hazard_shape.bottom_radius = 2.1
			hazard_shape.height = 0.18
			hazard_mesh.mesh = hazard_shape
			hazard_mesh.translation = hazard_position + Vector3(0,0.24,0)
			hazard_mesh.material_override = _material(accent_color.lightened(0.35))
			add_child(hazard_mesh)
	for index in range(1,route.size(),2):
		var pos = route[index] + Vector3(0,1.25,0)
		var item = MeshInstance.new()
		var crystal = PrismMesh.new()
		crystal.size = Vector3(1.5,2.0,1.5)
		item.mesh = crystal
		item.translation = pos
		item.material_override = _material(accent_color.lightened(0.35))
		add_child(item)
		bonus_items.append(item)
	for index in range(route.size()):
		var coin = MeshInstance.new()
		var coin_mesh = CylinderMesh.new()
		coin_mesh.top_radius = 0.48
		coin_mesh.bottom_radius = 0.48
		coin_mesh.height = 0.16
		coin.mesh = coin_mesh
		coin.rotation_degrees.x = 90
		coin.translation = route[index].linear_interpolate(route[(index+1) % route.size()],0.52) + Vector3(0,1.05,0)
		coin.material_override = _material(Color(1.0,0.72,0.12))
		add_child(coin)
		coin_items.append(coin)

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

func _add_track_landmarks(kind,accent_color):
	# Silhouettes simples pour donner une identite visuelle a chaque environnement.
	for side in [-1,1]:
		for n in range(5):
			var x = side * (TRACK_HALF_X + 13.0 + float(n % 2) * 3.0)
			var z = -TRACK_HALF_Z + 12.0 + float(n) * 11.0
			if kind == 0:
				_add_palm(Vector3(x,0,z),accent_color)
			elif kind == 1:
				_add_box(Vector3(x,7,z),Vector3(5,14,5),_material(accent_color.darkened(0.35)))
				_add_box(Vector3(x,14.2,z-2.6),Vector3(3,1,0.2),_material(accent_color))
			elif kind == 2:
				_add_mountain(Vector3(x,0,z),accent_color,6.0 + float(n % 3) * 2.0)
			elif kind == 3:
				_add_tree(Vector3(x,0,z),accent_color)
			elif kind == 4:
				_add_mountain(Vector3(x,0,z),accent_color,8.0 + float(n % 2) * 3.0)
			elif kind == 5:
				_add_cactus(Vector3(x,0,z),accent_color)
			elif kind == 6:
				_add_box(Vector3(x,2.5,z),Vector3(5,5,5),_material(accent_color.darkened(0.15)))
				_add_box(Vector3(x+3.5,5.5,z-2),Vector3(3,11,3),_material(accent_color.lightened(0.18)))
			elif kind == 7:
				_add_box(Vector3(x,8,z),Vector3(5,16,5),_material(accent_color.darkened(0.25)))
				_add_box(Vector3(x,16.4,z),Vector3(7,0.7,7),_material(accent_color))
				_add_box(Vector3(x,0.8,z),Vector3(3,1.6,3),_material(accent_color.lightened(0.25)))
			elif kind == 8:
				var stem = MeshInstance.new()
				var stem_mesh = CylinderMesh.new()
				stem_mesh.top_radius = 0.9
				stem_mesh.bottom_radius = 1.25
				stem_mesh.height = 6.0
				stem.mesh = stem_mesh
				stem.translation = Vector3(x,3,z)
				stem.material_override = _material(Color(0.88,0.78,0.58))
				add_child(stem)
				var cap = MeshInstance.new()
				var cap_mesh = SphereMesh.new()
				cap_mesh.radius = 4.2
				cap_mesh.height = 3.0
				cap.mesh = cap_mesh
				cap.translation = Vector3(x,6.8,z)
				cap.material_override = _material(accent_color)
				add_child(cap)
			elif kind == 9:
				var clock = MeshInstance.new()
				var clock_mesh = CylinderMesh.new()
				clock_mesh.top_radius = 4.0
				clock_mesh.bottom_radius = 4.0
				clock_mesh.height = 0.8
				clock.mesh = clock_mesh
				clock.translation = Vector3(x,7,z)
				clock.rotation_degrees.x = 90
				clock.material_override = _material(accent_color.darkened(0.25))
				add_child(clock)
				_add_box(Vector3(x,7,z-2.0),Vector3(0.35,0.35,3.4),_material(Color(1.0,0.9,0.55)))
			elif kind == 10:
				for bubble_index in range(3):
					var bubble = MeshInstance.new()
					var bubble_mesh = SphereMesh.new()
					bubble_mesh.radius = 2.2 + float(bubble_index)*0.8
					bubble_mesh.height = bubble_mesh.radius*2.0
					bubble.mesh = bubble_mesh
					bubble.translation = Vector3(x+float(bubble_index)*2.5,3.0+float(bubble_index)*2.0,z)
					bubble.material_override = _material(accent_color.lightened(float(bubble_index)*0.08))
					add_child(bubble)
			elif kind == 11:
				for panel_index in range(3):
					_add_box(Vector3(x+float(panel_index)*2.0,3.0,z),Vector3(0.35,6.0,4.5),_material(accent_color.lightened(float(panel_index)*0.12)))

func _add_palm(pos,color):
	var trunk = MeshInstance.new()
	var trunk_mesh = CylinderMesh.new()
	trunk_mesh.top_radius = 0.22
	trunk_mesh.bottom_radius = 0.42
	trunk_mesh.height = 5.0
	trunk.mesh = trunk_mesh
	trunk.translation = pos + Vector3(0,2.5,0)
	trunk.material_override = _material(Color(0.38,0.22,0.10))
	add_child(trunk)
	for a in range(5):
		var leaf = MeshInstance.new()
		var leaf_mesh = CubeMesh.new()
		leaf_mesh.size = Vector3(0.45,0.18,3.8)
		leaf.mesh = leaf_mesh
		leaf.translation = pos + Vector3(0,5.0,0)
		leaf.rotation.y = float(a) * PI * 0.4
		leaf.material_override = _material(Color(0.08,0.48,0.18))
		add_child(leaf)

func _add_tree(pos,color):
	var trunk = MeshInstance.new()
	var trunk_mesh = CylinderMesh.new()
	trunk_mesh.top_radius = 0.3
	trunk_mesh.bottom_radius = 0.45
	trunk_mesh.height = 3.0
	trunk.mesh = trunk_mesh
	trunk.translation = pos + Vector3(0,1.5,0)
	trunk.material_override = _material(Color(0.25,0.15,0.08))
	add_child(trunk)
	var crown = MeshInstance.new()
	var crown_mesh = SphereMesh.new()
	crown_mesh.radius = 2.4
	crown_mesh.height = 4.8
	crown.mesh = crown_mesh
	crown.translation = pos + Vector3(0,4.0,0)
	crown.material_override = _material(color)
	add_child(crown)

func _add_mountain(pos,color,height):
	var peak = MeshInstance.new()
	var mesh = PrismMesh.new()
	mesh.size = Vector3(9,height,9)
	peak.mesh = mesh
	peak.translation = pos + Vector3(0,height*0.5,0)
	peak.material_override = _material(color.darkened(0.25))
	add_child(peak)

func _add_cactus(pos,color):
	var stem = MeshInstance.new()
	var mesh = CylinderMesh.new()
	mesh.top_radius = 0.42
	mesh.bottom_radius = 0.5
	mesh.height = 3.6
	stem.mesh = mesh
	stem.translation = pos + Vector3(0,1.8,0)
	stem.material_override = _material(Color(0.12,0.42,0.18))
	add_child(stem)
	var arm = MeshInstance.new()
	var arm_mesh = CubeMesh.new()
	arm_mesh.size = Vector3(1.8,0.35,0.35)
	arm.mesh = arm_mesh
	arm.translation = pos + Vector3(0.9,1.9,0)
	arm.material_override = _material(Color(0.12,0.42,0.18))
	add_child(arm)

func _build_player():
	kart = KinematicBody.new()
	var route = _track_points()
	var start = route[0]
	var direction = route[1] - start
	kart.translation = start + Vector3(0,0.65,0)
	kart.rotation.y = atan2(-direction.x,-direction.z)
	add_child(kart)
	var player_color = CHARACTERS[selected_character].color
	if kart_paint_index >= 0 and kart_paint_index < KART_PAINTS.size():
		player_color = KART_PAINTS[kart_paint_index]
	_make_kart_model(kart,player_color,kart_body_index,selected_character)
	_add_upgrade_visuals(kart)
	var collision = CollisionShape.new()
	var shape = BoxShape.new()
	shape.extents = Vector3(0.95,0.55,1.35)
	collision.shape = shape
	kart.add_child(collision)
	camera = Camera.new()
	camera.translation = Vector3(0,7,11)
	camera.rotation_degrees = Vector3(-24,0,0)
	camera.current = true
	kart.add_child(camera)
	last_player_z = kart.translation.z
	lap_gate_armed = false
	kart_vertical_speed = 0.0
	web_jump_previous = false

func _build_player2():
	kart2 = KinematicBody.new()
	var route = _track_points()
	var start = route[0]
	var direction = route[1] - start
	var side = Vector3(direction.z,0,-direction.x).normalized()
	kart2.translation = start + side * 3.0 + Vector3(0,0.65,0)
	kart2.rotation.y = atan2(-direction.x,-direction.z)
	add_child(kart2)
	var player2_color = CHARACTERS[selected_character2].color
	if kart_paint_index >= 0 and kart_paint_index < KART_PAINTS.size():
		player2_color = KART_PAINTS[kart_paint_index]
	_make_kart_model(kart2,player2_color,kart_body_index,selected_character2)
	_add_upgrade_visuals(kart2)
	var collision2 = CollisionShape.new()
	var shape2 = BoxShape.new()
	shape2.extents = Vector3(0.95,0.55,1.35)
	collision2.shape = shape2
	kart2.add_child(collision2)
	lap2_gate_armed = false
	kart2_vertical_speed = 0.0
	kart2_jump_previous = false

func _ai_racer_count():
	# 8 concurrents au total : 1 joueur + 7 IA, ou 2 joueurs + 6 IA.
	return 6 if game_mode == 2 else 7

func _reset_cup_ai_points():
	cup_ai_points.clear()
	for i in range(_ai_racer_count()):
		cup_ai_points.append(0)

func _build_ai():
	ai_karts.clear()
	var colors = [Color(1.0,0.22,0.08),Color(0.72,0.18,0.95),Color(0.18,0.82,0.28),Color(1.0,0.72,0.12),Color(0.12,0.78,0.92),Color(0.95,0.32,0.58),Color(0.68,0.82,0.25)]
	var route = _track_points()
	for i in range(_ai_racer_count()):
		var bot = Spatial.new()
		add_child(bot)
		_make_kart_model(bot,colors[i % colors.size()],(i+1)%KART_NAMES.size(),(selected_character+i+1)%CHARACTERS.size())
		var grid_progress = 1.0+float(i)*0.62
		bot.set_meta("phase",grid_progress)
		bot.set_meta("total_progress",grid_progress)
		var difficulty_scale = [0.82,1.0,1.16][ai_difficulty]
		# Chaque rival possède un tempérament de conduite distinct.
		var personality_speed = [1.02,0.98,1.04,0.96,1.06,1.0,0.94][i]
		var personality_lane = [0.75,1.45,1.05,1.7,0.9,1.3,0.6][i]
		var personality_frequency = [1.25,1.8,2.25,1.55,2.5,1.05,2.0][i]
		bot.set_meta("speed",(0.42 + float(i)*0.045)*difficulty_scale*personality_speed)
		bot.set_meta("personality_lane",personality_lane)
		bot.set_meta("personality_frequency",personality_frequency)
		bot.set_meta("boost_remaining",0.0)
		bot.set_meta("boost_cooldown",8.0 + float(i)*3.0)
		bot.set_meta("route_points",route)
		ai_karts.append(bot)

func _make_kart_model(parent,color,body_style = 0,pilot_index = 0):
	# Petit pilote stylise, construit avec des primitives legeres.
	var driver_body = MeshInstance.new()
	var driver_mesh = SphereMesh.new()
	driver_mesh.radius = 0.38
	driver_mesh.height = 0.76
	driver_body.mesh = driver_mesh
	driver_body.translation = Vector3(0,0.63,0.12)
	driver_body.material_override = _material(color.darkened(0.22))
	parent.add_child(driver_body)
	var outfit_index = 0
	if pilot_index >= 0 and pilot_index < equipped_outfits.size():
		outfit_index = int(equipped_outfits[pilot_index])
	var helmet = MeshInstance.new()
	var helmet_mesh = SphereMesh.new()
	helmet_mesh.radius = 0.34
	helmet_mesh.height = 0.58
	helmet.mesh = helmet_mesh
	helmet.translation = Vector3(0,1.15,-0.05)
	helmet.material_override = _material(color.lightened(0.18))
	parent.add_child(helmet)
	# Les tenues ajoutent une veste, des epaulieres et des details visibles sur le pilote.
	if outfit_index > 0:
		var outfit_color = color.lightened(0.30) if outfit_index == 1 else (color.darkened(0.38) if outfit_index == 2 else Color(0.96,0.70,0.16))
		var jacket = MeshInstance.new()
		var jacket_mesh = CubeMesh.new()
		jacket_mesh.size = Vector3(0.48,0.43,0.31) if outfit_index == 1 else Vector3(0.55,0.48,0.34)
		jacket.mesh = jacket_mesh
		jacket.translation = Vector3(0,0.67,-0.12)
		jacket.material_override = _material(outfit_color)
		parent.add_child(jacket)
		for side in [-1,1]:
			var shoulder = MeshInstance.new()
			var shoulder_mesh = SphereMesh.new()
			shoulder_mesh.radius = 0.17 if outfit_index == 3 else 0.13
			shoulder_mesh.height = 0.18
			shoulder.mesh = shoulder_mesh
			shoulder.translation = Vector3(float(side)*0.32,0.83,0.04)
			shoulder.material_override = _material(outfit_color.lightened(0.18))
			parent.add_child(shoulder)
		var chest_band = MeshInstance.new()
		var band_mesh = CubeMesh.new()
		band_mesh.size = Vector3(0.50,0.09,0.36)
		chest_band.mesh = band_mesh
		chest_band.translation = Vector3(0,0.60,-0.30)
		chest_band.material_override = _material(Color(0.035,0.055,0.10) if outfit_index == 2 else color.lightened(0.52))
		parent.add_child(chest_band)
		if outfit_index == 1:
			var racing_stripe = MeshInstance.new()
			var stripe_mesh = CubeMesh.new()
			stripe_mesh.size = Vector3(0.09,0.34,0.045)
			racing_stripe.mesh = stripe_mesh
			racing_stripe.translation = Vector3(0,0.69,-0.365)
			racing_stripe.material_override = _material(Color(0.92,0.98,1.0))
			parent.add_child(racing_stripe)
		elif outfit_index == 2:
			var scarf = MeshInstance.new()
			var scarf_mesh = CubeMesh.new()
			scarf_mesh.size = Vector3(0.58,0.13,0.40)
			scarf.mesh = scarf_mesh
			scarf.translation = Vector3(0,0.91,0.05)
			scarf.material_override = _material(color.lightened(0.48))
			parent.add_child(scarf)
			var backpack = MeshInstance.new()
			var pack_mesh = CubeMesh.new()
			pack_mesh.size = Vector3(0.34,0.34,0.22)
			backpack.mesh = pack_mesh
			backpack.translation = Vector3(0,0.67,0.36)
			backpack.material_override = _material(color.darkened(0.48))
			parent.add_child(backpack)
		else:
			var champion_plate = MeshInstance.new()
			var plate_mesh = CubeMesh.new()
			plate_mesh.size = Vector3(0.58,0.32,0.10)
			champion_plate.mesh = plate_mesh
			champion_plate.translation = Vector3(0,0.68,-0.39)
			champion_plate.material_override = _material(Color(0.98,0.72,0.16))
			parent.add_child(champion_plate)
			var champion_badge = MeshInstance.new()
			var badge_mesh = SphereMesh.new()
			badge_mesh.radius = 0.095
			badge_mesh.height = 0.12
			champion_badge.mesh = badge_mesh
			champion_badge.translation = Vector3(0,0.70,-0.46)
			champion_badge.material_override = _material(Color(0.98,0.95,0.72))
			parent.add_child(champion_badge)
	# Chaque pilote reçoit une crête de casque et des protections latérales distinctes.
	var helmet_accent = _material(color.lightened(0.38))
	var crest = MeshInstance.new()
	var crest_mesh = CubeMesh.new()
	crest_mesh.size = Vector3(0.12,0.16 + float(int(pilot_index)%4)*0.07,0.48)
	crest.mesh = crest_mesh
	crest.translation = Vector3(0,1.48,-0.02)
	crest.material_override = helmet_accent
	parent.add_child(crest)
	for side in [-1,1]:
		var ear_guard = MeshInstance.new()
		var ear_mesh = SphereMesh.new()
		ear_mesh.radius = 0.13 + float(int(pilot_index)%3)*0.025
		ear_mesh.height = 0.22
		ear_guard.mesh = ear_mesh
		ear_guard.translation = Vector3(float(side)*0.29,1.12,-0.02)
		ear_guard.material_override = helmet_accent
		parent.add_child(ear_guard)
	var visor = MeshInstance.new()
	var visor_mesh = CubeMesh.new()
	visor_mesh.size = Vector3(0.42,0.12,0.12)
	visor.mesh = visor_mesh
	visor.translation = Vector3(0,1.16,-0.34)
	visor.material_override = _material(Color(0.025,0.045,0.08))
	parent.add_child(visor)
	# Petit insigne lumineux propre a chaque pilote, avec tres peu de geometrie.
	var pilot_mark_color = Color(0.22 + float(int(pilot_index)%3)*0.25,0.82 - float(int(pilot_index)%4)*0.15,0.96 - float(int(pilot_index)%5)*0.13)
	var pilot_mark = MeshInstance.new()
	var pilot_mark_mesh = SphereMesh.new()
	pilot_mark_mesh.radius = 0.085
	pilot_mark_mesh.height = 0.12
	pilot_mark.mesh = pilot_mark_mesh
	pilot_mark.translation = Vector3(0,1.37,-0.255)
	pilot_mark.material_override = _material(pilot_mark_color)
	parent.add_child(pilot_mark)
	var body = MeshInstance.new()
	var body_mesh = CubeMesh.new()
	var body_sizes = [Vector3(1.7,0.65,2.5),Vector3(1.35,0.52,2.9),Vector3(2.0,0.78,2.25),Vector3(1.5,0.48,2.65),Vector3(1.9,0.72,2.15),Vector3(1.55,0.62,3.15),Vector3(2.2,0.58,2.0),Vector3(1.75,0.88,2.45),Vector3(1.42,0.56,2.35),Vector3(1.92,0.48,2.8),Vector3(2.15,0.82,2.55),Vector3(1.62,0.9,2.7),Vector3(1.35,0.42,3.2),Vector3(2.05,0.62,2.15),Vector3(1.48,0.72,2.45),Vector3(1.78,0.5,2.95),Vector3(1.88,0.7,2.35),Vector3(1.52,0.58,2.6),Vector3(2.25,0.76,2.2),Vector3(1.32,0.46,2.85),Vector3(1.72,0.66,3.0),Vector3(1.58,0.82,2.4),Vector3(2.12,0.54,2.65),Vector3(1.46,0.74,2.75),Vector3(1.96,0.62,2.5),Vector3(1.68,0.92,2.3),Vector3(1.38,0.5,3.35),Vector3(2.18,0.7,2.45),Vector3(1.82,0.86,2.85),Vector3(1.58,0.64,3.25)]
	body_mesh.size = body_sizes[clamp(int(body_style),0,KART_NAMES.size()-1)]
	body.mesh = body_mesh
	body.material_override = _material(color)
	parent.add_child(body)
	var nose = MeshInstance.new()
	var nose_mesh = CubeMesh.new()
	var nose_sizes = [Vector3(1.25,0.22,0.65),Vector3(0.85,0.18,0.9),Vector3(1.55,0.28,0.72),Vector3(1.0,0.16,0.95),Vector3(1.4,0.30,0.72),Vector3(1.0,0.24,1.1),Vector3(1.7,0.2,0.62),Vector3(1.25,0.38,0.82),Vector3(0.9,0.2,0.7),Vector3(1.4,0.18,0.9),Vector3(1.65,0.32,0.78),Vector3(1.1,0.3,1.0),Vector3(0.85,0.16,1.15),Vector3(1.5,0.24,0.68),Vector3(1.0,0.28,0.8),Vector3(1.3,0.18,1.05),Vector3(1.45,0.26,0.74),Vector3(0.95,0.22,0.88),Vector3(1.7,0.3,0.7),Vector3(0.8,0.18,0.95),Vector3(1.35,0.24,1.0),Vector3(1.15,0.32,0.72),Vector3(1.6,0.2,0.92),Vector3(0.92,0.26,0.98),Vector3(1.48,0.28,0.82),Vector3(1.2,0.36,0.76),Vector3(0.88,0.2,1.2),Vector3(1.62,0.24,0.86),Vector3(1.38,0.34,0.92),Vector3(1.05,0.24,1.12)]
	nose_mesh.size = nose_sizes[clamp(int(body_style),0,KART_NAMES.size()-1)]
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
	if int(body_style) == 1 or int(body_style) == 3:
		_add_kart_box(parent,Vector3(0,0.72,1.05),Vector3(1.8,0.12,0.28),_material(color.darkened(0.3)))
		_add_kart_box(parent,Vector3(0,0.95,1.18),Vector3(1.45,0.12,0.18),_material(color.lightened(0.2)))
	elif int(body_style) == 2:
		_add_kart_box(parent,Vector3(0,0.68,1.0),Vector3(2.1,0.22,0.45),_material(color.darkened(0.28)))
	elif int(body_style) == 4:
		for x in [-1.05,1.05]:
			_add_kart_box(parent,Vector3(x,0.18,0.05),Vector3(0.22,0.35,1.9),_material(color.lightened(0.12)))
	elif int(body_style) == 5:
		_add_kart_box(parent,Vector3(0,0.92,0.98),Vector3(1.9,0.18,0.42),_material(color.lightened(0.35)))
		_add_kart_box(parent,Vector3(0,0.45,-1.22),Vector3(0.72,0.22,0.72),_material(color.darkened(0.25)))
	elif int(body_style) == 6:
		for x in [-1.12,1.12]:
			_add_kart_box(parent,Vector3(x,0.48,-0.15),Vector3(0.34,0.42,1.45),_material(color.lightened(0.22)))
		_add_kart_box(parent,Vector3(0,0.82,1.05),Vector3(2.25,0.14,0.32),_material(color.darkened(0.18)))
	elif int(body_style) == 7:
		_add_kart_box(parent,Vector3(0,1.02,0.82),Vector3(0.22,0.75,0.22),_material(color.lightened(0.3)))
		_add_kart_box(parent,Vector3(0,1.36,0.82),Vector3(1.65,0.16,0.36),_material(color.lightened(0.12)))
		_add_kart_box(parent,Vector3(0,0.38,-1.18),Vector3(1.35,0.18,0.5),_material(color.darkened(0.25)))
	elif int(body_style) >= 8:
		var style_id = int(body_style)
		var accent = _material(color.lightened(0.28))
		var dark = _material(color.darkened(0.32))
		if style_id % 3 == 0:
			_add_kart_box(parent,Vector3(0,0.88,0.92),Vector3(1.85,0.14,0.3),accent)
			_add_kart_box(parent,Vector3(0,0.42,-1.2),Vector3(1.15,0.2,0.48),dark)
		elif style_id % 3 == 1:
			for x in [-1.08,1.08]:
				_add_kart_box(parent,Vector3(x,0.5,0.0),Vector3(0.26,0.38,1.65),accent)
			_add_kart_box(parent,Vector3(0,0.92,0.9),Vector3(1.65,0.18,0.32),dark)
		else:
			_add_kart_box(parent,Vector3(0,1.0,0.82),Vector3(0.18,0.62,0.2),dark)
			_add_kart_box(parent,Vector3(0,1.3,0.82),Vector3(1.5,0.16,0.32),accent)
			_add_kart_box(parent,Vector3(0,0.34,-1.2),Vector3(1.45,0.16,0.42),dark)
		_add_kart_box(parent,Vector3(0,0.28,-1.35),Vector3(1.75,0.12,0.22),accent)

func _add_kart_box(parent,pos,size,mat):
	var piece = MeshInstance.new()
	var mesh = CubeMesh.new()
	mesh.size = size
	piece.mesh = mesh
	piece.translation = pos
	piece.material_override = mat
	parent.add_child(piece)

func _add_upgrade_visuals(parent):
	if engine_level > 0:
		for x in [-0.48,0.48]:
			var exhaust = MeshInstance.new()
			var exhaust_mesh = CylinderMesh.new()
			exhaust_mesh.top_radius = 0.13
			exhaust_mesh.bottom_radius = 0.18
			exhaust_mesh.height = 0.7
			exhaust.mesh = exhaust_mesh
			exhaust.rotation_degrees.x = 90
			exhaust.translation = Vector3(x,0.05,1.38)
			exhaust.material_override = _material(Color(0.55,0.62,0.72))
			parent.add_child(exhaust)
	if handling_level > 0:
		var spoiler = MeshInstance.new()
		var spoiler_mesh = CubeMesh.new()
		spoiler_mesh.size = Vector3(2.0,0.16,0.42)
		spoiler.mesh = spoiler_mesh
		spoiler.translation = Vector3(0,0.68,0.95)
		spoiler.material_override = _material(Color(0.08,0.12,0.20))
		parent.add_child(spoiler)
	if turbo_level > 0:
		var turbo_mark = MeshInstance.new()
		var turbo_mesh = CubeMesh.new()
		turbo_mesh.size = Vector3(0.72,0.08,0.65)
		turbo_mark.mesh = turbo_mesh
		turbo_mark.translation = Vector3(0,0.39,-1.1)
		turbo_mark.material_override = _material(Color(0.15,0.9,1.0))
		parent.add_child(turbo_mark)

func _build_race_hud():
	race_layer = CanvasLayer.new()
	add_child(race_layer)
	hud = Label.new()
	hud.rect_position = Vector2(25,12)
	hud.rect_size = Vector2(900,38)
	hud.add_color_override("font_color",Color(0.35,0.86,1.0))
	race_layer.add_child(hud)
	if game_mode == 2:
		_create_second_viewport()
		hud2 = Label.new()
		hud2.rect_position = Vector2(25,396)
		hud2.rect_size = Vector2(900,34)
		hud2.add_color_override("font_color",Color(1.0,0.65,0.22))
		race_layer.add_child(hud2)
	event_label = Label.new()
	event_label.rect_position = Vector2(925,14)
	event_label.rect_size = Vector2(420,32)
	event_label.align = Label.ALIGN_RIGHT
	event_label.add_color_override("font_color",Color(1.0,0.82,0.22))
	race_layer.add_child(event_label)
	var hint = Label.new()
	hint.text = "ACCELERER  |  SAUTER  |  DERAPAGE + VIRAGE = MINI-TURBO  |  OBJET POUR UTILISER" if game_mode == 1 else "2 JOUEURS : GAMEPAD 1 ET 2  |  DERAPAGE = MINI-TURBO  |  OBJET POUR UTILISER"
	hint.rect_position = Vector2(25,735)
	hint.rect_size = Vector2(1250,25)
	hint.add_color_override("font_color",Color(0.9,0.9,1.0))
	race_layer.add_child(hint)

func _create_second_viewport():
	second_viewport = Viewport.new()
	second_viewport.size = Vector2(1366,384)
	second_viewport.usage = Viewport.USAGE_3D
	second_viewport.render_target_update_mode = Viewport.UPDATE_ALWAYS
	second_viewport.world = get_viewport().world
	add_child(second_viewport)
	camera2 = Camera.new()
	camera2.current = true
	second_viewport.add_child(camera2)
	second_view = TextureRect.new()
	second_view.rect_position = Vector2(0,384)
	second_view.rect_size = Vector2(1366,384)
	second_view.texture = second_viewport.get_texture()
	second_view.expand = true
	second_view.stretch_mode = TextureRect.STRETCH_SCALE
	race_layer.add_child(second_view)
	var divider = ColorRect.new()
	divider.rect_position = Vector2(0,381)
	divider.rect_size = Vector2(1366,5)
	divider.color = Color(0.1,0.75,1.0)
	race_layer.add_child(divider)

func _process(delta):
	_poll_gamepad_server()
	if not race_started:
		return
	if race_countdown > 0.0:
		race_countdown = max(0.0,race_countdown-delta)
		if countdown_label:
			if race_countdown > 0.55:
				countdown_label.text = str(int(ceil(race_countdown-0.5)))
			else:
				countdown_label.text = "GO !"
				countdown_label.add_color_override("font_color",Color(0.25,1.0,0.45))
		if race_countdown <= 0.0 and countdown_label:
			countdown_label.queue_free()
			countdown_label = null
		return
	race_time += delta
	_update_projectiles(delta)
	_update_item_traps(delta)
	_update_track_event(delta)
	# Progression humaine utilisée pour ajuster légèrement le rythme des IA.
	var human_progress = _kart_route_progress(kart,lap)
	if game_mode == 2 and kart2:
		human_progress = max(human_progress,_kart_route_progress(kart2,lap2))
	for i in range(ai_karts.size()):
		var bot = ai_karts[i]
		var route = bot.get_meta("route_points")
		var current_progress = float(bot.get_meta("total_progress"))
		var gap = human_progress - current_progress
		# Rattrapage discret : les IA restent compétitives sans téléportation.
		var catchup = 1.07 if gap > 5.0 else (0.95 if gap < -7.0 else 1.0)
		var boost_remaining = max(0.0,float(bot.get_meta("boost_remaining",0.0))-delta)
		var boost_cooldown = max(0.0,float(bot.get_meta("boost_cooldown",0.0))-delta)
		if boost_remaining <= 0.0 and boost_cooldown <= 0.0 and abs(gap) < 22.0:
			boost_remaining = 1.65
			boost_cooldown = 15.0 + float(i)*2.5
		bot.set_meta("boost_remaining",boost_remaining)
		bot.set_meta("boost_cooldown",boost_cooldown)
		var tactical_boost = 1.28 if boost_remaining > 0.0 else 1.0
		var driving_rhythm = 1.0 + 0.045*sin(race_time*(0.42+float(i)*0.09)+float(i)*2.0)
		var skill_variation = (0.72 if ai_slow_timer > 0.0 else 1.0) * driving_rhythm
		var total_progress = current_progress + delta * float(bot.get_meta("speed")) * skill_variation * catchup * tactical_boost
		bot.set_meta("total_progress",total_progress)
		var phase = fposmod(total_progress,float(route.size()))
		bot.set_meta("phase",phase)
		var index = int(floor(phase))
		var blend = phase - float(index)
		var a = route[index]
		var b = route[(index+1) % route.size()]
		var target = a.linear_interpolate(b,blend)
		var direction = b - a
		var side = Vector3(direction.z,0,-direction.x).normalized()
		# Les adversaires choisissent une ligne différente pour se dépasser.
		var lane_width = float(bot.get_meta("personality_lane",1.0))
		var lane_frequency = float(bot.get_meta("personality_frequency",1.8))
		var lane_offset = sin(phase*lane_frequency+float(i)*2.1) * lane_width
		for other_index in range(ai_karts.size()):
			if other_index == i:
				continue
			var other_bot = ai_karts[other_index]
			if is_instance_valid(other_bot) and bot.translation.distance_to(other_bot.translation) < 5.0:
				lane_offset += -1.35 if i < other_index else 1.35
		lane_offset = clamp(lane_offset,-2.5,2.5)
		target += side * lane_offset
		bot.translation = Vector3(target.x,0.55,target.z)
		bot.rotation.y = atan2(-direction.x,-direction.z)
	if boost_timer > 0.0:
		boost_timer = max(0.0,boost_timer-delta)
	drift_boost_timer = max(0.0,drift_boost_timer-delta)
	drift_boost_timer2 = max(0.0,drift_boost_timer2-delta)
	boost_timer2 = max(0.0,boost_timer2-delta)
	collision_cooldown1 = max(0.0,collision_cooldown1-delta)
	collision_cooldown2 = max(0.0,collision_cooldown2-delta)
	shield_timer = max(0.0,shield_timer-delta)
	shield_timer2 = max(0.0,shield_timer2-delta)
	ai_slow_timer = max(0.0,ai_slow_timer-delta)
	turbo_cooldown = max(0.0,turbo_cooldown-delta)
	ramp_cooldown = max(0.0,ramp_cooldown-delta)
	for item in bonus_items:
		if is_instance_valid(item):
			item.rotate_y(delta*1.8)
	for coin in coin_items:
		if is_instance_valid(coin):
			coin.rotate_y(delta*2.5)
	# Champ de vision dynamique : sensation de vitesse sans effet graphique coûteux.
	if camera and kart:
		var speed_ratio1 = clamp(abs(speed) / max(1.0,_kart_max_speed()),0.0,1.0)
		var target_fov1 = 68.0 + speed_ratio1 * 9.0 + (4.0 if boost_timer > 0.0 or drift_boost_timer > 0.0 else 0.0)
		camera.fov = lerp(camera.fov,target_fov1,clamp(delta*3.5,0.0,1.0))
	if camera2 and kart2:
		var speed_ratio2 = clamp(abs(speed2) / max(1.0,_kart_max_speed()),0.0,1.0)
		var target_fov2 = 68.0 + speed_ratio2 * 9.0 + (4.0 if boost_timer2 > 0.0 or drift_boost_timer2 > 0.0 else 0.0)
		camera2.fov = lerp(camera2.fov,target_fov2,clamp(delta*3.5,0.0,1.0))
	if kart and hud:
		hud.text = "J1 %s  |  %s  |  TOUR %d/%d  |  %03d km/h  |  %02d:%02d" % [
			CHARACTERS[selected_character].name,TRACKS[selected_track].name,lap,TOTAL_LAPS,
			int(abs(speed)*4.0),int(race_time/60.0),int(fposmod(race_time,60.0))
		] + "  |  OBJET: " + ITEM_NAMES[held_item] + "  |  PIECES: " + str(collected_coins)
	if game_mode == 2 and kart2 and hud2 and camera2:
		hud2.text = "J2 %s  |  TOUR %d/%d  |  %03d km/h  |  OBJET: %s" % [CHARACTERS[selected_character2].name,lap2,TOTAL_LAPS,int(abs(speed2)*4.0),ITEM_NAMES[held_item2]]
		var camera_position = kart2.global_transform.origin + kart2.global_transform.basis.z * 11.0 + Vector3(0,7,0)
		camera2.global_transform.origin = camera_position
		camera2.look_at(kart2.global_transform.origin + Vector3(0,0.6,0),Vector3.UP)

func _physics_process(delta):
	if not race_started or not kart or race_countdown > 0.0:
		return
	_drive_player_one(delta)
	if game_mode == 2 and kart2:
		_drive_player_two(delta)
	_check_bonus_pickups()
	_check_coin_pickups()
	_check_drift(delta)
	_check_item_buttons()
	_check_ai_collisions()
	_check_turbo_strips()
	_check_secret_shortcuts()
	_check_ramps()
	_check_track_hazards()
	_update_laps()
	if game_mode == 2:
		_update_laps(true)

func _drive_player_one(delta):
	if player1_finished:
		return
	var throttle = max(Input.get_action_strength("accelerate"), float(web_controls.gas)) - max(Input.get_action_strength("brake"), float(web_controls.brake))
	var steering = max(Input.get_action_strength("steer_right"), float(web_controls.right)) - max(Input.get_action_strength("steer_left"), float(web_controls.left))
	speed = move_toward(speed,throttle*_kart_max_speed(),_kart_acceleration()*delta)
	if abs(speed) > 0.5:
		kart.rotate_y(-steering*_kart_turn_rate()*delta*sign(speed))
	var forward = -kart.global_transform.basis.z
	var effective_speed = speed * (1.65 if boost_timer > 0.0 else (drift_boost_power1 if drift_boost_timer > 0.0 else 1.0))
	kart.move_and_slide(Vector3(forward.x*effective_speed,0,forward.z*effective_speed),Vector3.UP)
	var jump_pressed = Input.is_action_pressed("jump") or web_controls.jump
	if jump_pressed and not web_jump_previous and kart.translation.y <= 0.66:
		kart_vertical_speed = 8.2
	web_jump_previous = jump_pressed
	if kart.translation.y > 0.65 or kart_vertical_speed > 0.0:
		kart_vertical_speed -= 18.0 * delta
		kart.translation.y += kart_vertical_speed * delta
		if kart.translation.y <= 0.65:
			kart.translation.y = 0.65
			kart_vertical_speed = 0.0

func _drive_player_two(delta):
	if player2_finished:
		return
	var throttle = float(web_controls2.gas) - float(web_controls2.brake)
	var steering = float(web_controls2.right) - float(web_controls2.left)
	speed2 = move_toward(speed2,throttle*_kart_max_speed(),_kart_acceleration()*delta)
	if abs(speed2) > 0.5:
		kart2.rotate_y(-steering*_kart_turn_rate()*delta*sign(speed2))
	var forward = -kart2.global_transform.basis.z
	var effective_speed = speed2 * (1.65 if boost_timer2 > 0.0 else (drift_boost_power2 if drift_boost_timer2 > 0.0 else 1.0))
	kart2.move_and_slide(Vector3(forward.x*effective_speed,0,forward.z*effective_speed),Vector3.UP)
	var jump_pressed = web_controls2.jump
	if jump_pressed and not kart2_jump_previous and kart2.translation.y <= 0.66:
		kart2_vertical_speed = 8.2
	kart2_jump_previous = jump_pressed
	if kart2.translation.y > 0.65 or kart2_vertical_speed > 0.0:
		kart2_vertical_speed -= 18.0 * delta
		kart2.translation.y += kart2_vertical_speed * delta
		if kart2.translation.y <= 0.65:
			kart2.translation.y = 0.65
			kart2_vertical_speed = 0.0

func _check_turbo_strips():
	if turbo_cooldown > 0.0:
		return
	for pos in turbo_positions:
		if Vector2(kart.translation.x-pos.x,kart.translation.z-pos.z).length() < 4.0:
			boost_timer = max(boost_timer,1.5)
			turbo_cooldown = 2.5
			return

func _check_secret_shortcuts():
	shortcut_cooldown1 = max(0.0,shortcut_cooldown1-get_physics_process_delta_time())
	shortcut_cooldown2 = max(0.0,shortcut_cooldown2-get_physics_process_delta_time())
	for pos in shortcut_positions:
		if shortcut_cooldown1 <= 0.0 and kart and Vector2(kart.translation.x-pos.x,kart.translation.z-pos.z).length() < 4.2:
			boost_timer = max(boost_timer,2.0)
			collected_coins += 2
			shortcut_cooldown1 = 3.0
		if game_mode == 2 and shortcut_cooldown2 <= 0.0 and kart2 and Vector2(kart2.translation.x-pos.x,kart2.translation.z-pos.z).length() < 4.2:
			boost_timer2 = max(boost_timer2,2.0)
			collected_coins += 2
			shortcut_cooldown2 = 3.0

func _update_track_event(delta):
	if event_active:
		event_remaining = max(0.0,event_remaining-delta)
		if is_instance_valid(event_mesh):
			event_mesh.rotate_y(delta*2.2)
			var pulse = 1.0 + 0.12*sin(race_time*5.0)
			event_mesh.scale = Vector3(pulse,pulse,pulse)
		if kart and Vector2(kart.translation.x-event_position.x,kart.translation.z-event_position.z).length() < 2.8:
			_collect_track_event(1)
		elif game_mode == 2 and kart2 and Vector2(kart2.translation.x-event_position.x,kart2.translation.z-event_position.z).length() < 2.8:
			_collect_track_event(2)
		elif event_remaining <= 0.0:
			_clear_track_event()
	else:
		event_timer += delta
		if event_timer >= 24.0:
			_spawn_track_event()

func _spawn_track_event():
	var route = _track_points()
	var route_index = int(fposmod(float(int(race_time/24.0)*3+2),float(route.size())))
	event_position = route[route_index]
	event_mesh = MeshInstance.new()
	var event_shape = SphereMesh.new()
	event_shape.radius = 1.05
	event_shape.height = 2.1
	event_mesh.mesh = event_shape
	event_mesh.translation = event_position + Vector3(0,1.55,0)
	event_mesh.material_override = _material(Color(1.0,0.78,0.12))
	add_child(event_mesh)
	event_active = true
	event_remaining = 11.0
	event_timer = 0.0
	if event_label:
		event_label.text = "EVENEMENT BONUS : attrape l'orbe !"

func _collect_track_event(player_number):
	if player_number == 1:
		boost_timer = max(boost_timer,3.0)
	else:
		boost_timer2 = max(boost_timer2,3.0)
	collected_items += 1
	collected_coins += 5
	if event_label:
		event_label.text = "BONUS RECUPERE : TURBO + 5 PIECES"
	_clear_track_event()

func _clear_track_event():
	if is_instance_valid(event_mesh):
		event_mesh.queue_free()
	event_mesh = null
	event_active = false
	event_remaining = 0.0

func _check_track_hazards():
	hazard_cooldown1 = max(0.0,hazard_cooldown1-get_physics_process_delta_time())
	hazard_cooldown2 = max(0.0,hazard_cooldown2-get_physics_process_delta_time())
	for hazard_position in track_hazard_positions:
		if kart and hazard_cooldown1 <= 0.0:
			var distance1 = Vector2(kart.translation.x-hazard_position.x,kart.translation.z-hazard_position.z).length()
			if distance1 < 2.8:
				speed = max(0.0,speed*0.62)
				hazard_cooldown1 = 1.8
		if game_mode == 2 and kart2 and hazard_cooldown2 <= 0.0:
			var distance2 = Vector2(kart2.translation.x-hazard_position.x,kart2.translation.z-hazard_position.z).length()
			if distance2 < 2.8:
				speed2 = max(0.0,speed2*0.62)
				hazard_cooldown2 = 1.8

func _check_ramps():
	if ramp_cooldown > 0.0 or abs(speed) < 6.0 or kart.translation.y > 0.66:
		return
	for pos in ramp_positions:
		if Vector2(kart.translation.x-pos.x,kart.translation.z-pos.z).length() < 3.2:
			kart_vertical_speed = 7.4
			ramp_cooldown = 1.6
			return

func _check_bonus_pickups():
	for item in bonus_items:
		if not is_instance_valid(item):
			continue
		if held_item == 0 and kart.global_transform.origin.distance_to(item.global_transform.origin) < 3.2:
			held_item = randi() % 5 + 1
			item.queue_free()
			bonus_items.erase(item)
			collected_items += 1
			break
	if game_mode == 2 and kart2 and held_item2 == 0:
		for item in bonus_items:
			if is_instance_valid(item) and kart2.global_transform.origin.distance_to(item.global_transform.origin) < 3.2:
				held_item2 = randi() % 5 + 1
				item.queue_free()
				bonus_items.erase(item)
				collected_items += 1
				break

func _check_coin_pickups():
	for coin in coin_items:
		if not is_instance_valid(coin):
			continue
		if kart.global_transform.origin.distance_to(coin.global_transform.origin) < 2.2:
			coin.queue_free()
			coin_items.erase(coin)
			collected_coins += 1
			break
	if game_mode == 2 and kart2:
		for coin in coin_items:
			if is_instance_valid(coin) and kart2.global_transform.origin.distance_to(coin.global_transform.origin) < 2.2:
				coin.queue_free()
				coin_items.erase(coin)
				collected_coins += 1
				break

func _check_drift(delta):
	var steering1 = max(Input.get_action_strength("steer_right"),float(web_controls.right)) - max(Input.get_action_strength("steer_left"),float(web_controls.left))
	var drifting1 = (Input.is_action_pressed("drift") or web_controls.drift) and abs(steering1) > 0.2 and speed > 5.0
	if drifting1:
		drift_charge = min(2.0,drift_charge+delta)
	elif drift_charge > 0.35:
		var drift_level1 = 1 if drift_charge < 0.85 else (2 if drift_charge < 1.5 else 3)
		drift_boost_power1 = [1.35,1.48,1.62][drift_level1-1]
		drift_boost_timer = max(drift_boost_timer,0.65 + float(drift_level1)*0.32)
		drift_charge = 0.0
	else:
		drift_charge = 0.0
	if game_mode == 2 and kart2:
		var steering2 = float(web_controls2.right) - float(web_controls2.left)
		var drifting2 = web_controls2.drift and abs(steering2) > 0.2 and speed2 > 5.0
		if drifting2:
			drift_charge2 = min(2.0,drift_charge2+delta)
		elif drift_charge2 > 0.35:
			var drift_level2 = 1 if drift_charge2 < 0.85 else (2 if drift_charge2 < 1.5 else 3)
			drift_boost_power2 = [1.35,1.48,1.62][drift_level2-1]
			drift_boost_timer2 = max(drift_boost_timer2,0.65 + float(drift_level2)*0.32)
			drift_charge2 = 0.0
		else:
			drift_charge2 = 0.0

func _check_ai_collisions():
	for bot in ai_karts:
		if not is_instance_valid(bot):
			continue
		if kart.global_transform.origin.distance_to(bot.global_transform.origin) < 2.7 and collision_cooldown1 <= 0.0:
			if shield_timer > 0.0:
				var push1 = (bot.global_transform.origin-kart.global_transform.origin).normalized()
				bot.translation += push1 * 4.0
			else:
				speed = max(0.0,speed-4.0)
			collision_cooldown1 = 1.0
		if game_mode == 2 and kart2 and kart2.global_transform.origin.distance_to(bot.global_transform.origin) < 2.7 and collision_cooldown2 <= 0.0:
			if shield_timer2 > 0.0:
				var push2 = (bot.global_transform.origin-kart2.global_transform.origin).normalized()
				bot.translation += push2 * 4.0
			else:
				speed2 = max(0.0,speed2-4.0)
			collision_cooldown2 = 1.0

func _check_item_buttons():
	var use1 = Input.is_action_just_pressed("use_item") or (web_controls.item and not web_item_previous)
	var use2 = web_controls2.item and not web_item2_previous
	if use1:
		if held_item == 0:
			held_item = _take_shop_item()
		if held_item > 0:
			_apply_item(1,held_item)
			held_item = 0
	if game_mode == 2 and use2:
		if held_item2 == 0:
			held_item2 = _take_shop_item()
		if held_item2 > 0:
			_apply_item(2,held_item2)
			held_item2 = 0
	web_item_previous = web_controls.item
	web_item2_previous = web_controls2.item

func _apply_item(player_id,item_id):
	var source_kart = kart if player_id == 1 else kart2
	if source_kart == null:
		return
	if item_id == 1:
		if player_id == 1:
			boost_timer = max(boost_timer,2.6)
		else:
			boost_timer2 = max(boost_timer2,2.6)
	elif item_id == 2:
		if player_id == 1:
			shield_timer = 5.0
		else:
			shield_timer2 = 5.0
	elif item_id == 3:
		ai_slow_timer = max(ai_slow_timer,2.4)
		if game_mode == 2:
			if player_id == 1 and shield_timer2 <= 0.0:
				speed2 = max(0.0,speed2-6.0)
			elif player_id == 2 and shield_timer <= 0.0:
				speed = max(0.0,speed-6.0)
	elif item_id == 4:
		_launch_energy_orb(player_id,source_kart)
	elif item_id == 5:
		_drop_item_trap(player_id,source_kart)
	elif item_id == 6:
		if player_id == 1:
			boost_timer = max(boost_timer,4.8)
		else:
			boost_timer2 = max(boost_timer2,4.8)
	elif item_id == 7:
		if player_id == 1:
			shield_timer = 8.0
		else:
			shield_timer2 = 8.0
	elif item_id == 8:
		for bot in ai_karts:
			if is_instance_valid(bot) and bot.global_transform.origin.distance_to(source_kart.global_transform.origin) < 22.0:
				ai_slow_timer = max(ai_slow_timer,3.5)
		if game_mode == 2:
			if player_id == 1 and kart2 and kart2.global_transform.origin.distance_to(source_kart.global_transform.origin) < 22.0 and shield_timer2 <= 0.0:
				speed2 = max(0.0,speed2-9.0)
			elif player_id == 2 and kart and kart.global_transform.origin.distance_to(source_kart.global_transform.origin) < 22.0 and shield_timer <= 0.0:
				speed = max(0.0,speed-9.0)
	elif item_id == 9:
		if player_id == 1:
			speed = max(speed,12.0)
		else:
			speed2 = max(speed2,12.0)
	elif item_id == 10:
		collected_coins += 3

func _take_shop_item():
	for item_id in range(6,11):
		if item_inventory[item_id] > 0:
			item_inventory[item_id] -= 1
			_save_progress()
			return item_id
	return 0

func _launch_energy_orb(player_id,source_kart):
	var orb = MeshInstance.new()
	var mesh = SphereMesh.new()
	mesh.radius = 0.72
	mesh.height = 1.44
	orb.mesh = mesh
	orb.material_override = _material(Color(0.20,0.85,1.0) if player_id == 1 else Color(1.0,0.48,0.16))
	var forward = -source_kart.global_transform.basis.z
	orb.translation = source_kart.global_transform.origin + forward * 2.8 + Vector3(0,1.0,0)
	add_child(orb)
	projectiles.append({"node":orb,"velocity":forward*25.0,"owner":player_id,"life":2.4})

func _drop_item_trap(player_id,source_kart):
	var trap = MeshInstance.new()
	var mesh = CylinderMesh.new()
	mesh.top_radius = 0.85
	mesh.bottom_radius = 0.85
	mesh.height = 0.32
	trap.mesh = mesh
	trap.material_override = _material(Color(1.0,0.32,0.12) if player_id == 1 else Color(0.9,0.25,0.85))
	var backward = source_kart.global_transform.basis.z
	trap.translation = source_kart.global_transform.origin + backward*3.0 + Vector3(0,0.28,0)
	add_child(trap)
	item_traps.append({"node":trap,"owner":player_id,"life":12.0})

func _update_projectiles(delta):
	var index = projectiles.size()-1
	while index >= 0:
		var shot = projectiles[index]
		var node = shot.node
		if not is_instance_valid(node):
			projectiles.remove(index)
			index -= 1
			continue
		node.translation += shot.velocity*delta
		node.rotate_y(delta*4.0)
		shot.life -= delta
		var hit = false
		for bot in ai_karts:
			if is_instance_valid(bot) and node.global_transform.origin.distance_to(bot.global_transform.origin) < 2.0:
				ai_slow_timer = max(ai_slow_timer,2.8)
				hit = true
				break
		if not hit and game_mode == 2:
			if shot.owner == 1 and kart2 and node.global_transform.origin.distance_to(kart2.global_transform.origin) < 2.2:
				if shield_timer2 <= 0.0:
					speed2 = max(0.0,speed2-8.0)
					hit = true
				else:
					hit = true
			elif shot.owner == 2 and kart and node.global_transform.origin.distance_to(kart.global_transform.origin) < 2.2:
				if shield_timer <= 0.0:
					speed = max(0.0,speed-8.0)
					hit = true
				else:
					hit = true
		if hit or shot.life <= 0.0:
			node.queue_free()
			projectiles.remove(index)
		index -= 1

func _update_item_traps(delta):
	var index = item_traps.size()-1
	while index >= 0:
		var trap_data = item_traps[index]
		var node = trap_data.node
		if not is_instance_valid(node):
			item_traps.remove(index)
			index -= 1
			continue
		node.rotate_y(delta*1.2)
		trap_data.life -= delta
		var triggered = false
		if trap_data.owner != 1 and kart and kart.global_transform.origin.distance_to(node.global_transform.origin) < 2.0:
			if shield_timer <= 0.0:
				speed = max(0.0,speed-7.0)
			triggered = true
		if trap_data.owner != 2 and game_mode == 2 and kart2 and kart2.global_transform.origin.distance_to(node.global_transform.origin) < 2.0:
			if shield_timer2 <= 0.0:
				speed2 = max(0.0,speed2-7.0)
			triggered = true
		for bot in ai_karts:
			if is_instance_valid(bot) and bot.global_transform.origin.distance_to(node.global_transform.origin) < 1.8:
				ai_slow_timer = max(ai_slow_timer,2.0)
				triggered = true
				break
		if triggered or trap_data.life <= 0.0:
			node.queue_free()
			item_traps.remove(index)
		index -= 1

func _update_laps(second_player = false):
	var start = _track_points()[0]
	var target_kart = kart2 if second_player else kart
	if target_kart == null:
		return
	var distance = Vector2(target_kart.translation.x-start.x,target_kart.translation.z-start.z).length()
	if second_player:
		if player2_finished:
			return
		if distance > 16.0:
			lap2_gate_armed = true
		if lap2_gate_armed and distance < 4.0 and abs(speed2) > 1.0:
			lap2 += 1
			lap2_gate_armed = false
			if lap2 > TOTAL_LAPS:
				player2_finished = true
				player2_finish_time = race_time
				speed2 = 0.0
	else:
		if player1_finished:
			return
		if distance > 16.0:
			lap_gate_armed = true
		if lap_gate_armed and distance < 4.0 and abs(speed) > 1.0:
			lap += 1
			lap_gate_armed = false
			if lap > TOTAL_LAPS:
				player1_finished = true
				player1_finish_time = race_time
				speed = 0.0
	last_player_z = kart.translation.z
	if game_mode == 1 and player1_finished:
		_finish_race(1)
	elif game_mode == 2 and player1_finished and player2_finished:
		_finish_race(1 if player1_finish_time <= player2_finish_time else 2)

func _kart_route_progress(target_kart,lap_value):
	if target_kart == null:
		return 0.0
	var route = _track_points()
	var nearest_index = 0
	var nearest_distance = INF
	for i in range(route.size()):
		var distance = Vector2(target_kart.translation.x-route[i].x,target_kart.translation.z-route[i].z).length_squared()
		if distance < nearest_distance:
			nearest_distance = distance
			nearest_index = i
	return float(max(0,lap_value-1))*float(route.size()) + float(nearest_index)

func _get_race_standings():
	var entries = []
	var player1_progress = _kart_route_progress(kart,lap)
	if player1_finished:
		player1_progress += max(0.0,race_time-player1_finish_time)*0.0001
	entries.append({"id":"p1","name":CHARACTERS[selected_character].name,"progress":player1_progress})
	if game_mode == 2 and kart2:
		var player2_progress = _kart_route_progress(kart2,lap2)
		if player2_finished:
			player2_progress += max(0.0,race_time-player2_finish_time)*0.0001
		entries.append({"id":"p2","name":CHARACTERS[selected_character2].name,"progress":player2_progress})
	for i in range(ai_karts.size()):
		var bot = ai_karts[i]
		if is_instance_valid(bot):
			entries.append({"id":"ai"+str(i),"name":"IA "+str(i+1),"progress":float(bot.get_meta("total_progress",0.0))})
	for i in range(entries.size()):
		for j in range(i+1,entries.size()):
			if float(entries[j].progress) > float(entries[i].progress):
				var temporary = entries[i]
				entries[i] = entries[j]
				entries[j] = temporary
	return entries


func _check_career_achievements():
	# Les recompenses de succes ne sont versees qu'une seule fois par sauvegarde.
	var checks = [
		["first_race",career_races >= 1,"PREMIERE COURSE",50],
		["five_wins",career_wins >= 5,"5 VICTOIRES",100],
		["ten_races",career_races >= 10,"10 COURSES",100],
		["ten_podiums",career_podiums >= 10,"10 PODIUMS",120],
		["track_explorer",track_records.size() >= 10,"EXPLORATEUR : 10 CIRCUITS",150],
		["item_master",collected_items >= 5,"COLLECTIONNEUR : 5 OBJETS",30]
	]
	var total_bonus = 0
	var unlocked_names = []
	for achievement in checks:
		var key = str(achievement[0])
		if bool(achievement[1]) and not bool(unlocked_achievements.get(key,false)):
			unlocked_achievements[key] = true
			total_bonus += int(achievement[3])
			unlocked_names.append(str(achievement[2]))
	var message = ""
	if not unlocked_names.empty():
		var names_text = ""
		for i in range(unlocked_names.size()):
			if i > 0:
				names_text += " / "
			names_text += str(unlocked_names[i])
		message = "SUCCES DEBLOQUE : " + names_text + "  (+" + str(total_bonus) + " PIECES)"
	return [total_bonus,message]

func _finish_race(winner = 1):
	if not race_started:
		return
	race_started = false
	finish_player = winner
	speed = 0.0
	speed2 = 0.0
	var standings = _get_race_standings()
	var player1_rank = 1
	var player2_rank = 1
	for i in range(standings.size()):
		if standings[i].id == "p1":
			player1_rank = i + 1
		elif standings[i].id == "p2":
			player2_rank = i + 1
	# Progression de carrière et records personnels conservés sur l'appareil.
	career_races += 1
	if player1_rank == 1 or (game_mode == 2 and player2_rank == 1):
		career_wins += 1
	if player1_rank <= 3 or (game_mode == 2 and player2_rank <= 3):
		career_podiums += 1
	var achievement_result = _check_career_achievements()
	var achievement_bonus = int(achievement_result[0])
	var achievement_text = str(achievement_result[1])
	var candidate_record = player1_finish_time
	if game_mode == 2 and player2_finish_time > 0.0:
		candidate_record = min(candidate_record,player2_finish_time) if candidate_record > 0.0 else player2_finish_time
	var record_key = str(selected_track)
	var previous_record = float(track_records.get(record_key,0.0))
	var new_track_record = candidate_record > 0.0 and (previous_record <= 0.0 or candidate_record < previous_record)
	if new_track_record:
		track_records[record_key] = candidate_record
	var record_value = float(track_records.get(record_key,0.0))
	var record_text = "RECORD PERSONNEL : --:--" if record_value <= 0.0 else "MEILLEUR TEMPS : %02d:%05.2f" % [int(record_value/60.0),fposmod(record_value,60.0)]
	if new_track_record:
		record_text = "NOUVEAU RECORD !  " + record_text
	var career_text = "CARRIERE : %d COURSES  |  %d VICTOIRES  |  %d PODIUMS" % [career_races,career_wins,career_podiums]
	var reward = 60 + collected_items * 20 + collected_coins * 10 + achievement_bonus
	if not race_reward_awarded:
		wallet_coins += reward
		race_reward_awarded = true
		_save_progress()
	else:
		_save_progress()
	if cup_active:
		var point_values = [10,8,6,4,2]
		for i in range(standings.size()):
			var earned_points = point_values[min(i,point_values.size()-1)]
			var racer_id = str(standings[i].id)
			if racer_id == "p1":
				cup_points_p1 += earned_points
			elif racer_id == "p2":
				cup_points_p2 += earned_points
			elif racer_id.begins_with("ai"):
				var ai_index = int(racer_id.substr(2,1))
				if ai_index >= 0 and ai_index < cup_ai_points.size():
					cup_ai_points[ai_index] += earned_points
		if cup_race_index == CUP_RACES - 1:
			wallet_coins += 100
			_save_progress()
	var leader_name = standings[0].name if not standings.empty() else "PILOTE"
	var rank_text = "POSITION : %d/%d" % [player1_rank,standings.size()]
	if game_mode == 2:
		rank_text += "\n%s : %d/%d" % [CHARACTERS[selected_character2].name,player2_rank,standings.size()]
	var result = Label.new()
	var cup_text = ""
	if cup_active:
		cup_text = "\nGRAND PRIX %d/%d\n%s : %d pts" % [cup_race_index+1,CUP_RACES,CHARACTERS[selected_character].name,cup_points_p1]
		if game_mode == 2:
			cup_text += "\n%s : %d pts" % [CHARACTERS[selected_character2].name,cup_points_p2]
		for ai_index in range(cup_ai_points.size()):
			cup_text += "\nIA %d : %d pts" % [ai_index+1,cup_ai_points[ai_index]]
		if cup_race_index == CUP_RACES-1:
			cup_text += "\nCOUPE TERMINEE ! BONUS : 100 PIECES"
	var standings_text = "CLASSEMENT : "
	for i in range(standings.size()):
		if i > 0:
			standings_text += "  •  "
		standings_text += "%d. %s" % [i+1,standings[i].name]
	result.text = "COURSE TERMINEE !\nEN TETE : %s\n%s\n%s%s\n%s\n%s\n%s\nRecompense : %d pieces  |  Solde : %d\nTemps de course : %02d:%02d" % [
		leader_name,rank_text,standings_text,cup_text,record_text,career_text,achievement_text,reward,wallet_coins,int(race_time/60.0),int(fposmod(race_time,60.0))
	]
	result.rect_position = Vector2(220,105)
	result.rect_size = Vector2(926,405)
	result.align = Label.ALIGN_CENTER
	result.add_color_override("font_color",Color(0.25,0.9,1.0))
	race_layer.add_child(result)
	# Entrée en scène animée du résultat, légère pour les téléviseurs modestes.
	result.rect_pivot_offset = result.rect_size * 0.5
	result.rect_scale = Vector2(0.84,0.84)
	result.modulate.a = 0.0
	var result_tween = Tween.new()
	race_layer.add_child(result_tween)
	result_tween.interpolate_property(result,"rect_scale",Vector2(0.84,0.84),Vector2(1,1),0.55,Tween.TRANS_BACK,Tween.EASE_OUT)
	result_tween.interpolate_property(result,"modulate:a",0.0,1.0,0.35,Tween.TRANS_LINEAR,Tween.EASE_OUT)
	result_tween.start()
	var podium = Label.new()
	podium.text = "1ER  CHAMPION     |     2E  FINALISTE     |     3E  PODIUM"
	podium.rect_position = Vector2(300,510)
	podium.rect_size = Vector2(766,34)
	podium.align = Label.ALIGN_CENTER
	podium.add_color_override("font_color",Color(1.0,0.78,0.22))
	race_layer.add_child(podium)
	podium.rect_pivot_offset = podium.rect_size * 0.5
	podium.rect_scale = Vector2(0.8,0.8)
	var podium_tween = Tween.new()
	race_layer.add_child(podium_tween)
	podium_tween.interpolate_property(podium,"rect_scale",Vector2(0.8,0.8),Vector2(1,1),0.45,Tween.TRANS_BACK,Tween.EASE_OUT,0.25)
	podium_tween.start()
	var back = Button.new()
	if cup_active and cup_race_index < CUP_RACES-1:
		back.text = "COURSE SUIVANTE"
		back.connect("pressed",self,"_start_next_cup_race")
	else:
		back.text = "RETOUR AU MENU"
		back.connect("pressed",self,"_return_to_menu")
	back.rect_position = Vector2(515,555)
	back.rect_size = Vector2(330,65)
	race_layer.add_child(back)
	back.grab_focus()

func _start_next_cup_race():
	if not cup_active or cup_race_index >= CUP_RACES-1:
		return
	cup_race_index += 1
	cup_continuing = true
	selected_track = (selected_track + 1) % TRACKS.size()
	_return_to_menu()
	_start_race()

func _return_to_menu():
	if race_layer:
		race_layer.queue_free()
		race_layer = null
	if kart:
		kart.queue_free()
		kart = null
	if kart2:
		kart2.queue_free()
		kart2 = null
	if second_viewport:
		second_viewport.queue_free()
		second_viewport = null
		second_view = null
		camera2 = null
	for bot in ai_karts:
		bot.queue_free()
	ai_karts.clear()
	for child in get_children():
		if child is MeshInstance or child is WorldEnvironment or child is DirectionalLight:
			child.queue_free()
	race_started = false
	if not cup_continuing:
		cup_race_index = 0
		cup_points_p1 = 0
		cup_points_p2 = 0
		cup_ai_points = [0,0,0]
	cup_active = race_format == 1
	_build_world()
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
