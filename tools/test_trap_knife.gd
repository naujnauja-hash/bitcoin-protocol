extends Node
## PRUEBA DEL CUCHILLO DE LAS TRAMPAS — DECISIÓN de Sr. Stone
## (2026-12-20 19:50 AST, DECISION-CUCHILLO-TRAMPAS-2026-12-20).
##
## Verifica, contra la regla dictada:
##   1. la tabla de los 4 puntos: uno por zona de la coraza y
##      cada uno dentro del rectángulo de su zona (diseño §3.3),
##      y las constantes del gesto (recogida 1,3 m, señal <8 m);
##   2. la integración en el nivel real: pisar la bolsa n.º 1
##      hace aparecer el cuchillo; recogerlo y cortar por la
##      vía del sistema cierra el ciclo y lo retira del mundo;
##   3. el MÁS LEJANO POR RUTA en los dos extremos del mapa,
##      sin ambigüedad: atrapado junto a L aparece en K, y
##      atrapado junto a K aparece en L (medido sobre el
##      navmesh real: desde L, K queda a ~99 m de ruta y el
##      siguiente punto a ~69 m; desde K, L a ~96 m);
##   4. la telemetría knife_spawn con el punto elegido y las 4
##      distancias, knife_pickup y knife_cut;
##   5. una segunda trampa con el cuchillo fuera NO lo mueve
##      ni lo duplica;
##   6. la recogida: de lejos no, a corta distancia sí;
##   7. sin cuchillo no se corta ni en los 3,5 s enteros; con
##      cuchillo sí, en los tiempos aprobados (3,5 solo /
##      1,5 con compañero).

var _assert: TestAssert


func _last_event(event_type: String) -> Dictionary:
	var found: Dictionary = {}
	for ev in Telemetry.events():
		if String(ev.get("type", "")) == event_type:
			found = ev
	return found


func _make_trap(at: Vector3) -> CoinBagTrap:
	var trap := CoinBagTrap.new()
	trap.position = at
	add_child(trap)
	return trap


