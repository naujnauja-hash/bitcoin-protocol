class_name FlowDriver
extends Node
## Conductor de la prueba de flujo (Tarea 7): recorre el juego
## como un jugador — menú principal → NEW CHAIN → tramo de
## llegada del 001 (su apertura: al cruzar la puerta del Banco
## carga el bloque) → bloque 001 → pausa (abrir y reanudar) →
## salida → pantalla de transición → bloque 002 → pausa →
## VOLVER AL MENÚ → CONTINUE CHAIN → bloque 002 otra vez — y
## verifica en cada paso la escena en curso y el guardado de
## campaña (el 001 queda registrado como completado).
##
## Vive fuera de cualquier escena (hijo de la raíz) y con
## PROCESS_MODE_ALWAYS: ni los cambios de escena ni la pausa del
## árbol lo detienen. La ruta del bloque 001 es la misma receta de
## la prueba dorada (teletransporte + _try_interact +
## _on_puzzle_option/_on_final_option), ejecutada en un solo
## tick para que el Banco no tenga frames con los que intervenir.

const MENU := "res://scenes/main/main.tscn"
const TRANSITION := "res://scenes/main/transition.tscn"
const ARRIVAL := "res://scenes/levels/arrival_001.tscn"
const LEVEL_01 := "res://scenes/levels/level_01.tscn"
const LEVEL_02 := "res://scenes/levels/level_02.tscn"

var A: TestAssert
var _state := "boot"
var _wait := 0.0
var _retry := 0.0
var _level: Node
var _level2: Node

# Ruta del nivel en curso (receta dorada).
var _lvl: Node
var _player: Node3D


func _init() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func _ready() -> void:
	_delete_save()
	A = TestAssert.new()
	add_child(A)
	get_tree().change_scene_to_file(GameFlow.MENU_SCENE)
	_set_state("wait_menu", 15.0)


func _set_state(state: String, budget: float) -> void:
	_state = state
	_wait = budget


func _fail_wait(what: String) -> void:
	A.ok(false, "tiempo agotado esperando %s (estado %s, escena %s)"
		% [what, _state, _scene_path()])
	_finish()


func _finish() -> void:
	_delete_save()
	_state = "done"
	A.finish()


func _scene_path() -> String:
	var cs := get_tree().current_scene
	return cs.scene_file_path if cs else ""


func _delete_save() -> void:
	if FileAccess.file_exists(GameFlow.SAVE_PATH):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(GameFlow.SAVE_PATH))


func _press_pause() -> void:
	var ev := InputEventAction.new()
	ev.action = &"pause"
	ev.pressed = true
	Input.parse_input_event(ev)


func _process(delta: float) -> void:
	if _state == "done":
		return
	_wait -= delta
	if _wait <= 0.0:
		_fail_wait("el paso " + _state)
		return
	match _state:
		"wait_menu":
			if _scene_path() == MENU:
				_step_menu()
		"wait_arrival":
			if _scene_path() == ARRIVAL:
				_step_arrival()
		"wait_level1":
			if _scene_path() == LEVEL_01:
				_level = get_tree().current_scene
				A.ok(true, "la puerta del Banco de la llegada carga el bloque 001")
				_press_pause()
				_set_state("wait_paused", 5.0)
		"wait_paused":
			_retry -= delta
			if not get_tree().paused and _retry <= 0.0:
				_retry = 0.5
				_press_pause()
			if get_tree().paused:
				var pm = _level.get("_pause_menu")
				A.ok(pm != null and bool(pm.get("visible")),
					"la pausa abre el menú de pausa en el nivel")
				_press_pause()
				_set_state("wait_unpaused", 5.0)
		"wait_unpaused":
			_retry -= delta
			if get_tree().paused and _retry <= 0.0:
				_retry = 0.5
				_press_pause()
			if not get_tree().paused:
				A.ok(true, "la misma tecla reanuda la partida")
				_play_level_001()
		"wait_transition":
			if _scene_path() == TRANSITION:
				_step_transition()
		"wait_level2":
			if _scene_path() == LEVEL_02:
				_level2 = get_tree().current_scene
				A.ok(true, "la transición carga el bloque 002")
				_press_pause()
				_set_state("wait_paused2", 5.0)
		"wait_paused2":
			_retry -= delta
			if not get_tree().paused and _retry <= 0.0:
				_retry = 0.5
				_press_pause()
			if get_tree().paused:
				(_level2.get("_pause_menu") as PauseMenu).call(
					"_back_to_menu")
				_set_state("wait_menu2", 15.0)
		"wait_menu2":
			if _scene_path() == MENU:
				_step_menu_return()
		"wait_level2_again":
			if _scene_path() == LEVEL_02:
				A.ok(true, "CONTINUE CHAIN entra al bloque en curso (002)")
				_finish()


