extends Node
## HUELLA DORADA — Fase 1.5, Tarea 4 Fase B, PASO 0 (Condición 2 de la
## aprobación de Sr. Stone, 2026-12-18). Red de seguridad ANTES de migrar
## ningún nivel a BaseLevel.
##
## Para cada uno de los 18 niveles, sin migrar todavía, lleva el nivel
## por estos estados usando la misma ruta que las pruebas existentes
## (teleportar al jugador, `_try_interact()` y resolver los puzzles por
## la UI del nivel con `_on_puzzle_option` / `_on_final_option`):
##   E1 recién cargado · E2 primer nodo completado · E3 todos los
##   fragmentos · E4 salida abierta · E5 jefe derrotado (solo bloques
##   con killer: 003, 006, 009, 012, 015 y 018).
## En bloques con jefe la salida solo se abre CON la caída, así que el
## orden real de la ruta es: nodos → código reconstruido → caída del
## jefe → salida abierta; E4 se toma en ese punto y E5 en el mismo
## punto añadiendo la verificación de la caída en la campaña. En el
## 018 el Tecnócrata cae antes del código (controles de cegado + la
## silla) y el Presidente cae con el propio código, como en su prueba.
##
## En cada estado se guarda en tools/golden/level_XX.txt:
##   - el texto exacto de objetivo, prompt y estado del HUD
##     (ObjectiveLabel / PromptLabel / StatusLabel, refrescados con
##     _update_objective/_update_prompt/_update_status del nivel),
##   - fragments_collected y _exit_open,
## y en la cabecera, el orden en que _try_interact evalúa sus
## candidatos, extraído del código fuente de esa función en el orden
## en que aparecen sus comprobaciones (_nearest_*, _near_exit, el
## bucle de nodos y los ganchos _try_level_interact_first/last si
## existieran). Si un nivel ya no define _try_interact (migrado), el
## orden se extrae de scripts/levels/base_level.gd.
##
## Determinismo: al instanciar cada nivel se desactivan _process y
## _physics_process del nivel y de todos sus descendientes, así el
## Banco, los drones y los temporizadores no avanzan entre estados y
## los textos del HUD son reproducibles corrida a corrida. La ruta se
## ejecuta con llamadas directas, igual que las pruebas existentes.
##
## Modos (argumento de usuario):
##   --golden=generate  genera/regenera tools/golden/level_XX.txt
##   --golden=check     (defecto) compara la huella actual con la
##                      guardada; PASS/FAIL por nivel y exit 1 si
##                      alguna difiere.
## Diferencia permitida entre la huella guardada y la actual (ÚNICA):
## la cadena de versión del HUD (p. ej. "v0.12"), que en la Fase B
## pasa a salir de application/config/version. La comparación
## normaliza cualquier token v<N>.<N> a "vX.Y" antes de comparar.
## Decisión A+ de Sr. Stone (2026-12-18): en un nivel migrado, el
## extractor de orden EXPANDE cada marcador de gancho
## (_try_level_interact_first/_mid/_last) con los candidatos que
## evalúa la versión que el nivel sobrescribe en su level_XX.gd, en
## la posición exacta del marcador; si el nivel no sobrescribe el
## gancho, el marcador desaparece sin dejar nada. No hay ninguna
## otra diferencia permitida: la huella expandida de un nivel
## migrado debe coincidir con la guardada, y un control en el
## gancho equivocado hace fallar la huella.

var _mode := "check"
var _failures := 0
var _version_re: RegEx


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--golden="):
			_mode = arg.trim_prefix("--golden=")
	_version_re = RegEx.new()
	_version_re.compile("v[0-9]+\\.[0-9]+")
	if _mode == "generate":
		DirAccess.make_dir_recursive_absolute(
			ProjectSettings.globalize_path("res://tools/golden"))
	for block in range(1, 19):
		_run_block(block)
	if _mode == "generate":
		print("GOLDEN: generadas 18 huellas en tools/golden/")
		get_tree().quit(0 if _failures == 0 else 1)
	else:
		print("GOLDEN: ", 18 - _failures, "/18 huellas idénticas")
		get_tree().quit(0 if _failures == 0 else 1)


