extends Node3D
## Herramienta de captura del TRAMO DE LLEGADA (solo preview, no
## es gameplay): fotografía la escena arrival_001 desde los
## encuadres del documento del tramo — el inicio con el puesto
## de Miss Bunny, la calle con sus charcos, el portón desde la
## plaza, el Salón Redondo con su globo y la puerta del Banco.
## La exposición se sube SOLO en memoria, igual que en
## capture_generic.gd; el archivo de la escena no se toca.
## Uso: godot --path . res://tools/capture_arrival_001.tscn -- <dir_salida>

var _cam: Camera3D
var _out := "/tmp/bp_llegada"


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_out = args[0]
	DirAccess.make_dir_recursive_absolute(_out)

	var level: Node = load("res://scenes/levels/arrival_001.tscn").instantiate()
	add_child(level)
	var player: Node = get_tree().get_first_node_in_group("player")
	if player:
		player.set_physics_process(false)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	var we := level.find_children("*", "WorldEnvironment", true, false)
	if not we.is_empty():
		var env: Environment = (we[0] as WorldEnvironment).environment.duplicate()
		env.ambient_light_energy = 2.3
		env.ambient_light_color = Color(0.55, 0.62, 0.78)
		env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
		env.adjustment_enabled = true
		env.adjustment_brightness = 1.15
		env.adjustment_contrast = 1.05
		env.adjustment_saturation = 1.05
		(we[0] as WorldEnvironment).environment = env

	_cam = Camera3D.new()
	_cam.fov = 70.0
	add_child(_cam)
	_cam.current = true

	for i in 30:
		await get_tree().physics_frame

	# 1. El inicio: el puesto de Miss Bunny en la entrada de todo.
	_place(Vector3(-1.5, 1.9, 61.5), Vector3(-8.5, 1.8, 57.6))
	await _snap("01-inicio-miss-bunny.png")
	# 2. La calle deteriorada con los charcos del camino.
	_place(Vector3(3.5, 1.7, 57.0), Vector3(-2.0, 0.3, 43.0))
	await _snap("02-calle-agua.png")
	# 3. El portón desde la plaza de control.
	_place(Vector3(6.5, 2.3, 30.0), Vector3(0, 7.5, 12.0))
	await _snap("03-porton-plaza.png")
	# 4. El Salón Redondo: el globo y el anillo de colosos.
	_place(Vector3(5.5, 2.6, -13.5), Vector3(0, 4.2, -32.0))
	await _snap("04-salon-globo.png")
	# 5. La puerta del Banco con su placa, entre los colosos.
	_place(Vector3(0, 2.6, -41.0), Vector3(0, 4.0, -53.0))
	await _snap("05-puerta-banco.png")

	get_tree().quit()


func _place(pos: Vector3, target: Vector3) -> void:
	_cam.global_position = pos
	_cam.look_at(target, Vector3.UP)


func _snap(snap_name: String) -> void:
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var path := _out.path_join(snap_name)
	var err := img.save_png(path)
	print("CAPTURE ", path, " err=", err, " size=", img.get_size())
