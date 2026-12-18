extends Node
## Prueba headless del Bloque 009 (MONETARY CONTROL):
## estructura (4 nodos, 5 drones: 3 Scout + 2 Hunters
## activos, 2 AUDITORES, THE OIL KING y 4 controles de la
## camara), auditor que detecta y reporta, sector congelado
## que niega su nodo, el Rey despachado a auditar el nodo
## completado, calendario revelado con Hash + Routing, pico
## falso de reserva que lo atrae, 4 nodos resueltos por la UI
## (hash + routing combinados), codigo reconstruido con la
## salida SELLADA por el Rey libre, y su caida por la consola
## de liquidacion con el dentro de la reserva — pilar
## "energia" en la campana y el Acto III abierto.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_09.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST9 start player=", _player.global_position)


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
		"transaction_routing", "block_sequence":
			var order: Array = []
			for i in pz.options.size():
				order.append([String(pz.options[i]["id"]), i])
			order.sort()
			for pair in order:
				_level._on_puzzle_option(int(pair[1]))


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 4, "009 nodos")
	_assert.check_eq(enemies.size(), 7, "009 enemigos electrónicos")
	var sys = _level.get("_oil_sys")
	var hunters: Array = _level.get("_hunters")
	var auditors: Array = _level.get("_auditors")
	var king = _level.get_node_or_null("OilKing")
	print("TEST9 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(), " auditors=", auditors.size(),
		" oil_controls=", get_tree().get_nodes_in_group("oil_controls").size(),
		" king=", king != null,
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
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
	print("TEST9 auditor_seen=", last.get("seen"), " reported=", any_reported,
		" report_is_seen_pos=", aud.last_seen_position.distance_to(seen_pos) < 0.01)
	# EMP junto al auditor: equipo aturdido, NO incapacitado.
	_player.global_position = aud.global_position + Vector3(1.5, 0.95, 0)
	_level._try_emp()
	print("TEST9 emp_auditor_disabled=", aud.get("disabled"),
		" not_incapacitated=", not bool(aud.get("incapacitated")))
	aud.disable_for(0.01)
	# Sector B congelado: su nodo no responde. Al pasar la
	# ranura, la energia vuelve.
	sys.tick(6.0)
	var nb = by_name["NodeB"]
	_player.global_position = nb.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	print("TEST9 frozen_denied=", _level.get("_puzzle") == null,
		" frozen_b=", sys.is_frozen("B"))
	sys.tick(24.0)
	print("TEST9 b_powered_again=", sys.can_hack("NodeB"),
		" slot=", sys.current_sector())
	# Resolver NodeB (hash): el Rey queda despachado a
	# auditar la posicion DEL NODO.
	_level._try_interact()
	_solve_current_puzzle()
	var kt: Dictionary = sys.king_target()
	print("TEST9 king_audit_source=", kt["source"],
		" king_target_is_node=", Vector3(kt["position"]).distance_to(nb.global_position) < 0.01,
		" king_has_target=", king.get("has_target"))
	# Pico falso de reserva: manda sobre la auditoria y cae
	# dentro del rectangulo de la reserva.
	var spike_ctl = null
	for c in get_tree().get_nodes_in_group("oil_controls"):
		if String(c.get("control_id")) == "decoy_reserve":
			spike_ctl = c
	_player.global_position = spike_ctl.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	kt = sys.king_target()
	print("TEST9 spike_source=", kt["source"],
		" spike_in_reserve=", OilKingSystem.is_in_reserve(Vector3(kt["position"])))
	sys.clear_spike()
	# Resolver el resto (routing en D/H, hash en F): el
	# calendario queda revelado y la liquidacion lista.
	for key in ["NodeD", "NodeF", "NodeH"]:
		var n = by_name[key]
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_level._try_interact()
		_solve_current_puzzle()
	print("TEST9 fragments=", _level.get("fragments_collected"),
		" audits=", sys.audits_dispatched,
		" revealed=", sys.calendar_revealed,
		" settlement_ready=", sys.settlement_ready,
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
	print("TEST9 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final de 4 fragmentos con el Rey libre: la
	# salida NO se abre.
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["A7", "3C", "E9", "5B"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST9 exit_blocked_by_king=", not bool(_level.get("_exit_open")),
		" code_solved=", _level.get("_code_solved"))
	# La caida: el Rey dentro de la reserva y el corte desde
	# la consola de liquidacion — la salida se abre y el
	# pilar "energia" cae en la campana.
	king.global_position = Vector3(19.5, 0, -22.5)
	var settle_ctl = null
	for c in get_tree().get_nodes_in_group("oil_controls"):
		if String(c.get("control_id")) == "settlement_console":
			settle_ctl = c
	_player.global_position = settle_ctl.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	var lc = _level.get("_campaign")
	print("TEST9 king_defeated=", _level.get("_king_defeated"),
		" sys_defeated=", sys.defeated, " manual=", sys.manual_mode,
		" exit_open=", _level.get("_exit_open"),
		" pillar_energia=", lc.is_killer_defeated("oil_king"),
		" pillars_lost=", lc.pillars_lost())
	print("TEST9 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene9=", Campaign.block_info(9)["scene"],
		" director_tier9=", Campaign.block_info(9)["director_tier"])
	_assert.check_eq(int(_level.get("fragments_collected")), 4, "009 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "009 salida abierta")
	_assert.check(lc != null, "009 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 9, "009 bloque de campaña")
	_assert.check(bool(_level.get("_king_defeated")), "009 OIL KING derrotado")
