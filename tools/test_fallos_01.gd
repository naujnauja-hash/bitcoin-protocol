extends Node
## Prueba headless de los fallos jugables reportados por Sr. Stone
## (2026-12-19) — nivel 001, VISIÓN y PAREDES:
## 1) Escondido = no visible: con el jugador dentro de CADA tipo de
##    escondite (armario, mesa, zona oscura), el Banco Central de
##    frente (4 m, línea de vista despejada sobre el mueble) NO lo
##    ve y el dron Scout NO acumula detección. Es el caso exacto
##    reportado: «pasan por el frente y me ven rápido, como si
##    vieran a través».
## 2) Control del mismo caso: el jugador SIN esconder en la misma
##    posición SÍ es visto por ambos (la geometría no tapa nada).
## 3) Oclusión real por pared: jugador sin esconder tras la pared
##    norte, a 4,5 m del Banco y del dron → ninguno detecta; el
##    mismo jugador a este lado de la pared → ambos detectan.
## 4) Pared sólida: el jugador camina contra la pared norte y
##    queda bloqueado (no la atraviesa).
##
## Nota 2026-12-20: el 001 ya no despliega drones (decisión de
## Sr. Stone, DECISION-DRONES-DEL-WATCHER-2026-12-20.md), así
## que el Scout de esta prueba lo construye la propia suite
## como fixture del sistema de visión de los drones — el
## sistema que se verifica (detección con escondite y con
## oclusión) es el mismo; el despliegue del nivel, ya no.

var _assert: TestAssert
var _level: Node
var _player: Node3D
var _bank: Node3D
var _scout: Node3D
var _stage := 0
var _t := 0.0
var _stage_t := 0.0

const ScoutScript := preload("res://scripts/drones/scout_drone.gd")


## Scout de apoyo de la suite: el cuerpo del sistema de
## drones construido por la propia prueba (sin ruta, con la
## física apagada como el resto de enemigos de esta prueba;
## su detección se ejerce con llamadas directas a
## _update_detection, como siempre).
func _make_scout_fixture() -> Node3D:
	var drone := ScoutScript.new() as CharacterBody3D
	drone.name = "FixtureScout"
	var cs := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = 0.45
	cs.shape = sphere
	drone.add_child(cs)
	var no_points: Array[Node3D] = []
	drone.set("patrol_points", no_points)
	_level.add_child(drone)
	if not drone.is_in_group("electronic_enemies"):
		drone.add_to_group("electronic_enemies")
	drone.set_physics_process(false)
	return drone


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_01.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	_bank = get_tree().get_first_node_in_group("central_bank")
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		(d as Node).set_physics_process(false)
		if _scout == null and String(d.name).contains("Scout"):
			_scout = d
	if _scout == null:
		# El nivel ya no despliega el Scout: la prueba lo
		# construye (ver la nota de la cabecera).
		_scout = _make_scout_fixture()
	_bank.set_physics_process(false)
	_player.set_physics_process(false)
	print("TEST FALLOS 001 start scout=", _scout.name if _scout else "?")


func _physics_process(delta: float) -> void:
	_t += delta
	_stage_t += delta
	match _stage:
		0:
			if _t >= 1.0:
				_test_hiding_vision()
				_test_wall_occlusion()
				_begin_wall_drive()
				_stage = 1
				_stage_t = 0.0
		1:
			if _stage_t >= 1.8:
				Input.action_release("move_forward")
				var p := _player.global_position
				print("TEST FALLOS 001 tras caminar contra la pared: ", p)
				_assert.check(p.z < -25.5, "F1 001 el jugador avanzó hacia la pared norte")
				_assert.check(p.z > -27.8, "F1 001 la pared norte BLOQUEA al jugador (no la atraviesa)")
				_assert.check(absf(p.x - 6.0) < 1.0, "F1 001 el jugador no se desvió lateralmente")
				_assert.finish()


func _place_bank_facing_player() -> void:
	var p := _player.global_position
	_bank.global_position = Vector3(p.x, 0.0, p.z + 4.0)
	_bank.look_at(Vector3(p.x, 0.0, p.z), Vector3.UP)


func _place_scout() -> void:
	var p := _player.global_position
	_scout.global_position = Vector3(p.x + 2.5, 2.3, p.z + 2.5)
	_scout.set("detection", 0.0)
	_scout.set("_detect_timer", 0.0)


