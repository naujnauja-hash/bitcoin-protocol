extends Node3D
## Herramienta de captura del PROTOTIPO de tercera persona (solo preview):
## carga el nivel real y fotografía/filma DESDE la cámara del jugador,
## conduciéndolo con acciones de entrada simuladas.
## Uso: godot --path . res://tools/capture_tp.tscn -- shots|video <dir_salida>
##
## Exposición: igual que capture_preview, se duplica el Environment con
## más luz SOLO en memoria para que la evidencia se vea; la escena real
## no se toca (queda declarado en el reporte de la sesión).
## El Banco y los drones se congelan en su sitio para que la captura sea
## estable; el jugador se mueve de verdad, con su física y su animación.

var _player: Node3D
var _level: Node
var _out := "/tmp/bp_tp"
var _mode := "shots"


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_mode = args[0]
	if args.size() >= 2:
		_out = args[1]
	DirAccess.make_dir_recursive_absolute(_out)

	_level = load("res://scenes/levels/level_01.tscn").instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	# Enemigos quietos y visibles, sin interrumpir la captura.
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

	if _mode == "video":
		await _record_video()
	else:
		await _take_shots()
	get_tree().quit()


func _wait(sec: float) -> void:
	var frames := int(sec * 60.0)
	for i in frames:
		await get_tree().physics_frame


func _snap(name: String) -> void:
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var path := _out.path_join(name)
	var err := img.save_png(path)
	print("CAPTURE ", path, " err=", err, " size=", img.get_size())


func _take_shots() -> void:
	# 1. Reposo en la entrada: el infiltrado de espaldas, parche ₿ visible.
	await _snap("01-tp-reposo.png")
	# 2. Caminando hacia la sala (mitad del ciclo de marcha).
	Input.action_press("move_forward")
	await _wait(0.45)
	await _snap("02-tp-caminando.png")
	# 3. Corriendo.
	Input.action_press("run")
	await _wait(0.8)
	await _snap("03-tp-corriendo.png")
	Input.action_release("run")
	Input.action_release("move_forward")
	# 4. Agachado / sigilo.
	Input.action_press("crouch")
	Input.action_press("move_forward")
	await _wait(0.7)
	await _snap("04-tp-agachado.png")
	Input.action_release("move_forward")
	Input.action_release("crouch")
	# 5. Postura de carga (API del Arsenal): cámara a tres cuartos para
	# ver los brazos al frente.
	_player.set_camera_look(-0.85, 0.1)
	var visual = _player.get_node_or_null("Visual")
	if visual and visual.has_method("set_charging"):
		visual.set_charging(true)
	await _wait(1.1)
	await _snap("05-tp-carga.png")
	if visual and visual.has_method("set_charging"):
		visual.set_charging(false)
	_player.set_camera_look(0.0, 0.14)
	# 6. Escondite: junto al armario oeste y, ya dentro, cámara cerrada.
	var locker = null
	for s in get_tree().get_nodes_in_group("hiding_spots"):
		if String(s.get("spot_type")) == "locker":
			locker = s
			break
	_player.global_position = locker.global_position + Vector3(0, 0.95, 1.6)
	await _wait(0.4)
	await _snap("06-tp-junto-armario.png")
	_level._try_interact()
	await _wait(1.3)
	await _snap("07-tp-escondido-camara-cerrada.png")
	_level._try_interact()


func _record_video() -> void:
	# Recorrido de ~12 s a 30 fps desde la cámara del jugador:
	# caminar -> correr -> agacharse y avanzar -> recuperar la postura.
	var fps := 30
	var total := fps * 12
	for frame in total:
		var t := float(frame) / fps
		if frame == 0:
			Input.action_press("move_forward")
		if t >= 3.0 and t < 3.1:
			Input.action_press("run")
		if t >= 6.0 and t < 6.1:
			Input.action_release("run")
			Input.action_press("crouch")
		if t >= 9.0 and t < 9.1:
			Input.action_release("crouch")
		if t >= 10.5 and t < 10.6:
			_player.set_camera_look(-0.7, 0.12)
		await get_tree().physics_frame
		await get_tree().physics_frame
		await RenderingServer.frame_post_draw
		var img := get_viewport().get_texture().get_image()
		img.save_png(_out.path_join("frame_%04d.png" % frame))
	Input.action_release("move_forward")
	print("VIDEO FRAMES DONE ", total)
