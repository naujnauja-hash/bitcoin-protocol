extends Node
## Prueba headless del Bloque 018 (THE DECISION CHAMBER):
## el capitulo doble del poder visible en secuencia.
## Estructura (5 nodos key_chain a 45 s, 3 Scout + 2 Hunter
## + THE SENTENCE + 2 Auditores = 8 enemigos electronicos,
## 5 controles de la camara), el sistema puro
## (reescritura con retardo de tramite, canales cegados,
## descenso, firma completada que sella un sector y firma
## interrumpida por ruido), y el nivel integrado: codigo
## bloqueado sin la caida del Tecnocrata, cegar canales por
## los controles, descenso, caida por la silla, entrada del
## Presidente, los 5 nodos por la UI, codigo reconstruido
## que derriba al Presidente y abre la salida, pulso Hunter.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_18.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST18 start player=", _player.global_position)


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
		print("TEST18 node_no_puzzle ", key)
		return
	for piece in ["9C", "41", "E7", "02"]:
		for i in pz.options.size():
			if String(pz.options[i]["id"]) == piece:
				_level._on_puzzle_option(i)
	print("TEST18 node_done ", key, "=", n.is_completed(),
		" fragments=", _level.get("fragments_collected"))


func _control_by_id(cid: String) -> Node3D:
	for c in get_tree().get_nodes_in_group("decision_controls"):
		if String(c.get("control_id")) == cid:
			return c
	return null


func _use_control(cid: String) -> void:
	var ctl = _control_by_id(cid)
	_player.global_position = ctl.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()


func _test_pure_system() -> void:
	var sys := DecisionChamberSystem.new()
	# Retardo de tramite: la posicion registrada no se
	# conoce hasta DELAY_SECONDS despues, y es la pasada.
	sys.register_event(Vector3(5, 0, 5))
	var known_now: bool = sys.has_known_position()
	sys.tick(DecisionChamberSystem.DELAY_SECONDS + 0.5)
	print("TEST18 pure_delayed_unknown_then_known=", not known_now,
		" known=", sys.has_known_position(),
		" known_pos=", sys.known_position())
	# Reescritura: a los 20 s cae el primer efecto en
	# rotacion (node_deny sobre NodeB) y deniega su hackeo.
	sys.tick(DecisionChamberSystem.REWRITE_INTERVAL)
	var ev: Dictionary = sys.consume_rewrite_event()
	print("TEST18 pure_rewrite_kind=", String(ev.get("kind", "")),
		" sector=", String(ev.get("sector", "")),
		" deny_blocks_hack=", not sys.can_hack("NodeB"),
		" interval=", sys.effective_rewrite_interval())
	sys.tick(DecisionChamberSystem.NODE_DENY_SECONDS + 0.5)
	print("TEST18 pure_deny_expired=", sys.can_hack("NodeB"))
	# Sin descenso no hay caida del Tecnocrata.
	print("TEST18 pure_fall_without_descent=", sys.defeat_technocrat() == "")
	# Canales: +8 s por canal; con 3, descenso.
	sys.blind_channel("a")
	var interval_1: float = sys.effective_rewrite_interval()
	sys.blind_channel("b")
	sys.blind_channel("c")
	print("TEST18 pure_blind_interval_1=", interval_1,
		" interval_3=", sys.effective_rewrite_interval(),
		" descended=", sys.technocrat_descended)
	print("TEST18 pure_fall=", sys.defeat_technocrat(),
		" president_entered=", sys.president_entered,
		" can_reconstruct=", sys.can_reconstruct_code())
	# Firma interrumpida por ruido: debil no, lejos no,
	# fuerte y cerca si.
	sys.tick(DecisionChamberSystem.SIGN_INTERVAL + 0.1)
	var signing_1: bool = sys.is_signing()
	var weak: bool = sys.report_noise(0.5, 5.0)
	var far: bool = sys.report_noise(0.9, 20.0)
	var near: bool = sys.report_noise(0.9, 10.0)
	print("TEST18 pure_signing=", signing_1,
		" weak_no=", not weak, " far_no=", not far,
		" near_interrupts=", near,
		" interrupted_count=", sys.signatures_interrupted)
	# Firma completada: promulga y sella NodeB en rotacion.
	sys.tick(DecisionChamberSystem.SIGN_INTERVAL + 0.1)
	sys.tick(DecisionChamberSystem.SIGN_SECONDS + 0.1)
	print("TEST18 pure_measure_sector=", sys.consume_measure_event(),
		" sealed=", sys.sealed_sector(),
		" seal_blocks_hack=", not sys.can_hack("NodeB"),
		" signatures_completed=", sys.signatures_completed)
	sys.tick(DecisionChamberSystem.SEAL_SECONDS + 0.5)
	print("TEST18 pure_seal_expired=", sys.can_hack("NodeB"),
		" president_fall=", sys.defeat_president_by_code(),
		" president_defeated=", sys.president_defeated)


