extends Node
## SONDA DIAGNÓSTICA 2: lista todo cuerpo estático cuyo AABB
## global contenga el punto de atasco (18.946, 0.9, -24.158)
## o cruce el segmento (22.3,-24.7)->(12,-20), con su ruta.

var _stuck := Vector3(18.946, 0.9, -24.158)


func _ready() -> void:
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	await get_tree().physics_frame
	var bodies: Array = []
	_collect(level, bodies)
	print("SONDA2 total StaticBody3D: ", bodies.size())
	for b in bodies:
		var body := b as StaticBody3D
		for child in body.get_children():
			var cs := child as CollisionShape3D
			if cs == null or cs.shape == null:
				continue
			var xf := cs.global_transform
			var aabb := AABB(Vector3.ZERO, Vector3.ZERO)
			if cs.shape is BoxShape3D:
				var bs := cs.shape as BoxShape3D
				aabb = AABB(xf.origin - bs.size * 0.5, bs.size)
				# AABB sin rotación: suficiente para cajas alineadas;
				# si hay rotación se anota aparte.
			elif cs.shape is CapsuleShape3D:
				var cp := cs.shape as CapsuleShape3D
				aabb = AABB(xf.origin - Vector3(cp.radius, cp.height * 0.5, cp.radius),
					Vector3(cp.radius * 2.0, cp.height, cp.radius * 2.0))
			elif cs.shape is SphereShape3D:
				var sp := cs.shape as SphereShape3D
				aabb = AABB(xf.origin - Vector3.ONE * sp.radius, Vector3.ONE * sp.radius * 2.0)
			else:
				continue
			var grown := aabb.grow(0.35)
			if grown.has_point(_stuck):
				print("SONDA2 CONTIENE-ATASCO: ", body.get_path(),
					" forma ", cs.shape.get_class(), " aabb ", aabb,
					" rot_y ", snappedf(body.global_transform.basis.get_euler().y, 0.01))
			var seg_a := Vector3(22.3, 0.9, -24.7)
			var seg_b := Vector3(12, 0.9, -20)
			if _seg_intersects(seg_a, seg_b, grown):
				print("SONDA2 CRUZA-SEGMENTO: ", body.get_path(),
					" forma ", cs.shape.get_class(), " aabb ", aabb)
	print("SONDA2 FIN")
	get_tree().quit()


func _collect(n: Node, out: Array) -> void:
	if n is StaticBody3D:
		out.append(n)
	for c in n.get_children():
		_collect(c, out)


func _seg_intersects(a: Vector3, b: Vector3, box: AABB) -> bool:
	# Muestreo simple del segmento contra la caja (2D en XZ basta
	# para esta sonda: todas las formas relevantes cruzan y=0.9).
	for i in 41:
		var p := a.lerp(b, float(i) / 40.0)
		if box.has_point(p):
			return true
	return false
