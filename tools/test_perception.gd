extends Node
## Prueba de la ETAPA 2 · SESIÓN 1: el cerebro del Banquero.
## (A) PERCEPCIÓN UNIFICADA (scripts/systems/perception.gd): la
##     matriz de la T1 de la guía — escondido/no × pared/no ×
##     cerca/lejos — más exposición parcial por muestras del cuerpo
##     y los anillos aprobados. Las negativas valen tanto como las
##     positivas: lo que NO se ve es la mitad del sistema.
##     Cada caso se monta, se dejan pasar 2 frames de física (los
##     cambios de geometría/cuerpos tardan un frame en registrarse
##     en el servidor físico) y entonces se comprueba.
## (B) TELEMETRÍA (scripts/systems/telemetry.gd): registro, enganche
##     al Banco real (persecución con duración, captura), informe y
##     guardado.
## (C) EL BANCO REAL DEL 001 con la percepción nueva: patrulla sin
##     saber dónde está el jugador (negativa de conocimiento
##     mágico), oye un EVENTO y va a la posición del evento (no a la
##     del jugador), ve al jugador en su cono y caza, y al perderlo
##     de vista NO aprende su nueva posición.

var _assert: TestAssert
var _stage := 0
var _t := 0.0
var _frames := 0

# Mundo mínimo de la parte A.
var _world: Node3D
var _target: Node3D
var _wall_full: StaticBody3D
var _cases: Array = []
var _case_idx := 0

# Banco suelto de la parte B.
var _bank_b: Node3D

# Nivel real de la parte C.
var _level: Node
var _bank: Node3D
var _player: Node3D
var _noise_pos := Vector3.ZERO
var _hidden_pos := Vector3.ZERO


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	_build_world_a()
	_build_cases_a()


func _physics_process(delta: float) -> void:
	_t += delta
	_frames += 1
	match _stage:
		0:
			# Casos de la parte A: montar → 2 frames → comprobar.
			if _case_idx < _cases.size():
				if _frames == 1:
					_cases[_case_idx]["setup"].call()
				elif _frames >= 3:
					_cases[_case_idx]["test"].call()
					_case_idx += 1
					_frames = 0
			else:
				_stage = 1
				_t = 0.0
		1:
			if _t >= 0.3:
				_test_telemetry_b()
				_stage = 2
				_t = 0.0
		2:
			if _t >= 0.3:
				_load_level_c()
				_stage = 3
				_t = 0.0
		3:
			# El Banco patrulla; el jugador espera lejos y callado.
			if _t >= 2.5:
				_assert.check(int(_bank.get("current_state")) == 0,
					"C1 el Banco patrulla sin cazar: no sabe dónde está el jugador")
				_assert.check(Telemetry.count("chase_start") == 0,
					"C1 telemetría: ninguna persecución registrada")
				_assert.check(Telemetry.count("level_start") == 1,
					"C1 telemetría: el nivel registró su arranque")
				# Ruido señuelo CERCA del Banco, lejos del jugador.
				_noise_pos = _bank.global_position + Vector3(6.0, 0.0, 0.0)
				var sm = _level.get_node_or_null("SoundManager")
				sm.emit_noise("explosion", _noise_pos)
				_stage = 4
				_t = 0.0
		4:
			if _t >= 0.6:
				_assert.check(int(_bank.get("current_state")) == 1,
					"C2 el Banco INVESTIGA el ruido oído")
				var lkp: Vector3 = _bank.get("last_known_position")
				_assert.check(lkp.distance_to(_noise_pos) < 1.5,
					"C2 va a la posición del EVENTO, no a la del jugador")
				_assert.check(lkp.distance_to(_player.global_position) > 20.0,
					"C2 la posición conocida NO es la del jugador (sin magia)")
				_stage = 5
				_t = 0.0
		5:
			# El jugador aparece frente al Banco, sin pared: se
			# busca un punto a 5–9 m en su cono con exposición
			# total verificada por el propio Perception.check.
			if _t >= 0.3:
				var fwd := -_bank.global_transform.basis.z
				fwd.y = 0.0
				fwd = fwd.normalized()
				var eye: Vector3 = _bank.global_position + Vector3.UP * 1.6
				var placed := false
				for dist in [7.0, 5.0, 9.0]:
					for ang in [0.0, 35.0, -35.0]:
						var dir := fwd.rotated(Vector3.UP, deg_to_rad(ang))
						var cand: Vector3 = _bank.global_position + dir * dist
						_player.global_position = Vector3(cand.x, 0.95, cand.z)
						var r := Perception.check(_bank.get_world_3d().direct_space_state, eye, fwd, _player, 18.0, 55.0, [(_bank as CollisionObject3D).get_rid()])
						if float(r.get("exposure", 0.0)) >= 0.99:
							placed = true
							break
					if placed:
						break
				_assert.check(placed, "C3 preparación: punto con exposición total frente al Banco")
				_stage = 6
				_t = 0.0
		6:
			if _t >= 0.8:
				_assert.check(int(_bank.get("current_state")) == 3,
					"C3 el Banco VE al jugador en su cono y CAZA")
				_assert.check(Telemetry.count("chase_start") >= 1,
					"C3 telemetría: la persecución quedó registrada")
				# El jugador desaparece a 60 m: el Banco no puede
				# aprender la nueva posición por ningún canal.
				_hidden_pos = Vector3(0, 0.95, 47)
				_player.global_position = _hidden_pos
				_stage = 7
				_t = 0.0
		7:
			# Espera > lose_sight_time vigente (6,0 s tras el ajuste
			# T5 de 2026-12-20; antes 3,0 s y la espera era 5,0 s):
			# la invariante es que la caza TERMINA al perder el
			# rastro, no el valor concreto de la ventana.
			if _t >= 7.5:
				_assert.check(int(_bank.get("current_state")) != 3,
					"C4 perdida la vista, la persecución TERMINA (pasa a buscar)")
				var lkp2: Vector3 = _bank.get("last_known_position")
				_assert.check(lkp2.distance_to(_hidden_pos) > 20.0,
					"C4 el Banco NO aprendió la nueva posición del jugador")
				_assert.check(Telemetry.count("chase_end") >= 1,
					"C4 telemetría: el fin de persecución quedó registrado con duración")
				_assert.finish()