# ------------------------------------------------------------------ pasos

func _step_menu() -> void:
	var menu := get_tree().current_scene
	A.ok(menu.has_method("ui_new_chain"),
		"el menú principal es la escena de arranque")
	var cont := menu.get("_continue_button") as Button
	A.ok(cont != null and cont.disabled,
		"sin guardado, CONTINUE CHAIN está deshabilitado")
	A.ok(GameFlow.entry_scene_for_block(1) == ARRIVAL
		and GameFlow.entry_scene_for_block(2) == LEVEL_02,
		"la entrada al 001 es su tramo de llegada; la del 002, su escena")
	menu.call("ui_new_chain")
	_set_state("wait_arrival", 30.0)


## La llegada es la apertura del 001: el conductor deja al
## jugador en el vestíbulo, tras la puerta del Banco — el
## AdvanceTrigger de la escena hace el resto (cambio real de
## escena, sin debug_hold_scene: el flujo completo, como un
## jugador que cruza el umbral).
func _step_arrival() -> void:
	A.ok(true, "NEW CHAIN entra al 001 por su tramo de llegada")
	var player := get_tree().current_scene.get_node("Player") as Node3D
	player.global_position = Vector3(0, 0.95, -57)
	_set_state("wait_level1", 30.0)


func _play_level_001() -> void:
	_lvl = _level
	_player = _lvl.get("_player") as Node3D
	var nodes := _sorted_nodes()
	var solved := true
	for n in nodes:
		if not _solve_node(n):
			solved = false
	A.ok(solved, "ruta de prueba: los 3 nodos del 001 resueltos")
	_solve_final_code()
	A.ok(bool(_lvl.get("_exit_open")),
		"el código final abre la salida del 001")
	# Etapa 2 (§4.9): el portal ya NO completa el 001 — da a la
	# esclusa de K; el bloque se cierra en el punto de extracción.
	_lvl.call("_on_exit_body_entered", _player)
	A.ok(not bool(_lvl.get("_finished")),
		"el portal del 001 ya no completa el bloque: da a la esclusa")
	# Etapa 4 (propuesta de escondites APROBADA por Sr. Stone,
	# 2026-12-20): esta ruta no recoge ninguna pieza de LA
	# HALVIN-GUN, así que la esclusa primero AVISA y retiene la
	# salida; la confirmación deliberada del jugador (aquí, la
	# reentrada tras el aviso) es la que completa el bloque.
	_lvl.call("_on_extraction_body_entered", _player)
	A.ok(not bool(_lvl.get("_finished")),
		"sin piezas, la esclusa avisa y retiene la salida del 001")
	_lvl.call("_on_extraction_body_entered", _player)
	A.ok(bool(_lvl.get("_finished")),
		"el punto de extracción sí completa el bloque 001 (salida confirmada)")
	_set_state("wait_transition", 15.0)


func _step_transition() -> void:
	A.ok(true, "tras la salida se muestra la pantalla de transición")
	var f := FileAccess.open(GameFlow.SAVE_PATH, FileAccess.READ)
	A.ok(f != null, "el guardado de campaña existe tras el escape")
	if f:
		var data = JSON.parse_string(f.get_as_text())
		f.close()
		var found := false
		if data is Dictionary:
			for x in data.get("completed", []):
				if int(x) == 1:
					found = true
		A.ok(found, "el guardado registra el bloque 001 completado")
	var next_label := get_tree().current_scene.get("next_label") as Label
	A.ok(next_label != null and next_label.text.contains("002"),
		"la transición anuncia el bloque 002")
	get_tree().current_scene.call("advance")
	_set_state("wait_level2", 30.0)


