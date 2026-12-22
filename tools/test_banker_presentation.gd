extends Node
## PRUEBA DE LA APARICIÓN DE THE BANKER (OPCIÓN A aprobada,
## Paso 4): contra el nivel real (scenes/levels/level_01.tscn)
## verifica el contrato de la presentación:
##
##   1. el sistema existe en el nivel, con su puerta
##      articulada, su bloqueo del vano y su cuerpo sobre el
##      esqueleto base (53 huesos), SIN colisión y SIN grupos
##      de objetivo (no puede ser herido ni perseguido: es
##      una entidad escénica);
##   2. el detonante manda: con el jugador en J pero SIN
##      ningún nodo tocado, la aparición NO arranca;
##   3. tocado un nodo (hacking_started) y con el jugador en
##      J, la aparición corre de principio a fin: la máquina
##      del cuerpo pasa por Walk, la variante queda registrada
##      (con el jugador lejos y quieto: la (a), no percibido),
##      la telemetría anota inicio/variante/fin UNA sola vez,
##      y al cerrar la puerta queda SELLADA y el cuerpo oculto
##      en su despacho;
##   3b. ORIENTACIÓN (defecto heredable de la v13, verificado
##      por orden expresa): en marcha asentada, el producto
##      punto entre el FRENTE ANATÓMICO del cuerpo (dedos del
##      pie sobre el esqueleto, en mundo) y su vector de
##      desplazamiento se mantiene > 0,5, y la barriga lidera
##      la marcha (punto > 0): nada de «moonwalk». La sonda
##      tools/probe_banker_facing.gd mide el mismo frente en
##      reposo sobre el cuerpo aislado;
##   4. no se repite: seguir ciclando no la vuelve a lanzar.
##
## El Banco Central se congela (process_mode) para aislar la
## prueba: la presentación no lo referencia en absoluto — su
## contrato es no tocar la persecución, y aquí se verifica
## que la escena corre sin él.

