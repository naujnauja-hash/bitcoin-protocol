extends Node
## PRUEBA DEL SALTO DE VENTANA ANIMADO (dictado de Sr. Stone,
## 2026-12-20: al pasar por una ventana el personaje
## «desaparece y aparece en el otro lado — eso no está bien;
## debe hacer el MOVIMIENTO como en Dead by Daylight»).
##
## El cruce deja de ser un teletransporte: el controlador
## conduce el cuerpo por una trayectoria continua a través
## del vano (begin_vault), con las duraciones del estudio
## DbD (rápido 0,5 s en carrera / medio 0,9 s andando /
## lento 1,5 s agachado) y compromiso total durante el salto.
##
## Secciones:
##   1. CONTROLADOR, salto medio: la posición intermedia pasa
##      POR el vano (muestras entre origen y destino, arco por
##      encima de la barrera), ningún frame salta el cuerpo, la
##      duración medida cae en el rango y el aterrizaje es el
##      destino exacto; el cuerpo visible reparte el gesto en
##      sus tres fases hacia DbD (apoyo → paso → salida;
##      dictado 2026-12-21, REGLAS-TRAVESIA-Y-AGACHARSE §2).
##   2. CONTROLADOR, compromiso: con input contrario pulsado a
##      mitad de salto (atrás, correr, agacharse, brincar), la
##      trayectoria no se altera y no hay agachado a mitad.
##   3. CONTROLADOR, salto rápido (llegando en carrera): 0,5 s.
##   4. CONTROLADOR, salto lento (llegando agachado): 1,5 s y
##      silencioso (sin ventana de ruido de aterrizaje).
##   5. NIVEL REAL (001): [E] junto a una ventana real inicia
##      el salto animado (sin teletransporte: desplazamiento
##      por frame acotado) y deja al jugador al otro lado; con
##      el aterrizaje bloqueado por un sólido, el salto NO se
##      inicia (la cancelación de la validación sigue viva).

var _assert: TestAssert


func _step_frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


func _make_floor() -> StaticBody3D:
	var floor_body := StaticBody3D.new()
	var floor_shape := CollisionShape3D.new()
	var floor_box := BoxShape3D.new()
	floor_box.size = Vector3(40.0, 1.0, 40.0)
	floor_shape.shape = floor_box
	floor_body.position = Vector3(0.0, -0.5, 0.0)
	floor_body.add_child(floor_shape)
	add_child(floor_body)
	return floor_body


func _make_player(pos: Vector3) -> CharacterBody3D:
	var player := (load("res://scenes/player/player.tscn")
		as PackedScene).instantiate() as CharacterBody3D
	player.position = pos
	add_child(player)
	return player


## Corre un salto ya iniciado muestreando la posición en cada
## frame físico; devuelve las muestras y el conteo de frames.
func _sample_vault(player: CharacterBody3D) -> Dictionary:
	var samples: Array = []
	var frames := 0
	while bool(player.get("is_vaulting")) and frames < 240:
		await get_tree().physics_frame
		samples.append(player.global_position)
		frames += 1
	return {"samples": samples, "frames": frames}


func _max_step(samples: Array) -> float:
	var worst := 0.0
	for i in range(1, samples.size()):
		worst = maxf(worst,
			(samples[i] as Vector3).distance_to(samples[i - 1]))
	return worst


# --- 1. Salto medio: trayectoria por el vano -----------------

