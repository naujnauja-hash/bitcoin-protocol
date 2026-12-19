extends Node
## Prueba headless del fallo 1 en los niveles 003 y 006: la puerta
## de la bóveda (003) y la de la esclusa (006) nacían con su forma
## real deshabilitada dentro de su cuerpo Y un duplicado huérfano
## con el mismo nombre como hijo directo del nivel; el nivel
## resolvía el nombre al huérfano y activaba/desactivaba ESE, así
## que la forma real quedaba deshabilitada para siempre y la
## puerta sellada se atravesaba andando.
## Corrección: la forma vive solo dentro de su cuerpo y el nivel
## la resuelve por la ruta completa ("VaultDoorBody/VaultDoorShape"
## / "AirlockDoorBody/AirlockDoorShape").
## Prueba 003: identidad de la forma + bloqueo físico real: con la
## puerta sellada, una consulta de forma con la cápsula del jugador
## (r=0.35, h=1.8) colocada en el vano de la puerta choca contra
## VaultDoorBody; con la puerta abierta, no choca. (La prueba de
## caminar contra un panel móvil equivalente está en el 002.)
## Prueba 006: identidad de la forma.

var _assert: TestAssert
var _level: Node
var _player: Node3D
var _stage := 0
var _t := 0.0
var _frames := 0
var _level6: Node = null


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_03.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	# Congelar a todo cuerpo de personaje que no sea el jugador
	# (Banco, jefe de la bóveda, drones) para medir sin interferencia.
	for cb in _level.find_children("*", "CharacterBody3D", true, false):
		if cb != _player:
			(cb as Node).set_physics_process(false)
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		(d as Node).set_physics_process(false)
	_player.set_physics_process(false)


func _physics_process(delta: float) -> void:
	_t += delta
	_frames += 1
	match _stage:
		0:
			if _t >= 1.0:
				_test_vault_open_state()
				_stage = 1
				_frames = 0
		1:
			if _frames >= 3:
				# 3 frames después del sellado la física ya registró
				# la forma habilitada: la cápsula debe chocar.
				var body = _level.get_node_or_null("VaultDoorBody")
				_assert.check(_capsule_hits(body), "F1 003 sellada: la cápsula CHOCA con la puerta (sólida)")
				var boss_sys = _level.get("_boss_sys")
				boss_sys.set("defeated", false)
				_level._update_archive_visuals()
				var shape = _level.get_node_or_null("VaultDoorBody/VaultDoorShape") as CollisionShape3D
				_assert.check(shape != null and shape.disabled, "F1 003 al reabrir, la forma se deshabilita")
				_stage = 2
				_frames = 0
		2:
			if _frames >= 3:
				var body = _level.get_node_or_null("VaultDoorBody")
				_assert.check(not _capsule_hits(body), "F1 003 reabierta: la cápsula vuelve a pasar")
				# Cambiar al nivel 006 para la prueba de identidad.
				remove_child(_level)
				_level.queue_free()
				_stage = 3
				_frames = 0
		3:
			if _frames >= 3:
				var ps6: PackedScene = load("res://scenes/levels/level_06.tscn")
				_level6 = ps6.instantiate()
				add_child(_level6)
				_stage = 4
				_frames = 0
		4:
			if _frames >= 3:
				_test_airlock_identity()
				_assert.finish()


func _test_vault_open_state() -> void:
	var body = _level.get_node_or_null("VaultDoorBody")
	var shape = _level.get_node_or_null("VaultDoorBody/VaultDoorShape") as CollisionShape3D
	_assert.check(shape != null, "F1 003 existe VaultDoorBody/VaultDoorShape")
	_assert.check(_level.get_node_or_null("VaultDoorShape") == null,
		"F1 003 ya no hay duplicado huérfano de la forma")
	_assert.check(_level.get("_vault_door_shape") == shape,
		"F1 003 el nivel controla la forma REAL (la de dentro del cuerpo)")
	# Estado inicial: puerta abierta (forma deshabilitada) → la
	# cápsula del jugador en el vano no choca con el cuerpo.
	_assert.check(shape != null and shape.disabled, "F1 003 la bóveda nace abierta (forma deshabilitada)")
	_assert.check(not _capsule_hits(body), "F1 003 abierta: la cápsula NO choca con la puerta")
	# Sellar por la vía real del nivel: el jefe cae dentro y el
	# nivel baja el panel y habilita la forma.
	var boss_sys = _level.get("_boss_sys")
	boss_sys.set("defeated", true)
	_level._update_archive_visuals()
	_assert.check(shape != null and not shape.disabled,
		"F1 003 al sellar, la forma real se HABILITA")


## Consulta física: ¿la cápsula del jugador, colocada en el vano de
## la puerta de la bóveda (22.5, -16.5), choca contra el cuerpo dado?
func _capsule_hits(body: Node) -> bool:
	if body == null:
		return false
	var query := PhysicsShapeQueryParameters3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.35
	capsule.height = 1.8
	query.shape = capsule
	query.transform = Transform3D(Basis(), Vector3(22.5, 0.95, -16.5))
	query.collision_mask = 1  # mundo_estatico
	var hits := _player.get_world_3d().direct_space_state.intersect_shape(query, 16)
	for h in hits:
		if h.get("collider") == body:
			return true
	return false


func _test_airlock_identity() -> void:
	var level6: Node = _level6
	var shape = level6.get_node_or_null("AirlockDoorBody/AirlockDoorShape") as CollisionShape3D
	_assert.check(shape != null, "F1 006 existe AirlockDoorBody/AirlockDoorShape")
	_assert.check(level6.get_node_or_null("AirlockDoorShape") == null,
		"F1 006 ya no hay duplicado huérfano de la forma")
	_assert.check(level6.get("_airlock_door_shape") == shape,
		"F1 006 el nivel controla la forma REAL (la de dentro del cuerpo)")
	remove_child(level6)
	level6.queue_free()