func _run_block(block: int) -> void:
	var scene_path := "res://scenes/levels/level_%02d.tscn" % block
	var ps: PackedScene = load(scene_path)
	if ps == null:
		print("GOLDEN FAIL level_%02d sin escena" % block)
		_failures += 1
		return
	var level: Node = ps.instantiate()
	add_child(level)
	_freeze(level)
	var player := get_tree().get_first_node_in_group("player") as Node3D
	var text := _route_level(block, level, player)
	remove_child(level)
	level.free()
	if text == "":
		_failures += 1
		return
	var path := "res://tools/golden/level_%02d.txt" % block
	if _mode == "generate":
		var f := FileAccess.open(path, FileAccess.WRITE)
		if f == null:
			print("GOLDEN FAIL level_%02d no se pudo escribir" % block)
			_failures += 1
			return
		f.store_string(text)
		f.close()
		print("GOLDEN GEN level_%02d (%d bytes)" % [block, text.length()])
	else:
		var stored := FileAccess.get_file_as_string(path)
		if stored == "":
			print("GOLDEN FAIL level_%02d falta la huella guardada" % block)
			_failures += 1
			return
		if _normalize(stored) == _normalize(text):
			print("GOLDEN PASS level_%02d" % block)
		else:
			_failures += 1
			print("GOLDEN FAIL level_%02d difiere" % block)
			var a := _normalize(stored).split("\n")
			var b := _normalize(text).split("\n")
			for i in maxi(a.size(), b.size()):
				var la: String = a[i] if i < a.size() else "<sin línea>"
				var lb: String = b[i] if i < b.size() else "<sin línea>"
				if la != lb:
					print("  línea ", i + 1, " guardada: ", la)
					print("  línea ", i + 1, " actual:   ", lb)
					break


func _normalize(t: String) -> String:
	# Única normalización (A+): la cadena de versión del HUD.
	return _version_re.sub(t, "vX.Y", true)


func _freeze(root: Node) -> void:
	root.set_process(false)
	root.set_physics_process(false)
	for c in root.find_children("*", "", true, false):
		c.set_process(false)
		c.set_physics_process(false)


# ---------------------------------------------------------------- ruta

var _level: Node
var _player: Node3D


func _route_level(block: int, level: Node, player: Node3D) -> String:
	_level = level
	_player = player
	var out: Array[String] = []
	out.append("# HUELLA DORADA — level_%02d (tools/test_golden.gd)" % block)
	out.append("orden_try_interact: " + _interact_order(block))
	# E1: recién cargado.
	out.append(_snapshot("E1_RECIEN_CARGADO", block, false))
	# Pasos previos de bloque que la prueba existente exige antes de
	# los nodos: el 002 nace con NodeF inundado (compuertas + drenaje).
	if block == 2:
		_use_control("floodgate_controls", "gate_west", 1.2)
		_use_control("floodgate_controls", "gate_east", 1.2)
		for i in 4:
			_use_control("floodgate_controls", "drain", 1.2)
	# Nodos ordenados B, D, F, H, K.
	var nodes := _sorted_nodes()
	if nodes.is_empty():
		print("GOLDEN FAIL level_%02d sin nodos" % block)
		return ""
	# E2: primer nodo completado.
	if not _solve_node(nodes[0]):
		print("GOLDEN FAIL level_%02d primer nodo no completado" % block)
		return ""
	out.append(_snapshot("E2_PRIMER_NODO", block, false))
	# E3: todos los fragmentos.
	for i in range(1, nodes.size()):
		if not _solve_node(nodes[i]):
			print("GOLDEN FAIL level_%02d nodo %s no completado"
				% [block, nodes[i].name])
			return ""
	out.append(_snapshot("E3_TODOS_LOS_FRAGMENTOS", block, false))
	# Bloques con killer: la caída forma parte de abrir la salida.
	var killers: Array = Campaign.block_info(block)["killers"]
	if block == 18:
		# El Tecnócrata cae antes del código; el Presidente, con él.
		_use_control("decision_controls", "blind_west", 0.8)
		_use_control("decision_controls", "blind_east", 0.8)
		_use_control("decision_controls", "blind_hall", 0.8)
		_use_control("decision_controls", "operator_chair", 0.8)
	# Código final en la puerta de escape.
	_solve_final_code()
	if not killers.is_empty() and block != 18:
		_defeat_boss(block)
	# E4: salida abierta.
	if not bool(_level.get("_exit_open")):
		print("GOLDEN FAIL level_%02d la salida no se abrió" % block)
		return ""
	out.append(_snapshot("E4_SALIDA_ABIERTA", block, false))
	# E5: jefe derrotado (verificado contra la campaña).
	if not killers.is_empty():
		var lc = _level.get("_campaign")
		if lc == null or not bool(lc.call("block_killers_defeated", block)):
			print("GOLDEN FAIL level_%02d killer no registrado" % block)
			return ""
		out.append(_snapshot("E5_JEFE_DERROTADO", block, true))
	return "\n".join(out) + "\n"


