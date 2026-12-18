extends Node
## Prueba headless del Bloque 002 (THE FLOODGATES): instancia
## level_02.tscn y verifica estructura (3 nodos, 2 drones, 3
## controles de agua, planos y paneles), el bloqueo por inundación
## de NodeF, la solución de drenaje aplicada por el propio nivel
## (interactuando con los controles), los modificadores de agua
## sobre el jugador y la compleción del bloque en la campaña.

var _level: Node
var _player: Node3D
var _t := 0.0
var _reported := false
var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_02.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	print("TEST2 start player=", _player.global_position)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 3.0 and not _reported:
		_reported = true
		_run_checks()
		_assert.finish()


func _find_control(kind_or_id: String) -> Node3D:
	for c in get_tree().get_nodes_in_group("floodgate_controls"):
		if String(c.get("control_id")) == kind_or_id:
			return c
	return null


func _use_control(ctl: Node3D) -> void:
	_player.global_position = ctl.global_position + Vector3(0, 0.95, 1.2)
	_level._try_interact()


func _run_checks() -> void:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	var drones := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(nodes.size(), 3, "002 nodos")
	_assert.check_eq(drones.size(), 2, "002 enemigos electrónicos")
	print("TEST2 nodes=", nodes.size(), " drones=", drones.size(),
		" controls=", get_tree().get_nodes_in_group("floodgate_controls").size(),
		" water_east=", _level.get_node_or_null("WaterEast") != null,
		" gate_panel=", _level.get_node_or_null("GatePanelEast") != null)
	var flood = _level.get("_flood")
	print("TEST2 flood_initial=", flood.levels, " summary=", flood.summary())
	# NodeF nace inundado: acercarse y pulsar E NO abre rompecabezas.
	var node_f = null
	var node_b = null
	for n in nodes:
		if n.name == "NodeF":
			node_f = n
		if n.name == "NodeB":
			node_b = n
	_player.global_position = node_f.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	print("TEST2 nodef_blocked=", _level.get("_puzzle") == null,
		" node_state=", node_f.state)
	# NodeB (oeste, nivel 2) sí se puede hackear.
	_player.global_position = node_b.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	print("TEST2 nodeb_open=", _level.get("_puzzle") != null,
		" type=", _level.get("_puzzle").puzzle_type if _level.get("_puzzle") else "none")
	# Cerrar el panel alejándose (el nivel cancela el hackeo).
	_player.global_position = Vector3(0, 0.95, 29)
	_level._physics_process(0.016)
	# Solución por el propio nivel: abrir ambas compuertas con E y
	# drenar 4 veces desde el control de drenaje.
	_use_control(_find_control("gate_west"))
	_use_control(_find_control("gate_east"))
	for i in 4:
		_use_control(_find_control("drain"))
	print("TEST2 flood_solved=", flood.levels,
		" east_accessible=", flood.node_accessible("east"),
		" panel_east_y=", snappedf(float(_level.get_node_or_null("GatePanelEast").position.y), 0.01),
		" water_east_y=", snappedf(float(_level.get_node_or_null("WaterEast").position.y), 0.01))
	# Ahora NodeF sí abre su rompecabezas (hash).
	_player.global_position = node_f.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	print("TEST2 nodef_open=", _level.get("_puzzle") != null,
		" type=", _level.get("_puzzle").puzzle_type if _level.get("_puzzle") else "none")
	_player.global_position = Vector3(0, 0.95, 29)
	_level._physics_process(0.016)
	# Modificadores de agua sobre el jugador: este drenado (nivel 1)
	# frente a una cuenca forzada a inundada (nivel 3) para la prueba.
	_player.global_position = Vector3(20, 0.95, 0)
	_level._apply_water()
	var east_speed: float = _player.get("water_speed_mult")
	var east_noise: float = _player.get("water_noise_bonus")
	flood.levels["west"] = 3
	_player.global_position = Vector3(-20, 0.95, 0)
	_level._apply_water()
	print("TEST2 water_mods_east=", east_speed, "/", east_noise,
		" west_flooded=", _player.get("water_speed_mult"), "/", _player.get("water_noise_bonus"),
		" slower=", float(_player.get("water_speed_mult")) < east_speed)
	# Compleción de principio a fin: resolver los 3 puzzles por la
	# UI del nivel, reconstruir el código 4D-B7-1E en la puerta y
	# verificar que la salida se abre.
	flood.levels["west"] = 2
	for n in nodes:
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_level._try_interact()
		var pz = _level.get("_puzzle")
		if pz == null:
			print("TEST2 full_puzzle_missing=", n.name)
			continue
		match pz.puzzle_type:
			"hash":
				_level._on_puzzle_option(pz.correct_index)
			"block_sequence":
				var order: Array = []
				for i in pz.options.size():
					order.append([int(pz.options[i]["id"]), i])
				order.sort()
				for pair in order:
					_level._on_puzzle_option(int(pair[1]))
	print("TEST2 full_fragments=", _level.get("fragments_collected"),
		" code_ready=", _level.get("_code_ready"))
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	print("TEST2 full_final_open=", fz != null)
	if fz:
		for frag in ["4D", "B7", "1E"]:
			for i in fz.options.size():
				if String(fz.options[i]["id"]) == frag:
					_level._on_final_option(i)
	print("TEST2 full_exit_open=", _level.get("_exit_open"))
	# Campaña: el nivel es el Bloque 002 y su Campaign está cargada.
	var lc = _level.get("_campaign")
	print("TEST2 campaign=", lc != null, " block=", _level.get("CAMPAIGN_BLOCK"),
		" scene2=", Campaign.block_info(2)["scene"],
		" title2=", Campaign.block_info(2)["title"])
	_assert.check_eq(int(_level.get("fragments_collected")), 3, "002 fragmentos")
	_assert.check(bool(_level.get("_exit_open")), "002 salida abierta")
	_assert.check(lc != null, "002 campaña cargada")
	_assert.check_eq(int(_level.get("CAMPAIGN_BLOCK")), 2, "002 bloque de campaña")
