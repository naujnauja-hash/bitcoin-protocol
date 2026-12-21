extends Node
## CONSTRUCTOR DEL TRAMO DE LLEGADA AL BLOQUE 001 — el exterior
## del Banco, el portón del perímetro y el Salón Redondo
## (MAPA-TRAMO-LLEGADA-001-2026-12-20.md).
##
## Genera scenes/levels/arrival_001.tscn con geometría estándar
## (cajas, cilindros y esferas del proyecto; sin addon en tiempo
## de ejecución), en el mismo espíritu de tools/build_level.gd:
##
##   godot --headless --path . res://tools/build_arrival_001.tscn
##
## LA SECUENCIA (el jugador camina de +Z a -Z):
##   spawn (0, 64) → puesto de MISS BUNNY en la entrada de todo →
##   la calle deteriorada con sus charcos → la plaza de control →
##   EL PORTÓN (verjas que se abren, torniquetes, garitas) → la
##   explanada mantenida → EL SALÓN REDONDO (el globo monumental
##   y el anillo de colosos de mármol) → LA PUERTA DEL BANCO
##   (placa CENTRAL BANK) → el vestíbulo que carga el Bloque 001.
##
## Sin killer, sin computadoras, sin enemigos: es un momento de
## llegada (atmósfera, orientación y anticipación), no un bloque.

const OUT_PATH := "res://scenes/levels/arrival_001.tscn"
const HALL_CENTER := Vector3(0, 0, -32)
const HALL_RADIUS := 21.0

var _m: Dictionary = {}


func _mat(color: Color, emission := Color(0, 0, 0), energy := 0.0,
		metallic := 0.0, roughness := 0.85) -> StandardMaterial3D:
	var mt := StandardMaterial3D.new()
	mt.albedo_color = color
	mt.roughness = roughness
	mt.metallic = metallic
	if energy > 0.0:
		mt.emission_enabled = true
		mt.emission = emission
		mt.emission_energy_multiplier = energy
	return mt


func _materials() -> void:
	_m["asfalto"] = _mat(Color(0.07, 0.07, 0.08), Color(), 0, 0, 0.95)
	_m["fachada"] = _mat(Color(0.09, 0.09, 0.11), Color(), 0, 0, 0.95)
	_m["hormigon"] = _mat(Color(0.16, 0.16, 0.18))
	_m["piedra"] = _mat(Color(0.32, 0.30, 0.27), Color(), 0, 0, 0.8)
	_m["piedra_oscura"] = _mat(Color(0.13, 0.13, 0.15))
	_m["mojado"] = _mat(Color(0.11, 0.11, 0.13), Color(), 0, 0.35, 0.22)
	_m["marmol"] = _mat(Color(0.60, 0.58, 0.55), Color(), 0, 0.05, 0.32)
	_m["marmol_blanco"] = _mat(Color(0.74, 0.73, 0.70), Color(), 0, 0, 0.45)
	_m["marmol_oscuro"] = _mat(Color(0.30, 0.29, 0.28), Color(), 0, 0.1, 0.4)
	_m["metal"] = _mat(Color(0.09, 0.09, 0.10), Color(), 0, 0.7, 0.45)
	_m["oxido"] = _mat(Color(0.23, 0.13, 0.08), Color(), 0, 0, 0.95)
	_m["oro"] = _mat(Color(0.72, 0.53, 0.22), Color(), 0, 0.85, 0.35)
	_m["oro_luz"] = _mat(Color(0.72, 0.53, 0.22), Color(1.0, 0.62, 0.15), 1.6, 0.4, 0.4)
	_m["bronce"] = _mat(Color(0.40, 0.30, 0.17), Color(), 0, 0.85, 0.4)
	_m["globo"] = _mat(Color(0.50, 0.38, 0.18), Color(), 0, 0.9, 0.3)
	_m["continente"] = _mat(Color(0.14, 0.20, 0.13), Color(), 0, 0.6, 0.5)
	_m["bandera"] = _mat(Color(0.42, 0.05, 0.06), Color(), 0, 0, 0.85)
	_m["telon"] = _mat(Color(0.45, 0.04, 0.05), Color(), 0, 0, 0.95)
	_m["rojo_luz"] = _mat(Color(0.2, 0.02, 0.02), Color(1.0, 0.1, 0.1), 2.4, 0, 0.5)
	_m["ventana"] = _mat(Color(0.10, 0.08, 0.05), Color(0.9, 0.6, 0.25), 0.55, 0, 0.6)
	_m["agua"] = _mat(Color(0.10, 0.14, 0.18), Color(), 0, 0.55, 0.12)


## Caja con colisión dentro de un cuerpo estático.
func _box(body: StaticBody3D, size: Vector3, pos: Vector3, mt: Material) -> void:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	bm.material = mt
	mi.mesh = bm
	mi.position = pos
	body.add_child(mi)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = size
	cs.shape = bs
	cs.position = pos
	body.add_child(cs)


## Caja con colisión, girada alrededor de Y.
func _boxr(body: StaticBody3D, size: Vector3, pos: Vector3, rot_y: float,
		mt: Material) -> void:
	var pivot := Node3D.new()
	pivot.position = pos
	pivot.rotation.y = rot_y
	body.add_child(pivot)
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	bm.material = mt
	mi.mesh = bm
	pivot.add_child(mi)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = size
	cs.shape = bs
	pivot.add_child(cs)


## Cilindro con colisión dentro de un cuerpo estático.
func _cyl(body: StaticBody3D, radius: float, height: float, pos: Vector3,
		mt: Material) -> void:
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = radius
	cm.bottom_radius = radius
	cm.height = height
	cm.radial_segments = 20
	cm.material = mt
	mi.mesh = cm
	mi.position = pos
	body.add_child(mi)
	var cs := CollisionShape3D.new()
	var sh := CylinderShape3D.new()
	sh.radius = radius
	sh.height = height
	cs.shape = sh
	cs.position = pos
	body.add_child(cs)


