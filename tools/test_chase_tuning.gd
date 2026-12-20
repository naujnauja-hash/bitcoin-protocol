extends Node
## PRUEBA DE AJUSTE DE PERSECUCIÓN — Etapa 2 · T5 de la guía
## (PLAN-BLOQUE-1-HOY §3): el ajuste de la persecución se hace
## CON el informe de telemetría, no a ojo.
##
## Tres partidas guionizadas seguidas sobre el Bloque 001 real,
## cada una con su huida propia (bucle abierto a velocidad de
## esprint del jugador, 4,0 m/s, y un escondite distinto al
## final): se mide la duración SIMULADA de cada persecución
## (del primer frame en CHASE al primer frame fuera de CHASE)
## y se exige el criterio de aceptación de la T5:
##   - 3 persecuciones registradas por la telemetría;
##   - media dentro de la banda sana aprobada (8–45 s,
##     Telemetry.CHASE_HEALTHY_MIN/MAX);
##   - ninguna captura (la huida con habilidad funciona);
##   - el informe de telemetría sin alerta de persecución.
##
## El jugador se mueve por guion (su física está congelada, como
## en test_perception parte C): es la huida ideal de un jugador
## que no se equivoca — el suelo de la banda, no el techo. Si ni
## así la media cae en la banda, el ajuste es de valores del
## Banco (velocidad / lose_sight_time), no de la prueba.

var _assert: TestAssert
var _level: Node
var _bank: Node3D
var _player: Node3D
var _spots: Array = []

var _stage := 0
var _t := 0.0
var _run := 0
var _chase_t := -1.0
var _durations: Array = []
var _captures_at_start := 0

# Guion de huida por partida: segundos de bucle abierto antes de
# correr al escondite. Tres duraciones distintas a propósito: la
# media manda, no una sola partida afortunada.
const FLEE_TIMES := [5.0, 8.0, 11.0]
const RUN_SPEED := 4.0  # esprint del jugador (player_controller.run_speed)
const WALK_SPEED := 2.6  # caminar del jugador (player_controller.walk_speed)
# La resistencia del jugador, con SUS constantes (player_controller
# .gd): el esprint no es infinito — drena 10/s (10 s de esprint,
# tabla aprobada §7 fila 6), se agota, y hasta recuperar 35 no se
# puede volver a esprintar; caminando regenera 12,5/s (recarga
# completa en 8 s). La primera versión de esta prueba huía a 6,0
# constantes (un jugador imposible) y TODA persecución moría a
# los ~5 s por distancia de vista: la medición mentía, no el
# Banco. CAMBIO DE ESPECIFICACIÓN 2026-12-20 (Paso 1 del
# PLAN-CIERRE-BRECHAS-NIVEL-ELITE, aprobado por Sr. Stone): las
# velocidades espejo pasan de 3,5/6,0 a la tabla aprobada
# 2,6/4,0 porque el controlador volvió a la tabla; la banda de
# aceptación (8–45 s) NO se tocó.
const PlayerScript := preload("res://scripts/player/player_controller.gd")
var _stamina := 100.0
var _exhausted := false
# Bucle abierto del salón sur (sin obstáculos entre el Banco y el
# jugador: la huida es de velocidad y distancia, no de escondite).
const LOOP := [Vector2(-20, 4), Vector2(20, 4), Vector2(20, 18), Vector2(-20, 18)]
var _loop_idx := 0
var _loop_dir := 1
var _spot_target: Node3D = null
var _caught := false


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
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
	for s in get_tree().get_nodes_in_group("hiding_spots"):
		if _level.is_ancestor_of(s):
			_spots.append(s)
	_assert.check(_spots.size() >= 3,
		"T5 preparación: el 001 ofrece al menos 3 escondites para las 3 partidas (hay %d)" % _spots.size())
	_player.global_position = Vector3(0, 0.95, 47)
	# Red de seguridad: si el Banco captura, el nivel recarga la
	# escena a los 3,5 s (su comportamiento de juego); la prueba
	# lo detecta antes y termina con FAIL en vez de recargar en
	# bucle.
	if _bank.has_signal("player_caught"):
		_bank.player_caught.connect(_on_caught)


func _on_caught() -> void:
	_caught = true
	_assert.check(false, "T5 partida %d: el Banco NO captura al jugador que huye a esprint (captura = huida imposible)" % (_run + 1))
	_finish()


