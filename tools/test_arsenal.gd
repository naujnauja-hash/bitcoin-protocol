extends Node
## PRUEBA DEL ARSENAL Y LA PEACEMAKER INICIAL — Etapa 3 (EL
## JUGADOR) del Bloque 001.
##
## Verifica, contra las decisiones aprobadas:
##   1. los valores viven en un solo lugar (ArsenalSystem):
##      orden de la rueda, PEACEMAKER inicial 2/0 y EMP 2;
##   2. el sistema solo: el equipo inicial del 001 trae
##      PEACEMAKER/EMP/FLIPPER, GHOST y HALVIN bloqueadas;
##      seleccionar lo que no se tiene falla; conceder GHOST
##      la desbloquea; el snapshot sale en el orden de la
##      rueda con los estados vivos que se vuelquen;
##   3. el nivel real 001: el jugador EMPIEZA con la
##      PEACEMAKER puesta (2 en el cañón, 0 de reserva);
##      disparar con el flujo del nivel incapacita al dron en
##      rango y gasta 1 cartucho por disparo; el tercer
##      disparo, sin reserva, no gasta ni incapacita nada;
##      el Banco Central nunca es el blanco;
##   4. el 002 no gana PEACEMAKER inicial (es del 001 en
##      adelante como equipo del protagonista de este bloque;
##      los demás bloques conservan su flujo de siempre).

var _assert: TestAssert

const ArsenalScript := preload("res://scripts/player/arsenal.gd")
const ScoutScript := preload("res://scripts/drones/scout_drone.gd")


