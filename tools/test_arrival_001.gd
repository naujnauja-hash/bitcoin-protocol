extends Node
## PRUEBA DEL TRAMO DE LLEGADA AL BLOQUE 001 — el exterior del
## Banco, el portón del perímetro y el Salón Redondo
## (MAPA-TRAMO-LLEGADA-001-2026-12-20.md).
##
## Verifica, sobre la escena propia del tramo
## (scenes/levels/arrival_001.tscn):
##   1. la escena carga con su guion y su conexión declarada al
##      Bloque 001 (NEXT_SCENE = level_01, que existe);
##   2. el spawn del jugador es el inicio de la calle (0, 0.95, 64);
##   3. el punto de MISS BUNNY está en la entrada de todo, con su
##      telón construido, y su CUERPO en persona sobre el
##      marcador (REGLA-BUNNY-ANTES-DEL-KILLER-2026-12-21: ella
##      abre el juego ahí, antes de todo);
##   4. el portón trae su rótulo y sus verjas cerradas al inicio;
##   5. el Salón Redondo: el globo en el centro exacto y los SEIS
##      colosos del anillo mirando al globo;
##   6. la puerta del Banco trae su placa CENTRAL BANK;
##   7. no hay killer, ni computadoras, ni drones: ningún guion de
##      IA/computación en toda la escena;
##   8. los charcos del camino existen (el agua en el tránsito);
##   9. la navmesh conecta el spawn con el vestíbulo de la puerta;
##  10. un cuerpo de prueba CAMINA el tramo entero: calle, plaza,
##      verjas que se abren, explanada, Salón rodeando el globo,
##      puerta que se abre y umbral final (advance_requested).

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


func _wait_open(level: Node, prop: String, max_frames: int) -> bool:
	for i in max_frames:
		if float(level.get(prop)) > 0.95:
			return true
		await get_tree().physics_frame
	return float(level.get(prop)) > 0.95


func _find_label(n: Node, text: String) -> bool:
	if n is Label3D and (n as Label3D).text == text:
		return true
	for c in n.get_children():
		if _find_label(c, text):
			return true
	return false


