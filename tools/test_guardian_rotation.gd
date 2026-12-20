extends Node
## PRUEBA DE LA ESPERA ROTATIVA DEL GUARDIAN — Etapa 2 del
## Bloque 001 (diseño del mapa §4.6).
##
## Verifica, contra las reglas aprobadas:
##   1. el valor de diseño vive en un solo lugar:
##      GuardianDrone.COVERAGE_WAIT_SECONDS = 20 s por puesto;
##   2. el mecanismo de espera del cuerpo compartido: con
##      patrol_wait_time > 0 el dron LLEGA a un puesto y se
##      QUEDA cumpliendo la espera (no rota al instante), la
##      espera se cumple y entonces rota al otro puesto, donde
##      vuelve a esperar — cobertura rotativa, nunca
##      atrincherado en un solo puesto ni de paso continuo;
##   3. sin espera configurada (patrol_wait_time = 0) el dron
##      patrulla como siempre: al llegar, rota sin esperar
##      (los Scouts y los Guardianes de nodo no cambian);
##   4. un ruido fuerte CANCELA la espera: el Guardian sale a
##      investigar la posición DEL EVENTO, como siempre;
##   5. [RETIRADO el 2026-12-20] el nivel real: el 001 ya no
##      aplica la espera a ningún Guardian — el bloque queda
##      sin drones por decisión de Sr. Stone
##      (DECISION-DRONES-DEL-WATCHER-2026-12-20.md: los
##      drones son el poder de The Watcher, bloques 004–006).
##      La aplicación al nivel se verificará en su tramo;
##      aquí quedan las secciones de SISTEMA (1–4), que es
##      lo que se conserva.

var _assert: TestAssert

const GuardianScript := preload("res://scripts/drones/guardian_drone.gd")
const ScoutScript := preload("res://scripts/drones/scout_drone.gd")


func _make_drone(script: GDScript, markers: Array[Node3D],
		wait_time: float) -> CharacterBody3D:
	var drone := script.new() as CharacterBody3D
	drone.set("patrol_points", markers)
	drone.set("patrol_wait_time", wait_time)
	drone.set("patrol_speed", 3.6)
	drone.set("hover_height", 2.3)
	var cs := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = 0.45
	cs.shape = sphere
	drone.add_child(cs)
	add_child(drone)
	return drone


func _make_marker(pos: Vector3) -> Marker3D:
	var m := Marker3D.new()
	m.position = pos
	add_child(m)
	return m


