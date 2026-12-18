extends Node
## Prueba headless del Bloque 007 (THE WIRETAP): estructura
## (4 nodos, 4 drones: 2 Scout + 2 Hunters activos, 4 camaras,
## 3 sensores, 3 estaciones de senal falsa), camara que detecta
## y reporta la posicion vista, senal falsa que ciega y desvia
## la investigacion, sensor que se dispara corriendo y no
## agachado, EMP que apaga una camara, 4 nodos resueltos por la
## UI (block_sequence dominante), feed en loop, codigo final
## de 4 fragmentos y salida abierta sin killer.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_07.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST7 start player=", _player.global_position)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 3.0 and not _reported:
		_reported = true
		_run_checks()
		_assert.finish()


func _find_control(cid: String) -> Node3D:
	for c in get_tree().get_nodes_in_group("wiretap_controls"):
		if String(c.get("control_id")) == cid:
			return c
	return null


func _use_control(ctl: Node3D) -> void:
	_player.global_position = ctl.global_position + Vector3(0, 0.95, 1.2)
	_level._try_interact()


func _solve_current_puzzle() -> void:
	var pz = _level.get("_puzzle")
	if pz == null:
		return
	match pz.puzzle_type:
		"hash":
			_level._on_puzzle_option(pz.correct_index)
		"block_sequence":
			var order: Array = []
			for i in pz.options.size():
				order.append([int(pz.options[i]["id"]), i])
			order.sort()
			for pair in order:
				_level._on_puzzle_option(int(pair[1]))
		"key_chain":
			for piece in ["9C", "41", "E7", "02"]:
				for i in pz.options.size():
					if String(pz.options[i]["id"]) == piece:
						_level._on_puzzle_option(i)


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var drones := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 4, "007 nodos")
	_assert.check_eq(drones.size(), 4, "007 enemigos electrónicos")
	var sys = _level.get("_wire_sys")
	var hunters: Array = _level.get("_hunters")
	var cams := 0
	for cn in ["CameraWest", "CameraEast", "CameraCore", "CameraHall"]:
		if _level.get_node_or_null(cn) != null:
			cams += 1
	var sensors := 0
	for sn in ["SensorWest", "SensorEast", "SensorSouth"]:
		if _level.get_node_or_null(sn) != null:
			sensors += 1
	print("TEST7 nodes=", nodes.size(), " drones=", drones.size(),
		" hunters=", hunters.size(), " cameras=", cams, " sensors=", sensors,
		" controls=", get_tree().get_nodes_in_group("wiretap_controls").size(),
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	# Camara que detecta y reporta: el jugador, visible en la
	# zona B, llena la alerta de cam_west y la camara reporta
	# ESA posicion (la que vio).
	var seen_pos := Vector3(-20, 0.95, -21)
	var last: Dictionary = {}
	for i in 6:
		last = sys.observe_camera("cam_west", seen_pos, 0.0, 0.5)
	print("TEST7 camera_seen=", last.get("seen"), " reported=", last.get("reported"),
		" reports=", sys.reports,
		" report_is_seen_pos=", sys.last_report_position.distance_to(seen_pos) < 0.01,
		" target_source=", sys.bank_investigation_target()["source"])
	# Ocultacion total: dentro de un escondite la camara no ve.
	var hidden: Dictionary = sys.observe_camera("cam_west", seen_pos, 1.0, 1.0)
	print("TEST7 camera_blind_to_hidden=", not bool(hidden.get("seen")))
	# Senal falsa por el control del nivel: ciega cam_east y la
	# investigacion del Banco pasa al punto inventado.
	_use_control(_find_control("feed_east"))
	var tgt: Dictionary = sys.bank_investigation_target()
	print("TEST7 false_feed_cam=", not sys.is_camera_active("cam_east"),
		" blind=", sys.is_camera_blind("cam_east"),
		" target_source=", tgt["source"],
		" target_is_false=", tgt["position"].distance_to(Vector3(-24, 0, 10)) < 0.01,
		" feeds_used=", sys.false_feeds_used)
	# Sensor de suelo: corriendo se dispara; agachado, no.
	var spos: Vector3 = WiretapSystem.SENSORS["sensor_west"]["position"]
	var ran: bool = sys.check_sensor("sensor_west", spos + Vector3(1, 0, 0), true, false)
	sys.tick(99.0)
	var crouched: bool = sys.check_sensor("sensor_west", spos + Vector3(1, 0, 0), false, true)
	var walked: bool = sys.check_sensor("sensor_west", spos + Vector3(1, 0, 0), false, false)
	print("TEST7 sensor_run=", ran, " sensor_crouch=", crouched,
		" sensor_walk=", walked, " trips=", sys.sensor_trips,
		" sensor_pos_recorded=", sys.last_sensor_position.distance_to(spos) < 0.01)
	# EMP del jugador junto a cam_core: la camara se apaga.
	_player.global_position = Vector3(0, 0.95, -21)
	_level._try_emp()
	print("TEST7 emp_camera_off=", sys.is_camera_disabled("cam_core"),
		" cam_core_active=", sys.is_camera_active("cam_core"),
		" cam_west_still_active=", sys.is_camera_active("cam_west"))
	sys.tick(99.0)
	# Resolver los 4 nodos por la UI del nivel: block_sequence
	# en B/D, hash en F, key_chain en H.
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	for key in ["NodeB", "NodeD", "NodeF", "NodeH"]:
		var n = by_name[key]
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_level._try_interact()
		_solve_current_puzzle()
	print("TEST7 fragments=", _level.get("fragments_collected"),
		" feed_loop=", sys.feed_loop,
		" hunter_boosted=", _level.get("_hunter_boosted"),
		" code_ready=", _level.get("_code_ready"),
		" cameras_report_in_loop=", sys.is_camera_active("cam_west"))
	# El pulso de un Hunter sigue expulsando de los escondites.
	var spot = null
	for s in get_tree().get_nodes_in_group("hiding_spots"):
		if String(s.get("spot_id")) == "mesa_centro_sur":
			spot = s
	_player.global_position = spot.global_position + Vector3(0, 0.95, 0.5)
	_level._try_interact()
	var was_hiding: bool = _player.get("is_hiding")
	hunters[0].global_position = spot.global_position + Vector3(1.5, 1.2, 0)
	var flushed: bool = hunters[0].update_flush(1.3)
	print("TEST7 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final de 4 fragmentos: sin killer, la salida se abre.
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["5C", "91", "E3", "48"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST7 exit_open=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST7 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene7=", Campaign.block_info(7)["scene"],
		" killers7=", Campaign.block_info(7)["killers"].size(),
		" director_tier7=", Campaign.block_info(7)["director_tier"])
	_assert.check_eq(int(_level.get("fragments_collected")), 4, "007 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "007 salida abierta")
	_assert.check(lc != null, "007 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 7, "007 bloque de campaña")
