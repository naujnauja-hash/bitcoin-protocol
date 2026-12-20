extends Node
## SONDA DE MEDICIÓN — PAQUETE DE ESCAPE (2026-12-20).
##
## NO forma parte de la suite oficial: es la herramienta de
## medición de la re-medición de persecución que pide el
## REPORTE-JUGADOR-PERSECUCION-SIN-ESCAPE-2026-12-20. Mide,
## sobre el Bloque 001 real y con la velocidad de persecución
## que se le pase por argumento (-- --speed=4.4), los DOS lados
## del ajuste:
##
##   A. EL PILAR: persecución con quiebres de vista repetidos
##      alrededor del pilar de (−12, z≈8). Métricas: duración de
##      la persecución y tiempo de ATASCO del Banco (en CHASE,
##      sin atacar ni recuperarse ni estar aturdido, con
##      velocidad real < 0,5 m/s) — el defecto T5 original.
##   B. CAMPO ABIERTO: avistamiento a 10 m y a 20 m en el salón
##      sur, huida en el bucle abierto del T5. Métricas: tiempo
##      hasta el PRIMER golpe y hasta la captura (o la huida),
##      con dos perfiles de huida: caminando (2,6 — el jugador
##      agotado, el caso mortal del reporte) y esprint con el
##      modelo de resistencia real del T5.
##
## El jugador se mueve por guion (física congelada, como en
## test_chase_tuning) PERO su velocidad de guion aplica las
## reglas REALES del controlador: penalización por estado de
## salud (player.health_speed_mult()) e impulso tras golpe
## (+50 % durante 1,8 s desde cada «player_hit» de telemetría).
## Los golpes los da el Banco de verdad, con su ataque nuevo.
##
## Salida: una tabla de resultados por caso y la media de
## duración de persecución comparable con la banda sana (8–45 s).

const PlayerScript := preload("res://scripts/player/player_controller.gd")
## Espejo de las velocidades del jugador (player_controller.gd);
## 2,6/4,0 desde la reconciliación con la tabla aprobada
## (Paso 1 del PLAN-CIERRE-BRECHAS-NIVEL-ELITE, 2026-12-20).
const RUN_SPEED := 4.0
const WALK_SPEED := 2.6
const LOOP := [Vector2(-20, 4), Vector2(20, 4), Vector2(20, 18), Vector2(-20, 18)]
const PILLAR_LOOP := [Vector2(-9, 4), Vector2(-15, 4), Vector2(-15, 12), Vector2(-9, 12)]
const MAX_RUN_TIME := 60.0

var _level: Node
var _bank: Node3D
var _player: Node3D

var _speed_arg := -1.0
var _cases: Array = []
var _case_idx := -1
var _case: Dictionary = {}
var _phase := "idle"  # idle | to_chase | flee | done
var _t := 0.0
var _chase_t := -1.0
var _first_hit_t := -1.0
var _hits_seen := 0
var _burst_left := 0.0
var _stall_t := 0.0
var _outcome := ""
var _waypoints: Array = []
var _wp_idx := 0
var _wp_dir := 1
var _stamina := 100.0
var _exhausted := false
var _results: Array = []


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--speed="):
			_speed_arg = float(arg.trim_prefix("--speed="))
	Telemetry.reset()
	var ps: PackedScene = load("res://scenes/levels/level_01.tscn")
	_level = ps.instantiate()
	add_child(_level)
	for n in get_tree().get_nodes_in_group("central_bank"):
		if _level.is_ancestor_of(n):
			_bank = n
	for n in get_tree().get_nodes_in_group("player"):
		if _level.is_ancestor_of(n):
			_player = n
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		(d as Node).set_physics_process(false)
	_player.set_physics_process(false)
	if _bank.has_signal("player_caught"):
		_bank.player_caught.connect(_on_caught)
	# El nivel, al capturar, agenda recargar la escena a los
	# 3,5 s (su comportamiento de juego): en la sonda eso
	# reiniciaría la medición entera. Se desconecta SU manejador
	# de captura — la sonda escucha la señal por su cuenta y la
	# telemetría sigue enganchada al Banco.
	for c in _bank.player_caught.get_connections():
		if c.callable.get_object() == _level:
			_bank.player_caught.disconnect(c.callable)
	_cases = [
		{"name": "PILAR", "kind": "pillar", "profile": "sprint"},
		{"name": "ABIERTO-10-CAMINANDO", "kind": "open", "dist": 10.0, "profile": "walk"},
		{"name": "ABIERTO-20-CAMINANDO", "kind": "open", "dist": 20.0, "profile": "walk"},
		{"name": "ABIERTO-10-ESPRINT", "kind": "open", "dist": 10.0, "profile": "sprint"},
	]
	print("SONDA escape: chase_speed a medir = ",
		("%.1f" % _speed_arg) if _speed_arg > 0.0 else "la de la escena")
	# El primer caso se monta tras unos frames físicos (el
	# espacio de colisión y la navmesh necesitan sincronizar;
	# verificar vistas en _ready mediría un mundo vacío).
	_phase = "warmup"


