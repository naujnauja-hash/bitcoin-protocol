extends Node
## Prueba headless del Bloque 006 (THE PACKET HALL): estructura
## (4 nodos, 5 drones: 3 Scout + 2 Hunters activos, jefe,
## 6 controles, 2 compuertas, esclusa), intercepcion aprendida
## por ruta repetida, redireccion de compuertas, aturdimiento
## del visor por EMP, patron de flujo rastreable, senuelo de
## esclusa, salida bloqueada con el jefe libre, trafico
## inundado que degrada la intercepcion y cierre de la esclusa
## con el pilar "senal" en la campana.

var _level: Node
var _player: Node3D
var _boss: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_06.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	_boss = _level.get_node_or_null("Broadcaster")
	print("TEST6 start player=", _player.global_position, " boss=", _boss.global_position if _boss else Vector3.ZERO)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 3.0 and not _reported:
		_reported = true
		_run_checks()
		_assert.finish()


func _find_control(cid: String) -> Node3D:
	for c in get_tree().get_nodes_in_group("packet_controls"):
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
		"transaction_routing", "block_sequence":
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
	_assert.check_eq(nodes.size(), 4, "006 nodos")
	_assert.check_eq(drones.size(), 5, "006 enemigos electrónicos")
	var sys = _level.get("_caster_sys")
	var hunters: Array = _level.get("_hunters")
	print("TEST6 nodes=", nodes.size(), " drones=", drones.size(),
		" hunters=", hunters.size(),
		" controls=", get_tree().get_nodes_in_group("packet_controls").size(),
		" boss=", _boss != null,
		" gates=", _level.get_node_or_null("GateWest") != null, "/",
		_level.get_node_or_null("GateEast") != null,
		" airlock_panel=", _level.get_node_or_null("AirlockDoorPanel") != null,
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	# Aprendizaje de ruta: repetir la ventana oeste la convierte
	# en su punto de intercepcion, aunque el jugador este lejos.
	sys.register_route_use("ventana_oeste_z16")
	sys.register_route_use("ventana_oeste_z16")
	var fav_point: String = sys.begin_intercept(Vector3(24, 0, 10))
	print("TEST6 learned_intercept=", fav_point,
		" target_source=", sys.boss_target()["source"])
	sys.end_intercept()
	# Redireccion de compuertas del jefe: cierra la del lado este.
	var redirected: bool = sys.redirect_gates(Vector3(20, 0, 0))
	_level._update_packet_visuals()
	print("TEST6 redirect=", redirected,
		" gate_east_closed=", sys.is_gate_closed("gate_east"),
		" gate_west_closed=", sys.is_gate_closed("gate_west"),
		" panel_visible=", _level.get_node_or_null("GateEast").visible)
	sys.toggle_gate("gate_east")
	_level._update_packet_visuals()
	print("TEST6 player_reopened_gate=", not sys.is_gate_closed("gate_east"))
	# Visor: un EMP cercano aturde; uno lejano, no.
	var far_stun: bool = sys.try_stun(_boss.global_position + Vector3(20, 0, 0), _boss.global_position)
	var near_stun: bool = sys.try_stun(_boss.global_position + Vector3(2, 0, 0), _boss.global_position)
	print("TEST6 stun_far=", far_stun, " stun_near=", near_stun,
		" stunned=", sys.is_stunned(), " speed_mult=", sys.boss_speed_mult())
	sys.tick(99.0)
	# Senuelo de esclusa: su objetivo es un punto DENTRO de la esclusa.
	_use_control(_find_control("decoy_airlock"))
	var tgt: Dictionary = sys.boss_target()
	print("TEST6 decoy_target=", tgt.get("source"), " pos=", tgt.get("position"),
		" in_airlock=", BroadcasterSystem.is_in_airlock(tgt.get("position")))
	# Cierre sin trafico inundado: no debe funcionar.
	_use_control(_find_control("lock_airlock"))
	print("TEST6 lock_without_traffic=", sys.defeated)
	# Resolver los 4 nodos por la UI del nivel, en orden canonico
	# (patron rastreable): routing x3 + key_chain.
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	for key in ["NodeB", "NodeD", "NodeF", "NodeH"]:
		var n = by_name[key]
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_level._try_interact()
		_solve_current_puzzle()
	print("TEST6 fragments=", _level.get("fragments_collected"),
		" pattern_traceable=", sys.pattern_traceable(),
		" traffic_flooded=", sys.traffic_flooded,
		" hunter_boosted=", _level.get("_hunter_boosted"),
		" code_ready=", _level.get("_code_ready"))
	# Con el trafico inundado su intercepcion se degrada al centro.
	var degraded: String = sys.begin_intercept(Vector3(24, 0, -23))
	print("TEST6 degraded_intercept=", degraded,
		" redirect_fails=", not sys.redirect_gates(Vector3(20, 0, 0)))
	sys.end_intercept()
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
	print("TEST6 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo reconstruido con el jefe libre: la salida NO se abre.
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["9D", "3E", "7B", "A6"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST6 exit_blocked_by_boss=", not bool(_level.get("_exit_open")))
	# El jefe entra en la esclusa (su senuelo lo llevaria alli) y
	# el jugador la cierra desde el control exterior.
	_boss.global_position = BroadcasterSystem.airlock_center()
	_use_control(_find_control("lock_airlock"))
	print("TEST6 locked=", sys.defeated, " boss_defeated=", _boss.get("defeated"),
		" airlock_panel_y=", snappedf(float(_level.get_node_or_null("AirlockDoorPanel").position.y), 0.01),
		" exit_open_after_lock=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST6 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene6=", Campaign.block_info(6)["scene"],
		" killer_in_campaign=", lc.is_killer_defeated("broadcaster") if lc else false,
		" pillars_lost=", lc.pillars_lost() if lc else [])
	_assert.check_eq(int(_level.get("fragments_collected")), 4, "006 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "006 salida abierta")
	_assert.check(lc != null, "006 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 6, "006 bloque de campaña")
	_assert.check(lc != null and lc.is_killer_defeated("broadcaster"), "006 killer broadcaster en campaña")
