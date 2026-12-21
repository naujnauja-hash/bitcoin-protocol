extends Node
## PRUEBA DE LAS PUERTAS DE ARMARIO — dictado de Sr. Stone
## (2026-12-20): los armarios abren y cierran sus puertas con
## una pequeña animación cuando el jugador entra y sale, como
## en Dead by Daylight.
##
## Verifica:
##   1. el escondite con puertas construye sus dos hojas con
##      bisagra y el ciclo las abre del todo (ángulo medido en
##      frames, con el pico sobre el 90 % del ángulo declarado)
##      y las devuelve a cerradas al final;
##   2. el escondite sin puertas no construye hojas ni anima
##      nada: su ciclo es un no-op;
##   3. en el Bloque 001 real: 22 escondites, 10 con puertas y
##      todos de tipo locker; mesas y zonas oscuras sin puertas;
##   4. el flujo real de entrar/salir en un armario del 001:
##      el estado del jugador se aplica en el mismo frame (la
##      semántica síncrona de siempre), las puertas hacen su
##      ciclo completo al entrar y al salir, y la salida deja
##      al jugador en la exit_position corregida del escondite;
##   5. entrar en una mesa del 001 no dispara animación alguna.

var _assert: TestAssert


func _sample_peak(spot: Node, max_seconds: float) -> float:
	var peak := 0.0
	var t := 0.0
	while t < max_seconds:
		await get_tree().process_frame
		t += get_process_delta_time()
		peak = maxf(peak, float(spot.get("door_open_fraction")))
		if not bool(spot.call("is_door_animating")) and t > 0.25:
			break
	return peak


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Escondite con puertas, aislado --------------------
	var spot := HidingSpot.new()
	spot.spot_type = "locker"
	spot.has_doors = true
	add_child(spot)
	await get_tree().process_frame
	var hinge_l := spot.get_node_or_null("DoorHingeL")
	var hinge_r := spot.get_node_or_null("DoorHingeR")
	_assert.check(hinge_l != null and hinge_r != null,
		"puertas: el armario construye sus dos bisagras")
	_assert.check(hinge_l != null and hinge_l.get_node_or_null("DoorLeaf") != null,
		"puertas: cada bisagra lleva su hoja")
	_assert.check(float(spot.get("door_open_fraction")) == 0.0,
		"puertas: nacen cerradas")
	spot.play_door_cycle()
	_assert.check(bool(spot.call("is_door_animating")),
		"puertas: el ciclo arranca al pedirlo")
	var peak := await _sample_peak(spot, 3.0)
	_assert.check(peak >= 0.95,
		"puertas: el ciclo abre del todo (pico %.2f)" % peak)
	_assert.check(float(spot.call("door_angle_deg")) == 0.0
		and not bool(spot.call("is_door_animating")),
		"puertas: el ciclo termina con las hojas cerradas")
	remove_child(spot)
	spot.free()

	# --- 2. Escondite sin puertas ------------------------------
	var plain := HidingSpot.new()
	plain.spot_type = "desk"
	add_child(plain)
	await get_tree().process_frame
	_assert.check(plain.get_node_or_null("DoorHingeL") == null,
		"puertas: la mesa no construye hojas")
	plain.play_door_cycle()
	_assert.check(not bool(plain.call("is_door_animating"))
		and float(plain.get("door_open_fraction")) == 0.0,
		"puertas: sin puertas, el ciclo es un no-op")
	remove_child(plain)
	plain.free()

	# --- 3. El Bloque 001 real --------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var spots := get_tree().get_nodes_in_group("hiding_spots")
	_assert.check_eq(spots.size(), 22, "puertas 001: 22 escondites")
	var with_doors := 0
	var doors_all_locker := true
	var plain_ok := true
	var locker: Node = null
	var desk: Node = null
	for s in spots:
		if bool(s.get("has_doors")):
			with_doors += 1
			if String(s.get("spot_type")) != "locker":
				doors_all_locker = false
			if locker == null:
				locker = s
		else:
			if s.get_node_or_null("DoorHingeL") != null:
				plain_ok = false
			if desk == null and String(s.get("spot_type")) == "desk":
				desk = s
	_assert.check_eq(with_doors, 10, "puertas 001: 10 escondites con puertas")
	_assert.check(doors_all_locker,
		"puertas 001: todos los de puertas son armarios (locker)")
	_assert.check(plain_ok,
		"puertas 001: mesas y zonas oscuras no tienen hojas")
	_assert.check(locker != null and desk != null,
		"puertas 001: hay armario y mesa para el flujo")

	var player: Node = get_tree().get_first_node_in_group("player")
	_assert.check(player != null, "puertas 001: hay jugador")

	# --- 4. Entrar y salir del armario -------------------------
	player.global_position = locker.global_position + Vector3(0, 0.95, 1.0)
	level.call("_try_interact")
	_assert.check(bool(player.get("is_hiding")),
		"puertas 001: entrar esconde en el mismo frame (semántica intacta)")
	_assert.check(bool(locker.call("is_door_animating")),
		"puertas 001: al entrar, las puertas hacen su ciclo")
	var enter_peak := await _sample_peak(locker, 3.0)
	_assert.check(enter_peak >= 0.95,
		"puertas 001: al entrar, las puertas se abren del todo (pico %.2f)" % enter_peak)
	_assert.check(float(locker.get("door_open_fraction")) == 0.0,
		"puertas 001: tras entrar, las puertas quedan cerradas")
	level.call("_try_interact")
	_assert.check(not bool(player.get("is_hiding")),
		"puertas 001: salir libera en el mismo frame")
	var exit_pos: Vector3 = locker.call("exit_position")
	var pp: Vector3 = player.global_position
	_assert.check(Vector2(pp.x, pp.z).distance_to(Vector2(exit_pos.x, exit_pos.z)) < 0.05,
		"puertas 001: la salida deja al jugador en la exit_position corregida")
	_assert.check(bool(locker.call("is_door_animating")),
		"puertas 001: al salir, las puertas hacen su ciclo")
	var exit_peak := await _sample_peak(locker, 3.0)
	_assert.check(exit_peak >= 0.95
		and float(locker.get("door_open_fraction")) == 0.0,
		"puertas 001: al salir, abren del todo y vuelven a cerrar (pico %.2f)" % exit_peak)

	# --- 5. La mesa no anima nada -------------------------------
	player.global_position = desk.global_position + Vector3(0, 0.95, 1.0)
	level.call("_try_interact")
	_assert.check(bool(player.get("is_hiding")),
		"puertas 001: la mesa sigue escondiendo")
	_assert.check(not bool(desk.call("is_door_animating")),
		"puertas 001: la mesa no dispara animación de puertas")
	level.call("_try_interact")
	_assert.check(not bool(player.get("is_hiding")),
		"puertas 001: salir de la mesa sigue funcionando")

	remove_child(level)
	level.free()
	_assert.finish()
