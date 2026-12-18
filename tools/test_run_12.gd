extends Node
## Prueba headless del Bloque 012 (THE BOARDROOM): estructura
## (4 nodos, 7 enemigos electronicos: 3 Scout + 2 Hunters +
## 2 Auditores, 4 controles de junta, el Broker), el expediente
## que sube con los nodos y se tritura, los niveles de
## autorizacion (MEDIO inspecciona, ALTO despliega al Broker),
## los disparos de la PEACEMAKER alimentando el expediente,
## la salida sellada con el Broker libre, la convocatoria a
## la sala de panico, el sellado con el pilar "armas" en la
## campana, el pulso Hunter y el codigo final de 4 fragmentos.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_12.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST12 start player=", _player.global_position)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 3.0 and not _reported:
		_reported = true
		_run_checks()
		_assert.finish()


func _find_control(cid: String) -> Node3D:
	for c in get_tree().get_nodes_in_group("boardroom_controls"):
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
		"transaction_routing":
			var order: Array = []
			for i in pz.options.size():
				order.append([String(pz.options[i]["id"]), i])
			order.sort()
			for pair in order:
				_level._on_puzzle_option(int(pair[1]))


func _solve_node(by_name: Dictionary, key: String) -> void:
	var n = by_name[key]
	_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST12 node_done ", key, "=", n.is_completed(),
		" fragments=", _level.get("fragments_collected"))


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 4, "012 nodos")
	_assert.check_eq(enemies.size(), 7, "012 enemigos electrónicos")
	var sys = _level.get("_broker_sys")
	var hunters: Array = _level.get("_hunters")
	var broker = _level.get_node_or_null("ArmsBroker")
	print("TEST12 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(), " auditors=", get_tree().get_nodes_in_group("auditors").size(),
		" boardroom_controls=", get_tree().get_nodes_in_group("boardroom_controls").size(),
		" broker=", broker != null,
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	# Triturar sin expediente no hace nada.
	print("TEST12 shred_empty=", sys.shred())
	# NodeB (routing): el expediente abre en 20 (BAJO).
	_solve_node(by_name, "NodeB")
	print("TEST12 dossier_after_b=", sys.dossier, " tier=", sys.tier(),
		" inspect=", sys.auditors_can_inspect())
	# La trituradora oeste borra el expediente entero.
	_use_control(_find_control("shred_west"))
	print("TEST12 dossier_after_shred=", sys.dossier, " shreds=", sys.shreds_used)
	# NodeD y NodeF: 40 puntos — MEDIO, los Auditores inspeccionan.
	_solve_node(by_name, "NodeD")
	_solve_node(by_name, "NodeF")
	print("TEST12 dossier_40=", sys.dossier, " tier=", sys.tier(),
		" inspect=", sys.auditors_can_inspect(), " deployed=", sys.broker_deployed())
	# NodeH: expediente completo de nodos y sala lista.
	_solve_node(by_name, "NodeH")
	print("TEST12 board_armed=", sys.board_armed,
		" code_ready=", _level.get("_code_ready"),
		" summary=", sys.summary())
	# La PEACEMAKER: dos disparos alimentan el expediente (+15 x2)
	# y el Broker se despliega en persona (ALTO).
	var pickup = get_tree().get_first_node_in_group("peacemaker_pickup")
	_player.global_position = pickup.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	var scouts: Array = []
	for d in enemies:
		if String(d.name).begins_with("DroneScout"):
			scouts.append(d)
	for s in scouts.slice(0, 2):
		s.global_position = _player.global_position + Vector3(3, 0.5, 0)
		_level._apply_boardroom(0.1)
		_level._try_peacemaker_fire()
	print("TEST12 dossier_after_shots=", sys.dossier, " tier=", sys.tier(),
		" deployed=", sys.broker_deployed(),
		" pm_chamber=", _level.get("_pm").get("ammo_in_chamber"))
	# Codigo final reconstruido con el Broker libre: NO abre.
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["B4", "7C", "2E", "91"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST12 exit_blocked=", not _level.get("_exit_open"),
		" code_solved=", _level.get("_code_solved"))
	# Convocatoria dentro de la sala de panico: el Broker recibe
	# ese objetivo (nunca la posicion del jugador).
	_use_control(_find_control("summon_panic"))
	var bt: Dictionary = sys.broker_target()
	print("TEST12 summon_source=", bt["source"],
		" summon_in_panic=", ArmsBrokerSystem.is_in_panic_room(Vector3(bt["position"])))
	# El Broker llega a la sala (se le coloca en su centro) y la
	# convocatoria se consume; el sellado desde fuera lo encierra.
	broker.global_position = ArmsBrokerSystem.panic_room_center() + Vector3(0, 0.05, 0)
	_level._apply_boardroom(0.3)
	_use_control(_find_control("panic_seal"))
	print("TEST12 broker_defeated=", _level.get("_broker_defeated"),
		" sys_defeated=", sys.defeated,
		" exit_open=", _level.get("_exit_open"))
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
	print("TEST12 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	var lc = _level.get("_campaign")
	print("TEST12 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" killer_down=", lc.is_killer_defeated("arms_broker"),
		" pillars_lost=", lc.pillars_lost(),
		" scene12=", Campaign.block_info(12)["scene"],
		" killers12=", Campaign.block_info(12)["killers"])
	_assert.check_eq(int(_level.get("fragments_collected")), 4, "012 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "012 salida abierta")
	_assert.check(lc != null, "012 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 12, "012 bloque de campaña")
	_assert.check(bool(_level.get("_broker_defeated")), "012 ARMS BROKER derrotado")
