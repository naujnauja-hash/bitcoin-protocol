extends Node3D
## Herramienta de captura para el diagnóstico de iluminación del
## Bloque 001 (2026-12-21): fotografía el nivel TAL CUAL se juega,
## con el Environment de la escena intacto (sin subir exposición en
## memoria, a diferencia de capture_generic/capture_tp), desde seis
## encuadres FIJOS — los puntos donde un jugador nota la oscuridad —
## para comparar ANTES/DESPUÉS con el mismo encuadre exacto.
## Imprime además la luminancia media y el % de píxeles casi negros
## de cada captura (medido sobre una copia reducida a 160×90), para
## que el diagnóstico sea un número y no una impresión.
## El Banco Central y el jugador se congelan: el encuadre no depende
## de la patrulla y el antes/después es comparable píxel a píxel.
## Uso: godot --path . --rendering-method gl_compatibility \
##   res://tools/capture_iluminacion.tscn -- <dir_salida>

var _cam: Camera3D
var _out := "/tmp/bp_iluminacion"

# Encuadres fijos: [nombre, posición de cámara, objetivo].
const SHOTS := [
	["01-zona-h-recepcion.png", Vector3(0, 1.7, 44), Vector3(0, 1.6, 29)],
	["02-pasillo-a.png", Vector3(0, 1.7, 30), Vector3(0, 1.4, 15)],
	["03-sala-b-servidores.png", Vector3(-12.5, 1.7, -17.5), Vector3(-21, 1.2, -24)],
	["04-sala-central-fg.png", Vector3(0, 1.7, 7), Vector3(0, 1.8, -25)],
	["05-archivo-j.png", Vector3(19, 1.7, -33.5), Vector3(28.5, 1.2, -42)],
	["06-tesoreria-k.png", Vector3(36, 1.7, 3), Vector3(51, 1.4, -3)],
]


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
		# Fuera de encuadre: el jugador nace en el spawn de la Zona H y
		# su cuerpo tapa la primera captura; se le aparca al sur del
		# nivel, congelado, igual en el antes y en el después.
		(player as Node3D).global_position = Vector3(0, 0, 75)
	var bank := get_tree().get_first_node_in_group("central_bank")
	if bank:
		bank.set_physics_process(false)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	_cam = Camera3D.new()
	_cam.fov = 70.0
	add_child(_cam)
	_cam.current = true

	for i in 30:
		await get_tree().physics_frame

	for s in SHOTS:
		_place(s[1], s[2])
		await _snap(s[0])
	get_tree().quit()


func _place(pos: Vector3, target: Vector3) -> void:
	_cam.global_position = pos
	_cam.look_at(target, Vector3.UP)


func _snap(png_name: String) -> void:
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var path := _out.path_join(png_name)
	var err := img.save_png(path)
	print("CAPTURE ", path, " err=", err, " size=", img.get_size())
	# Medición objetiva: luminancia media y % de píxeles casi negros
	# sobre una copia reducida (la imagen guardada no se altera).
	var small := img.duplicate() as Image
	small.resize(160, 90, Image.INTERPOLATE_BILINEAR)
	var sum := 0.0
	var dark := 0
	var n := 0
	for y in small.get_height():
		for x in small.get_width():
			var c := small.get_pixel(x, y)
			var l := 0.2126 * c.r + 0.7152 * c.g + 0.0722 * c.b
			sum += l
			if l < 0.05:
				dark += 1
			n += 1
	print("LUMA ", png_name, " media=", snappedf(sum / float(n), 0.0001),
		" casi_negros=", snappedf(100.0 * float(dark) / float(n), 0.1), "%")
