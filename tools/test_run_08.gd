extends Node
## Prueba headless del Bloque 008 (THE UPLINK): estructura
## (4 nodos, 5 drones: 3 Scout + 2 Hunters activos, 2
## AUDITORES, la GHOST en el suelo y la antena), auditor que
## detecta y reporta la posicion vista, EMP que aturde al
## auditor sin incapacitarlo, auditoria despachada al nodo
## completado, la GHOST recogida que incapacita a un auditor,
## NodeH bloqueado con la ventana cerrada, 4 nodos resueltos
## por la UI (nonce dominante), codigo final de 4 fragmentos
## y salida abierta sin killer — cierra el Acto II.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_08.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST8 start player=", _player.global_position)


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
			var idx := 0
			for i in pz.options.size():
				if int(pz.options[i]["delta"]) == 1:
					idx = i
			var guard := 0
			while _level.get("_puzzle") != null and guard < 600:
				_level._on_puzzle_option(idx)
				guard += 1


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 4, "008 nodos")
	_assert.check_eq(enemies.size(), 7, "008 enemigos electrónicos")
	var sys = _level.get("_up_sys")
	var hunters: Array = _level.get("_hunters")
	var auditors: Array = _level.get("_auditors")
	print("TEST8 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(), " auditors=", auditors.size(),
		" ghost_pickup=", get_tree().get_nodes_in_group("ghost_pickup").size(),
		" dish=", _level.get_node_or_null("UplinkDish") != null,
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var aud = auditors[0]
	# El auditor ve al jugador a plena vista y reporta la
	# posicion VISTA tras llenar su deteccion.
	aud.global_position = Vector3(-14, 0, -12)
	var seen_pos := Vector3(-16, 0.95, -14)
	var last: Dictionary = {}
	var any_reported := false
	for i in 5:
		last = aud.observe(seen_pos, 0.0, 0.5, 1.0)
		if bool(last.get("reported")):
			any_reported = true
	print("TEST8 auditor_seen=", last.get("seen"), " reported=", any_reported,
		" report_is_seen_pos=", aud.last_seen_position.distance_to(seen_pos) < 0.01)
	# Ocultacion total: dentro de un escondite no ve nada.
	var hidden: Dictionary = aud.observe(seen_pos, 1.0, 1.0, 1.0)
	print("TEST8 auditor_blind_to_hidden=", not bool(hidden.get("seen")))
	# EMP junto al auditor: equipo aturdido, NO incapacitado.
	_player.global_position = aud.global_position + Vector3(1.5, 0.95, 0)
	_level._try_emp()
	print("TEST8 emp_auditor_disabled=", aud.get("disabled"),
		" not_incapacitated=", not bool(aud.get("incapacitated")))
	aud.disable_for(0.01)
	# Ventana cerrada: el nucleo H no responde.
	sys.tick(30.0)
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	var nh = by_name["NodeH"]
	_player.global_position = nh.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	print("TEST8 uplink_denied_closed=", _level.get("_puzzle") == null,
		" window_open=", sys.is_window_open())
	sys.tick(25.0)
	print("TEST8 window_reopened=", sys.is_window_open())
	# Recoger la GHOST en el pasillo oeste y disparar a un
	# auditor: queda incapacitado (secuaz, no el Banco).
	var pickup = get_tree().get_first_node_in_group("ghost_pickup")
	_player.global_position = pickup.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	print("TEST8 ghost_collected=", _level.get("_has_ghost"),
		" pickup_done=", pickup.get("collected"))
	var aud2 = auditors[1]
	aud2.global_position = _player.global_position + Vector3(3, 0, 0)
	# En juego el nivel sincroniza el arma con el jugador cada
	# tick; tras los teletransportes de la prueba se sincroniza
	# a mano antes de disparar.
	_level.get_node_or_null("GhostWeapon").global_position = _player.global_position
	_level._try_ghost_fire()
	print("TEST8 ghost_fired_down=", aud2.get("incapacitated"),
		" chamber=", _level.get_node_or_null("GhostWeapon").get("ammo_in_chamber"))
	# Resolver los 4 nodos por la UI (nonce en B/D/H, hash
	# en F): cada complecion despacha una auditoria al nodo.
	for key in ["NodeB", "NodeD", "NodeF", "NodeH"]:
		var n = by_name[key]
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_level._try_interact()
		_solve_current_puzzle()
	print("TEST8 fragments=", _level.get("fragments_collected"),
		" audits=", sys.audits_dispatched,
		" audit_at_last_node=", sys.audit_position.distance_to(by_name["NodeH"].global_position) < 0.01,
		" armed=", sys.uplink_armed,
		" hunter_boosted=", _level.get("_hunter_boosted"),
		" code_ready=", _level.get("_code_ready"))
	# El pulso de un Hunter sigue expulsando de los escondites.
	var spot = null
	for sp in get_tree().get_nodes_in_group("hiding_spots"):
		if String(sp.get("spot_id")) == "mesa_centro_sur":
			spot = sp
	_player.global_position = spot.global_position + Vector3(0, 0.95, 0.5)
	_level._try_interact()
	var was_hiding: bool = _player.get("is_hiding")
	hunters[0].global_position = spot.global_position + Vector3(1.5, 1.2, 0)
	var flushed: bool = hunters[0].update_flush(1.3)
	print("TEST8 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final de 4 fragmentos: sin killer, la salida se abre.
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["6D", "2F", "B8", "93"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST8 exit_open=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST8 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene8=", Campaign.block_info(8)["scene"],
		" unlock8=", Campaign.block_info(8)["unlock"],
		" director_tier8=", Campaign.block_info(8)["director_tier"])
	_assert.check_eq(int(_level.get("fragments_collected")), 4, "008 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "008 salida abierta")
	_assert.check(lc != null, "008 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 8, "008 bloque de campaña")
