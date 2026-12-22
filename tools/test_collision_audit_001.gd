extends Node
## AUDITORÍA DE COLISIONES DEL BLOQUE 001 — regla «NADA TRASPASA
## NADA» de Sr. Stone (2026-12-21 22:58 AST: «aquí no son
## fantasmas»). Criterio de cierre estético del Bloque 001:
##   1. ningún muro visible del 001 sin colisión que lo cubra
##      (el criterio de tools/diag_walls.gd, aquí como aserción);
##   2. jugador y Banco Central son CharacterBody3D con sus
##      capas/máscaras y cápsulas del diseño;
##   3. la cámara en tercera persona usa SpringArm3D (el brazo
##      se acorta contra los muros: la cámara no los atraviesa);
##   4. un cuerpo de prueba APOYADO en el suelo en tres zonas
##      (núcleo, H e I): ni se hunde ni flota (is_on_floor y
##      altura de cápsula exacta);
##   5. empujes físicos reales: el cuerpo NO atraviesa el
##      revestimiento sur de la Cisterna, ni la unidad CRAC de
##      la Zona B, ni un rack de pie sin prop (R1);
##   6. al caer R1, su cuerpo de pie se apaga y la barrera
##      caída toma el relevo (la mecánica no cambia).
## Hallazgos que corrige esta sesión (15 muros sin colisión en
## el diagnóstico previo): revestimiento sur/este de la Zona I
## (10 paneles), panel de bombas de la I, unidades CRAC de B y
## paneles de parcheo de D (constructor: _solid_visual_box) y
## el visual propio de los racks R1/R5/R6 (StandingBody). Las
## piezas de B y D iban dentro del vano de los arcos B<->L y
## D<->K: se movieron contra los tramos de muro de sus salas —
## con cuerpo en el vano tapaban un paso diseñado y sin cuerpo
## eran fantasmas; contra el muro cumplen la regla sin cerrar
## ningún paso.

var _assert: TestAssert
var _body: CharacterBody3D

const PLAYER_MASK := 13  # capas 1 (mundo) + 3 (enemigos) + 4 (drones)


func _make_body() -> CharacterBody3D:
	var b := CharacterBody3D.new()
	b.collision_layer = 2  # capa jugador
	b.collision_mask = 1   # mundo_estatico
	var cs := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.3
	cap.height = 1.8
	cs.shape = cap
	b.add_child(cs)
	add_child(b)
	return b


func _push(from: Vector3, dir: Vector3, frames: int) -> Vector3:
	_body.global_position = from
	_body.velocity = Vector3.ZERO
	await get_tree().physics_frame
	await get_tree().physics_frame
	for i in frames:
		_body.velocity = Vector3(dir.x * 4.0, -9.8, dir.z * 4.0)
		_body.move_and_slide()
		await get_tree().physics_frame
	return _body.global_position


func _body_of(cs: CollisionShape3D) -> PhysicsBody3D:
	var n: Node = cs.get_parent()
	while n != null:
		if n is PhysicsBody3D:
			return n as PhysicsBody3D
		n = n.get_parent()
	return null


func _covered(wall: AABB, col_boxes: Array[AABB]) -> bool:
	var center := wall.get_center()
	for cb in col_boxes:
		if not cb.grow(0.05).has_point(Vector3(center.x, cb.get_center().y, center.z)):
			continue
		var inter := wall.intersection(cb)
		if inter.size.y >= wall.size.y * 0.5 \
				and inter.size.x * inter.size.z >= 0.25 * wall.size.x * wall.size.z:
			return true
		if cb.grow(0.05).has_point(center) and inter.size.y >= wall.size.y * 0.5:
			return true
	var thin_x := wall.size.x <= wall.size.z
	var off := (wall.size.x if thin_x else wall.size.z) * 0.5 + 0.35
	for dir in [-1.0, 1.0]:
		var probe := center + (Vector3(off * dir, 0, 0) if thin_x else Vector3(0, 0, off * dir))
		for cb in col_boxes:
			if not cb.grow(0.05).has_point(probe):
				continue
			var y_overlap := minf(wall.end.y, cb.end.y) - maxf(wall.position.y, cb.position.y)
			if y_overlap >= wall.size.y * 0.5:
				return true
	return false