# --- Parte A: la matriz de visión ---------------------------------------------

func _build_world_a() -> void:
	_world = Node3D.new()
	_world.name = "WorldA"
	add_child(_world)
	var floor_body := StaticBody3D.new()
	var floor_shape := CollisionShape3D.new()
	var floor_box := BoxShape3D.new()
	floor_box.size = Vector3(60, 0.1, 60)
	floor_shape.shape = floor_box
	floor_shape.position = Vector3(0, -0.05, 0)
	floor_body.add_child(floor_shape)
	_world.add_child(floor_body)
	# La pared baja vive en el mundo desde el principio (z=13; no
	# cruza ningún otro caso). La pared completa se monta y se
	# desmonta como parte de los casos A1/A2.
	_make_wall(Vector3(8, 1.35, 0.3), Vector3(0, 0.675, 13.0))
	_wall_full = _make_wall(Vector3(8, 3.0, 0.3), Vector3(0, 1.5, 3.0), false)
	# Objetivo: el cuerpo de prueba (cápsula exacta, origen en los
	# pies, is_crouching propio) — ver tools/test_body.gd.
	_target = CharacterBody3D.new()
	_target.set_script(load("res://tools/test_body.gd"))
	_target.collision_layer = 2
	_target.collision_mask = 0
	var tshape := CollisionShape3D.new()
	var tcapsule := CapsuleShape3D.new()
	tcapsule.radius = 0.35
	tcapsule.height = 1.8
	tshape.shape = tcapsule
	tshape.position = Vector3(0, 0.9, 0)
	_target.add_child(tshape)
	_target.set_physics_process(false)
	_world.add_child(_target)


func _make_wall(size: Vector3, pos: Vector3, add := true) -> StaticBody3D:
	var body := StaticBody3D.new()
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	body.add_child(shape)
	body.position = pos
	if add:
		_world.add_child(body)
	return body


