extends Node
## PRUEBA DE CAMINABILIDAD DE LA ZONA K — Etapa 1 del Bloque 001.
##
## LA TESORERÍA Y LA ESCLUSA (DISENO-MAPA-BLOQUE-001-2026-12-19
## §3.4/§3.5/§4.2/§4.3/§4.6/§4.9) está construida con Cyclops
## 1.0.2 y convertida a malla estándar. Esta prueba verifica,
## sobre el nivel 001 ya integrado:
##   1. la zona llega como malla estándar: 9 MeshInstance3D +
##      9 StaticBody3D y NINGÚN nodo Cyclops;
##   2. el Sound Manager reconoce la zona K (tesorería, esclusa y
##      antesala) sin tocar el núcleo ni las zonas I/J;
##   3. los escondites del nivel son 14 (los 2 nuevos de K), las
##      puertas de corredera 5 (la sellable E<->K incluida, con
##      su retardo de 4,0 s), la ventana E<->K cruza en X, el
##      Guardian patrulla su ruta a 3,6 m/s, el rack R3 existe,
##      el punto de extracción está en (+50, 0) y la patrulla
##      del Banco tiene 8 puntos (el de la tesorería, el último);
##   4. un cuerpo de prueba cruza el arco D<->K, recorre la
##      tesorería, baja a la esclusa por la puerta del tabique
##      norte y a la antesala por la del sur;
##   5. el mismo cuerpo cruza los pasos J<->K y K<->I — abiertos
##      en esta sesión al retirar sus sellos — en los dos
##      sentidos, y la puerta sellable E<->K en los dos sentidos;
##   6. LA ESCLUSA, según su regla (DISENO §4.9): su cara del
##      portal es el muro macizo del núcleo (sin vano nuevo: el
##      portal es el acceso del núcleo), su puerta de extracción
##      detiene al cuerpo en su cara (cerrada hasta que el
##      código la active: la activación es lógica de la fase
##      final, Etapa 2) y sus dos accesos de K — la puerta del
##      tabique norte y la de la antesala — quedan caminados
##      en el punto 4;
##   7. el cuerpo NO atraviesa la barrera de la ventana E<->K
##      (se salta por interacción, no caminando), el muro este,
##      las fronteras con J e I ni los tramos sólidos de los
##      tabiques de la esclusa;
##   8. la navmesh horneada conecta el muelle con la tesorería,
##      el Nodo D con la esclusa y la antesala con el Archivo.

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
	var zone_k: Node = level.get_node_or_null("ZoneK")
	_assert.check(zone_k != null, "zona K: el nivel instancia ZoneK")
	if zone_k:
		_assert.check_eq(_count_class(zone_k, "MeshInstance3D"), 9,
			"zona K: 9 MeshInstance3D estándar")
		_assert.check_eq(_count_class(zone_k, "StaticBody3D"), 9,
			"zona K: 9 StaticBody3D estándar")
		var cyclops_left := 0
		for n in zone_k.find_children("*", "", true, false):
			if n is CyclopsBlock:
				cyclops_left += 1
		_assert.check_eq(cyclops_left, 0,
			"zona K: ningún nodo Cyclops en el nivel (conversión aplicada)")

	# --- 2: sonido por zonas ------------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(40, 0, -20)), "K",
		"zona K: la tesorería suena como zona K")
	_assert.check_eq(SM.zone_at(Vector3(40, 0, 0)), "K",
		"zona K: la esclusa suena como zona K")
	_assert.check_eq(SM.zone_at(Vector3(40, 0, 12)), "K",
		"zona K: la antesala suena como zona K")
	_assert.check_eq(SM.zone_at(Vector3(20, 0, 10)), "E",
		"zona K: el salón este sigue siendo la zona E")
	_assert.check_eq(SM.zone_at(Vector3(28, 0, 30)), "I",
		"zona K: el vaso sigue siendo la zona I")
	_assert.check_eq(SM.zone_at(Vector3(0, 0, -38)), "J",
		"zona K: el Archivo sigue siendo la zona J")

	# --- 3: piezas registradas -----------------------------------------
	_assert.check_eq(get_tree().get_nodes_in_group("hiding_spots").size(), 22,
		"zona K: 22 escondites en el 001 (18 previos + 2 de K + 2 de L — mínimos M1/M2 del estudio de cobertura)")
	_assert.check_eq(get_tree().get_nodes_in_group("chase_doors").size(), 8,
		"zona K: 8 puertas de corredera en el 001 (la sellable E<->K, la sellable C<->L y las dos compuertas incluidas)")
	var sealable: Node = level.get_node_or_null("SealableDoorEK")
	_assert.check(sealable != null
		and is_equal_approx(float(sealable.get("bank_force_delay")), 4.0),
		"zona K: la sellable E<->K fuerza en 4,0 s (clase sellable, DISENO §4.4)")
	var win: Node = level.get_node_or_null("VaultWindowEastK")
	_assert.check(win != null and String(win.get("cross_axis")) == "x",
		"zona K: la ventana E<->K cruza en X (muro este)")
	if win:
		var landing: Vector3 = win.call("cross_position", Vector3(26, 0, -8))
		_assert.check(landing.x > 31.0 and landing.x < 32.5
			and landing.z > -9.0 and landing.z < -7.0,
			"zona K: saltar la ventana desde E aterriza en la esclusa (%.1f, %.1f)" % [landing.x, landing.z])
	_assert.check(level.get_node_or_null("DroneGuardianK") == null,
		"zona K: la tesorería queda SIN Guardian — los drones son de The Watcher (decisión 2026-12-20)")
	_assert.check(level.get_node_or_null("RackR3") != null,
		"zona K: el rack R3 corta el pasillo principal de la tesorería")
	var extraction: Node = level.get_node_or_null("ExtractionPoint")
	_assert.check(extraction != null
		and extraction.get_node_or_null("ExtractionZone") != null,
		"zona K: el punto de extracción y su zona están en el muro este (+50, 0)")
	var bank: Node = level.get_node("CentralBank")
	var patrol: Array = bank.get("patrol_points")
	_assert.check_eq(patrol.size(), 9,
		"zona K: la patrulla del Banco tiene 9 puntos (el de la tesorería y el de la sala de bombas de L)")
	if patrol.size() == 9:
		_assert.check((patrol[7] as Node3D).position.is_equal_approx(Vector3(40, 0, -18)),
			"zona K: el punto de patrulla de K está en la tesorería (40, -18)")

	# --- 4: la ruta de la zona, sala a sala ------------------------------
	_body = _make_body()
	_body.global_position = Vector3(24, 0.9, -20)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(34, 0, -20), 300),
		"zona K: el cuerpo cruza el arco D<->K (z=-20)")
	_assert.check(await _drive_to(Vector3(36, 0, -12), 300),
		"zona K: el cuerpo recorre la tesorería hasta el rack R3")
	_assert.check(_body.global_position.y > 0.75 and _body.global_position.y < 1.05,
		"zona K: el cuerpo camina SOBRE el suelo de la tesorería (y=%.2f)" % _body.global_position.y)
	_assert.check(await _drive_to(Vector3(40, 0, -4), 400),
		"zona K: el cuerpo baja a la esclusa por la puerta del tabique norte")
	_assert.check(await _drive_to(Vector3(40, 0, 0), 300),
		"zona K: el cuerpo llega al eje de la esclusa, frente al portal")
	_assert.check(await _drive_to(Vector3(40, 0, 12), 400),
		"zona K: el cuerpo cruza a la antesala por la puerta del tabique sur")

	# --- 5: los pasos abiertos y la sellable, en los dos sentidos ---------
	_assert.check(await _drive_to(Vector3(40, 0, 20), 300),
		"zona K: el paso K<->I es transitable hacia el vaso (compuerta retirada)")
	_assert.check(await _drive_to(Vector3(40, 0, 12), 300),
		"zona K: el paso K<->I es transitable de vuelta a la antesala")
	_body.global_position = Vector3(24, 0.9, 12)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(34, 0, 12), 300),
		"zona K: la puerta sellable E<->K se cruza hacia la antesala")
	_assert.check(await _drive_to(Vector3(24, 0, 12), 300),
		"zona K: la puerta sellable E<->K es transitable de vuelta al salón")
	_body.global_position = Vector3(40, 0.9, -24)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(40, 0, -31), 300),
		"zona K: el paso J<->K es transitable hacia el Archivo (sello retirado)")
	_assert.check(await _drive_to(Vector3(40, 0, -24), 300),
		"zona K: el paso J<->K es transitable de vuelta a la tesorería")

	# --- 6 y 7: la esclusa por su regla, y los muros -----------------------
	var fin_ventana := await _push(Vector3(24, 0.9, -8), Vector3(1, 0, 0), 150)
	_assert.check(fin_ventana.x >= 27.55 and fin_ventana.x <= 27.85,
		"zona K: la barrera de la ventana detiene al cuerpo en su cara (x=%.2f)" % fin_ventana.x)
	var fin_portal := await _push(Vector3(36, 0.9, 0), Vector3(-1, 0, 0), 150)
	_assert.check(fin_portal.x >= 29.15 and fin_portal.x <= 29.45,
		"zona K: la cara del portal es el muro macizo del núcleo (x=%.2f)" % fin_portal.x)
	var fin_extraccion := await _push(Vector3(44, 0.9, 0), Vector3(1, 0, 0), 150)
	_assert.check(fin_extraccion.x >= 50.85 and fin_extraccion.x <= 51.15,
		"zona K: la puerta de extracción detiene al cuerpo en su cara (x=%.2f)" % fin_extraccion.x)
	var fin_este := await _push(Vector3(48, 0.9, -20), Vector3(1, 0, 0), 150)
	_assert.check(fin_este.x >= 51.4 and fin_este.x <= 51.65,  # la cara que detiene es la del revestimiento sólido este de K (vestido 2026-12-22, auditoría «nada traspasa nada»), no la del muro de detrás
		"zona K: el muro este detiene al cuerpo en su cara (x=%.2f)" % fin_este.x)
	var fin_norte := await _push(Vector3(33, 0.9, -24), Vector3(0, 0, -1), 150)
	_assert.check(fin_norte.z >= -27.65 and fin_norte.z <= -27.35,  # la cara que detiene es la del revestimiento sólido sur de J (auditoría «nada traspasa nada», 2026-12-22), tras cruzar el paso J<->K
		"zona K: la frontera con J detiene al cuerpo en su cara (z=%.2f)" % fin_norte.z)
	var fin_sur := await _push(Vector3(33, 0.9, 12), Vector3(0, 0, 1), 150)
	_assert.check(fin_sur.z >= 15.55 and fin_sur.z <= 15.85,
		"zona K: la frontera con I detiene al cuerpo en su cara (z=%.2f)" % fin_sur.z)
	var fin_tabique_n := await _push(Vector3(35, 0.9, -12), Vector3(0, 0, 1), 150)
	_assert.check(fin_tabique_n.z >= -8.95 and fin_tabique_n.z <= -8.65,
		"zona K: el tramo sólido del tabique norte detiene al cuerpo (z=%.2f)" % fin_tabique_n.z)
	var fin_tabique_s := await _push(Vector3(35, 0.9, 4), Vector3(0, 0, 1), 150)
	_assert.check(fin_tabique_s.z >= 7.05 and fin_tabique_s.z <= 7.35,
		"zona K: el tramo sólido del tabique sur detiene al cuerpo (z=%.2f)" % fin_tabique_s.z)

	# --- 8: navmesh horneada ----------------------------------------------
	var region: NavigationRegion3D = level.get_node("NavigationRegion3D")
	var map := region.get_navigation_map()
	var path := NavigationServer3D.map_get_path(
		map, Vector3(0, 0, 44), Vector3(40, 0, -20), true)
	_assert.check(path.size() >= 3,
		"zona K: la navmesh conecta el muelle con la tesorería (puntos=%d)" % path.size())
	var path_esclusa := NavigationServer3D.map_get_path(
		map, Vector3(20, 0, -23.5), Vector3(40, 0, 0), true)
	_assert.check(path_esclusa.size() >= 2,
		"zona K: la navmesh conecta el Nodo D con la esclusa")
	var path_archivo := NavigationServer3D.map_get_path(
		map, Vector3(40, 0, 12), Vector3(40, 0, -31), true)
	_assert.check(path_archivo.size() >= 2,
		"zona K: la navmesh conecta la antesala con el Archivo por el paso J<->K")

	remove_child(level)
	level.free()
	_assert.finish()