## Malla visual sin colisión.
func _vis(parent: Node, mesh: Mesh, pos: Vector3, mt: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	if mesh != null:
		mesh = mesh.duplicate() as Mesh
		if mt != null:
			if mesh is PrimitiveMesh:
				(mesh as PrimitiveMesh).material = mt
			elif mesh.get_surface_count() > 0:
				mesh.surface_set_material(0, mt)
	mi.mesh = mesh
	mi.position = pos
	parent.add_child(mi)
	return mi


func _box_mesh(size: Vector3) -> BoxMesh:
	var bm := BoxMesh.new()
	bm.size = size
	return bm


func _cyl_mesh(r_top: float, r_bottom: float, height: float,
		segments := 24) -> CylinderMesh:
	var cm := CylinderMesh.new()
	cm.top_radius = r_top
	cm.bottom_radius = r_bottom
	cm.height = height
	cm.radial_segments = segments
	return cm


func _sphere_mesh(radius: float, segments := 32, rings := 16) -> SphereMesh:
	var sm := SphereMesh.new()
	sm.radius = radius
	sm.height = radius * 2.0
	sm.radial_segments = segments
	sm.rings = rings
	return sm


## Texto del mundo (rótulos y placas), dorado y centrado.
func _label(parent: Node, text: String, pos: Vector3, font_size: int,
		pixel_size: float, color := Color(0.85, 0.70, 0.40)) -> Label3D:
	var l := Label3D.new()
	l.text = text
	l.font_size = font_size
	l.pixel_size = pixel_size
	l.modulate = color
	l.outline_size = 8
	l.outline_modulate = Color(0, 0, 0, 0.85)
	l.position = pos
	parent.add_child(l)
	return l


func _omni(parent: Node, pos: Vector3, color: Color, energy: float,
		radius: float) -> void:
	var o := OmniLight3D.new()
	o.position = pos
	o.light_color = color
	o.light_energy = energy
	o.omni_range = radius
	parent.add_child(o)


## Un vehículo blindado del régimen (caja + cabina + ruedas), sin
## tripulación: es escenografía del perímetro, no un enemigo.
func _vehicle(parent: Node, body: StaticBody3D, pos: Vector3, rot_y: float,
		mt: Material) -> void:
	var v := Node3D.new()
	v.name = "Blindado"
	v.position = pos
	v.rotation.y = rot_y
	parent.add_child(v)
	var vb := StaticBody3D.new()
	vb.collision_layer = 1
	vb.collision_mask = 0
	v.add_child(vb)
	_box(vb, Vector3(2.6, 1.5, 6.4), Vector3(0, 1.25, 0), mt)
	_box(vb, Vector3(2.4, 0.9, 2.2), Vector3(0, 2.4, -1.6), mt)
	_box(vb, Vector3(2.2, 0.5, 1.4), Vector3(0, 2.6, 1.8), mt)
	for sx in [-1.05, 1.05]:
		for sz in [-2.1, 2.1]:
			var wheel := MeshInstance3D.new()
			var wm := CylinderMesh.new()
			wm.top_radius = 0.62
			wm.bottom_radius = 0.62
			wm.height = 0.4
			wm.radial_segments = 14
			wm.material = _m["piedra_oscura"]
			wheel.mesh = wm
			wheel.rotation.z = PI / 2.0
			wheel.position = Vector3(sx, 0.62, sz)
			v.add_child(wheel)
	# Faro rojo del régimen.
	_vis(v, _cyl_mesh(0.09, 0.09, 0.06, 10), Vector3(0.8, 1.9, -3.25),
		_m["rojo_luz"]).rotation.x = PI / 2.0


func _ready() -> void:
	_materials()
	var root := Node3D.new()
	root.name = "Arrival001"
	root.set_script(load("res://scripts/levels/arrival_001.gd"))
	# OJO: la raíz NO entra al árbol hasta el final — su _ready
	# busca los nodos del tramo, y si entrara antes de construirlos
	# fallaría en vano. Todo se ensambla fuera del árbol y la raíz
	# se añade completa, como hace el constructor del nivel.

	_build_environment(root)
	var world := StaticBody3D.new()
	world.name = "World"
	world.collision_layer = 1  # mundo_estatico
	world.collision_mask = 0
	root.add_child(world)

	_build_street(root, world)
	_build_bunny_post(root, world)
	_build_plaza(root, world)
	_build_gate(root, world)
	_build_esplanade(root, world)
	_build_hall(root, world)
	_build_bank_door(root, world)

	# Navegación: rejilla por rectángulos caminables, el mismo
	# método del constructor del nivel (build_level.gd _navmesh).
	var region := NavigationRegion3D.new()
	region.name = "NavigationRegion3D"
	region.navigation_mesh = _navmesh()
	root.add_child(region)

	# El jugador entra por el sur de la calle, mirando al portón.
	var player_ps: PackedScene = load("res://scenes/player/player.tscn")
	var player := player_ps.instantiate()
	player.name = "Player"
	player.position = Vector3(0, 0.95, 64)
	root.add_child(player)

	add_child(root)
	_set_owners(root, root)
	var ps := PackedScene.new()
	var err := ps.pack(root)
	if err == OK:
		err = ResourceSaver.save(ps, OUT_PATH)
	print("ARRIVAL_001 BUILD err=", err, " -> ", OUT_PATH)
	get_tree().quit(0 if err == OK else 1)


func _set_owners(n: Node, owner: Node) -> void:
	for c in n.get_children():
		c.owner = owner
		_set_owners(c, owner)


func _build_environment(root: Node3D) -> void:
	var we := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.020, 0.025, 0.040)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.50, 0.58, 0.75)
	env.ambient_light_energy = 2.6
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.adjustment_enabled = true
	env.adjustment_brightness = 1.12
	env.adjustment_contrast = 1.05
	env.adjustment_saturation = 1.02
	we.environment = env
	root.add_child(we)
	# Luz de un atardecer tormentoso: fría y baja.
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-38, -24, 0)
	sun.light_color = Color(0.55, 0.62, 0.80)
	sun.light_energy = 0.4
	root.add_child(sun)


