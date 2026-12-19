extends Node3D
## Herramienta de diagnóstico (2026-12-19, fallos jugables reportados
## por Sr. Stone): cruza en cada nivel construido las mallas con forma
## de MURO (caja alta y fina) contra las formas de colisión reales que
## bloquean al jugador (cuerpos cuya capa entra en la máscara 13 del
## jugador). Todo muro visible sin colisión que lo cubra se imprime
## como "WALL_SIN_COLISION" — es una pared que el jugador atraviesa.
##
## No forma parte de la suite: es una herramienta de diagnóstico que
## se corre a mano y cuyo resultado alimenta el informe de fallos.
## Uso: godot --headless --path . res://tools/diag_walls.tscn

const PLAYER_MASK := 13  # capas 1 (mundo) + 3 (enemigos) + 4 (drones)


func _ready() -> void:
	var total := 0
	for i in range(1, 19):
		var path := "res://scenes/levels/level_%02d.tscn" % i
		total += _scan_level(i, path)
	print("DIAG TOTAL muros sin colisión: ", total)
	get_tree().quit()


func _scan_level(num: int, path: String) -> int:
	var ps: PackedScene = load(path)
	if ps == null:
		print("DIAG nivel ", num, ": no se pudo cargar ", path)
		return 0
	var level: Node = ps.instantiate()
	level.set_process(false)
	level.set_physics_process(false)
	add_child(level)
	# Recolectar AABB globales de colisión que bloquean al jugador.
	var col_boxes: Array[AABB] = []
	for cs in level.find_children("*", "CollisionShape3D", true, false):
		var shape_node := cs as CollisionShape3D
		if shape_node.disabled:
			continue  # deshabilitada = no sólida ahora mismo
		if shape_node.shape is BoxShape3D:
			var owner_body := _body_of(shape_node)
			if owner_body == null:
				continue
			if (owner_body.collision_layer & PLAYER_MASK) == 0:
				continue
			var half := (shape_node.shape as BoxShape3D).size * 0.5
			var local := AABB(-half, half * 2.0)
			col_boxes.append(shape_node.global_transform * local)
	# Recolectar mallas con forma de muro.
	var bad := 0
	for mi in level.find_children("*", "MeshInstance3D", true, false):
		var m := mi as MeshInstance3D
		if m.mesh == null or not (m.mesh is BoxMesh):
			continue
		if not m.is_visible_in_tree():
			continue  # malla oculta (barricada abierta, brillo de salida): no es un muro visible
		var node_path := String(level.get_path_to(m))
		if node_path.begins_with("Player") or "CentralBank" in node_path:
			continue
		var ga: AABB = m.global_transform * m.get_aabb()
		var s := ga.size
		if s.y < 1.8:
			continue
		if ga.position.y >= 1.6:
			continue  # panel elevado sobre la cabeza: no se puede atravesar andando
		if minf(s.x, s.z) > 0.8 or maxf(s.x, s.z) < 1.2:
			continue
		if not _covered(ga, col_boxes):
			bad += 1
			print("WALL_SIN_COLISION nivel=", num, " nodo=", node_path,
				" centro=", ga.get_center(), " size=", s)
	print("DIAG nivel ", num, ": muros sin colisión = ", bad,
		" (colisiones caja: ", col_boxes.size(), ")")
	remove_child(level)
	level.queue_free()
	return bad


func _body_of(cs: CollisionShape3D) -> PhysicsBody3D:
	var n: Node = cs.get_parent()
	while n != null:
		if n is PhysicsBody3D:
			return n as PhysicsBody3D
		n = n.get_parent()
	return null


## Un muro está cubierto si alguna caja de colisión lo cruza por su
## centro con solape sustancial en altura y en planta (el panel de una
## puerta corredera coincide con su forma; un panel decorativo pegado
## a un muro real queda cubierto por el muro de detrás).
func _covered(wall: AABB, col_boxes: Array[AABB]) -> bool:
	var center := wall.get_center()
	for cb in col_boxes:
		if not cb.grow(0.05).has_point(Vector3(center.x, cb.get_center().y, center.z)):
			continue
		var inter := wall.intersection(cb)
		if inter.size.y >= wall.size.y * 0.5 \
				and inter.size.x * inter.size.z >= 0.25 * wall.size.x * wall.size.z:
			return true
		# El centro del muro dentro de la colisión en planta y con
		# solape vertical mayoritario también cuenta como cobertura.
		if cb.grow(0.05).has_point(center) and inter.size.y >= wall.size.y * 0.5:
			return true
	# Prueba de empuje: un panel decorativo pegado a un muro real (o el
	# plano de brillo frente a una puerta sólida) no se puede atravesar
	# porque justo detrás de su cara está la colisión. Se sondea un
	# punto a 0.35 m tras cada cara a lo largo del eje fino del muro.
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
