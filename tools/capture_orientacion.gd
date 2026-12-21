extends Node3D
## Herramienta de captura de la ORIENTACIÓN del cuerpo (arreglo
## del «moonwalk», playtest v13): cámara externa que se coloca
## sobre la propia trayectoria del jugador real mientras corre
## en línea recta — una toma desde atrás (se le ve la espalda
## alejándose) y otra desde delante (se le ve el frente
## viniendo hacia la cámara). Con el defecto, la toma desde
## delante mostraba la espalda acercándose.
## Uso: godot --path . res://tools/capture_orientacion.tscn -- <dir_salida>
##
## Exposición: igual que capture_tp, se duplica el Environment
## con más luz SOLO en memoria para que la evidencia se vea;
## la escena real no se toca. El Banco se congela en su sitio.

var _player: CharacterBody3D
var _level: Node
var _out := "/tmp/bp_orientacion"
var _cam: Camera3D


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

	# Exposición de captura (solo en memoria, ver cabecera).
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

	for i in 30:
		await get_tree().physics_frame

	_cam = Camera3D.new()
	add_child(_cam)
	_cam.current = true
	var spawn := _player.global_position

	# 1. Alejándose: se le deja correr 1,15 s hacia el
	# interior (detrás del spawn hay pared: la cámara no
	# puede retroceder más que el propio spawn) y la cámara
	# queda sobre la trayectoria ya corrida, detrás de él;
	# se le ve la espalda.
	await _correr_colocar_y_fotografiar(-5.0, 69, 18, "01-corriendo-alejandose.png")

	# De vuelta al spawn para la segunda toma.
	_player.global_position = spawn
	_player.velocity = Vector3.ZERO
	for i in 20:
		await get_tree().physics_frame

	# 2. Hacia la cámara: la cámara queda sobre la trayectoria
	# que le queda por correr, delante de él; se le ve el
	# frente acercándose.
	await _correr_colocar_y_fotografiar(6.5, 21, 21, "02-corriendo-hacia-camara.png")

	get_tree().quit()


## Corre `frames_previos` frames, coloca la cámara a
## `distancia` metros del jugador sobre su dirección de
## viaje (negativa = detrás, positiva = delante), corre
## `frames_despues` frames más y fotografía.
func _correr_colocar_y_fotografiar(distancia: float, frames_previos: int,
		frames_despues: int, nombre: String) -> void:
	Input.action_press("move_forward")
	Input.action_press("run")
	for i in frames_previos:
		await get_tree().physics_frame
	var vel := _player.velocity
	vel.y = 0.0
	var dir := vel.normalized()
	_cam.global_position = _player.global_position + dir * distancia + Vector3(0.0, 1.6, 0.0)
	_cam.look_at(_player.global_position + Vector3(0.0, 1.0, 0.0), Vector3.UP)
	for i in frames_despues:
		await get_tree().physics_frame
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var path := _out.path_join(nombre)
	var err := img.save_png(path)
	print("CAPTURE ", path, " err=", err, " size=", img.get_size())
	Input.action_release("run")
	Input.action_release("move_forward")
	for i in 10:
		await get_tree().physics_frame