func _physics_process(delta: float) -> void:
	if _bank == null or _player == null:
		return
	_t += delta
	var state := int(_bank.get("current_state"))
	# Medición de la persecución en curso (tiempo simulado).
	if _chase_t >= 0.0:
		_chase_t += delta
		if state != 3:
			_durations.append(_chase_t)
			_chase_t = -1.0
			# Cierre EN EL MISMO FRAME: si la caza murió con el
			# jugador aún a la vista (corriendo al escondite),
			# dejarlo quieto durante la espera de la etapa 5
			# permitía al Banco en SEARCH reavistarlo y abrir
			# una persecución fantasma que contaminaba la
			# telemetría (4–5 inicios según el azar de búsqueda).
			# Banco al origen en PATROL y jugador lejos ya.
			_reset_bank()
			_stage = 5
			_t = 0.0
			return
	match _stage:
		0:  # Espera de arranque y arranque de la partida.
			if _t >= 1.0:
				_start_run()
		1:  # Colocado frente al Banco: debe cazar.
			if state == 3:
				_chase_t = 0.0
				_pick_loop_direction()
				_stage = 2
				_t = 0.0
			elif _t >= 3.0:
				_assert.check(false, "T5 partida %d: el Banco caza al jugador expuesto" % (_run + 1))
				_finish()
		2:  # Huida en bucle abierto.
			_move_along_loop(delta)
			if _t >= FLEE_TIMES[_run]:
				_stage = 3
				_t = 0.0
		3:  # Carrera al escondite y entrada.
			if _move_toward(_spot_target.global_position, delta):
				_level.call("_enter_hiding", _spot_target)
				_stage = 4
				_t = 0.0
			elif _t >= 10.0:
				_assert.check(false, "T5 partida %d: el jugador alcanza su escondite" % (_run + 1))
				_finish()
		4:  # Escondido: la persecución debe morir por lose_sight.
			if _t >= 20.0:
				_assert.check(false, "T5 partida %d: escondido, la persecución termina (no dura para siempre)" % (_run + 1))
				_finish()
		5:  # Fin de la partida: limpieza y siguiente.
			if _t >= 1.0:
				_assert.check(_durations.size() == _run + 1,
					"T5 partida %d: duración registrada (%.1f s)" % [_run + 1, float(_durations[_run]) if _durations.size() > _run else -1.0])
				if _run + 1 >= 3:
					# Veredicto ANTES de salir del escondite: salir
					# coloca al jugador a la vista del Banco que
					# busca por la zona y puede abrir una 4ª
					# persecución fantasma que contamina el conteo
					# de telemetría de las 3 partidas medidas
					# (visto en la suite: media del informe 6,0 s
					# con una caza extra de ~0 s).
					_verdict()
					return
				# Limpieza SIN ventana de reavistamiento: primero
				# el Banco vuelve al origen en PATROL, después el
				# jugador sale del escondite y EN EL MISMO FRAME
				# queda teletransportado lejos (47 m): entre
				# partidas el Banco no puede abrir una persecución
				# fantasma que contamine la telemetría medida
				# (visto en la suite en las transiciones 1→2).
				_reset_bank()
				_level.call("_exit_hiding")
				_player.global_position = Vector3(0, 0.95, 47)
				_run += 1
				if _run >= 3:
					_verdict()
				else:
					_stage = 0
					_t = 0.0


func _start_run() -> void:
	_reset_bank()
	_stamina = PlayerScript.STAMINA_MAX
	_exhausted = false
	_spot_target = _spots[_run % _spots.size()]
	_loop_idx = 0
	# Colocar al jugador frente al Banco con exposición total
	# verificada por el propio Perception.check (método de la
	# parte C de test_perception).
	var fwd := -_bank.global_transform.basis.z
	fwd.y = 0.0
	fwd = fwd.normalized()
	var eye: Vector3 = _bank.global_position + Vector3.UP * 1.6
	var placed := false
	for dist in [7.0, 5.0, 9.0]:
		for ang in [0.0, 35.0, -35.0]:
			var dir := fwd.rotated(Vector3.UP, deg_to_rad(ang))
			var cand: Vector3 = _bank.global_position + dir * dist
			_player.global_position = Vector3(cand.x, 0.95, cand.z)
			var r := Perception.check(_bank.get_world_3d().direct_space_state, eye, fwd, _player, 18.0, 55.0, [(_bank as CollisionObject3D).get_rid()])
			if float(r.get("exposure", 0.0)) >= 0.99:
				placed = true
				break
		if placed:
			break
	_assert.check(placed, "T5 partida %d: punto con exposición total frente al Banco" % (_run + 1))
	_stage = 1
	_t = 0.0


