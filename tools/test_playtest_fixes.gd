extends Node
## PRUEBAS DE LOS ARREGLOS DEL PLAYTEST 2026-12-20 (Paquete 1):
## los defectos que Sr. Stone vio jugando la v12, cada uno con
## su causa cerrada por el diagnóstico del mismo día.
##
## Secciones:
##   1. AGACHARSE: la pose VISUAL contra el suelo — los pies
##      del maniquí no pueden bajar de −0,05 m respecto al
##      suelo ni quieto ni caminando agachado (antes: 0,19–0,37
##      m BAJO el suelo; ninguna prueba medía la pose visual y
##      por eso el defecto llegó al jugador).
##   2. ESCONDITES: exit_position() rota el offset de salida
##      con la orientación del escondite (antes lo sumaba en
##      ejes globales: en un escondite girado, la salida podía
##      depositar al jugador dentro del muro o detrás de él).
##   3. PUERTAS DE PERSECUCIÓN: cerrar con el jugador en el
##      vano NO materializa el panel dentro de su cápsula — el
##      cierre espera a que el vano quede libre.
##   4. VENTANAS SALTABLES: el aterrizaje de cruce se valida
##      contra los sólidos; si el destino exacto está ocupado
##      se busca el punto libre más cercano sobre la línea de
##      cruce, y si no hay ninguno se cancela (Vector3.INF).
##   5. EMP: desactiva sensores de suelo en su radio (ruta que
##      no existía) y, sin ningún blanco en rango, NO gasta la
##      carga.
##   6. EMP VISIBLE (DECISION-EMP-ANIMACION-RADIO-2026-12-21):
##      al activarse nace una onda que crece hasta el radio
##      REAL del aparato (emp_radius, aquí fijado en 6,5 m
##      para probar que la onda lee ese número y no una
##      constante), el aparato muestra su activación, el
##      sensor dentro del radio muestra el golpe y el de
##      fuera no reacciona ni se apaga.

var _assert: TestAssert


func _step_frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


# --- 1. La pose agachada contra el suelo ---------------------

## La Y mínima de las mallas de ambas piernas (el fondo del
## pie) en coordenadas del mundo.
func _feet_min_y(player: Node3D) -> float:
	var min_y := INF
	for leg_name in ["LegL", "LegR"]:
		var leg := player.get_node("Visual/Body/" + leg_name) as Node3D
		for child in leg.get_children():
			if child is MeshInstance3D:
				var mesh := child as MeshInstance3D
				var gaabb := mesh.global_transform * mesh.get_aabb()
				min_y = minf(min_y, gaabb.position.y)
	return min_y


func _test_crouch_pose() -> void:
	var floor_body := StaticBody3D.new()
	var floor_shape := CollisionShape3D.new()
	var floor_box := BoxShape3D.new()
	floor_box.size = Vector3(30.0, 1.0, 30.0)
	floor_shape.shape = floor_box
	floor_body.position = Vector3(0.0, -0.5, 0.0)
	floor_body.add_child(floor_shape)
	add_child(floor_body)

	var player := (load("res://scenes/player/player.tscn")
		as PackedScene).instantiate() as CharacterBody3D
	player.position = Vector3(0.0, 1.2, 0.0)
	add_child(player)
	await _step_frames(30)
	_assert.check(player.is_on_floor(),
		"agacharse: el jugador se asienta en el suelo")
	# Sanidad: de pie, los pies ya nacen sobre el suelo.
	var stand_min := _feet_min_y(player)
	_assert.check(stand_min >= -0.05,
		"agacharse: de pie los pies están sobre el suelo (medido %.3f m)" % stand_min)

	# Agachado quieto: que la mezcla de agacharse converja y
	# muestrear la pose unos frames.
	Input.action_press("crouch")
	await _step_frames(45)
	_assert.check(bool(player.get("is_crouching")),
		"agacharse: el jugador está agachado para la prueba")
	var crouch_min := INF
	for i in 15:
		await get_tree().physics_frame
		crouch_min = minf(crouch_min, _feet_min_y(player))
	_assert.check(crouch_min >= -0.05,
		"agacharse: quieto, ningún pie baja de −0,05 m (peor medido %.3f m)" % crouch_min)

	# Agachado caminando: el balanceo de marcha se suma al
	# pliegue — era el peor frame del defecto (0,367 m).
	Input.action_press("move_forward")
	var walk_min := INF
	for i in 90:
		await get_tree().physics_frame
		walk_min = minf(walk_min, _feet_min_y(player))
	_assert.check(walk_min >= -0.05,
		"agacharse: caminando, ningún pie baja de −0,05 m (peor medido %.3f m)" % walk_min)
	Input.action_release("move_forward")
	Input.action_release("crouch")
	await _step_frames(5)
	player.queue_free()
	await _step_frames(2)
	floor_body.queue_free()
	await _step_frames(2)


