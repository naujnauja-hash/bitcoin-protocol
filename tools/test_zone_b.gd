extends Node
## PRUEBA DEL VESTIDO DE LA ZONA B — Etapa 5 del Bloque 001.
##
## La Zona B · SERVER ROOM (la sala del NodeB) recibe su vestido
## con el estándar aprobado el 2026-12-20 (el método de las Zonas
## H y A): techo, red de refrigeración con tuberías y válvulas,
## bandeja de cables de los racks, suelo técnico, señalética y
## atmósfera. Esta prueba verifica, sobre el nivel 001 integrado:
##   1. el nodo de vestido ZoneBDressing existe en el nivel;
##   2. trae una densidad de piezas acorde al estándar (>= 60
##      MeshInstance3D para 216 m² de sala);
##   3. Las piezas que sobresalen (CRAC) llevan cuerpo — regla
##      «nada traspasa nada» de Sr. Stone (2026-12-21 22:58).
##      disciplina de rutas del estándar §1.4;
##   4. la placa del pasillo frío PlacaPasilloFrioB está ante los
##      racks del NodeB;
##   5. la zona de sonido de la sala sigue siendo la B;
##   6. un cuerpo de prueba entra desde la columnata (z = -17.2)
##      hasta el frente del NodeB (z = -23) sin que el vestido
##      lo frene;
##   7. el mismo cuerpo NO atraviesa el muro oeste de la sala.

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
	var dressing: Node = level.get_node_or_null("ZoneBDressing")
	_assert.check(dressing != null, "zona B: el nivel trae el nodo ZoneBDressing")
	if dressing:
		_assert.check(_count_class(dressing, "MeshInstance3D") >= 60,
			"zona B: densidad de vestido >= 60 piezas visuales")
		# Regla «nada traspasa nada» (Sr. Stone, 2026-12-21 22:58):
		# sustituye la antigua «cero cuerpos» — las unidades CRAC
		# que sobresalen al espacio SÍ llevan cuerpo.
		_assert.check(_count_class(dressing, "StaticBody3D") >= 2,
			"zona B: las unidades CRAC del vestido llevan cuerpo (nada traspasa nada)")
		_assert.check(dressing.get_node_or_null("PlacaPasilloFrioB") != null,
			"zona B: la placa del pasillo frío está ante los racks")

	# --- 5: sonido por zonas -----------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(-20, 0, -23.5)), "B",
		"zona B: la sala sigue sonando como zona B")

	# --- 6 y 7: caminatas ---------------------------------------------
	_body = _make_body()
	_body.global_position = Vector3(-20, 0.95, -17.2)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(-20, 0.95, -23.0), 400),
		"zona B: el cuerpo entra de la columnata al frente del NodeB")
	var rest := await _push(Vector3(-20, 0.95, -22.5), Vector3(-1, 0, 0), 90)
	_assert.check(rest.x > -28.4,
		"zona B: el muro oeste detiene al cuerpo en su cara (x > -28.4)")

	_assert.finish()
