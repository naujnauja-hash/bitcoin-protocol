extends Node3D
## Herramienta de captura (solo preview, no es gameplay):
## carga la escena real level_01 y fotografía / filma con una cámara propia.
## Uso: godot --path . res://tools/capture_preview.tscn -- shots|video <dir_salida>

var _cam: Camera3D
var _enemy: Node3D
var _out := "/tmp/bp_preview"
var _mode := "shots"


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_mode = args[0]
	if args.size() >= 2:
		_out = args[1]
	DirAccess.make_dir_recursive_absolute(_out)

	var level: Node = load("res://scenes/levels/level_01.tscn").instantiate()
	add_child(level)
	_enemy = get_tree().get_first_node_in_group("central_bank")
	var player: Node = get_tree().get_first_node_in_group("player")
	if player:
		player.set_physics_process(false)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	# Exposición SOLO para la captura (la escena real es muy oscura en foto):
	# se duplica el Environment en memoria, el archivo del nivel no se toca.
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

	# Panel naranja: bajar su emisión solo en captura para que no se queme a amarillo.
	for mi in level.find_children("*", "MeshInstance3D", true, false):
		var m := mi as MeshInstance3D
		if m.global_position.distance_to(Vector3(0, 4, -27.9)) < 0.5 and m.mesh:
			var mat := m.mesh.surface_get_material(0)
			if mat is StandardMaterial3D:
				var dup := (mat as StandardMaterial3D).duplicate() as StandardMaterial3D
				dup.emission_energy_multiplier = 1.1
				m.material_override = dup

	_cam = Camera3D.new()
	_cam.fov = 70.0
	add_child(_cam)
	_cam.current = true

	# Dejar que la patrulla arranque y la navegación se sincronice.
	for i in 30:
		await get_tree().physics_frame

	if _mode == "video":
		await _record_video()
	else:
		await _take_shots()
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


func _take_shots() -> void:
	# 1. Corredor de entrada mirando hacia la sala y el panel naranja.
	_place(Vector3(0, 1.7, 26.5), Vector3(0, 2.4, -20))
	await _snap("01-corredor-entrada.png")

	# 2. Vista amplia de la sala: escala, columnas, panel.
	_place(Vector3(0, 8.0, 15), Vector3(0, 0.5, -24))
	await _snap("02-sala-amplia.png")

	# Esperar a que el Banco Central avance patrullando (~4 s más).
	for i in 240:
		await get_tree().physics_frame
	var ep: Vector3 = _enemy.global_position
	print("ENEMY POS ", ep)
	# 3. Enemigo patrullando, plano medio con la sala detrás.
	_place(ep + Vector3(-5.5, 2.2, 6.5), ep + Vector3(0, 1.2, 0))
	await _snap("03-banco-central-patrulla.png")

	# 4. Plano cercano: cámara frente a su ojo rojo, según su orientación.
	ep = _enemy.global_position
	var fwd: Vector3 = -_enemy.global_transform.basis.z
	fwd.y = 0.0
	fwd = fwd.normalized()
	var side := Vector3(-fwd.z, 0, fwd.x)
	_place(ep + fwd * 4.2 + side * 1.4 + Vector3(0, 1.7, 0), ep + Vector3(0, 1.35, 0))
	await _snap("04-banco-central-cerca.png")

	# 5. Nodo F (Core Terminal) frente al panel naranja, con racks a los lados.
	_place(Vector3(3.5, 1.7, -19.5), Vector3(0, 1.3, -25.2))
	await _snap("05-nodo-core-terminal.png")

	# 6. Un dron Scout patrullando (posición real en ese instante).
	var drones := get_tree().get_nodes_in_group("electronic_enemies")
	if not drones.is_empty():
		var dp: Vector3 = (drones[0] as Node3D).global_position
		_place(dp + Vector3(3.5, 0.8, 4.5), dp)
		await _snap("06-dron-scout.png")

	# 7. Puerta de escape del este, todavía cerrada (luz roja).
	_place(Vector3(20.5, 1.8, 3.5), Vector3(27.2, 2.2, 0))
	await _snap("07-puerta-escape.png")


func _record_video() -> void:
	# Recorrido de ~15 s a 30 fps: corredor -> sala -> giro hacia la patrulla.
	var fps := 30
	var duration := 15.0
	var total := int(fps * duration)
	# Puntos clave (posición, objetivo) interpolados con suavizado.
	var keys := [
		[0.0, Vector3(0, 1.7, 30.5), Vector3(0, 1.9, 0)],
		[4.0, Vector3(0, 1.7, 19.0), Vector3(0, 2.2, -20)],
		[7.0, Vector3(2.5, 2.0, 10.0), Vector3(-4, 2.5, -24)],
		[10.0, Vector3(4, 2.4, -2.0), Vector3(-8, 1.8, -22)],
		[12.5, Vector3(0, 2.3, -8.0), Vector3(-14, 1.5, -22)],
		[15.0, Vector3(-6, 2.2, -13.0), Vector3(-12, 1.2, -23)],
	]
	for frame in total:
		var t := float(frame) / fps
		var a: Array = keys[0]
		var b: Array = keys[keys.size() - 1]
		for k in keys.size() - 1:
			if t >= keys[k][0] and t <= keys[k + 1][0]:
				a = keys[k]
				b = keys[k + 1]
				break
		var span: float = maxf(b[0] - a[0], 0.001)
		var u := clampf((t - a[0]) / span, 0.0, 1.0)
		u = u * u * (3.0 - 2.0 * u)
		var target: Vector3 = a[2].lerp(b[2], u)
		if t > 9.0 and _enemy:
			var w := clampf((t - 9.0) / 3.0, 0.0, 1.0)
			w = w * w * (3.0 - 2.0 * w)
			target = target.lerp(_enemy.global_position + Vector3(0, 1.2, 0), w)
		_place(a[1].lerp(b[1], u), target)
		# Dos frames de física por frame de video = tiempo real a 30 fps.
		await get_tree().physics_frame
		await get_tree().physics_frame
		await RenderingServer.frame_post_draw
		var img := get_viewport().get_texture().get_image()
		img.save_png(_out.path_join("frame_%04d.png" % frame))
	print("VIDEO FRAMES DONE ", total)