# --- 2. La salida del escondite rota con el escondite -------

func _test_hiding_exit() -> void:
	var spot := HidingSpot.new()
	spot.position = Vector3(-20, 0, -20)
	spot.rotation.y = PI / 2.0
	spot.exit_offset = Vector3(0, 0, 1.6)
	add_child(spot)
	await _step_frames(2)
	# Con rotación Y de 90°, el +Z local del escondite apunta
	# al +X del mundo: la salida cae 1,6 m en +X, no en +Z.
	_assert.check(spot.exit_position().distance_to(
		Vector3(-20 + 1.6, 0, -20)) < 0.01,
		"escondites: la salida rota con el escondite (90° → +X)")
	# Sin rotación, la conducta de siempre: +Z global.
	var spot2 := HidingSpot.new()
	spot2.position = Vector3(-24, 0, -20)
	spot2.exit_offset = Vector3(0, 0, 1.6)
	add_child(spot2)
	await _step_frames(2)
	_assert.check(spot2.exit_position().distance_to(
		Vector3(-24, 0, -20 + 1.6)) < 0.01,
		"escondites: sin rotación, la salida es la de siempre (+Z)")
	spot.queue_free()
	spot2.queue_free()
	await _step_frames(2)


# --- 3. La puerta no se materializa sobre el jugador --------

func _make_door() -> ChaseDoor:
	var door := ChaseDoor.new()
	var body := StaticBody3D.new()
	body.name = "DoorBody"
	body.collision_mask = 0
	var panel := MeshInstance3D.new()
	panel.name = "DoorPanelMesh"
	var pm := BoxMesh.new()
	pm.size = Vector3(5.2, 3.2, 0.3)
	panel.mesh = pm
	panel.position = Vector3(5.4, 1.6, 0)
	body.add_child(panel)
	var shape := CollisionShape3D.new()
	shape.name = "DoorShape"
	var box := BoxShape3D.new()
	box.size = Vector3(5.2, 3.2, 0.3)
	shape.shape = box
	shape.position = Vector3(5.4, 1.6, 0)
	body.add_child(shape)
	door.add_child(body)
	return door


func _test_door_deferred_close() -> void:
	var door := _make_door()
	door.position = Vector3(20, 0, 20)
	add_child(door)
	var fake := Node3D.new()
	fake.add_to_group("player")
	add_child(fake)
	await _step_frames(3)
	# Vano libre: el cierre es inmediato, como siempre.
	fake.global_position = door.global_position + Vector3(10, 0, 0)
	door.set_closed(true)
	_assert.check(door.is_closed,
		"puertas: con el vano libre, cerrar es inmediato")
	door.set_closed(false)
	_assert.check(not door.is_closed,
		"puertas: abrir es inmediato")
	# Jugador EN el vano: el cierre queda pendiente — el panel
	# no se materializa dentro de su cápsula.
	fake.global_position = door.global_position
	door.set_closed(true)
	_assert.check(not door.is_closed,
		"puertas: con el jugador en el vano, el cierre se difiere")
	await _step_frames(6)
	_assert.check(not door.is_closed,
		"puertas: el cierre sigue pendiente mientras el vano esté ocupado")
	# Al salir el jugador, el cierre se completa solo.
	fake.global_position = door.global_position + Vector3(0, 0, 6)
	var completed := false
	for i in 15:
		await get_tree().physics_frame
		if door.is_closed:
			completed = true
			break
	_assert.check(completed,
		"puertas: al liberarse el vano, el cierre pendiente se completa")
	door.queue_free()
	fake.queue_free()
	await _step_frames(2)


