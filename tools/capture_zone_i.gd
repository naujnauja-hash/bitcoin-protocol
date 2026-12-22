extends Node3D
## CAPTURA DE LA ZONA I VESTIDA — FOCO ESTÉTICO 100 %, partida
## estética 2 (2026-12-21): evidencia comparable del vestido de
## LA CISTERNA al estándar AAA. Carga el nivel 001 real y
## fotografía el vaso desde la puerta del muelle, la pasarela con
## su zona oscura y el panel del cuarto de bombas.
## Uso: godot --path . res://tools/capture_zone_i.tscn -- <dir_salida>
## Exposición: la REAL del nivel (valores ILUM_* vigentes),
## sin duplicar ni aclarar el Environment.

var _out := "/tmp/bp_zone_i"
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

	# 1. El vaso desde la puerta H<->I del muelle (z ~ 42).
	_place(Vector3(10, 1.8, 43), Vector3(30, 1.6, 27))
	await _snap("00-cisterna-desde-muelle.png")

	# 2. La pasarela y su zona oscura desde el sureste del vaso.
	_place(Vector3(45, 2.4, 45), Vector3(29, 2.0, 35))
	await _snap("01-cisterna-pasarela.png")

	# 3. El cuarto de bombas y su placa desde su puerta.
	_place(Vector3(14, 1.7, 22.5), Vector3(11, 1.2, 17.2))
	await _snap("02-cisterna-cuarto-bombas.png")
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