func _navmesh() -> NavigationMesh:
	var rects: Array[Rect2] = [
		Rect2(Vector2(-13, 36), Vector2(26, 28)),    # la calle
		Rect2(Vector2(-21, 12), Vector2(42, 24)),    # la plaza
		Rect2(Vector2(-16, -12), Vector2(32, 24)),   # portón y explanada
		Rect2(Vector2(-16, -16), Vector2(32, 9)),    # entrada sur del Salón
		Rect2(Vector2(-20, -50), Vector2(10, 36)),   # corredor oeste del Salón
		Rect2(Vector2(10, -50), Vector2(10, 36)),    # corredor este del Salón
		Rect2(Vector2(-20, -52), Vector2(40, 8)),    # banda norte del Salón
		Rect2(Vector2(-6, -58), Vector2(12, 10)),    # la puerta y el vestíbulo
	]
	var verts := PackedVector3Array()
	var polys: Array[PackedInt32Array] = []
	var step := 4.0
	var gx := -24.0
	while gx < 24.0:
		var gz := -60.0
		while gz < 68.0:
			var center := Vector2(gx + step * 0.5, gz + step * 0.5)
			var inside := false
			for r in rects:
				if r.has_point(center):
					inside = true
					break
			if inside:
				var base := verts.size()
				verts.append(Vector3(gx, 0.05, gz))
				verts.append(Vector3(gx + step, 0.05, gz))
				verts.append(Vector3(gx + step, 0.05, gz + step))
				verts.append(Vector3(gx, 0.05, gz + step))
				polys.append(PackedInt32Array([base, base + 1, base + 2, base + 3]))
			gz += step
		gx += step
	var nm := NavigationMesh.new()
	nm.vertices = verts
	nm.polygons = polys
	return nm


## LA CALLE DE LLEGADA — zona del pueblo: deterioro permitido.
## Fachadas oscuras, un blindado quemado, escombros y los charcos
## del camino (el agua vive aquí y en el tránsito, nunca en el
## Banco — decisión de Sr. Stone, 2026-12-20).
func _build_street(root: Node3D, world: StaticBody3D) -> void:
	var g := Node3D.new()
	g.name = "Calle"
	root.add_child(g)
	# Losa de la calle y aceras.
	_box(world, Vector3(26, 1, 30), Vector3(0, -0.5, 50), _m["asfalto"])
	_box(world, Vector3(4, 1.25, 30), Vector3(-15, -0.375, 50), _m["hormigon"])
	_box(world, Vector3(4, 1.25, 30), Vector3(15, -0.375, 50), _m["hormigon"])
	# Arco de entrada de la calle: dos pilares rotos y el dintel
	# quebrado — el primer umbral del juego.
	_box(world, Vector3(2, 9, 2), Vector3(-10, 4.5, 62), _m["hormigon"])
	_box(world, Vector3(2, 7, 2), Vector3(10, 3.5, 62), _m["hormigon"])
	_boxr(world, Vector3(22, 1.6, 2), Vector3(0, 9.4, 62), 0.03, _m["hormigon"])
	# Fachadas deterioradas a ambos lados, con ventanas tenues.
	var heights := [11.0, 14.0, 9.0, 12.5]
	for i in 4:
		var z := 40.0 + i * 7.6
		var h: float = heights[i]
		_box(world, Vector3(4, h, 7), Vector3(-15.5, h * 0.5, z), _m["fachada"])
		_box(world, Vector3(4, heights[3 - i], 7), Vector3(15.5, heights[3 - i] * 0.5, z),
			_m["fachada"])
		_vis(g, _box_mesh(Vector3(0.15, 1.1, 0.8)), Vector3(-13.4, 3.2 + i * 1.7, z - 1.5),
			_m["ventana"])
		_vis(g, _box_mesh(Vector3(0.15, 1.1, 0.8)), Vector3(13.4, 2.6 + i * 1.9, z + 1.2),
			_m["ventana"])
	# Los charcos del camino: el agua en los puntos bajos.
	_vis(g, _cyl_mesh(3.0, 3.0, 0.06, 26), Vector3(-4, 0.03, 52), _m["agua"]).name = "Charco1"
	_vis(g, _cyl_mesh(2.4, 2.4, 0.06, 26), Vector3(5, 0.03, 42), _m["agua"]).name = "Charco2"
	_vis(g, _cyl_mesh(1.8, 1.8, 0.06, 22), Vector3(-6.5, 0.03, 38.5), _m["agua"]).name = "Charco3"
	# Un blindado quemado, abandonado en la acera este.
	_vehicle(g, world, Vector3(10.5, 0, 47), 0.22, _m["oxido"])
	# Escombros y una barrera caída.
	_box(world, Vector3(2.2, 0.7, 0.9), Vector3(-6, 0.35, 44), _m["hormigon"])
	_boxr(world, Vector3(3.4, 0.8, 0.5), Vector3(6.5, 0.3, 56), 0.7, _m["hormigon"])
	_box(world, Vector3(1.4, 0.5, 1.1), Vector3(-3, 0.25, 59), _m["piedra_oscura"])
	# Farolas tenues de la calle.
	for z in [42.0, 54.0]:
		_cyl(world, 0.09, 4.6, Vector3(-12.4, 2.3, z), _m["metal"])
		_vis(g, _sphere_mesh(0.16, 12, 8), Vector3(-12.4, 4.7, z), _m["ventana"])
	_omni(g, Vector3(-11, 4.6, 48), Color(0.9, 0.62, 0.3), 0.55, 13)


