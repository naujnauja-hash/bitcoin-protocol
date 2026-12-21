extends Node3D
## CAPTURA DE LA MUESTRA DE ASPECTO — Zona H · EL MUELLE DE RECEPCIÓN.
##
## Fotografía el nivel 001 con el entorno REAL del nivel (sin subir la
## exposición en memoria: la muestra debe verse como se verá en juego)
## desde los encuadres del veredicto:
##   (a) el spawn del muelle (0, 44) mirando a la recepción de
##       MISS BUNNY (0, 30,5) a través de la boca del tabique;
##   (b) la galería suroeste mirando por el paso del rack R4 hacia la
##       recepción y el muelle;
##   (c) la recepción de cerca: la boca A<->H, su punto y su telón
##       (añadido con el vestido completo de la zona, Etapa 5).
## El maniquí del jugador se oculta (es un plano de arquitectura, como
## en las evidencias anteriores); todo lo demás queda vivo.
##
##   xvfb-run -a -s "-screen 0 1920x1080x24" \
##     godot --path . --resolution 1920x1080 \
##     res://tools/capture_muelle.tscn -- <dir_salida>

var _cam: Camera3D
var _out := "res://builds/evidencia-muestra-aspecto"


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_out = args[0]
	DirAccess.make_dir_recursive_absolute(_out)

	var level: Node = load("res://scenes/levels/level_01.tscn").instantiate()
	add_child(level)
	var player: Node = get_tree().get_first_node_in_group("player")
	if player:
		player.set_physics_process(false)
		(player as Node3D).visible = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	_cam = Camera3D.new()
	_cam.fov = 70.0
	add_child(_cam)
	_cam.current = true

	for i in 45:
		await get_tree().physics_frame

	# (a) Spawn → recepción.
	_place(Vector3(0, 2.05, 44.6), Vector3(-0.8, 1.15, 32.0))
	await _snap("01-spawn-a-recepcion.png")

	# (b) Galería suroeste → paso del rack → recepción y muelle.
	_place(Vector3(-21.5, 2.3, 28.6), Vector3(2.0, 0.9, 39.0))
	await _snap("02-galeria-al-muelle.png")

	# (c) La recepción: desde el borde sur de la sala, por la boca
	# A<->H, hacia el punto de MISS BUNNY y su telón en el corredor.
	_place(Vector3(1.6, 1.8, 35.8), Vector3(-0.3, 1.35, 29.0))
	await _snap("03-recepcion-telon.png")

	# (d) El muelle entero: desde su esquina noreste hacia la puerta
	# seccional, el polipasto y los palés (vestido de la Etapa 5).
	_place(Vector3(2.5, 2.4, 35.5), Vector3(-22.0, 2.2, 46.5))
	await _snap("04-muelle-puerta.png")

	# (e) La galería: estanterías, lámpara enjaulada y tubería del
	# muro oeste, con el banco de trabajo al fondo.
	_place(Vector3(-33.0, 2.1, 33.5), Vector3(-51.0, 1.4, 23.0))
	await _snap("05-galeria-oeste.png")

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
