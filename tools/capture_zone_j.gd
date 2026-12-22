extends Node3D
## CAPTURA DE LA ZONA J VESTIDA — FOCO ESTÉTICO 100 %, partida
## estética de la Zona J (2026-12-21): evidencia comparable del
## vestido de EL ARCHIVO DE LA DEUDA al estándar AAA. Carga el
## nivel 001 real y fotografía el callejón sur con sus placas del
## kit, el callejón central entre filas de estanterías y la sala
## del Ledger con la puerta de bóveda del despacho.
## Uso: godot --path . res://tools/capture_zone_j.tscn -- <dir_salida>
## Exposición: la REAL del nivel (valores ILUM_* vigentes),
## sin duplicar ni aclarar el Environment.

var _out := "/tmp/bp_zone_j"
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

	# 1. El callejón sur desde el este: placas del kit y fila 1 vestida.
	_place(Vector3(42, 2.0, -30.2), Vector3(-25, 1.4, -34))
	await _snap("00-archivo-callejon-sur.png")

	# 2. El callejón central entre las filas 1 y 2, desde poniente.
	_place(Vector3(-44, 1.8, -36.9), Vector3(25, 1.3, -37.2))
	await _snap("01-archivo-callejon-central.png")

	# 3. La puerta de bóveda del despacho desde el callejón del
	# Nodo J, a través del hueco central de la fila 3 (la puerta
	# mira al sur, sobre ese callejón).
	_place(Vector3(5.5, 1.8, -40.5), Vector3(0, 1.6, -42.3))
	await _snap("02-archivo-ledger-boveda.png")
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