func _test_medium_vault() -> void:
	var floor_body := _make_floor()
	var player := await _settled_player(Vector3(0, 1.2, 0))
	var start := player.global_position
	var target := start + Vector3(0, 0, -3.4)
	var tier := String(player.call("begin_vault", target))
	_assert.check_eq(tier, "medium",
		"salto animado: andando, el tipo es «medium»")
	_assert.check(is_equal_approx(
		float(player.get("vault_duration")), 0.9),
		"salto animado: el medio dura 0,9 s (estudio DbD)")
	# El cuerpo visible reparte el gesto en sus tres fases
	# (dictado 2026-12-21, hacia el vault de Dead by
	# Daylight): apoyo (VaultStart) → paso por el vano
	# (Vault) → salida (VaultLand), en ese orden. Se muestrea
	# la fase en cada frame del cruce, junto a la posición.
	var visual := player.get_node_or_null(
		"Visual/CuerpoQuaternius")
	var samples: Array = []
	var phases: Array = []
	var frames := 0
	while bool(player.get("is_vaulting")) and frames < 240:
		await get_tree().physics_frame
		samples.append(player.global_position)
		frames += 1
		if visual:
			var st := String(visual.call("current_state"))
			if phases.is_empty() \
					or phases[phases.size() - 1] != st:
				phases.append(st)
	_assert.check(phases.has("VaultStart")
		and phases.has("Vault") and phases.has("VaultLand"),
		"salto animado: el cuerpo visible hace el gesto en tres fases (apoyo → paso → salida): %s"
		% [phases])
	_assert.check(phases.find("VaultStart") < phases.find("Vault")
		and phases.find("Vault") < phases.find("VaultLand"),
		"salto animado: las fases van en orden, sin saltarse ninguna")
	_assert.check(samples.size() >= 30,
		"salto animado: el cruce NO es instantáneo (%d muestras, no 1)"
		% samples.size())
	_assert.check(frames >= 44 and frames <= 68,
		"salto animado: duración medida en rango (%.2f s)"
		% (frames / 60.0))
	_assert.check(_max_step(samples) < 0.3,
		"salto animado: ningún frame teletransporta (paso máx %.3f m)"
		% _max_step(samples))
	# Las muestras viven entre el origen y el destino, en
	# avance monótono, y el arco pasa POR ENCIMA del vano:
	# cerca del plano medio el cuerpo va alto (la barrera
	# mide 1,05 m; el pico del arco es +1,1 m).
	var monotone := true
	var in_between := true
	var peak := -INF
	for i in samples.size():
		var p := samples[i] as Vector3
		if p.z > start.z + 0.01 or p.z < target.z - 0.01:
			in_between = false
		if i > 0 and p.z > (samples[i - 1] as Vector3).z + 0.002:
			monotone = false
		peak = maxf(peak, p.y)
	_assert.check(in_between,
		"salto animado: la trayectoria vive entre origen y destino")
	_assert.check(monotone,
		"salto animado: el avance por el vano es monótono")
	_assert.check(peak >= start.y + 0.9,
		"salto animado: el arco libra la barrera (pico +%.2f m)"
		% (peak - start.y))
	_assert.check(not bool(player.get("is_vaulting")),
		"salto animado: al aterrizar el salto termina")
	_assert.check(player.global_position.distance_to(target) < 0.02,
		"salto animado: aterriza exactamente en el destino validado")
	_assert.check(bool(player.call("landing_noise_active")),
		"salto animado: el aterrizaje abre la ventana de ruido leve")
	player.queue_free()
	await _step_frames(2)
	floor_body.queue_free()
	await _step_frames(2)


func _settled_player(pos: Vector3) -> CharacterBody3D:
	var player := _make_player(pos)
	await _step_frames(30)
	_assert.check(player.is_on_floor(),
		"salto animado: el jugador se asienta en el suelo")
	return player


# --- 2. Compromiso: el input no altera la trayectoria --------

