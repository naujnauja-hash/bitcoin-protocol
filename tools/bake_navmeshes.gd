extends Node
## HORNEADO DE NAVMESH — Fase 1.5, Tarea 5, paso 3.
##
## Reemplaza la rejilla plana de _navmesh() de los builders por una
## navmesh HORNEADA desde la geometría real de cada nivel:
##   godot --headless --path . res://tools/bake_navmeshes.tscn -- --levels=1
##   godot --headless --path . res://tools/bake_navmeshes.tscn -- --levels=all
##
## Método (verificado por sondas el 2026-12-19):
## - `NavigationRegion3D.bake_navigation_mesh()` en el builder colgó en
##   headless (sesión anterior) y el parseo fuera del árbol no recoge
##   datos (`has_data=false`): la geometría fuente exige el nivel DENTRO
##   del árbol. Por eso esta herramienta instancia el nivel en el árbol
##   con `process_mode = DISABLED` (nada se mueve ni avanza mientras se
##   hornea), parsea con `NavigationServer3D.parse_source_geometry_data`
##   (STATIC_COLLIDERS, máscara de colisión 1 = mundo_estatico) y hornea
##   síncrono con `bake_from_source_geometry_data`.
## - Configuración: cell_size/cell_height 0.25, agent_height 2.0,
##   agent_radius 0.4 (el radio de la cápsula del Banco Central).
## - Añade NavigationLink3D del Protocol Loop en la columnata norte
##   (z=-16): puertas de persecución (x=±4, coste 1.5 — el Banco puede
##   forzarlas) y ventanas saltables (x=±20, coste 10 — el Banco no
##   puede saltarlas; el coste alto hace que la ruta prefiera los vanos
##   abiertos de x=±12 y solo use la ventana si no hay otra salida).
## - Re-guarda la escena con el mismo criterio de owners que los
##   builders y verifica que el conteo de nodos solo crece en los
##   enlaces añadidos (4). Si un nivel no parsea o el conteo no cuadra,
##   NO se guarda y la herramienta sale con código 1.
##
## Flujo de construcción desde ahora: builders → esta herramienta.
## Los builders siguen emitiendo la rejilla como base; sin este paso la
## escena queda con la rejilla antigua (ver docs/colisiones.md).

const LINKS := [
	{"name": "NavLinkDoorWest", "x": -4.0, "cost": 1.5},
	{"name": "NavLinkDoorEast", "x": 4.0, "cost": 1.5},
	{"name": "NavLinkWindowWest", "x": -20.0, "cost": 10.0},
	{"name": "NavLinkWindowEast", "x": 20.0, "cost": 10.0},
]

var _failures := 0


func _count_nodes(n: Node) -> int:
	var c := 1
	for child in n.get_children():
		c += _count_nodes(child)
	return c


func _own_all(root: Node) -> void:
	var stack: Array[Node] = [root]
	while not stack.is_empty():
		var n: Node = stack.pop_back()
		for child in n.get_children():
			if child == root:
				continue
			if child.scene_file_path != "":
				child.owner = root
				continue
			child.owner = root
			stack.push_back(child)


func _make_navmesh() -> NavigationMesh:
	var nm := NavigationMesh.new()
	nm.geometry_parsed_geometry_type = NavigationMesh.PARSED_GEOMETRY_STATIC_COLLIDERS
	nm.geometry_source_geometry_mode = NavigationMesh.SOURCE_GEOMETRY_ROOT_NODE_CHILDREN
	nm.geometry_collision_mask = 1  # capa 1: mundo_estatico
	nm.cell_size = 0.25
	nm.cell_height = 0.25
	nm.agent_height = 2.0
	nm.agent_radius = 0.4  # radio de la cápsula del Banco Central
	return nm


func _bake_level(num: int) -> void:
	var path := "res://scenes/levels/level_%02d.tscn" % num
	var packed: PackedScene = load(path)
	if packed == null:
		print("BAKE FALLO ", path, ": no carga")
		_failures += 1
		return
	# Conteo de referencia con una instancia fuera del árbol.
	var probe: Node = packed.instantiate()
	var n_before := _count_nodes(probe)
	probe.free()
	# Instancia de trabajo: dentro del árbol, con el proceso desactivado.
	var level: Node3D = packed.instantiate()
	level.process_mode = Node.PROCESS_MODE_DISABLED
	add_child(level)
	await get_tree().process_frame
	var region: NavigationRegion3D = level.get_node_or_null("NavigationRegion3D")
	if region == null:
		print("BAKE FALLO ", path, ": sin NavigationRegion3D")
		_failures += 1
		remove_child(level)
		level.free()
		return
	var nm := _make_navmesh()
	var data := NavigationMeshSourceGeometryData3D.new()
	NavigationServer3D.parse_source_geometry_data(nm, data, level)
	if not data.has_data():
		print("BAKE FALLO ", path, ": parseo sin datos")
		_failures += 1
		remove_child(level)
		level.free()
		return
	NavigationServer3D.bake_from_source_geometry_data(nm, data)
	# La instancia en el árbol es DESECHABLE: su _ready creó nodos de
	# UI en tiempo de ejecución que NO deben entrar en la escena. La
	# malla horneada se aplica sobre una instancia FUERA del árbol
	# (nunca corre _ready), como hacen los builders al guardar.
	remove_child(level)
	level.free()
	var fresh: Node3D = packed.instantiate()
	var fresh_region: NavigationRegion3D = fresh.get_node("NavigationRegion3D")
	fresh_region.navigation_mesh = nm
	# Enlaces del Protocol Loop (idempotente: no duplica si ya existen).
	var added := 0
	for spec in LINKS:
		if fresh.get_node_or_null(spec["name"]) != null:
			continue
		var link := NavigationLink3D.new()
		link.name = spec["name"]
		link.start_position = Vector3(spec["x"], 0.0, -18.2)
		link.end_position = Vector3(spec["x"], 0.0, -13.8)
		link.bidirectional = true
		link.travel_cost = spec["cost"]
		fresh.add_child(link)
		added += 1
	# Re-guardar la escena.
	_own_all(fresh)
	var ps := PackedScene.new()
	var err := ps.pack(fresh)
	if err == OK:
		err = ResourceSaver.save(ps, path)
	fresh.free()
	if err != OK:
		print("BAKE FALLO ", path, ": pack/save err=", err)
		_failures += 1
		return
	# Verificación: recargar SIN caché (load() devolvería la escena
	# anterior al guardado) y contar.
	var reloaded: PackedScene = ResourceLoader.load(
		path, "", ResourceLoader.CACHE_MODE_IGNORE)
	var check: Node = reloaded.instantiate()
	var n_after := _count_nodes(check)
	check.free()
	var expected := n_before + added
	if n_after != expected:
		print("BAKE FALLO ", path, ": nodos antes=", n_before,
			" después=", n_after, " esperado=", expected)
		_failures += 1
		return
	print("BAKE OK ", path, " verts=", nm.vertices.size(),
		" polys=", nm.polygons.size(), " nodos ", n_before, "->", n_after)


func _ready() -> void:
	var levels: Array[int] = []
	var args := OS.get_cmdline_user_args()
	var sel := "all"
	for a in args:
		if a.begins_with("--levels="):
			sel = a.trim_prefix("--levels=")
	if sel == "all":
		for i in range(1, 19):
			levels.append(i)
	else:
		for part in sel.split(","):
			levels.append(int(part))
	for num in levels:
		await _bake_level(num)
	print("BAKE FIN fallos=", _failures, " niveles=", levels.size())
	get_tree().quit(1 if _failures > 0 else 0)
