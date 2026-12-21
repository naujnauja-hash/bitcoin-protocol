extends Node
## PRUEBA DEL VESTIDO DE LA ZONA G — Etapa 5 del Bloque 001.
##
## La Zona G · CENTRAL HALL (el salón central monumental, entre la
## columnata y el muro sur) recibe su vestido con el estándar
## aprobado el 2026-12-20 (el método de las Zonas H, A, B, C, D, E
## y F): techo, columnas y columnata revestidas, red de servicio
## y directorio del muro sur en dos tramos que dejan libre el
## corredor de entrada, suelo con retícula y medallón, cenefas,
## señalética y atmósfera. Esta prueba verifica, sobre el nivel
## 001 integrado:
##   1. el nodo de vestido ZoneGDressing existe en el nivel;
##   2. trae una densidad de piezas acorde al estándar y a la
##      superficie: la prueba de F exigía >= 60 MeshInstance3D
##      para 252 m² de cámara; el hall son 21 x 33 = 693 m², así
##      que la escala proporcional es 60 x 693 / 252 = 165;
##   3. NINGÚN cuerpo físico nuevo: el vestido es solo visual, la
##      disciplina de rutas del estándar §1.4;
##   4. la placa del directorio PlacaDirectorioG está contra el
##      muro sur y la señalética «CENTRAL BANK» preside el hall;
##   5. la zona de sonido del salón sigue siendo la G;
##   6. un cuerpo de prueba cruza el hall de sur a norte (x = 5,
##      al este de la maquinaria de loop) y de este a oeste
##      (z = 0) sin que el vestido lo frene;
##   7. el mismo cuerpo NO atraviesa el muro sur en su tramo
##      sólido (x = -11).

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
	var dressing: Node = level.get_node_or_null("ZoneGDressing")
	_assert.check(dressing != null, "zona G: el nivel trae el nodo ZoneGDressing")
	if dressing:
		_assert.check(_count_class(dressing, "MeshInstance3D") >= 165,
			"zona G: densidad de vestido >= 165 piezas visuales (escala de F: 60 para 252 m², el hall son 693 m²)")
		_assert.check_eq(_count_class(dressing, "StaticBody3D"), 0,
			"zona G: el vestido no añade cuerpos físicos (solo visual)")
		_assert.check(dressing.get_node_or_null("PlacaDirectorioG") != null,
			"zona G: la placa del directorio está contra el muro sur")
		_assert.check(_has_sign(dressing, "CENTRAL BANK"),
			"zona G: la señalética CENTRAL BANK preside el hall")

	# --- 5: sonido por zonas -----------------------------------------
	_assert.check_eq(SM.zone_at(Vector3(0, 0, 0)), "G",
		"zona G: el salón sigue sonando como zona G")

	# --- 6 y 7: caminatas ---------------------------------------------
	_body = _make_body()
	_body.global_position = Vector3(5, 0.95, 15)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(5, 0.95, -15), 700),
		"zona G: el cuerpo cruza el hall de sur a norte sin que el vestido lo frene")
	_body.global_position = Vector3(20, 0.95, 0)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(-20, 0.95, 0), 900),
		"zona G: el cuerpo cruza el hall de este a oeste sin que el vestido lo frene")
	var rest := await _push(Vector3(-11, 0.95, 14), Vector3(0, 0, 1), 90)
	_assert.check(rest.z < 16.2,
		"zona G: el muro sur detiene al cuerpo en su cara (z < 16.2)")

	_assert.finish()
