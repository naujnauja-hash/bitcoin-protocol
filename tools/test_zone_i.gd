extends Node
## PRUEBA DE CAMINABILIDAD DE LA ZONA I — Etapa 1 del Bloque 001.
##
## LA CISTERNA (DISENO-MAPA-BLOQUE-001-2026-12-19 §3.4/§4.2) está
## construida con Cyclops 1.0.2 y convertida a malla estándar.
## Esta prueba verifica, sobre el nivel 001 ya integrado:
##   1. la zona llega como malla estándar: 19 MeshInstance3D +
##      19 StaticBody3D y NINGÚN nodo Cyclops (20 en su sesión:
##      la compuerta K<->I se retiró en la sesión de la Zona K);
##   2. el Sound Manager reconoce la zona I sin tocar H ni el núcleo;
##   3. los escondites del nivel son 22 (los 3 de I incluidos);
##   4. un cuerpo de prueba ENTRA desde el muelle de H por la puerta
##      del muelle (z~42) y llega al centro del vaso;
##   5. el vano E<->I (x=+20) es hoy la VENTANA del frente sur
##      (mínimo M5): su barrera detiene al cuerpo que camina y su
##      cross_position aterriza en el vaso; el mismo cuerpo entra
##      al cuarto de bombas por su puerta;
##   6. el cuerpo NO atraviesa el muro sur, el muro este ni el
##      tramo sólido del muro norte; el paso K<->I lleva de nuevo
##      la COMPUERTA del diseño (mínimo M5), que nace abierta y
##      se cruza en los dos sentidos;
##   7. la navmesh horneada conecta el muelle con el vaso y el salón
##      este (E) con la zona oscura bajo la pasarela.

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
	var zone_i: Node = level.get_node_or_null("ZoneI")
	_assert.check(zone_i != null, "zona I: el nivel instancia ZoneI")
	if zone_i:
		_assert.check_eq(_count_class(zone_i, "MeshInstance3D"), 19,
			"zona I: 19 MeshInstance3D estándar (la compuerta K<->I se retiró con la Zona K)")
		_assert.check_eq(_count_class(zone_i, "StaticBody3D"), 19,
			"zona I: 19 StaticBody3D estándar")
		var cyclops_left := 0
		for n in zone_i.find_children("*", "", true, false):
			if n is CyclopsBlock:
				cyclops_left += 1
		_assert.check_eq(cyclops_left, 0,
			"zona I: ningún nodo Cyclops en el nivel (conversión aplicada)")

	# --- 2: sonido por zonas ------------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(28, 0, 30)), "I",
		"zona I: el vaso suena como zona I")
	_assert.check_eq(SM.zone_at(Vector3(12, 0, 20)), "I",
		"zona I: el cuarto de bombas suena como zona I")
	_assert.check_eq(SM.zone_at(Vector3(0, 0, 44)), "H",
		"zona I: el muelle sigue siendo la zona H")
	_assert.check_eq(SM.zone_at(Vector3(20, 0, 10)), "E",
		"zona I: el salón este sigue siendo la zona E")

	# --- 3: escondites --------------------------------------------------
	_assert.check_eq(get_tree().get_nodes_in_group("hiding_spots").size(), 22,
		"zona I: 22 escondites en el 001 (11 previos + 3 de I + 4 de J + 2 de K + 2 de L — mínimos M1/M2 del estudio de cobertura)")

	# --- 4 a 6: caminatas con cuerpo de prueba --------------------------
	_body = _make_body()
	_body.global_position = Vector3(0, 0.9, 44)
	await get_tree().physics_frame
	# La entrada va en dos tramos alineados con la puerta (el
	# conductor recto se acuña en la esquina del vano, como le
	# pasaría a un jugador que entrase en diagonal pegado al marco).
	_assert.check(await _drive_to(Vector3(3, 0, 42), 300),
		"zona I: el cuerpo se alinea con la puerta H<->I del muelle (z~42)")
	_assert.check(await _drive_to(Vector3(12, 0, 42), 300),
		"zona I: el cuerpo cruza la puerta H<->I del muelle")
	_assert.check(await _drive_to(Vector3(28, 0, 30), 600),
		"zona I: el cuerpo llega del muelle al centro del vaso")
	_assert.check(_body.global_position.y > 0.75 and _body.global_position.y < 1.05,
		"zona I: el cuerpo camina SOBRE el suelo del vaso (y=%.2f)" % _body.global_position.y)
	# El eje del vano se camina en z=24: en z=30 el punto cae sobre
	# la esquina de la isla de bombas 1 (su AABB arranca en x=20) —
	# error de autoría de la primera versión de esta prueba, no del
	# nivel; el vano queda verificado en los dos sentidos igual.
	# DESDE EL PAQUETE DE MÍNIMOS (M5, 2026-12-20): el vano E<->I
	# ya no es un arco libre — lleva la VENTANA del frente sur. El
	# cruce sigue existiendo, pero es un salto, no una caminata:
	# la barrera detiene al cuerpo que camina (como las ventanas
	# C<->L y E<->K de sus pruebas) y el cross_position aterriza
	# al otro lado en los dos sentidos.
	var win_i: Node = level.get_node_or_null("VaultWindowSouthI")
	_assert.check(win_i != null and String(win_i.get("cross_axis")) == "z",
		"zona I: la ventana E<->I cruza en Z (muro sur)")
	if win_i:
		var landing_i: Vector3 = win_i.call("cross_position", Vector3(20, 0, 10))
		_assert.check(landing_i.z > 19.0 and landing_i.z < 21.0
			and landing_i.x > 19.0 and landing_i.x < 21.0,
			"zona I: saltar la ventana desde E aterriza en el vaso (%.1f, %.1f)" % [landing_i.x, landing_i.z])
	var fin_ventana_i := await _push(Vector3(20, 0.9, 24), Vector3(0, 0, -1), 150)
	_assert.check(fin_ventana_i.z >= 16.85 and fin_ventana_i.z <= 17.15,
		"zona I: la barrera de la ventana detiene al cuerpo en su cara (z=%.2f)" % fin_ventana_i.z)
	_body.global_position = Vector3(14, 0.9, 30)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(14, 0, 20), 400),
		"zona I: el cuerpo cruza la puerta del cuarto de bombas (x en [13,15])")
	_assert.check(await _drive_to(Vector3(12, 0, 20), 200),
		"zona I: el cuerpo llega al armario del cuarto de bombas")
	var fin_sur := await _push(Vector3(28, 0.9, 44), Vector3(0, 0, 1), 150)
	# Desde la auditoría de colisiones (2026-12-21) la cara que
	# detiene es la del revestimiento con cuerpo (z = 47,83), no
	# la del muro de detrás: la cota baja a 47,45.
	_assert.check(fin_sur.z >= 47.45 and fin_sur.z <= 47.85,
		"zona I: el muro sur detiene al cuerpo en su cara (z=%.2f)" % fin_sur.z)
	var fin_este := await _push(Vector3(48, 0.9, 30), Vector3(1, 0, 0), 150)
	_assert.check(fin_este.x >= 51.45 and fin_este.x <= 51.85,
		"zona I: el muro este detiene al cuerpo en su cara (x=%.2f)" % fin_este.x)
	var fin_norte := await _push(Vector3(30, 0.9, 20), Vector3(0, 0, -1), 150)
	_assert.check(fin_norte.z >= 17.15 and fin_norte.z <= 17.45,
		"zona I: el tramo sólido del muro norte detiene al cuerpo en su cara (z=%.2f)" % fin_norte.z)
	_body.global_position = Vector3(40, 0.9, 20)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(40, 0, 12), 300),
		"zona I: el paso K<->I es transitable hacia la antesala (abierto con la Zona K)")
	_assert.check(await _drive_to(Vector3(40, 0, 20), 300),
		"zona I: el paso K<->I es transitable de vuelta al vaso")

	# --- 7: navmesh horneada ---------------------------------------------
	var region: NavigationRegion3D = level.get_node("NavigationRegion3D")
	var map := region.get_navigation_map()
	var path := NavigationServer3D.map_get_path(
		map, Vector3(0, 0, 44), Vector3(28, 0, 30), true)
	_assert.check(path.size() >= 3,
		"zona I: la navmesh conecta el muelle con el vaso (puntos=%d)" % path.size())
	var path_dark := NavigationServer3D.map_get_path(
		map, Vector3(20, 0, 10), Vector3(30, 0, 36), true)
	_assert.check(path_dark.size() >= 2,
		"zona I: la navmesh conecta el salón este con la zona oscura bajo la pasarela")

	remove_child(level)
	level.free()
	_assert.finish()