func _test_vault_commitment() -> void:
	var floor_body := _make_floor()
	var player := await _settled_player(Vector3(10, 1.2, 10))
	var start := player.global_position
	var target := start + Vector3(0, 0, -3.4)
	player.call("begin_vault", target)
	# A mitad de salto: input contrario en todas direcciones.
	await _step_frames(20)
	Input.action_press("move_back")
	Input.action_press("run")
	Input.action_press("crouch")
	Input.action_press("jump")
	var mid_crouch := bool(player.get("is_crouching"))
	var run := await _sample_vault(player)
	Input.action_release("move_back")
	Input.action_release("run")
	Input.action_release("crouch")
	Input.action_release("jump")
	var samples: Array = run["samples"]
	_assert.check(not mid_crouch,
		"compromiso: agacharse a mitad de salto no tiene efecto")
	var on_line := true
	for p_v in samples:
		var p := p_v as Vector3
		if absf(p.x - start.x) > 0.05 or p.z > start.z + 0.01 \
				or p.z < target.z - 0.01:
			on_line = false
	_assert.check(on_line,
		"compromiso: el input contrario no desvía la trayectoria")
	_assert.check(_max_step(samples) < 0.3,
		"compromiso: ni con input hay saltos de posición")
	_assert.check(player.global_position.distance_to(target) < 0.02,
		"compromiso: el salto se completa hasta el punto validado")
	# Al aterrizar el control vuelve: caminar mueve al jugador.
	var landed := player.global_position
	Input.action_press("move_forward")
	await _step_frames(20)
	Input.action_release("move_forward")
	_assert.check(player.global_position.distance_to(landed) > 0.3,
		"compromiso: tras aterrizar, el control vuelve al jugador")
	player.queue_free()
	await _step_frames(2)
	floor_body.queue_free()
	await _step_frames(2)


# --- 3. Salto rápido llegando en carrera ---------------------

func _test_fast_vault() -> void:
	var floor_body := _make_floor()
	var player := await _settled_player(Vector3(-10, 1.2, 10))
	Input.action_press("run")
	Input.action_press("move_forward")
	var guard := 0
	while not bool(player.get("is_running")) and guard < 40:
		await get_tree().physics_frame
		guard += 1
	_assert.check(bool(player.get("is_running")),
		"salto rápido: el jugador llega corriendo")
	var target := player.global_position + Vector3(0, 0, -3.4)
	var tier := String(player.call("begin_vault", target))
	Input.action_release("run")
	Input.action_release("move_forward")
	_assert.check_eq(tier, "fast",
		"salto rápido: en carrera, el tipo es «fast»")
	_assert.check(is_equal_approx(
		float(player.get("vault_duration")), 0.5),
		"salto rápido: dura 0,5 s (estudio DbD)")
	var run := await _sample_vault(player)
	var frames := int(run["frames"])
	_assert.check(frames >= 22 and frames <= 42,
		"salto rápido: duración medida en rango (%.2f s)"
		% (frames / 60.0))
	_assert.check(player.global_position.distance_to(target) < 0.02,
		"salto rápido: aterriza en el destino validado")
	player.queue_free()
	await _step_frames(2)
	floor_body.queue_free()
	await _step_frames(2)


# --- 4. Salto lento llegando agachado: 1,5 s y silencioso ----

func _test_slow_vault() -> void:
	var floor_body := _make_floor()
	var player := await _settled_player(Vector3(15, 1.2, -10))
	Input.action_press("crouch")
	var guard := 0
	while not bool(player.get("is_crouching")) and guard < 40:
		await get_tree().physics_frame
		guard += 1
	_assert.check(bool(player.get("is_crouching")),
		"salto lento: el jugador llega agachado")
	var target := player.global_position + Vector3(0, 0, -3.4)
	var tier := String(player.call("begin_vault", target))
	Input.action_release("crouch")
	_assert.check_eq(tier, "slow",
		"salto lento: agachado, el tipo es «slow»")
	_assert.check(is_equal_approx(
		float(player.get("vault_duration")), 1.5),
		"salto lento: dura 1,5 s (estudio DbD)")
	var run := await _sample_vault(player)
	var frames := int(run["frames"])
	_assert.check(frames >= 78 and frames <= 104,
		"salto lento: duración medida en rango (%.2f s)"
		% (frames / 60.0))
	_assert.check(player.global_position.distance_to(target) < 0.02,
		"salto lento: aterriza en el destino validado")
	_assert.check(not bool(player.call("landing_noise_active")),
		"salto lento: silencioso — sin ruido de aterrizaje")
	player.queue_free()
	await _step_frames(2)
	floor_body.queue_free()
	await _step_frames(2)


# --- 5. Nivel real: [E] cruza animado; bloqueado, no inicia --

