extends Node
## PRUEBA DE CAMINABILIDAD DE LA ZONA L — Etapa 1 del Bloque 001.
##
## EL ANILLO DE MANTENIMIENTO (DISENO-MAPA-BLOQUE-001-2026-12-19
## §3.3/§3.5/§4.2/§4.4/§4.6/§4.10) está construido con Cyclops
## 1.0.2 y convertido a malla estándar. ES LA ÚLTIMA ZONA: con
## L la cáscara queda cerrada. Esta prueba verifica, sobre el
## nivel 001 ya integrado:
##   1. la zona llega como malla estándar: 9 MeshInstance3D +
##      9 StaticBody3D y NINGÚN nodo Cyclops;
##   2. el Sound Manager reconoce la zona L (cuarto técnico,
##      espina y sala de bombas) sin tocar el núcleo ni las
##      zonas H/I/J;
##   3. los escondites del nivel son 16 (los 2 nuevos de L), las
##      puertas de corredera 7 (la sellable C<->L, 4,0 s, y LA
##      COMPUERTA de la espina, 6,0 s), la ventana C<->L cruza
##      en X y la patrulla del Banco tiene 9 puntos (el de la
##      sala de bombas de L, el último);
##   4. un cuerpo de prueba recorre la zona sala a sala: puerta
##      de servicio B<->L, arco C<->L, tabique norte, compuerta,
##      y los pasos J<->L y L<->H — abiertos en esta sesión al
##      retirar el sello J<->L y segmentar el muro norte de H —
##      en los dos sentidos, y la sellable C<->L en los dos
##      sentidos;
##   5. las dos BOCAS DE CONDUCTO (§4.2: bombas -> C y técnico
##      -> J) existen como aberturas bajas y el cuerpo de pie
##      NO pasa por ellas: detienen en la cara del muro (su
##      tránsito entra como sistema en la Etapa 2);
##   6. el cuerpo NO atraviesa la barrera de la ventana C<->L
##      (se salta por interacción, no caminando), el muro
##      exterior oeste, el muro oeste del núcleo fuera de los
##      vanos, las fronteras con J y H ni los tramos sólidos de
##      los dos tabiques;
##   7. EL CIRCUITO COMPLETO DEL BLOQUE: un solo recorrido
##      continuo, sin teletransportes, que sale del muelle,
##      atraviesa el núcleo, el Archivo, TODO el anillo, vuelve
##      por H, cruza la Cisterna y la Tesorería, regresa por el
##      Archivo y el salón este y cierra en el punto de partida
##      del muelle — las 5 zonas de la cáscara y el núcleo en
##      una sola caminata;
##   8. la navmesh horneada conecta el muelle con el cuarto
##      técnico, la sala de bombas con la tesorería y la espina
##      con la esclusa.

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
	var zone_l: Node = level.get_node_or_null("ZoneL")
	_assert.check(zone_l != null, "zona L: el nivel instancia ZoneL")
	if zone_l:
		_assert.check_eq(_count_class(zone_l, "MeshInstance3D"), 9,
			"zona L: 9 MeshInstance3D estándar")
		_assert.check_eq(_count_class(zone_l, "StaticBody3D"), 9,
			"zona L: 9 StaticBody3D estándar")
		var cyclops_left := 0
		for n in zone_l.find_children("*", "", true, false):
			if n is CyclopsBlock:
				cyclops_left += 1
		_assert.check_eq(cyclops_left, 0,
			"zona L: ningún nodo Cyclops en el nivel (conversión aplicada)")

	# --- 2: sonido por zonas ------------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(-40, 0, -20)), "L",
		"zona L: el cuarto técnico suena como zona L")
	_assert.check_eq(SM.zone_at(Vector3(-40, 0, 0)), "L",
		"zona L: la espina suena como zona L")
	_assert.check_eq(SM.zone_at(Vector3(-40, 0, 12)), "L",
		"zona L: la sala de bombas suena como zona L")
	_assert.check_eq(SM.zone_at(Vector3(-20, 0, 0)), "C",
		"zona L: el salón oeste sigue siendo la zona C")
	_assert.check_eq(SM.zone_at(Vector3(0, 0, -38)), "J",
		"zona L: el Archivo sigue siendo la zona J")
	_assert.check_eq(SM.zone_at(Vector3(-20, 0, 38)), "H",
		"zona L: el muelle sigue siendo la zona H")
	_assert.check_eq(SM.zone_at(Vector3(28, 0, 30)), "I",
		"zona L: el vaso sigue siendo la zona I")

	# --- 3: piezas registradas -----------------------------------------
	_assert.check_eq(get_tree().get_nodes_in_group("hiding_spots").size(), 22,
		"zona L: 22 escondites en el 001 (20 previos + 2 de L — mínimos M1/M2 del estudio de cobertura)")
	_assert.check_eq(get_tree().get_nodes_in_group("chase_doors").size(), 8,
		"zona L: 8 puertas de corredera en el 001 (la sellable C<->L y las dos compuertas incluidas)")
	var sealable: Node = level.get_node_or_null("SealableDoorCL")
	_assert.check(sealable != null
		and is_equal_approx(float(sealable.get("bank_force_delay")), 4.0),
		"zona L: la sellable C<->L fuerza en 4,0 s (clase sellable, DISENO §4.4)")
	var compuerta: Node = level.get_node_or_null("CompuertaEspinaL")
	_assert.check(compuerta != null
		and is_equal_approx(float(compuerta.get("bank_force_delay")), 6.0),
		"zona L: LA COMPUERTA de la espina fuerza en 6,0 s (el mamparo, DISENO §4.4)")
	var win: Node = level.get_node_or_null("VaultWindowWestL")
	_assert.check(win != null and String(win.get("cross_axis")) == "x",
		"zona L: la ventana C<->L cruza en X (muro oeste)")
	if win:
		var landing: Vector3 = win.call("cross_position", Vector3(-26, 0, 0))
		_assert.check(landing.x > -32.5 and landing.x < -31.0
			and landing.z > -1.0 and landing.z < 1.0,
			"zona L: saltar la ventana desde C aterriza en la espina (%.1f, %.1f)" % [landing.x, landing.z])
	var bank: Node = level.get_node("CentralBank")
	var patrol: Array = bank.get("patrol_points")
	_assert.check_eq(patrol.size(), 9,
		"zona L: la patrulla del Banco tiene 9 puntos (el de la sala de bombas, el último)")
	if patrol.size() == 9:
		_assert.check((patrol[8] as Node3D).position.is_equal_approx(Vector3(-40, 0, 10.5)),
			"zona L: el punto de patrulla de L está en la sala de bombas (-40, 10.5)")

	# --- 4: la ruta de la zona, sala a sala ------------------------------
	_body = _make_body()
	_body.global_position = Vector3(-24, 0.9, -22)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(-34, 0, -22), 300),
		"zona L: el cuerpo cruza la puerta de servicio B<->L (z=-22)")
	_assert.check(await _drive_to(Vector3(-24, 0, -22), 300),
		"zona L: la puerta de servicio B<->L es transitable de vuelta a B")
	_body.global_position = Vector3(-24, 0.9, -6)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(-34, 0, -6), 300),
		"zona L: el cuerpo cruza el arco abierto C<->L (z=-6)")
	_assert.check(await _drive_to(Vector3(-40, 0, -5), 400),
		"zona L: el cuerpo se pone sobre el eje de la espina")
	_assert.check(await _drive_to(Vector3(-40, 0, -20), 400),
		"zona L: el cuerpo entra al cuarto técnico por la puerta del tabique norte")
	_assert.check(_body.global_position.y > 0.75 and _body.global_position.y < 1.05,
		"zona L: el cuerpo camina SOBRE el suelo del cuarto técnico (y=%.2f)" % _body.global_position.y)
	# El paso J<->L se cruza RODEANDO el rack R6 (decisión de
	# Sr. Stone, 2026-12-22 00:45 AST; ver la nota en test_zone_j):
	# R6 es sólido en (-40, -26) y el rodeo va por su lado este.
	var paso_r6_l1 := await _drive_to(Vector3(-37.8, 0, -26), 300)
	var paso_r6_l2 := await _drive_to(Vector3(-40, 0, -31), 300)
	_assert.check(paso_r6_l1 and paso_r6_l2,
		"zona L: el paso J<->L es transitable hacia el Archivo rodeando el rack R6 (sello retirado)")
	var paso_r6_l3 := await _drive_to(Vector3(-37.8, 0, -26), 300)
	var paso_r6_l4 := await _drive_to(Vector3(-40, 0, -24), 300)
	_assert.check(paso_r6_l3 and paso_r6_l4,
		"zona L: el paso J<->L es transitable de vuelta al cuarto técnico rodeando el rack R6")
	_assert.check(await _drive_to(Vector3(-40, 0, 0), 500),
		"zona L: el cuerpo baja por la espina (puerta del tabique norte, de vuelta)")
	_assert.check(await _drive_to(Vector3(-40, 0, 12), 400),
		"zona L: el cuerpo cruza LA COMPUERTA a la sala de bombas (nace abierta)")
	_assert.check(await _drive_to(Vector3(-40, 0, 20), 300),
		"zona L: el paso L<->H es transitable hacia la galería (muro de H segmentado)")
	_assert.check(await _drive_to(Vector3(-40, 0, 12), 300),
		"zona L: el paso L<->H es transitable de vuelta a la sala de bombas")
	_body.global_position = Vector3(-24, 0.9, 8)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(-31, 0, 7), 300),
		"zona L: la puerta sellable C<->L se cruza hacia la espina (desemboca 1 m al norte del mamparo)")
	_assert.check(await _drive_to(Vector3(-24, 0, 8), 300),
		"zona L: la puerta sellable C<->L es transitable de vuelta al salón")

	# --- 5: las bocas de conducto no dejan pasar al cuerpo de pie ---------
	var fin_boca_bombas := await _push(Vector3(-26, 0.9, 13), Vector3(-1, 0, 0), 150)
	_assert.check(fin_boca_bombas.x >= -27.85 and fin_boca_bombas.x <= -27.55,
		"zona L: la boca de conducto de bombas detiene al cuerpo de pie en la cara del muro (x=%.2f)" % fin_boca_bombas.x)
	var fin_boca_tecnico := await _push(Vector3(-34, 0.9, -26), Vector3(0, 0, -1), 150)
	_assert.check(fin_boca_tecnico.z >= -27.85 and fin_boca_tecnico.z <= -27.55,
		"zona L: la boca de conducto del técnico detiene al cuerpo de pie en la cara del muro (z=%.2f)" % fin_boca_tecnico.z)

	# --- 6: los muros ------------------------------------------------------
	var fin_ventana := await _push(Vector3(-24, 0.9, 0), Vector3(-1, 0, 0), 150)
	_assert.check(fin_ventana.x >= -27.85 and fin_ventana.x <= -27.55,
		"zona L: la barrera de la ventana detiene al cuerpo en su cara (x=%.2f)" % fin_ventana.x)
	var fin_oeste := await _push(Vector3(-48, 0.9, -20), Vector3(-1, 0, 0), 150)
	_assert.check(fin_oeste.x >= -51.85 and fin_oeste.x <= -51.55,
		"zona L: el muro exterior oeste detiene al cuerpo en su cara (x=%.2f)" % fin_oeste.x)
	var fin_nucleo := await _push(Vector3(-24, 0.9, -14), Vector3(-1, 0, 0), 150)
	_assert.check(fin_nucleo.x >= -27.85 and fin_nucleo.x <= -27.55,
		"zona L: el muro oeste del núcleo detiene al cuerpo fuera de los vanos (x=%.2f)" % fin_nucleo.x)
	var fin_norte := await _push(Vector3(-33, 0.9, -24), Vector3(0, 0, -1), 150)
	_assert.check(fin_norte.z >= -27.65 and fin_norte.z <= -27.35,  # la cara que detiene es la del revestimiento sólido sur de J (auditoría «nada traspasa nada», 2026-12-22), tras cruzar el paso J<->L
		"zona L: la frontera con J detiene al cuerpo en su cara (z=%.2f)" % fin_norte.z)
	var fin_sur := await _push(Vector3(-33, 0.9, 12), Vector3(0, 0, 1), 150)
	_assert.check(fin_sur.z >= 15.55 and fin_sur.z <= 15.85,
		"zona L: la frontera con H detiene al cuerpo en su cara (z=%.2f)" % fin_sur.z)
	var fin_tabique_n := await _push(Vector3(-34, 0.9, -4), Vector3(0, 0, -1), 150)
	_assert.check(fin_tabique_n.z >= -7.35 and fin_tabique_n.z <= -7.05,
		"zona L: el tramo sólido del tabique norte detiene al cuerpo (z=%.2f)" % fin_tabique_n.z)
	var fin_tabique_s := await _push(Vector3(-34, 0.9, 4), Vector3(0, 0, 1), 150)
	_assert.check(fin_tabique_s.z >= 8.05 and fin_tabique_s.z <= 8.35,
		"zona L: el tramo sólido del tabique sur detiene al cuerpo (z=%.2f)" % fin_tabique_s.z)

	# --- 7: EL CIRCUITO COMPLETO DEL BLOQUE --------------------------------
	# Un solo recorrido continuo desde el spawn del muelle, sin
	# teletransportes: H -> núcleo -> J -> L entero -> H -> I ->
	# K -> J -> núcleo este -> recepción -> muelle.
	_body.global_position = Vector3(0, 0.9, 44)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(0, 0, 10), 900),
		"circuito: muelle -> recepción -> corredor A -> salón central")
	_assert.check(await _drive_to(Vector3(-20, 0, -6), 600),
		"circuito: salón central -> salón oeste (C)")
	_assert.check(await _drive_to(Vector3(-4, 0, -4), 500),
		"circuito: C -> ante la puerta de la columnata (por el norte de la columna)")
	# El eje x=-4 lo corta el rack R1 (-4, -13), sólido desde la
	# auditoría de colisiones (antes el cuerpo lo atravesaba):
	# el circuito lo rodea por su lado este (x=-1,6) y entra a la
	# cámara por el vano de la puerta, como hace un jugador.
	var circuito_r1_1 := await _drive_to(Vector3(-1.6, 0, -13), 400)
	var circuito_r1_2 := await _drive_to(Vector3(-4, 0, -20), 400)
	_assert.check(circuito_r1_1 and circuito_r1_2,
		"circuito: puerta de la columnata -> cámara del Nodo B (rodeando el rack R1)")
	_assert.check(await _drive_to(Vector3(-20, 0, -21), 400),
		"circuito: cámara B -> ante el Nodo B")
	_assert.check(await _drive_to(Vector3(-22.5, 0, -24), 300),
		"circuito: el cuerpo rodea el Nodo B por el oeste")
	_assert.check(await _drive_to(Vector3(-20, 0, -31), 300),
		"circuito: arco B<->J -> callejón sur del Archivo")
	_assert.check(await _drive_to(Vector3(-40, 0, -31), 500),
		"circuito: callejón del Archivo -> ante el paso J<->L")
	var circuito_r6_1 := await _drive_to(Vector3(-37.8, 0, -26), 300)
	var circuito_r6_2 := await _drive_to(Vector3(-40, 0, -20), 300)
	_assert.check(circuito_r6_1 and circuito_r6_2,
		"circuito: paso J<->L -> cuarto técnico del anillo (rodeando el rack R6)")
	_assert.check(await _drive_to(Vector3(-40, 0, 0), 500),
		"circuito: cuarto técnico -> la espina de conductos")
	_assert.check(await _drive_to(Vector3(-40, 0, 12), 400),
		"circuito: la espina -> la sala de bombas por la compuerta")
	_assert.check(await _drive_to(Vector3(-40, 0, 24), 300),
		"circuito: sala de bombas -> galería de H por el paso L<->H")
	_assert.check(await _drive_to(Vector3(-27, 0, 34), 500),
		"circuito: galería -> ante la puerta del muelle")
	_assert.check(await _drive_to(Vector3(-27, 0, 41), 300),
		"circuito: puerta corredera -> el muelle")
	_assert.check(await _drive_to(Vector3(0, 0, 42), 600),
		"circuito: el muelle -> ante la puerta H<->I")
	_assert.check(await _drive_to(Vector3(10, 0, 42), 300),
		"circuito: puerta H<->I -> el embarcadero de la Cisterna")
	_assert.check(await _drive_to(Vector3(22, 0, 44), 300),
		"circuito: embarcadero -> el sur del vaso")
	_assert.check(await _drive_to(Vector3(34, 0, 36), 500),
		"circuito: el vaso -> bajo la pasarela")
	_assert.check(await _drive_to(Vector3(40, 0, 24), 500),
		"circuito: bajo la pasarela -> ante el paso K<->I")
	_assert.check(await _drive_to(Vector3(40, 0, 12), 300),
		"circuito: paso K<->I -> la antesala de la esclusa")
	_assert.check(await _drive_to(Vector3(40, 0, 0), 400),
		"circuito: antesala -> la esclusa")
	_assert.check(await _drive_to(Vector3(40, 0, -6), 300),
		"circuito: la esclusa -> el eje de la tesorería")
	_assert.check(await _drive_to(Vector3(37, 0, -9), 300),
		"circuito: la puerta del tabique norte -> dentro de la tesorería")
	_assert.check(await _drive_to(Vector3(36, 0, -12), 300),
		"circuito: dentro de la tesorería -> junto al rack R3")
	_assert.check(await _drive_to(Vector3(40, 0, -20), 400),
		"circuito: junto al R3 -> la tesorería")
	_assert.check(await _drive_to(Vector3(40, 0, -31), 300),
		"circuito: tesorería -> el Archivo por el paso J<->K")
	_assert.check(await _drive_to(Vector3(20, 0, -31), 500),
		"circuito: callejón del Archivo -> ante el arco D<->J")
	_assert.check(await _drive_to(Vector3(22.5, 0, -24), 300),
		"circuito: el cuerpo rodea el Nodo D por el este")
	# Punto de paso al sur del pedestal de NodeD (DIAGNOSTICO-ZONE-L-MERGE-
	# BANKER-2026-12-21): el tramo recto a (12,0,-20) rozaba la esquina
	# suroeste del pedestal con margen ≈ 0 y move_and_slide se acuñaba o
	# deslizaba según la composición del mundo físico. La aserción de
	# llegada a la columnata no cambia; cambia el trazado, que ahora libra
	# la esquina con margen real.
	_assert.check(await _drive_to(Vector3(19, 0, -26), 300),
		"circuito: rodeo del Nodo D -> al sur de su pedestal")
	_assert.check(await _drive_to(Vector3(12, 0, -20), 400),
		"circuito: cámara D -> ante la columnata este")
	_assert.check(await _drive_to(Vector3(12, 0, -8), 300),
		"circuito: columnata este -> el salón")
	_assert.check(await _drive_to(Vector3(24, 0, 4), 400),
		"circuito: el salón -> el salón este (E)")
	_assert.check(await _drive_to(Vector3(14, 0, -2), 400),
		"circuito: E -> el salón central")
	_assert.check(await _drive_to(Vector3(0, 0, 10), 400),
		"circuito: salón central -> ante el corredor A")
	_assert.check(await _drive_to(Vector3(0, 0, 30.5), 500),
		"circuito: corredor A -> la recepción (el puesto de Miss Bunny)")
	_assert.check(await _drive_to(Vector3(0, 0, 44), 400),
		"circuito: recepción -> el muelle: CIRCUITO COMPLETO, de vuelta en el spawn")

	# --- 8: navmesh horneada ----------------------------------------------
	var region: NavigationRegion3D = level.get_node("NavigationRegion3D")
	var map := region.get_navigation_map()
	var path := NavigationServer3D.map_get_path(
		map, Vector3(0, 0, 44), Vector3(-40, 0, -20), true)
	_assert.check(path.size() >= 3,
		"zona L: la navmesh conecta el muelle con el cuarto técnico (puntos=%d)" % path.size())
	var path_anillo := NavigationServer3D.map_get_path(
		map, Vector3(-40, 0, 12), Vector3(40, 0, -20), true)
	_assert.check(path_anillo.size() >= 2,
		"zona L: la navmesh conecta la sala de bombas con la tesorería (el anillo entero)")
	var path_espina := NavigationServer3D.map_get_path(
		map, Vector3(-40, 0, 0), Vector3(40, 0, 0), true)
	_assert.check(path_espina.size() >= 2,
		"zona L: la navmesh conecta la espina con la esclusa")

	remove_child(level)
	level.free()
	_assert.finish()