func _make_body(at: Vector3) -> Node3D:
	var body := Node3D.new()
	body.position = at
	add_child(body)
	return body


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. La tabla de los 4 puntos y las constantes ---------
	_assert.check(TrapKnifeSystem.SPAWN_POINTS_001.size() == 4,
		"cuchillo: la tabla tiene 4 puntos")
	_assert.check(is_equal_approx(TrapKnifeSystem.PICKUP_RANGE, 1.3),
		"cuchillo: recogida deliberada a 1,3 m")
	_assert.check(is_equal_approx(TrapKnifeSystem.GLINT_RANGE, 8.0),
		"cuchillo: la señal solo existe a menos de 8 m")
	# Rectángulos de la coraza (diseño §3.3): J banda norte
	# (z −48..−28,5), K banda este (x 28,5..52), L banda oeste
	# (x −52..−28,5), H banda sur oeste/centro (x −52..6,
	# z 16,5..48). Cada punto dentro de SU zona.
	var rects := {
		"H": Rect2(-52, 16.5, 58, 31.5),
		"J": Rect2(-52, -48, 104, 19.5),
		"K": Rect2(28.5, -22.5, 23.5, 45),
		"L": Rect2(-52, -22.5, 23.5, 45),
	}
	var zones_ok := true
	for data in TrapKnifeSystem.SPAWN_POINTS_001:
		var id := String(data["id"])
		var pos: Vector3 = data["pos"]
		if not rects[id].has_point(Vector2(pos.x, pos.z)):
			zones_ok = false
	_assert.check(zones_ok,
		"cuchillo: cada punto cae dentro del rectángulo de su zona")

	# --- El nivel real y su sistema ----------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	for i in 6:
		await get_tree().physics_frame
	var map: RID = (level as Node3D).get_world_3d() \
		.get_navigation_map()
	NavigationServer3D.map_force_update(map)
	await get_tree().physics_frame

	var system := get_tree().get_first_node_in_group(
		"trap_knife_system") as TrapKnifeSystem
	_assert.check(system != null,
		"cuchillo: el Bloque 001 trae el sistema integrado")
	_assert.check(not system.is_in_world() and not system.is_held(),
		"cuchillo: al empezar no hay cuchillo en el mundo")
	var player: Node3D = get_tree().get_first_node_in_group("player")
	_assert.check(player != null, "cuchillo: hay jugador")

	# --- 2. Integración: pisar la bolsa n.º 1 ------------------
	var bags := get_tree().get_nodes_in_group("coin_bag_traps")
	var bag1 := bags[0] as CoinBagTrap
	var spawns0 := Telemetry.count("knife_spawn")
	player.global_position = bag1.global_position
	_assert.check(bag1.attach_to(player),
		"cuchillo: la bolsa n.º 1 se ata al pisarla")
	_assert.check(system.is_in_world(),
		"cuchillo: al caer en la trampa, el cuchillo aparece")
	_assert.check(Telemetry.count("knife_spawn") == spawns0 + 1,
		"cuchillo: knife_spawn registrado")
	var spawn_ev := _last_event("knife_spawn")
	_assert.check(String(spawn_ev.get("point", "")) \
			== system.current_point_id(),
		"cuchillo: el punto de la telemetría es el punto del mundo")
	_assert.check((spawn_ev.get("distances", {}) as Dictionary).size() == 4,
		"cuchillo: knife_spawn trae las distancias a los 4 puntos")
	_assert.check(player.global_position.distance_to(
			system.knife_position()) > 20.0,
		"cuchillo: aparece lejos del atrapado, no a su lado")
	# Ir a por él, recogerlo y cortar la bolsa atada: el ciclo
	# entero del dictado, por la vía del sistema.
	player.global_position = system.knife_position()
	_assert.check(system.try_pickup(player),
		"cuchillo: el jugador recoge el cuchillo en su punto")
	_assert.check(system.is_held_by(player),
		"cuchillo: el cuchillo queda en la mano del jugador")
	_assert.check(Telemetry.count("knife_pickup") == 1,
		"cuchillo: knife_pickup registrado")
	_assert.check(not bag1.cut_tick(3.4, false,
			system.is_held_by(player)),
		"cuchillo: ni con el cuchillo bastan 3,4 s")
	_assert.check(bag1.cut_tick(0.1, false,
			system.is_held_by(player)),
		"cuchillo: con el cuchillo, 3,5 s cortan la bolsa")
	_assert.check(not system.is_in_world() and not system.is_held(),
		"cuchillo: tras cortar, el cuchillo se retira del mundo")
	_assert.check(Telemetry.count("knife_cut") == 1,
		"cuchillo: knife_cut registrado")

	# --- 3a. Extremo oeste: atrapado junto a L → aparece en K -
	var pos_l := TrapKnifeSystem.point_position("L")
	var pos_k := TrapKnifeSystem.point_position("K")
	var trap_l := _make_trap(pos_l)
	system.watch_traps([trap_l])
	var body_l := _make_body(pos_l)
	spawns0 = Telemetry.count("knife_spawn")
	_assert.check(trap_l.attach_to(body_l),
		"cuchillo: la trampa junto a L se dispara")
	_assert.check(system.current_point_id() == "K",
		"cuchillo: atrapado junto a L, el cuchillo aparece en K "
		+ "(el más lejano por ruta)")
	_assert.check(Telemetry.count("knife_spawn") == spawns0 + 1,
		"cuchillo: segundo knife_spawn registrado")
	spawn_ev = _last_event("knife_spawn")
	_assert.check(String(spawn_ev.get("point", "")) == "K",
		"cuchillo: la telemetría dice K")
	var dists: Dictionary = spawn_ev.get("distances", {})
	_assert.check(float(dists.get("K", 0.0)) > float(dists.get("H", 0.0))
		and float(dists.get("K", 0.0)) > float(dists.get("J", 0.0))
		and float(dists.get("K", 0.0)) > float(dists.get("L", 0.0)),
		"cuchillo: la distancia a K es la mayor de las 4 rutas")

	# --- 5. La segunda trampa no lo mueve ni lo duplica --------
	var knife_pos_before := system.knife_position()
	var trap_k := _make_trap(pos_k)
	system.watch_traps([trap_k])
	player.global_position = pos_k
	_assert.check(trap_k.attach_to(player),
		"cuchillo: la segunda trampa (junto a K) se dispara")
	_assert.check(system.current_point_id() == "K"
		and system.knife_position() == knife_pos_before,
		"cuchillo: con el cuchillo fuera, la segunda trampa no lo mueve")
	_assert.check(Telemetry.count("knife_spawn") == spawns0 + 1,
		"cuchillo: ni lo duplica (sin segundo knife_spawn)")

	# --- 6. La recogida: de lejos no, de cerca sí --------------
	var far_body := _make_body(pos_k + Vector3(6, 0, 0))
	_assert.check(not system.try_pickup(far_body),
		"cuchillo: a 6 m no se recoge")
	player.global_position = system.knife_position()
	_assert.check(system.try_pickup(player),
		"cuchillo: a corta distancia se recoge")
	# --- 6b. Y el corte del jugador sobre su trampa, con hoja --
	_assert.check(trap_k.cut_tick(3.5, false, true),
		"cuchillo: el jugador corta su bolsa con el cuchillo")
	_assert.check(not system.is_held(),
		"cuchillo: el cuchillo se retira tras ese corte")

	# --- 7. Sin cuchillo no se corta; con compañero, 1,5 s -----
	var core_pos := Vector3(5, 0, -6)
	var trap_core := _make_trap(core_pos)
	system.watch_traps([trap_core])
	var body_core := _make_body(core_pos)
	_assert.check(trap_core.attach_to(body_core),
		"cuchillo: la trampa del núcleo se dispara")
	_assert.check(system.is_in_world(),
		"cuchillo: el cuchillo vuelve a aparecer para esa trampa")
	_assert.check(not trap_core.cut_tick(3.5, false, false),
		"cuchillo: sin el cuchillo no se corta ni en 3,5 s")
	_assert.check(is_equal_approx(trap_core.cut_progress, 0.0),
		"cuchillo: sin el cuchillo el corte no acumula progreso")
	_assert.check(trap_core.state == CoinBagTrap.TrapState.ATTACHED,
		"cuchillo: la bolsa sigue atada sin el cuchillo")
	player.global_position = system.knife_position()
	_assert.check(system.try_pickup(player),
		"cuchillo: el compañero trae el cuchillo")
	_assert.check(not trap_core.cut_tick(1.4, true, true),
		"cuchillo: 1,4 s con compañero no bastan")
	_assert.check(trap_core.cut_tick(0.1, true, true),
		"cuchillo: 1,5 s con compañero cortan la bolsa")
	_assert.check(not system.is_held() and not system.is_in_world(),
		"cuchillo: tras el corte con compañero, el cuchillo se retira")

	# --- 3b. Extremo este: atrapado junto a K → aparece en L ---
	var trap_k2 := _make_trap(pos_k)
	system.watch_traps([trap_k2])
	var body_k := _make_body(pos_k)
	spawns0 = Telemetry.count("knife_spawn")
	_assert.check(trap_k2.attach_to(body_k),
		"cuchillo: la trampa junto a K se dispara")
	_assert.check(system.current_point_id() == "L",
		"cuchillo: atrapado junto a K, el cuchillo aparece en L "
		+ "(el más lejano por ruta)")
	_assert.check(Telemetry.count("knife_spawn") == spawns0 + 1,
		"cuchillo: tercer knife_spawn registrado")
	spawn_ev = _last_event("knife_spawn")
	_assert.check(String(spawn_ev.get("point", "")) == "L",
		"cuchillo: la telemetría dice L")

	remove_child(level)
	level.free()
	_assert.finish()
