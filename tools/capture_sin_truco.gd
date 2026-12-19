extends Node3D
## Herramienta de verificación de iluminación (2026-12-19): fotografía
## un nivel TAL CUAL se juega, sin subir la exposición en memoria ni
## tocar materiales — a diferencia de capture_generic.gd, aquí el
## Environment de la escena se respeta exactamente como está en el
## archivo. Sirve para comprobar que la corrección de iluminación
## (receta de captura convertida en valores reales del juego) deja el
## nivel legible en partida.
## Modo "antes" (3er argumento = "antes"): SOLO para documentar el
## contraste, fuerza en memoria los valores viejos de envío
## (ambiente 0.45, tonemap lineal, sin ajuste) sin tocar el archivo.
## Uso: godot --path . res://tools/capture_sin_truco.tscn -- <escena> <dir_salida> [antes]

var _cam: Camera3D
var _out := "/tmp/bp_sin_truco"
var _scene := "res://scenes/levels/level_01.tscn"
var _antes := false


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_scene = args[0]
	if args.size() >= 2:
		_out = args[1]
	if args.size() >= 3:
		_antes = args[2] == "antes"
	DirAccess.make_dir_recursive_absolute(_out)

	var level: Node = load(_scene).instantiate()
	add_child(level)
	var player: Node = get_tree().get_first_node_in_group("player")
	if player:
		player.set_physics_process(false)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	if _antes:
		var we := level.find_children("*", "WorldEnvironment", true, false)
		if not we.is_empty():
			var env: Environment = (we[0] as WorldEnvironment).environment.duplicate()
			env.ambient_light_energy = 0.45
			env.ambient_light_color = Color(0.25, 0.3, 0.42)
			env.tonemap_mode = Environment.TONE_MAPPER_LINEAR
			env.adjustment_enabled = false
			(we[0] as WorldEnvironment).environment = env

	_cam = Camera3D.new()
	_cam.fov = 70.0
	add_child(_cam)
	_cam.current = true

	for i in 30:
		await get_tree().physics_frame

	await _take_shots(level, player)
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


func _level_aabb(level: Node) -> AABB:
	var box := AABB()
	var first := true
	for mi in level.find_children("*", "MeshInstance3D", true, false):
		var m := mi as MeshInstance3D
		if m.mesh == null:
			continue
		var ga: AABB = m.global_transform * m.get_aabb()
		if first:
			box = ga
			first = false
		else:
			box = box.merge(ga)
	return box


func _take_shots(level: Node, player: Node) -> void:
	var box := _level_aabb(level)
	var center: Vector3 = box.get_center()
	var floor_y: float = box.position.y
	print("AABB pos=", box.position, " size=", box.size, " center=", center)

	# 1. POV desde el spawn del jugador hacia el centro del nivel.
	if player:
		var pp: Vector3 = (player as Node3D).global_position
		_place(pp + Vector3(0, 1.7, 0), Vector3(center.x, floor_y + 1.6, center.z))
		await _snap("01-pov-spawn.png")

	# 2. Vista amplia: sobre el centro, desplazada hacia +Z, mirando al fondo.
	var wide_y: float = floor_y + minf(8.0, box.size.y * 0.6)
	_place(Vector3(center.x, wide_y, center.z + box.size.z * 0.33),
		Vector3(center.x, floor_y + 1.0, center.z - box.size.z * 0.25))
	await _snap("02-amplia.png")