func _sorted_nodes() -> Array:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	# NodeJ/NodeI: los dos terminales de la cáscara del 001
	# (cinco computadoras, 2026-12-20), tras los del núcleo y
	# antes de H/K en los bloques que los tengan.
	var order := {"NodeB": 0, "NodeD": 1, "NodeF": 2, "NodeJ": 3,
		"NodeI": 4, "NodeH": 5, "NodeK": 6}
	nodes.sort_custom(func(a: Node, b: Node) -> bool:
		return int(order.get(a.name, 99)) < int(order.get(b.name, 99)))
	return nodes


func _solve_node(n: Node) -> bool:
	for attempt in 5:
		if n.call("is_completed"):
			return true
		# 016: si la caldera está ventilando, la ventilación se espera
		# (mismo gesto que su prueba: tick del sistema + _apply_pow).
		var pow_sys = _level.get("_pow_sys")
		if pow_sys != null and bool(pow_sys.call("is_venting")):
			pow_sys.call("tick", 31.0)
			if _level.has_method("_apply_pow"):
				_level.call("_apply_pow", 0.05)
		# 010: el Guardián en su puesto escuda el nodo; el señuelo de
		# bóveda de ese nodo lo saca de su puesto (ruta de su prueba).
		var vault_sys = _level.get("_vault_sys")
		if vault_sys != null and bool(vault_sys.call("can_hack", n.name)) == false:
			var suffix := String(n.name).trim_prefix("Node").to_lower()
			_use_control("vault_controls", "lure_" + suffix, 0.8)
			if _level.has_method("_apply_vault"):
				_level.call("_apply_vault", 0.1)
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_level.call("_try_interact")
		var pz = _level.get("_puzzle")
		if pz == null:
			continue
		_solve_puzzle(pz)
	return bool(n.call("is_completed"))


func _solve_puzzle(pz: RefCounted) -> void:
	match String(pz.get("puzzle_type")):
		"hash":
			_level.call("_on_puzzle_option", int(pz.get("correct_index")))
		"block_sequence":
			var order: Array = []
			for i in pz.get("options").size():
				order.append([int(pz.get("options")[i]["id"]), i])
			order.sort()
			for pair in order:
				_level.call("_on_puzzle_option", int(pair[1]))
		"transaction_routing":
			var order2: Array = []
			for i in pz.get("options").size():
				order2.append([String(pz.get("options")[i]["id"]), i])
			order2.sort()
			for pair in order2:
				_level.call("_on_puzzle_option", int(pair[1]))
		"key_chain":
			for piece in ["9C", "41", "E7", "02"]:
				for i in pz.get("options").size():
					if String(pz.get("options")[i]["id"]) == piece:
						_level.call("_on_puzzle_option", i)
		"nonce":
			var idx := 0
			for i in pz.get("options").size():
				if int(pz.get("options")[i]["delta"]) == 1:
					idx = i
			var guard := 0
			while _level.get("_puzzle") != null and guard < 600:
				_level.call("_on_puzzle_option", idx)
				guard += 1
		"signal":
			# Signal Decryption (001): en cada paso, el ajuste
			# que más acerca el desplazamiento al objetivo.
			var guard2 := 0
			while _level.get("_puzzle") != null and guard2 < 100:
				var best := -1
				var best_dist := 999
				for i in pz.get("options").size():
					var d := int(pz.get("options")[i]["delta"])
					var dist := absi(int(pz.get("signal_target"))
						- (int(pz.get("signal_current")) + d))
					if dist < best_dist:
						best_dist = dist
						best = i
				if best < 0:
					break
				_level.call("_on_puzzle_option", best)
				guard2 += 1


func _solve_final_code() -> void:
	var portal = _level.get_node_or_null("ExitPortal")
	if portal == null:
		return
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level.call("_try_interact")
	var fz = _level.get("_final_puzzle")
	if fz == null:
		return
	# FRAGMENTS es un diccionario nodo -> fragmento; el orden del
	# código final es el de los nodos B, D, F, J, I, H, K (J e I
	# son los terminales de la cáscara del 001, en su orden
	# canónico de cadena; los bloques sin ellos no cambian).
	var frag_map: Dictionary = _level.get("FRAGMENTS")
	var fragments: Array = []
	for key in ["NodeB", "NodeD", "NodeF", "NodeJ", "NodeI", "NodeH", "NodeK"]:
		if frag_map.has(key):
			fragments.append(frag_map[key])
	for frag in fragments:
		for i in fz.get("options").size():
			if String(fz.get("options")[i]["id"]) == String(frag):
				_level.call("_on_final_option", i)


func _use_control(group: String, cid: String, offset_z: float) -> void:
	for c in get_tree().get_nodes_in_group(group):
		if String(c.get("control_id")) == cid:
			_player.global_position = c.global_position + Vector3(0, 0.95, offset_z)
			_level.call("_try_interact")
			return


