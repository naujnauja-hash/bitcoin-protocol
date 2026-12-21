extends Node
## PRUEBA DEL VESTIDO DE LA ZONA A — Etapa 5 del Bloque 001.
##
## La Zona A · ENTRY (el corredor inundado entre la recepción de H
## y el salón G) recibe su vestido con el estándar aprobado el
## 2026-12-20 (el método de la Zona H): techo, lámina de agua,
## drenaje con tuberías y válvulas, señalética y atmósfera.
## Esta prueba verifica, sobre el nivel 001 ya integrado:
##   1. el nodo de vestido ZoneADressing existe en el nivel;
##   2. trae una densidad de piezas acorde al estándar (>= 60
##      MeshInstance3D para 128 m² de corredor);
##   3. NINGÚN cuerpo físico nuevo: el vestido es solo visual, la
##      disciplina de rutas del estándar §1.4;
##   4. la lámina de agua LaminaAguaA cubre el corredor;
##   5. la zona de sonido del corredor sigue siendo la A;
##   6. un cuerpo de prueba cruza el corredor de la boca sur
##      (z = 30.5) al salón (z = 18) sin que el vestido lo frene;
##   7. el mismo cuerpo NO atraviesa el muro oeste del corredor.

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

	# --- 1 a 4: el vestido ------------------------------------------
	var dressing: Node = level.get_node_or_null("ZoneADressing")
	_assert.check(dressing != null, "zona A: el nivel trae el nodo ZoneADressing")
	if dressing:
		_assert.check(_count_class(dressing, "MeshInstance3D") >= 60,
			"zona A: densidad de vestido >= 60 piezas visuales")
		_assert.check_eq(_count_class(dressing, "StaticBody3D"), 0,
			"zona A: el vestido no añade cuerpos físicos (solo visual)")
		_assert.check(dressing.get_node_or_null("LaminaAguaA") != null,
			"zona A: la lámina de agua cubre el corredor")

	# --- 5: sonido por zonas -----------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(0, 0, 24.5)), "A",
		"zona A: el corredor sigue sonando como zona A")

	# --- 6 y 7: caminatas ---------------------------------------------
	_body = _make_body()
	_body.global_position = Vector3(0, 0.95, 30.5)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(0, 0.95, 18.0), 400),
		"zona A: el cuerpo cruza el corredor de la boca sur al salón")
	var rest := await _push(Vector3(0, 0.95, 24.5), Vector3(-1, 0, 0), 90)
	_assert.check(rest.x > -3.8,
		"zona A: el muro oeste detiene al cuerpo en su cara (x > -3.8)")

	_assert.finish()
