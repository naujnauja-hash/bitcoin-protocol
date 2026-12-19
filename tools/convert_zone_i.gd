extends Node
## CONVERSIÓN DE LA ZONA I A MALLA ESTÁNDAR — Etapa 1 del Bloque 001.
##
## Aplica sobre scenes/levels/zone_i_cyclops.tscn la misma conversión
## que la acción de editor «Convert To Godot Mesh» de Cyclops 1.0.2
## (addons/cyclops_level_builder/actions/action_convert_to_mesh.gd,
## su clone_branch replicado paso a paso): cada CyclopsBlock se
## convierte en un Node3D con MeshInstance3D estándar + StaticBody3D
## con CollisionShape3D/ConvexPolygonShape3D — nodos puros de Godot,
## sin dependencia del addon. Es la ruta de salida probada en
## EVALUACION-CYCLOPS-2026-12-19.md §4 y la regla de cierre de cada
## zona de la cáscara.
##
##   godot --headless --path . res://tools/convert_zone_i.tscn
##
## Salida: scenes/levels/zone_i.tscn (la que instancia el nivel).

const IN_PATH := "res://scenes/levels/zone_i_cyclops.tscn"
const OUT_PATH := "res://scenes/levels/zone_i.tscn"


func _clone_branch(node: Node3D) -> Node3D:
	# Réplica de clone_branch de ActionConvertToMesh (MIT, Cyclops).
	if node is CyclopsBlock:
		var block: CyclopsBlock = node
		var name_root: String = block.name
		var new_node := Node3D.new()
		new_node.name = name_root
		new_node.transform = node.transform
		new_node.set_meta("_edit_group_", true)
		var new_mesh_node: MeshInstance3D = block.mesh_instance.duplicate()
		new_mesh_node.name = name_root + "_mesh"
		new_node.add_child(new_mesh_node)
		var vol: ConvexVolume = ConvexVolume.new()
		vol.init_from_convex_block_data(block.block_data)
		var collision_body: PhysicsBody3D
		match block.collision_type:
			Collision.Type.STATIC:
				collision_body = StaticBody3D.new()
			Collision.Type.KINEMATIC:
				collision_body = CharacterBody3D.new()
			Collision.Type.RIGID:
				collision_body = RigidBody3D.new()
		if collision_body:
			collision_body.name = name_root + "_col"
			collision_body.collision_layer = block.collision_layer
			collision_body.collision_mask = block.collision_mask
			new_node.add_child(collision_body)
			var collision_shape := CollisionShape3D.new()
			collision_body.add_child(collision_shape)
			collision_shape.name = name_root + "_col_shp"
			var shape := ConvexPolygonShape3D.new()
			shape.points = vol.get_points()
			collision_shape.shape = shape
		return new_node
	else:
		var new_node := Node3D.new()
		new_node.transform = node.transform
		new_node.name = node.name
		for child in node.get_children():
			if _branch_is_valid(child):
				new_node.add_child(_clone_branch(child))
		return new_node


func _branch_is_valid(node: Node) -> bool:
	if node is CyclopsBlock:
		return true
	for child in node.get_children():
		if child is Node3D and _branch_is_valid(child):
			return true
	return false


func _own_all(root: Node) -> void:
	var stack: Array[Node] = [root]
	while not stack.is_empty():
		var n: Node = stack.pop_back()
		for child in n.get_children():
			child.owner = root
			stack.push_back(child)


func _count_type(n: Node, type_name: String) -> int:
	var c := 1 if n.get_class() == type_name else 0
	for child in n.get_children():
		c += _count_type(child, type_name)
	return c


func _ready() -> void:
	var packed: PackedScene = load(IN_PATH)
	if packed == null:
		print("CONVERT FALLO: no carga ", IN_PATH)
		get_tree().quit(1)
		return
	var src: Node3D = packed.instantiate()
	add_child(src)
	# Los CyclopsBlock crean su mesh_instance y su cuerpo en _ready;
	# se esperan dos frames a que la malla exista antes de duplicarla.
	await get_tree().process_frame
	await get_tree().process_frame
	var n_blocks := 0
	for child in src.get_children():
		if child is CyclopsBlock:
			n_blocks += 1
			if (child as CyclopsBlock).mesh_instance == null:
				print("CONVERT FALLO: bloque sin mesh_instance: ", child.name)
				get_tree().quit(1)
				return
	var converted := _clone_branch(src)
	remove_child(src)
	src.free()
	_own_all(converted)
	var ps := PackedScene.new()
	var err := ps.pack(converted)
	if err == OK:
		err = ResourceSaver.save(ps, OUT_PATH)
	if err != OK:
		print("CONVERT FALLO pack/save err=", err)
		get_tree().quit(1)
		return
	# Verificación: recargar sin caché y contar nodos estándar.
	var reloaded: PackedScene = ResourceLoader.load(
		OUT_PATH, "", ResourceLoader.CACHE_MODE_IGNORE)
	var check: Node = reloaded.instantiate()
	var n_mesh := _count_type(check, "MeshInstance3D")
	var n_body := _count_type(check, "StaticBody3D")
	var n_cyclops := 0
	for child in check.find_children("*", "", true, false):
		if child is CyclopsBlock:
			n_cyclops += 1
	check.free()
	print("CONVERT OK bloques=", n_blocks, " mesh_instances=", n_mesh,
		" static_bodies=", n_body, " cyclops_restantes=", n_cyclops,
		" -> ", OUT_PATH)
	get_tree().quit(0 if (n_mesh == n_blocks and n_body == n_blocks
		and n_cyclops == 0) else 1)
