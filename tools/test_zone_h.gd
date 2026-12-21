extends Node
## PRUEBA DE CAMINABILIDAD DE LA ZONA H — Etapa 1 del Bloque 001.
##
## LA BÓVEDA DE LOS DEUDORES crece por primera vez: la zona H · EL
## MUELLE DE RECEPCIÓN (DISENO-MAPA-BLOQUE-001-2026-12-19 §4) está
## construida con Cyclops 1.0.2 y convertida a malla estándar.
## Esta prueba verifica, sobre el nivel 001 ya integrado:
##   1. el spawn del jugador es el del muelle: (0, 0.95, 44);
##   2. el punto de recepción de Miss Bunny está en (0, 0, 30.5);
##   3. la zona llega como malla estándar: 16 MeshInstance3D +
##      16 StaticBody3D y NINGÚN nodo Cyclops;
##   4. el Sound Manager reconoce la zona H sin tocar el corredor A;
##   5. los escondites (7) y las puertas de persecución (3) del
##      nivel incluyen las dos piezas nuevas de H;
##   6. un cuerpo de prueba (cápsula del jugador) ENTRA por la
##      desembocadura, cruza el corredor y llega al salón;
##   7. el mismo cuerpo NO atraviesa el muro sur, el muro oeste ni
##      el muro este (H/I sigue sólido hasta que se construya I);
##   8. el vano de galería C<->H (x=-20) es transitable;
##   9. la navmesh horneada conecta el muelle con el Nodo F y con
##      la propia galería sin salir de la losa del nivel.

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
	# Los enemigos no deben estorbar las caminatas: se desactivan
	# SOLO los nodos con guion de IA/drones. OJO: desactivar el
	# nivel entero (PROCESS_MODE_DISABLED) retira también sus
	# cuerpos físicos de la simulación — comprobado con sonda: el
	# cuerpo de prueba cruzaba el muro sur hasta z=54 sin nivel
	# activo, y se detenía en z=47.7 con el nivel activo.
	for n in level.find_children("*", "", true, false):
		var sc: Script = n.get_script() as Script
		if sc and (sc.resource_path.begins_with("res://scripts/ai/")
				or sc.resource_path.begins_with("res://scripts/drones/")):
			n.process_mode = Node.PROCESS_MODE_DISABLED

	# --- 1 y 2: spawn y recepción -----------------------------------
	var player: Node3D = level.get_node("Player")
	_assert.check(player.global_position.is_equal_approx(Vector3(0, 0.95, 44)),
		"zona H: spawn del jugador en el muelle (0, 0.95, 44)")
	var bunny: Node = level.get_node_or_null("MissBunnyReception")
	_assert.check(bunny != null
		and (bunny as Node3D).global_position.is_equal_approx(Vector3(0, 0, 30.5)),
		"zona H: punto de recepción de Miss Bunny en (0, 0, 30.5)")

	# --- 3: malla estándar, sin rastro del addon --------------------
	var zone_h: Node = level.get_node_or_null("ZoneH")
	_assert.check(zone_h != null, "zona H: el nivel instancia ZoneH")
	if zone_h:
		_assert.check_eq(_count_class(zone_h, "MeshInstance3D"), 22,
			"zona H: 22 MeshInstance3D estándar (16 + 4 de la segmentación H<->I + 2 de la segmentación L<->H)")
		_assert.check_eq(_count_class(zone_h, "StaticBody3D"), 22,
			"zona H: 22 StaticBody3D estándar")
		var cyclops_left := 0
		for n in zone_h.find_children("*", "", true, false):
			if n is CyclopsBlock:
				cyclops_left += 1
		_assert.check_eq(cyclops_left, 0,
			"zona H: ningún nodo Cyclops en el nivel (conversión aplicada)")

	# --- 4: sonido por zonas ----------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(0, 0, 44)), "H",
		"zona H: el muelle suena como zona H")
	_assert.check_eq(SM.zone_at(Vector3(-20, 0, 38)), "H",
		"zona H: la patrulla del muelle suena como zona H")
	_assert.check_eq(SM.zone_at(Vector3(0, 0, 29)), "A",
		"zona H: el corredor sigue siendo la zona A")

	# --- 5: piezas interactivas registradas --------------------------
	_assert.check_eq(get_tree().get_nodes_in_group("hiding_spots").size(), 22,
		"zona H: 22 escondites en el 001 (8 del núcleo + 3 de H + 3 de I + 4 de J + 2 de K + 2 de L — mínimos M1/M2 del estudio de cobertura)")
	_assert.check_eq(get_tree().get_nodes_in_group("chase_doors").size(), 8,
		"zona H: 8 puertas de corredera en el 001 (2 del núcleo + 1 de H + la sellable F<->J + la sellable E<->K + la sellable C<->L + la compuerta de L + la compuerta del canal de I, mínimo M5)")

	# --- 6 a 8: caminatas con cuerpo de prueba -----------------------
	_body = _make_body()
	_body.global_position = Vector3(0, 0.9, 44)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(0, 0, 8), 900),
		"zona H: el cuerpo entra del muelle al salón por el corredor")
	_assert.check(_body.global_position.y > 0.75 and _body.global_position.y < 1.05,
		"zona H: el cuerpo camina SOBRE los suelos (y=%.2f)" % _body.global_position.y)
	var fin_sur := await _push(Vector3(0, 0.9, 44), Vector3(0, 0, 1), 150)
	_assert.check(fin_sur.z >= 47.55 and fin_sur.z <= 47.85,
		"zona H: el muro sur detiene al cuerpo en su cara (z=%.2f)" % fin_sur.z)
	_body.global_position = Vector3(-20, 0.9, 20)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(-20, 0, 10), 300),
		"zona H: el vano de galería C<->H es transitable")
	# El arranque del empuje oeste queda a 4 m de la cara del muro
	# (x=-52): con 150 frames a 4 m/s el cuerpo recorre 10 m, así
	# que arrancar más lejos ni siquiera lo alcanzaría.
	var fin_oeste := await _push(Vector3(-48, 0.9, 30), Vector3(-1, 0, 0), 150)
	_assert.check(fin_oeste.x >= -51.85 and fin_oeste.x <= -51.4,
		"zona H: el muro oeste detiene al cuerpo en su cara (x=%.2f)" % fin_oeste.x)
	# El muro este (H/I) se segmentó en la sesión de la Zona I con las
	# dos puertas del diseño (z~20 y z~42): la solidez se verifica en
	# el tramo central que sigue cerrado (z=30); las puertas las
	# camina test_zone_i.
	var fin_este := await _push(Vector3(3, 0.9, 35), Vector3(1, 0, 0), 150)
	_assert.check(fin_este.x >= 5.05 and fin_este.x <= 5.35,
		"zona H: el tramo central del muro este (H/I) sigue sólido en su cara (x=%.2f)" % fin_este.x)

	# --- 9: navmesh horneada ------------------------------------------
	var region: NavigationRegion3D = level.get_node("NavigationRegion3D")
	var map := region.get_navigation_map()
	var path := NavigationServer3D.map_get_path(
		map, Vector3(0, 0, 44), Vector3(0, 0, -25), true)
	_assert.check(path.size() >= 3,
		"zona H: la navmesh conecta el muelle con el Nodo F (puntos=%d)" % path.size())
	var length := 0.0
	var inside := true
	for i in path.size():
		if i > 0:
			length += path[i - 1].distance_to(path[i])
		if absf(path[i].x) > 52.6 or path[i].z < -28.6 or path[i].z > 48.6:
			inside = false
	_assert.check(length > 50.0,
		"zona H: la ruta muelle->F rodea por el corredor (largo=%.1f)" % length)
	_assert.check(inside, "zona H: la ruta no sale de la losa del nivel")
	var path_gal := NavigationServer3D.map_get_path(
		map, Vector3(0, 0, 44), Vector3(-20, 0, 20), true)
	_assert.check(path_gal.size() >= 2,
		"zona H: la navmesh conecta el muelle con su galería")

	remove_child(level)
	level.free()
	_assert.finish()