func _frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. El valor de diseño, en un solo lugar -------------------
	_assert.check(is_equal_approx(GuardianScript.COVERAGE_WAIT_SECONDS, 20.0),
		"guardian: la cobertura rotativa espera 20 s por puesto (§4.6)")

	# --- 2. El mecanismo: esperar, rotar, volver a esperar ---------
	var m_a := _make_marker(Vector3(0, 2.3, 0))
	var m_b := _make_marker(Vector3(10, 2.3, 0))
	var drone := _make_drone(GuardianScript, [m_a, m_b], 0.6)
	drone.global_position = Vector3(0, 2.3, 0)
	await _frames(12)
	_assert.check(bool(drone.call("is_patrol_waiting")),
		"guardian: al llegar a un puesto ARRANCA la espera (no rota al instante)")
	_assert.check(float(drone.call("patrol_wait_remaining")) > 0.0
		and float(drone.call("patrol_wait_remaining")) <= 0.6,
		"guardian: la espera restante es la configurada (%.2f s)" % float(drone.call("patrol_wait_remaining")))
	_assert.check(drone.global_position.x < 1.0,
		"guardian: esperando sigue EN el puesto (x=%.2f)" % drone.global_position.x)
	_assert.check(int(drone.call("current_patrol_index")) == 0,
		"guardian: el puesto vigente durante la espera es el primero")
	await _frames(60)
	_assert.check(not bool(drone.call("is_patrol_waiting")),
		"guardian: cumplida la espera, la espera termina")
	_assert.check(int(drone.call("current_patrol_index")) == 1,
		"guardian: cumplida la espera, rota al otro puesto")
	_assert.check(drone.global_position.x > 1.5,
		"guardian: tras rotar está EN CAMINO al otro puesto (x=%.2f)" % drone.global_position.x)
	# El viaje son 10 m a 3,6 m/s (~2,8 s): se sondea la llegada
	# (una ventana fija contaría también la espera y el regreso).
	var arrived_waiting := false
	for i in 300:
		await get_tree().physics_frame
		if bool(drone.call("is_patrol_waiting")) \
				and int(drone.call("current_patrol_index")) == 1:
			arrived_waiting = true
			break
	_assert.check(arrived_waiting,
		"guardian: en el segundo puesto vuelve a esperar (rotativa, no de paso)")
	_assert.check(drone.global_position.x > 9.0,
		"guardian: la segunda espera es EN la esclusa (x=%.2f)" % drone.global_position.x)

	# --- 4. Un ruido fuerte cancela la espera -----------------------
	drone.call("hear_sound", Vector3(10, 2.3, -14), 1.0)
	await _frames(6)
	_assert.check(not bool(drone.call("is_patrol_waiting")),
		"guardian: un ruido fuerte CANCELA la espera")
	_assert.check((drone.call("get_noise_target") as Vector3).is_equal_approx(Vector3(10, 2.3, -14)),
		"guardian: investiga la posición DEL EVENTO, no otra")
	remove_child(drone)
	drone.free()
	remove_child(m_a)
	m_a.free()
	remove_child(m_b)
	m_b.free()

	# --- 3. Sin espera configurada: patrulla como siempre -----------
	var m_c := _make_marker(Vector3(0, 2.3, 20))
	var m_d := _make_marker(Vector3(10, 2.3, 20))
	var scout := _make_drone(ScoutScript, [m_c, m_d], 0.0)
	scout.global_position = Vector3(0, 2.3, 20)
	await _frames(12)
	_assert.check(not bool(scout.call("is_patrol_waiting")),
		"scout: sin espera configurada nunca espera")
	_assert.check(int(scout.call("current_patrol_index")) == 1,
		"scout: al llegar rota al instante, como siempre")
	remove_child(scout)
	scout.free()
	remove_child(m_c)
	m_c.free()
	remove_child(m_d)
	m_d.free()

	# --- 3b. Índices de espera: el tránsito no espera ----------------
	var m_e := _make_marker(Vector3(30, 2.3, 0))
	var m_f := _make_marker(Vector3(35, 2.3, 0))
	var m_g := _make_marker(Vector3(40, 2.3, 0))
	var routed := _make_drone(GuardianScript, [m_e, m_f, m_g], 0.5)
	var only_first: Array[int] = [0]
	routed.set("patrol_wait_indices", only_first)
	routed.global_position = Vector3(30, 2.3, 0)
	var waited_at_waypoint := false
	var reached_last := false
	for i in 600:
		await get_tree().physics_frame
		if bool(routed.call("is_patrol_waiting")) \
				and int(routed.call("current_patrol_index")) == 1:
			waited_at_waypoint = true
		if int(routed.call("current_patrol_index")) == 2:
			reached_last = true
			break
	_assert.check(not waited_at_waypoint,
		"guardian: en un punto de tránsito (fuera de los índices) NO espera")
	_assert.check(reached_last,
		"guardian: cruza el tránsito y sigue al puesto siguiente")
	remove_child(routed)
	routed.free()
	remove_child(m_e)
	m_e.free()
	remove_child(m_f)
	m_f.free()
	remove_child(m_g)
	m_g.free()

	# --- 5. El nivel real: RETIRADO (2026-12-20) --------------
	# Esta sección verificaba que el 001 aplicaba la espera
	# al Guardian de su Zona K. Por decisión de Sr. Stone
	# (DECISION-DRONES-DEL-WATCHER-2026-12-20.md) el bloque
	# queda SIN drones — son el poder de The Watcher — y la
	# aplicación de la rotativa al nivel se verificará en
	# su tramo (004–006). Quedan las secciones de SISTEMA
	# (1–4): el cuerpo GuardianDrone y su espera se
	# conservan intactos en scripts/drones/.

	_assert.finish()