func _reset_bank() -> void:
	_bank.call("_set_state", 0)  # PATROL
	_bank.set("last_known_position", Vector3.ZERO)
	_bank.global_position = Vector3(0, 0, 0)
	_player.global_position = Vector3(0, 0.95, 47)


## Entrada al bucle: waypoint más cercano al jugador y sentido
## de recorrido hacia el vecino MÁS LEJOS del Banco — la huida
## nunca corre hacia el perseguidor (primera versión de esta
## prueba: el primer waypoint cruzaba al Banco y capturaba).
func _pick_loop_direction() -> void:
	var p := _player.global_position
	var best := 0
	var best_d := 1e9
	for i in LOOP.size():
		var d := Vector2(p.x, p.z).distance_to(LOOP[i])
		if d < best_d:
			best_d = d
			best = i
	var b := _bank.global_position
	var next_i := (best + 1) % LOOP.size()
	var prev_i := (best - 1 + LOOP.size()) % LOOP.size()
	var d_next := Vector2(b.x, b.z).distance_to(LOOP[next_i])
	var d_prev := Vector2(b.x, b.z).distance_to(LOOP[prev_i])
	_loop_dir = 1 if d_next >= d_prev else -1
	_loop_idx = next_i if _loop_dir == 1 else prev_i


func _move_along_loop(delta: float) -> void:
	var target2: Vector2 = LOOP[_loop_idx]
	if _move_toward(Vector3(target2.x, 0.95, target2.y), delta):
		_loop_idx = (_loop_idx + _loop_dir + LOOP.size()) % LOOP.size()


## Velocidad de huida de ESTE frame según la resistencia real:
## esprinta mientras puede (drena), camina agotado hasta
## recuperar el umbral y vuelve a esprintar (regenera caminando).
func _flee_speed(delta: float) -> float:
	if not _exhausted and _stamina > 0.0:
		_stamina = maxf(_stamina - PlayerScript.STAMINA_RUN_DRAIN * delta, 0.0)
		if _stamina <= 0.0:
			_exhausted = true
		return RUN_SPEED
	_stamina = minf(_stamina + PlayerScript.STAMINA_REGEN * delta, PlayerScript.STAMINA_MAX)
	if _exhausted and _stamina >= PlayerScript.STAMINA_RECOVER_MIN:
		_exhausted = false
	return WALK_SPEED


func _move_toward(target: Vector3, delta: float) -> bool:
	var p: Vector3 = _player.global_position
	var to := Vector3(target.x - p.x, 0, target.z - p.z)
	var dist := to.length()
	var step := _flee_speed(delta) * delta
	if dist <= step or dist < 0.3:
		_player.global_position = Vector3(target.x, 0.95, target.z)
		return true
	_player.global_position = p + to.normalized() * step
	return false


func _verdict() -> void:
	_assert.check_eq(_durations.size(), 3, "T5 tres partidas, tres persecuciones medidas")
	var total := 0.0
	for d in _durations:
		total += float(d)
		_assert.check(float(d) <= Telemetry.CHASE_HEALTHY_MAX,
			"T5 ninguna persecución supera la banda (%.1f s ≤ %.0f s)" % [float(d), Telemetry.CHASE_HEALTHY_MAX])
	var avg := total / 3.0
	_assert.check(avg >= Telemetry.CHASE_HEALTHY_MIN and avg <= Telemetry.CHASE_HEALTHY_MAX,
		"T5 MEDIA de persecución en la banda sana: %.1f s ∈ [%.0f, %.0f]" % [avg, Telemetry.CHASE_HEALTHY_MIN, Telemetry.CHASE_HEALTHY_MAX])
	_assert.check_eq(Telemetry.count("chase_start"), 3, "T5 telemetría: 3 inicios de persecución")
	_assert.check(Telemetry.count("chase_end") >= 3, "T5 telemetría: los 3 fines quedaron registrados")
	_assert.check_eq(Telemetry.count("caught"), 0, "T5 sin capturas: la huida con habilidad funciona en las 3 partidas")
	var media_alert := false
	for a in Telemetry.alerts():
		if String(a).begins_with("Persecución media"):
			media_alert = true
	_assert.check(not media_alert, "T5 el informe de telemetría no levanta alerta de persecución media")
	print("T5 duraciones: ", _durations, " media: ", avg)
	print(Telemetry.report())
	_finish()


func _finish() -> void:
	_assert.finish()
	set_physics_process(false)