func _scout_ticks(n: int) -> void:
	for i in n:
		_scout._update_detection(0.25)


func _test_hiding_vision() -> void:
	var spots := get_tree().get_nodes_in_group("hiding_spots")
	for type in ["locker", "desk", "dark_zone"]:
		var spot: Node3D = null
		for s in spots:
			if String(s.get("spot_type")) == type:
				spot = s
				break
		_assert.check(spot != null, "F2 001 existe escondite tipo " + type)
		if spot == null:
			continue
		_player.global_position = spot.global_position + Vector3(0, 0.95, 1.0)
		_level._try_interact()
		_assert.check(bool(_player.get("is_hiding")), "F2 001 jugador escondido en " + type)
		if not bool(_player.get("is_hiding")):
			continue
		var hidden_pos := _player.global_position
		# Enemigos DE FRENTE, a ~4 m, con línea de vista despejada
		# sobre el mueble del escondite: no deben verlo.
		_place_bank_facing_player()
		_assert.check(not _bank._can_see_player(),
			"F2 001 escondido en " + type + ": el Banco NO lo ve ni de frente")
		_place_scout()
		_scout_ticks(6)
		_assert.check(float(_scout.get("detection")) == 0.0,
			"F2 001 escondido en " + type + ": el dron NO acumula detección")
		# Control: fuera del escondite, en la misma posición, SÍ lo ven.
		_level._try_interact()  # salir del escondite
		_assert.check(not bool(_player.get("is_hiding")), "F2 001 jugador fuera de " + type)
		_player.global_position = Vector3(hidden_pos.x, 0.95, hidden_pos.z)
		_place_bank_facing_player()
		_assert.check(_bank._can_see_player(),
			"F2 001 control sin esconder (" + type + "): el Banco SÍ lo ve")
		_place_scout()
		_scout_ticks(4)
		_assert.check(float(_scout.get("detection")) >= 0.99,
			"F2 001 control sin esconder (" + type + "): el dron SÍ detecta")


func _test_wall_occlusion() -> void:
	# Jugador SIN esconder, tras la pared norte (muro en z = -28),
	# a 4,5 m del Banco: la pared debe bloquear la visión de ambos.
	# El carril es x=-10, un tramo SÓLIDO del muro: desde la
	# sesión de la Zona J el eje x=0 es la puerta sellable F<->J
	# (DISENO-MAPA §3.5), por donde la visión pasa legítimamente
	# con la puerta abierta — la oclusión se verifica donde el
	# muro sigue siendo muro, que es la intención de la prueba.
	_player.global_position = Vector3(-10, 0.95, -30.5)
	_bank.global_position = Vector3(-10, 0.0, -26.0)
	_bank.look_at(Vector3(-10, 0.0, -30.0), Vector3.UP)
	_assert.check(not _bank._can_see_player(),
		"F2 001 oclusión: el Banco NO ve a través de la pared norte")
	_scout.global_position = Vector3(-10, 2.3, -26.0)
	_scout.set("detection", 0.0)
	_scout.set("_detect_timer", 0.0)
	_scout_ticks(6)
	_assert.check(float(_scout.get("detection")) == 0.0,
		"F2 001 oclusión: el dron NO detecta a través de la pared norte")
	# Control: el mismo jugador a este lado de la pared SÍ es visto.
	_player.global_position = Vector3(-10, 0.95, -24.0)
	_bank.look_at(Vector3(-10, 0.0, -24.0), Vector3.UP)
	_assert.check(_bank._can_see_player(),
		"F2 001 oclusión control: sin pared de por medio el Banco SÍ ve")
	_scout.set("detection", 0.0)
	_scout.set("_detect_timer", 0.0)
	_scout_ticks(4)
	_assert.check(float(_scout.get("detection")) >= 0.99,
		"F2 001 oclusión control: sin pared de por medio el dron SÍ detecta")


func _begin_wall_drive() -> void:
	# Carril x=6: despejado hasta la pared norte (en x=0 está el
	# escritorio del Nodo F, que también bloquea — pero esta prueba
	# es de la PARED).
	_player.set_physics_process(true)
	_player.global_position = Vector3(6.0, 0.95, -24.0)
	_player.set_camera_look(0.0, 0.0)
	Input.action_press("move_forward")