# --- 4. El cruce de ventana se valida contra los sólidos ----

func _solid_box(size: Vector3, pos: Vector3) -> StaticBody3D:
	var body := StaticBody3D.new()
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	body.add_child(shape)
	body.position = pos
	add_child(body)
	return body


func _test_vault_validation() -> void:
	# Escenario: ventana en el origen (cruce en Z, 3,4 m), su
	# barrera baja, y tres destinos distintos según la X.
	_solid_box(Vector3(60, 1, 60), Vector3(0, -0.5, 0)) # suelo
	_solid_box(Vector3(4.4, 1.05, 0.3), Vector3(0, 0.525, 0)) # barrera
	# X=0: un muro ocupa el destino nominal (z −4,2..−3,0).
	_solid_box(Vector3(6, 3, 1.2), Vector3(0, 1.5, -3.6))
	# X=40: un muro ancho ocupa TODOS los destinos (−4,5..−1,5).
	_solid_box(Vector3(6, 3, 3.0), Vector3(40, 1.5, -3.0))
	var win := VaultWindow.new()
	win.position = Vector3.ZERO
	add_child(win)
	var win_free := VaultWindow.new()
	win_free.position = Vector3(20, 0, 0)
	add_child(win_free)
	var win_blocked := VaultWindow.new()
	win_blocked.position = Vector3(40, 0, 0)
	add_child(win_blocked)
	await _step_frames(5)

	# Destino libre: se devuelve el nominal, como siempre.
	var free_target := win_free.validated_cross_position(
		Vector3(20, 0.9, 1.2))
	_assert.check(free_target.distance_to(Vector3(20, 0.9, -3.4)) < 0.01,
		"ventanas: destino libre → el aterrizaje nominal de siempre")
	# Destino nominal ocupado: el punto libre más cercano
	# sobre la línea de cruce (2,6 m; el de 3,0 aún toca el muro).
	var near_target := win.validated_cross_position(Vector3(0, 0.9, 1.2))
	_assert.check(near_target != Vector3.INF
		and absf(near_target.z - (-2.6)) < 0.01,
		"ventanas: destino ocupado → punto libre más cercano (z = %.2f)"
		% near_target.z)
	# Todo ocupado: se cancela (Vector3.INF), sin aterrizaje.
	var blocked := win_blocked.validated_cross_position(
		Vector3(40, 0.9, 1.2))
	_assert.check(blocked == Vector3.INF,
		"ventanas: sin ningún punto libre → cruce cancelado (INF)")
	win.queue_free()
	win_free.queue_free()
	win_blocked.queue_free()
	await _step_frames(2)


# --- 5. El EMP contra los sensores de suelo -----------------

func _test_emp_sensors() -> void:
	var sensor := FloorSensor.new()
	sensor.position = Vector3(-40, 0, 20)
	add_child(sensor)
	var emp := Node3D.new()
	emp.set_script(load("res://scripts/items/emp_device.gd"))
	emp.position = Vector3(-40, 0, 23)
	emp.set("disable_duration", 0.6)
	add_child(emp)
	await _step_frames(3)
	var outside := sensor.global_position + Vector3(5, 0, 0)
	var inside := sensor.global_position + Vector3(0.5, 0, 0)
	# Línea base: sin EMP, cruzar la zona registra el paso.
	sensor.step_check(outside, false)
	_assert.check(bool(sensor.step_check(inside, false)),
		"EMP: sin pulso, el sensor registra el paso (línea base)")
	sensor.step_check(outside, false)
	# El pulso: gasta una carga y apaga el sensor en su radio.
	_assert.check(bool(emp.call("activate_emp")),
		"EMP: con un sensor en rango, el pulso se activa")
	_assert.check_eq(int(emp.get("charges")), 1,
		"EMP: se gasta exactamente una carga")
	_assert.check(sensor.is_emp_disabled(),
		"EMP: el sensor queda apagado por el pulso")
	sensor.step_check(inside, false)
	_assert.check_eq(sensor.steps_registered, 1,
		"EMP: apagado, el sensor NO registra pasos")
	# Al expirar la duración diseñada, vuelve a registrar.
	var waited := 0
	while sensor.is_emp_disabled() and waited < 180:
		await get_tree().physics_frame
		waited += 1
	_assert.check(not sensor.is_emp_disabled(),
		"EMP: el apagado expira con su duración")
	sensor.step_check(outside, false)
	_assert.check(bool(sensor.step_check(inside, false)),
		"EMP: expirado el apagado, el sensor registra de nuevo")
	# Sin blancos en rango: la carga NO se gasta.
	emp.global_position = Vector3(60, 0, 60)
	_assert.check(not bool(emp.call("activate_emp")),
		"EMP: sin blancos en rango, el pulso no se activa")
	_assert.check_eq(int(emp.get("charges")), 1,
		"EMP: sin blancos en rango, la carga NO se gasta")
	sensor.queue_free()
	emp.queue_free()
	await _step_frames(2)