## EL PUESTO DE MISS BUNNY — la entrada de todo el juego.
## Ella es la anfitriona del umbral (directiva de Sr. Stone): su
## marcador y su puesta en escena (el telón) quedan construidos
## junto al arco de la calle; su cuerpo y su sistema viven en su
## propia construcción (rama paso4/miss-bunny) y se instanciarán
## sobre este punto cuando ambas ramas se encuentren.
func _build_bunny_post(root: Node3D, world: StaticBody3D) -> void:
	var g := Node3D.new()
	g.name = "MissBunnyPost"
	root.add_child(g)
	# Plataforma y dosel del puesto, al oeste del arco de entrada.
	_box(world, Vector3(6, 0.5, 5), Vector3(-8.5, 0.25, 58), _m["piedra_oscura"])
	_cyl(world, 0.14, 4.4, Vector3(-11, 2.2, 56.15), _m["bronce"])
	_cyl(world, 0.14, 4.4, Vector3(-6, 2.2, 56.15), _m["bronce"])
	_box(world, Vector3(6.4, 0.35, 1.2), Vector3(-8.5, 4.55, 55.8), _m["piedra_oscura"])
	# Su telón: el marco de la puerta de la entrada de todo.
	_vis(g, _box_mesh(Vector3(5.2, 3.9, 0.18)), Vector3(-8.5, 2.45, 55.9),
		_m["telon"]).name = "TelonMissBunny"
	# El punto exacto donde ella recibe.
	var marker := Marker3D.new()
	marker.name = "MissBunnyEntrada"
	marker.position = Vector3(-8.5, 0.5, 57.6)
	g.add_child(marker)
	# Una luz cálida y baja sobre su puesto: su rincón se reconoce
	# desde el spawn.
	_omni(g, Vector3(-8.5, 3.4, 58.5), Color(1.0, 0.55, 0.35), 0.8, 9)


## LA PLAZA DE CONTROL — el registro de acción cinematográfica
## (CoD/Uncharted) que Sr. Stone fijó para el exterior: barreras
## bajas de cobertura con el emblema del ojo, bolardos de luz
## roja, blindados en los flancos y las garitas del portón.
func _build_plaza(root: Node3D, world: StaticBody3D) -> void:
	var g := Node3D.new()
	g.name = "Plaza"
	root.add_child(g)
	_box(world, Vector3(42, 1, 26), Vector3(0, -0.5, 24), _m["mojado"])
	# Barreras bajas de cobertura (~1,1 m, la altura de agacharse
	# del estudio) con el ojo del régimen en la cara sur.
	var barriers := [
		Vector3(-7, 0, 29), Vector3(7, 0, 29),
		Vector3(-12.5, 0, 21), Vector3(12.5, 0, 21),
		Vector3(-4.5, 0, 17.5), Vector3(4.5, 0, 17.5),
	]
	for b in barriers:
		_box(world, Vector3(3.2, 1.1, 0.6), b + Vector3(0, 0.55, 0), _m["hormigon"])
		var eye := _vis(g, _cyl_mesh(0.30, 0.30, 0.08, 20),
			b + Vector3(0, 0.62, 0.36), _m["oro_luz"])
		eye.rotation.x = PI / 2.0
		eye.name = "EmblemaOjo"
	# Bolardos con luz roja marcando el carril del portón.
	for side in [-3.6, 3.6]:
		for i in 4:
			var z := 33.0 - i * 5.5
			_cyl(world, 0.17, 0.9, Vector3(side, 0.45, z), _m["metal"])
			_vis(g, _cyl_mesh(0.19, 0.19, 0.10, 14), Vector3(side, 0.95, z),
				_m["rojo_luz"])
	_omni(g, Vector3(0, 3.2, 24), Color(1.0, 0.25, 0.2), 0.5, 15)
	# Blindados del perímetro en los flancos (escenografía).
	_vehicle(g, world, Vector3(-16.5, 0, 26), PI / 2.0, _m["metal"])
	_vehicle(g, world, Vector3(16.5, 0, 19), -PI / 2.0, _m["metal"])
	# Las garitas de control, una a cada lado del portón.
	for side in [-13.5, 13.5]:
		_box(world, Vector3(2.6, 2.9, 2.6), Vector3(side, 1.45, 14.2), _m["piedra"])
		_vis(g, _box_mesh(Vector3(2.7, 0.8, 2.7)), Vector3(side, 2.0, 14.2),
			_m["ventana"])
		_box(world, Vector3(3.1, 0.25, 3.1), Vector3(side, 3.05, 14.2), _m["piedra_oscura"])
	_omni(g, Vector3(-9, 4.5, 22), Color(0.95, 0.7, 0.4), 0.6, 16)
	_omni(g, Vector3(9, 4.5, 22), Color(0.95, 0.7, 0.4), 0.6, 16)


