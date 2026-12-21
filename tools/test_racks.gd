extends Node
## PRUEBA DE LOS RACKS DERRIBABLES — Etapa 2 del Bloque 001
## (T3 de la cola de la guía adoptada; diseño del mapa §4.3).
##
## Verifica, contra las reglas aprobadas:
##   1. las constantes (ruptura ~3 s, aturdimiento 1,5 s, un
##      solo uso) y las 4 posiciones del diseño §4.3 con sus
##      distancias (>20 m entre racks);
##   2. la lógica pura: derribar exige estar cerca; lejos no
##      cae; el segundo intento no hace nada; la caída hace
##      ruido (señal) y aturde SOLO si el Banco está pegado;
##   3. el Banco real: apply_stun lo detiene (no se mueve ni
##      percibe mientras dura) y apply_obstacle_hold lo
##      retiene rompiendo;
##   4. la ruptura: con el Banco pegado al rack caído, a los
##      3 s el rack queda roto y el paso libre; lejos, el
##      avance no suma;
##   5. el nivel real: el 001 coloca los 6 racks (los 4 del
##      diseño + R5/R6 del mínimo M4 del estudio de cobertura),
##      el jugador derriba R1 con [E] por el ciclo del nivel
##      (ruido + telemetría) y el 002 no tiene racks.

var _assert: TestAssert
var _noise_count := 0


func _count_noise(_pos: Vector3, _intensity: float) -> void:
	_noise_count += 1


