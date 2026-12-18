extends Node
## Prueba headless del Bloque 011 (THE TRADING FLOOR):
## estructura (4 nodos, 5 enemigos electronicos: 3 Scout +
## 2 Hunters, 3 consolas de distraccion, la PEACEMAKER),
## caos sonoro (distraccion que suena y tapa, timbre que el
## nivel consume), la PEACEMAKER recogida y disparada (ruido
## extremo, dron incapacitado), 4 nodos resueltos por la UI
## (block_sequence dominante a velocidad + hash), pulso
## Hunter y codigo final que abre la salida sin killer.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_11.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST11 start player=", _player.global_position)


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
		"block_sequence":
			var ids: Array = []
			for i in pz.options.size():
				ids.append(int(pz.options[i]["id"]))
			ids.sort()
			for h in ids:
				for i in pz.options.size():
					if int(pz.options[i]["id"]) == h:
						_level._on_puzzle_option(i)


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 4, "011 nodos")
	_assert.check_eq(enemies.size(), 5, "011 enemigos electrónicos")
	var sys = _level.get("_trade_sys")
	var hunters: Array = _level.get("_hunters")
	print("TEST11 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(),
		" trading_controls=", get_tree().get_nodes_in_group("trading_controls").size(),
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	# Consola de distraccion D: campana falsa que suena en NodeD.
	var bell_d = null
	for c in get_tree().get_nodes_in_group("trading_controls"):
		if String(c.get("control_id")) == "bell_d":
			bell_d = c
	_player.global_position = bell_d.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	print("TEST11 distraction_ringing=", sys.ringing_sector(),
		" masked_d=", sys.is_masked("NodeD"), " masked_b=", sys.is_masked("NodeB"),
		" bell_event=", sys.consume_bell_event(),
		" distractions=", sys.distractions_used)
	sys.tick(9.0)  # la distraccion expira (8 s)
	print("TEST11 distraction_expired=", sys.ringing_sector() == "",
		" ready_again=", sys.distraction_ready() == false)
	# La PEACEMAKER: recogerla en el pasillo oeste y disparar.
	var pickup = get_tree().get_first_node_in_group("peacemaker_pickup")
	_player.global_position = pickup.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	print("TEST11 pm_collected=", _level.get("_has_pm"),
		" chamber=", _level.get("_pm").get("ammo_in_chamber"))
	var scout = null
	for d in enemies:
		if String(d.name) == "DroneScout1":
			scout = d
	scout.global_position = _player.global_position + Vector3(3, 0.5, 0)
	_level._apply_trading(0.1)  # el arma sigue al jugador (tick fisico)
	_level._try_peacemaker_fire()
	print("TEST11 pm_fired_target_down=", scout.get("incapacitated"),
		" chamber_after=", _level.get("_pm").get("ammo_in_chamber"))
	# Los 4 nodos por la UI (block_sequence dominante + hash).
	for key in ["NodeB", "NodeD", "NodeF", "NodeH"]:
		var n = by_name[key]
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_level._try_interact()
		_solve_current_puzzle()
		print("TEST11 node_done ", key, "=", n.is_completed(),
			" fragments=", _level.get("fragments_collected"))
	print("TEST11 floor_armed=", sys.floor_armed,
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
	print("TEST11 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final de 4 fragmentos: la salida se abre (sin killer).
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["3F", "9A", "C7", "2D"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST11 exit_open=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST11 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene11=", Campaign.block_info(11)["scene"],
		" director_tier11=", Campaign.block_info(11)["director_tier"],
		" unlock11=", Campaign.block_info(11)["unlock"])
	_assert.check_eq(int(_level.get("fragments_collected")), 4, "011 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "011 salida abierta")
	_assert.check(lc != null, "011 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 11, "011 bloque de campaña")