## EL PORTÓN — la puerta del perímetro, según las referencias de
## Sr. Stone: el arco monumental con el ojo en la pirámide y el
## rótulo de la Autoridad dueña del perímetro, las verjas que se
## abren hacia dentro, los torniquetes con escáneres rojos y las
## banderas rojas CBDC con globo y laureles en los pilones.
func _build_gate(root: Node3D, world: StaticBody3D) -> void:
	var g := Node3D.new()
	g.name = "Porton"
	root.add_child(g)
	# Pilones monumentales y dintel.
	_box(world, Vector3(6, 16, 4), Vector3(-13, 8, 12), _m["piedra"])
	_box(world, Vector3(6, 16, 4), Vector3(13, 8, 12), _m["piedra"])
	_box(world, Vector3(32, 5, 4), Vector3(0, 12.5, 12), _m["piedra"])
	# Ranuras de luz cálida en los pilones.
	for side in [-13.0, 13.0]:
		_vis(g, _box_mesh(Vector3(0.35, 6, 0.15)), Vector3(side - 1.8, 8, 14.05),
			_m["oro_luz"])
		_vis(g, _box_mesh(Vector3(0.35, 6, 0.15)), Vector3(side + 1.8, 8, 14.05),
			_m["oro_luz"])
	# La pirámide con el ojo, coronando el arco.
	var crown := _vis(g, _cyl_mesh(0.0, 3.0, 3.4, 4), Vector3(0, 16.7, 12), _m["bronce"])
	crown.rotation.y = PI / 4.0
	# El ojo en relieve sobre la cara del dintel.
	var relief := _vis(g, _cyl_mesh(0.0, 2.3, 1.0, 4), Vector3(0, 14.7, 14.0),
		_m["bronce"])
	relief.rotation = Vector3(PI / 2.0, 0, PI / 4.0)
	_vis(g, _cyl_mesh(0.62, 0.62, 0.14, 24), Vector3(0, 14.7, 14.72),
		_m["oro_luz"]).rotation.x = PI / 2.0
	_vis(g, _cyl_mesh(0.27, 0.27, 0.16, 18), Vector3(0, 14.7, 14.76),
		_m["piedra_oscura"]).rotation.x = PI / 2.0
	# El rótulo de la Autoridad del perímetro (armonización
	# registrada en el documento del tramo: la cara pública del
	# Banco sigue siendo CENTRAL BANK + CBDC; esta Autoridad es el
	# régimen por encima del Banco, dueño del perímetro).
	_label(g, "NEW WORLD ORDER", Vector3(0, 12.1, 14.15), 128, 0.017)
	_label(g, "GLOBAL GOVERNANCE AUTHORITY", Vector3(0, 10.5, 14.15), 96, 0.0125)
	# Banderas rojas CBDC con globo, en los pilones.
	for side in [-13.0, 13.0]:
		_vis(g, _box_mesh(Vector3(3.6, 7.2, 0.15)), Vector3(side, 6.6, 14.12),
			_m["bandera"])
		_label(g, "CBDC", Vector3(side, 9.3, 14.32), 128, 0.012)
		_vis(g, _sphere_mesh(0.60, 20, 12), Vector3(side, 6.6, 14.30), _m["oro"])
		var ring := _vis(g, _torus_mesh(0.72, 0.82), Vector3(side, 6.6, 14.30),
			_m["oro"])
		ring.rotation.x = 0.5
	# Postes del vano y muros laterales del perímetro.
	_box(world, Vector3(1.2, 7, 1.6), Vector3(-6.4, 3.5, 12), _m["piedra_oscura"])
	_box(world, Vector3(1.2, 7, 1.6), Vector3(6.4, 3.5, 12), _m["piedra_oscura"])
	_box(world, Vector3(3, 8, 1.2), Vector3(-8.5, 4, 12), _m["piedra"])
	_box(world, Vector3(3, 8, 1.2), Vector3(8.5, 4, 12), _m["piedra"])
	_box(world, Vector3(7, 9, 1.2), Vector3(-20.5, 4.5, 12), _m["piedra"])
	_box(world, Vector3(7, 9, 1.2), Vector3(20.5, 4.5, 12), _m["piedra"])
	# Las verjas: dos hojas de barrotes que giran sobre los postes
	# y se abren hacia dentro cuando el jugador se acerca.
	_gate_leaf(g, "GateLeafL", Vector3(-6.0, 0, 12), 1.0)
	_gate_leaf(g, "GateLeafR", Vector3(6.0, 0, 12), -1.0)
	# Torniquetes de control con escáner rojo, ante el portón.
	for tx in [-7.5, -4.5, 4.5, 7.5]:
		_box(world, Vector3(0.55, 1.15, 0.95), Vector3(tx, 0.575, 15.5), _m["metal"])
		_vis(g, _cyl_mesh(0.17, 0.17, 0.07, 16), Vector3(tx, 1.19, 15.5),
			_m["rojo_luz"])
		_vis(g, _cyl_mesh(0.045, 0.045, 0.85, 8), Vector3(tx, 0.92, 15.5),
			_m["metal"]).rotation.z = PI / 2.0
	# El disparador de apertura de las verjas.
	var trigger := Area3D.new()
	trigger.name = "GateTrigger"
	trigger.collision_layer = 0
	trigger.collision_mask = 2  # jugador
	trigger.position = Vector3(0, 1.5, 19)
	var tcs := CollisionShape3D.new()
	var tbox := BoxShape3D.new()
	tbox.size = Vector3(18, 3, 9)
	tcs.shape = tbox
	trigger.add_child(tcs)
	g.add_child(trigger)
	_omni(g, Vector3(0, 9, 17.5), Color(1.0, 0.72, 0.38), 0.9, 20)


## Una hoja de la verja: barrotes de metal oscuro sobre un pivote.
func _gate_leaf(parent: Node, leaf_name: String, pos: Vector3,
		dir_sign: float) -> void:
	var pivot := Node3D.new()
	pivot.name = leaf_name
	pivot.position = pos
	parent.add_child(pivot)
	var body := StaticBody3D.new()
	body.collision_layer = 1
	body.collision_mask = 0
	pivot.add_child(body)
	# Barrotes verticales desde el poste hacia el centro.
	for i in 8:
		var lx := dir_sign * (0.45 + i * 0.74)
		_box(body, Vector3(0.14, 5.2, 0.14), Vector3(lx, 2.9, 0), _m["metal"])
	# Travesaños.
	_box(body, Vector3(5.9, 0.35, 0.18), Vector3(dir_sign * 3.0, 0.55, 0), _m["metal"])
	_box(body, Vector3(5.9, 0.35, 0.18), Vector3(dir_sign * 3.0, 5.25, 0), _m["metal"])
	_box(body, Vector3(5.9, 0.22, 0.12), Vector3(dir_sign * 3.0, 2.9, 0), _m["metal"])


func _torus_mesh(inner: float, outer: float) -> TorusMesh:
	var tm := TorusMesh.new()
	tm.inner_radius = inner
	tm.outer_radius = outer
	tm.rings = 32
	tm.ring_segments = 10
	return tm


