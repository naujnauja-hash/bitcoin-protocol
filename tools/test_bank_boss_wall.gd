extends Node
## PRUEBA DE RODEO DEL BANK BOSS — Fase 1.5, Tarea 6 (migración Bank Boss).
##
## Verifica el cuerpo físico nuevo del Bank Boss (PROPUESTA-
## CUERPOS-TAREA6.md §2.1) en el Bloque 003:
##   1. el Bank Boss es CharacterBody3D, capa 3 (valor 4), máscara 3,
##      con CollisionShape3D de cápsula ancha r=0.55 h=2.0 y
##      NavigationAgent3D hijo;
##   2. con un punto de patrulla al otro lado del pilar de la
##      columnata norte (x=0, z=-16, caja 2×12×2), el Bank Boss
##      RODEA el pilar por la ruta de navegación (su x se desvía
##      >1.5 al cruzar la banda del pilar) y LLEGA al punto
##      (distancia plana < 1.5), sin atravesarlo nunca;
##   3. al quedar derrotado (mark_defeated), el cuerpo deja de
##      bloquear (capa 0 y forma desactivada).
## Antes de la Tarea 6 el Bank Boss era Node3D movido por código y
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

	var packed: PackedScene = load("res://scenes/levels/level_03.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var boss: Node = level.get_node("BankBoss")
	_assert.check(boss is CharacterBody3D, "bank_boss 003: es CharacterBody3D")
	var body := boss as CharacterBody3D
	_assert.check(body.collision_layer == 4, "bank_boss 003: capa 3 enemigos (valor 4)")
	_assert.check(body.collision_mask == 3, "bank_boss 003: máscara 3 (mundo+jugador)")
	var cs := _shape_of(body)
	_assert.check(cs != null and cs.shape is CapsuleShape3D
		and absf((cs.shape as CapsuleShape3D).radius - 0.55) < 0.01
		and absf((cs.shape as CapsuleShape3D).height - 2.0) < 0.01,
		"bank_boss 003: cápsula ancha r=0.55 h=2.0")
	_assert.check(body.get_node_or_null("NavigationAgent3D") != null,
		"bank_boss 003: tiene NavigationAgent3D")

	body.set("patrol_points", [Vector3(0, 0, -22)])
	body.call("clear_target")
	body.global_position = Vector3(0, 0, -10)
	await get_tree().physics_frame
	var target := Vector3(0, 0, -22)
	var entered_pillar := false
	var max_x_in_band := 0.0
	var reached := false
	for i in range(1200):
		await get_tree().physics_frame
		var p: Vector3 = body.global_position
		# Caja del pilar (x[-1,1], z[-17,-15]) expandida por su radio.
		if absf(p.x) < 1.5 and p.z < -14.9 and p.z > -17.1:
			entered_pillar = true
		if p.z < -14.5 and p.z > -17.5:
			max_x_in_band = maxf(max_x_in_band, absf(p.x))
		if Vector2(p.x, p.z).distance_to(Vector2(target.x, target.z)) < 1.5:
			reached = true
			break
	print("TEST bank_boss rodeo max_x_en_banda=", max_x_in_band,
		" pos=", body.global_position)
	_assert.check(not entered_pillar, "bank_boss 003: nunca entra en el pilar")
	_assert.check(max_x_in_band > 1.5,
		"bank_boss 003: rodea el pilar (max_x=%.2f)" % max_x_in_band)
	_assert.check(reached, "bank_boss 003: llega al punto tras el rodeo")

	# --- Estado caído: el cuerpo deja de bloquear --------------------
	body.call("mark_defeated")
	_assert.check(body.collision_layer == 0, "bank_boss 003: derrotado sin capa")
	_assert.check(cs != null and cs.disabled, "bank_boss 003: derrotado sin forma activa")
	remove_child(level)
	level.free()
	_assert.finish()
