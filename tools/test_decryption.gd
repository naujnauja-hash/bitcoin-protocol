extends Node
## PRUEBA DEL SISTEMA DE CINCO COMPUTADORAS — Bloque 001
## (decisiones de Sr. Stone, 2026-12-20: cinco computadoras
## 11:14 AST y sistema de pistas híbrido 11:16 AST).
##
## Verifica, contra las decisiones adoptadas:
##   1. el registro de terminales: 5 terminales, uno por tipo de
##      desafío de la propuesta, con los tres del núcleo intactos
##      (posición, puzzle y fragmento actuales) y los dos nuevos
##      colocados en la cáscara (J e I) según el diseño;
##   2. el puzzle nuevo "signal" (Signal Decryption): determinista
##      por semilla, resoluble sumando ajustes hasta el objetivo,
##      con progreso que crece al acercarse;
##   3. el sistema híbrido: piezas directas, pista de orden y
##      pista de transformación (la pieza de señal se lee "B4"
##      en el mundo y vale "4B" tras la regla);
##   4. la contraseña maestra: no se deriva a medias — solo con
##      las cinco pistas, en el orden canónico, vale
##      "7F-A3-9C-E1-4B" y alimenta un FinalCodePuzzle de 5;
##   5. el inventario criptográfico recoge las pistas en orden
##      canónico con su texto del mundo.

