extends Node3D
## Herramienta de captura genérica (solo preview, no es gameplay):
## carga cualquier escena de nivel y la fotografía con una cámara propia
## desde encuadres calculados: POV del spawn, vista amplia según el AABB
## del nivel y planos de los sujetos (jefe del bloque / Banco Central /
## dron). La exposición se sube SOLO en memoria, igual que en
## capture_preview.gd; el archivo del nivel no se toca.
## Uso: godot --path . res://tools/capture_generic.tscn -- <escena> <dir_salida>

var _cam: Camera3D
var _out := "/tmp/bp_generic"
var _scene := "res://scenes/levels/level_01.tscn"


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_scene = args[0]
	if args.size() >= 2:
		_out = args[1]
	DirAccess.make_dir_recursive_absolute(_out)

	var level: Node = load(_scene).instantiate()
	add_child(level)
	var player: Node = get_tree().get_first_node_in_group("player")
	if player:
		player.set_physics_process(false)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	var we := level.find_children("*", "WorldEnvironment", true, false)
	if not we.is_empty():
		var env: Environment = (we[0] as WorldEnvironment).environment.duplicate()
		env.ambient_light_energy = 3.2
		env.ambient_light_color = Color(0.55, 0.62, 0.78)
		env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
		env.adjustment_enabled = true
		env.adjustment_brightness = 1.15
		env.adjustment_contrast = 1.05
		env.adjustment_saturation = 1.05
		(we[0] as WorldEnvironment).environment = env

	# Paneles emisivos naranja: bajar su emisión solo en captura para que
	# no se quemen a amarillo (mismo ajuste que capture_preview.gd).
	for mi in level.find_children("*", "MeshInstance3D", true, false):
		var m := mi as MeshInstance3D
		var mat: Material = m.material_override
		if mat == null and m.mesh:
			mat = m.mesh.surface_get_material(0)
		if mat is StandardMaterial3D:
			var sm := mat as StandardMaterial3D
			if sm.emission_enabled:
				var ec: Color = sm.emission
				if ec.r > 0.8 and ec.g > 0.3 and ec.g < 0.85 and ec.b < 0.35:
					var dup := sm.duplicate() as StandardMaterial3D
					dup.emission_energy_multiplier = 1.1
					m.material_override = dup

	_cam = Camera3D.new()
	_cam.fov = 70.0
	add_child(_cam)
	_cam.current = true

	for i in 30:
		await get_tree().physics_frame

	await _take_shots(level, player)
	get_tree().quit()


func _place(pos: Vector3, target: Vector3) -> void:
	_cam.global_position = pos
	_cam.look_at(target, Vector3.UP)


func _snap(name: String) -> void:
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var path := _out.path_join(name)
	var err := img.save_png(path)
	print("CAPTURE ", path, " err=", err, " size=", img.get_size())


func _level_aabb(level: Node) -> AABB:
	var box := AABB()
	var first := true
	for mi in level.find_children("*", "MeshInstance3D", true, false):
		var m := mi as MeshInstance3D
		if m.mesh == null:
			continue
		var ga: AABB = m.global_transform * m.get_aabb()
		if first:
			box = ga
			first = false
		else:
			box = box.merge(ga)
	return box


func _find_by_script(level: Node, fragments: Array) -> Node3D:
	for n in level.find_children("*", "Node3D", true, false):
		var s: Script = (n as Node).get_script()
		if s:
			for f in fragments:
				if s.resource_path.find(String(f)) >= 0:
					return n as Node3D
	return null


func _subject_shot(subject: Node3D, center: Vector3, name: String) -> void:
	var sp: Vector3 = subject.global_position
	var dir: Vector3 = center - sp
	dir.y = 0.0
	if dir.length() < 0.5:
		dir = Vector3(1, 0, 1)
	dir = dir.normalized()
	# Cámara entre el sujeto y el centro, ligeramente lateral y elevada.
	var side := Vector3(-dir.z, 0, dir.x)
	var pos: Vector3 = sp + dir * 5.5 + side * 1.6 + Vector3(0, 2.1, 0)
	_place(pos, sp + Vector3(0, 1.3, 0))
	await _snap(name)


func _take_shots(level: Node, player: Node) -> void:
	var box := _level_aabb(level)
	var center: Vector3 = box.get_center()
	var floor_y: float = box.position.y
	print("AABB pos=", box.position, " size=", box.size, " center=", center)

	# 1. POV desde el spawn del jugador hacia el centro del nivel.
	if player:
		var pp: Vector3 = (player as Node3D).global_position
		_place(pp + Vector3(0, 1.7, 0), Vector3(center.x, floor_y + 1.6, center.z))
		await _snap("01-pov-spawn.png")

	# 2. Vista amplia: sobre el centro, desplazada hacia +Z, mirando al fondo.
	var wide_y: float = floor_y + minf(8.0, box.size.y * 0.6)
	_place(Vector3(center.x, wide_y, center.z + box.size.z * 0.33),
		Vector3(center.x, floor_y + 1.0, center.z - box.size.z * 0.25))
	await _snap("02-amplia.png")

	# Dejar patrullar a los enemigos unos segundos.
	for i in 180:
		await get_tree().physics_frame

	# 3. Sujeto principal: jefe del bloque si existe; si no, el Banco Central.
	var boss := _find_by_script(level, ["harvest_lord", "oil_king", "bank_boss", "arms_broker", "broadcaster"])
	var bank := get_tree().get_first_node_in_group("central_bank") as Node3D
	if boss:
		print("BOSS ", boss.name, " at ", boss.global_position)
		await _subject_shot(boss, center, "03-jefe.png")
	elif bank:
		print("BANK at ", bank.global_position)
		await _subject_shot(bank, center, "03-banco-central.png")

	# 4. Sujeto secundario: el Banco si el principal fue el jefe; si no, un dron.
	if boss and bank:
		await _subject_shot(bank, center, "04-banco-central.png")
	else:
		var drones := get_tree().get_nodes_in_group("electronic_enemies")
		if not drones.is_empty():
			var d := drones[0] as Node3D
			print("DRONE at ", d.global_position)
			await _subject_shot(d, center, "04-dron.png")

	# 5. Contraplano bajo desde la esquina opuesta.
	_place(Vector3(center.x - box.size.x * 0.32, floor_y + 2.0, center.z - box.size.z * 0.32),
		Vector3(center.x, floor_y + 2.2, center.z))
	await _snap("05-contraplano.png")