## LA EXPLANADA — dentro del perímetro de ELLOS: suelo mojado y
## mantenido, columnata de piedra. El registro cambia al cruzar
## el portón (directiva deterioro/lujo).
func _build_esplanade(root: Node3D, world: StaticBody3D) -> void:
	var g := Node3D.new()
	g.name = "Explanada"
	root.add_child(g)
	_box(world, Vector3(32, 1, 24), Vector3(0, -0.5, 1), _m["mojado"])
	for side in [-14.5, 14.5]:
		for i in 4:
			var z := 8.0 - i * 4.7
			_cyl(world, 0.55, 9.0, Vector3(side, 4.5, z), _m["piedra"])
		_box(world, Vector3(1.4, 1.0, 19.5), Vector3(side, 9.5, 1), _m["piedra"])
	# Otro charco, ya en suelo mantenido: el agua del camino se
	# despide antes de la puerta del Salón.
	_vis(g, _cyl_mesh(2.0, 2.0, 0.06, 24), Vector3(-7, 0.03, 2), _m["agua"]).name = "Charco4"
	_omni(g, Vector3(0, 7, 4), Color(0.95, 0.72, 0.4), 0.7, 18)
	_omni(g, Vector3(0, 7, -5), Color(0.95, 0.72, 0.4), 0.6, 16)


## EL SALÓN REDONDO — dictado de Sr. Stone (2026-12-20): antes
## de entrar al Bloque 1, un salón redondo con un GLOBO
## TERRÁQUEO literal en el mismo medio — su referencia nombrada:
## el globo monumental de Scarface («el mundo es tuyo») — y
## alrededor, figuras gigantes de mármol de los LÍDERES
## ANTERIORES del régimen, en el registro estético de los
## monumentos de USA pero con diseños propios, nunca copias.
## Materia: mármol y lujo mantenido (está dentro del perímetro).
func _build_hall(root: Node3D, world: StaticBody3D) -> void:
	var g := Node3D.new()
	g.name = "SalonRedondo"
	root.add_child(g)
	var c := HALL_CENTER
	# Suelo circular de mármol y anillo de bronce alrededor del
	# pedestal del globo.
	_cyl(world, HALL_RADIUS + 0.5, 1.0, c + Vector3(0, -0.5, 0), _m["marmol"])
	_vis(g, _cyl_mesh(8.6, 8.6, 0.05, 40), c + Vector3(0, 0.03, 0), _m["bronce"])
	# Muro anular: 18 segmentos; se dejan abiertos el sur (la
	# entrada desde la explanada) y el norte (la puerta del Banco).
	for i in 18:
		var theta := TAU * float(i) / 18.0
		if i == 0 or i == 9:
			continue  # los dos vanos del eje
		var pos := c + Vector3(sin(theta), 0, cos(theta)) * HALL_RADIUS
		_boxr(world, Vector3(7.6, 11, 1.1), pos + Vector3(0, 5.5, 0), theta,
			_m["marmol"])
		# Pilastra entre segmentos, en el mismo lenguaje.
		var half := theta + TAU / 36.0
		var ppos := c + Vector3(sin(half), 0, cos(half)) * (HALL_RADIUS - 0.4)
		_boxr(world, Vector3(0.9, 11, 0.7), ppos + Vector3(0, 5.5, 0), half,
			_m["marmol_oscuro"])
	# Dinteles de los dos vanos y anillo de entablamento completo.
	_box(world, Vector3(8.5, 4.2, 1.1), c + Vector3(0, 8.9, HALL_RADIUS), _m["marmol_oscuro"])
	_box(world, Vector3(8.5, 4.2, 1.1), c + Vector3(0, 8.9, -HALL_RADIUS), _m["marmol_oscuro"])
	for i in 18:
		var theta := TAU * float(i) / 18.0
		var pos := c + Vector3(sin(theta), 0, cos(theta)) * HALL_RADIUS
		_boxr(world, Vector3(7.6, 1.1, 1.3), pos + Vector3(0, 11.55, 0), theta,
			_m["marmol"])
	# Techo interior y cúpula exterior (visuales).
	_vis(g, _cyl_mesh(21.6, 21.6, 0.4, 36), c + Vector3(0, 12.3, 0), _m["piedra_oscura"])
	_vis(g, _cyl_mesh(3.0, 21.5, 4.5, 24), c + Vector3(0, 14.7, 0), _m["marmol_oscuro"])
	_build_globe(g, world)
	_build_colossi(g, world)
	_omni(g, Vector3(0, 10, 0) + c, Color(1.0, 0.82, 0.55), 0.9, 32)
	_omni(g, Vector3(-11, 6, 0) + c, Color(0.95, 0.75, 0.45), 0.5, 18)
	_omni(g, Vector3(11, 6, 0) + c, Color(0.95, 0.75, 0.45), 0.5, 18)


