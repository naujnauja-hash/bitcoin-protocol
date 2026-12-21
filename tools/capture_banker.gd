extends Node3D
## Herramienta de captura de LA APARICIÓN DE THE BANKER
## (solo evidencia): carga el nivel real, dispara la
## presentación con su detonante real (un nodo tocado y el
## jugador dentro de J, lejos y quieto) y la fotografía
## DESDE EL CALLEJÓN NORTE — el teatro de la escena — con
## tres encuadres: la puerta abriéndose con su silueta, el
## paseo hacia el este (la barriga y los pies liderando la
## marcha: la prueba visual contra el «moonwalk») y la
## cuenta ante su puerta vista de perfil.
## Uso: godot --path . res://tools/capture_banker.tscn -- <dir_salida>
##
## Exposición: igual que capture_tp, se duplica el
## Environment con más luz SOLO en memoria para que la
## evidencia se vea; la escena real no se toca. El Banco se
## congela en su sitio para que la captura sea estable.
## time_scale 3: la escena corre íntegra, tres veces más
## rápido, porque el render por software es lento.

var _out := "/tmp/bp_banker"
var _pres: BankerPresentation
var _body: BankerVisual
var _cam: Camera3D


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_out = args[0]
	DirAccess.make_dir_recursive_absolute(_out)

	var packed := load("res://scenes/levels/level_01.tscn") as PackedScene
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame

	var bank := get_tree().get_first_node_in_group("central_bank")
	if bank:
		(bank as Node).process_mode = Node.PROCESS_MODE_DISABLED
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		(d as Node).process_mode = Node.PROCESS_MODE_DISABLED

	var we: Array[Node] = level.find_children("*", "WorldEnvironment", true, false)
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

	_cam = Camera3D.new()
	add_child(_cam)
	_cam.current = true

	_pres = level.get_node_or_null("BankerPresentation") as BankerPresentation
	_pres.time_scale = 3.0
	_body = _pres.get_node_or_null("BankerBody") as BankerVisual

	# El detonante real: el jugador entra en J (lejos, al
	# oeste) y un nodo ya fue tocado.
	var player := get_tree().get_first_node_in_group("player") as Node3D
	player.global_position = Vector3(-40.0, 0.5, -31.0)
	var node_b := get_tree().get_first_node_in_group("bitcoin_nodes") as Node
	node_b.emit_signal("hacking_started", node_b)

	# 1. La puerta se abre y su silueta está en el vano:
	# cámara en el callejón, mirando al oeste hacia la puerta.
	_mira(Vector3(8.0, 1.9, -40.6), Vector3(0.0, 1.3, -42.3))
	await _until(func() -> bool:
		return _pres.is_playing() and _body.visible and _body.position.z > -44.6, 60 * 30)
	await _snap("00-banker-puerta.png")
	# 2. El paseo: camina hacia el este por el callejón norte,
	# hacia la cámara — el frente lidera la marcha.
	_mira(Vector3(13.5, 1.8, -40.9), Vector3(4.0, 1.1, -41.4))
	await _until(func() -> bool:
		return _body.visible and _body.position.x > 5.0, 60 * 30)
	await _snap("01-banker-paseo.png")
	# 3. La cuenta ante su puerta, de perfil desde el este.
	_mira(Vector3(5.2, 1.8, -41.6), Vector3(0.0, 1.2, -40.8))
	await _until(func() -> bool:
		return _body.current_state() == "Count", 60 * 30)
	await _snap("02-banker-cuenta.png")
	print("CAPTURE BANKER fin -> ", _out)
	get_tree().quit()


func _mira(desde: Vector3, hacia: Vector3) -> void:
	_cam.position = desde
	_cam.look_at(hacia, Vector3.UP)


func _until(cond: Callable, max_frames: int) -> void:
	for i in max_frames:
		if bool(cond.call()):
			return
		await get_tree().physics_frame


func _snap(nombre: String) -> void:
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var path := _out.path_join(nombre)
	var err := img.save_png(path)
	print("CAPTURE ", path, " err=", err, " size=", img.get_size())