func _test_level_vault() -> void:
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await _step_frames(15)
	var player := level.get("_player") as CharacterBody3D
	_assert.check(player != null,
		"nivel real: el 001 trae jugador")
	var windows := get_tree().get_nodes_in_group("vault_windows")
	_assert.check(windows.size() > 0,
		"nivel real: el 001 trae ventanas saltables")
	# Se busca una ventana cuyo [E] inicie el salto (la cadena
	# de interacción da prioridad a puertas/recogibles si los
	# hay en su radio: se prueban hasta dar con el cruce).
	var crossed_win: Node3D = null
	var side_sign := 0.0
	for w_v in windows:
		var w := w_v as Node3D
		var axis := String(w.get("cross_axis"))
		var off := Vector3(0, 0, 1.6)
		if axis == "x":
			off = Vector3(1.6, 0, 0)
		player.velocity = Vector3.ZERO
		player.global_position = w.global_position + off \
			+ Vector3(0, 0.95, 0)
		await _step_frames(4)
		var before := player.global_position
		(level as BaseLevel).call("_try_interact")
		if bool(player.get("is_vaulting")):
			crossed_win = w
			if axis != "x":
				side_sign = signf(before.z - w.global_position.z)
			else:
				side_sign = signf(before.x - w.global_position.x)
			# Muestreo del cruce en el nivel real: ningún
			# frame puede mover al jugador de golpe.
			var worst := 0.0
			var prev := player.global_position
			var guard := 0
			while bool(player.get("is_vaulting")) and guard < 240:
				await get_tree().physics_frame
				worst = maxf(worst,
					player.global_position.distance_to(prev))
				prev = player.global_position
				guard += 1
			_assert.check(worst < 0.3,
				"nivel real: el cruce es continuo (paso máx %.3f m)"
				% worst)
			break
	_assert.check(crossed_win != null,
		"nivel real: [E] junto a una ventana inicia el salto animado")
	if crossed_win != null:
		var axis2 := String(crossed_win.get("cross_axis"))
		var after_sign := 0.0
		if axis2 != "x":
			after_sign = signf(player.global_position.z
				- crossed_win.global_position.z)
		else:
			after_sign = signf(player.global_position.x
				- crossed_win.global_position.x)
		_assert.check(after_sign != 0.0 and after_sign != side_sign,
			"nivel real: el jugador queda al otro lado de la ventana")
		# Bloqueo: un sólido sobre TODOS los aterrizajes de
		# esa ventana → la validación cancela y el salto no
		# se inicia (el jugador ni se mueve).
		var w := crossed_win
		var back := Vector3(0, 0, 1.6)
		var box_center := w.global_position + Vector3(0, 1.5, -2.6)
		var box_size := Vector3(7, 3, 4.4)
		if axis2 == "x":
			back = Vector3(1.6, 0, 0)
			box_center = w.global_position + Vector3(-2.6, 1.5, 0)
			box_size = Vector3(4.4, 3, 7)
		var wall := StaticBody3D.new()
		var wshape := CollisionShape3D.new()
		var wbox := BoxShape3D.new()
		wbox.size = box_size
		wshape.shape = wbox
		wall.add_child(wshape)
		wall.position = box_center
		add_child(wall)
		await _step_frames(3)
		player.velocity = Vector3.ZERO
		player.global_position = w.global_position + back \
			+ Vector3(0, 0.95, 0)
		await _step_frames(4)
		var still := player.global_position
		(level as BaseLevel).call("_try_interact")
		await _step_frames(3)
		_assert.check(not bool(player.get("is_vaulting")),
			"nivel real: aterrizaje bloqueado → el salto NO se inicia")
		_assert.check(player.global_position.distance_to(still) < 0.1,
			"nivel real: cancelado, el jugador no se mueve")
		wall.queue_free()
	level.queue_free()
	await _step_frames(3)


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	await _test_medium_vault()
	await _test_vault_commitment()
	await _test_fast_vault()
	await _test_slow_vault()
	await _test_level_vault()
	_assert.finish()