func _count_meshes(n: Node) -> int:
	var c := 1 if n is MeshInstance3D else 0
	for child in n.get_children():
		c += _count_meshes(child)
	return c


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	var packed: PackedScene = load("res://scenes/levels/arrival_001.tscn")
	_assert.check(packed != null, "llegada: la escena del tramo carga")
	var level: Node = packed.instantiate()
	add_child(level)
	# Las pruebas no cambian de escena al cruzar el umbral.
	level.set("debug_hold_scene", true)
	await get_tree().physics_frame
	await get_tree().physics_frame

	# --- 1: guion y conexión --------------------------------------
	var root3d := level as Node3D
	_assert.check(root3d != null and root3d.get_script() != null
		and (root3d.get_script() as Script).resource_path
			== "res://scripts/levels/arrival_001.gd",
		"llegada: la raíz trae el guion del tramo")
	var consts: Dictionary = load(
		"res://scripts/levels/arrival_001.gd").get_script_constant_map()
	_assert.check(str(consts.get("NEXT_SCENE", ""))
			== "res://scenes/levels/level_01.tscn"
		and ResourceLoader.exists("res://scenes/levels/level_01.tscn"),
		"llegada: la puerta conecta con el Bloque 001 (NEXT_SCENE)")

	# --- 2: spawn ---------------------------------------------------
	var player: Node3D = level.get_node("Player")
	_assert.check(player.global_position.is_equal_approx(Vector3(0, 0.95, 64)),
		"llegada: spawn del jugador al inicio de la calle (0, 0.95, 64)")

	# --- 3: Miss Bunny en la entrada de todo -------------------------
	var bunny: Node = level.get_node_or_null("MissBunnyPost/MissBunnyEntrada")
	_assert.check(bunny != null
		and (bunny as Node3D).global_position.is_equal_approx(
			Vector3(-8.5, 0.5, 57.6)),
		"llegada: el punto de Miss Bunny está en la entrada de todo")
	_assert.check(level.get_node_or_null("MissBunnyPost/TelonMissBunny") != null,
		"llegada: el telón de su puesto está construido")
	# Su cuerpo en el puesto: el mismo sistema de su recepción
	# del 001 (MissBunny + su visual), sin locomoción.
	var bunny_body := level.get_node_or_null("MissBunny") as MissBunny
	_assert.check(bunny_body != null,
		"llegada: Miss Bunny está EN PERSONA en la entrada de todo")
	if bunny_body:
		_assert.check(bunny_body.global_position.is_equal_approx(
				Vector3(-8.5, 0.5, 57.6)),
			"llegada: su cuerpo queda sobre su marcador MissBunnyEntrada")
		var skel := bunny_body.find_child("Skeleton3D", true, false) as Skeleton3D
		_assert.check(skel != null and skel.get_bone_count() == 53,
			"llegada: su cuerpo trae el esqueleto base único (53 huesos)")
		_assert.check(bunny_body.find_child("TelonIzquierdo", true, false) != null
			and bunny_body.find_child("TelonDerecho", true, false) != null,
			"llegada: trae su telón propio, como en la recepción del 001")
		_assert.check(bunny_body.facing_dir().dot(Vector3(0, 0, 1)) > 0.9,
			"llegada: su frente (la máscara) mira hacia la calle, al jugador que llega")
		_assert.check(level.get_node_or_null("MissBunnyLine") != null,
			"llegada: el rótulo de sus líneas está sobre su puesto")

	# --- 4: el portón -------------------------------------------------
	_assert.check(level.get_node_or_null("Porton/GateLeafL") != null
		and level.get_node_or_null("Porton/GateLeafR") != null,
		"llegada: las dos verjas del portón existen")
	_assert.check(float(level.get("gate_open_amount")) == 0.0,
		"llegada: las verjas empiezan cerradas")
	_assert.check(_find_label(level.get_node("Porton"), "NEW WORLD ORDER"),
		"llegada: el rótulo de la Autoridad está sobre el portón")
	_assert.check(_find_label(level.get_node("Porton"), "CBDC"),
		"llegada: las banderas CBDC están en los pilones")

	# --- 5: el Salón Redondo -------------------------------------------
	var globe: Node3D = level.get_node("SalonRedondo/Globe")
	_assert.check(globe.global_position.is_equal_approx(Vector3(0, 4.5, -32)),
		"llegada: el globo está en el centro exacto del Salón")
	_assert.check(_count_meshes(globe) >= 15,
		"llegada: el globo trae esfera, continentes y anillos (%d mallas)"
			% _count_meshes(globe))
	var ring: Node = level.get_node("SalonRedondo/Colosos")
	var colossi := ring.get_children()
	_assert.check_eq(colossi.size(), 6, "llegada: el anillo trae SEIS colosos")
	var all_face := true
	for col in colossi:
		var c3 := col as Node3D
		var fwd := -c3.global_transform.basis.z
		fwd.y = 0.0
		var to_center := Vector3(0, 0, -32) - c3.global_position
		to_center.y = 0.0
		if fwd.normalized().dot(to_center.normalized()) < 0.95:
			all_face = false
	_assert.check(all_face, "llegada: los seis colosos miran al globo")

	# --- 6: la puerta del Banco -----------------------------------------
	_assert.check(_find_label(level.get_node("PuertaBanco"), "CENTRAL BANK"),
		"llegada: la placa CENTRAL BANK está sobre la puerta del Bloque 001")
	_assert.check(float(level.get("door_open_amount")) == 0.0,
		"llegada: la puerta del Banco empieza cerrada")

	# --- 7: sin killer, sin computadoras, sin drones ----------------------
	var clean := true
	for n in level.find_children("*", "", true, false):
		var sc: Script = n.get_script() as Script
		if sc and (sc.resource_path.begins_with("res://scripts/ai/")
				or sc.resource_path.begins_with("res://scripts/computers/")
				or sc.resource_path.begins_with("res://scripts/drones/")):
			clean = false
	_assert.check(clean and level.get_node_or_null("CentralBank") == null,
		"llegada: es un momento — no hay killer ni sistemas de bloque")

	# --- 8: el agua del camino ---------------------------------------------
	_assert.check(level.find_child("Charco1") != null
		and level.find_child("Charco2") != null
		and level.find_child("Charco4") != null,
		"llegada: los charcos están en el camino (calle y explanada)")

	# --- 9: navmesh ----------------------------------------------------------
	var region: NavigationRegion3D = level.get_node("NavigationRegion3D")
	var map := region.get_navigation_map()
	var path := NavigationServer3D.map_get_path(
		map, Vector3(0, 0, 64), Vector3(0, 0, -56), true)
	_assert.check(path.size() >= 3,
		"llegada: la navmesh conecta el spawn con la puerta (puntos=%d)"
			% path.size())
	var length := 0.0
	for i in path.size():
		if i > 0:
			length += path[i - 1].distance_to(path[i])
	_assert.check(length > 100.0 and length < 220.0,
		"llegada: la ruta medida de la navmesh es de %.1f m" % length)

	# --- 10: la caminata completa ---------------------------------------------
	_body = _make_body()
	_body.global_position = Vector3(0, 0.9, 63)
	await get_tree().physics_frame
	_assert.check(await _drive_to(Vector3(0, 0, 40), 500),
		"llegada: el cuerpo cruza la calle deteriorada")
	_assert.check(await _drive_to(Vector3(0, 0, 22), 450),
		"llegada: el cuerpo cruza la plaza de control")
	_assert.check(await _wait_open(level, "gate_open_amount", 300),
		"llegada: las verjas del portón se abren al acercarse")
	_assert.check(await _drive_to(Vector3(0, 0, 4), 400),
		"llegada: el cuerpo cruza el portón y la explanada")
	_assert.check(await _drive_to(Vector3(0, 0, -13), 400),
		"llegada: el cuerpo entra al Salón Redondo")
	_assert.check(await _drive_to(Vector3(11, 0, -15), 350),
		"llegada: el cuerpo entra al anillo del Salón")
	_assert.check(await _drive_to(Vector3(12, 0, -24), 300),
		"llegada: el cuerpo rodea el globo por el este")
	_assert.check(await _drive_to(Vector3(12, 0, -44), 550),
		"llegada: el cuerpo sigue el anillo entre los colosos")
	_assert.check(await _drive_to(Vector3(12, 0, -48.5), 200),
		"llegada: el cuerpo llega a la banda norte del Salón")
	_assert.check(await _drive_to(Vector3(0, 0, -49.5), 350),
		"llegada: el cuerpo llega ante la puerta del Banco")
	_assert.check(await _wait_open(level, "door_open_amount", 300),
		"llegada: la puerta del Banco se abre al acercarse")
	_assert.check(await _drive_to(Vector3(0, 0, -56.5), 300),
		"llegada: el cuerpo cruza la puerta al vestíbulo")
	_assert.check(bool(level.get("advance_requested")),
		"llegada: el umbral final pide el avance al Bloque 001")

	remove_child(level)
	level.free()
	_assert.finish()
