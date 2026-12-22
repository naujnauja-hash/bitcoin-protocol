extends Node3D
## CAPTURA DE LA ZONA K VESTIDA — FOCO ESTÉTICO 100 %, partida
## estética de la Zona K (2026-12-22): evidencia comparable del
## vestido de LA TESORERÍA Y LA ESCLUSA al estándar AAA. Carga
## el nivel 001 real y fotografía la tesorería con su placa y
## el rack R3 vestido, la esclusa con el portal y sus
## coberturas, y la antesala con la puerta sellable E<->K.
## Uso: godot --path . res://tools/capture_zone_k.tscn -- <dir_salida>
## Exposición: la REAL del nivel (valores ILUM_* vigentes),
## sin duplicar ni aclarar el Environment.

var _out := "/tmp/bp_zone_k"
var _cam: Camera3D


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_out = args[0]
	DirAccess.make_dir_recursive_absolute(_out)

	var packed := load("res://scenes/levels/level_01.tscn") as PackedScene
	var level: Node = packed.instantiate()
	add_child(level)
	var player := get_tree().get_first_node_in_group("player") as Node3D
	if player:
		player.set_physics_process(false)
		player.global_position = Vector3(0, -50, 0)
	for i in 30:
		await get_tree().physics_frame

	_cam = Camera3D.new()
	add_child(_cam)
	_cam.fov = 70.0
	_cam.current = true

	# 1. La tesorería desde el arco D<->K: rack R3 vestido,
	# revestimiento este y la placa de la tesorería al fondo.
	_place(Vector3(30.5, 2.0, -24), Vector3(48, 1.4, -14))
	await _snap("00-tesoreria-desde-arco.png")

	# 2. La esclusa desde su puerta norte: portal del núcleo a
	# la izquierda, coberturas vestidas y extracción al fondo.
	_place(Vector3(40, 1.8, -6.5), Vector3(46, 1.4, 2))
	await _snap("01-esclusa-portal-extraccion.png")

	# 3. La antesala desde el paso K<->I, hacia la puerta
	# sellable E<->K y el tabique sur revestido.
	_place(Vector3(44, 1.8, 15.5), Vector3(31, 1.3, 10))
	await _snap("02-antesala-sellable.png")
	get_tree().quit(0)


func _place(pos: Vector3, target: Vector3) -> void:
	_cam.global_position = pos
	_cam.look_at(target, Vector3.UP)


func _snap(nombre: String) -> void:
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var err := img.save_png(_out + "/" + nombre)
	print("CAPTURE ", nombre, " err=", err, " size=", img.get_size())
