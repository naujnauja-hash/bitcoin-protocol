extends Node
## Prueba headless del Bloque 014 (THE CORE): estructura
## (5 nodos, 7 enemigos electronicos: 3 Scout + 2 Hunters +
## 2 Guardianes — todos los tipos de dron a la vez), los
## nodos de DOS ETAPAS (la etapa 1 devuelve el nodo a IDLE
## con progreso 0.5, dispara la sobrecarga del nucleo y NO
## entrega fragmento; la etapa 2 completa y entrega), los
## 5 nodos resueltos por la UI en sus dos etapas, el pulso
## Hunter y el codigo final de 5 fragmentos que abre la
## salida sin killer (abre el Acto IV).

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_14.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST14 start player=", _player.global_position)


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
		_:
			# block_sequence / key_chain / transaction_routing:
			# el orden esperado vive en la logica pura del puzzle.
			for expected in pz.get("_expected"):
				for i in pz.options.size():
					if str(pz.options[i]["id"]) == str(expected):
						_level._on_puzzle_option(i)


func _solve_node(by_name: Dictionary, key: String) -> void:
	var n = by_name[key]
	var sys = _level.get("_core_sys")
	# ETAPA 1: resuelve, pero el nodo NO se completa ni da fragmento.
	var frags_before: int = _level.get("fragments_collected")
	_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST14 stage1 ", key, " stage=", sys.stage_of(key),
		" completed=", n.is_completed(),
		" frags_unchanged=", _level.get("fragments_collected") == frags_before,
		" surge=", sys.surge_active() or sys.surges_started > 0,
		" state_idle=", int(n.state) == 0)
	# ETAPA 2: segundo hackeo con el tipo cruzado; ahora si.
	_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST14 stage2 ", key, " stage=", sys.stage_of(key),
		" completed=", n.is_completed(),
		" fragments=", _level.get("fragments_collected"))


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 5, "014 nodos")
	_assert.check_eq(enemies.size(), 7, "014 enemigos electrónicos")
	var sys = _level.get("_core_sys")
	var hunters: Array = _level.get("_hunters")
	var guardians: Array = _level.get("_guardians")
	print("TEST14 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(), " guardians=", guardians.size(),
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	for key in ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]:
		_solve_node(by_name, key)
	print("TEST14 all_complete=", sys.all_complete(),
		" stages=", sys.stages_completed,
		" surges=", sys.surges_started,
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
	print("TEST14 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final de 5 fragmentos: la salida se abre (sin killer).
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["9E", "1A", "C3", "77", "5D"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST14 exit_open=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST14 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene14=", Campaign.block_info(14)["scene"],
		" director_tier14=", Campaign.block_info(14)["director_tier"],
		" act14=", Campaign.block_info(14)["act"],
		" nodes14=", Campaign.block_info(14)["node_count"],
		" killers14=", Campaign.block_info(14)["killers"].size())
	_assert.check_eq(int(_level.get("fragments_collected")), 5, "014 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "014 salida abierta")
	_assert.check(lc != null, "014 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 14, "014 bloque de campaña")
	# Tarea 3 (Fase 1.5): el Director usa el orden DEL BLOQUE 014
	# (B->D->F->H->K): con B/D/F/H completados vigila el NÚCLEO K.
	var d14 = _level.get_node_or_null("ThreatDirector")
	d14.reset_stats()
	d14.register_puzzle_completed("NodeB", 5.0)
	var m14: Dictionary = d14.evaluate_adaptations()
	_assert.check_eq(String(m14.get("guard_node_id", "")), "NodeD", "014 Director siguiente nodo tras B")
	d14.register_puzzle_completed("NodeD", 5.0)
	d14.register_puzzle_completed("NodeF", 5.0)
	d14.register_puzzle_completed("NodeH", 5.0)
	var m14b: Dictionary = d14.evaluate_adaptations()
	_assert.check_eq(String(m14b.get("guard_node_id", "")), "NodeK", "014 Director siguiente nodo es K")