func _defeat_boss(block: int) -> void:
	match block:
		3:
			_use_control("archive_controls", "decoy_vault", 1.2)
			var boss3 = _level.get_node_or_null("BankBoss")
			if boss3:
				boss3.global_position = BankBossSystem.vault_center()
			_use_control("archive_controls", "seal_vault", 1.2)
		6:
			_use_control("packet_controls", "decoy_airlock", 1.2)
			var boss6 = _level.get_node_or_null("Broadcaster")
			if boss6:
				boss6.global_position = BroadcasterSystem.airlock_center()
			_use_control("packet_controls", "lock_airlock", 1.2)
		9:
			_use_control("oil_controls", "decoy_reserve", 0.8)
			var king = _level.get_node_or_null("OilKing")
			if king:
				king.global_position = Vector3(19.5, 0, -22.5)
			_use_control("oil_controls", "settlement_console", 0.8)
		12:
			_use_control("boardroom_controls", "summon_panic", 0.8)
			var broker = _level.get_node_or_null("ArmsBroker")
			if broker:
				broker.global_position = ArmsBrokerSystem.panic_room_center() + Vector3(0, 0.05, 0)
			if _level.has_method("_apply_boardroom"):
				_level.call("_apply_boardroom", 0.3)
			_use_control("boardroom_controls", "panic_seal", 0.8)
		15:
			_use_control("ledger_controls", "burn_book", 0.8)
			var lord = _level.get_node_or_null("HarvestLord")
			if lord:
				lord.global_position = HarvestLordSystem.archive_center() + Vector3(0, 0.05, 0)
			_use_control("ledger_controls", "archive_seal", 0.8)


# ------------------------------------------------------------ snapshot

func _snapshot(state_name: String, block: int, with_boss: bool) -> String:
	_level.call("_update_objective")
	_level.call("_update_prompt")
	_level.call("_update_status")
	var lines: Array[String] = []
	lines.append("== " + state_name + " ==")
	lines.append("objetivo: " + _label("HUD/ObjectiveLabel"))
	lines.append("prompt: " + _label("HUD/PromptLabel"))
	lines.append("estado: " + _label("HUD/StatusLabel"))
	lines.append("fragments_collected: " + str(int(_level.get("fragments_collected"))))
	lines.append("exit_open: " + str(bool(_level.get("_exit_open"))))
	if with_boss:
		var lc = _level.get("_campaign")
		lines.append("killers_derrotados_bloque: "
			+ str(bool(lc.call("block_killers_defeated", block)) if lc else false))
	return "\n".join(lines)


func _label(path: String) -> String:
	var n = _level.get_node_or_null(path)
	if n == null:
		return "<sin etiqueta>"
	return String(n.get("text")).replace("\n", "\\n")


func _func_body(src: String, func_name: String) -> String:
	var start := src.find("func " + func_name)
	if start < 0:
		return ""
	var end := src.find("\nfunc ", start + 10)
	return src.substr(start, (end - start) if end > start else src.length() - start)


func _order_tokens(body: String) -> Array[String]:
	var re := RegEx.new()
	re.compile("is_hiding|_try_level_interact_first|_try_level_interact_mid|_try_level_interact_last|_nearest_[a-z_]+|_near_exit|for n in _nodes")
	var out: Array[String] = []
	for m in re.search_all(body):
		var tok := m.get_string()
		if tok == "for n in _nodes":
			tok = "nodos"
		out.append(tok)
	return out


func _interact_order(block: int) -> String:
	var level_src := FileAccess.get_file_as_string(
		"res://scripts/levels/level_%02d.gd" % block)
	if level_src.contains("func _try_interact"):
		# Nivel sin migrar: el orden sale de su propia _try_interact.
		var seen0: Array[String] = []
		for tok in _order_tokens(_func_body(level_src, "_try_interact")):
			if tok not in seen0:
				seen0.append(tok)
		return ">".join(seen0)
	# Nivel migrado (A+): el orden sale de BaseLevel EXPANDIENDO cada
	# marcador de gancho con los candidatos de la versión que el
	# nivel sobrescribe; sin sobrescritura, el marcador no deja nada.
	var base_src := FileAccess.get_file_as_string(
		"res://scripts/levels/base_level.gd")
	var hooks := ["_try_level_interact_first", "_try_level_interact_mid",
		"_try_level_interact_last"]
	var seen: Array[String] = []
	for tok in _order_tokens(_func_body(base_src, "_try_interact")):
		if tok in hooks:
			var hook_body := _func_body(level_src, tok)
			if hook_body == "":
				continue
			for htok in _order_tokens(hook_body):
				if htok in hooks:
					continue
				if htok not in seen:
					seen.append(htok)
		elif tok not in seen:
			seen.append(tok)
	return ">".join(seen)
