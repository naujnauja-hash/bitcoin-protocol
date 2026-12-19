extends Node
## PRUEBA DE RODEO DEL AUDITOR — Fase 1.5, Tarea 6 (migración Auditor).
##
## Verifica el cuerpo físico nuevo del Auditor (PROPUESTA-
## CUERPOS-TAREA6.md §2.1) en el Bloque 008:
##   1. el Auditor es CharacterBody3D, capa 3 (valor 4), máscara 3,
##      con CollisionShape3D de cápsula r=0.4 h=2.0 y
##      NavigationAgent3D hijo;
##   2. con un objetivo de auditoría al otro lado del pilar de la
##      columnata norte (x=0, z=-16, caja 2×12×2), el Auditor RODEA
##      el pilar por la ruta de navegación (su x se desvía >1.5 al
##      cruzar la banda del pilar) y LLEGA al objetivo (distancia
##      plana < 1.5), sin atravesarlo nunca;
##   3. al quedar incapacitado, el cuerpo deja de bloquear (capa 0
##      y forma desactivada).
## Antes de la Tarea 6 el Auditor era Node3D movido por código y
## cruzaba el pilar en línea recta sin desviarse.

var _assert: TestAssert


func _shape_of(body: Node) -> CollisionShape3D:
	for child in body.get_children():
		if child is CollisionShape3D:
			return child as CollisionShape3D
	return null


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	var packed: PackedScene = load("res://scenes/levels/level_08.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var aud: Node = level.get_node("Auditor1")
	_assert.check(aud is CharacterBody3D, "auditor 008: es CharacterBody3D")
	var body := aud as CharacterBody3D
	_assert.check(body.collision_layer == 4, "auditor 008: capa 3 enemigos (valor 4)")
	_assert.check(body.collision_mask == 3, "auditor 008: máscara 3 (mundo+jugador)")
	var cs := _shape_of(body)
	_assert.check(cs != null and cs.shape is CapsuleShape3D
		and absf((cs.shape as CapsuleShape3D).radius - 0.4) < 0.01
		and absf((cs.shape as CapsuleShape3D).height - 2.0) < 0.01,
		"auditor 008: cápsula r=0.4 h=2.0")
	_assert.check(body.get_node_or_null("NavigationAgent3D") != null,
		"auditor 008: tiene NavigationAgent3D")

	# El jugador lejos: el Auditor va a su objetivo de auditoría,
	# no persigue a nadie (su objetivo es la posición de un evento).
	var player: Node3D = get_tree().get_first_node_in_group("player") as Node3D
	if player:
		player.global_position = Vector3(18, 0, 10)
	body.set("patrol_points", [])
	body.global_position = Vector3(0, 0, -10)
	await get_tree().physics_frame
	body.call("set_audit_target", Vector3(0, 0, -22))
	var target := Vector3(0, 0, -22)
	var entered_pillar := false
	var max_x_in_band := 0.0
	var reached := false
	for i in range(1200):
		await get_tree().physics_frame
		var p: Vector3 = body.global_position
		# Caja del pilar (x[-1,1], z[-17,-15]) expandida por su radio.
		if absf(p.x) < 1.35 and p.z < -14.9 and p.z > -17.1:
			entered_pillar = true
		if p.z < -14.5 and p.z > -17.5:
			max_x_in_band = maxf(max_x_in_band, absf(p.x))
		if Vector2(p.x, p.z).distance_to(Vector2(target.x, target.z)) < 1.5:
			reached = true
			break
	print("TEST auditor rodeo max_x_en_banda=", max_x_in_band,
		" pos=", body.global_position)
	_assert.check(not entered_pillar, "auditor 008: nunca entra en el pilar")
	_assert.check(max_x_in_band > 1.5,
		"auditor 008: rodea el pilar (max_x=%.2f)" % max_x_in_band)
	_assert.check(reached, "auditor 008: llega al objetivo tras el rodeo")

	# --- Estado caído: el cuerpo deja de bloquear --------------------
	body.call("incapacitate")
	_assert.check(body.collision_layer == 0, "auditor 008: incapacitado sin capa")
	_assert.check(cs != null and cs.disabled, "auditor 008: incapacitado sin forma activa")
	remove_child(level)
	level.free()
	_assert.finish()
