extends Node
## Prueba headless del fallo 1 en el nivel 002 (THE FLOODGATES):
## los paneles GatePanelWest/East eran solo mallas visuales — con la
## compuerta cerrada, el jugador la atravesaba andando. La
## corrección les da un cuerpo físico propio (GateBodyWest/East,
## capa mundo_estatico) que sube y baja con el panel vía
## _update_floodgate_visuals() del nivel.
## Prueba física real (el jugador camina con input simulado):
## compuerta cerrada → queda bloqueado frente al panel;
## compuerta abierta → pasa por debajo del panel subido.

var _assert: TestAssert
var _level: Node
var _player: Node3D
var _stage := 0
var _t := 0.0
var _stage_t := 0.0


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_02.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	var bank = get_tree().get_first_node_in_group("central_bank")
	if bank:
		bank.set_physics_process(false)
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		(d as Node).set_physics_process(false)
	_assert.check(_level.get_node_or_null("GateBodyWest") != null, "F1 002 existe GateBodyWest")
	_assert.check(_level.get_node_or_null("GateBodyEast") != null, "F1 002 existe GateBodyEast")
	var gshape = _level.get_node_or_null("GateBodyWest/GateShape") as CollisionShape3D
	_assert.check(gshape != null and not gshape.disabled, "F1 002 la forma de la compuerta oeste está activa")


func _physics_process(delta: float) -> void:
	_t += delta
	_stage_t += delta
	match _stage:
		0:
			if _t >= 1.0:
				var flood = _level.get("_flood")
				_assert.check(flood != null and not flood.is_gate_open("gate_west"),
					"F1 002 la compuerta oeste nace cerrada")
				_begin_drive()
				_stage = 1
				_stage_t = 0.0
		1:
			if _stage_t >= 3.0:
				Input.action_release("move_forward")
				var p := _player.global_position
				print("TEST FALLOS 002 contra compuerta cerrada: ", p)
				_assert.check(p.x > -12.2, "F1 002 el jugador avanzó hacia la compuerta oeste")
				_assert.check(p.x <= -10.95, "F1 002 la compuerta CERRADA bloquea al jugador")
				# Abrir la compuerta por la vía real del nivel.
				var flood = _level.get("_flood")
				flood.toggle_gate("gate_west")
				_level._update_floodgate_visuals()
				var body = _level.get_node_or_null("GateBodyWest")
				_assert.check(body != null and body.position.y > 3.0,
					"F1 002 el cuerpo de la compuerta sube con el panel al abrir")
				_begin_drive()
				_stage = 2
				_stage_t = 0.0
		2:
			if _player.global_position.x > -9.8 or _stage_t >= 4.0:
				Input.action_release("move_forward")
				var p := _player.global_position
				print("TEST FALLOS 002 con compuerta abierta: ", p)
				_assert.check(p.x > -9.8, "F1 002 la compuerta ABIERTA deja pasar al jugador")
				_assert.finish()


func _begin_drive() -> void:
	_player.global_position = Vector3(-13.0, 0.95, -22.0)
	_player.set_camera_look(-PI / 2.0, 0.0)  # mirar hacia +X (la compuerta)
	Input.action_press("move_forward")
