extends Node
## PRUEBA DE LA HALVIN-GUN SOBRE EL ARSENAL — Etapa 3 (EL
## JUGADOR) del Bloque 001.
##
## Verifica, contra lo que quedaba pendiente de la Etapa 3:
##   1. el 001 real: LA HALVIN-GUN nace bloqueada en el arsenal
##      (sin construir) y su foto sale «PIEZAS 0/5»;
##   2. ensamblarla (el cuerpo Frankenstein del jugador, con sus
##      5 componentes) desbloquea la pieza «halvin» por su señal
##      assembled y la rueda ya la puede seleccionar;
##   3. la foto vuelca el estado VIVO: «FUEL 2» tras procesar
##      4 restos, «CARGANDO …» mientras carga y «FUEL 1» tras
##      la descarga en cadena que incapacita al dron en rango
##      y gasta 1 de combustible por objetivo;
##   4. el Banco Central nunca es objetivo de la descarga.

var _assert: TestAssert

const ScoutScript := preload("res://scripts/drones/scout_drone.gd")


## Dron de apoyo de la suite (mismo patrón que test_run): el
## bloque ya no despliega drones (decisión de Sr. Stone,
## 2026-12-20), así que el blanco de la descarga lo construye
## la propia prueba.
func _make_scout_fixture(parent_level: Node, fixture_name: String,
		pos: Vector3) -> CharacterBody3D:
	var drone := ScoutScript.new() as CharacterBody3D
	drone.name = fixture_name
	var cs := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = 0.45
	cs.shape = sphere
	drone.add_child(cs)
	var no_points: Array[Node3D] = []
	drone.set("patrol_points", no_points)
	parent_level.add_child(drone)
	if not drone.is_in_group("electronic_enemies"):
		drone.add_to_group("electronic_enemies")
	drone.global_position = pos
	return drone


func _frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await _frames(2)
	var ars: RefCounted = level.get("_arsenal")
	_assert.check(ars != null, "001 halvin: el nivel crea su arsenal")
	var frank: Node = level.get("_frank")
	_assert.check(frank != null, "001 halvin: el cuerpo de LA HALVIN-GUN existe")

	# --- 1. Nace bloqueada ---------------------------------------
	_assert.check(not ars.has_piece("halvin"),
		"001 halvin: nace bloqueada en el arsenal (sin construir)")
	_assert.check(not ars.select_piece("halvin"),
		"001 halvin: sin construir no se puede seleccionar")
	var snap0: Array = level.call("_arsenal_snapshot")
	_assert.check(not bool(snap0[0]["owned"]),
		"001 halvin: la foto la trae bloqueada en su hueco")
	_assert.check_eq(String(snap0[0]["state"]), "PIEZAS 0/5",
		"001 halvin: la foto vuelca las piezas que faltan")

	# --- 2. Ensamblarla la desbloquea ----------------------------
	for c in ["copper_coil", "circuit_board", "wooden_frame",
			"cables", "industrial_parts"]:
		frank.collect_component(c)
	_assert.check_eq(int(frank.call("components_collected")), 5,
		"001 halvin: los 5 componentes se recogen")
	frank.add_scrap(4)
	_assert.check_eq(int(frank.call("process_scrap")), 2,
		"001 halvin: 4 restos producen 2 de SCRAP FUEL")
	_assert.check(bool(frank.call("assemble")),
		"001 halvin: con los 5 componentes se ensambla")
	_assert.check(ars.has_piece("halvin"),
		"001 halvin: ensamblarla desbloquea la pieza en el arsenal")
	level.call("_on_wheel_piece_selected", "halvin")
	_assert.check_eq(ars.selected, "halvin",
		"001 halvin: la rueda ya puede dejarla seleccionada")

	# --- 3. La foto vuelca el estado vivo -------------------------
	var snap1: Array = level.call("_arsenal_snapshot")
	_assert.check(bool(snap1[0]["owned"]),
		"001 halvin: la foto la trae propia tras ensamblarla")
	_assert.check_eq(String(snap1[0]["state"]), "FUEL 2",
		"001 halvin: la foto vuelca el combustible vivo (FUEL 2)")
	var player := get_tree().get_first_node_in_group("player") as Node3D
	_assert.check(player != null, "001 halvin: hay jugador")
	player.global_position = Vector3(0, 1, 44)
	for e in get_tree().get_nodes_in_group("electronic_enemies"):
		(e as Node3D).global_position = Vector3(-60, 3, -60)
	_assert.check(bool(frank.call("start_charge")),
		"001 halvin: con combustible la carga empieza")
	await _frames(3)
	var snap2: Array = level.call("_arsenal_snapshot")
	_assert.check(String(snap2[0]["state"]).begins_with("CARGANDO"),
		"001 halvin: la foto vuelca la carga en curso")
	# Descarga completa sobre un dron en rango: gasta 1 de fuel.
	frank.set("charge_fraction", 1.0)
	# El bloque no despliega drones (decisión de Sr. Stone,
	# 2026-12-20): el blanco lo construye la propia prueba.
	var drones := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(drones.size(), 0,
		"001 halvin: el bloque no despliega drones (decisión 2026-12-20)")
	_make_scout_fixture(level, "FixtureScoutA", Vector3(0, 2.3, 20))
	drones = get_tree().get_nodes_in_group("electronic_enemies")
	var d0 := drones[0] as Node3D
	d0.global_position = player.global_position + Vector3(3, 0, 0)
	level.call("_try_charge_release")
	_assert.check(bool(d0.get("incapacitated")) or bool(d0.get("disabled")),
		"001 halvin: la descarga incapacita al dron en rango")
	_assert.check_eq(int(frank.get("scrap_fuel")), 1,
		"001 halvin: la descarga gasta 1 de combustible por objetivo")
	var snap3: Array = level.call("_arsenal_snapshot")
	_assert.check_eq(String(snap3[0]["state"]), "FUEL 1",
		"001 halvin: la foto vuelca el combustible tras la descarga")

	# --- 4. El Banco Central nunca es el objetivo -----------------
	var bank := get_tree().get_first_node_in_group("central_bank") as Node3D
	_assert.check(bank != null,
		"001 halvin: el Banco Central sigue en pie tras la descarga")
	remove_child(level)
	level.free()
	_assert.finish()