var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Registro de terminales ------------------------------
	_assert.check(DecryptionSystem.terminal_count() == 5,
		"cinco: el Bloque 001 tiene 5 terminales")
	var kinds: Array = []
	var puzzles: Array = []
	for t in DecryptionSystem.TERMINALS_001:
		kinds.append(String(t["kind"]))
		puzzles.append(String(t["puzzle_type"]))
	_assert.check(kinds.size() == 5 and _all_distinct(kinds),
		"cinco: un tipo de desafío distinto por terminal")
	_assert.check(_all_distinct(puzzles),
		"cinco: un tipo de puzzle distinto por terminal")
	var tb := DecryptionSystem.terminal("NodeB")
	_assert.check(String(tb["puzzle_type"]) == "hash"
		and String(tb["piece"]) == "7F"
		and (tb["position"] as Vector3) == Vector3(-20, 0, -23.5),
		"cinco: NodeB intacto (hash, 7F, posición del núcleo)")
	var td := DecryptionSystem.terminal("NodeD")
	_assert.check(String(td["puzzle_type"]) == "block_sequence"
		and String(td["piece"]) == "A3",
		"cinco: NodeD intacto (block_sequence, A3)")
	var tf := DecryptionSystem.terminal("NodeF")
	_assert.check(String(tf["puzzle_type"]) == "key_chain"
		and String(tf["piece"]) == "9C",
		"cinco: NodeF intacto (key_chain, 9C)")
	var tj := DecryptionSystem.terminal("NodeJ")
	_assert.check(String(tj["zone"]) == "J"
		and String(tj["puzzle_type"]) == "transaction_routing"
		and String(tj["clue_kind"]) == DecryptionSystem.CLUE_ORDER,
		"cinco: NodeJ en el Archivo (J) con la pista de orden")
	var ti := DecryptionSystem.terminal("NodeI")
	_assert.check(String(ti["zone"]) == "I"
		and String(ti["puzzle_type"]) == "signal"
		and String(ti["clue_kind"]) == DecryptionSystem.CLUE_TRANSFORM,
		"cinco: NodeI en la Cisterna (I) con la pista de transformación")
	_assert.check(DecryptionSystem.terminal("NodeX").is_empty(),
		"cinco: un terminal inexistente no devuelve datos")

	# --- 2. Puzzle "signal" --------------------------------------
	var sig := NodePuzzle.create("signal", 6604)
	var sig2 := NodePuzzle.create("signal", 6604)
	_assert.check(sig.puzzle_type == "signal",
		"signal: el tipo nuevo se crea como signal")
	_assert.check(sig.signal_target == sig2.signal_target
		and sig.signal_target != 0,
		"signal: objetivo determinista por semilla y distinto de 0")
	_assert.check(sig.options.size() == 4,
		"signal: cuatro ajustes de frecuencia")
	var guard := 0
	var solved := false
	while not solved and guard < 40:
		guard += 1
		var best_idx := -1
		var best_dist := 999
		for i in sig.options.size():
			var d := int(sig.options[i]["delta"])
			var dist := absi(sig.signal_target - (sig.signal_current + d))
			if dist < best_dist:
				best_dist = dist
				best_idx = i
		var r: Dictionary = sig.choose(best_idx)
		solved = bool(r["solved"])
	_assert.check(solved and sig.signal_current == sig.signal_target,
		"signal: se resuelve alcanzando la frecuencia objetivo")
	_assert.check(is_equal_approx(sig.progress(), 1.0),
		"signal: el progreso llega a 1 al resolver")
	_assert.check(sig.title().contains("SIGNAL"),
		"signal: el panel tiene título propio")

	# --- 3 y 4. Híbrido y contraseña maestra ---------------------
	_assert.check(DecryptionSystem.apply_transform("B4") == "4B",
		"híbrido: la regla de señal invierte la pieza leída")
	var sys := DecryptionSystem.new()
	_assert.check(sys.master_code() == "" and sys.master_fragments().is_empty(),
		"maestra: sin pistas no hay contraseña")
	var clue_b: Dictionary = sys.complete_terminal("NodeB")
	_assert.check(String(clue_b["clue_kind"]) == DecryptionSystem.CLUE_PIECE
		and String(clue_b["piece"]) == "7F",
		"híbrido: NodeB entrega una pieza directa")
	_assert.check(sys.complete_terminal("NodeB").is_empty(),
		"híbrido: completar dos veces el mismo terminal no duplica la pista")
	sys.complete_terminal("NodeD")
	sys.complete_terminal("NodeF")
	sys.complete_terminal("NodeJ")
	_assert.check(sys.completed_count() == 4 and not sys.all_completed(),
		"maestra: con 4 de 5 pistas el sistema sigue incompleto")
	_assert.check(sys.master_code() == "",
		"maestra: con 4 de 5 pistas la contraseña NO se deriva")
	var clue_i: Dictionary = sys.complete_terminal("NodeI")
	_assert.check(String(clue_i["world_piece"]) == "B4"
		and String(clue_i["piece"]) == "4B",
		"híbrido: la pista de señal se lee B4 en el mundo y vale 4B")
	_assert.check(sys.all_completed(),
		"maestra: las cinco pistas completan el sistema")
	_assert.check(sys.master_fragments() == ["7F", "A3", "9C", "E1", "4B"],
		"maestra: fragmentos en orden canónico con la transformación aplicada")
	_assert.check(sys.master_code() == "7F-A3-9C-E1-4B",
		"maestra: la contraseña del Bloque 001 es 7F-A3-9C-E1-4B")
	var final := FinalCodePuzzle.create_with_fragments(90210,
		sys.master_fragments())
	_assert.check(final.options.size() == 5
		and final.full_code_str() == "7F-A3-9C-E1-4B",
		"maestra: el puzzle final acepta los 5 fragmentos")
	var final_named := FinalCodePuzzle.create_with_fragments(90210,
		sys.master_fragments(), ["B", "D", "F", "J", "I"])
	_assert.check(final_named.instructions().contains("nodo J")
		and final_named.instructions().contains("nodo I"),
		"maestra: las instrucciones del puzzle final nombran los cinco nodos")
	_assert.check(FinalCodePuzzle.create(1).instructions().contains(
		"nodo B, despues el del nodo D"),
		"maestra: el puzzle por defecto conserva sus tres nodos (B/D/F)")

	# --- 5. Inventario criptográfico ------------------------------
	var entries := sys.inventory_entries()
	_assert.check(entries.size() == 5,
		"inventario: recoge las cinco pistas")
	var order_ok := true
	for i in entries.size():
		if String(entries[i]["node_id"]) != DecryptionSystem.CANONICAL_ORDER[i]:
			order_ok = false
	_assert.check(order_ok,
		"inventario: las pistas se ordenan en el orden canónico")
	_assert.check(String(entries[4]["world_text"]) == "B4",
		"inventario: conserva el texto del mundo junto a la pieza real")

	# --- 6. Integración en el Bloque 001 (paso 2, 2026-12-20) ----
	# Los datos del bloque (level_01.gd) reflejan el registro del
	# sistema: fragmento, puzzle y semilla de cada terminal salen
	# de TERMINALS_001, y el orden del código final del nivel es
	# el canónico con la transformación aplicada.
	var lvl_script := load("res://scripts/levels/level_01.gd") as GDScript
	var consts := lvl_script.get_script_constant_map()
	var l_frags: Dictionary = consts["FRAGMENTS"]
	var l_puzzles: Dictionary = consts["PUZZLES"]
	var l_seeds: Dictionary = consts["PUZZLE_SEEDS"]
	var data_ok := l_frags.size() == 5 and l_puzzles.size() == 5 \
		and l_seeds.size() == 5
	for t in DecryptionSystem.TERMINALS_001:
		var nid := String(t["node_id"])
		if String(l_frags.get(nid, "")) != String(t["piece"]) \
				or String(l_puzzles.get(nid, "")) != String(t["puzzle_type"]) \
				or int(l_seeds.get(nid, -1)) != int(t["seed"]):
			data_ok = false
	_assert.check(data_ok,
		"integración: level_01 registra los 5 terminales del sistema (pieza, puzzle y semilla)")
	var lvl_node: Node = lvl_script.new()
	_assert.check(lvl_node.call("_ordered_fragments")
		== ["7F", "A3", "9C", "E1", "4B"],
		"integración: el orden del código final del 001 es el canónico de 5")
	lvl_node.free()
	# La escena del nivel coloca los dos terminales nuevos en el
	# grupo de nodos, en las posiciones del diseño (§2).
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var inst: Node = packed.instantiate()
	var in_group := 0
	for child in inst.get_children():
		if child.is_in_group("bitcoin_nodes"):
			in_group += 1
	_assert.check(in_group == 5,
		"integración: la escena del 001 tiene 5 nodos en el grupo bitcoin_nodes")
	var node_j := inst.get_node_or_null("NodeJ") as Node3D
	_assert.check(node_j != null
		and node_j.position.is_equal_approx(Vector3(28, 0, -41.5))
		and String(node_j.get("puzzle_type")) == "transaction_routing",
		"integración: NodeJ está en el Archivo (28,0,-41.5) con Network Reconstruction")
	var node_i := inst.get_node_or_null("NodeI") as Node3D
	_assert.check(node_i != null
		and node_i.position.is_equal_approx(Vector3(15.5, 0, 19))
		and String(node_i.get("puzzle_type")) == "signal",
		"integración: NodeI está en el cuarto de bombas de la Cisterna (15,5,0,19) con Signal Decryption")
	inst.free()

	_assert.finish()


func _all_distinct(values: Array) -> bool:
	for i in values.size():
		for j in range(i + 1, values.size()):
			if values[i] == values[j]:
				return false
	return true
