extends Node
## PRUEBA DEL VESTIDO DE LA ZONA E — Etapa 5 del Bloque 001.
##
## La Zona E · EAST HALL (el pasillo este del procesador y la zona
## oscura) recibe su vestido con el estándar aprobado el
## 2026-12-20 (el método de las Zonas H, A, B, C y D): techo, red
## de servicio del procesador con tuberías y válvulas, conducto de
## ventilación, bandeja de cables y placa del procesador, suelo
## con retícula, señalética y atmósfera. Esta prueba verifica,
## sobre el nivel 001 integrado:
##   1. el nodo de vestido ZoneEDressing existe en el nivel;
##   2. trae una densidad de piezas acorde al estándar (>= 70
##      MeshInstance3D para 594 m² de pasillo);
##   3. NINGÚN cuerpo físico nuevo: el vestido es solo visual, la
##      disciplina de rutas del estándar §1.4;
##   4. la placa de trabajo PlacaProcesadorE está ante el procesador;
##   5. la zona de sonido del pasillo sigue siendo la E;
##   6. un cuerpo de prueba entra desde el salón (x = 11.5)
##      hasta la zona oscura (x = 20) sin que el vestido
##      lo frene;
##   7. el mismo cuerpo NO atraviesa el muro este del pasillo
##      en su tramo sólido (z = 4).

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
	var dressing: Node = level.get_node_or_null("ZoneEDressing")
	_assert.check(dressing != null, "zona E: el nivel trae el nodo ZoneEDressing")
	if dressing:
		_assert.check(_count_class(dressing, "MeshInstance3D") >= 70,
			"zona E: densidad de vestido >= 70 piezas visuales")
		_assert.check_eq(_count_class(dressing, "StaticBody3D"), 0,
			"zona E: el vestido no añade cuerpos físicos (solo visual)")
		_assert.check(dressing.get_node_or_null("PlacaProcesadorE") != null,
			"zona E: la placa de trabajo está ante el procesador")

	# --- 5: sonido por zonas -----------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(19.5, 0, 0)), "E",
		"zona E: el pasillo sigue sonando como zona E")

	# --- 6 y 7: caminatas ---------------------------------------------
	_body = _make_body()
	_body.global_position = Vector3(11.5, 0.95, 0)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(20, 0.95, 0), 400),
		"zona E: el cuerpo entra del salón a la zona oscura")
	var rest := await _push(Vector3(20, 0.95, 4), Vector3(1, 0, 0), 90)
	_assert.check(rest.x < 28.4,
		"zona E: el muro este detiene al cuerpo en su cara (x < 28.4)")

	_assert.finish()
