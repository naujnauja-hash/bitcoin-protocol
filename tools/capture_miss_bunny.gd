extends Node3D
## Herramienta de captura de MISS BUNNY (Paso 4): carga el nivel
## real y la fotografía en su recepción de la Zona H. La primera
## toma es la cámara del jugador desde el muelle (lo que él ve
## al llegar: su silueta contra el telón); las demás usan una
## cámara directora para encuadrarla a ELLA — de frente con el
## telón, el ojo-vórtice tragándose un disparo y la máscara de
## cerca ya en escena — porque la cámara al hombro la tapa con
## el cuerpo del propio jugador.
## Uso: godot --path . res://tools/capture_miss_bunny.tscn -- <dir_salida>
##
## Exposición: igual que capture_tp, se duplica el Environment
## con más luz SOLO en memoria para que la evidencia se vea; la
## escena real no se toca. El Banco se congela para que la
## captura sea estable.

var _player: Node3D
var _level: Node
var _cam: Camera3D
var _out := "/tmp/bp_miss_bunny"
var _suelo_y := 0.0


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_out = args[0]
	DirAccess.make_dir_recursive_absolute(_out)

	_level = load("res://scenes/levels/level_01.tscn").instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	var bank := get_tree().get_first_node_in_group("central_bank")
	if bank:
		bank.set_physics_process(false)
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		(d as Node).set_physics_process(false)

	var we := _level.find_children("*", "WorldEnvironment", true, false)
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
	_cam.fov = 55.0
	add_child(_cam)

	for i in 30:
		await get_tree().physics_frame
	_suelo_y = _player.global_position.y

	await _take_shots()
	get_tree().quit()


func _esperar(segundos: float) -> void:
	var t := 0.0
	while t < segundos:
		await get_tree().process_frame
		t += get_process_delta_time()


func _snap(nombre: String) -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	var img := get_viewport().get_texture().get_image()
	var path := _out.path_join(nombre)
	var err := img.save_png(path)
	print("CAPTURA ", nombre, " -> ", path, " err=", err)


func _encuadrar(pos: Vector3, mira: Vector3) -> void:
	_cam.global_position = pos
	_cam.look_at(mira, Vector3.UP)
	if not _cam.current:
		_cam.current = true


func _take_shots() -> void:
	# 1. La llegada real: la cámara del jugador desde el muelle
	# y ella ya esperando, recortada contra el telón rojo.
	_player.set_camera_look(0.0, 0.06)
	await _esperar(0.6)
	await _snap("01-recepcion-desde-el-muelle.png")
	# 2. De frente (cámara directora): la figura entera tras el
	# telón — máscara con orejas, corsé, falda de capas.
	_player.global_position = Vector3(0, _suelo_y, 34.5)
	_encuadrar(Vector3(1.7, 1.65, 34.4), Vector3(0, 1.22, 30.5))
	await _esperar(0.7)
	await _snap("02-recepcion-de-frente.png")
	# 3. El ojo-vórtice: dos disparos del jugador (a 4 m, con su
	# mira real) y el agujero abierto en su ojo al segundo.
	_encuadrar(Vector3(0.75, 1.62, 32.9), Vector3(0, 1.58, 30.5))
	_level.call("_try_peacemaker_fire")
	await _esperar(0.35)
	_level.call("_try_peacemaker_fire")
	await _esperar(0.30)
	await _snap("03-ojo-vortice.png")
	# 4. De cerca, ya en escena: el jugador entra en su espacio,
	# ella da su paso de bienvenida y la máscara llena el plano.
	_player.global_position = Vector3(0, _suelo_y, 32.3)
	_encuadrar(Vector3(0.62, 1.64, 32.15), Vector3(0, 1.55, 30.9))
	await _esperar(1.5)
	await _snap("04-mascara-de-cerca.png")
