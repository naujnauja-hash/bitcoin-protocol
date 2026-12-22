extends Node
## PRUEBA DEL VESTIDO DE LA ZONA K — Etapa 5 del Bloque 001.
##
## LA TESORERÍA Y LA ESCLUSA (la banda este completa) recibe su
## vestido con el estándar aprobado el 2026-12-20 (el método de
## las Zonas H, A, B, C, D, E, F, G, I y J): techo de hormigón
## del kit AAA, revestimiento bajo de los muros y tabiques,
## redes de servicio, placa de la tesorería, rack R3 y
## coberturas de la esclusa vestidos, utilería de suelo con
## cuerpo, suelo con retícula, placas de paso del kit, cenefas,
## señalética y atmósfera. La prueba de caminabilidad de la
## zona (test_zone_k) sigue vigente aparte; esta verifica,
## sobre el nivel 001 integrado:
##   1. el nodo de vestido ZoneKDressing existe en el nivel;
##   2. trae una densidad de piezas acorde al estándar y a la
##      superficie: la prueba de G exigía >= 165 MeshInstance3D
##      para 693 m² (0,238/m²); la banda son 23,5 x 45 =
##      1.057 m², así que la escala proporcional es ~252 y se
##      exigen >= 250;
##   3. las piezas que sobresalen al espacio jugable llevan su
##      cuerpo exacto (regla «nada traspasa nada» de Sr. Stone,
##      2026-12-21 22:58, aplicada como en las Zonas I y J):
##      17 paneles de revestimiento + 1 placa de la tesorería
##      (_solid_visual_box) y los cuerpos propios del palé y
##      los 2 barriles = >= 18 StaticBody3D;
##   4. al menos 30 piezas usan materiales del kit AAA
##      (res://assets/kit-aaa/...): el consumo del kit es real;
##   5. la placa de la tesorería PlacaTesoreriaK está contra el
##      muro este (x > 51,5);
##   6. la señalética «LA TESORERÍA · K» preside la banda;
##   7. la zona de sonido de la tesorería sigue siendo la K;
##   8. un cuerpo de prueba recorre la zona entera: arco
##      D<->K, tesorería, puerta del tabique norte, esclusa,
##      puerta del tabique sur, antesala y paso K<->I, sin que
##      el vestido lo frene;
##   9. el mismo cuerpo NO atraviesa el muro este (lo detiene
##      la cara del revestimiento sólido) ni el tramo sólido
##      del tabique norte.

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
	var dressing: Node = level.get_node_or_null("ZoneKDressing")
	_assert.check(dressing != null, "zona K vestido: el nivel trae el nodo ZoneKDressing")
	if dressing:
		_assert.check(_count_class(dressing, "MeshInstance3D") >= 250,
			"zona K vestido: densidad >= 250 piezas visuales (escala de G: 165 para 693 m², la banda son 1.057 m²)")
		_assert.check(_count_class(dressing, "StaticBody3D") >= 18,
			"zona K vestido: las piezas que sobresalen llevan cuerpo exacto (>= 18 StaticBody3D, regla «nada traspasa nada»)")
		_assert.check_eq(_count_class(dressing, "CharacterBody3D"), 0,
			"zona K vestido: ningún cuerpo de personaje en el vestido")
		_assert.check(_count_kit_meshes(dressing) >= 30,
			"zona K vestido: al menos 30 piezas con materiales del kit AAA")
		var placa: Node3D = dressing.find_child("PlacaTesoreriaK", true, false) as Node3D
		_assert.check(placa != null and placa.global_position.x > 51.5,
			"zona K vestido: la placa de la tesorería está contra el muro este")
		_assert.check(_has_sign(dressing, "LA TESORERÍA · K"),
			"zona K vestido: la señalética LA TESORERÍA · K preside la banda")

	# --- 7: sonido por zonas -----------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(40, 0, -20)), "K",
		"zona K vestido: la tesorería sigue sonando como zona K")

	# --- 8 y 9: caminatas ---------------------------------------------
	_body = _make_body()
	_body.global_position = Vector3(24, 0.9, -20)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(34, 0, -20), 300),
		"zona K vestido: el cuerpo cruza el arco D<->K")
	_assert.check(await _drive_to(Vector3(36, 0, -12), 300),
		"zona K vestido: el cuerpo recorre la tesorería hasta el rack R3")
	_assert.check(await _drive_to(Vector3(40, 0, -4), 400),
		"zona K vestido: el cuerpo baja a la esclusa por la puerta del tabique norte")
	_assert.check(await _drive_to(Vector3(40, 0, 0), 300),
		"zona K vestido: el cuerpo llega al eje de la esclusa, frente al portal")
	_assert.check(await _drive_to(Vector3(40, 0, 12), 400),
		"zona K vestido: el cuerpo cruza a la antesala por la puerta del tabique sur")
	_assert.check(await _drive_to(Vector3(40, 0, 20), 300),
		"zona K vestido: el cuerpo cruza el paso K<->I hacia el vaso")
	_assert.check(await _drive_to(Vector3(40, 0, 12), 300),
		"zona K vestido: el cuerpo vuelve a la antesala por el paso K<->I")
	var fin_este := await _push(Vector3(48, 0.9, -20), Vector3(1, 0, 0), 150)
	_assert.check(fin_este.x >= 51.4 and fin_este.x <= 51.65,
		"zona K vestido: el revestimiento este detiene al cuerpo en su cara (x=%.2f)" % fin_este.x)
	var fin_tabique := await _push(Vector3(35, 0.9, -12), Vector3(0, 0, 1), 150)
	_assert.check(fin_tabique.z >= -8.95 and fin_tabique.z <= -8.65,
		"zona K vestido: el tramo sólido del tabique norte detiene al cuerpo en su cara (z=%.2f)" % fin_tabique.z)

	_assert.finish()
