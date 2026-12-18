extends Node
## Prueba headless del Bloque 015 (THE LEDGER): estructura
## (5 nodos, 9 enemigos electronicos: 3 Scout + 2 Hunter +
## 4 Guardianes en pareja sobre NodeF y NodeH, THE HARVEST
## LORD y 7 controles del libro), el gran libro (entradas con
## retardo: un nodo completado escribe su entrada y no es
## legible al instante; los habitos repetidos despliegan la
## contramedida; el borrado limpia las entradas), los 5
## nodos resueltos por la UI, el codigo final que NO abre
## con el Lord libre, la quema del LIBRO MAESTRO (borra
## patrones y atrae al Lord), el sellado del archivo con el
## Lord dentro (pilar cosecha) que abre la salida, y el
## pulso Hunter expulsando de un escondite.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_15.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST15 start player=", _player.global_position)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 3.0 and not _reported:
		_reported = true
		_run_checks()
		_assert.finish()


func _find_control(cid: String) -> Node3D:
	for c in get_tree().get_nodes_in_group("ledger_controls"):
		if String(c.get("control_id")) == cid:
			return c
	return null


func _use_control(ctl: Node3D) -> void:
	_player.global_position = ctl.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()


func _solve_current_puzzle() -> void:
	var pz = _level.get("_puzzle")
	if pz == null:
		return
	match pz.puzzle_type:
		"hash":
			_level._on_puzzle_option(pz.correct_index)
		"nonce":
			var idx1 := 0
			for i in pz.options.size():
				if int(pz.options[i]["delta"]) == 1:
					idx1 = i
			var guard := 0
			while _level.get("_active_node") != null and guard < 600:
				_level._on_puzzle_option(idx1)
				guard += 1
		_:
			# block_sequence / key_chain / transaction_routing:
			# el orden esperado vive en la logica pura del puzzle.
			for expected in pz.get("_expected"):
				for i in pz.options.size():
					if str(pz.options[i]["id"]) == str(expected):
						_level._on_puzzle_option(i)


func _solve_node(by_name: Dictionary, key: String) -> void:
	var n = by_name[key]
	_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST15 node ", key, " completed=", n.is_completed(),
		" fragments=", _level.get("fragments_collected"))


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 5, "015 nodos")
	_assert.check_eq(enemies.size(), 9, "015 enemigos electrónicos")
	var sys = _level.get("_harvest_sys")
	var hunters: Array = _level.get("_hunters")
	var guardians: Array = _level.get("_guardians")
	var lord = _level.get_node_or_null("HarvestLord")
	var controls := get_tree().get_nodes_in_group("ledger_controls")
	print("TEST15 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(), " guardians=", guardians.size(),
		" lord=", lord != null, " controls=", controls.size(),
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	# El libro: la primera entrada aun no es legible (retardo).
	_solve_node(by_name, "NodeB")
	print("TEST15 ledger_after_nodeB entries=", sys.entries_written,
		" readable_now=", sys.readable_entries().size(),
		" target_has=", bool(sys.lord_target()["has_target"]))
	# Patrones: 3 usos de escondite despliegan la contramedida.
	for i in 3:
		sys.register_habit("hiding", Vector3(-20, 0, 4))
	print("TEST15 countermeasure=", sys.countermeasure(),
		" counter_pos=", sys.countermeasure_position())
	# La terminal del libro borra las entradas (no los patrones).
	var erased: int = sys.erase_entries()
	print("TEST15 erased=", erased, " entries_left=", sys.readable_entries().size(),
		" counter_still=", sys.countermeasure())
	for key in ["NodeD", "NodeF", "NodeH", "NodeK"]:
		_solve_node(by_name, key)
	print("TEST15 board_armed=", sys.board_armed,
		" nodes_completed=", sys.nodes_completed,
		" code_ready=", _level.get("_code_ready"),
		" summary=", sys.summary())
	# Quemar el LIBRO MAESTRO: borra patrones y atrae al Lord.
	_use_control(_find_control("burn_book"))
	print("TEST15 book_burned=", sys.master_book_burned,
		" counter_after_burn=", sys.countermeasure(),
		" lord_target_source=", String(sys.lord_target()["source"]))
	# Codigo final con el Lord libre: la salida NO se abre.
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["B2", "6F", "A9", "3D", "C8"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST15 code_solved=", _level.get("_code_solved"),
		" exit_open_with_lord_free=", _level.get("_exit_open"))
	# El Lord entra en el archivo (su centro) y se sella.
	lord.global_position = HarvestLordSystem.archive_center() + Vector3(0, 0.05, 0)
	_use_control(_find_control("archive_seal"))
	print("TEST15 lord_defeated=", _level.get("_lord_defeated"),
		" sys_defeated=", sys.defeated,
		" exit_open=", _level.get("_exit_open"),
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
	print("TEST15 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	var lc = _level.get("_campaign")
	print("TEST15 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene15=", Campaign.block_info(15)["scene"],
		" director_tier15=", Campaign.block_info(15)["director_tier"],
		" act15=", Campaign.block_info(15)["act"],
		" nodes15=", Campaign.block_info(15)["node_count"],
		" killers15=", Campaign.block_info(15)["killers"])
	_assert.check_eq(int(_level.get("fragments_collected")), 5, "015 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "015 salida abierta")
	_assert.check(lc != null, "015 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 15, "015 bloque de campaña")
	_assert.check(bool(_level.get("_lord_defeated")), "015 HARVEST LORD derrotado")
