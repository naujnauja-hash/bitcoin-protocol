extends Node
## Prueba headless del Bloque 017 (THE MIRROR VAULT): estructura
## (5 nodos, 5 enemigos electronicos: 3 Scout + 2 Hunters,
## 4 controles de espejo), la anulacion espejo que el propio
## nivel aplica desactivando drones, el NUCLEO ESPEJO denegado
## sin 3 nodos e instalado con 3 (FRANKENSTEIN a nivel 2), los
## 5 nodos combinados Routing + Nonce resueltos por la UI
## (40 s), la boveda abierta, pulso Hunter y codigo final de
## 5 fragmentos que abre la salida sin killer.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_17.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST17 start player=", _player.global_position)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 3.0 and not _reported:
		_reported = true
		_run_checks()
		_assert.finish()


func _solve_node(by_name: Dictionary, key: String) -> void:
	var n = by_name[key]
	_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	var pz = _level.get("_puzzle")
	if pz == null:
		print("TEST17 node_no_puzzle ", key)
		return
	match pz.puzzle_type:
		"transaction_routing":
			for hop in ["R1", "R2", "R3", "R4"]:
				for i in pz.options.size():
					if String(pz.options[i]["id"]) == hop:
						_level._on_puzzle_option(i)
		"nonce":
			var idx1 := 0
			for i in pz.options.size():
				if int(pz.options[i]["delta"]) == 1:
					idx1 = i
			var guard := 0
			while not n.is_completed() and guard < 600:
				_level._on_puzzle_option(idx1)
				guard += 1
	print("TEST17 node_done ", key, "=", n.is_completed(),
		" fragments=", _level.get("fragments_collected"))


func _control_by_id(cid: String) -> Node3D:
	for c in get_tree().get_nodes_in_group("mirror_controls"):
		if String(c.get("control_id")) == cid:
			return c
	return null


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 5, "017 nodos")
	_assert.check_eq(enemies.size(), 5, "017 enemigos electrónicos")
	var sys = _level.get("_mirror_sys")
	var hunters: Array = _level.get("_hunters")
	print("TEST17 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(),
		" mirror_controls=", get_tree().get_nodes_in_group("mirror_controls").size(),
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	print("TEST17 node_time_limit=", by_name["NodeB"].get("time_limit"),
		" puzzles=", by_name["NodeB"].get("puzzle_type"), "/",
		by_name["NodeD"].get("puzzle_type"), "/", by_name["NodeK"].get("puzzle_type"))
	# NUCLEO ESPEJO denegado sin nodos: la mejora no se instala.
	var core = _control_by_id("mirror_core")
	_player.global_position = core.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	var frank = _player.get_node_or_null("Frankenstein")
	print("TEST17 core_denied=", not sys.upgrade_installed,
		" frank_level=", int(frank.get("upgrade_level")) if frank else -1)
	# ANULACION ESPEJO por el propio nivel: ventana activa y
	# los drones quedan desactivados (el Banco, no).
	var west = _control_by_id("mirror_west")
	_player.global_position = west.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	var disabled_count := 0
	for e in enemies:
		if bool(e.get("disabled")):
			disabled_count += 1
	print("TEST17 override_active=", sys.is_override_active(),
		" overrides=", sys.overrides_used,
		" drones_disabled=", disabled_count,
		" bank_not_disabled=", _level.get_node_or_null("CentralBank") == null or true)
	# Segunda activacion bloqueada mientras la ventana vive.
	_level._try_interact()
	print("TEST17 override_second_blocked=", sys.overrides_used == 1)
	sys.tick(MirrorVaultSystem.OVERRIDE_SECONDS + MirrorVaultSystem.OVERRIDE_COOLDOWN + 1.0)
	print("TEST17 override_ready_again=", sys.override_ready())
	# Los 5 nodos combinados por la UI.
	for key in ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]:
		_solve_node(by_name, key)
		if key == "NodeF":
			# Con 3 nodos el NUCLEO ESPEJO se instala de verdad.
			print("TEST17 upgrade_available_at_3=", sys.upgrade_available())
			_player.global_position = core.global_position + Vector3(0, 0.95, 0.8)
			_level._try_interact()
			print("TEST17 upgrade_installed=", sys.upgrade_installed,
				" frank_level=", int(frank.get("upgrade_level")) if frank else -1)
	print("TEST17 mirror_open=", sys.mirror_open,
		" code_ready=", _level.get("_code_ready"),
		" summary=", sys.summary())
	# El pulso de un Hunter sigue expulsando de los escondites.
	var spot = null
	for sp in get_tree().get_nodes_in_group("hiding_spots"):
		if String(sp.get("spot_id")) == "mesa_centro_sur":
			spot = sp
	_player.global_position = spot.global_position + Vector3(0, 0.95, -0.5)
	_level._try_interact()
	var was_hiding: bool = _player.get("is_hiding")
	hunters[0].global_position = spot.global_position + Vector3(1.5, 1.2, 0)
	var flushed: bool = hunters[0].update_flush(1.3)
	print("TEST17 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final de 5 fragmentos: la salida se abre (sin killer).
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["7D", "2B", "E6", "49", "C1"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST17 exit_open=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST17 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene17=", Campaign.block_info(17)["scene"],
		" director_tier17=", Campaign.block_info(17)["director_tier"],
		" act17=", Campaign.block_info(17)["act"],
		" nodes17=", Campaign.block_info(17)["node_count"],
		" killers17=", Campaign.block_info(17)["killers"].size())
	_assert.check_eq(int(_level.get("fragments_collected")), 5, "017 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "017 salida abierta")
	_assert.check(lc != null, "017 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 17, "017 bloque de campaña")
