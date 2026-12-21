extends Node
## SONDA DIAGNÓSTICA (temporal, no forma parte de la suite):
## reproduce el tramo «cámara D -> ante la columnata este» de
## test_zone_l con el mismo cuerpo y la misma conducción en
## línea recta, registrando la posición cada 20 frames y los
## colisionadores que el cuerpo toca cuando deja de avanzar.

var _body: CharacterBody3D


func _make_body() -> CharacterBody3D:
	var b := CharacterBody3D.new()
	b.collision_layer = 2
	b.collision_mask = 1
	var cs := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.3
	cap.height = 1.8
	cs.shape = cap
	b.add_child(cs)
	add_child(b)
	return b


func _ready() -> void:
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
	_body = _make_body()
	# Tramo previo EXACTO: callejón del Archivo -> arco D<->J ->
	# rodea el Nodo D por el este -> cámara D -> columnata este.
	_body.global_position = Vector3(40, 0, -31)
	print("SONDA inicio en ", _body.global_position)
	await _drive(Vector3(20, 0, -31), 500, "archivo->arco")
	await _drive(Vector3(22.5, 0, -24), 300, "rodea D este")
	await _drive(Vector3(12, 0, -20), 400, "camara D->columnata ESTE")
	print("SONDA FIN")
	get_tree().quit()


func _drive(target: Vector3, max_frames: int, nombre: String) -> void:
	var last_pos := _body.global_position
	var stuck := 0
	for i in max_frames:
		var to := target - _body.global_position
		to.y = 0.0
		if to.length() < 0.8:
			print("SONDA ", nombre, ": LLEGO en frame ", i, " pos ", _body.global_position)
			return
		var dir := to.normalized()
		_body.velocity = Vector3(dir.x * 4.0, -9.8, dir.z * 4.0)
		_body.move_and_slide()
		await get_tree().physics_frame
		if _body.global_position.distance_to(last_pos) < 0.001:
			stuck += 1
		else:
			stuck = 0
		last_pos = _body.global_position
		if i % 40 == 0 or stuck == 30:
			var col := ""
			if _body.get_slide_collision_count() > 0:
				var c := _body.get_slide_collision(0)
				var colnode := c.get_collider() as Node
				col = " colisiona con: %s (%s) en %s normal %s" % [
					colnode.name if colnode else "?",
					colnode.get_class() if colnode else "?",
					str(c.get_position()), str(c.get_normal())]
			print("SONDA ", nombre, " f", i, " pos ", _body.global_position,
				" dist ", snappedf(to.length(), 0.01), col)
		if stuck >= 30:
			print("SONDA ", nombre, ": ATASCADO en ", _body.global_position)
			return
	var rest := target - _body.global_position
	rest.y = 0.0
	print("SONDA ", nombre, ": FIN presupuesto, restan ", snappedf(rest.length(), 0.01),
		" pos ", _body.global_position)