class FakeBank:
	extends Node3D
	var stuns: Array[float] = []
	var holds: Array[float] = []

	func apply_stun(seconds: float) -> void:
		stuns.append(seconds)

	func apply_obstacle_hold(seconds: float) -> void:
		holds.append(seconds)


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Constantes y posiciones aprobadas -------------------
	_assert.check(is_equal_approx(ChaseRack.BREAK_TIME, 3.0),
		"racks: el Banco pierde ~3 s rompiendo el rack")
	_assert.check(is_equal_approx(ChaseRack.STUN_TIME, 1.5),
		"racks: aturdimiento de 1,5 s si está pegado")
	_assert.check(ChaseRack.RACKS_001.size() == 6,
		"racks: el Bloque 001 tiene 6 racks (§4.3 + R5/R6 del mínimo M4)")
	var spacing_ok := true
	for i in ChaseRack.RACKS_001.size():
		for j in range(i + 1, ChaseRack.RACKS_001.size()):
			var a: Vector3 = ChaseRack.RACKS_001[i]["center"]
			var b: Vector3 = ChaseRack.RACKS_001[j]["center"]
			if a.distance_to(b) <= 20.0:
				spacing_ok = false
	_assert.check(spacing_ok,
		"racks: >20 m entre cada par de racks (§4.3)")

	# --- 2. Lógica pura del derribo ------------------------------
	var rack := ChaseRack.new()
	rack.rack_id = "RX"
	add_child(rack)
	rack.global_position = Vector3.ZERO
	var bank_far := FakeBank.new()
	add_child(bank_far)
	bank_far.global_position = Vector3(30, 0, 0)
	_noise_count = 0
	rack.made_noise.connect(_count_noise)
	_assert.check(not rack.can_use(Vector3(9, 0, 0)),
		"racks: lejos no se puede usar")
	_assert.check(not rack.try_drop(Vector3(9, 0, 0), bank_far),
		"racks: derribar desde lejos no hace nada")
	_assert.check(rack.state == ChaseRack.RackState.STANDING,
		"racks: sigue de pie tras el intento lejano")
	_assert.check(rack.can_use(Vector3(1, 0, 0)),
		"racks: cerca sí se puede usar")
	_assert.check(rack.try_drop(Vector3(1, 0, 0), bank_far),
		"racks: derribar cerca funciona")
	_assert.check(rack.state == ChaseRack.RackState.FALLEN,
		"racks: el rack queda caído")
	_assert.check(_noise_count == 1,
		"racks: la caída hace ruido (una señal de evento)")
	_assert.check(bank_far.stuns.is_empty(),
		"racks: Banco lejos NO se aturde")
	_assert.check(not rack.try_drop(Vector3(1, 0, 0), bank_far),
		"racks: un solo uso — el segundo derribo no hace nada")
	_assert.check(_noise_count == 1,
		"racks: el segundo intento no repite el ruido")

	# Aturdimiento con el Banco pegado.
	var rack2 := ChaseRack.new()
	rack2.rack_id = "RY"
	add_child(rack2)
	rack2.global_position = Vector3(50, 0, 0)
	var bank_close := FakeBank.new()
	add_child(bank_close)
	bank_close.global_position = Vector3(51.5, 0, 0)
	_assert.check(rack2.try_drop(Vector3(50.5, 0, 0), bank_close),
		"racks: segundo rack derribado")
	_assert.check(bank_close.stuns.size() == 1
		and is_equal_approx(bank_close.stuns[0], ChaseRack.STUN_TIME),
		"racks: Banco pegado queda aturdido 1,5 s")

	# --- 4. La ruptura del rack caído ----------------------------
	_assert.check(not rack2.break_tick(3.0, bank_far),
		"racks: Banco lejos no rompe el rack")
	_assert.check(is_equal_approx(rack2.break_progress, 0.0),
		"racks: sin Banco pegado el avance no suma")
	_assert.check(not rack2.break_tick(2.9, bank_close),
		"racks: 2,9 s rompiendo no bastan")
	_assert.check(bank_close.holds.size() > 0,
		"racks: mientras rompe, el Banco queda retenido")
	_assert.check(rack2.break_tick(0.2, bank_close),
		"racks: a los ~3 s el rack queda roto")
	_assert.check(rack2.state == ChaseRack.RackState.BROKEN,
		"racks: estado final BROKEN (paso libre)")
	remove_child(rack)
	rack.free()
	remove_child(rack2)
	rack2.free()
	remove_child(bank_far)
	bank_far.free()
	remove_child(bank_close)
	bank_close.free()

	# --- 3. El Banco real: aturdimiento y retención --------------
	var ps: PackedScene = load("res://scenes/enemies/central_bank.tscn")
	var real_bank: Node3D = ps.instantiate()
	add_child(real_bank)
	real_bank.global_position = Vector3(0, 0, 0)
	await get_tree().physics_frame
	await get_tree().physics_frame
	_assert.check(real_bank.has_method("apply_stun"),
		"racks: el Banco real tiene apply_stun")
	real_bank.apply_stun(1.5)
	_assert.check(bool(real_bank.call("is_stunned")),
		"racks: el Banco real queda aturdido")
	var pos_before := real_bank.global_position
	for i in 10:
		await get_tree().physics_frame
	_assert.check(real_bank.global_position.distance_to(pos_before) < 0.05,
		"racks: aturdido, el Banco no se mueve")
	real_bank.apply_obstacle_hold(0.5)
	_assert.check(bool(real_bank.call("is_held")),
		"racks: el Banco real queda retenido rompiendo")
	remove_child(real_bank)
	real_bank.free()
	await get_tree().process_frame

	# --- 5. El nivel real -----------------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var racks := get_tree().get_nodes_in_group("chase_racks")
	_assert.check(racks.size() == 6,
		"racks 001: 6 racks en el nivel (hay %d)" % racks.size())
	var positions_ok := racks.size() == 6
	for i in racks.size():
		var want: Dictionary = ChaseRack.RACKS_001[i]
		var got := racks[i] as ChaseRack
		if got.rack_id != String(want["id"]) \
				or got.global_position.distance_to(want["center"]) > 0.01:
			positions_ok = false
	_assert.check(positions_ok,
		"racks 001: posiciones e ids = diseño §4.3 + mínimo M4")
	var r1: ChaseRack = null
	for r in racks:
		if (r as ChaseRack).rack_id == "R1":
			r1 = r
	_assert.check(r1 != null, "racks 001: existe R1")
	var player: Node3D = get_tree().get_first_node_in_group("player")
	_assert.check(player != null, "racks 001: hay jugador")
	player.global_position = r1.global_position + Vector3(1.0, 0, 0)
	await get_tree().physics_frame
	(level as BaseLevel).call("_try_interact")
	_assert.check(r1.state == ChaseRack.RackState.FALLEN,
		"racks 001: [E] junto a R1 lo derriba por el ciclo del nivel")
	_assert.check(Telemetry.count("rack_drop") >= 1,
		"racks 001: la telemetría cuenta el derribo")
	remove_child(level)
	level.free()
	await get_tree().process_frame

	# --- Solo del 001 ----------------------------------------------
	var packed2: PackedScene = load("res://scenes/levels/level_02.tscn")
	var level2: Node = packed2.instantiate()
	add_child(level2)
	await get_tree().physics_frame
	_assert.check(get_tree().get_nodes_in_group("chase_racks").size() == 0,
		"racks: el Bloque 002 no tiene racks derribables")
	remove_child(level2)
	level2.free()
	_assert.finish()
