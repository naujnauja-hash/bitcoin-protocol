extends Node3D
## CAPTURA DEL PARCHE VISUAL DE LA GUÍA (2026-12-22) — evidencia
## comparable de la integración del parche visual externo en la
## rama estetica/parche-guia-visual-2026-12-22: los mismos 6
## puntos de vista del informe de la guía (Zona H recepción,
## pasillo A, sala B servidores, sala central F-G, archivo J,
## tesorería K) más un plano del medallón de la Zona G.
## Uso: godot --path . res://tools/capture_parche_guia.tscn -- <dir_salida>
## Exposición: la REAL del nivel (valores ILUM_* vigentes),
## sin duplicar ni aclarar el Environment.

var _out := "/tmp/bp_parche_guia"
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

	# 1. Zona H · la recepción desde el muelle (spawn del jugador).
	_place(Vector3(0, 1.7, 42.5), Vector3(0, 1.4, 16))
	await _snap("01-zona-h-recepcion.png")

	# 2. Pasillo de acceso al núcleo, mirando a la sala central.
	_place(Vector3(0, 1.7, 34), Vector3(0, 1.5, -4))
	await _snap("02-pasillo-a.png")

	# 3. Sala B · servidores del Nodo B (racks del muro norte).
	_place(Vector3(-13, 1.8, -15), Vector3(-22, 1.2, -26))
	await _snap("03-sala-b-servidores.png")

	# 4. Sala central F-G desde el sur (el medallón queda en el
	# primer plano inferior, en (0, 0, 5.5)).
	_place(Vector3(0, 1.7, 17.5), Vector3(0, 1.6, -12))
	await _snap("04-sala-central-fg.png")

	# 5. Archivo J · el archivo de la deuda entre estanterías.
	_place(Vector3(-13, 1.8, -33), Vector3(12, 1.2, -47))
	await _snap("05-archivo-j.png")

	# 6. Tesorería K desde el arco D<->K (mismo encuadre que
	# tools/capture_zone_k.gd).
	_place(Vector3(30.5, 2.0, -24), Vector3(48, 1.4, -14))
	await _snap("06-tesoreria-k.png")

	# 7. El medallón de la Zona G de cerca: tras el parche debe
	# leerse plano sobre el suelo y pequeño (radio 0.9).
	_place(Vector3(3.2, 1.7, 10.5), Vector3(0, 0.1, 5.5))
	await _snap("07-medallon-zona-g.png")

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