func _run_checks() -> void:
	_test_pure_system()
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 5, "018 nodos")
	_assert.check_eq(enemies.size(), 8, "018 enemigos electrónicos")
	var sys = _level.get("_dc_sys")
	var hunters: Array = _level.get("_hunters")
	var sentence = _level.get_node_or_null("Sentence")
	var president = _level.get_node_or_null("President")
	var technocrat = _level.get_node_or_null("Technocrat")
	print("TEST18 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(),
		" decision_controls=", get_tree().get_nodes_in_group("decision_controls").size(),
		" auditors=", get_tree().get_nodes_in_group("auditors").size(),
		" sentence=", sentence != null, " sentence_is_minion_not_killer=", sentence != null and not Campaign.KILLERS.has("sentence"),
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	print("TEST18 node_time_limit=", by_name["NodeB"].get("time_limit"),
		" puzzles=", by_name["NodeB"].get("puzzle_type"), "/",
		by_name["NodeK"].get("puzzle_type"),
		" president_hidden_before=", president != null and not president.visible,
		" frank_upgrade=", int(_player.get_node_or_null("Frankenstein").get("upgrade_level")))
	# CODIGO BLOQUEADO sin la caida del Tecnocrata: con los
	# fragmentos listos, el panel de la puerta no responde.
	_level.set("_code_ready", true)
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	print("TEST18 code_blocked_without_technocrat=", _level.get("_final_puzzle") == null,
		" exit_open=", _level.get("_exit_open"))
	_level.set("_code_ready", false)
	# Cegar los 3 canales por los controles del nivel: el
	# Tecnocrata desciende en persona a su mesa.
	_use_control("blind_west")
	_use_control("blind_east")
	_use_control("blind_hall")
	print("TEST18 channels_blinded=", sys.channels_blinded,
		" descended=", sys.technocrat_descended,
		" body_descended=", bool(technocrat.get("descended")))
	# La silla registra su caida y entra el Presidente.
	_use_control("operator_chair")
	var lc = _level.get("_campaign")
	print("TEST18 technocrat_defeated=", _level.get("_tech_defeated"),
		" campaign_technocrat=", lc.is_killer_defeated("technocrat"),
		" president_entered=", sys.president_entered,
		" president_visible=", president.visible)
	# Firma completada por el sistema del nivel: sella un
	# sector en rotacion (el primero, NodeB).
	sys.tick(DecisionChamberSystem.SIGN_INTERVAL + 0.1)
	sys.tick(DecisionChamberSystem.SIGN_SECONDS + 0.1)
	print("TEST18 level_measure_sealed=", sys.sealed_sector(),
		" seal_blocks_hack=", not sys.can_hack("NodeB"),
		" signatures_completed=", sys.signatures_completed)
	sys.tick(DecisionChamberSystem.SEAL_SECONDS + 0.5)
	# Firma interrumpida por ruido fuerte cerca de el.
	sys.tick(DecisionChamberSystem.SIGN_INTERVAL + 0.1)
	var was_signing: bool = sys.is_signing()
	_level._emit_noise("peacemaker", president.global_position + Vector3(2, 0, 0), 1.0)
	print("TEST18 level_signing=", was_signing,
		" interrupted_by_noise=", not sys.is_signing(),
		" interrupted_count=", sys.signatures_interrupted)
	# Los 5 nodos key_chain por la UI.
	for key in ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]:
		_solve_node(by_name, key)
	print("TEST18 code_ready=", _level.get("_code_ready"))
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
	print("TEST18 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final reconstruido: derriba al Presidente
	# (pilar firmante) y abre la salida.
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["3A", "F7", "08", "C9", "5E"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST18 exit_open=", _level.get("_exit_open"),
		" president_defeated=", _level.get("_pres_defeated"),
		" campaign_president=", lc.is_killer_defeated("president"),
		" block_killers_down=", lc.block_killers_defeated(18))
	print("TEST18 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene18=", Campaign.block_info(18)["scene"],
		" director_tier18=", Campaign.block_info(18)["director_tier"],
		" act18=", Campaign.block_info(18)["act"],
		" nodes18=", Campaign.block_info(18)["node_count"],
		" killers18=", Campaign.block_info(18)["killers"])
	_assert.check_eq(int(_level.get("fragments_collected")), 5, "018 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "018 salida abierta")
	_assert.check(lc != null, "018 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 18, "018 bloque de campaña")
	_assert.check(lc != null and lc.block_killers_defeated(18), "018 ambos killers derrotados en campaña")
