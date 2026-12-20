extends Node
## PRUEBA DE LA SEÑAL DE PROXIMIDAD — Etapa 2 del Bloque 001
## (T4 de la guía adoptada; «NUESTROS NÚMEROS» #21 y #22;
## diseño de sonido §1, diseño de HUD §2.6).
##
## Verifica, contra las reglas aprobadas:
##   1. la geometría de anillos: estándar 32/16/8, reducida
##      24/12/6, sigilo 0 (sin anillo) y Scout solo interior
##      débil a 12 m;
##   2. la lógica pura: gana el anillo más fuerte, la distancia
##      guardada es la del emisor que lo alimenta, y el anillo
##      es IDÉNTICO venga el emisor de donde venga (distancia
##      sin dirección: +X, −X y −Z dan lo mismo);
##   3. ring_changed se emite solo al cambiar de anillo;
##   4. en el Bloque 001 real: el Banco a 5 m da el anillo
##      interior y su lectura en el HUD; lejos, ningún anillo
##      y ninguna lectura; un Scout a 10 m alimenta el interior
##      y, desactivado, deja de emitir.

var _assert: TestAssert

const ScoutScript := preload("res://scripts/drones/scout_drone.gd")


## Scout de apoyo de la suite (mismo patrón que test_run): el
## 001 ya no despliega drones (decisión de Sr. Stone,
## 2026-12-20), así que el emisor Scout de la sección 4 lo
## construye la propia prueba.
func _make_scout_fixture(parent_level: Node) -> Node3D:
	var drone := ScoutScript.new() as CharacterBody3D
	drone.name = "FixtureScout"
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
	return drone


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	const R := ProximitySignal.Ring
	const G := ProximitySignal.Regime

	# --- 1. Geometría aprobada ----------------------------------
	_assert.check(is_equal_approx(Perception.RING_OUTER, 32.0)
		and is_equal_approx(Perception.RING_MID, 16.0)
		and is_equal_approx(Perception.RING_INNER, 8.0),
		"proximidad: anillos estándar 32/16/8 (NN #21)")
	_assert.check(is_equal_approx(ProximitySignal.REDUCED_OUTER, 24.0)
		and is_equal_approx(ProximitySignal.REDUCED_MID, 12.0)
		and is_equal_approx(ProximitySignal.REDUCED_INNER, 6.0),
		"proximidad: anillos de la clase reducida 24/12/6 (NN #22)")
	_assert.check(is_equal_approx(ProximitySignal.SCOUT_RING, 12.0),
		"proximidad: el Scout solo presagia a 12 m")

	# --- 2. ring_for por régimen ---------------------------------
	_assert.check(ProximitySignal.ring_for(32.1, G.STANDARD) == R.NONE,
		"proximidad: a 32,1 m estándar no hay señal")
	_assert.check(ProximitySignal.ring_for(32.0, G.STANDARD) == R.OUTER,
		"proximidad: a 32 m entra el anillo exterior")
	_assert.check(ProximitySignal.ring_for(16.1, G.STANDARD) == R.OUTER,
		"proximidad: a 16,1 m sigue el exterior")
	_assert.check(ProximitySignal.ring_for(16.0, G.STANDARD) == R.MID,
		"proximidad: a 16 m entra el pulso de red")
	_assert.check(ProximitySignal.ring_for(8.1, G.STANDARD) == R.MID,
		"proximidad: a 8,1 m sigue el pulso")
	_assert.check(ProximitySignal.ring_for(8.0, G.STANDARD) == R.INNER,
		"proximidad: a 8 m entra la interferencia fuerte")
	_assert.check(ProximitySignal.ring_for(24.1, G.REDUCED) == R.NONE,
		"proximidad: reducida a 24,1 m no emite")
	_assert.check(ProximitySignal.ring_for(24.0, G.REDUCED) == R.OUTER,
		"proximidad: reducida a 24 m, exterior")
	_assert.check(ProximitySignal.ring_for(12.0, G.REDUCED) == R.MID,
		"proximidad: reducida a 12 m, medio")
	_assert.check(ProximitySignal.ring_for(6.0, G.REDUCED) == R.INNER,
		"proximidad: reducida a 6 m, interior")
	_assert.check(ProximitySignal.ring_for(0.0, G.STEALTH) == R.NONE,
		"proximidad: sigilo a 0 m no emite anillo (NN #22)")
	_assert.check(ProximitySignal.ring_for(20.0, G.SCOUT) == R.NONE,
		"proximidad: Scout a 20 m no presagia")
	_assert.check(ProximitySignal.ring_for(12.1, G.SCOUT) == R.NONE,
		"proximidad: Scout a 12,1 m no presagia")
	_assert.check(ProximitySignal.ring_for(12.0, G.SCOUT) == R.INNER,
		"proximidad: Scout a 12 m da su anillo interior débil")

	# --- 3. update: el más fuerte gana; sin dirección ------------
	var sig := ProximitySignal.new()
	var changes: Array = []
	sig.ring_changed.connect(func(nr: int, _d: float) -> void:
		changes.append(nr))
	var origin := Vector3.ZERO
	_assert.check(sig.update(origin, [
		{"pos": Vector3(20, 0, 0), "regime": G.STANDARD},
		{"pos": Vector3(10, 0, 0), "regime": G.SCOUT}]) == R.INNER,
		"proximidad: el Scout a 10 m gana al Banco a 20 m")
	_assert.check(is_equal_approx(sig.nearest_distance, 10.0),
		"proximidad: la distancia es la del emisor que alimenta")
	_assert.check(sig.update(origin, [
		{"pos": Vector3(-20, 0, 0), "regime": G.STANDARD}]) == R.OUTER,
		"proximidad: desde −X el anillo es el mismo (sin dirección)")
	_assert.check(sig.update(origin, [
		{"pos": Vector3(0, 0, -20), "regime": G.STANDARD}]) == R.OUTER,
		"proximidad: desde −Z el anillo es el mismo (sin dirección)")
	_assert.check(changes.size() == 2,
		"proximidad: ring_changed solo al cambiar de anillo")
	_assert.check(sig.update(origin, []) == R.NONE,
		"proximidad: sin emisores no hay señal")
	_assert.check(changes.size() == 3,
		"proximidad: salir del anillo también se anuncia")
	_assert.check(ProximitySignal.ring_label(R.OUTER) == "INTERFERENCIA LEVE"
		and ProximitySignal.ring_label(R.MID) == "PULSO DE RED"
		and ProximitySignal.ring_label(R.INNER) == "INTERFERENCIA FUERTE"
		and ProximitySignal.ring_label(R.NONE) == "",
		"proximidad: lecturas de anillo del HUD §2.6")

	# --- 4. El Bloque 001 real ------------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	_assert.check(level.get("_proximity") != null,
		"proximidad 001: el nivel tiene el sistema")
	var player: Node3D = get_tree().get_first_node_in_group("player")
	var bank: Node3D = get_tree().get_first_node_in_group("central_bank")
	_assert.check(player != null and bank != null,
		"proximidad 001: hay jugador y Banco")
	var hud_label := level.get_node_or_null("HUD/ProximityLabel") as Label
	_assert.check(hud_label != null,
		"proximidad 001: el HUD tiene su etiqueta de señal")
	# Lejos de todo emisor: ningún anillo, ninguna lectura.
	bank.global_position = player.global_position + Vector3(120, 0, 0)
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		(d as Node3D).global_position = player.global_position \
			+ Vector3(-120, 0, 0)
	level.call("_update_status")
	_assert.check(int(level.get("_proximity_ring")) == R.NONE,
		"proximidad 001: lejos del Banco no hay anillo")
	_assert.check(hud_label.text == "",
		"proximidad 001: fuera del anillo el HUD no deja rastro")
	# El Banco a 5 m: anillo interior, con su lectura.
	bank.global_position = player.global_position + Vector3(5, 0, 0)
	level.call("_update_status")
	_assert.check(int(level.get("_proximity_ring")) == R.INNER,
		"proximidad 001: el Banco a 5 m da el anillo interior")
	_assert.check(hud_label.text.contains("INTERFERENCIA FUERTE"),
		"proximidad 001: el HUD lee la interferencia fuerte")
	# El Banco se va; un Scout a 10 m sostiene el interior…
	bank.global_position = player.global_position + Vector3(120, 0, 0)
	var scout: Node3D = null
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		var sc := (d as Node).get_script() as Script
		if sc and sc.resource_path.ends_with("scout_drone.gd"):
			scout = d
			break
	if scout == null:
		# El 001 ya no despliega drones (decisión de Sr. Stone,
		# 2026-12-20): el Scout emisor lo construye la prueba.
		scout = _make_scout_fixture(level)
	_assert.check(scout != null, "proximidad 001: la prueba tiene su Scout de apoyo")
	scout.global_position = player.global_position + Vector3(0, 0, 10)
	level.call("_update_status")
	_assert.check(int(level.get("_proximity_ring")) == R.INNER,
		"proximidad 001: el Scout a 10 m alimenta el interior")
	# …y desactivado deja de emitir.
	scout.set("disabled", true)
	level.call("_update_status")
	_assert.check(int(level.get("_proximity_ring")) == R.NONE,
		"proximidad 001: el Scout desactivado no emite")
	remove_child(level)
	level.free()
	_assert.finish()