func _step_menu_return() -> void:
	A.ok(true, "desde la pausa se vuelve al menú principal")
	A.ok(not get_tree().paused, "el árbol queda sin pausa al volver")
	var menu := get_tree().current_scene
	var cont := menu.get("_continue_button") as Button
	A.ok(cont != null and not cont.disabled,
		"con guardado, CONTINUE CHAIN queda habilitado")
	menu.call("ui_continue")
	_set_state("wait_level2_again", 30.0)


# ------------------------------------------------------------------ ruta (receta dorada)

func _sorted_nodes() -> Array:
	var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
	# NodeJ/NodeI: terminales de la cáscara del 001 (cinco
	# computadoras, 2026-12-20), en su orden canónico.
	var order := {"NodeB": 0, "NodeD": 1, "NodeF": 2, "NodeJ": 3,
		"NodeI": 4, "NodeH": 5, "NodeK": 6}
	nodes.sort_custom(func(a: Node, b: Node) -> bool:
		return int(order.get(a.name, 99)) < int(order.get(b.name, 99)))
	return nodes


func _solve_node(n: Node) -> bool:
	for attempt in 5:
		if n.call("is_completed"):
			return true
		_player.global_position = n.global_position + Vector3(0, 0.95, 1.5)
		_lvl.call("_try_interact")
		var pz = _lvl.get("_puzzle")
		if pz == null:
			continue
		_solve_puzzle(pz)
	return bool(n.call("is_completed"))


func _solve_puzzle(pz: RefCounted) -> void:
	match String(pz.get("puzzle_type")):
		"hash":
			_lvl.call("_on_puzzle_option", int(pz.get("correct_index")))
		"block_sequence":
			var order: Array = []
			for i in pz.get("options").size():
				order.append([int(pz.get("options")[i]["id"]), i])
			order.sort()
			for pair in order:
				_lvl.call("_on_puzzle_option", int(pair[1]))
		"transaction_routing":
			var order2: Array = []
			for i in pz.get("options").size():
				order2.append([String(pz.get("options")[i]["id"]), i])
			order2.sort()
			for pair in order2:
				_lvl.call("_on_puzzle_option", int(pair[1]))
		"key_chain":
			for piece in ["9C", "41", "E7", "02"]:
				for i in pz.get("options").size():
					if String(pz.get("options")[i]["id"]) == piece:
						_lvl.call("_on_puzzle_option", i)
		"nonce":
			var idx := 0
			for i in pz.get("options").size():
				if int(pz.get("options")[i]["delta"]) == 1:
					idx = i
			var guard := 0
			while _lvl.get("_puzzle") != null and guard < 600:
				_lvl.call("_on_puzzle_option", idx)
				guard += 1
		"signal":
			# Signal Decryption (001): el ajuste que más
			# acerca el desplazamiento al objetivo, por paso.
			var guard2 := 0
			while _lvl.get("_puzzle") != null and guard2 < 100:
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
				_lvl.call("_on_puzzle_option", best)
				guard2 += 1


func _solve_final_code() -> void:
	var portal = _lvl.get_node_or_null("ExitPortal")
	if portal == null:
		return
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_lvl.call("_try_interact")
	var fz = _lvl.get("_final_puzzle")
	if fz == null:
		return
	var frag_map: Dictionary = _lvl.get("FRAGMENTS")
	var fragments: Array = []
	for key in ["NodeB", "NodeD", "NodeF", "NodeJ", "NodeI", "NodeH", "NodeK"]:
		if frag_map.has(key):
			fragments.append(frag_map[key])
	for frag in fragments:
		for i in fz.get("options").size():
			if String(fz.get("options")[i]["id"]) == String(frag):
				_lvl.call("_on_final_option", i)
