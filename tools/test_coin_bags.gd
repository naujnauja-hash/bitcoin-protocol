extends Node
## PRUEBA DE LAS BOLSAS DE MONEDAS — Etapa 2 del Bloque 001
## (THE BANKER, habilidad definitiva aprobada 2026-12-19).
##
## Verifica, contra las cifras aprobadas («NUESTROS NÚMEROS»
## #27–#28 y diseño del mapa §4.8):
##   1. las constantes del sistema (radio 0,9 m, −40 %, corte
##      3,5 s solo / 1,5 s con compañero, tintineo a 3 m);
##   2. la lógica pura de disparo y tintineo por distancia;
##   3. el campo de 8 bolsas colocado en el Bloque 001 en sus
##      posiciones del diseño, y ningún campo en el Bloque 002;
##   4. el ciclo completo sobre el jugador real del 001: pisar →
##      atada (velocidad ×0,6) → corte interrumpido al moverse →
##      corte completo a los 3,5 s → trampa gastada;
##   5. el corte con compañero tarda 1,5 s.
##
## AJUSTE 2026-12-20 (DECISIÓN del cuchillo, Sr. Stone): cortar
## EXIGE la hoja del TrapKnifeSystem. Las llamadas de corte de
## esta prueba pasan ahora has_blade=true (el corte se hace con
## el cuchillo en la mano, como en el juego) y se añade la
## aserción contraria: sin hoja, ni con los 3,5 s enteros se
## corta. Las aserciones de tiempo no cambian ni se debilitan;
## la conducta nueva es la dictada (su prueba propia y completa
## es test_trap_knife).

var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Constantes aprobadas --------------------------------
	_assert.check(is_equal_approx(CoinBagTrap.TRIGGER_RADIUS, 0.9),
		"bolsas: radio de disparo 0,9 m")
	_assert.check(is_equal_approx(CoinBagTrap.SPEED_MULT, 0.6),
		"bolsas: velocidad con bolsa ×0,6 (−40 %)")
	_assert.check(is_equal_approx(CoinBagTrap.CUT_TIME_SOLO, 3.5),
		"bolsas: corte solo 3,5 s")
	_assert.check(is_equal_approx(CoinBagTrap.CUT_TIME_COOP, 1.5),
		"bolsas: corte con compañero 1,5 s")
	_assert.check(is_equal_approx(CoinBagTrap.JINGLE_RADIUS, 3.0),
		"bolsas: tintineo audible a 3 m")
	_assert.check(CoinBagTrap.FIELD_POSITIONS_001.size() == 8,
		"bolsas: el campo del 001 tiene 8 bolsas")

	# --- 2. Lógica pura por distancia ---------------------------
	var probe := CoinBagTrap.new()
	add_child(probe)
	probe.global_position = Vector3.ZERO
	_assert.check(probe.is_triggered_by(Vector3(0.5, 0, 0)),
		"bolsas: pisa dentro del radio (0,5 m)")
	_assert.check(not probe.is_triggered_by(Vector3(2, 0, 0)),
		"bolsas: no pisa fuera del radio (2 m)")
	_assert.check(probe.is_jingle_audible_from(Vector3(2.9, 0, 0)),
		"bolsas: tintineo a 2,9 m")
	_assert.check(not probe.is_jingle_audible_from(Vector3(3.1, 0, 0)),
		"bolsas: sin tintineo a 3,1 m")
	remove_child(probe)
	probe.free()

	# --- 3–5. El campo en el nivel real --------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var bags := get_tree().get_nodes_in_group("coin_bag_traps")
	_assert.check(bags.size() == 8,
		"bolsas 001: 8 trampas en el nivel (hay %d)" % bags.size())
	var positions_ok := bags.size() == 8
	for i in bags.size():
		var want: Vector3 = CoinBagTrap.FIELD_POSITIONS_001[i]
		if (bags[i] as Node3D).global_position.distance_to(want) > 0.01:
			positions_ok = false
	_assert.check(positions_ok,
		"bolsas 001: posiciones del campo = diseño §4.8")

	var player: Node3D = get_tree().get_first_node_in_group("player")
	_assert.check(player != null, "bolsas 001: hay jugador")
	var walk := float(player.get("walk_speed"))

	# Pisar la bolsa n.º 1 (G, la didáctica): se ata y frena.
	var bag1 := bags[0] as CoinBagTrap
	player.global_position = bag1.global_position
	_assert.check(bag1.attach_to(player), "bolsas: la n.º 1 se ata al pisarla")
	_assert.check(bool(player.get("coin_bag_attached")),
		"bolsas: el jugador queda con la bolsa atada")
	_assert.check(is_equal_approx(float(player.call("get_current_speed")),
		walk * CoinBagTrap.SPEED_MULT),
		"bolsas: velocidad del jugador ×0,6 con la bolsa")

	# Sin la hoja no se corta, ni con los 3,5 s enteros
	# (DECISIÓN del cuchillo, 2026-12-20): las manos no cortan
	# la cuerda del Banker y el progreso ni siquiera acumula.
	_assert.check(not bag1.cut_tick(3.5, false, false),
		"bolsas: sin el cuchillo no se corta ni en 3,5 s")
	_assert.check(is_equal_approx(bag1.cut_progress, 0.0),
		"bolsas: sin el cuchillo el corte no acumula progreso")
	_assert.check(bool(player.get("coin_bag_attached")),
		"bolsas: sin el cuchillo la bolsa sigue atada")

	# El corte exige los 3,5 s enteros; interrumpir lo reinicia.
	_assert.check(not bag1.cut_tick(3.4, false, true), "bolsas: 3,4 s no bastan para cortar")
	bag1.interrupt_cut()
	_assert.check(is_equal_approx(bag1.cut_progress, 0.0),
		"bolsas: moverse reinicia el corte")
	_assert.check(bag1.cut_tick(3.5, false, true), "bolsas: 3,5 s quieto cortan la bolsa")
	_assert.check(not bool(player.get("coin_bag_attached")),
		"bolsas: tras cortar, la pierna queda libre")
	_assert.check(bag1.state == CoinBagTrap.TrapState.SPENT,
		"bolsas: la trampa cortada queda gastada")
	_assert.check(not bag1.attach_to(player),
		"bolsas: una trampa gastada no se vuelve a atar")

	# Con compañero, el corte es de 1,5 s (bolsa n.º 2).
	var bag2 := bags[1] as CoinBagTrap
	player.global_position = bag2.global_position
	_assert.check(bag2.attach_to(player), "bolsas: la n.º 2 se ata")
	_assert.check(not bag2.cut_tick(1.4, true, true),
		"bolsas: 1,4 s con compañero no bastan")
	_assert.check(bag2.cut_tick(0.1, true, true),
		"bolsas: 1,5 s con compañero cortan la bolsa")
	remove_child(level)
	level.free()
	await get_tree().process_frame

	# --- El campo es solo del 001 --------------------------------
	var packed2: PackedScene = load("res://scenes/levels/level_02.tscn")
	var level2: Node = packed2.instantiate()
	add_child(level2)
	await get_tree().physics_frame
	_assert.check(get_tree().get_nodes_in_group("coin_bag_traps").size() == 0,
		"bolsas: el Bloque 002 no tiene campo de bolsas")
	remove_child(level2)
	level2.free()
	_assert.finish()