var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame

	# El Banco Central, quieto: la escena no lo necesita.
	var bank := get_tree().get_first_node_in_group("central_bank")
	if bank:
		(bank as Node).process_mode = Node.PROCESS_MODE_DISABLED

	var pres := level.get_node_or_null("BankerPresentation") as BankerPresentation
	_assert.check(pres != null, "banker: el nivel crea la presentación")
	if pres == null:
		_assert.finish()
		return
	pres.time_scale = 30.0 # 42 s de escena en ~1,4 s de prueba

	# --- 1: cuerpo, puerta y bloqueo ------------------------------
	var body := pres.get_node_or_null("BankerBody") as BankerVisual
	_assert.check(body != null, "banker: el cuerpo existe")
	if body != null:
		_assert.check(body.body_built(), "banker: el cuerpo se construyó (glb + esqueleto)")
		var skel := body.skeleton_node()
		_assert.check(skel != null and skel.get_bone_count() == 53,
			"banker: esqueleto base de 53 huesos")
		_assert.check(not body.is_in_group("electronic_enemies"),
			"banker: el cuerpo NO es un enemigo electrónico (ningún arma lo apunta)")
		# CARA FINAL (2026-12-22): el rostro del retrato
		# oficial está modelado pieza a pieza — nada de cara
		# en blanco: pelo en mechones, ojos, papada, sonrisa
		# y montura completa de gafas.
		_assert.check(body.cara_piezas() >= 40,
			"banker-cara: el detalle modelado suma ≥40 piezas (cara, pelo, gafas, camisa)")
		var n_mechones := 0
		var n_ojos := 0
		var n_aros := 0
		var hay_papada := false
		var hay_sonrisa := false
		# OJO: Godot renumera a nombres internos los nodos
		# repetidos bajo el mismo padre, así que el conteo va
		# por el registro de piezas del propio cuerpo.
		n_mechones = body.cara_piezas_por("PeloMechon")
		n_ojos = body.cara_piezas_por("CaraOjo")
		n_aros = body.cara_piezas_por("GafasAro")
		hay_papada = body.cara_piezas_por("CaraPapada") >= 1
		hay_sonrisa = body.cara_piezas_por("CaraSonrisa") >= 9
		_assert.check(n_mechones >= 10, "banker-cara: el pelo va en ≥10 mechones ondulados (no bloque plástico)")
		_assert.check(n_ojos == 2, "banker-cara: dos ojos modelados tras los cristales")
		_assert.check(n_aros >= 8, "banker-cara: montura de gafas completa (aros por ojo)")
		_assert.check(hay_papada, "banker-cara: la papada del retrato está modelada")
		_assert.check(hay_sonrisa, "banker-cara: la sonrisa de suficiencia está modelada")
		# CORPULENCIA (2026-12-22 12:24 AST, dictado de Sr.
		# Stone: «mucho más gordo»): el volumen va en todo el
		# cuerpo — cadera, torso, hombros, brazos, muslos —
		# y la barriga se mide en el mundo, no se declara.
		_assert.check(body.cuerpo_piezas() >= 14,
			"banker-cuerpo: la corpulencia suma ≥14 piezas de volumen")
		_assert.check(body.cuerpo_piezas_por("CuerpoTorso") == 2,
			"banker-cuerpo: torso bajo y pecho anchos (2 piezas)")
		_assert.check(body.cuerpo_piezas_por("CuerpoMuslo") >= 4,
			"banker-cuerpo: muslos gruesos en dos tramos por pierna (fuera las piernas finas de fábrica)")
		_assert.check(body.cuerpo_piezas_por("CuerpoBrazo") == 2,
			"banker-cuerpo: dos brazos gruesos")
		_assert.check(body.cuerpo_piezas_por("CuerpoHombro") == 2,
			"banker-cuerpo: dos hombros anchos")
		var ancho_barriga := _ancho_global(body, "CuerpoBarriga")
		var ancho_cadera := _ancho_global(body, "CuerpoCadera")
		_assert.check(ancho_barriga >= 0.80,
			"banker-cuerpo: la barriga mide ≥0,80 m de ancho en el mundo (mide %.2f)" % ancho_barriga)
		_assert.check(ancho_cadera >= 0.68,
			"banker-cuerpo: la cadera mide ≥0,68 m de ancho en el mundo (mide %.2f)" % ancho_cadera)
		var con_colision := false
		for n in body.find_children("*", "CollisionObject3D", true, false):
			con_colision = true
		_assert.check(not con_colision,
			"banker: el cuerpo no tiene CollisionObject3D (no puede ser herido)")
	var pivot := pres.get_node_or_null("PuertaBoveda")
	_assert.check(pivot != null, "banker: la puerta de bóveda articulada existe")
	_assert.check(pres.get_node_or_null("BloqueoDespacho") != null,
		"banker: el bloqueo del vano existe (el despacho sigue inaccesible)")
	_assert.check(pres.door_sealed(), "banker: la puerta nace sellada")

	# --- 2: sin nodo tocado no hay aparición ----------------------
	var player := get_tree().get_first_node_in_group("player") as Node3D
	_assert.check(player != null, "banker: hay jugador en el nivel")
	player.global_position = Vector3(-40.0, 0.5, -31.0) # dentro de J, lejos
	for i in 90:
		await get_tree().physics_frame
	_assert.check(not pres.is_playing() and not pres.has_played(),
		"banker: sin nodo tocado, la aparición no arranca en J")

	# --- 3: la escena completa, variante (a) -----------------------
	var node_b := get_tree().get_first_node_in_group("bitcoin_nodes") as Node
	_assert.check(node_b != null, "banker: hay un nodo que tocar")
	node_b.emit_signal("hacking_started", node_b)
	var vio_walk := false
	var frames := 0
	# Medición de orientación en marcha (punto 3b): se muestrea
	# solo en la marcha asentada (tramo este del callejón,
	# velocidad estable entre marcos) para no medir los giros.
	var prev_pos := Vector3.ZERO
	var prev_vel := Vector3.ZERO
	var hay_prev := false
	var muestras_frente := 0
	var min_punto_frente := 1.0
	var min_punto_barriga := 1.0
	while not pres.has_played() and frames < 60 * 30:
		await get_tree().physics_frame
		frames += 1
		if body != null and body.current_state() == "Walk":
			vio_walk = true
		if body != null and body.visible:
			var pos := body.global_position
			if hay_prev:
				var vel := pos - prev_pos
				vel.y = 0.0
				if (vel.length() > 0.005 and prev_vel.length() > 0.005
						and vel.normalized().dot(prev_vel.normalized()) > 0.9
						and pos.x > 2.0 and pos.z < -40.0):
					var frente := _frente_anatomico(body)
					if frente != Vector3.ZERO:
						muestras_frente += 1
						min_punto_frente = minf(min_punto_frente,
							frente.dot(vel.normalized()))
						var barriga := _dir_barriga(body)
						if barriga != Vector3.ZERO:
							min_punto_barriga = minf(min_punto_barriga,
								barriga.dot(vel.normalized()))
				prev_vel = vel
			prev_pos = pos
			hay_prev = true
	_assert.check(pres.has_played(), "banker: la presentación corre hasta el final")
	_assert.check(vio_walk, "banker: el cuerpo camina en su paseo (estado Walk)")
	_assert.check(muestras_frente >= 5,
		"banker: el frente en marcha se midió de verdad (%d muestras)" % muestras_frente)
	_assert.check(min_punto_frente > 0.5,
		"banker: el frente anatómico coincide con el desplazamiento (punto mínimo %.2f > 0,5: nada de moonwalk)" % min_punto_frente)
	_assert.check(min_punto_barriga > 0.0,
		"banker: la barriga lidera la marcha, no la espalda (punto mínimo %.2f > 0)" % min_punto_barriga)
	_assert.check_eq(pres.variant(), "a",
		"banker: jugador lejos y quieto: variante (a), no percibido")
	_assert.check_eq(Telemetry.count("banker_presentation_started"), 1,
		"banker: telemetría: un solo inicio")
	_assert.check_eq(Telemetry.count("banker_presentation_finished"), 1,
		"banker: telemetría: un solo fin")
	_assert.check(pres.door_sealed(), "banker: al cerrar, la puerta queda sellada")
	_assert.check(body != null and not body.visible,
		"banker: el cuerpo queda oculto en su despacho al sellarse")

	# --- 4: no se repite -------------------------------------------
	for i in 120:
		await get_tree().physics_frame
	_assert.check_eq(Telemetry.count("banker_presentation_started"), 1,
		"banker: no se repite en la misma partida del bloque")

	_assert.finish()


