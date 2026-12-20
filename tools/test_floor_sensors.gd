extends Node
## PRUEBA DE LOS SENSORES DE SUELO — Etapa 2 del Bloque 001
## (capa de vigilancia del Banquero, diseño del mapa §4.5;
## «NUESTROS NÚMEROS» #26 y #29).
##
## Verifica, contra las reglas aprobadas:
##   1. las constantes (desactivación 4 s agachado, despertar a
##      los 60 s de quietud);
##   2. la lógica pura: cruzar de pie dispara UNA vez por entrada,
##      agachado no dispara, salir y reentrar vuelve a disparar;
##   3. la consola: 4 s agachado y quieto junto a ella desactiva;
##      de pie, moviéndose o lejos no avanza (y se reinicia);
##   4. el sensor dormido: 60 s quieto cerca despierta y registra
##      el paso; moverse reinicia la cuenta;
##   5. las 5 zonas colocadas en el Bloque 001 en sus posiciones
##      del diseño, el Director contando los pasos y NINGÚN
##      sensor en el Bloque 002;
##   6. el ciclo en el nivel real: el jugador cruza el umbral
##      F<->J de pie y el Director suma el paso; agachado, no.

var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Constantes aprobadas --------------------------------
	_assert.check(is_equal_approx(FloorSensor.DISABLE_TIME, 4.0),
		"sensores: desactivación en consola 4 s")
	_assert.check(is_equal_approx(FloorSensor.STILL_WAKE_TIME, 60.0),
		"sensores: el dormido despierta a los 60 s de quietud")
	_assert.check(FloorSensor.ZONES_001.size() == 5,
		"sensores: el Bloque 001 tiene 5 zonas (§4.5)")

	# --- 2. Lógica pura de cruce --------------------------------
	var probe := FloorSensor.new()
	probe.zone_radius = 2.0
	add_child(probe)
	probe.global_position = Vector3.ZERO
	_assert.check(probe.step_check(Vector3(5, 0, 0), false) == false,
		"sensores: fuera de la zona no dispara")
	_assert.check(probe.step_check(Vector3(1, 0, 0), false),
		"sensores: cruzar de pie dispara el paso")
	_assert.check(probe.steps_registered == 1,
		"sensores: un paso registrado")
	_assert.check(not probe.step_check(Vector3(0.5, 0, 0), false),
		"sensores: seguir dentro no repite el paso")
	_assert.check(not probe.step_check(Vector3(5, 0, 0), false),
		"sensores: salir no dispara")
	_assert.check(probe.step_check(Vector3(1, 0, 0), false),
		"sensores: reentrar vuelve a disparar")
	_assert.check(probe.steps_registered == 2,
		"sensores: dos entradas = dos pasos")
	_assert.check(not probe.step_check(Vector3(5, 0, 0), false),
		"sensores: salir (preparar cruce agachado)")
	_assert.check(not probe.step_check(Vector3(1, 0, 0), true),
		"sensores: agachado NO dispara")
	_assert.check(probe.steps_registered == 2,
		"sensores: el cruce agachado no suma paso")

	# --- 3. La consola de desactivación --------------------------
	probe.console_position = Vector3(3, 0, 0)
	_assert.check(not probe.disable_tick(4.0, Vector3(3, 0, 0), false, false),
		"sensores: de pie en la consola no desactiva")
	_assert.check(not probe.disable_tick(4.0, Vector3(3, 0, 0), true, true),
		"sensores: moviéndose en la consola no desactiva")
	_assert.check(not probe.disable_tick(4.0, Vector3(9, 0, 0), true, false),
		"sensores: lejos de la consola no desactiva")
	_assert.check(not probe.disable_tick(3.9, Vector3(3, 0, 0), true, false),
		"sensores: 3,9 s agachado no bastan")
	_assert.check(is_equal_approx(probe.disable_progress, 3.9),
		"sensores: el avance se acumula en postura")
	probe.interrupt_disable()
	_assert.check(is_equal_approx(probe.disable_progress, 0.0),
		"sensores: interrumpir reinicia la desactivación")
	_assert.check(probe.disable_tick(4.0, Vector3(3, 0, 0), true, false),
		"sensores: 4 s agachado y quieto desactivan")
	_assert.check(probe.state == FloorSensor.SensorState.DISABLED,
		"sensores: el sensor queda desactivado")
	_assert.check(not probe.step_check(Vector3(5, 0, 0), false),
		"sensores: desactivado, salir no dispara")
	_assert.check(not probe.step_check(Vector3(1, 0, 0), false),
		"sensores: desactivado no registra pasos")
	remove_child(probe)
	probe.free()

	# --- 4. El sensor dormido ------------------------------------
	var sleeper := FloorSensor.new()
	sleeper.zone_radius = 2.0
	add_child(sleeper)
	sleeper.global_position = Vector3.ZERO
	_assert.check(not sleeper.still_tick(59.0, Vector3(2, 0, 0), false),
		"sensores: 59 s quieto cerca no despierta aún")
	_assert.check(not sleeper.still_tick(5.0, Vector3(2, 0, 0), true),
		"sensores: moverse reinicia la quietud")
	_assert.check(is_equal_approx(sleeper.still_time, 0.0),
		"sensores: la quietud vuelve a cero al moverse")
	_assert.check(not sleeper.still_tick(30.0, Vector3(9, 0, 0), false),
		"sensores: quieto pero lejos no despierta")
	_assert.check(sleeper.still_tick(60.0, Vector3(2, 0, 0), false),
		"sensores: 60 s quieto cerca DESPIERTA el sensor")
	_assert.check(sleeper.steps_registered == 1,
		"sensores: despertar registra el paso por el mismo canal")
	remove_child(sleeper)
	sleeper.free()

	# --- 5–6. Las zonas en el nivel real --------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var sensors := get_tree().get_nodes_in_group("floor_sensors")
	_assert.check(sensors.size() == 5,
		"sensores 001: 5 zonas en el nivel (hay %d)" % sensors.size())
	var positions_ok := sensors.size() == 5
	for i in sensors.size():
		var want: Dictionary = FloorSensor.ZONES_001[i]
		var got := sensors[i] as FloorSensor
		if got.sensor_id != String(want["id"]) \
				or got.global_position.distance_to(want["center"]) > 0.01:
			positions_ok = false
	_assert.check(positions_ok,
		"sensores 001: posiciones e ids = diseño §4.5")

	var director: Node = level.get_node_or_null("ThreatDirector")
	_assert.check(director != null, "sensores 001: hay Threat Director")
	var player: Node3D = get_tree().get_first_node_in_group("player")
	_assert.check(player != null, "sensores 001: hay jugador")
	var before := int(director.get("sensor_steps"))
	var umbral: FloorSensor = null
	for s in sensors:
		if (s as FloorSensor).sensor_id == "fj_umbral":
			umbral = s
	_assert.check(umbral != null, "sensores 001: existe el umbral F<->J")
	# Cruzar el umbral de pie por el ciclo real del nivel.
	player.global_position = umbral.global_position + Vector3(0, 0, 6)
	await get_tree().physics_frame
	player.global_position = umbral.global_position
	for i in 6:
		(level as BaseLevel).call("_tick_level_systems", 0.1)
	_assert.check(int(director.get("sensor_steps")) == before + 1,
		"sensores 001: cruzar de pie suma UN paso al Director")
	# Agachado, el mismo cruce no suma. El agachado se pide por la
	# acción real: el controlador lo reescribe desde Input cada
	# frame físico, así que fijar la variable no bastaría.
	Input.action_press("crouch")
	player.global_position = umbral.global_position + Vector3(0, 0, 6)
	await get_tree().physics_frame
	await get_tree().physics_frame
	_assert.check(bool(player.get("is_crouching")),
		"sensores 001: el jugador está agachado para el cruce")
	(level as BaseLevel).call("_tick_level_systems", 0.1)
	player.global_position = umbral.global_position
	for i in 6:
		(level as BaseLevel).call("_tick_level_systems", 0.1)
	_assert.check(int(director.get("sensor_steps")) == before + 1,
		"sensores 001: cruzar agachado NO suma paso")
	Input.action_release("crouch")
	remove_child(level)
	level.free()
	await get_tree().process_frame

	# --- Solo del 001 ---------------------------------------------
	var packed2: PackedScene = load("res://scenes/levels/level_02.tscn")
	var level2: Node = packed2.instantiate()
	add_child(level2)
	await get_tree().physics_frame
	_assert.check(get_tree().get_nodes_in_group("floor_sensors").size() == 0,
		"sensores: el Bloque 002 no tiene sensores de suelo")
	remove_child(level2)
	level2.free()
	_assert.finish()
