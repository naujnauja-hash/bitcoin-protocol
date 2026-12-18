extends Node
## Prueba headless del Bloque 010 (THE SETTLEMENT VAULT):
## estructura (4 nodos, 8 enemigos electronicos: 2 Scout +
## 2 Hunters + 4 Guardianes anclados, 4 senuelos de boveda),
## escudo del Guardian que niega su nodo, EMP que lo apaga
## temporalmente, senuelo que lo saca de su puesto 20 s,
## Guardian incapacitado que deja su nodo descubierto para
## siempre, 4 nodos resueltos por la UI (key_chain dominante
## + hash), pulso Hunter y codigo final que abre la salida
## sin killer de por medio.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_10.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST10 start player=", _player.global_position)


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
		"key_chain":
			for piece in ["9C", "41", "E7", "02"]:
				for i in pz.options.size():
					if String(pz.options[i]["id"]) == piece:
						_level._on_puzzle_option(i)


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var enemies := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 4, "010 nodos")
	_assert.check_eq(enemies.size(), 8, "010 enemigos electrónicos")
	var sys = _level.get("_vault_sys")
	var hunters: Array = _level.get("_hunters")
	var guardians: Dictionary = _level.get("_guardians")
	print("TEST10 nodes=", nodes.size(), " enemies=", enemies.size(),
		" hunters=", hunters.size(), " guardians=", guardians.size(),
		" vault_controls=", get_tree().get_nodes_in_group("vault_controls").size(),
		" director_level=", _level.get_node_or_null("ThreatDirector").get("current_level"))
	var by_name := {}
	for n in nodes:
		by_name[n.name] = n
	# Escudo activo: NodeB no responde con su Guardian en puesto.
	var nb = by_name["NodeB"]
	_player.global_position = nb.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	print("TEST10 shielded_denied=", _level.get("_puzzle") == null,
		" shielded=", sys.is_shielded("NodeB"), " can_hack=", sys.can_hack("NodeB"))
	# EMP junto al GuardianB: queda desactivado y el nodo responde.
	var gb: Node3D = guardians["NodeB"]
	_player.global_position = gb.global_position + Vector3(1.5, 0.95, 0)
	_level._try_emp()
	_level._apply_vault(0.1)
	print("TEST10 emp_guardian_disabled=", gb.get("disabled"),
		" state=", sys.guardian_state("NodeB"), " can_hack=", sys.can_hack("NodeB"))
	_player.global_position = nb.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST10 nodeB_done=", nb.is_completed(),
		" fragments=", _level.get("fragments_collected"))
	# Senuelo de la boveda D: el Guardian abandona su puesto.
	var lure_d = null
	for c in get_tree().get_nodes_in_group("vault_controls"):
		if String(c.get("control_id")) == "lure_d":
			lure_d = c
	_player.global_position = lure_d.global_position + Vector3(0, 0.95, 0.8)
	_level._try_interact()
	print("TEST10 lure_state=", sys.guardian_state("NodeD"),
		" can_hack_d=", sys.can_hack("NodeD"),
		" lure_left=", snappedf(sys.lure_time_left("NodeD"), 0.01))
	var nd = by_name["NodeD"]
	_player.global_position = nd.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST10 nodeD_done=", nd.is_completed(),
		" fragments=", _level.get("fragments_collected"))
	# GuardianF incapacitado (arsenal): su nodo queda libre para siempre.
	var gf: Node3D = guardians["NodeF"]
	gf.incapacitate()
	_level._apply_vault(0.1)
	var nf = by_name["NodeF"]
	_player.global_position = nf.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST10 guardianF_state=", sys.guardian_state("NodeF"),
		" down=", sys.guardians_down, " nodeF_done=", nf.is_completed())
	# GuardianH desactivado directo: NodeH (key_chain) resuelto.
	var gh: Node3D = guardians["NodeH"]
	gh.disable_for(12.0)
	_level._apply_vault(0.1)
	var nh = by_name["NodeH"]
	_player.global_position = nh.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	_solve_current_puzzle()
	print("TEST10 nodeH_done=", nh.is_completed(),
		" fragments=", _level.get("fragments_collected"),
		" vault_open=", sys.vault_open, " code_ready=", _level.get("_code_ready"))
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
	print("TEST10 hiding_before_flush=", was_hiding,
		" flushed=", flushed, " hiding_after=", _player.get("is_hiding"))
	# Codigo final de 4 fragmentos: la salida se abre (sin killer).
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["D1", "6A", "F2", "8E"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST10 exit_open=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST10 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene10=", Campaign.block_info(10)["scene"],
		" director_tier10=", Campaign.block_info(10)["director_tier"],
		" summary=", sys.summary())
	_assert.check_eq(int(_level.get("fragments_collected")), 4, "010 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "010 salida abierta")
	_assert.check(lc != null, "010 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 10, "010 bloque de campaña")