var _warmup := 0


func _on_caught() -> void:
	if _phase == "flee" and _outcome == "":
		_outcome = "captura"
		_finish_case()


var _bank_home := Vector3.ZERO


func _next_case() -> void:
	_case_idx += 1
	if _case_idx >= _cases.size():
		_print_summary()
		get_tree().quit()
		return
	_case = _cases[_case_idx]
	_reset_world()
	_phase = "to_chase"
	_t = 0.0


func _reset_world() -> void:
	Telemetry.reset()
	# Banco limpio: patrulla, sin ataque ni recuperación, al origen del caso.
	_bank.call("_set_state", 0)
	_bank.set("_attack_left", 0.0)
	_bank.set("_recovery_left", 0.0)
	_bank.set("last_known_position", Vector3.ZERO)
	_bank.set("suspicion", 0.0)
	if _speed_arg > 0.0:
		_bank.set("chase_speed", _speed_arg)
	# Jugador limpio: sano, sin impulso.
	_player.set("health_state", 0)
	_hits_seen = 0
	_burst_left = 0.0
	_stamina = PlayerScript.STAMINA_MAX
	_exhausted = false
	_chase_t = -1.0
	_first_hit_t = -1.0
	_stall_t = 0.0
	_outcome = ""
	if String(_case["kind"]) == "pillar":
		# Par con vista VERIFICADA junto al pilar: se prueban
		# parejas a ambos lados hasta que Perception.check dé
		# exposición total (método de test_chase_tuning). El
		# bucle del guion rodea el pilar y rompe la vista.
		var pairs := [
			[Vector3(-16, 0.05, 5), Vector3(-9, 0.95, 5)],
			[Vector3(-16, 0.05, 11), Vector3(-9, 0.95, 11)],
			[Vector3(-9, 0.05, 5), Vector3(-16, 0.95, 5)],
			[Vector3(-9, 0.05, 11), Vector3(-16, 0.95, 11)],
		]
		var placed := false
		for pair in pairs:
			if _place_with_los(pair[0], pair[1]):
				placed = true
				break
		if not placed:
			_bank.global_position = Vector3(-16, 0.05, 5)
			_player.global_position = Vector3(-9, 0.95, 5)
			print("SONDA aviso: pilar sin pareja con exposición total")
		_waypoints = PILLAR_LOOP.duplicate()
	else:
		# Banco al oeste del salón sur mirando al este; el jugador,
		# a la distancia del caso sobre el eje del salón (z=11).
		_bank.global_position = Vector3(-20, 0.05, 11)
		_bank.look_at_from_position(_bank.global_position,
			_bank.global_position + Vector3(1, 0, 0), Vector3.UP)
		var dist := float(_case["dist"])
		_player.global_position = Vector3(-20 + dist, 0.95, 11)
		_waypoints = LOOP.duplicate()
	_bank_home = _bank.global_position
	# Waypoint inicial y SENTIDO de huida: nunca hacia el
	# perseguidor (lección del T5: la primera versión de su
	# prueba cruzaba al Banco y «capturaba» sola). En campo
	# abierto la entrada es el waypoint ESTE (el Banco nace al
	# oeste); en el pilar, el más cercano. El sentido del ciclo
	# se elige para que el SEGUNDO waypoint sea el más lejano
	# del Banco.
	if String(_case["kind"]) == "open":
		_wp_idx = 1  # (20, 4) en LOOP
		_wp_dir = 1
	else:
		var best := 0
		var best_d := 1e9
		var p := _player.global_position
		for i in _waypoints.size():
			var d := Vector2(p.x, p.z).distance_to(_waypoints[i])
			if d < best_d:
				best_d = d
				best = i
		_wp_idx = best
		var n := _waypoints.size()
		var b := _bank.global_position
		var d_next := Vector2(b.x, b.z).distance_to(_waypoints[(_wp_idx + 1) % n])
		var d_prev := Vector2(b.x, b.z).distance_to(_waypoints[(_wp_idx - 1 + n) % n])
		_wp_dir = 1 if d_next >= d_prev else -1


## Coloca Banco y jugador y orienta el Banco hacia el jugador;
## devuelve true si Perception.check da exposición total
## (≥ 0,99) — el avistamiento natural es posible desde ahí.
func _place_with_los(bank_pos: Vector3, player_pos: Vector3) -> bool:
	_bank.global_position = bank_pos
	_player.global_position = player_pos
	_bank.look_at_from_position(bank_pos,
		Vector3(player_pos.x, bank_pos.y, player_pos.z), Vector3.UP)
	var fwd := -_bank.global_transform.basis.z
	fwd.y = 0.0
	fwd = fwd.normalized()
	var eye: Vector3 = bank_pos + Vector3.UP * 1.6
	var r := Perception.check(_bank.get_world_3d().direct_space_state,
		eye, fwd, _player, 18.0, 55.0,
		[(_bank as CollisionObject3D).get_rid()])
	return float(r.get("exposure", 0.0)) >= 0.99


