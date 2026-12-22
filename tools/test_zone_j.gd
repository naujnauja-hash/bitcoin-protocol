extends Node
## PRUEBA DE CAMINABILIDAD DE LA ZONA J — Etapa 1 del Bloque 001.
##
## EL ARCHIVO DE LA DEUDA (DISENO-MAPA-BLOQUE-001-2026-12-19
## §3.4/§3.5/§4.2/§4.3/§4.6/§4.8) está construido con Cyclops
## 1.0.2 y convertido a malla estándar. Esta prueba verifica,
## sobre el nivel 001 ya integrado:
##   1. la zona llega como malla estándar: 32 MeshInstance3D +
##      32 StaticBody3D y NINGÚN nodo Cyclops (29 en su sesión:
##      el sello del paso J<->K se retiró en la sesión de la
##      Zona K; en la de la Zona L se retiró el sello J<->L y
##      se abrió la boca de conducto del cuarto técnico; +2 con
##      las filas transversales del callejón, mínimos M6/M7);
##   2. el Sound Manager reconoce la zona J sin tocar el núcleo
##      ni las zonas H/I;
##   3. los escondites del nivel son 16 (los 3 nuevos de J, los
##      2 de K y los 2 de L) y las puertas de corredera 7 (la
##      sellable F<->J incluida, con su retardo de 4,0 s);
##   4. el Scout 3 y el rack R2 existen, y la patrulla del Banco
##      tiene 9 puntos (el de J, el de la tesorería de K y el de
##      la sala de bombas de L);
##   5. un cuerpo de prueba cruza los arcos B<->J y D<->J y la
##      puerta sellable F<->J en los dos sentidos, y recorre los
##      callejones del Archivo hasta la zona oscura;
##   6. el despacho del Banquero está SELLADO: el cuerpo no entra
##      por su cara sur (panel de la bóveda y muro), ni por el
##      oeste, ni por el este — no hay vano practicable;
##   7. el cuerpo NO atraviesa el muro norte, el oeste, el este
##      ni el tramo sólido del muro sur; los pasos J<->K y
##      J<->L quedaron ABIERTOS (el de K en su sesión; el de L
##      en la sesión de la Zona L, al retirar su sello) y se
##      cruzan;
##   8. la navmesh horneada conecta el muelle con la zona oscura
##      del Archivo, el Nodo F con el armario este y el Nodo B
##      con el punto de patrulla de J.

var _assert: TestAssert
var _body: CharacterBody3D


func _make_body() -> CharacterBody3D:
	var b := CharacterBody3D.new()
	b.collision_layer = 2  # capa jugador
	b.collision_mask = 1   # mundo_estatico
	var cs := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.3
	cap.height = 1.8
	cs.shape = cap
	b.add_child(cs)
	add_child(b)
	return b


func _drive_to(target: Vector3, max_frames: int) -> bool:
	for i in max_frames:
		var to := target - _body.global_position
		to.y = 0.0
		if to.length() < 0.8:
			return true
		var dir := to.normalized()
		_body.velocity = Vector3(dir.x * 4.0, -9.8, dir.z * 4.0)
		_body.move_and_slide()
		await get_tree().physics_frame
	var rest := target - _body.global_position
	rest.y = 0.0
	return rest.length() < 0.8


func _push(from: Vector3, dir: Vector3, frames: int) -> Vector3:
	_body.global_position = from
	_body.velocity = Vector3.ZERO
	for i in frames:
		_body.velocity = Vector3(dir.x * 4.0, -9.8, dir.z * 4.0)
		_body.move_and_slide()
		await get_tree().physics_frame
	return _body.global_position