## Ancho mundial (eje X) de la pieza nombrada del cuerpo:
## la AABB local transformada por la transformada global.
func _ancho_global(body: BankerVisual, nombre: String) -> float:
	for n in body.find_children("*", "MeshInstance3D", true, false):
		var mi := n as MeshInstance3D
		if mi.name == nombre:
			var ga := mi.global_transform * mi.get_aabb()
			return ga.size.x
	return 0.0


## El frente anatómico del cuerpo en el mundo: la dirección
## de los dedos del pie (toe − foot, promedio de ambos pies)
## proyectada al suelo. Es la verdad de terreno del modelo:
## si apuntara contra el desplazamiento, caminaría de
## espaldas.
func _frente_anatomico(body: BankerVisual) -> Vector3:
	var skel := body.skeleton_node()
	if skel == null:
		return Vector3.ZERO
	var foot := Vector3.ZERO
	var toe := Vector3.ZERO
	for lado in ["L", "R"]:
		foot += (skel.global_transform
			* skel.get_bone_global_pose(skel.find_bone("DEF-foot." + lado))).origin
		toe += (skel.global_transform
			* skel.get_bone_global_pose(skel.find_bone("DEF-toe." + lado))).origin
	var d := toe - foot
	d.y = 0.0
	if d.length() < 0.001:
		return Vector3.ZERO
	return d.normalized()


## La dirección de la barriga desde el eje del cuerpo: la
## pieza delantera del retrato debe liderar la marcha.
func _dir_barriga(body: BankerVisual) -> Vector3:
	var skel := body.skeleton_node()
	if skel == null:
		return Vector3.ZERO
	for att in skel.get_children():
		if (att is BoneAttachment3D
				and (att as BoneAttachment3D).bone_name == "DEF-spine.001"
				and att.get_child_count() > 0):
			var d: Vector3 = (att.get_child(0) as Node3D).global_position - body.global_position
			d.y = 0.0
			if d.length() < 0.01:
				return Vector3.ZERO
			return d.normalized()
	return Vector3.ZERO