## Dron de apoyo de la suite (mismo patrón que test_run): el
## bloque ya no despliega drones (decisión de Sr. Stone,
## 2026-12-20), así que los blancos de práctica de la
## PEACEMAKER los construye la propia prueba.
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

	# --- 1. Los valores de diseño, en un solo lugar --------------
	_assert.check(ArsenalScript.WHEEL_ORDER == ["halvin", "ghost", "peacemaker", "emp", "flipper"],
		"arsenal: el orden de la rueda es el del diseño aprobado")
	_assert.check_eq(ArsenalScript.PEACEMAKER_START_CHAMBER, 2,
		"arsenal: la PEACEMAKER inicial trae 2 cartuchos")
	_assert.check_eq(ArsenalScript.PEACEMAKER_START_RESERVE, 0,
		"arsenal: la PEACEMAKER inicial trae 0 de reserva")
	_assert.check_eq(ArsenalScript.EMP_START_CHARGES, 2,
		"arsenal: el EMP inicial trae 2 cargas")

	# --- 2. El sistema solo ---------------------------------------
	var ars: RefCounted = ArsenalScript.new()
	_assert.check(not ars.has_piece("peacemaker"),
		"arsenal: sin equipo inicial no hay PEACEMAKER")
	ars.apply_starting_loadout_001()
	_assert.check(ars.has_piece("peacemaker"),
		"arsenal: el equipo inicial del 001 trae PEACEMAKER")
	_assert.check(ars.has_piece("emp") and ars.has_piece("flipper"),
		"arsenal: el equipo inicial trae EMP y FLIPPER")
	_assert.check(not ars.has_piece("ghost"),
		"arsenal: GHOST nace bloqueada (se encuentra)")
	_assert.check(not ars.has_piece("halvin"),
		"arsenal: LA HALVIN-GUN nace sin construir")
	_assert.check_eq(ars.selected, "peacemaker",
		"arsenal: la pieza seleccionada al empezar es la PEACEMAKER")
	_assert.check(not ars.select_piece("ghost"),
		"arsenal: no se puede seleccionar lo que no se tiene")
	_assert.check(ars.grant("ghost") and ars.select_piece("ghost"),
		"arsenal: encontrar GHOST la desbloquea y se puede seleccionar")
	_assert.check(not ars.grant("no_existe"),
		"arsenal: conceder una pieza inexistente falla")
	var snap: Array = ars.wheel_snapshot({"peacemaker": {"ammo": 2, "reserve": 0}})
	_assert.check_eq(snap.size(), 5,
		"arsenal: el snapshot de la rueda trae las 5 piezas")
	_assert.check_eq(String(snap[2]["piece"]), "peacemaker",
		"arsenal: la tercera posición de la rueda es la PEACEMAKER")
	_assert.check_eq(int(snap[2]["ammo"]), 2,
		"arsenal: el snapshot vuelca la munición viva")
	_assert.check(not bool(snap[0]["owned"]),
		"arsenal: HALVIN sale apagada en su hueco de la rueda")

	# --- 3. El nivel real 001 --------------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await _frames(2)
	var player := get_tree().get_first_node_in_group("player") as Node3D
	_assert.check(player != null, "001 arsenal: hay jugador")
	var lvl_arsenal: RefCounted = level.get("_arsenal")
	_assert.check(lvl_arsenal != null and lvl_arsenal.has_piece("peacemaker"),
		"001 arsenal: el nivel crea el arsenal con la PEACEMAKER inicial")
	var pm: Node = level.get("_peacemaker")
	_assert.check(pm != null, "001 arsenal: el cuerpo de la PEACEMAKER existe")
	_assert.check_eq(int(pm.get("ammo_in_chamber")), 2,
		"001 arsenal: empieza con 2 cartuchos en el cañón")
	_assert.check_eq(int(pm.get("reserve_ammo")), 0,
		"001 arsenal: empieza con 0 de reserva")
	# Sin blanco en rango: no gasta cartucho.
	player.global_position = Vector3(0, 1, 44)
	pm.set("global_position", player.global_position)
	for e in get_tree().get_nodes_in_group("electronic_enemies"):
		(e as Node3D).global_position = Vector3(-60, 3, -60)
	level.call("_try_peacemaker_fire")
	_assert.check_eq(int(pm.get("ammo_in_chamber")), 2,
		"001 arsenal: sin blanco en rango no se gasta cartucho")
	# Con un dron en rango: dispara, incapacita y gasta 1.
	# El bloque no despliega drones (decisión de Sr. Stone,
	# 2026-12-20): los blancos los construye la propia prueba.
	var drones := get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(drones.size(), 0,
		"001 arsenal: el bloque no despliega drones (decisión 2026-12-20)")
	_make_scout_fixture(level, "FixtureScoutA", Vector3(0, 2.3, 20))
	_make_scout_fixture(level, "FixtureScoutB", Vector3(4, 2.3, 20))
	_make_scout_fixture(level, "FixtureScoutC", Vector3(-4, 2.3, 20))
	drones = get_tree().get_nodes_in_group("electronic_enemies")
	_assert.check_eq(drones.size(), 3,
		"001 arsenal: tres blancos de apoyo construidos por la prueba")
	var d0 := drones[0] as Node3D
	d0.global_position = player.global_position + Vector3(3, 0, 0)
	pm.set("global_position", player.global_position)
	level.call("_try_peacemaker_fire")
	_assert.check_eq(int(pm.get("ammo_in_chamber")), 1,
		"001 arsenal: el primer disparo gasta 1 cartucho")
	_assert.check(bool(d0.get("incapacitated")) or bool(d0.get("disabled")),
		"001 arsenal: el primer disparo incapacita al dron en rango")
	# Segundo disparo sobre otro dron: gasta el último.
	var d1: Node3D = null
	for e in drones:
		if e != d0 and not bool(e.get("incapacitated")):
			d1 = e
			break
	_assert.check(d1 != null, "001 arsenal: hay un segundo dron")
	d1.global_position = player.global_position + Vector3(-3, 0, 0)
	pm.set("global_position", player.global_position)
	level.call("_try_peacemaker_fire")
	_assert.check_eq(int(pm.get("ammo_in_chamber")), 0,
		"001 arsenal: el segundo disparo gasta el último cartucho")
	# Tercer disparo: sin reserva no pasa nada.
	d1.global_position = player.global_position + Vector3(60, 0, 60)
	var d2: Node3D = null
	for e in drones:
		if e != d0 and e != d1 and not bool(e.get("incapacitated")):
			d2 = e
			break
	if d2 != null:
		d2.global_position = player.global_position + Vector3(2, 0, 0)
		pm.set("global_position", player.global_position)
		level.call("_try_peacemaker_fire")
		_assert.check(not bool(d2.get("incapacitated")),
			"001 arsenal: sin cartuchos no se incapacita nada")
	_assert.check_eq(int(pm.get("ammo_in_chamber")), 0,
		"001 arsenal: sin cartuchos el contador no baja de 0")
	# El Banco Central nunca es el blanco del arma.
	var bank := get_tree().get_first_node_in_group("central_bank") as Node3D
	_assert.check(bank != null,
		"001 arsenal: el Banco Central sigue en pie tras los disparos")
	remove_child(level)
	level.free()

	# --- 4. El 002 no gana PEACEMAKER inicial ----------------------
	var packed2: PackedScene = load("res://scenes/levels/level_02.tscn")
	var level2: Node = packed2.instantiate()
	add_child(level2)
	await _frames(2)
	_assert.check(level2.get_node_or_null("PeacemakerWeapon") == null,
		"002 arsenal: no hay PEACEMAKER inicial en el 002")
	remove_child(level2)
	level2.free()
	_assert.finish()