func _physics_process(delta: float) -> void:
	if _bank == null or _player == null or _phase == "idle":
		return
	if _phase == "warmup":
		_warmup += 1
		if _warmup >= 5:
			_phase = "idle"
			_next_case()
		return
	_t += delta
	var state := int(_bank.get("current_state"))
	if _phase == "to_chase":
		# Avistamiento controlado: el Banco queda CLAVADO en su
		# sitio (si patrullara, cerraría distancia antes de que
		# empiece la persecución y la medición mentiría) y
		# mirando al jugador, para que SU percepción lo vea.
		_bank.global_position = _bank_home
		_bank.look_at(Vector3(_player.global_position.x,
			_bank.global_position.y, _player.global_position.z),
			Vector3.UP)
		if state == 3:
			_phase = "flee"
			_chase_t = 0.0
			_t = 0.0
		elif _t >= 2.5 and float(_case.get("dist", 0.0)) > 18.0:
			# Caso de 20 m: la vista llega a 18 m — el
			# avistamiento se modela con la misma llamada que
			# hace la percepción al verlo (player_spotted):
			# el tiempo se mide desde el avistamiento con la
			# brecha íntegra del caso entre Banco y jugador.
			_bank.call("player_spotted", _player.global_position)
		elif _t >= 6.0:
			_outcome = "sin_persecucion"
			_finish_case()
		return
	if _phase != "flee":
		return
	_chase_t += delta
	# Golpes nuevos: arranca el impulso del guion y anota el primero.
	var hits := Telemetry.count("player_hit")
	if hits > _hits_seen:
		_hits_seen = hits
		_burst_left = PlayerScript.HIT_BURST_DURATION
		if _first_hit_t < 0.0:
			_first_hit_t = _chase_t
	_burst_left = maxf(_burst_left - delta, 0.0)
	# Atasco: en CHASE, sin atacar/recuperarse/aturdirse y casi quieto.
	if state == 3 and not bool(_bank.call("is_attacking")) \
			and not bool(_bank.call("is_in_recovery")) \
			and not bool(_bank.call("is_stunned")) \
			and not bool(_bank.call("is_held")):
		if (_bank as CharacterBody3D).velocity.length() < 0.5:
			_stall_t += delta
	# Huida por waypoints.
	_move_player(delta)
	if state != 3:
		_outcome = "huida"
		_finish_case()
	elif _chase_t >= MAX_RUN_TIME:
		_outcome = "timeout"
		_finish_case()


## Velocidad de guion de este frame: perfil (caminar o esprint
## con resistencia) × penalización por estado × impulso.
func _script_speed(delta: float) -> float:
	var base := WALK_SPEED
	if String(_case["profile"]) == "sprint":
		if not _exhausted and _stamina > 0.0:
			_stamina = maxf(_stamina - PlayerScript.STAMINA_RUN_DRAIN * delta, 0.0)
			if _stamina <= 0.0:
				_exhausted = true
			base = RUN_SPEED
		else:
			_stamina = minf(_stamina + PlayerScript.STAMINA_REGEN * delta,
				PlayerScript.STAMINA_MAX)
			if _exhausted and _stamina >= PlayerScript.STAMINA_RECOVER_MIN:
				_exhausted = false
			base = WALK_SPEED
	var speed := base * float(_player.call("health_speed_mult"))
	if _burst_left > 0.0:
		speed *= PlayerScript.HIT_BURST_MULT
	return speed


func _move_player(delta: float) -> void:
	var target2: Vector2 = _waypoints[_wp_idx]
	var p: Vector3 = _player.global_position
	var to := Vector3(target2.x - p.x, 0, target2.y - p.z)
	var dist := to.length()
	var step := _script_speed(delta) * delta
	if dist <= step or dist < 0.3:
		_player.global_position = Vector3(target2.x, 0.95, target2.y)
		_wp_idx = (_wp_idx + _wp_dir + _waypoints.size()) % _waypoints.size()
	else:
		_player.global_position = p + to.normalized() * step


func _finish_case() -> void:
	# Remuestreo final de golpes: la captura llega por señal
	# durante el frame físico del Banco, antes de que el
	# muestreador de esta sonda vea el último «player_hit».
	_hits_seen = Telemetry.count("player_hit")
	_results.append({
		"case": String(_case["name"]),
		"outcome": _outcome,
		"chase_time": _chase_t,
		"first_hit": _first_hit_t,
		"hits": _hits_seen,
		"stall": _stall_t,
	})
	print("SONDA caso %s → %s | persecución %.1f s | primer golpe %s | golpes %d | atasco %.1f s" % [
		String(_case["name"]), _outcome, _chase_t,
		("%.1f s" % _first_hit_t) if _first_hit_t >= 0.0 else "—",
		_hits_seen, _stall_t])
	_phase = "idle"
	_next_case()


func _print_summary() -> void:
	print("SONDA resumen (chase_speed=%s):" % (
		("%.1f" % _speed_arg) if _speed_arg > 0.0 else "escena"))
	for r in _results:
		print("  ", r)