func _walls_without_collision(level: Node) -> Array:
	var col_boxes: Array[AABB] = []
	for cs in level.find_children("*", "CollisionShape3D", true, false):
		var shape_node := cs as CollisionShape3D
		if shape_node.disabled:
			continue
		if shape_node.shape is BoxShape3D:
			var owner_body := _body_of(shape_node)
			if owner_body == null:
				continue
			if (owner_body.collision_layer & PLAYER_MASK) == 0:
				continue
			var half := (shape_node.shape as BoxShape3D).size * 0.5
			var local := AABB(-half, half * 2.0)
			col_boxes.append(shape_node.global_transform * local)
	var bad: Array = []
	for mi in level.find_children("*", "MeshInstance3D", true, false):
		var m := mi as MeshInstance3D
		if m.mesh == null or not (m.mesh is BoxMesh):
			continue
		if not m.is_visible_in_tree():
			continue
		var node_path := String(level.get_path_to(m))
		if node_path.begins_with("Player") or "CentralBank" in node_path:
			continue
		var ga: AABB = m.global_transform * m.get_aabb()
		var s := ga.size
		if s.y < 1.8:
			continue
		if ga.position.y >= 1.6:
			continue
		if minf(s.x, s.z) > 0.8 or maxf(s.x, s.z) < 1.2:
			continue
		if not _covered(ga, col_boxes):
			bad.append(node_path)
	return bad


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	for n in level.find_children("*", "", true, false):
		var sc: Script = n.get_script() as Script
		if sc and (sc.resource_path.begins_with("res://scripts/ai/")
				or sc.resource_path.begins_with("res://scripts/drones/")):
			n.process_mode = Node.PROCESS_MODE_DISABLED

	# --- 1: muros sin colisión -----------------------------------
	var bad := _walls_without_collision(level)
	for b in bad:
		print("AUDIT muro sin colisión: ", b)
	_assert.check_eq(bad.size(), 0,
		"auditoría 001: ningún muro visible sin colisión (nada traspasa nada)")

	# --- 2: cuerpos del jugador y del Banco -----------------------
	var player: Node = get_tree().get_first_node_in_group("player")
	_assert.check(player is CharacterBody3D, "auditoría 001: el jugador es CharacterBody3D")
	if player is CharacterBody3D:
		var pb := player as CharacterBody3D
		_assert.check(pb.collision_layer == 2 and pb.collision_mask == 13,
			"auditoría 001: jugador capa 2 / máscara 13")
	var bank: Node = level.get_node_or_null("CentralBank")
	_assert.check(bank is CharacterBody3D, "auditoría 001: el Banco Central es CharacterBody3D")
	if bank is CharacterBody3D:
		var bb := bank as CharacterBody3D
		_assert.check(bb.collision_layer == 4 and bb.collision_mask == 3,
			"auditoría 001: Banco capa 3 (valor 4) / máscara 3")

	# --- 3: cámara con brazo de resorte ---------------------------
	var spring: Node = player.get_node_or_null("CameraRig/SpringArm3D") if player else null
	_assert.check(spring is SpringArm3D and absf((spring as SpringArm3D).spring_length - 3.4) < 0.01,
		"auditoría 001: la cámara usa SpringArm3D de 3,4 m (no atraviesa muros)")

	# --- 4: apoyo en el suelo en tres zonas ------------------------
	_body = _make_body()
	for spot in [Vector3(0, 2.0, 0), Vector3(-34, 2.0, 32), Vector3(28, 2.0, 30)]:
		_body.global_position = spot
		_body.velocity = Vector3.ZERO
		for i in 90:
			_body.velocity = Vector3(0, -9.8, 0)
			_body.move_and_slide()
			await get_tree().physics_frame
		var p := _body.global_position
		_assert.check(_body.is_on_floor() and p.y > 0.8 and p.y < 1.0,
			"auditoría 001: cuerpo apoyado sin hundirse ni flotar en %s (y=%.2f)" % [str(spot), p.y])

	# --- 5: empujes contra piezas corregidas -----------------------
	var fin_i := await _push(Vector3(26, 0.95, 44), Vector3(0, 0, 1), 150)
	_assert.check(fin_i.z > 47.2 and fin_i.z < 47.65,
		"auditoría 001: el revestimiento sur de la I detiene al cuerpo (z=%.2f)" % fin_i.z)
	var fin_b := await _push(Vector3(-25, 0.95, -26), Vector3(-1, 0, 0), 150)
	_assert.check(fin_b.x > -27.55 and fin_b.x < -27.2,
		"auditoría 001: la unidad CRAC de la B detiene al cuerpo (x=%.2f)" % fin_b.x)
	var fin_r := await _push(Vector3(-4, 0.95, -9), Vector3(0, 0, -1), 150)
	_assert.check(fin_r.z > -12.6 and fin_r.z < -12.2,
		"auditoría 001: el rack R1 de pie detiene al cuerpo (z=%.2f)" % fin_r.z)

	# --- 6: el rack al caer ----------------------------------------
	var rack: Node = level.get_node_or_null("ChaseRack_R1")
	_assert.check(rack != null, "auditoría 001: el rack R1 está en el nivel")
	if rack:
		var standing: Node = rack.get_node_or_null("StandingBody")
		_assert.check(standing != null,
			"auditoría 001: R1 trae StandingBody (cuerpo de pie)")
		rack.call("try_drop", rack.global_position + Vector3(0, 0, 1.0), null)
		var scs: Node = standing.get_child(0) if standing else null
		_assert.check(scs is CollisionShape3D and (scs as CollisionShape3D).disabled,
			"auditoría 001: al caer R1 su cuerpo de pie se apaga")
		var barrier: Node = rack.get_node_or_null("FallenBarrier")
		var bcs: Node = barrier.get_child(0) if barrier else null
		_assert.check(bcs is CollisionShape3D and not (bcs as CollisionShape3D).disabled,
			"auditoría 001: al caer R1 la barrera caída bloquea el paso")

	_assert.finish()
