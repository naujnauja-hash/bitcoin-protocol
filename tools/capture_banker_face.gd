extends Node3D
## Herramienta de captura del PASE DE CARA FINAL DE THE BANKER
## (solo evidencia, 2026-12-22): el cuerpo BankerVisual solo,
## en un estudio mínimo con luz cálida de bóveda, fotografiado
## en tres encuadres comparables: retrato de frente, tres
## cuartos y cuerpo entero de frente. El frente del nodo es
## −Z (la instancia interna va girada π), así que las cámaras
## miran desde −Z.
## Uso: xvfb-run godot --path . res://tools/capture_banker_face.tscn -- <dir_salida>

var _out := "/tmp/bp_banker_face"
var _cam: Camera3D
var _body: BankerVisual


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_out = args[0]
	DirAccess.make_dir_recursive_absolute(_out)

	var we := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.05, 0.045, 0.06)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.45, 0.48, 0.58)
	env.ambient_light_energy = 0.7
	env.tonemap_mode = Environment.TONE_MAPPER_ACES
	env.glow_enabled = true
	env.glow_intensity = 0.25
	we.environment = env
	add_child(we)

	var key := DirectionalLight3D.new()
	key.light_color = Color(1.0, 0.87, 0.70)
	key.light_energy = 1.6
	key.shadow_enabled = true
	key.rotation_degrees = Vector3(-38.0, -28.0, 0.0)
	add_child(key)
	var fill := OmniLight3D.new()
	fill.light_color = Color(0.65, 0.75, 1.0)
	fill.light_energy = 0.9
	fill.position = Vector3(-1.6, 1.7, -1.8)
	add_child(fill)
	var warm := OmniLight3D.new()
	warm.light_color = Color(1.0, 0.62, 0.30)
	warm.light_energy = 1.1
	warm.position = Vector3(1.8, 1.2, -1.2)
	add_child(warm)

	var floor_mi := MeshInstance3D.new()
	var cyl := CylinderMesh.new()
	cyl.top_radius = 2.6
	cyl.bottom_radius = 2.6
	cyl.height = 0.05
	floor_mi.mesh = cyl
	var mat_floor := StandardMaterial3D.new()
	mat_floor.albedo_color = Color(0.10, 0.095, 0.11)
	mat_floor.roughness = 0.35
	mat_floor.metallic = 0.25
	floor_mi.material_override = mat_floor
	floor_mi.position = Vector3(0.0, -0.026, 0.0)
	add_child(floor_mi)

	_body = BankerVisual.new()
	add_child(_body)
	_body.play_state("Idle")
	for i in 30:
		await get_tree().physics_frame

	_cam = Camera3D.new()
	add_child(_cam)
	_cam.current = true
	_cam.fov = 42.0

	# 1. Retrato de frente: la cara llena el encuadre.
	_mira(Vector3(0.0, 1.66, -0.78), Vector3(0.0, 1.56, 0.0))
	await _snap("00-banker-cara-frente.png")
	# 2. Tres cuartos: papada, pelo y montura en volumen.
	_mira(Vector3(0.62, 1.70, -0.62), Vector3(0.0, 1.52, 0.0))
	await _snap("01-banker-cara-tres-cuartos.png")
	# 3. Cuerpo entero de frente: proporciones y traje.
	_mira(Vector3(0.25, 1.45, -2.9), Vector3(0.0, 0.95, 0.0))
	await _snap("02-banker-cuerpo-frente.png")
	print("CAPTURE BANKER FACE fin -> ", _out, " piezas_cara=", _body.cara_piezas())
	get_tree().quit()


func _mira(desde: Vector3, hacia: Vector3) -> void:
	_cam.position = desde
	_cam.look_at(hacia, Vector3.UP)


func _snap(nombre: String) -> void:
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var path := _out.path_join(nombre)
	var err := img.save_png(path)
	print("CAPTURE ", path, " err=", err, " size=", img.get_size())
