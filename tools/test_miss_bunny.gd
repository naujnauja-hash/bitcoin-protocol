extends Node
## PRUEBA DE MISS BUNNY — Paso 4 (construcción del personaje,
## orden de Sr. Stone del 2026-12-20). Verifica contra la
## construcción real:
##
##   1. EL CUERPO: su figura se instancia sobre el esqueleto
##      base único (53 huesos) con las piezas de su imagen
##      oficial (máscara, orejas, corsé, falda, telón) y su
##      máquina de animación nace en la espera (Idle).
##   2. EL OJO-VÓRTICE: un proyectil tragado no le hace daño
##      (sigue presente, intacta) y no suelta la línea; el
##      SEGUNDO proyectil sí: su línea llega verbatim
##      («Te sorprendería todo lo que puede entrar en estos
##      agujeros», directiva del 2026-12-20).
##   3. LA RECEPCIÓN: con un jugador en su espacio, el guion
##      cerrado del Bloque 001 corre entero y en orden — los
##      dos datos reales (el dinero se escucha; el corredor
##      chapotea) y la despedida — y la recepción queda
##      registrada como cumplida. La variante corta de
##      repetición (guion §8) corre la suya.
##   4. EN EL NIVEL 001: ella está en su punto (0, +30,5);
##      dispararle con la PEACEMAKER gasta el cartucho y el
##      vórtice se traga la bala (dos veces, con su línea al
##      HUD a la segunda), y su recepción se completa dentro
##      del nivel con el jugador real.

var _assert: TestAssert
var _lineas: Array = []
var _completada := false


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	await _parte_cuerpo()
	await _parte_vortice()
	await _parte_recepcion(false)
	await _parte_recepcion(true)
	await _parte_nivel()
	_assert.finish()


func _registrar_linea(text: String, _whisper: bool) -> void:
	_lineas.append(text)


func _registrar_completada() -> void:
	_completada = true


func _limpiar(nodos: Array) -> void:
	for n in nodos:
		if is_instance_valid(n):
			(n as Node).queue_free()
	await get_tree().process_frame
	await get_tree().process_frame


func _nueva_bunny() -> MissBunny:
	var b := MissBunny.new()
	b.name = "MissBunnyPrueba"
	add_child(b)
	return b


func _jugador_falso(pos: Vector3) -> Node3D:
	var p := Node3D.new()
	p.name = "JugadorFalso"
	p.add_to_group("player")
	p.position = pos
	add_child(p)
	return p


# --- 1. El cuerpo ------------------------------------------------
func _parte_cuerpo() -> void:
	var b := _nueva_bunny()
	await get_tree().process_frame
	await get_tree().process_frame
	var skel := b.find_child("Skeleton3D", true, false) as Skeleton3D
	_assert.check(skel != null and skel.get_bone_count() == 53,
		"bunny cuerpo: el esqueleto base único (53 huesos) está dentro")
	for pieza in ["Mascara", "Corse", "Falda", "Enagua", "Labios", "Pelo", "TelonIzquierdo", "TelonDerecho"]:
		_assert.check(b.find_child(pieza, true, false) != null,
			"bunny cuerpo: la pieza «%s» de su imagen oficial existe" % pieza)
	_assert.check(b.find_children("Oreja*", "Node3D", true, false).size() == 2,
		"bunny cuerpo: las dos orejas de la máscara existen")
	var visual := b.get_node_or_null("Visual") as MissBunnyVisual
	_assert.check(visual != null and visual.current_state() == "Espera",
		"bunny cuerpo: su animación nace en la espera (Idle)")
	await _limpiar([b])


# --- 2. El ojo-vórtice -------------------------------------------
func _parte_vortice() -> void:
	_lineas.clear()
	var b := _nueva_bunny()
	b.line_spoken.connect(_registrar_linea)
	await get_tree().process_frame
	b.swallow_projectile(Vector3(0, 1.4, 3))
	_assert.check_eq(b.shots_swallowed, 1, "bunny vórtice: el primer proyectil queda tragado")
	_assert.check(_lineas.is_empty(), "bunny vórtice: con un disparo aún no suelta su línea")
	var vortice := b.find_child("VorticeOjo", true, false) as Node3D
	_assert.check(vortice != null and vortice.visible,
		"bunny vórtice: el agujero negro se forma en su ojo")
	b.swallow_projectile(Vector3(0, 1.4, 3))
	_assert.check_eq(b.shots_swallowed, 2, "bunny vórtice: el segundo proyectil también se lo traga")
	_assert.check(_lineas.size() == 1 and String(_lineas[0]) == MissBunny.VORTEX_LINE,
		"bunny vórtice: tras el segundo disparo suelta su línea, verbatim")
	_assert.check(b.visible and not b.reception_done,
		"bunny vórtice: ella sigue presente e intacta — no recibió daño")
	await get_tree().create_timer(1.4).timeout
	_assert.check(vortice != null and not vortice.visible,
		"bunny vórtice: el agujero se cierra tras el efecto")
	await _limpiar([b])


