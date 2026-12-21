extends Node
## PRUEBA DEL VESTIDO DE LA ZONA F — Etapa 5 del Bloque 001.
##
## La Zona F · CORE TERMINAL (la cámara norte del NodeF, entre la
## columnata y el muro norte, con el panel ₿ al fondo) recibe su
## vestido con el estándar aprobado el 2026-12-20 (el método de
## las Zonas H, A, B, C, D y E): techo, red de servicio del núcleo
## en dos tramos que dejan libre la puerta F<->J, consolas del
## núcleo, bandeja del NodeF, placa de la terminal, suelo con
## retícula, señalética y atmósfera. Esta prueba verifica, sobre
## el nivel 001 integrado:
##   1. el nodo de vestido ZoneFDressing existe en el nivel;
##   2. trae una densidad de piezas acorde al estándar (>= 60
##      MeshInstance3D para 252 m² de cámara);
##   3. NINGÚN cuerpo físico nuevo: el vestido es solo visual, la
##      disciplina de rutas del estándar §1.4;
##   4. la placa de la terminal PlacaTerminalF está ante el NodeF;
##   5. la zona de sonido de la cámara sigue siendo la F;
##   6. un cuerpo de prueba entra desde el salón (z = -10) por el
##      vano abierto de la columnata (x = -12) y llega ante el
##      NodeF (0, -23) sin que el vestido lo frene;
##   7. el mismo cuerpo NO atraviesa el muro norte en su tramo
##      sólido (x = 6).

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
	var dressing: Node = level.get_node_or_null("ZoneFDressing")
	_assert.check(dressing != null, "zona F: el nivel trae el nodo ZoneFDressing")
	if dressing:
		_assert.check(_count_class(dressing, "MeshInstance3D") >= 60,
			"zona F: densidad de vestido >= 60 piezas visuales")
		_assert.check_eq(_count_class(dressing, "StaticBody3D"), 0,
			"zona F: el vestido no añade cuerpos físicos (solo visual)")
		_assert.check(dressing.get_node_or_null("PlacaTerminalF") != null,
			"zona F: la placa de la terminal está ante el NodeF")

	# --- 5: sonido por zonas -----------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(0, 0, -22.5)), "F",
		"zona F: la cámara sigue sonando como zona F")

	# --- 6 y 7: caminatas ---------------------------------------------
	_body = _make_body()
	_body.global_position = Vector3(-12, 0.95, -10)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(-12, 0.95, -22.5), 400),
		"zona F: el cuerpo entra del salón a la cámara por el vano abierto")
	_assert.check(await _drive_to(Vector3(0, 0.95, -23.0), 400),
		"zona F: el cuerpo llega ante el NodeF sin que el vestido lo frene")
	var rest := await _push(Vector3(6, 0.95, -26), Vector3(0, 0, -1), 90)
	_assert.check(rest.z > -28.2,
		"zona F: el muro norte detiene al cuerpo en su cara (z > -28.2)")

	_assert.finish()
