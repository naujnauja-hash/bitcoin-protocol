extends Node
## Prueba headless del Bloque 016 (PROOF OF WORK): estructura
## (5 nodos, 5 enemigos electronicos: 3 Scout + 2 Hunters,
## 3 controles de caldera), el rugido rotativo con cobertura,
## el sobrecalentamiento que el propio nivel deniega, la
## ventilacion manual que baja el calor, los 5 nodos Hash
## resueltos por la UI (28 s: temporizadores al limite), las
## calderas estabilizadas, pulso Hunter y codigo final de
## 5 fragmentos que abre la salida sin killer.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_16.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST16 start player=", _player.global_position)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 3.0 and not _reported:
		_reported = true
		_run_checks()
		_assert.finish()


func _solve_node(by_name: Dictionary, key: String) -> void:
	var sys = _level.get("_pow_sys")
	if sys.is_venting():
		sys.tick(ProofOfWorkSystem.VENT_SECONDS + 1.0)
		_level._apply_pow(0.05)
	var n = by_name[key]
	_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	var pz = _level.get("_puzzle")
	if pz != null and pz.puzzle_type == "hash":
		_level._on_puzzle_option(pz.correct_index)
	print("TEST16 node_done ", key, "=", n.is_completed(),
		" fragments=", _level.get("fragments_collected"))


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 5, "016 nodos")
	_assert.check_eq(enemies.size(), 5, "016 enemigos electrónicos")
	var sys = _level.get("_pow_sys")
	var hunters: Array = _level.get("_hunters")
	print("TEST16 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(),
		" boiler_controls=", get_tree().get_nodes_in_group("boiler_controls").size(),
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	print("TEST16 node_time_limit=", by_name["NodeB"].get("time_limit"))
	# Rugido inicial en NodeB con cobertura solo en su sector.
	print("TEST16 roaring=", sys.roaring_sector(),
		" cover_b=", sys.noise_cover("NodeB"),
		" cover_d=", sys.noise_cover("NodeD"))
	_level._apply_pow(0.05)
	print("TEST16 roar_event_consumed=", sys.consume_roar_event() == "")
	# Sobrecalentamiento: 80 de calor + explosion = ventilacion.
	sys.heat = 80.0
	sys.register_explosion()
	print("TEST16 venting=", sys.is_venting(),
		" can_hack_b=", sys.can_hack("NodeB"),
		" overheats=", sys.overheats)
	_player.global_position = by_name["NodeB"].global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	print("TEST16 vent_denied_by_level=", _level.get("_active_node") == null,
		" puzzle_open=", _level.get("_puzzle") != null)
	# La ventilacion expira y el calor cae a 40.
	sys.tick(ProofOfWorkSystem.VENT_SECONDS + 1.0)
	_level._apply_pow(0.05)
	print("TEST16 vent_done=", not sys.is_venting(),
		" heat_after=", int(round(sys.heat)),
		" can_hack_b=", sys.can_hack("NodeB"))
	# Control de caldera del oeste: ventilacion manual -35.
	var vent_west = null
	for c in get_tree().get_nodes_in_group("boiler_controls"):
		if String(c.get("control_id")) == "vent_west":
			vent_west = c
	_player.global_position = vent_west.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	print("TEST16 manual_vent_heat=", int(round(sys.heat)),
		" vents=", sys.vents_used,
		" cooldown_blocks=", not sys.vent_ready())
	# Los 5 nodos Hash por la UI (el cuarto vuelve a disparar
	# la ventilacion; _solve_node la espera antes del quinto).
	for key in ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]:
		_solve_node(by_name, key)
	print("TEST16 stabilized=", sys.stabilized,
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
	print("TEST16 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final de 5 fragmentos: la salida se abre (sin killer).
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["4E", "B1", "8C", "2F", "6A"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST16 exit_open=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST16 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene16=", Campaign.block_info(16)["scene"],
		" director_tier16=", Campaign.block_info(16)["director_tier"],
		" act16=", Campaign.block_info(16)["act"],
		" nodes16=", Campaign.block_info(16)["node_count"],
		" killers16=", Campaign.block_info(16)["killers"].size())
	_assert.check_eq(int(_level.get("fragments_collected")), 5, "016 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "016 salida abierta")
	_assert.check(lc != null, "016 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 16, "016 bloque de campaña")