func _sense(eye: Vector3, fwd: Vector3, dist: float, angle: float, concealment: float = 0.0) -> Dictionary:
	return Perception.check(_world.get_world_3d().direct_space_state, eye, fwd, _target, dist, angle, [], concealment)


func _build_cases_a() -> void:
	_cases = [
		{"setup": _setup_a1, "test": _test_a1},
		{"setup": _setup_a2, "test": _test_a2},
		{"setup": _setup_a3, "test": _test_a3},
		{"setup": _setup_a4, "test": _test_a4},
		{"setup": _setup_a5, "test": _test_a5},
		{"setup": _setup_a6, "test": _test_a6},
		{"setup": _setup_a7, "test": _test_a7},
		{"setup": _setup_a8, "test": _test_a8},
	]


# A1: a la vista, cerca, sin pared → visible, exposición total.
func _setup_a1() -> void:
	_target.global_position = Vector3(0, 0, 6)


func _test_a1() -> void:
	var r := _sense(Vector3(0, 1.6, 0), Vector3(0, 0, 1), 18.0, 55.0)
	_assert.check(bool(r["visible"]), "A1 a la vista y cerca: VISIBLE")
	_assert.check(is_equal_approx(float(r["exposure"]), 1.0), "A1 exposición total (3/3 muestras)")


# A2: pared completa entre ambos → NO visible. (NEGATIVA)
func _setup_a2() -> void:
	_world.add_child(_wall_full)


func _test_a2() -> void:
	var r := _sense(Vector3(0, 1.6, 0), Vector3(0, 0, 1), 18.0, 55.0)
	_assert.check(not bool(r["visible"]), "A2 pared completa delante: NO visible")
	_assert.check(is_equal_approx(float(r["exposure"]), 0.0), "A2 exposición cero tras la pared")


# A3: detrás del que mira (fuera del cono) → NO visible. (NEGATIVA)
func _setup_a3() -> void:
	_world.remove_child(_wall_full)
	_target.global_position = Vector3(0, 0, -6)


func _test_a3() -> void:
	var r := _sense(Vector3(0, 1.6, 0), Vector3(0, 0, 1), 18.0, 55.0)
	_assert.check(not bool(r["visible"]), "A3 fuera del cono (detrás): NO visible")


# A4: más allá de la distancia de visión → NO visible. (NEGATIVA)
func _setup_a4() -> void:
	_target.global_position = Vector3(0, 0, 25)


func _test_a4() -> void:
	var r := _sense(Vector3(0, 1.6, 0), Vector3(0, 0, 1), 18.0, 55.0)
	_assert.check(not bool(r["visible"]), "A4 a 25 m con visión de 18: NO visible")


# A5: pared baja (1,35) de pie: solo la cabeza asoma → 1/3.
func _setup_a5() -> void:
	_target.global_position = Vector3(0, 0, 16)


func _test_a5() -> void:
	var r := _sense(Vector3(0, 1.6, 10), Vector3(0, 0, 1), 18.0, 55.0)
	_assert.check(bool(r["visible"]), "A5 tras pared baja, de pie: visible parcial")
	_assert.check(is_equal_approx(float(r["exposure"]), 1.0 / 3.0), "A5 exposición 1/3 (solo la cabeza)")


# A6: la misma pared AGACHADO → NO visible. (NEGATIVA)
func _setup_a6() -> void:
	_target.set("is_crouching", true)


func _test_a6() -> void:
	var r := _sense(Vector3(0, 1.6, 10), Vector3(0, 0, 1), 18.0, 55.0)
	_assert.check(not bool(r["visible"]), "A6 tras pared baja, agachado: NO visible")


# A7: ocultación alta acorta la vista. (NEGATIVA + control)
func _setup_a7() -> void:
	_target.set("is_crouching", false)
	_target.global_position = Vector3(0, 0, 10)


func _test_a7() -> void:
	var r := _sense(Vector3(0, 1.6, 0), Vector3(0, 0, 1), 18.0, 55.0, 0.9)
	_assert.check(not bool(r["visible"]), "A7 ocultación 0,9 a 10 m: NO visible")
	var rb := _sense(Vector3(0, 1.6, 0), Vector3(0, 0, 1), 18.0, 55.0, 0.0)
	_assert.check(bool(rb["visible"]), "A7 sin ocultación a 10 m: visible (control)")


