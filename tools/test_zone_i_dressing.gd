extends Node
## PRUEBA DEL VESTIDO DE LA ZONA I — Etapa 5 del Bloque 001.
##
## LA CISTERNA (el vaso inundado de la banda sureste) recibe su
## vestido con el estándar aprobado el 2026-12-20 (el método de
## las Zonas H, A, B, C, D, E, F y G): techo de hormigón del kit
## AAA, pasarela revestida con cubierta de metal del kit, islas
## de bombas vestidas, redes de servicio de los muros sur y este,
## panel del cuarto de bombas, suelo con retícula, placas de paso
## y lámina húmeda, cenefas, señalética y atmósfera. La prueba de
## caminabilidad de la zona (test_zone_i) sigue vigente aparte;
## esta verifica, sobre el nivel 001 integrado:
##   1. el nodo de vestido ZoneIDressing existe en el nivel;
##   2. trae una densidad de piezas acorde al estándar y a la
##      superficie: la prueba de G exigía >= 165 MeshInstance3D
##      para 693 m² (0,238/m²); el vaso son 46 x 31,5 = 1.449 m²,
##      así que la escala proporcional es ~345 y se exigen >= 340;
##   3. El revestimiento y el panel de bombas llevan cuerpo —
##      regla «nada traspasa nada» de Sr. Stone (2026-12-21 22:58);
##   4. al menos 30 piezas usan materiales del kit AAA
##      (res://assets/kit-aaa/...): el consumo del kit es real;
##   5. la placa del cuarto de bombas PlacaBombasI está contra la
##      pared norte del cuarto (z < 18) y la cubierta de la
##      pasarela CubiertaPasarelaI corona su losa (y ~ 3,05);
##   6. la señalética «LA CISTERNA · I» preside el vaso;
##   7. la zona de sonido del vaso sigue siendo la I;
##   8. un cuerpo de prueba cruza el vaso desde la puerta del
##      muelle al centro, recorre el perímetro sur de este a oeste
##      y entra bajo la pasarela a su zona oscura sin que el
##      vestido lo frene;
##   9. el mismo cuerpo NO atraviesa el muro sur.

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
	var dressing: Node = level.get_node_or_null("ZoneIDressing")
	_assert.check(dressing != null, "zona I vestido: el nivel trae el nodo ZoneIDressing")
	if dressing:
		_assert.check(_count_class(dressing, "MeshInstance3D") >= 340,
			"zona I vestido: densidad >= 340 piezas visuales (escala de G: 165 para 693 m², el vaso son 1.449 m²)")
		# Regla «nada traspasa nada» (Sr. Stone, 2026-12-21 22:58):
		# sustituye la antigua «cero cuerpos» — el revestimiento
		# de los muros sur/este y el panel de bombas SÍ llevan cuerpo.
		_assert.check(_count_class(dressing, "StaticBody3D") >= 11,
			"zona I vestido: el revestimiento y el panel de bombas llevan cuerpo (nada traspasa nada)")
		_assert.check_eq(_count_class(dressing, "CharacterBody3D"), 0,
			"zona I vestido: ningún cuerpo de personaje en el vestido")
		_assert.check(_count_kit_meshes(dressing) >= 30,
			"zona I vestido: al menos 30 piezas con materiales del kit AAA")
		# La placa cuelga de su StaticBody3D desde la auditoría
		# de colisiones (2026-12-21): se busca en profundidad.
		var placa: Node3D = dressing.find_child("PlacaBombasI", true, false) as Node3D
		_assert.check(placa != null and placa.global_position.z < 18.0,
			"zona I vestido: la placa del cuarto de bombas está contra su pared norte")
		var cubierta: Node3D = dressing.get_node_or_null("CubiertaPasarelaI")
		_assert.check(cubierta != null and cubierta.global_position.y > 2.9
			and cubierta.global_position.y < 3.2,
			"zona I vestido: la cubierta del kit corona la pasarela (y ~ 3,05)")
		_assert.check(_has_sign(dressing, "LA CISTERNA · I"),
			"zona I vestido: la señalética LA CISTERNA · I preside el vaso")

	# --- 7: sonido por zonas -----------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(28, 0, 30)), "I",
		"zona I vestido: el vaso sigue sonando como zona I")

	# --- 8 y 9: caminatas ---------------------------------------------
	_body = _make_body()
	_body.global_position = Vector3(12, 0.95, 42)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(28, 0.95, 30), 700),
		"zona I vestido: el cuerpo cruza de la puerta del muelle al centro del vaso")
	_body.global_position = Vector3(14, 0.95, 44)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(44, 0.95, 44), 800),
		"zona I vestido: el cuerpo recorre el perímetro sur de oeste a este")
	_body.global_position = Vector3(22, 0.95, 36)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(30, 0.95, 36), 400),
		"zona I vestido: el cuerpo entra bajo la pasarela a su zona oscura")
	var fin_sur := await _push(Vector3(28, 0.95, 44), Vector3(0, 0, 1), 150)
	_assert.check(fin_sur.z >= 47.4 and fin_sur.z <= 47.95,
		"zona I vestido: el muro sur detiene al cuerpo en su cara (z=%.2f)" % fin_sur.z)

	_assert.finish()
