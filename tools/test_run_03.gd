extends Node
## Prueba headless del Bloque 003 (THE PAPER ARCHIVES): estructura
## (3 nodos, 2 drones, jefe, 4 controles, 2 barricadas, boveda),
## trazas y tormenta, senuelo de boveda, sellado con el indice
## reordenado, puerta que NO se abre con el jefe libre y
## complecion del bloque en la campana.

var _level: Node
var _player: Node3D
var _boss: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_03.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	_boss = _level.get_node_or_null("BankBoss")
	print("TEST3 start player=", _player.global_position, " boss=", _boss.global_position if _boss else Vector3.ZERO)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 3.0 and not _reported:
		_reported = true
		_run_checks()
		_assert.finish()


func _find_control(cid: String) -> Node3D:
	for c in get_tree().get_nodes_in_group("archive_controls"):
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
	_assert.check_eq(nodes.size(), 3, "003 nodos")
	_assert.check_eq(drones.size(), 2, "003 enemigos electrónicos")
	var sys = _level.get("_boss_sys")
	print("TEST3 nodes=", nodes.size(), " drones=", drones.size(),
		" controls=", get_tree().get_nodes_in_group("archive_controls").size(),
		" boss=", _boss != null,
		" barricades=", _level.get_node_or_null("BarricadeWest") != null, "/",
		_level.get_node_or_null("BarricadeEast") != null,
		" vault_panel=", _level.get_node_or_null("VaultDoorPanel") != null)
	# Trazas: 3 en el oeste disparan la tormenta y la barricada.
	for i in 3:
		sys.register_trace("west", Vector3(-20 + i, 0, -8))
	_level._apply_boss(0.016)
	print("TEST3 storm=", sys.storm_active, " storms=", sys.storms_triggered,
		" vision=", sys.vision_factor(),
		" barricade_west=", sys.is_barricade_closed("barricade_west"),
		" panel_visible=", _level.get_node_or_null("BarricadeWest").visible)
	sys.tick(99.0)
	# Despejar la barricada desde el nivel.
	_player.global_position = Vector3(-12, 0.95, -14)
	_level._try_interact()
	print("TEST3 barricade_cleared=", not sys.is_barricade_closed("barricade_west"))
	# Sello sin indice reordenado: no debe funcionar.
	_use_control(_find_control("seal_vault"))
	print("TEST3 seal_without_index=", sys.defeated)
	# Resolver los 3 nodos por la UI del nivel (routing x2 + hash).
	for n in nodes:
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_level._try_interact()
		_solve_current_puzzle()
	print("TEST3 fragments=", _level.get("fragments_collected"),
		" debt_reordered=", sys.debt_reordered,
		" boss_speed_mult=", sys.boss_speed_mult(),
		" code_ready=", _level.get("_code_ready"))
	# Codigo reconstruido con el jefe libre: la salida NO se abre.
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	if fz:
		for frag in ["8A", "C2", "5F"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST3 exit_blocked_by_boss=", not bool(_level.get("_exit_open")))
	# Senuelo de boveda: el jefe recibe la boveda como objetivo.
	_use_control(_find_control("decoy_vault"))
	var tgt: Dictionary = sys.boss_target()
	print("TEST3 decoy_target=", tgt.get("source"), " pos=", tgt.get("position"),
		" in_vault=", BankBossSystem.is_in_vault(tgt.get("position")))
	# El jefe entra en la boveda (su movimiento lo llevaria alli) y
	# el jugador lo sella desde el control exterior.
	_boss.global_position = BankBossSystem.vault_center()
	_use_control(_find_control("seal_vault"))
	print("TEST3 sealed=", sys.defeated, " boss_defeated=", _boss.get("defeated"),
		" vault_panel_y=", snappedf(float(_level.get_node_or_null("VaultDoorPanel").position.y), 0.01),
		" exit_open_after_seal=", _level.get("_exit_open"))
	var lc = _level.get("_campaign")
	print("TEST3 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene3=", Campaign.block_info(3)["scene"],
		" killer_in_campaign=", lc.is_killer_defeated("bank_boss") if lc else false,
		" pillars_lost=", lc.pillars_lost() if lc else [])
	_assert.check_eq(int(_level.get("fragments_collected")), 3, "003 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "003 salida abierta")
	_assert.check(lc != null, "003 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 3, "003 bloque de campaña")
	_assert.check(lc != null and lc.is_killer_defeated("bank_boss"), "003 killer bank_boss en campaña")
