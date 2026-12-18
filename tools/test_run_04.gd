extends Node
## Prueba headless del Bloque 004 (THE ASCENT): estructura
## (3 nodos, 2 drones Scout + Hunter dormido, pasarela y pozos),
## Nonce Challenge por la UI del nivel, activacion del Hunter con
## 2 nodos, pulso de expulsion fuera del escondite, NodeF en la
## pasarela, codigo final y complecion del bloque en la campana.

var _level: Node
var _player: Node3D
var _hunter: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_04.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	_hunter = _level.get_node_or_null("HunterDrone")
	print("TEST4 start player=", _player.global_position, " hunter=", _hunter.global_position if _hunter else Vector3.ZERO)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 3.0 and not _reported:
		_reported = true
		_run_checks()
		_assert.finish()


func _solve_current_puzzle() -> void:
	var pz = _level.get("_puzzle")
	if pz == null:
		return
	match pz.puzzle_type:
		"hash":
			_level._on_puzzle_option(pz.correct_index)
		"nonce":
			# Minar con +1 hasta resolver (el primer valido esta a
			# pocas decenas de intentos como maximo razonable).
			var idx := 0
			for i in pz.options.size():
				if int(pz.options[i]["delta"]) == 1:
					idx = i
			var guard := 0
			while _level.get("_puzzle") != null and guard < 600:
				_level._on_puzzle_option(idx)
				guard += 1
		"block_sequence", "transaction_routing":
			var order: Array = []
			for i in pz.options.size():
				order.append([String(pz.options[i]["id"]), i])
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
	_assert.check_eq(nodes.size(), 3, "004 nodos")
	_assert.check_eq(drones.size(), 3, "004 enemigos electrónicos")
	var ascent = _level.get("_ascent")
	print("TEST4 nodes=", nodes.size(), " drones=", drones.size(),
		" hunter=", _hunter != null,
		" hunter_active=", _hunter.get("active") if _hunter else "?",
		" walkway=", _level.get_node_or_null("ShaftRampWest") != null, "/",
		_level.get_node_or_null("ShaftRampEast") != null)
	# Bandas de altura y pozos (sistema puro via el nivel).
	print("TEST4 band_ground=", AscentSystem.altitude_band(Vector3(0, 0.9, 0)),
		" band_ramp=", AscentSystem.altitude_band(Vector3(-20, 2.5, -15)),
		" band_walk=", AscentSystem.altitude_band(Vector3(0, 4.9, -23)))
	_player.global_position = Vector3(-20, 0.95, -11)
	_level._apply_ascent()
	_player.global_position = Vector3(-20.5, 2.6, -15.75)
	_level._apply_ascent()
	print("TEST4 shaft_west_uses=", ascent.shaft_uses.get("west"),
		" label=", AscentSystem.altitude_label(_player.global_position))
	# NodeB (nonce) y NodeD (nonce): resolverlos por la UI del nivel.
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	for key in ["NodeB", "NodeD"]:
		var n = by_name[key]
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_level._try_interact()
		_solve_current_puzzle()
	print("TEST4 fragments_after_2=", _level.get("fragments_collected"),
		" hunter_active_after_2=", _hunter.get("active"),
		" ascent_hunter=", ascent.hunter_active)
	# El pulso del Hunter expulsa al jugador de un escondite cercano.
	var spot = null
	for s in get_tree().get_nodes_in_group("hiding_spots"):
		if String(s.get("spot_id")) == "mesa_centro_sur":
			spot = s
	_player.global_position = spot.global_position + Vector3(0, 0.95, 0.5)
	_level._try_interact()
	var was_hiding: bool = _player.get("is_hiding")
	_hunter.global_position = spot.global_position + Vector3(1.5, 1.2, 0)
	var flushed: bool = _hunter.update_flush(1.3)
	print("TEST4 hiding_before_flush=", was_hiding,
		" flushed=", flushed,
		" hiding_after=", _player.get("is_hiding"))
	# NodeF en la pasarela (hash) y codigo final en la salida alta.
	var nf = by_name["NodeF"]
	_player.global_position = nf.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST4 fragments=", _level.get("fragments_collected"),
		" code_ready=", _level.get("_code_ready"),
		" nodef_y=", nf.global_position.y)
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["3B", "D4", "6E"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST4 exit_open=", _level.get("_exit_open"),
		" exit_y=", portal.global_position.y)
	var lc = _level.get("_campaign")
	print("TEST4 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene4=", Campaign.block_info(4)["scene"],
		" ascent_summary=", ascent.summary())
	_assert.check_eq(int(_level.get("fragments_collected")), 3, "004 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "004 salida abierta")
	_assert.check(lc != null, "004 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 4, "004 bloque de campaña")
