extends Node
## PRUEBA DEL VESTIDO DE LA ZONA J — Etapa 5 del Bloque 001.
##
## EL ARCHIVO DE LA DEUDA (la banda norte completa) recibe su
## vestido con el estándar aprobado el 2026-12-20 (el método de
## las Zonas H, A, B, C, D, E, F, G e I): techo de hormigón del
## kit AAA, filas de estanterías vestidas con tapas del kit y
## frentes de cajas de archivo, revestimiento bajo de los muros,
## redes de servicio, paneles del Ledger, marco de la puerta de
## bóveda, suelo con retícula, placas de paso del kit, cenefas,
## señalética y atmósfera. La prueba de caminabilidad de la zona
## (test_zone_j) sigue vigente aparte; esta verifica, sobre el
## nivel 001 integrado:
##   1. el nodo de vestido ZoneJDressing existe en el nivel;
##   2. trae una densidad de piezas acorde al estándar y a la
##      superficie: la prueba de G exigía >= 165 MeshInstance3D
##      para 693 m² (0,238/m²); la banda son 104 x 19,5 =
##      2.028 m², así que la escala proporcional es ~483 y se
##      exigen >= 480;
##   3. las piezas que sobresalen al espacio jugable llevan su
##      cuerpo exacto (regla «nada traspasa nada» de Sr. Stone,
##      2026-12-21 22:58, aplicada como en la auditoría de la
##      Zona I): 24 paneles de revestimiento + 2 placas del
##      Ledger + 2 jambas de la bóveda + 36 montantes de las
##      filas de estanterías = 64 StaticBody3D;
##   4. al menos 30 piezas usan materiales del kit AAA
##      (res://assets/kit-aaa/...): el consumo del kit es real;
##   5. la placa del Ledger PlacaLedgerJ está contra el muro
##      norte (z < -47,5) y el marco de la puerta de bóveda
##      MarcoBovedaJ corona la cara sur del despacho (z ~ -41,9);
##   6. la señalética «EL ARCHIVO DE LA DEUDA · J» preside la banda;
##   7. la zona de sonido del Archivo sigue siendo la J;
##   8. un cuerpo de prueba recorre el Archivo entero: callejón
##      sur, hueco de la fila 1, callejón central, hueco de la
##      fila 2, callejón del Nodo J, hueco central de la fila 3
##      y sala del Ledger, sin que el vestido lo frene;
##   9. el mismo cuerpo NO atraviesa el muro norte ni la fila 1.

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


func _has_sign(n: Node, text: String) -> bool:
	if n is Label3D and (n as Label3D).text == text:
		return true
	for child in n.get_children():
		if _has_sign(child, text):
			return true
	return false


func _count_kit_meshes(n: Node) -> int:
	var c := 0
	for node in n.find_children("*", "MeshInstance3D", true, false):
		var mi := node as MeshInstance3D
		if mi.mesh:
			var m: Material = mi.mesh.surface_get_material(0)
			if m and m.resource_path.find("kit-aaa") >= 0:
				c += 1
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

	# --- 1 a 6: el vestido ------------------------------------------
	var dressing: Node = level.get_node_or_null("ZoneJDressing")
	_assert.check(dressing != null, "zona J vestido: el nivel trae el nodo ZoneJDressing")
	if dressing:
		_assert.check(_count_class(dressing, "MeshInstance3D") >= 480,
			"zona J vestido: densidad >= 480 piezas visuales (escala de G: 165 para 693 m², la banda son 2.028 m²)")
		_assert.check(_count_class(dressing, "StaticBody3D") >= 64,
			"zona J vestido: las piezas que sobresalen llevan cuerpo exacto (>= 64 StaticBody3D, regla «nada traspasa nada»)")
		_assert.check_eq(_count_class(dressing, "CharacterBody3D"), 0,
			"zona J vestido: ningún cuerpo de personaje en el vestido")
		_assert.check(_count_kit_meshes(dressing) >= 30,
			"zona J vestido: al menos 30 piezas con materiales del kit AAA")
		var placa: Node3D = dressing.find_child("PlacaLedgerJ", true, false) as Node3D
		_assert.check(placa != null and placa.global_position.z < -47.5,
			"zona J vestido: la placa del Ledger está contra el muro norte")
		var marco: Node3D = dressing.find_child("MarcoBovedaJ", true, false) as Node3D
		_assert.check(marco != null and marco.global_position.z > -42.2
			and marco.global_position.z < -41.6,
			"zona J vestido: el marco de acero corona la cara sur del despacho (z ~ -41,9)")
		_assert.check(_has_sign(dressing, "EL ARCHIVO DE LA DEUDA · J"),
			"zona J vestido: la señalética EL ARCHIVO DE LA DEUDA · J preside la banda")

	# --- 7: sonido por zonas -----------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(0, 0, -38)), "J",
		"zona J vestido: el Archivo sigue sonando como zona J")

	# --- 8 y 9: caminatas ---------------------------------------------
	_body = _make_body()
	_body.global_position = Vector3(0, 0.95, -31)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(-14, 0.95, -31), 500),
		"zona J vestido: el cuerpo recorre el callejón sur hasta el hueco de la fila 1")
	_assert.check(await _drive_to(Vector3(-14, 0.95, -36.9), 400),
		"zona J vestido: el cuerpo cruza la fila 1 a su callejón central")
	_assert.check(await _drive_to(Vector3(-14, 0.95, -41.5), 400),
		"zona J vestido: el cuerpo cruza la fila 2 al callejón del Nodo J")
	_assert.check(await _drive_to(Vector3(-9, 0.95, -41.5), 400),
		"zona J vestido: el cuerpo recorre el callejón del Nodo J hacia el centro")
	# La entrada a la sala del Ledger es por sus bahías laterales:
	# el eje central del hueco de la fila 3 lo ocupan el archivador
	# con cadena (x = -6, sistema de la Etapa 3) y, tras él, el
	# interior sellado del despacho (x en [-4, 4]).
	_assert.check(await _drive_to(Vector3(-9, 0.95, -46.5), 400),
		"zona J vestido: el cuerpo cruza la fila 3 y entra en la sala del Ledger")
	var fin_norte := await _push(Vector3(-30, 0.95, -46), Vector3(0, 0, -1), 150)
	_assert.check(fin_norte.z <= -47.4 and fin_norte.z >= -47.95,
		"zona J vestido: el muro norte detiene al cuerpo en su cara (z=%.2f)" % fin_norte.z)
	var fin_fila := await _push(Vector3(-30, 0.95, -31), Vector3(0, 0, -1), 150)
	_assert.check(fin_fila.z <= -32.85 and fin_fila.z >= -33.35,
		"zona J vestido: la fila 1 detiene al cuerpo en su cara sur (z=%.2f)" % fin_fila.z)

	_assert.finish()
