extends Node
## Prueba headless del Bloque 005 (THE NETWORK): estructura
## (4 nodos en malla, 2 drones Scout + 2 Hunters ACTIVOS desde el
## inicio), bloqueo por enlace (sin vecino completado no hay
## hackeo; el UPLINK NodeH exige D y F), complecion en orden de
## red B -> D -> F -> H por la UI del nivel, alerta de rastro a
## los Hunters con 2 nodos, codigo final de 4 fragmentos y
## complecion del bloque en la campana.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_05.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST5 start player=", _player.global_position)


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
		"block_sequence", "transaction_routing":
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


func _try_node(by_name: Dictionary, key: String) -> void:
	var n = by_name[key]
	_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var drones := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 4, "005 nodos")
	_assert.check_eq(drones.size(), 4, "005 enemigos electrónicos")
	var network = _level.get("_network")
	var hunters: Array = _level.get("_hunters")
	print("TEST5 nodes=", nodes.size(), " drones=", drones.size(),
		" hunters=", hunters.size(),
		" hunter1_active=", hunters[0].get("active") if hunters.size() > 0 else "?",
		" hunter2_active=", hunters[1].get("active") if hunters.size() > 1 else "?",
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	print("TEST5 time_limit=", by_name["NodeB"].get("time_limit"),
		" reachable_start=", network.reachable_nodes(),
		" can_hack_D_start=", network.can_hack("NodeD"),
		" can_hack_H_start=", network.can_hack("NodeH"))
	# Sin enlace: intentar NodeD y NodeH al inicio no abre puzzle.
	_try_node(by_name, "NodeD")
	print("TEST5 denied_D_puzzle=", _level.get("_puzzle") == null,
		" nodeD_state=", by_name["NodeD"].state)
	_try_node(by_name, "NodeH")
	print("TEST5 denied_H_puzzle=", _level.get("_puzzle") == null,
		" nodeH_state=", by_name["NodeH"].state)
	# Orden de red: B (hash) -> D (block_sequence) -> F (hash) -> H.
	_try_node(by_name, "NodeB")
	_solve_current_puzzle()
	print("TEST5 after_B_fragments=", _level.get("fragments_collected"),
		" reachable=", network.reachable_nodes(),
		" links_lit=", network.links_lit(),
		" hunters_alerted=", network.hunters_alerted())
	_try_node(by_name, "NodeD")
	_solve_current_puzzle()
	print("TEST5 after_D_fragments=", _level.get("fragments_collected"),
		" hunter_boosted=", _level.get("_hunter_boosted"),
		" hunter_chase=", hunters[0].get("chase_speed") if hunters.size() > 0 else -1,
		" can_hack_H_after_D=", network.can_hack("NodeH"))
	# El pulso de un Hunter expulsa al jugador de un escondite.
	var spot = null
	for s in get_tree().get_nodes_in_group("hiding_spots"):
		if String(s.get("spot_id")) == "mesa_centro_sur":
			spot = s
	_player.global_position = spot.global_position + Vector3(0, 0.95, 0.5)
	_level._try_interact()
	var was_hiding: bool = _player.get("is_hiding")
	hunters[0].global_position = spot.global_position + Vector3(1.5, 1.2, 0)
	var flushed: bool = hunters[0].update_flush(1.3)
	print("TEST5 hiding_before_flush=", was_hiding,
		" flushed=", flushed,
		" hiding_after=", _player.get("is_hiding"))
	_try_node(by_name, "NodeF")
	_solve_current_puzzle()
	print("TEST5 after_F_fragments=", _level.get("fragments_collected"),
		" can_hack_H_after_F=", network.can_hack("NodeH"),
		" integrity=", snappedf(network.integrity(), 0.01))
	_try_node(by_name, "NodeH")
	_solve_current_puzzle()
	print("TEST5 fragments=", _level.get("fragments_collected"),
		" code_ready=", _level.get("_code_ready"),
		" network_complete=", network.is_complete(),
		" summary=", network.summary())
	# Codigo final de 4 fragmentos en la puerta del este (planta).
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	print("TEST5 final_options=", fz.options.size() if fz else -1)
	if fz:
		for frag in ["2A", "8F", "C4", "71"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST5 exit_open=", _level.get("_exit_open"),
		" exit_y=", portal.global_position.y)
	var lc = _level.get("_campaign")
	print("TEST5 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene5=", Campaign.block_info(5)["scene"],
		" nodes5=", Campaign.node_count_for_block(5),
		" tier5=", Campaign.tier_for_block(5))
	_assert.check_eq(int(_level.get("fragments_collected")), 4, "005 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "005 salida abierta")
	_assert.check(lc != null, "005 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 5, "005 bloque de campaña")
	# Tarea 3 (Fase 1.5): el Director usa el orden de nodos DEL
	# BLOQUE 005 (B->D->F->H), no el del 001: tras B vigila D y,
	# con B/D/F completados, vigila el UPLINK H.
	var d5 = _level.get_node_or_null("ThreatDirector")
	d5.reset_stats()
	d5.register_puzzle_completed("NodeB", 5.0)
	var m5: Dictionary = d5.evaluate_adaptations()
	_assert.check_eq(String(m5.get("guard_node_id", "")), "NodeD", "005 Director siguiente nodo tras B")
	d5.register_puzzle_completed("NodeD", 5.0)
	d5.register_puzzle_completed("NodeF", 5.0)
	var m5b: Dictionary = d5.evaluate_adaptations()
	_assert.check_eq(String(m5b.get("guard_node_id", "")), "NodeH", "005 Director siguiente nodo es H")