# --- 3. La recepción (completa y corta) ---------------------------
func _parte_recepcion(corta: bool) -> void:
	_lineas.clear()
	_completada = false
	var b := _nueva_bunny()
	b.play_short = corta
	b.time_scale = 30.0
	b.line_spoken.connect(_registrar_linea)
	b.reception_completed.connect(_registrar_completada)
	var p := _jugador_falso(Vector3(0, 0, 2.5))
	var espera := 0.0
	while not _completada and espera < 12.0:
		await get_tree().process_frame
		espera += get_process_delta_time()
	var etiqueta := "corta" if corta else "completa"
	_assert.check(_completada and b.reception_done,
		"bunny recepción %s: la escena corre y queda registrada como cumplida" % etiqueta)
	if corta:
		_assert.check(_lineas.size() == 2 and String(_lineas[0]).contains("Otra vez tú"),
			"bunny recepción corta: la versión de repetición del guion (§8)")
	else:
		_assert.check(_lineas.size() == 10,
			"bunny recepción completa: las diez líneas del guion cerrado")
		var i_dinero := -1
		var i_corredor := -1
		for i in _lineas.size():
			if String(_lineas[i]).contains("el dinero se escucha"):
				i_dinero = i
			if String(_lineas[i]).contains("chapotea"):
				i_corredor = i
		_assert.check(i_dinero > 0, "bunny recepción: el dato real 1 cae en su línea (el dinero se escucha)")
		_assert.check(i_corredor > i_dinero, "bunny recepción: el dato real 2 cae después (el corredor chapotea)")
		_assert.check(String(_lineas[_lineas.size() - 1]).contains("Si sales."),
			"bunny recepción: la despedida cierra la escena («Si sales.»)")
	await _limpiar([b, p])


# --- 4. En el nivel 001 -------------------------------------------
func _parte_nivel() -> void:
	_lineas.clear()
	_completada = false
	var nivel: Node = load("res://scenes/levels/level_01.tscn").instantiate()
	add_child(nivel)
	for i in 40:
		await get_tree().physics_frame
	var bank := get_tree().get_first_node_in_group("central_bank")
	if bank:
		bank.set_physics_process(false)
	var bunny := nivel.get_node_or_null("MissBunny") as MissBunny
	_assert.check(bunny != null, "bunny nivel: Miss Bunny está en el Bloque 001")
	if bunny == null:
		await _limpiar([nivel])
		return
	_assert.check(bunny.global_position.distance_to(Vector3(0, 0, 30.5)) < 0.15,
		"bunny nivel: su punto es el de recepción fijado por el mapa (0, +30,5)")
	# Orientación verificada (aviso del playtest v13: el cuerpo
	# del jugador quedó al revés de su desplazamiento): ella es
	# presencia de umbral sin locomoción ni rotación heredada —
	# su frente, la máscara, mira hacia el muelle (+Z), al
	# jugador que entra, y su paso de escena avanza en ese
	# mismo sentido.
	var hacia_muelle := (Vector3(0, bunny.global_position.y, 44.0) - bunny.global_position).normalized()
	_assert.check(bunny.facing_dir().dot(hacia_muelle) > 0.9,
		"bunny nivel: su frente (la máscara) mira hacia el muelle, al jugador que entra")
	var player := get_tree().get_first_node_in_group("player") as Node3D
	_assert.check(player != null, "bunny nivel: el jugador real está en el nivel")
	if player == null:
		await _limpiar([nivel])
		return
	# Disparos al vórtice: a 4 m de ella (fuera del radio de su
	# escena), encarándola — la mira es la cámara del jugador.
	player.global_position = Vector3(0, player.global_position.y, 34.5)
	var arma: Node = nivel.get("_peacemaker")
	_assert.check_eq(int(arma.get("ammo_in_chamber")), 2,
		"bunny nivel: la PEACEMAKER nace con sus 2 cartuchos")
	nivel.call("_try_peacemaker_fire")
	_assert.check_eq(bunny.shots_swallowed, 1,
		"bunny nivel: el primer disparo se lo traga el vórtice")
	_assert.check_eq(int(arma.get("ammo_in_chamber")), 1,
		"bunny nivel: el cartucho sí se gastó (el disparo existió)")
	nivel.call("_try_peacemaker_fire")
	_assert.check_eq(bunny.shots_swallowed, 2,
		"bunny nivel: el segundo disparo también se lo traga")
	var mensaje := nivel.get_node_or_null("HUD/MessageLabel") as Label
	_assert.check(mensaje != null and mensaje.text.contains(MissBunny.VORTEX_LINE),
		"bunny nivel: su línea del vórtice llega al HUD, verbatim")
	# Su recepción dentro del nivel, con el jugador real.
	bunny.line_spoken.connect(_registrar_linea)
	bunny.reception_completed.connect(_registrar_completada)
	bunny.time_scale = 30.0
	player.global_position = Vector3(0, player.global_position.y, 32.6)
	var espera := 0.0
	while not _completada and espera < 15.0:
		await get_tree().process_frame
		espera += get_process_delta_time()
	_assert.check(_completada and bool(nivel.get("bunny_reception_done")),
		"bunny nivel: la recepción se completa en el nivel y queda registrada")
	_assert.check(_lineas.size() == 10,
		"bunny nivel: el guion completo sonó en el nivel (10 líneas)")
	await _limpiar([nivel])
