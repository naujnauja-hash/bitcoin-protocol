extends Node3D
## CAPTURA DEL BANKER EN PERSECUCIÓN — FOCO ESTÉTICO 100 %,
## partida 1 (2026-12-21): evidencia comparable de la entidad
## que persigue ya vestida como The Banker. Carga el nivel
## 001 real, avista al jugador por el canal declarado
## (player_spotted) y fotografía a la entidad en marcha:
## una vista frontal (el frente, la barriga, la cadena y las
## tarjetas liderando) y una vista trasera de persecución
## (lo que el jugador ve cuando huye).
## Uso: godot --path . res://tools/capture_banker_chase.tscn -- <dir_salida>
## Exposición: la REAL del nivel (valores ILUM_* vigentes),
## sin duplicar ni aclarar el Environment.

var _out := "/tmp/bp_banker_chase"
var _cam: Camera3D


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_out = args[0]
	DirAccess.make_dir_recursive_absolute(_out)

	var packed := load("res://scenes/levels/level_01.tscn") as PackedScene
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame

	_cam = Camera3D.new()
	add_child(_cam)
	_cam.current = true

	var bank := get_tree().get_first_node_in_group("central_bank") as Node3D
	var player := get_tree().get_first_node_in_group("player") as Node3D
	if bank == null or player == null:
		get_tree().quit(1)
		return
	# El jugador, quieto al sur de la cámara norte; el Banco
	# lo avista por su canal y la persecución arranca.
	player.global_position = bank.global_position + Vector3(0.0, 0.5, 14.0)
	bank.call("player_spotted", player.global_position)

	# Espera a que el cuerpo esté en Walk y en marcha asentada.
	var frames := 0
	while frames < 60 * 20:
		await get_tree().physics_frame
		frames += 1
		var body = bank.call("chase_visual")
		if body != null and body.current_state() == "Walk" \
				and bank.velocity.length() > 1.0:
			break

	# 1. Frontal: la cámara por delante, mirando al Banker
	# que avanza hacia ella (y hacia el jugador).
	var frente: Vector3 = -bank.global_transform.basis.z
	var cam_pos := bank.global_position + frente * 4.2 + Vector3(0, 1.7, 0)
	_cam.global_position = cam_pos
	_cam.look_at(bank.global_position + Vector3(0, 1.2, 0), Vector3.UP)
	await _snap("00-banker-persecucion-frontal.png")

	# 2. Trasera de persecución: lo que ve el jugador al huir.
	cam_pos = bank.global_position - frente * 4.5 + Vector3(1.2, 2.0, 0)
	_cam.global_position = cam_pos
	_cam.look_at(bank.global_position + Vector3(0, 1.1, 0), Vector3.UP)
	await _snap("01-banker-persecucion-trasera.png")
	get_tree().quit(0)


func _snap(nombre: String) -> void:
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	img.save_png(_out + "/" + nombre)
