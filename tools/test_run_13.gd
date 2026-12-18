extends Node
## Prueba headless del Bloque 013 (THE FREEZE): estructura
## (4 nodos, 5 enemigos electronicos: 3 Scout + 2 Hunters,
## 3 controles de deshielo), la oleada de bloqueo (aviso ->
## sector B CONGELADO que el propio nivel deniega), el
## control de deshielo que lo libera, los 4 nodos resueltos
## por la UI (nonce dominante dificil + hash), la reserva
## descongelada con los 4 nodos, pulso Hunter y codigo
## final que abre la salida sin killer (cierra el Acto III).

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_13.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST13 start player=", _player.global_position)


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
			var idx1 := 0
			for i in pz.options.size():
				if int(pz.options[i]["delta"]) == 1:
					idx1 = i
			var guard := 0
			while _level.get("_active_node") != null and guard < 600:
				_level._on_puzzle_option(idx1)
				guard += 1


func _solve_node(by_name: Dictionary, key: String) -> void:
	var n = by_name[key]
	_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST13 node_done ", key, "=", n.is_completed(),
		" fragments=", _level.get("fragments_collected"))


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 4, "013 nodos")
	_assert.check_eq(enemies.size(), 5, "013 enemigos electrónicos")
	var sys = _level.get("_freeze_sys")
	var hunters: Array = _level.get("_hunters")
	print("TEST13 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(),
		" freeze_controls=", get_tree().get_nodes_in_group("freeze_controls").size(),
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	# Oleada: el aviso de B vence y el sector queda CONGELADO;
	# el nivel consume el evento de congelacion (ruido en el nodo).
	sys.tick(FreezeSystem.WARNING_SECONDS + 0.5)
	_level._apply_freeze(0.05)
	print("TEST13 frozen_b=", sys.frozen_sector(),
		" can_hack_b=", sys.can_hack("NodeB"),
		" conceal_b=", sys.concealment_bonus("NodeB"))
	# El propio nivel deniega el hackeo del nodo congelado.
	_player.global_position = by_name["NodeB"].global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	print("TEST13 frozen_denied_by_level=", _level.get("_active_node") == null,
		" puzzle_open=", _level.get("_puzzle") != null)
	# Control de deshielo del oeste: libera B y avanza la oleada.
	var thaw_west = null
	for c in get_tree().get_nodes_in_group("freeze_controls"):
		if String(c.get("control_id")) == "thaw_west":
			thaw_west = c
	_player.global_position = thaw_west.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	print("TEST13 thaw_freed=", sys.frozen_sector() == "",
		" can_hack_b=", sys.can_hack("NodeB"),
		" thaws=", sys.thaws_used,
		" cooldown_blocks=", not sys.thaw_ready())
	# Los 4 nodos por la UI (nonce dominante + hash en F).
	for key in ["NodeB", "NodeD", "NodeF", "NodeH"]:
		_solve_node(by_name, key)
	print("TEST13 reserve_thawed=", sys.reserve_thawed,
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
	print("TEST13 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final de 4 fragmentos: la salida se abre (sin killer).
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["7A", "4C", "D9", "26"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST13 exit_open=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST13 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene13=", Campaign.block_info(13)["scene"],
		" director_tier13=", Campaign.block_info(13)["director_tier"],
		" act13=", Campaign.block_info(13)["act"],
		" killers13=", Campaign.block_info(13)["killers"].size())
	_assert.check_eq(int(_level.get("fragments_collected")), 4, "013 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "013 salida abierta")
	_assert.check(lc != null, "013 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 13, "013 bloque de campaña")