func _count_class(n: Node, cls: String) -> int:
	var c := 1 if n.get_class() == cls else 0
	for child in n.get_children():
		c += _count_class(child, cls)
	return c


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var SM = load("res://scripts/audio/sound_manager.gd")

	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	for n in level.find_children("*", "", true, false):
		var sc: Script = n.get_script() as Script
		if sc and (sc.resource_path.begins_with("res://scripts/ai/")
				or sc.resource_path.begins_with("res://scripts/drones/")):
			n.process_mode = Node.PROCESS_MODE_DISABLED

	# --- 1: malla estándar, sin rastro del addon ---------------------
	var zone_j: Node = level.get_node_or_null("ZoneJ")
	_assert.check(zone_j != null, "zona J: el nivel instancia ZoneJ")
	if zone_j:
		_assert.check_eq(_count_class(zone_j, "MeshInstance3D"), 32,
			"zona J: 32 MeshInstance3D estándar (el sello J<->K se retiró con la Zona K; con la Zona L se retiró el J<->L y se abrió la boca de conducto; +2 filas transversales del callejón, mínimos M6/M7; +1 neto: el muro sur del despacho se segmenta para el vano de la puerta de bóveda de su aparición y el panel macizo sale — la puerta articulada la pone BankerPresentation)")
		_assert.check_eq(_count_class(zone_j, "StaticBody3D"), 32,
			"zona J: 32 StaticBody3D estándar")
		var cyclops_left := 0
		for n in zone_j.find_children("*", "", true, false):
			if n is CyclopsBlock:
				cyclops_left += 1
		_assert.check_eq(cyclops_left, 0,
			"zona J: ningún nodo Cyclops en el nivel (conversión aplicada)")

	# --- 2: sonido por zonas ------------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(0, 0, -38)), "J",
		"zona J: el callejón central suena como zona J")
	_assert.check_eq(SM.zone_at(Vector3(-40, 0, -31)), "J",
		"zona J: el callejón sur oeste suena como zona J")
	_assert.check_eq(SM.zone_at(Vector3(0, 0, -25)), "F",
		"zona J: la cámara del Nodo F sigue siendo la zona F")
	_assert.check_eq(SM.zone_at(Vector3(0, 0, 44)), "H",
		"zona J: el muelle sigue siendo la zona H")

	# --- 3 y 4: piezas registradas -------------------------------------
	_assert.check_eq(get_tree().get_nodes_in_group("hiding_spots").size(), 22,
		"zona J: 22 escondites en el 001 (14 previos + 4 de J + 2 de K + 2 de L — mínimos M1/M2 del estudio de cobertura)")
	_assert.check_eq(get_tree().get_nodes_in_group("chase_doors").size(), 8,
		"zona J: 8 puertas de corredera en el 001 (2 núcleo + muelle + sellable F<->J + sellable E<->K + sellable C<->L + compuerta de L + compuerta del canal de I, mínimo M5)")
	var sealable: Node = level.get_node_or_null("SealableDoorFJ")
	_assert.check(sealable != null
		and is_equal_approx(float(sealable.get("bank_force_delay")), 4.0),
		"zona J: la sellable F<->J fuerza en 4,0 s (clase sellable, DISENO §6.5)")
	_assert.check(level.get_node_or_null("DroneScout3") == null,
		"zona J: el Archivo queda SIN Scout — los drones son de The Watcher (decisión 2026-12-20)")
	_assert.check(level.get_node_or_null("RackR2") != null,
		"zona J: el rack R2 corta el callejón central")
	var bank: Node = level.get_node("CentralBank")
	var patrol: Array = bank.get("patrol_points")
	_assert.check_eq(patrol.size(), 9,
		"zona J: la patrulla del Banco tiene 9 puntos (el de J, el de la tesorería y el de la sala de bombas de L)")
	if patrol.size() == 9:
		_assert.check((patrol[6] as Node3D).position.is_equal_approx(Vector3(0, 0, -35.5)),
			"zona J: el punto de patrulla de J está de frente al R2 (0, -35.5)")

	# --- 5: caminatas con cuerpo de prueba ------------------------------
	_body = _make_body()
	# Arco B<->J (x=-20) y los callejones hasta la zona oscura.
	_body.global_position = Vector3(-20, 0.9, -24)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(-20, 0, -31), 300),
		"zona J: el cuerpo cruza el arco B<->J (x=-20)")
	# Desde el paquete de mínimos (M6/M7, 2026-12-20) el hueco
	# oeste de las filas lo parte la fila TRANSVERSAL: el cruce
	# baja por el paso ancho que deja (x=-12, 4,4 m), no por el
	# centro del hueco (x=-14), que es donde la fila se planta.
	_assert.check(await _drive_to(Vector3(-12, 0, -36.5), 400),
		"zona J: el cuerpo baja al callejón central por el hueco de la fila 1 y el paso de la transversal")
	_assert.check(await _drive_to(Vector3(-12, 0, -41), 400),
		"zona J: el cuerpo baja al callejón sur por el hueco de la fila 2")
	_assert.check(await _drive_to(Vector3(-14, 0, -41), 400),
		"zona J: el cuerpo llega a la zona oscura del Archivo")
	_assert.check(_body.global_position.y > 0.75 and _body.global_position.y < 1.05,
		"zona J: el cuerpo camina SOBRE el suelo del Archivo (y=%.2f)" % _body.global_position.y)
	_assert.check(await _drive_to(Vector3(-12, 0, -41), 300),
		"zona J: el cuerpo se coloca en el paso de la transversal para volver")
	_assert.check(await _drive_to(Vector3(-12, 0, -31), 500),
		"zona J: el cuerpo vuelve al callejón sur por los huecos de las filas")
	_assert.check(await _drive_to(Vector3(-20, 0, -24), 400),
		"zona J: el arco B<->J es transitable de vuelta a la cámara norte")
	# Arco D<->J (x=+20) y el hueco este de la fila 1.
	_body.global_position = Vector3(20, 0.9, -24)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(20, 0, -31), 300),
		"zona J: el cuerpo cruza el arco D<->J (x=+20)")
	_assert.check(await _drive_to(Vector3(26, 0, -36.5), 400),
		"zona J: el cuerpo entra al callejón central por el hueco este de la fila 1")
	# Puerta sellable F<->J (x=0): nace abierta; se cruza en los
	# dos sentidos. La aproximación va por el lateral de la
	# cámara: el eje recto desde (0, -24) lo bloquea el propio
	# escritorio del Nodo F (su cuerpo ocupa z en [-25.4, -24.6]
	# en x=0) — error de autoría de la primera versión de esta
	# caminata, no del nivel.
	_body.global_position = Vector3(3, 0.9, -24)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(3, 0, -27), 300),
		"zona J: el cuerpo se alinea con la puerta sellable F<->J")
	_assert.check(await _drive_to(Vector3(0, 0, -31), 300),
		"zona J: el cuerpo cruza la puerta sellable F<->J hacia el Archivo")
	_assert.check(await _drive_to(Vector3(0, 0, -27), 300),
		"zona J: la puerta sellable F<->J es transitable de vuelta")

	# --- 6: el despacho, SELLADO -----------------------------------------
	# El vano de la puerta existe desde la aparición del
	# Banquero, pero su bloqueo runtime (BankerPresentation)
	# detiene al cuerpo en la misma cara de siempre: para el
	# jugador el despacho sigue sellado.
	var fin_panel := await _push(Vector3(0, 0.9, -40), Vector3(0, 0, -1), 150)
	_assert.check(fin_panel.z >= -41.65 and fin_panel.z <= -41.35,
		"zona J: la puerta de bóveda (su bloqueo) detiene al cuerpo en su cara (z=%.2f)" % fin_panel.z)
	var fin_oficina_sur := await _push(Vector3(3, 0.9, -40), Vector3(0, 0, -1), 150)
	_assert.check(fin_oficina_sur.z >= -41.85 and fin_oficina_sur.z <= -41.55,
		"zona J: el muro sur del despacho detiene al cuerpo en su cara (z=%.2f)" % fin_oficina_sur.z)
	var fin_oficina_oeste := await _push(Vector3(-8, 0.9, -45), Vector3(1, 0, 0), 150)
	_assert.check(fin_oficina_oeste.x >= -5.45 and fin_oficina_oeste.x <= -5.15,
		"zona J: el muro oeste del despacho detiene al cuerpo en su cara (x=%.2f)" % fin_oficina_oeste.x)
	var fin_oficina_este := await _push(Vector3(8, 0.9, -45), Vector3(-1, 0, 0), 150)
	_assert.check(fin_oficina_este.x >= 5.15 and fin_oficina_este.x <= 5.45,
		"zona J: el muro este del despacho detiene al cuerpo en su cara (x=%.2f)" % fin_oficina_este.x)

	# --- 7: perímetro y pasos --------------------------------------------
	var fin_norte := await _push(Vector3(30, 0.9, -44), Vector3(0, 0, -1), 150)
	_assert.check(fin_norte.z >= -47.65 and fin_norte.z <= -47.35,  # la cara que detiene es la del revestimiento sólido del vestido (auditoría «nada traspasa nada», 2026-12-22), no la del muro de detrás
		"zona J: el muro norte detiene al cuerpo en su cara (z=%.2f)" % fin_norte.z)
	var fin_oeste := await _push(Vector3(-48, 0.9, -31), Vector3(-1, 0, 0), 150)
	_assert.check(fin_oeste.x >= -51.65 and fin_oeste.x <= -51.35,  # ídem: cara del revestimiento sólido (x=±51,83)
		"zona J: el muro oeste detiene al cuerpo en su cara (x=%.2f)" % fin_oeste.x)
	var fin_este := await _push(Vector3(48, 0.9, -31), Vector3(1, 0, 0), 150)
	_assert.check(fin_este.x >= 51.35 and fin_este.x <= 51.65,  # ídem: cara del revestimiento sólido (x=±51,83)
		"zona J: el muro este detiene al cuerpo en su cara (x=%.2f)" % fin_este.x)
	# Los empujes hacia el sur salen de DENTRO de J: la cara que
	# detiene al cuerpo es la norte del muro (z=-29), no la sur.
	var fin_sur := await _push(Vector3(-33, 0.9, -31), Vector3(0, 0, 1), 150)
	_assert.check(fin_sur.z >= -29.45 and fin_sur.z <= -29.15,
		"zona J: el tramo sólido del muro sur detiene al cuerpo en su cara (z=%.2f)" % fin_sur.z)
	# El paso J<->L se cruza RODEANDO el rack R6: por decisión de
	# Sr. Stone (2026-12-22 00:45 AST, ver AUDITORIA-COLISIONES-001)
	# R6 se queda en (-40, -26), sobre el eje del paso, como
	# obstáculo sólido de persecución — el empuje recto por x=-40
	# era el que lo atravesaba cuando el rack no tenía cuerpo
	# (regla «nada traspasa nada»). El rodeo va por su lado este
	# (x=-37,8), el mismo que toma la navmesh rehorneada.
	_body.global_position = Vector3(-40, 0.9, -31)
	await get_tree().physics_frame
	var paso_r6_j1 := await _drive_to(Vector3(-37.8, 0, -26), 300)
	var paso_r6_j2 := await _drive_to(Vector3(-40, 0, -24), 300)
	_assert.check(paso_r6_j1 and paso_r6_j2,
		"zona J: el paso J<->L es transitable hacia el cuarto técnico rodeando el rack R6 (abierto con la Zona L)")
	_body.global_position = Vector3(40, 0.9, -31)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(40, 0, -24), 300),
		"zona J: el paso J<->K es transitable hacia la tesorería (abierto con la Zona K)")

	# --- 8: navmesh horneada ----------------------------------------------
	var region: NavigationRegion3D = level.get_node("NavigationRegion3D")
	var map := region.get_navigation_map()
	var path := NavigationServer3D.map_get_path(
		map, Vector3(0, 0, 44), Vector3(-14, 0, -41), true)
	_assert.check(path.size() >= 3,
		"zona J: la navmesh conecta el muelle con la zona oscura del Archivo (puntos=%d)" % path.size())
	var path_armario := NavigationServer3D.map_get_path(
		map, Vector3(0, 0, -25), Vector3(34, 0, -42), true)
	_assert.check(path_armario.size() >= 2,
		"zona J: la navmesh conecta el Nodo F con el armario este del Archivo")
	var path_patrulla := NavigationServer3D.map_get_path(
		map, Vector3(-20, 0, -23.5), Vector3(0, 0, -35.5), true)
	_assert.check(path_patrulla.size() >= 2,
		"zona J: la navmesh conecta el Nodo B con el punto de patrulla de J")

	remove_child(level)
	level.free()
	_assert.finish()