## EL GLOBO — el monumento del centro exacto del Salón: esfera
## dorada con los continentes en relieve oscuro y sus anillos de
## armilar, sobre su pedestal de mármol oscuro. Gira despacio
## (lo mueve el guion de la escena).
func _build_globe(g: Node3D, world: StaticBody3D) -> void:
	var c := HALL_CENTER
	_cyl(world, 3.4, 1.1, c + Vector3(0, 0.55, 0), _m["marmol_oscuro"])
	_cyl(world, 1.2, 0.55, c + Vector3(0, 1.35, 0), _m["bronce"])
	var globe := Node3D.new()
	globe.name = "Globe"
	globe.position = c + Vector3(0, 4.5, 0)
	g.add_child(globe)
	_vis(globe, _sphere_mesh(3.1, 48, 24), Vector3.ZERO, _m["globo"])
	# Los continentes: parches oscuros en relieve sobre la esfera,
	# en posiciones de latitud/longitud reconocibles — las
	# Américas miran a la entrada sur, como en el monumento.
	var patches := [
		[40.0, -20.0, 1.15], [-15.0, 0.0, 0.85], [64.0, -28.0, 0.45],
		[8.0, 50.0, 1.0], [47.0, 38.0, 0.55], [54.0, 30.0, 0.32],
		[32.0, 95.0, 1.25], [15.0, 112.0, 0.5], [37.0, 125.0, 0.38],
		[-19.0, 62.0, 0.38], [-26.0, 140.0, 0.8], [-42.0, 160.0, 0.28],
	]
	for p in patches:
		var lat := deg_to_rad(p[0])
		var lon := deg_to_rad(p[1])
		var dir := Vector3(cos(lat) * sin(lon), sin(lat), cos(lat) * cos(lon))
		var patch := MeshInstance3D.new()
		var sm := SphereMesh.new()
		sm.radius = 1.0
		sm.height = 2.0
		sm.radial_segments = 18
		sm.rings = 9
		sm.material = _m["continente"]
		patch.mesh = sm
		var basis := Basis.looking_at(dir, Vector3.UP).scaled(
			Vector3(p[2], p[2] * 0.62, p[2] * 0.30))
		patch.transform = Transform3D(basis, dir * 3.02)
		globe.add_child(patch)
	# Los anillos de armilar del monumento.
	var ring1 := _vis(globe, _torus_mesh(3.45, 3.58), Vector3.ZERO, _m["bronce"])
	ring1.rotation = Vector3(0.5, 0, 0.35)
	var ring2 := _vis(globe, _torus_mesh(3.82, 3.95), Vector3.ZERO, _m["bronce"])
	ring2.rotation = Vector3(1.25, 0.4, 0)


## LOS COLOSOS — seis figuras de mármol blanco de los líderes
## anteriores del régimen, en anillo alrededor del Salón mirando
## al globo. Seis: un anillo par que deja libres el vano sur y
## la puerta norte, y alterna de pie y sentadas como los
## monumentos clásicos. Son personajes inventados, sin nombre ni
## placa legible: el registro de los monumentos de USA, con
## diseños propios — nunca copias de presidentes reales.
func _build_colossi(g: Node3D, world: StaticBody3D) -> void:
	var ring := Node3D.new()
	ring.name = "Colosos"
	g.add_child(ring)
	var c := HALL_CENTER
	var angles := [30.0, 90.0, 150.0, 210.0, 270.0, 330.0]
	for i in angles.size():
		var theta := deg_to_rad(angles[i])
		var pos := c + Vector3(sin(theta), 0, cos(theta)) * 15.5
		var colossus := Node3D.new()
		colossus.name = "Coloso%d" % (i + 1)
		colossus.position = pos
		colossus.rotation.y = theta  # de cara al globo
		ring.add_child(colossus)
		var body := StaticBody3D.new()
		body.collision_layer = 1
		body.collision_mask = 0
		colossus.add_child(body)
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = Vector3(3.4, 8.5, 3.4)
		cs.shape = bs
		cs.position = Vector3(0, 4.25, 0)
		body.add_child(cs)
		# Plinto y placa sin nombre.
		_vis(colossus, _box_mesh(Vector3(3.2, 1.2, 3.2)), Vector3(0, 0.6, 0),
			_m["marmol_oscuro"])
		_vis(colossus, _box_mesh(Vector3(1.1, 0.7, 0.1)), Vector3(0, 0.65, -1.62),
			_m["bronce"])
		if i % 2 == 0:
			_colossus_standing(colossus, i)
		else:
			_colossus_seated(colossus, i)


## Figura de pie, con manto: el volumen clásico del monumento.
## La variante (brazo alzado / tablilla / brazos cruzados) sale
## del índice: cada líder inventado tiene su gesto.
func _colossus_standing(parent: Node3D, idx: int) -> void:
	var m: Material = _m["marmol_blanco"]
	_vis(parent, _cyl_mesh(0.8, 1.45, 3.4, 18), Vector3(0, 2.9, 0), m)
	_vis(parent, _box_mesh(Vector3(1.8, 1.5, 1.0)), Vector3(0, 5.35, 0), m)
	_vis(parent, _sphere_mesh(0.55, 20, 12), Vector3(0, 6.65, 0), m)
	match idx % 3:
		0:  # el brazo alzado
			var arm := _vis(parent, _box_mesh(Vector3(0.45, 2.3, 0.45)),
				Vector3(1.35, 6.3, 0), m)
			arm.rotation.z = -0.45
			_vis(parent, _box_mesh(Vector3(0.45, 1.8, 0.45)), Vector3(-1.15, 4.6, 0), m)
		1:  # la tablilla de la ley
			_vis(parent, _box_mesh(Vector3(1.3, 1.0, 0.12)), Vector3(0, 5.2, -1.05), m)
			var a1 := _vis(parent, _box_mesh(Vector3(0.4, 1.4, 0.4)),
				Vector3(-0.8, 5.0, -0.7), m)
			a1.rotation.x = 0.9
			var a2 := _vis(parent, _box_mesh(Vector3(0.4, 1.4, 0.4)),
				Vector3(0.8, 5.0, -0.7), m)
			a2.rotation.x = 0.9
		_:  # los brazos cruzados
			var b1 := _vis(parent, _box_mesh(Vector3(1.5, 0.4, 0.4)),
				Vector3(0, 5.45, -0.55), m)
			b1.rotation.z = 0.5
			var b2 := _vis(parent, _box_mesh(Vector3(1.5, 0.4, 0.4)),
				Vector3(0, 5.15, -0.55), m)
			b2.rotation.z = -0.5


