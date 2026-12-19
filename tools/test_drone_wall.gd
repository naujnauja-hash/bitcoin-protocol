extends Node
## PRUEBA DE PARED DE DRONES — Fase 1.5, Tarea 6 (migración Scout).
##
## Verifica el cuerpo físico nuevo de los drones (PROPUESTA-
## CUERPOS-TAREA6.md §2.2) en el Bloque 001:
##   1. el Scout es CharacterBody3D flotante, capa 4 (valor 8),
##      máscara 3, con CollisionShape3D de esfera r=0.45;
##   2. lanzado contra el pilar de la columnata norte (x=0, z=-16,
##      caja 2×12×2) investigando un ruido al otro lado, el cuerpo
##      NO atraviesa el pilar: su centro nunca entra en la caja del
##      pilar expandida por su radio, y se detiene ante la cara;
##   3. al quedar incapacitado, el cuerpo deja de bloquear (capa 0
##      y forma desactivada);
##   4. el Hunter del Bloque 004 hereda el mismo cuerpo vía builder.
## Antes de la Tarea 6 el dron era Node3D movido por código y esta
## prueba fallaba: cruzaba el pilar en línea recta.

var _assert: TestAssert


func _shape_of(body: Node) -> CollisionShape3D:
	for child in body.get_children():
		if child is CollisionShape3D:
			return child as CollisionShape3D
	return null


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- Bloque 001: cuerpo y choque contra el pilar -----------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var drone: Node = level.get_node("DroneScout1")
	_assert.check(drone is CharacterBody3D, "dron 001: es CharacterBody3D")
	var body := drone as CharacterBody3D
	_assert.check(body.collision_layer == 8, "dron 001: capa 4 drones (valor 8)")
	_assert.check(body.collision_mask == 3, "dron 001: máscara 3 (mundo+jugador)")
	_assert.check(body.motion_mode == CharacterBody3D.MOTION_MODE_FLOATING,
		"dron 001: modo flotante")
	var cs := _shape_of(body)
	_assert.check(cs != null and cs.shape is SphereShape3D
		and absf((cs.shape as SphereShape3D).radius - 0.45) < 0.01,
		"dron 001: forma esférica r=0.45")

	# El jugador lejos: el dron debe investigar el ruido, no perseguir.
	var player: Node3D = get_tree().get_first_node_in_group("player") as Node3D
	if player:
		player.global_position = Vector3(18, 0, 10)
	body.set("patrol_points", [] as Array[Node3D])
	body.global_position = Vector3(0, 2.3, -10)
	body.call("hear_sound", Vector3(0, 2.3, -22), 1.0)
	var entered_pillar := false
	var deepest := 0.0
	var min_z := 0.0
	for i in range(300):
		await get_tree().physics_frame
		var p: Vector3 = body.global_position
		min_z = minf(min_z, p.z) if i > 0 else p.z
		# Caja del pilar (x[-1,1], z[-17,-15]) expandida por el radio.
		if absf(p.x) < 1.45:
			deepest = minf(deepest, p.z) if i > 0 else p.z
			# Penetración de contacto del motor tolerada: 0.25 m.
			# Entrar de verdad sería pasar de z=-14.80 frente al pilar.
			if p.z < -14.80:
				entered_pillar = true
	print("TEST dron profundidad máxima frente al pilar z=", deepest)
	_assert.check(not entered_pillar, "dron 001: nunca entra en el pilar")
	_assert.check(body.global_position.z > -15.2,
		"dron 001: se detiene ante la cara del pilar (z=%.2f)" % body.global_position.z)
	_assert.check(min_z < -13.0,
		"dron 001: avanzó hacia el ruido antes de chocar (min_z=%.2f)" % min_z)

	# --- Estado caído: el cuerpo deja de bloquear --------------------
	body.call("incapacitate")
	_assert.check(body.collision_layer == 0, "dron 001: incapacitado sin capa")
	_assert.check(cs != null and cs.disabled, "dron 001: incapacitado sin forma activa")
	remove_child(level)
	level.free()
	await get_tree().process_frame

	# --- Bloque 004: el Hunter hereda el cuerpo ----------------------
	var packed4: PackedScene = load("res://scenes/levels/level_04.tscn")
	var level4: Node = packed4.instantiate()
	add_child(level4)
	await get_tree().physics_frame
	var hunter: Node = level4.get_node("HunterDrone")
	_assert.check(hunter is CharacterBody3D, "hunter 004: es CharacterBody3D")
	_assert.check((hunter as CharacterBody3D).collision_layer == 8,
		"hunter 004: capa 4 drones (valor 8)")
	_assert.check(_shape_of(hunter) != null, "hunter 004: tiene forma de colisión")
	remove_child(level4)
	level4.free()
	_assert.finish()