# --- 6. El EMP se ve: onda con su radio, aparato y golpe -----

func _test_emp_visuals() -> void:
	var sensor_in := FloorSensor.new()
	sensor_in.position = Vector3(-40, 0, 20)
	add_child(sensor_in)
	var sensor_out := FloorSensor.new()
	sensor_out.position = Vector3(-40, 0, -30)
	add_child(sensor_out)
	var emp := Node3D.new()
	emp.set_script(load("res://scripts/items/emp_device.gd"))
	emp.position = Vector3(-40, 0, 23)
	# Radio distinto del de fábrica (8,0): si la onda creciera
	# hasta una constante decorativa en vez de leer emp_radius,
	# esta prueba lo cazaría.
	emp.set("emp_radius", 6.5)
	emp.set("disable_duration", 5.0)
	add_child(emp)
	await _step_frames(3)
	_assert.check(emp.get("last_wave") == null,
		"EMP visible: sin pulso, no hay onda")
	_assert.check(bool(emp.call("activate_emp")),
		"EMP visible: con un sensor en rango, el pulso se activa")
	# La onda nace con el radio real del aparato.
	var wave = emp.get("last_wave")
	_assert.check(wave != null,
		"EMP visible: al activarse nace la onda del pulso")
	_assert.check(absf(float(wave.get("target_radius")) - 6.5) < 0.01,
		"EMP visible: la onda crece hasta emp_radius (6,5 m), no a una constante")
	# El aparato muestra su activación en el mismo instante.
	_assert.check(bool(emp.call("is_showing_activation")),
		"EMP visible: el aparato muestra su activación al dispararse")
	# El blanco dentro del radio muestra el golpe; el de fuera, no.
	_assert.check(sensor_in.is_emp_disabled(),
		"EMP visible: el sensor dentro del radio queda apagado")
	_assert.check(sensor_in.is_showing_emp_hit(),
		"EMP visible: el sensor dentro del radio muestra el golpe")
	_assert.check(not sensor_out.is_emp_disabled(),
		"EMP visible: el sensor fuera del radio NO se apaga")
	_assert.check(not sensor_out.is_showing_emp_hit(),
		"EMP visible: el sensor fuera del radio NO muestra golpe")
	# La onda crece de verdad y luego se disipa y se libera.
	await _step_frames(15)
	_assert.check(is_instance_valid(wave),
		"EMP visible: la onda sigue viva a mitad de su expansión")
	var mid_radius := float(wave.call("current_radius"))
	_assert.check(mid_radius > 0.5 and mid_radius <= 6.51,
		"EMP visible: la onda crece hacia su radio (medido %.2f m)" % mid_radius)
	var freed := false
	for i in 240:
		await get_tree().physics_frame
		if not is_instance_valid(wave):
			freed = true
			break
	_assert.check(freed,
		"EMP visible: la onda se disipa y se libera al terminar")
	sensor_in.queue_free()
	sensor_out.queue_free()
	emp.queue_free()
	await _step_frames(2)


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	await _test_crouch_pose()
	await _test_hiding_exit()
	await _test_door_deferred_close()
	await _test_vault_validation()
	await _test_emp_sensors()
	await _test_emp_visuals()
	_assert.finish()