## Figura sentada en su trono de mármol, en el mismo registro.
func _colossus_seated(parent: Node3D, idx: int) -> void:
	var m: Material = _m["marmol_blanco"]
	# El trono.
	_vis(parent, _box_mesh(Vector3(2.6, 5.0, 0.7)), Vector3(0, 3.7, 1.05), m)
	_vis(parent, _box_mesh(Vector3(2.4, 0.7, 1.9)), Vector3(0, 2.95, 0), m)
	_vis(parent, _box_mesh(Vector3(0.5, 1.8, 1.9)), Vector3(-1.2, 2.1, 0), m)
	_vis(parent, _box_mesh(Vector3(0.5, 1.8, 1.9)), Vector3(1.2, 2.1, 0), m)
	# La figura sobre el asiento.
	_vis(parent, _box_mesh(Vector3(1.8, 1.8, 0.95)), Vector3(0, 4.2, 0), m)
	_vis(parent, _sphere_mesh(0.55, 20, 12), Vector3(0, 5.65, 0), m)
	for side in [-0.55, 0.55]:
		var leg := _vis(parent, _box_mesh(Vector3(0.55, 2.0, 0.55)),
			Vector3(side, 1.95, -0.8), m)
		leg.rotation.x = -0.5
		var arm := _vis(parent, _box_mesh(Vector3(0.4, 1.6, 0.4)),
			Vector3(side * 2.1, 3.7, -0.45), m)
		arm.rotation.x = 0.35
	if idx % 3 == 2:  # uno sostiene el cetro del régimen
		_vis(parent, _cyl_mesh(0.07, 0.07, 2.6, 10), Vector3(1.45, 4.4, -0.8),
			_m["bronce"])
		_vis(parent, _sphere_mesh(0.22, 14, 8), Vector3(1.45, 5.8, -0.8), _m["oro"])


## LA PUERTA DEL BANCO — la conexión con el Bloque 001. Marco de
## mármol, placa CENTRAL BANK (la cara pública de la institución,
## por la directiva de señalética) y dos hojas de bronce que se
## abren al acercarse. Tras ella, el vestíbulo oscuro cuyo umbral
## carga el Bloque 001: esta puerta ES la entrada a la Recepción
## (Zona H) vista desde fuera.
func _build_bank_door(root: Node3D, world: StaticBody3D) -> void:
	var g := Node3D.new()
	g.name = "PuertaBanco"
	root.add_child(g)
	var z := -53.0
	# Marco de mármol.
	_box(world, Vector3(1.1, 6.8, 1.3), Vector3(-2.75, 3.4, z), _m["marmol"])
	_box(world, Vector3(1.1, 6.8, 1.3), Vector3(2.75, 3.4, z), _m["marmol"])
	_box(world, Vector3(6.6, 1.1, 1.3), Vector3(0, 7.35, z), _m["marmol"])
	_box(world, Vector3(4.4, 1.2, 0.25), Vector3(0, 6.2, z), _m["marmol_oscuro"])
	_label(g, "CENTRAL BANK", Vector3(0, 7.35, z + 0.72), 96, 0.0085)
	# Las dos hojas de bronce, sobre sus pivotes de jamba.
	_door_leaf(g, "DoorPivotL", Vector3(-2.2, 0, z), 1.0)
	_door_leaf(g, "DoorPivotR", Vector3(2.2, 0, z), -1.0)
	# El vestíbulo tras la puerta: una garganta oscura para que el
	# jugador nunca vea el vacío antes del cambio de escena.
	_box(world, Vector3(7, 1, 7.5), Vector3(0, -0.5, -56.7), _m["piedra_oscura"])
	_box(world, Vector3(0.8, 5.2, 7.5), Vector3(-3.6, 2.6, -56.7), _m["piedra_oscura"])
	_box(world, Vector3(0.8, 5.2, 7.5), Vector3(3.6, 2.6, -56.7), _m["piedra_oscura"])
	_box(world, Vector3(7.8, 0.6, 7.5), Vector3(0, 5.4, -56.7), _m["piedra_oscura"])
	_box(world, Vector3(7.8, 5.6, 0.8), Vector3(0, 2.8, -60.2), _m["piedra_oscura"])
	_omni(g, Vector3(0, 4.2, -57), Color(1.0, 0.3, 0.2), 0.45, 9)
	# Disparador de apertura y disparador de avance (la conexión).
	var door_trigger := Area3D.new()
	door_trigger.name = "DoorTrigger"
	door_trigger.collision_layer = 0
	door_trigger.collision_mask = 2
	door_trigger.position = Vector3(0, 1.5, -49.0)
	var dcs := CollisionShape3D.new()
	var dbox := BoxShape3D.new()
	dbox.size = Vector3(11, 3, 7)
	dcs.shape = dbox
	door_trigger.add_child(dcs)
	g.add_child(door_trigger)
	var advance := Area3D.new()
	advance.name = "AdvanceTrigger"
	advance.collision_layer = 0
	advance.collision_mask = 2
	advance.position = Vector3(0, 1.5, -57.0)
	var acs := CollisionShape3D.new()
	var abox := BoxShape3D.new()
	abox.size = Vector3(5, 3, 3)
	acs.shape = abox
	advance.add_child(acs)
	g.add_child(advance)


## Una hoja de la puerta del Banco, sobre su pivote de jamba.
func _door_leaf(parent: Node, leaf_name: String, pos: Vector3,
		dir_sign: float) -> void:
	var pivot := Node3D.new()
	pivot.name = leaf_name
	pivot.position = pos
	parent.add_child(pivot)
	var body := StaticBody3D.new()
	body.collision_layer = 1
	body.collision_mask = 0
	pivot.add_child(body)
	_box(body, Vector3(2.2, 5.6, 0.22), Vector3(dir_sign * 1.1, 2.8, 0), _m["bronce"])
	# El tirador dorado y la franja del ojo, en la cara del Salón.
	_vis(pivot, _box_mesh(Vector3(0.16, 1.6, 0.1)),
		Vector3(dir_sign * 1.95, 2.8, 0.18), _m["oro"])
	_vis(pivot, _cyl_mesh(0.3, 0.3, 0.08, 18),
		Vector3(dir_sign * 1.1, 4.3, 0.17), _m["oro_luz"]).rotation.x = PI / 2.0