# A8: los anillos aprobados 32/16/8, reducido 24, sigilo 0.
func _setup_a8() -> void:
	pass


func _test_a8() -> void:
	_assert.check_eq(Perception.proximity_band(40.0), -1, "A8 40 m: fuera de todo anillo")
	_assert.check_eq(Perception.proximity_band(30.0), 0, "A8 30 m: anillo exterior (32)")
	_assert.check_eq(Perception.proximity_band(12.0), 1, "A8 12 m: anillo medio (16)")
	_assert.check_eq(Perception.proximity_band(5.0), 2, "A8 5 m: anillo interior (8)")
	_assert.check_eq(Perception.proximity_band(30.0, "reduced"), -1, "A8 clase reducida: 30 m fuera (techo 24)")
	_assert.check_eq(Perception.proximity_band(20.0, "reduced"), 0, "A8 clase reducida: 20 m en el anillo")
	_assert.check_eq(Perception.proximity_band(5.0, "stealth"), -1, "A8 clase sigilo: 0 m, nunca siente")


# --- Parte B: telemetría -------------------------------------------------------

func _test_telemetry_b() -> void:
	Telemetry.reset()
	Telemetry.record("level_start", {"block": 1})
	Telemetry.record("node_done", {"id": "NodeB"})
	Telemetry.record("node_done", {"id": "NodeD"})
	_assert.check_eq(Telemetry.count("level_start"), 1, "B1 la telemetría registra el arranque")
	_assert.check_eq(Telemetry.count("node_done"), 2, "B1 la telemetría cuenta eventos por tipo")
	# El Banco real, suelto: sus estados alimentan el registro.
	var ps: PackedScene = load("res://scenes/enemies/central_bank.tscn")
	_bank_b = ps.instantiate()
	add_child(_bank_b)
	_bank_b.set_physics_process(false)
	Telemetry.attach_bank(_bank_b)
	_bank_b.player_spotted(Vector3(1, 0, 1))
	_assert.check_eq(Telemetry.count("chase_start"), 1, "B2 el Banco al cazar abre persecución en la telemetría")
	_bank_b.player_lost()
	_assert.check_eq(Telemetry.count("chase_end"), 1, "B2 al perder el rastro, la persecución se cierra")
	var st := Telemetry.chase_stats()
	_assert.check_eq(int(st["count"]), 1, "B2 estadísticas: 1 persecución con duración")
	_bank_b.emit_signal("player_caught")
	_assert.check_eq(Telemetry.count("caught"), 1, "B3 la captura queda registrada")
	var rep := Telemetry.report()
	_assert.check(rep.contains("Persecuciones: 1"), "B3 el informe resume la persecución")
	var path := Telemetry.save()
	_assert.check(path != "" and FileAccess.file_exists(path), "B3 el informe se guarda en telemetry_last.json")
	remove_child(_bank_b)
	_bank_b.queue_free()
	_bank_b = null


# --- Parte C: el Banco real del 001 -------------------------------------------

func _load_level_c() -> void:
	# El mundo de la parte A ya no hace falta.
	remove_child(_world)
	_world.queue_free()
	Telemetry.reset()
	var ps: PackedScene = load("res://scenes/levels/level_01.tscn")
	_level = ps.instantiate()
	add_child(_level)
	# El jugador/Banco DEL NIVEL (el objetivo de la parte A también
	# está en el grupo "player" hasta que su mundo se libera).
	for n in get_tree().get_nodes_in_group("central_bank"):
		if _level.is_ancestor_of(n):
			_bank = n
	for n in get_tree().get_nodes_in_group("player"):
		if _level.is_ancestor_of(n):
			_player = n
	# Congelar drones y jugador: la medición es del Banco.
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		(d as Node).set_physics_process(false)
	_player.set_physics_process(false)
	# Lejos y callado: la esquina sur del muelle.
	_player.global_position = Vector3(0, 0.95, 47)
