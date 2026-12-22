extends Node
## Constructor de la v0.1: genera player.tscn, central_bank.tscn y
## level_01.tscn (THE UNDERGROUND en bruto) y sale. Se ejecuta con:
##   godot --headless tools/builder.tscn

const MAT_CONCRETE := Color(0.16, 0.16, 0.18)
const MAT_FLOOR := Color(0.10, 0.10, 0.12)
const MAT_PILLAR := Color(0.13, 0.13, 0.15)

# --- Iluminación del Bloque 001 ------------------------------------
# Corrección de legibilidad 2026-12-21 (Sr. Stone, jugando la v14:
# «aún sigue muy obscura la iluminación»). TODOS los valores que
# gobiernan la luz del nivel viven aquí, en un solo lugar: si hay
# que reajustar, se toca una línea. El registro NO cambia — Banco
# Central tenebroso y lujoso, nunca de día ni plano —: sube la
# legibilidad (relleno, exposición y prácticos), no la receta de
# color. Diagnóstico y medición antes/después:
# DIAGNOSTICO-ILUMINACION-2026-12-21.md.
const ILUM_FONDO := Color(0.012, 0.018, 0.016)        # fondo (era 0.006, 0.010, 0.009)
const ILUM_AMBIENTE_COLOR := Color(0.50, 0.60, 0.56)  # relleno (era 0.44, 0.54, 0.50)
const ILUM_AMBIENTE_ENERGIA := 3.4                    # relleno (era 2,6)
const ILUM_BRILLO := 1.16                             # ajuste (era 1,08)
const ILUM_CONTRASTE := 1.03                          # ajuste (era 1,08: hundía las sombras)
const ILUM_SATURACION := 0.95                         # ajuste (era 0,92)
const ILUM_NIEBLA_COLOR := Color(0.10, 0.135, 0.12)   # niebla (era 0.045, 0.075, 0.065)
const ILUM_NIEBLA_DENSIDAD := 0.005                   # niebla (era 0,008)
const ILUM_SPOT_NUCLEO := 2.7                         # cenitales del salón (era 2,2)
const ILUM_SPOT_NUCLEO_N := 2.2                       # cenital norte (era 1,8)
const ILUM_SPOT_ZONA := 2.45                          # focos I, J, K (era 2,0)
const ILUM_SPOT_ZONA_L := 1.5                         # foco L, tenue por diseño (era 1,2)
const ILUM_LAMPARA_OMNI := 1.25                       # lámparas enjauladas (era 0,85)


func _mat(color: Color, emission := Color(0, 0, 0), energy := 0.0, metallic := 0.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	if energy > 0.0:
		m.emission_enabled = true
		m.emission = emission
		m.emission_energy_multiplier = energy
	m.metallic = metallic
	m.roughness = 0.85 if metallic < 0.1 else 0.4
	return m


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


func _save_scene(root: Node, path: String) -> void:
	_own_all(root)
	var ps := PackedScene.new()
	var err := ps.pack(root)
	if err != OK:
		push_error("pack falló para %s: %s" % [path, err])
		return
	err = ResourceSaver.save(ps, path)
	print("BUILD saved ", path, " err=", err)


func _box(body: StaticBody3D, size: Vector3, pos: Vector3, mat: Material) -> void:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	bm.material = mat
	mi.mesh = bm
	mi.position = pos
	body.add_child(mi)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = size
	cs.shape = bs
	cs.position = pos
	body.add_child(cs)


func _visual_box(parent: Node3D, size: Vector3, pos: Vector3, mat: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	bm.material = mat
	mi.mesh = bm
	mi.position = pos
	parent.add_child(mi)
	return mi


## Caja de vestido CON cuerpo (regla «nada traspasa nada» de
## Sr. Stone, 2026-12-21 22:58 AST): la misma caja visual que
## _visual_box pero dentro de un StaticBody3D capa 1 con su
## CollisionShape3D de caja exacta. Para piezas de vestido que
## sobresalen al espacio jugable (paneles contra muro, unidades
## de frío, revestimientos): lo que se ve, se choca.
func _solid_visual_box(parent: Node3D, size: Vector3, pos: Vector3, mat: Material) -> MeshInstance3D:
	var body := StaticBody3D.new()
	body.collision_layer = 1  # mundo_estatico
	body.collision_mask = 0
	body.position = pos
	parent.add_child(body)
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	bm.material = mat
	mi.mesh = bm
	body.add_child(mi)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = size
	cs.shape = bs
	body.add_child(cs)
	return mi


## Muestra de aspecto: viste un prop ya construido cambiando SOLO el
## material de sus mallas (material_override por instancia; la
## geometría, la colisión y la navegación no se tocan). Respeta las
## mallas cuyo material ya es emisivo (rendijas de taquilla, tiras de
## rack, pantallas): son detalles de luz existentes, no superficie.
func _dress_prop(root: Node, mat: Material) -> void:
	for n in root.find_children("*", "MeshInstance3D", true, false):
		var mi := n as MeshInstance3D
		var cur: Material = null
		if mi.mesh:
			cur = mi.mesh.surface_get_material(0)
		if cur is StandardMaterial3D and (cur as StandardMaterial3D).emission_enabled:
			continue
		mi.material_override = mat


# --- Vestido de zonas: utilidades (Etapa 5, zona de calibración H) -----------
# Piezas VISUALES (sin colisión) salvo donde se construye un cuerpo
# explícito: la navmesh se hornea SOLO desde colisionadores (máscara
# 1), así que una malla visual nunca mueve una ruta; un cuerpo nuevo
# sí, y por eso cada prop de suelo con cuerpo va pegado a un muro y
# la suite + el rehorneado lo verifican.

func _visual_cyl(parent: Node3D, r: float, h: float, pos: Vector3, mat: Material, rot := Vector3.ZERO, r_top := -1.0) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = r if r_top < 0.0 else r_top
	cm.bottom_radius = r
	cm.height = h
	cm.radial_segments = 20
	cm.material = mat
	mi.mesh = cm
	mi.position = pos
	mi.rotation_degrees = rot
	parent.add_child(mi)
	return mi


func _visual_torus(parent: Node3D, r_in: float, r_out: float, pos: Vector3, mat: Material, rot := Vector3.ZERO) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var tm := TorusMesh.new()
	tm.inner_radius = r_in
	tm.outer_radius = r_out
	tm.rings = 20
	tm.ring_segments = 10
	tm.material = mat
	mi.mesh = tm
	mi.position = pos
	mi.rotation_degrees = rot
	parent.add_child(mi)
	return mi


func _elbow(parent: Node3D, r: float, pos: Vector3, mat: Material) -> void:
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = r
	sm.height = r * 2.0
	sm.radial_segments = 16
	sm.rings = 8
	sm.material = mat
	mi.mesh = sm
	mi.position = pos
	parent.add_child(mi)


## Tubería recta de eje alineado entre dos extremos, con bridas
## periódicas. `fixed` son las dos coordenadas constantes según el
## eje: "x" -> (y, z); "y" -> (x, z); "z" -> (x, y).
func _pipe(parent: Node3D, axis: String, fixed: Vector2, from: float, to: float, r: float, mat: Material, flanges := true) -> void:
	var len := absf(to - from)
	var mid := (from + to) * 0.5
	var rot := Vector3.ZERO
	var pos := Vector3.ZERO
	match axis:
		"x":
			pos = Vector3(mid, fixed.x, fixed.y)
			rot = Vector3(0, 0, 90)
		"z":
			pos = Vector3(fixed.x, fixed.y, mid)
			rot = Vector3(90, 0, 0)
		"y":
			pos = Vector3(fixed.x, mid, fixed.y)
	if len > 0.01:
		_visual_cyl(parent, r, len, pos, mat, rot)
	if flanges:
		var n := int(len / 4.5)
		for i in range(1, n + 1):
			var t := from + (to - from) * float(i) / float(n + 1)
			var fp := pos
			match axis:
				"x": fp.x = t
				"z": fp.z = t
				"y": fp.y = t
			_visual_cyl(parent, r * 1.45, 0.09, fp, mat, rot)


## Válvula: vástago + volante (toro y dos radios) que sale de `base`
## en la dirección de eje `dir` (unitaria y alineada a un eje).
func _valve(parent: Node3D, base: Vector3, dir: Vector3, mat: Material) -> void:
	var rot := Vector3.ZERO
	if absf(dir.x) > 0.5:
		rot = Vector3(0, 0, 90)
	elif absf(dir.z) > 0.5:
		rot = Vector3(90, 0, 0)
	_visual_cyl(parent, 0.05, 0.26, base + dir * 0.13, mat, rot)
	var c := base + dir * 0.30
	_visual_torus(parent, 0.13, 0.20, c, mat, rot)
	var along_a := Vector3(0.36, 0.035, 0.035)  # radio en X
	var along_b := Vector3(0.035, 0.36, 0.035)  # radio en Y
	if absf(dir.x) > 0.5:
		along_a = Vector3(0.035, 0.035, 0.36)  # el plano del volante es YZ: radios Y y Z
	elif absf(dir.y) > 0.5:
		along_b = Vector3(0.035, 0.035, 0.36)  # el plano del volante es XZ: radios X y Z
	# dir en Z: el plano del volante es XY y valen los radios por defecto
	_visual_box(parent, along_a, c, mat)
	_visual_box(parent, along_b, c, mat)


## Señalética fría del Banco: panel oscuro apenas emisivo + Label3D.
## El texto mira hacia el +z local del soporte; `rot_y` orienta el
## conjunto. Sin nombre «ONE» (decisión abierta de Sr. Stone).
func _sign(parent: Node3D, text: String, pos: Vector3, rot_y: float, panel_size: Vector2, font_px: int, panel_mat: Material) -> void:
	var holder := Node3D.new()
	holder.position = pos
	holder.rotation_degrees = Vector3(0, rot_y, 0)
	parent.add_child(holder)
	_visual_box(holder, Vector3(panel_size.x, panel_size.y, 0.08), Vector3.ZERO, panel_mat)
	var tag := Label3D.new()
	tag.text = text
	tag.font_size = font_px
	tag.pixel_size = 0.0032
	tag.modulate = Color(0.85, 0.90, 0.96)
	tag.outline_size = 8
	tag.outline_modulate = Color(0.02, 0.03, 0.04)
	tag.position = Vector3(0, 0, 0.06)
	holder.add_child(tag)


## Barril industrial con cuerpo: visual de cilindro + colisión de
## cilindro (la pieza se apoya contra un muro; verificado por suite).
func _barrel(parent: Node3D, pos: Vector3, mat: Material, ring_mat: Material) -> void:
	var body := StaticBody3D.new()
	body.collision_layer = 1  # mundo_estatico
	body.collision_mask = 0
	body.position = pos
	parent.add_child(body)
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.29
	cm.bottom_radius = 0.29
	cm.height = 0.92
	cm.radial_segments = 18
	cm.material = mat
	mi.mesh = cm
	mi.position = Vector3(0, 0.46, 0)
	body.add_child(mi)
	for ry in [0.25, 0.67]:
		var ring := MeshInstance3D.new()
		var rm := CylinderMesh.new()
		rm.top_radius = 0.305
		rm.bottom_radius = 0.305
		rm.height = 0.045
		rm.radial_segments = 18
		rm.material = ring_mat
		ring.mesh = rm
		ring.position = Vector3(0, ry, 0)
		body.add_child(ring)
	var cs := CollisionShape3D.new()
	var cyl := CylinderShape3D.new()
	cyl.radius = 0.31
	cyl.height = 0.92
	cs.shape = cyl
	cs.position = Vector3(0, 0.46, 0)
	body.add_child(cs)


## Bolardo con cuerpo (protección de la puerta del muelle).
func _bollard(parent: Node3D, pos: Vector3, mat: Material) -> void:
	var body := StaticBody3D.new()
	body.collision_layer = 1  # mundo_estatico
	body.collision_mask = 0
	body.position = pos
	parent.add_child(body)
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.10
	cm.bottom_radius = 0.10
	cm.height = 0.95
	cm.radial_segments = 14
	cm.material = mat
	mi.mesh = cm
	mi.position = Vector3(0, 0.475, 0)
	body.add_child(mi)
	var cs := CollisionShape3D.new()
	var cyl := CylinderShape3D.new()
	cyl.radius = 0.11
	cyl.height = 0.95
	cs.shape = cyl
	cs.position = Vector3(0, 0.475, 0)
	body.add_child(cs)


## Pila de palés (con carga opcional de cajas) y UNA colisión de caja
## para todo el conjunto.
func _pallet_stack(parent: Node3D, pos: Vector3, rot_y: float, n: int, mat: Material, cargo: Array) -> void:
	var holder := Node3D.new()
	holder.position = pos
	holder.rotation_degrees = Vector3(0, rot_y, 0)
	parent.add_child(holder)
	for i in n:
		var y0 := i * 0.145
		_visual_box(holder, Vector3(1.15, 0.025, 1.15), Vector3(0, y0 + 0.012, 0), mat)
		for sz in [-0.45, 0.0, 0.45]:
			_visual_box(holder, Vector3(1.15, 0.09, 0.12), Vector3(0, y0 + 0.07, sz), mat)
		_visual_box(holder, Vector3(1.15, 0.03, 1.15), Vector3(0, y0 + 0.13, 0), mat)
	var cy := n * 0.145
	for c in cargo:
		var s: Vector3 = c
		_visual_box(holder, s, Vector3(0, cy + s.y * 0.5, 0), mat)
		cy += s.y
	var body := StaticBody3D.new()
	body.collision_layer = 1  # mundo_estatico
	body.collision_mask = 0
	holder.add_child(body)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(1.2, cy, 1.2)
	cs.shape = bs
	cs.position = Vector3(0, cy * 0.5, 0)
	body.add_child(cs)


## Cono de luz falso (la tubería Compatibility no tiene niebla
## volumétrica): cilindro abierto de alfa muy baja bajo cada foco.
func _light_shaft(parent: Node3D, pos: Vector3, mat: Material) -> void:
	# No se dibuja un cono falso. En la captura real de la cámara del
	# jugador, el cilindro translúcido anterior ocupaba casi todo el
	# encuadre y se leía como una estructura verde, no como luz.
	# Conservamos el polvo suspendido (_dust) y dejamos que las luces
	# prácticas + el Environment den profundidad. Un haz volumétrico
	# real se incorporará solo con Forward+ y presupuesto medido.
	return


## Polvo en suspensión dentro del haz: puntos diminutos que caen
## despacio; preprocesado para que el volumen nazca ya poblado.
func _dust(parent: Node3D, pos: Vector3) -> void:
	var p := GPUParticles3D.new()
	p.amount = 42
	p.lifetime = 7.0
	p.preprocess = 7.0
	p.position = pos
	p.visibility_aabb = AABB(Vector3(-4, -5.5, -4), Vector3(8, 11, 8))
	var pm := ParticleProcessMaterial.new()
	pm.direction = Vector3(0, -1, 0)
	pm.spread = 25.0
	pm.initial_velocity_min = 0.02
	pm.initial_velocity_max = 0.07
	pm.gravity = Vector3(0, -0.015, 0)
	pm.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	pm.emission_box_extents = Vector3(2.6, 5.0, 2.6)
	p.process_material = pm
	var dm := SphereMesh.new()
	dm.radius = 0.014
	dm.height = 0.028
	dm.radial_segments = 6
	dm.rings = 3
	var dmat := StandardMaterial3D.new()
	dmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	dmat.albedo_color = Color(0.75, 0.82, 0.78, 0.55)
	dmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	dm.material = dmat
	p.draw_pass_1 = dm
	parent.add_child(p)


## Lámpara industrial enjaulada colgante + su omni fría localizada.
## `pos` es la caja de la lámpara; la varilla sube hasta `rod_top_y`.
func _caged_lamp(parent: Node3D, pos: Vector3, rod_top_y: float, lamp_mat: Material, steel: Material) -> void:
	var rod_len := rod_top_y - (pos.y + 0.15)
	_visual_cyl(parent, 0.03, rod_len, Vector3(pos.x, pos.y + 0.15 + rod_len * 0.5, pos.z), steel)
	_visual_box(parent, Vector3(0.55, 0.16, 0.55), pos, steel)
	_visual_box(parent, Vector3(0.44, 0.10, 0.44), pos + Vector3(0, -0.12, 0), lamp_mat)
	for sx in [-0.26, 0.26]:
		for sz in [-0.26, 0.26]:
			_visual_box(parent, Vector3(0.03, 0.34, 0.03), pos + Vector3(sx, -0.1, sz), steel)
	var omni := OmniLight3D.new()
	omni.light_color = Color(0.66, 0.80, 0.73)
	omni.light_energy = ILUM_LAMPARA_OMNI
	omni.omni_range = 13.0
	omni.omni_attenuation = 1.1
	omni.position = pos + Vector3(0, -0.35, 0)
	parent.add_child(omni)


## Estantería de archivo de la galería: armazón de acero de tres
## baldas con cajas, y su cuerpo estático propio (una sola caja que
## envuelve la pieza). Se construye con el largo sobre el eje Z;
## rot_y_deg la gira para pegarla a un muro norte o sur.
func _archive_shelf(parent: Node3D, pos: Vector3, rot_y_deg: float,
		steel: Material, crate: Material) -> void:
	var shelf := Node3D.new()
	shelf.position = pos
	shelf.rotation_degrees = Vector3(0, rot_y_deg, 0)
	parent.add_child(shelf)
	for px in [-0.32, 0.32]:
		for pz in [-1.24, 1.24]:
			_visual_box(shelf, Vector3(0.06, 2.4, 0.06), Vector3(px, 1.2, pz), steel)
	for by in [0.35, 1.15, 1.95]:
		_visual_box(shelf, Vector3(0.7, 0.05, 2.6), Vector3(0, by, 0), steel)
	_visual_box(shelf, Vector3(0.55, 0.5, 0.7), Vector3(0, 0.63, -0.7), crate)
	_visual_box(shelf, Vector3(0.55, 0.5, 0.7), Vector3(0, 0.63, 0.45), crate)
	_visual_box(shelf, Vector3(0.55, 0.5, 0.7), Vector3(0, 1.43, 0.1), crate)
	_visual_box(shelf, Vector3(0.55, 0.42, 0.6), Vector3(0, 2.19, -0.5), crate)
	var body := StaticBody3D.new()
	body.collision_layer = 1  # mundo_estatico
	body.collision_mask = 0
	shelf.add_child(body)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(0.75, 2.4, 2.65)
	cs.shape = bs
	cs.position = Vector3(0, 1.2, 0)
	body.add_child(cs)


## VESTIDO COMPLETO DE LA ZONA H — Etapa 5, ZONA DE CALIBRACIÓN
## VISUAL (decisión «resultado primero», orden de Sr. Stone
## 2026-12-19 23:25 AST: «Haz lo correcto para la perfección»).
##
## El diagnóstico acordado: la imagen objetivo de Sr. Stone tiene
## MUNDO CONSTRUIDO y la muestra eran paredes con materiales. Esta
## función viste la zona ENTERA sobre la variante oscura y sucia:
## techo con su estructura, tuberías y conductos, utilería con
## función (regla de escala de MEZCLA-TONAL: nada de relleno sin
## función) y atmósfera. Todo cuelga de un nodo ZoneHDressing FUERA
## del nodo ZoneH (test_zone_h cuenta sus 16+16 piezas exactas).
##
## Disciplina de juego (innegociable): la geometría jugable no se
## toca. Las piezas son visuales (la navmesh se hornea solo desde
## colisionadores) y viven contra los muros o por encima de la
## cabeza; los pocos props de suelo con cuerpo (barriles, palés,
## bolardos, banco, baranda, montante, estanterías, banco de trabajo,
## transvolqueta) llevan su colisión correcta y van pegados a un
## muro o en una esquina, verificados por el rehorneado y la suite.
## El espacio de MISS BUNNY (~6 x 6 m en torno a (0, 30,5), mapa
## §4.7) queda libre: su única escenografía es el telón a su espalda.
func _dress_zone_h(level: Node3D) -> void:
	var root := Node3D.new()
	root.name = "ZoneHDressing"
	level.add_child(root)
	var hormigon: Material = load("res://assets/materials/muelle/mat_hormigon_frio.tres")
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var caja: Material = load("res://assets/materials/muelle/mat_caja_industrial.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var curtain := _mat(Color(0.30, 0.045, 0.06))
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var wet := StandardMaterial3D.new()
	wet.albedo_color = Color(0.035, 0.055, 0.05)
	wet.roughness = 0.07
	wet.metallic = 0.1
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: la zona deja de abrirse al vacío --------------------
	# Losa a la altura de los muros (12 m) y vigas de acero por
	# debajo, en retícula; los huecos de luz fría motivan los
	# prácticos. Los vanos de los focos existentes quedan libres:
	# las vigas se trazaron fuera de sus paneles de 4x4.
	_visual_box(root, Vector3(59, 0.4, 32.5), Vector3(-23.25, 12.2, 32.25), hormigon)
	for bx in [-44.0, -36.0, -20.0, -6.0, 3.0]:
		_visual_box(root, Vector3(0.8, 1.1, 31.5), Vector3(bx, 11.45, 32.25), acero)
	for bz in [21.0, 25.5, 34.0, 40.0, 46.5]:
		_visual_box(root, Vector3(58, 1.1, 0.8), Vector3(-23.25, 11.45, bz), acero)
	_visual_box(root, Vector3(3.6, 0.12, 1.2), Vector3(-34, 11.96, 23), lamp_panel)
	_visual_box(root, Vector3(3.6, 0.12, 1.2), Vector3(-2, 11.96, 20.5), lamp_panel)

	# --- Tuberías y conductos: la infraestructura de la bóveda ------
	# Carrera principal del muelle contra el muro sur, con dos
	# bajantes valvulados (puerta del muelle y extremo este).
	_pipe(root, "x", Vector2(3.3, 47.68), -51.8, 3.0, 0.16, acero)
	_pipe(root, "x", Vector2(2.82, 47.70), -51.8, 3.0, 0.11, acero)
	_pipe(root, "y", Vector2(-14.0, 47.68), 0.35, 3.3, 0.16, acero, false)
	_elbow(root, 0.17, Vector3(-14, 3.3, 47.68), acero)
	_valve(root, Vector3(-14, 1.45, 47.68), Vector3(0, 0, -1), acero)
	_pipe(root, "y", Vector2(2.6, 47.68), 0.4, 3.3, 0.16, acero, false)
	_elbow(root, 0.17, Vector3(2.6, 3.3, 47.68), acero)
	# Carrera del muro oeste de la galería y su montante valvulado.
	_pipe(root, "z", Vector2(-51.68, 3.6), 18.0, 35.0, 0.14, acero)
	_pipe(root, "y", Vector2(-51.68, 20.0), 0.3, 3.6, 0.14, acero, false)
	_elbow(root, 0.15, Vector3(-51.68, 3.6, 20.0), acero)
	_valve(root, Vector3(-51.68, 1.5, 20.0), Vector3(1, 0, 0), acero)
	# Montante de la recepción (esquina este): del suelo al techo,
	# con cuerpo fino propio y su válvula a media altura.
	var riser_body := StaticBody3D.new()
	riser_body.collision_layer = 1  # mundo_estatico
	riser_body.collision_mask = 0
	riser_body.position = Vector3(5.08, 0, 24)
	root.add_child(riser_body)
	var rmi := MeshInstance3D.new()
	var rcm := CylinderMesh.new()
	rcm.top_radius = 0.12
	rcm.bottom_radius = 0.12
	rcm.height = 11.6
	rcm.radial_segments = 16
	rcm.material = acero
	rmi.mesh = rcm
	rmi.position = Vector3(0, 5.9, 0)
	riser_body.add_child(rmi)
	var rcs := CollisionShape3D.new()
	var rcyl := CylinderShape3D.new()
	rcyl.radius = 0.15
	rcyl.height = 11.6
	rcs.shape = rcyl
	rcs.position = Vector3(0, 5.9, 0)
	riser_body.add_child(rcs)
	_elbow(root, 0.13, Vector3(5.08, 0.25, 24), acero)
	_valve(root, Vector3(5.08, 1.5, 24), Vector3(-1, 0, 0), acero)
	# Conductos de ventilación: sobre el muelle y sobre la recepción,
	# con sus difusores y varillas al techo.
	_visual_box(root, Vector3(48, 0.8, 1.1), Vector3(-24, 10.35, 39.8), acero)
	for dx in [-44.0, -32.0, -20.0, -8.0]:
		_visual_box(root, Vector3(1.4, 0.55, 0.95), Vector3(dx, 9.75, 39.8), acero)
		_visual_cyl(root, 0.025, 1.3, Vector3(dx, 11.35, 39.8), acero)
	_visual_box(root, Vector3(1.1, 0.8, 17), Vector3(-13.5, 10.35, 26.5), acero)
	for dz in [21.0, 30.0]:
		_visual_box(root, Vector3(0.95, 0.55, 1.4), Vector3(-13.5, 9.75, dz), acero)

	# --- El muelle de carga ------------------------------------------
	# Puerta seccional sobre el muro sur (por ella entra la carga de
	# la bóveda): jambas, dintel y cinco hojas de acero acanalado.
	for sx in [-17.3, -10.7]:
		_visual_box(root, Vector3(0.35, 4.9, 0.3), Vector3(sx, 2.45, 47.8), dark)
	_visual_box(root, Vector3(7.0, 0.45, 0.3), Vector3(-14, 4.95, 47.8), dark)
	for i in 5:
		_visual_box(root, Vector3(6.3, 0.86, 0.14), Vector3(-14, 0.48 + i * 0.92, 47.86), acero)
	# Placa niveladora ante la puerta y sus bolardos de protección.
	_visual_box(root, Vector3(3.2, 0.05, 2.2), Vector3(-14, 0.025, 46.55), dark)
	_bollard(root, Vector3(-17.7, 0, 46.8), acero)
	_bollard(root, Vector3(-10.3, 0, 46.8), acero)
	# Báscula industrial de suelo con su poste de lectura.
	_visual_box(root, Vector3(2.0, 0.05, 2.0), Vector3(-24, 0.025, 45.3), dark)
	_visual_cyl(root, 0.05, 1.3, Vector3(-25.2, 0.65, 46.2), acero)
	_visual_box(root, Vector3(0.42, 0.32, 0.08), Vector3(-25.2, 1.48, 46.2), sign_panel)
	# Transvolqueta aparcada contra el tabique, horquillas al sur.
	var jack := Node3D.new()
	jack.position = Vector3(-8.5, 0, 38.6)
	root.add_child(jack)
	for fx in [-0.26, 0.26]:
		_visual_box(jack, Vector3(0.14, 0.05, 1.15), Vector3(fx, 0.07, 0.45), acero)
	_visual_box(jack, Vector3(0.52, 0.55, 0.35), Vector3(0, 0.32, -0.25), dark)
	var handle := _visual_cyl(jack, 0.025, 1.1, Vector3(0, 0.85, -0.55), acero)
	handle.rotation_degrees = Vector3(-35, 0, 0)
	var jack_body := StaticBody3D.new()
	jack_body.collision_layer = 1  # mundo_estatico
	jack_body.collision_mask = 0
	jack.add_child(jack_body)
	var jcs := CollisionShape3D.new()
	var jbs := BoxShape3D.new()
	jbs.size = Vector3(0.7, 0.65, 1.6)
	jcs.shape = jbs
	jcs.position = Vector3(0, 0.32, 0.3)
	jack_body.add_child(jcs)
	# Polipasto de la VigaMuelle con una caja suspendida a media izada:
	# la carga de la bóveda, congelada a mitad de su gesto.
	_visual_cyl(root, 0.028, 4.3, Vector3(-20, 9.35, 42.5), dark)
	_visual_box(root, Vector3(0.28, 0.42, 0.18), Vector3(-20, 7.0, 42.5), dark)
	for a in [-0.304, 0.304]:
		for b in [-0.304, 0.304]:
			_visual_cyl(root, 0.016, 1.15, Vector3(-20 + a, 6.35, 42.5 + b), dark)
	_visual_box(root, Vector3(0.95, 0.95, 0.95), Vector3(-20, 5.3, 42.5), caja)
	# Palés y barriles: la mercancía en espera, contra los muros.
	_pallet_stack(root, Vector3(-47.6, 0, 39.6), 0.0, 4, caja, [])
	_pallet_stack(root, Vector3(3.7, 0, 46.6), 12.0, 2, caja,
		[Vector3(0.95, 0.95, 0.95), Vector3(0.7, 0.7, 0.7)])
	for bp in [Vector3(-51.45, 0, 38.6), Vector3(-51.45, 0, 39.55),
			Vector3(-50.55, 0, 39.05), Vector3(-51.45, 0, 40.5)]:
		_barrel(root, bp, acero, dark)
	for bp in [Vector3(4.95, 0, 40.6), Vector3(4.95, 0, 41.55),
			Vector3(4.05, 0, 41.05)]:
		_barrel(root, bp, acero, dark)
	# Marcas de suelo desgastadas: el carril del spawn a la boca y la
	# barra de parada ante ella; el charco grande ante la puerta.
	_visual_box(root, Vector3(0.14, 0.006, 9.0), Vector3(-2.4, 0.012, 42.6), marking)
	_visual_box(root, Vector3(0.14, 0.006, 9.0), Vector3(2.4, 0.012, 42.6), marking)
	_visual_box(root, Vector3(4.2, 0.006, 0.4), Vector3(0, 0.012, 38.3), marking)
	_visual_box(root, Vector3(4.6, 0.012, 3.0), Vector3(-13.5, 0.008, 44.6), wet)

	# --- La recepción -------------------------------------------------
	# EL TELÓN ROJO de MISS BUNNY (guion §3.2): tras ella, a un paso
	# de su punto (0, 30,5), cruzando el corredor con su abertura
	# central — el jugador lo atraviesa por el centro tras la escena.
	# Es tela, no luz: el único rojo escénico del bloque. Sin
	# colisión: la ruta del corredor pasa por su abertura.
	_visual_cyl(root, 0.045, 8.0, Vector3(0, 5.35, 29.3), acero, Vector3(0, 0, 90))
	_visual_box(root, Vector3(7.9, 1.0, 0.16), Vector3(0, 4.8, 29.3), curtain)
	_visual_box(root, Vector3(7.9, 0.09, 0.2), Vector3(0, 4.28, 29.3), dark)
	for side in [-1.0, 1.0]:
		for i in 5:
			var cx: float = side * (1.12 + i * 0.63)
			var strip := _visual_box(root, Vector3(0.60, 4.3, 0.10),
				Vector3(cx, 2.15, 29.3 + (0.055 if i % 2 == 0 else -0.055)), curtain)
			strip.rotation_degrees = Vector3(0, side * (2.0 if i % 2 == 0 else -2.0), 0)
	# Baranda de turnos al oeste del mostrador: ordena la espera sin
	# tocar la ruta (la boca A<->H queda al este de la baranda).
	var rail_body := StaticBody3D.new()
	rail_body.collision_layer = 1  # mundo_estatico
	rail_body.collision_mask = 0
	rail_body.position = Vector3(-5.6, 0, 34.75)
	root.add_child(rail_body)
	for pz in [-1.55, 1.55]:
		_visual_cyl(rail_body, 0.05, 0.95, Vector3(0, 0.475, pz), acero)
	_visual_cyl(rail_body, 0.035, 3.1, Vector3(0, 0.88, 0), acero, Vector3(90, 0, 0))
	_visual_cyl(rail_body, 0.035, 3.1, Vector3(0, 0.52, 0), acero, Vector3(90, 0, 0))
	var rcs2 := CollisionShape3D.new()
	var rbs := BoxShape3D.new()
	rbs.size = Vector3(0.18, 1.0, 3.3)
	rcs2.shape = rbs
	rcs2.position = Vector3(0, 0.5, 0)
	rail_body.add_child(rcs2)
	# Banco de espera contra el muro del fondo, al este de la boca.
	var bench := Node3D.new()
	bench.position = Vector3(3.9, 0, 33.7)
	root.add_child(bench)
	_visual_box(bench, Vector3(2.3, 0.07, 0.55), Vector3(0, 0.46, 0), acero)
	_visual_box(bench, Vector3(2.3, 0.55, 0.07), Vector3(0, 0.85, -0.28), acero)
	for lx in [-1.0, 1.0]:
		_visual_box(bench, Vector3(0.06, 0.44, 0.45), Vector3(lx, 0.22, 0), dark)
	var bbody := StaticBody3D.new()
	bbody.collision_layer = 1  # mundo_estatico
	bbody.collision_mask = 0
	bench.add_child(bbody)
	var bcs := CollisionShape3D.new()
	var bbs := BoxShape3D.new()
	bbs.size = Vector3(2.35, 0.95, 0.62)
	bcs.shape = bbs
	bcs.position = Vector3(0, 0.47, 0)
	bbody.add_child(bcs)
	# Tablero de turnos sobre la cara este del tabique de la galería.
	var board := Node3D.new()
	board.position = Vector3(-15.42, 2.3, 21.5)
	board.rotation_degrees = Vector3(0, 90, 0)
	root.add_child(board)
	_visual_box(board, Vector3(2.6, 1.5, 0.08), Vector3.ZERO, sign_panel)
	for ry in [-0.4, 0.0, 0.4]:
		_visual_box(board, Vector3(2.2, 0.07, 0.03), Vector3(0, ry, 0.06),
			_mat(Color(0.02, 0.05, 0.08), Color(0.3, 0.6, 0.9), 1.0))

	# --- La galería suroeste ------------------------------------------
	# Estanterías de archivo con sus cajas: una contra el muro oeste
	# y otra contra el muro norte, formando la esquina de archivo.
	# (La segunda NO va al muro oeste a z=30: esa es la línea del
	# empuje oeste de test_zone_h, que debe llegar a la cara del
	# muro — la pieza se mueve, nunca la ruta.)
	_archive_shelf(root, Vector3(-51.55, 0, 22), 0.0, acero, caja)
	_archive_shelf(root, Vector3(-44, 0, 17.45), 90.0, acero, caja)
	# Banco de trabajo de mantenimiento contra el muro norte.
	var wb := Node3D.new()
	wb.position = Vector3(-34, 0, 17.75)
	root.add_child(wb)
	_visual_box(wb, Vector3(2.6, 0.09, 0.8), Vector3(0, 0.92, 0), acero)
	for lx in [-1.2, 1.2]:
		_visual_box(wb, Vector3(0.08, 0.9, 0.7), Vector3(lx, 0.45, 0), dark)
	_visual_box(wb, Vector3(0.7, 0.35, 0.5), Vector3(-0.7, 1.14, 0), dark)
	_visual_box(wb, Vector3(0.3, 0.22, 0.3), Vector3(0.6, 1.08, 0.1), caja)
	var wbody := StaticBody3D.new()
	wbody.collision_layer = 1  # mundo_estatico
	wbody.collision_mask = 0
	wb.add_child(wbody)
	var wcs := CollisionShape3D.new()
	var wbs := BoxShape3D.new()
	wbs.size = Vector3(2.7, 1.0, 0.9)
	wcs.shape = wbs
	wcs.position = Vector3(0, 0.5, 0)
	wbody.add_child(wcs)
	# Rejilla de drenaje del suelo de la galería.
	_visual_box(root, Vector3(1.3, 0.015, 1.3), Vector3(-30, 0.008, 28), dark)
	for i in 4:
		_visual_box(root, Vector3(1.2, 0.008, 0.07), Vector3(-30, 0.016, 27.6 + i * 0.27), acero)

	# --- Señalética fría del Banco -------------------------------------
	_sign(root, "MUELLE 01 · CARGA", Vector3(-14, 5.9, 47.9), 180.0, Vector2(7.4, 1.1), 128, sign_panel)
	_sign(root, "RECEPCIÓN", Vector3(0, 4.3, 33.10), 0.0, Vector2(5.4, 1.0), 128, sign_panel)
	_sign(root, "ACCESO RESTRINGIDO", Vector3(-10, 3.6, 37.58), 0.0, Vector2(4.6, 0.8), 96, sign_panel)
	_sign(root, "DEPÓSITOS · VENTANILLA", Vector3(5.44, 2.7, 34.9), -90.0, Vector2(3.6, 0.8), 96, sign_panel)
	_sign(root, "MANTENIMIENTO", Vector3(-34, 3.1, 17.08), 0.0, Vector2(3.8, 0.8), 96, sign_panel)

	# --- Atmósfera ------------------------------------------------------
	# Lámparas enjauladas: la de la galería cuelga de la losa; la del
	# muelle oeste, de la VigaMuelle. Cada una trae su omni fría.
	_caged_lamp(root, Vector3(-30, 8.3, 27), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(-38, 6.9, 42.5), 11.5, lamp_panel, acero)
	# Haces falsos bajo los tres focos de la zona y polvo en los dos
	# del muelle (la Compatibility no tiene niebla volumétrica).
	_light_shaft(root, Vector3(-30, 5.8, 43), shaft_mat)
	_light_shaft(root, Vector3(0, 5.8, 43), shaft_mat)
	_light_shaft(root, Vector3(-10.5, 5.8, 28), shaft_mat)
	_dust(root, Vector3(0, 5.6, 43))
	_dust(root, Vector3(-30, 5.6, 43))


func _dress_zone_a(level: Node3D) -> void:
	# Vestido de la Zona A · ENTRY (Etapa 5, estándar aprobado
	# 2026-12-20): el corredor inundado entre la recepción de H y el
	# salón G (x en [-4, 4], z en [16.5, 32.5], muros de 12 m).
	# TODO el vestido es VISUAL y va pegado a los muros o al techo:
	# el corredor es una ruta de paso (H<->G) y ni su geometría, ni
	# sus colisiones ni su navegación cambian — ningún cuerpo nuevo.
	var root := Node3D.new()
	root.name = "ZoneADressing"
	level.add_child(root)
	var hormigon: Material = load("res://assets/materials/muelle/mat_hormigon_frio.tres")
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var wet := StandardMaterial3D.new()
	wet.albedo_color = Color(0.035, 0.055, 0.05)
	wet.roughness = 0.07
	wet.metallic = 0.1
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: el corredor deja de abrirse al vacío ------------------
	_visual_box(root, Vector3(10.5, 0.4, 17.5), Vector3(0, 12.2, 24.5), hormigon)
	for bz in [19.0, 24.5, 30.0]:
		_visual_box(root, Vector3(9.6, 1.1, 0.8), Vector3(0, 11.45, bz), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(0, 11.96, 24.5), lamp_panel)

	# --- El agua: lámina continua hasta el tobillo ---------------------
	# Visual solamente (y = 0,012): el chapoteo ya lo gobierna la
	# zona de sonido A; la lámina no frena ni colisiona.
	var lamina := _visual_box(root, Vector3(7.9, 0.012, 15.8), Vector3(0, 0.012, 24.5), wet)
	lamina.name = "LaminaAguaA"
	# Charcos más oscuros donde el agua se asienta contra los muros.
	_visual_box(root, Vector3(1.6, 0.008, 3.4), Vector3(-3.0, 0.02, 20.0), dark)
	_visual_box(root, Vector3(1.4, 0.008, 2.6), Vector3(3.1, 0.02, 28.6), dark)

	# --- Drenaje: la infraestructura que mantiene el corredor a flote ---
	# Carreras de tubería contra ambos muros con bajantes valvulados:
	# es la red que bombea el corredor hacia la Cisterna.
	_pipe(root, "z", Vector2(3.84, 3.1), 17.2, 31.8, 0.13, acero)
	_pipe(root, "z", Vector2(3.90, 2.66), 17.2, 31.8, 0.09, acero)
	_pipe(root, "z", Vector2(-3.84, 3.1), 17.2, 31.8, 0.13, acero)
	for sx in [-3.84, 3.84]:
		for bz2 in [20.0, 29.0]:
			_pipe(root, "y", Vector2(sx, bz2), 0.3, 3.1, 0.13, acero, false)
			_elbow(root, 0.14, Vector3(sx, 3.1, bz2), acero)
			_valve(root, Vector3(sx, 1.4, bz2), Vector3(-signf(sx), 0, 0), acero)
	# Bandeja de cables alta contra el muro oeste, con sus cajas.
	_visual_box(root, Vector3(0.45, 0.22, 15.0), Vector3(-3.72, 5.3, 24.5), acero)
	for bz3 in [19.5, 24.5, 29.5]:
		_visual_box(root, Vector3(0.3, 0.45, 0.6), Vector3(-3.68, 4.95, bz3), dark)
	# Rejillas de drenaje del suelo: una ante cada boca del corredor.
	for gz in [18.2, 30.8]:
		_visual_box(root, Vector3(2.6, 0.015, 1.1), Vector3(0, 0.02, gz), dark)
		for i in 5:
			_visual_box(root, Vector3(2.5, 0.008, 0.07), Vector3(0, 0.03, gz - 0.44 + i * 0.22), acero)
	# Marcas de suelo desgastadas: los carriles del paso, contra los muros.
	for mx in [-3.3, 3.3]:
		_visual_box(root, Vector3(0.14, 0.006, 14.6), Vector3(mx, 0.026, 24.5), marking)

	# --- Señalética fría del Banco --------------------------------------
	_sign(root, "ENTRY · ACCESO", Vector3(3.94, 3.1, 24.5), -90.0, Vector2(4.2, 0.85), 96, sign_panel)
	_sign(root, "RECEPCIÓN · MUELLE", Vector3(-3.94, 3.1, 24.5), 90.0, Vector2(4.2, 0.85), 96, sign_panel)

	# --- Atmósfera --------------------------------------------------------
	_caged_lamp(root, Vector3(0, 8.3, 20.5), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(0, 8.3, 28.5), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(0, 5.8, 24.5), shaft_mat)
	_dust(root, Vector3(0, 5.6, 24.5))


func _dress_zone_b(level: Node3D) -> void:
	# Vestido de la Zona B · SERVER ROOM (Etapa 5, estándar aprobado
	# 2026-12-20): la sala de servidores del NodeB (x en
	# [-28.5, -10.5], z en [-28.5, -16.5], muros de 12 m).
	# TODO el vestido es VISUAL y va pegado a los muros o al techo:
	# la sala es zona de hackeo y de loop entre racks; ni su
	# geometría, ni sus colisiones ni su navegación cambian —
	# ningún cuerpo nuevo.
	var root := Node3D.new()
	root.name = "ZoneBDressing"
	level.add_child(root)
	var hormigon: Material = load("res://assets/materials/muelle/mat_hormigon_frio.tres")
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: la sala deja de abrirse al vacío ----------------------
	_visual_box(root, Vector3(18.5, 0.4, 12.5), Vector3(-19.5, 12.2, -22.5), hormigon)
	for bx in [-26.0, -19.5, -13.0]:
		_visual_box(root, Vector3(0.8, 1.1, 11.5), Vector3(bx, 11.45, -22.5), acero)
	for bz in [-26.0, -19.0]:
		_visual_box(root, Vector3(17.5, 1.1, 0.8), Vector3(-19.5, 11.45, bz), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(-19.5, 11.96, -22.5), lamp_panel)

	# --- Refrigeración: la infraestructura que mantiene viva la sala --
	# Carreras contra el muro norte con bajantes valvulados y carrera
	# del muro oeste: es la red de frío de los racks del NodeB.
	_pipe(root, "x", Vector2(3.4, -28.32), -28.0, -11.0, 0.14, acero)
	_pipe(root, "x", Vector2(2.95, -28.38), -28.0, -11.0, 0.09, acero)
	_pipe(root, "z", Vector2(-28.32, 3.4), -28.0, -17.0, 0.13, acero)
	for dx in [-27.5, -11.5]:
		_pipe(root, "y", Vector2(dx, -28.32), 0.3, 3.4, 0.14, acero, false)
		_elbow(root, 0.15, Vector3(dx, 3.4, -28.32), acero)
		_valve(root, Vector3(dx, 1.4, -28.32), Vector3(0, 0, 1), acero)
	_pipe(root, "y", Vector2(-28.32, -20.0), 0.3, 3.4, 0.13, acero, false)
	_elbow(root, 0.14, Vector3(-28.32, 3.4, -20.0), acero)
	_valve(root, Vector3(-28.32, 1.4, -20.0), Vector3(1, 0, 0), acero)
	# Conducto de ventilación sobre el muro norte, con difusores.
	_visual_box(root, Vector3(16.0, 0.8, 1.1), Vector3(-19.5, 10.35, -27.6), acero)
	for dx2 in [-26.0, -21.0, -16.0, -12.0]:
		_visual_box(root, Vector3(1.4, 0.55, 0.95), Vector3(dx2, 9.75, -27.6), acero)
		_visual_cyl(root, 0.025, 1.3, Vector3(dx2, 11.35, -27.6), acero)
	# Unidades de frío (CRAC) como paneles someros contra el muro
	# oeste: marco y rejilla, sin volumen jugable nuevo.
	# Auditoría de colisiones (2026-12-21): las unidades iban en
	# x=-28.28, dentro del vano del arco B<->L (z=-20.5) — sin
	# cuerpo se atravesaban y con cuerpo tapaban el paso. Van
	# contra los tramos de muro oeste (z=-26 y z=-18), dentro de
	# la sala, visibles y CON cuerpo (_solid_visual_box).
	for cz in [-26.0, -18.0]:
		_solid_visual_box(root, Vector3(0.3, 2.3, 1.9), Vector3(-27.8, 1.15, cz), dark)
		for i in 5:
			_visual_box(root, Vector3(0.06, 0.08, 1.6), Vector3(-27.62, 0.5 + i * 0.35, cz), acero)

	# --- Los racks: bandeja de cables sobre la fila del NodeB ---------
	_visual_box(root, Vector3(11.5, 0.18, 0.55), Vector3(-20, 2.92, -26.5), acero)
	for dx3 in [-24.0, -20.0, -16.0]:
		_visual_box(root, Vector3(0.35, 0.4, 0.5), Vector3(dx3, 2.68, -26.5), dark)

	# --- Suelo técnico: pasillo frío y retícula de paneles -------------
	var placa := _visual_box(root, Vector3(9.0, 0.012, 1.8), Vector3(-20, 0.012, -24.6), dark)
	placa.name = "PlacaPasilloFrioB"
	for gx in [-25.0, -21.5, -18.0, -14.5]:
		_visual_box(root, Vector3(0.06, 0.006, 11.0), Vector3(gx, 0.014, -22.5), marking)
	for mx in [-27.8, -11.2]:
		_visual_box(root, Vector3(0.14, 0.006, 11.0), Vector3(mx, 0.014, -22.5), marking)

	# --- Señalética fría del Banco --------------------------------------
	_sign(root, "SERVER ROOM · B", Vector3(-19.5, 3.9, -28.38), 0.0, Vector2(5.0, 0.9), 96, sign_panel)
	_sign(root, "REFRIGERACIÓN · NO OBSTRUIR", Vector3(-28.38, 3.1, -22.5), 90.0, Vector2(4.2, 0.85), 96, sign_panel)

	# --- Atmósfera --------------------------------------------------------
	_caged_lamp(root, Vector3(-24, 8.3, -21), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(-15, 8.3, -24), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(-19.5, 5.8, -22.5), shaft_mat)
	_dust(root, Vector3(-19.5, 5.6, -22.5))


func _dress_zone_c(level: Node3D) -> void:
	# Vestido de la Zona C · WEST HALL (Etapa 5, estándar aprobado
	# 2026-12-20): el pasillo oeste del taller y la zona oscura
	# (x en [-28.5, -10.5], z en [-16.5, 16.5], muros de 12 m).
	# TODO el vestido es VISUAL y va pegado a los muros o al techo:
	# el pasillo es ruta de loop y de sigilo entre el salón y el
	# anillo L; ni su geometría, ni sus colisiones ni su
	# navegación cambian — ningún cuerpo nuevo.
	var root := Node3D.new()
	root.name = "ZoneCDressing"
	level.add_child(root)
	var hormigon: Material = load("res://assets/materials/muelle/mat_hormigon_frio.tres")
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: el pasillo deja de abrirse al vacío -------------------
	_visual_box(root, Vector3(18.5, 0.4, 33.5), Vector3(-19.5, 12.2, 0), hormigon)
	for bx in [-26.0, -19.5, -13.0]:
		_visual_box(root, Vector3(0.8, 1.1, 32.5), Vector3(bx, 11.45, 0), acero)
	for bz in [-12.0, 0.0, 12.0]:
		_visual_box(root, Vector3(17.5, 1.1, 0.8), Vector3(-19.5, 11.45, bz), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(-19.5, 11.96, 0), lamp_panel)

	# --- Servicios del muro oeste: la red que alimenta el taller ------
	# Carreras contra la cara del muro (x = -28.0) con bajantes
	# valvulados: es la red de servicio del pasillo y del taller.
	_pipe(root, "z", Vector2(-27.82, 3.4), -16.0, 16.0, 0.13, acero)
	_pipe(root, "z", Vector2(-27.88, 2.95), -16.0, 16.0, 0.09, acero)
	for dz in [-12.0, 12.0]:
		_pipe(root, "y", Vector2(-27.82, dz), 0.3, 3.4, 0.13, acero, false)
		_elbow(root, 0.14, Vector3(-27.82, 3.4, dz), acero)
		_valve(root, Vector3(-27.82, 1.4, dz), Vector3(1, 0, 0), acero)
	# Carrera del muro sur (cara z = 16.0) con sus dos bajantes.
	_pipe(root, "x", Vector2(3.1, 15.82), -28.0, -11.0, 0.13, acero)
	for dx in [-27.0, -12.0]:
		_pipe(root, "y", Vector2(dx, 15.82), 0.3, 3.1, 0.13, acero, false)
		_elbow(root, 0.14, Vector3(dx, 3.1, 15.82), acero)
		_valve(root, Vector3(dx, 1.4, 15.82), Vector3(0, 0, -1), acero)
	# Conducto de ventilación sobre el muro oeste, con difusores.
	_visual_box(root, Vector3(1.1, 0.8, 20.0), Vector3(-27.55, 10.35, 0), acero)
	for dz2 in [-12.0, -4.0, 4.0, 12.0]:
		_visual_box(root, Vector3(0.95, 0.55, 1.4), Vector3(-27.55, 9.75, dz2), acero)
		_visual_cyl(root, 0.025, 1.3, Vector3(-27.55, 11.35, dz2), acero)

	# --- El taller: bandeja de cables y placa de trabajo ---------------
	# Bandeja sobre la estación del taller (muro oeste, z = -8) con
	# sus cajas de conexión: la alimentación del banco de trabajo.
	_visual_box(root, Vector3(0.55, 0.18, 7.5), Vector3(-27.7, 2.92, -8), acero)
	for dz3 in [-11.0, -8.0, -5.0]:
		_visual_box(root, Vector3(0.35, 0.4, 0.5), Vector3(-27.68, 2.68, dz3), dark)
	# Placa de trabajo ante el taller: el suelo reforzado del banco.
	var placa := _visual_box(root, Vector3(3.6, 0.012, 4.6), Vector3(-26.2, 0.012, -8), dark)
	placa.name = "PlacaTallerC"

	# --- Suelo: retícula de paneles y carriles del paso -----------------
	for gz in [-12.0, -6.0, 6.0, 12.0]:
		_visual_box(root, Vector3(17.0, 0.006, 0.06), Vector3(-19.5, 0.014, gz), marking)
	for mx in [-27.8, -11.2]:
		_visual_box(root, Vector3(0.14, 0.006, 32.0), Vector3(mx, 0.014, 0), marking)

	# --- Señalética fría del Banco --------------------------------------
	_sign(root, "WEST HALL · C", Vector3(-27.94, 3.9, -6), 90.0, Vector2(5.0, 0.9), 96, sign_panel)
	_sign(root, "TALLER · MANTENIMIENTO", Vector3(-19.5, 3.1, 15.94), 180.0, Vector2(4.2, 0.85), 96, sign_panel)

	# --- Atmósfera --------------------------------------------------------
	_caged_lamp(root, Vector3(-24, 8.3, -8), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(-15, 8.3, 8), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(-19.5, 5.8, 0), shaft_mat)
	_dust(root, Vector3(-19.5, 5.6, 0))


func _dress_zone_d(level: Node3D) -> void:
	# Vestido de la Zona D · NETWORK ROOM (Etapa 5, estándar aprobado
	# 2026-12-20): la sala de red del NodeD (x en [10.5, 28.5], z en
	# [-28.5, -16.5], muros de 12 m), espejo este de la Zona B.
	# TODO el vestido es VISUAL y va pegado a los muros o al techo:
	# la sala es zona de hackeo y de loop entre racks; ni su
	# geometría, ni sus colisiones ni su navegación cambian —
	# ningún cuerpo nuevo.
	var root := Node3D.new()
	root.name = "ZoneDDressing"
	level.add_child(root)
	var hormigon: Material = load("res://assets/materials/muelle/mat_hormigon_frio.tres")
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: la sala deja de abrirse al vacío ----------------------
	_visual_box(root, Vector3(18.5, 0.4, 12.5), Vector3(19.5, 12.2, -22.5), hormigon)
	for bx in [13.0, 19.5, 26.0]:
		_visual_box(root, Vector3(0.8, 1.1, 11.5), Vector3(bx, 11.45, -22.5), acero)
	for bz in [-26.0, -19.0]:
		_visual_box(root, Vector3(17.5, 1.1, 0.8), Vector3(19.5, 11.45, bz), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(19.5, 11.96, -22.5), lamp_panel)

	# --- Troncales de red: la infraestructura que une la sala ---------
	# Carreras contra el muro norte con bajantes valvulados y carrera
	# del muro este: son los troncales que alimentan el NodeD.
	_pipe(root, "x", Vector2(3.4, -28.32), 11.0, 28.0, 0.14, acero)
	_pipe(root, "x", Vector2(2.95, -28.38), 11.0, 28.0, 0.09, acero)
	_pipe(root, "z", Vector2(28.32, 3.4), -28.0, -17.0, 0.13, acero)
	for dx in [11.5, 27.5]:
		_pipe(root, "y", Vector2(dx, -28.32), 0.3, 3.4, 0.14, acero, false)
		_elbow(root, 0.15, Vector3(dx, 3.4, -28.32), acero)
		_valve(root, Vector3(dx, 1.4, -28.32), Vector3(0, 0, 1), acero)
	_pipe(root, "y", Vector2(28.32, -20.0), 0.3, 3.4, 0.13, acero, false)
	_elbow(root, 0.14, Vector3(28.32, 3.4, -20.0), acero)
	_valve(root, Vector3(28.32, 1.4, -20.0), Vector3(-1, 0, 0), acero)
	# Conducto de ventilación sobre el muro norte, con difusores.
	_visual_box(root, Vector3(16.0, 0.8, 1.1), Vector3(19.5, 10.35, -27.6), acero)
	for dx2 in [12.0, 16.0, 21.0, 26.0]:
		_visual_box(root, Vector3(1.4, 0.55, 0.95), Vector3(dx2, 9.75, -27.6), acero)
		_visual_cyl(root, 0.025, 1.3, Vector3(dx2, 11.35, -27.6), acero)
	# Paneles de parcheo (patch panels) como paneles someros contra
	# el muro este: marco y rejilla, sin volumen jugable nuevo.
	# Auditoría de colisiones (2026-12-21): los paneles iban en
	# x=28.28, dentro del vano del arco D<->K (z=-20.5) — sin
	# cuerpo se atravesaban y con cuerpo tapaban el paso. Van
	# contra los tramos de muro este (z=-25 y z=-14), dentro de
	# la sala, visibles y CON cuerpo (_solid_visual_box).
	for cz in [-25.0, -14.0]:
		_solid_visual_box(root, Vector3(0.3, 2.3, 1.9), Vector3(27.8, 1.15, cz), dark)
		for i in 5:
			_visual_box(root, Vector3(0.06, 0.08, 1.6), Vector3(27.62, 0.5 + i * 0.35, cz), acero)

	# --- Los racks: bandeja de cables sobre la fila del NodeD ---------
	_visual_box(root, Vector3(11.5, 0.18, 0.55), Vector3(20, 2.92, -26.5), acero)
	for dx3 in [16.0, 20.0, 24.0]:
		_visual_box(root, Vector3(0.35, 0.4, 0.5), Vector3(dx3, 2.68, -26.5), dark)

	# --- Suelo técnico: pasillo de red y retícula de paneles ----------
	var placa := _visual_box(root, Vector3(9.0, 0.012, 1.8), Vector3(20, 0.012, -24.6), dark)
	placa.name = "PlacaPasilloRedD"
	for gx in [14.5, 18.0, 21.5, 25.0]:
		_visual_box(root, Vector3(0.06, 0.006, 11.0), Vector3(gx, 0.014, -22.5), marking)
	for mx in [11.2, 27.8]:
		_visual_box(root, Vector3(0.14, 0.006, 11.0), Vector3(mx, 0.014, -22.5), marking)

	# --- Señalética fría del Banco --------------------------------------
	_sign(root, "NETWORK ROOM · D", Vector3(19.5, 3.9, -28.38), 0.0, Vector2(5.0, 0.9), 96, sign_panel)
	_sign(root, "ENLACES · FIBRA", Vector3(28.38, 3.1, -22.5), -90.0, Vector2(4.2, 0.85), 96, sign_panel)

	# --- Atmósfera --------------------------------------------------------
	_caged_lamp(root, Vector3(15, 8.3, -24), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(24, 8.3, -21), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(19.5, 5.8, -22.5), shaft_mat)
	_dust(root, Vector3(19.5, 5.6, -22.5))


func _dress_zone_e(level: Node3D) -> void:
	# Vestido de la Zona E · EAST HALL (Etapa 5, estándar aprobado
	# 2026-12-20): el pasillo este del procesador y la zona oscura
	# (x en [10.5, 28.5], z en [-16.5, 16.5], muros de 12 m), espejo
	# este de la Zona C. TODO el vestido es VISUAL y va pegado a los
	# muros o al techo: el pasillo es ruta de loop y de sigilo entre
	# el salón y la Tesorería; ni su geometría, ni sus colisiones ni
	# su navegación cambian — ningún cuerpo nuevo.
	var root := Node3D.new()
	root.name = "ZoneEDressing"
	level.add_child(root)
	var hormigon: Material = load("res://assets/materials/muelle/mat_hormigon_frio.tres")
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: el pasillo deja de abrirse al vacío -------------------
	_visual_box(root, Vector3(18.5, 0.4, 33.5), Vector3(19.5, 12.2, 0), hormigon)
	for bx in [13.0, 19.5, 26.0]:
		_visual_box(root, Vector3(0.8, 1.1, 32.5), Vector3(bx, 11.45, 0), acero)
	for bz in [-12.0, 0.0, 12.0]:
		_visual_box(root, Vector3(17.5, 1.1, 0.8), Vector3(19.5, 11.45, bz), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(19.5, 11.96, 0), lamp_panel)

	# --- Servicios del muro este: la red que alimenta el procesador ---
	# Carreras contra la cara del muro (x = 28.0) con bajantes
	# valvulados: es la red de servicio del pasillo y del procesador.
	_pipe(root, "z", Vector2(27.82, 3.4), -16.0, 16.0, 0.13, acero)
	_pipe(root, "z", Vector2(27.88, 2.95), -16.0, 16.0, 0.09, acero)
	for dz in [-12.0, 12.0]:
		_pipe(root, "y", Vector2(27.82, dz), 0.3, 3.4, 0.13, acero, false)
		_elbow(root, 0.14, Vector3(27.82, 3.4, dz), acero)
		_valve(root, Vector3(27.82, 1.4, dz), Vector3(-1, 0, 0), acero)
	# Carrera del muro sur (cara z = 16.0) con sus dos bajantes.
	_pipe(root, "x", Vector2(3.1, 15.82), 11.0, 28.0, 0.13, acero)
	for dx in [12.0, 27.0]:
		_pipe(root, "y", Vector2(dx, 15.82), 0.3, 3.1, 0.13, acero, false)
		_elbow(root, 0.14, Vector3(dx, 3.1, 15.82), acero)
		_valve(root, Vector3(dx, 1.4, 15.82), Vector3(0, 0, -1), acero)
	# Conducto de ventilación sobre el muro este, con difusores.
	_visual_box(root, Vector3(1.1, 0.8, 20.0), Vector3(27.55, 10.35, 0), acero)
	for dz2 in [-12.0, -4.0, 4.0, 12.0]:
		_visual_box(root, Vector3(0.95, 0.55, 1.4), Vector3(27.55, 9.75, dz2), acero)
		_visual_cyl(root, 0.025, 1.3, Vector3(27.55, 11.35, dz2), acero)

	# --- El procesador: bandeja de cables y placa de trabajo ----------
	# Bandeja sobre la estación del procesador (muro este, z = -8) con
	# sus cajas de conexión: la alimentación de la estación.
	_visual_box(root, Vector3(0.55, 0.18, 7.5), Vector3(27.7, 2.92, -8), acero)
	for dz3 in [-11.0, -8.0, -5.0]:
		_visual_box(root, Vector3(0.35, 0.4, 0.5), Vector3(27.68, 2.68, dz3), dark)
	# Placa de trabajo ante el procesador: el suelo reforzado de la estación.
	var placa := _visual_box(root, Vector3(3.6, 0.012, 4.6), Vector3(26.2, 0.012, -8), dark)
	placa.name = "PlacaProcesadorE"

	# --- Suelo: retícula de paneles y carriles del paso -----------------
	for gz in [-12.0, -6.0, 6.0, 12.0]:
		_visual_box(root, Vector3(17.0, 0.006, 0.06), Vector3(19.5, 0.014, gz), marking)
	for mx in [11.2, 27.8]:
		_visual_box(root, Vector3(0.14, 0.006, 32.0), Vector3(mx, 0.014, 0), marking)

	# --- Señalética fría del Banco --------------------------------------
	_sign(root, "EAST HALL · E", Vector3(27.94, 3.9, -6), -90.0, Vector2(5.0, 0.9), 96, sign_panel)
	_sign(root, "PROCESADOR · RECICLAJE", Vector3(19.5, 3.1, 15.94), 180.0, Vector2(4.2, 0.85), 96, sign_panel)

	# --- Atmósfera --------------------------------------------------------
	_caged_lamp(root, Vector3(24, 8.3, -8), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(15, 8.3, 8), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(19.5, 5.8, 0), shaft_mat)
	_dust(root, Vector3(19.5, 5.6, 0))


func _dress_zone_f(level: Node3D) -> void:
	# Vestido de la Zona F · CORE TERMINAL (Etapa 5, estándar aprobado
	# 2026-12-20): la cámara norte del NodeF, entre la columnata
	# (z = -16) y el muro norte (z = -28.5), con el panel ₿ al fondo
	# (x en [-10.5, 10.5], z en [-28.5, -16.5], muros de 12 m).
	# TODO el vestido es VISUAL y va pegado a los muros o al techo:
	# la cámara es el corazón del loop norte y la puerta F<->J
	# (x = 0, en el muro norte) queda libre; ni su geometría, ni
	# sus colisiones ni su navegación cambian — ningún cuerpo nuevo.
	var root := Node3D.new()
	root.name = "ZoneFDressing"
	level.add_child(root)
	var hormigon: Material = load("res://assets/materials/muelle/mat_hormigon_frio.tres")
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: la cámara deja de abrirse al vacío --------------------
	_visual_box(root, Vector3(21.5, 0.4, 12.5), Vector3(0, 12.2, -22.5), hormigon)
	for bx in [-7.0, 0.0, 7.0]:
		_visual_box(root, Vector3(0.8, 1.1, 11.5), Vector3(bx, 11.45, -22.5), acero)
	for bz in [-26.0, -19.0]:
		_visual_box(root, Vector3(20.5, 1.1, 0.8), Vector3(0, 11.45, bz), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(0, 11.96, -22.5), lamp_panel)

	# --- Servicios del muro norte: la red que alimenta el núcleo ------
	# Carreras en DOS tramos contra la cara del muro (z = -28.0):
	# el tramo central queda libre para la puerta F<->J (x = 0) y
	# el panel ₿ que ya preside la cámara. Bajantes valvulados en
	# los extremos de cada tramo.
	_pipe(root, "x", Vector2(3.4, -28.32), -10.0, -2.5, 0.14, acero)
	_pipe(root, "x", Vector2(3.4, -28.32), 2.5, 10.0, 0.14, acero)
	_pipe(root, "x", Vector2(2.95, -28.38), -10.0, -2.5, 0.09, acero)
	_pipe(root, "x", Vector2(2.95, -28.38), 2.5, 10.0, 0.09, acero)
	for dx in [-9.5, -3.0, 3.0, 9.5]:
		_pipe(root, "y", Vector2(dx, -28.32), 0.3, 3.4, 0.14, acero, false)
		_elbow(root, 0.15, Vector3(dx, 3.4, -28.32), acero)
		_valve(root, Vector3(dx, 1.4, -28.32), Vector3(0, 0, 1), acero)
	# Conducto de ventilación sobre el muro norte, con difusores.
	_visual_box(root, Vector3(16.0, 0.8, 1.1), Vector3(0, 10.35, -27.6), acero)
	for dx2 in [-7.5, -2.5, 2.5, 7.5]:
		_visual_box(root, Vector3(1.4, 0.55, 0.95), Vector3(dx2, 9.75, -27.6), acero)
		_visual_cyl(root, 0.025, 1.3, Vector3(dx2, 11.35, -27.6), acero)
	# Consolas del núcleo como paneles someros contra el muro norte,
	# una a cada lado del panel ₿: marco y rejilla, sin volumen nuevo.
	for cx in [-6.5, 6.5]:
		_visual_box(root, Vector3(1.9, 2.3, 0.3), Vector3(cx, 1.15, -28.28), dark)
		for i in 5:
			_visual_box(root, Vector3(1.6, 0.08, 0.06), Vector3(cx, 0.5 + i * 0.35, -28.1), acero)

	# --- El NodeF: bandeja de cables y placa de la terminal ------------
	# Bandeja sobre la estación del NodeF (muro norte, x = 0) con sus
	# cajas de conexión: la alimentación de la terminal central.
	_visual_box(root, Vector3(7.5, 0.18, 0.55), Vector3(0, 2.92, -26.5), acero)
	for dx3 in [-2.5, 0.0, 2.5]:
		_visual_box(root, Vector3(0.5, 0.4, 0.35), Vector3(dx3, 2.68, -26.5), dark)
	# Placa de trabajo ante el NodeF: el suelo reforzado de la estación.
	var placa := _visual_box(root, Vector3(4.6, 0.012, 3.6), Vector3(0, 0.012, -23.2), dark)
	placa.name = "PlacaTerminalF"

	# --- Suelo: retícula de paneles y carriles del paso -----------------
	for gx in [-7.0, -3.5, 3.5, 7.0]:
		_visual_box(root, Vector3(0.06, 0.006, 11.0), Vector3(gx, 0.014, -22.5), marking)
	for mz in [-27.8, -17.2]:
		_visual_box(root, Vector3(20.0, 0.006, 0.14), Vector3(0, 0.014, mz), marking)

	# --- Señalética fría del Banco --------------------------------------
	# A los lados del panel ₿, sin taparlo: el acento cálido sigue
	# siendo el único protagonista del fondo.
	_sign(root, "CORE TERMINAL · F", Vector3(6.5, 3.9, -28.38), 0.0, Vector2(5.0, 0.9), 96, sign_panel)
	_sign(root, "TERMINAL CENTRAL", Vector3(-6.5, 3.9, -28.38), 0.0, Vector2(4.2, 0.85), 96, sign_panel)

	# --- Atmósfera --------------------------------------------------------
	_caged_lamp(root, Vector3(-7, 8.3, -24), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(7, 8.3, -21), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(0, 5.8, -22.5), shaft_mat)
	_dust(root, Vector3(0, 5.6, -22.5))


func _dress_zone_g(level: Node3D) -> void:
	# Vestido de la Zona G · CENTRAL HALL (Etapa 5, estándar aprobado
	# 2026-12-20): el salón central monumental de la bóveda, entre la
	# columnata (z = -16) y el muro sur (z = 16.5), con la maquinaria
	# de loop, la mesa-escondite central y la cobertura sur ya
	# construidas (x en [-10.5, 10.5], z en [-16.5, 16.5] según el
	# rectángulo de sonido; el salón físico se abre a C y E sin muros
	# en x = ±10.5, muros de 12 m).
	# TODO el vestido es VISUAL y va pegado a los muros, a las
	# columnas o al techo: el hall es la sala de LOOPING principal
	# y su paso norte-sur (corredor de entrada en x = 0, vanos de la
	# columnata en x = ±12, puertas de persecución en x = ±4 y
	# ventanas en x = ±20, todo en z = -16) y este-oeste quedan
	# libres; ni su geometría, ni sus colisiones ni su navegación
	# cambian — ningún cuerpo nuevo.
	var root := Node3D.new()
	root.name = "ZoneGDressing"
	level.add_child(root)
	var hormigon: Material = load("res://assets/materials/muelle/mat_hormigon_frio.tres")
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: el salón deja de abrirse al vacío ----------------------
	_visual_box(root, Vector3(21.5, 0.4, 33.5), Vector3(0, 12.2, 0), hormigon)
	for bx in [-7.0, 0.0, 7.0]:
		_visual_box(root, Vector3(0.8, 1.1, 32.5), Vector3(bx, 11.45, 0), acero)
	for bz in [-11.0, 0.0, 11.0]:
		_visual_box(root, Vector3(20.5, 1.1, 0.8), Vector3(0, 11.45, bz), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(0, 11.96, 0), lamp_panel)
	# Difusores del techo en retícula (el centro lo ocupa el panel).
	for dx in [-7.0, 0.0, 7.0]:
		for dz in [-11.0, 0.0, 11.0]:
			if dx == 0.0 and dz == 0.0:
				continue
			_visual_box(root, Vector3(1.2, 0.1, 1.2), Vector3(dx, 11.9, dz), acero)

	# --- Columnas del salón revestidas (x = ±14, z = ±8) ----------------
	# Revestimiento pegado al pilar ya construido (2.5 m): zócalo,
	# capitel, dos cenefas, cantoneras y la tira de luz que mira al
	# centro del hall. Solo visual: la colisión sigue siendo la del
	# pilar original.
	for cx in [-14.0, 14.0]:
		for cz in [-8.0, 8.0]:
			_visual_box(root, Vector3(3.0, 0.5, 3.0), Vector3(cx, 0.25, cz), dark)
			_visual_box(root, Vector3(3.0, 0.6, 3.0), Vector3(cx, 11.2, cz), acero)
			_visual_box(root, Vector3(2.7, 0.35, 2.7), Vector3(cx, 3.0, cz), acero)
			_visual_box(root, Vector3(2.7, 0.35, 2.7), Vector3(cx, 6.5, cz), dark)
			for ox in [-1.26, 1.26]:
				for oz in [-1.26, 1.26]:
					_visual_box(root, Vector3(0.18, 11.0, 0.18), Vector3(cx + ox, 5.5, cz + oz), acero)
			_visual_box(root, Vector3(0.06, 3.0, 0.6), Vector3(cx - signf(cx) * 1.28, 4.5, cz), lamp_panel)

	# --- Columnata norte revestida (z = -16) ----------------------------
	# Solo los pilares (x = -24..24): los vanos entre ellos — los
	# abiertos de x = ±12, las puertas de persecución de x = ±4 y
	# las ventanas de x = ±20 — quedan intactos, sin una sola pieza
	# del vestido cruzándolos.
	for px in [-24.0, -16.0, -8.0, 0.0, 8.0, 16.0, 24.0]:
		_visual_box(root, Vector3(2.4, 0.5, 2.4), Vector3(px, 0.25, -16), dark)
		_visual_box(root, Vector3(2.4, 0.6, 2.4), Vector3(px, 11.2, -16), acero)
		_visual_box(root, Vector3(2.2, 0.3, 2.2), Vector3(px, 3.0, -16), acero)

	# --- Servicios del muro sur: la red que alimenta el hall ------------
	# Carreras en DOS tramos contra la cara del muro (z = 16.0): el
	# tramo central queda libre para la desembocadura del corredor
	# de entrada (x en [-4, 4]). Bajantes valvulados en los extremos
	# de cada tramo.
	_pipe(root, "x", Vector2(3.4, 15.68), -18.0, -5.0, 0.14, acero)
	_pipe(root, "x", Vector2(3.4, 15.68), 5.0, 18.0, 0.14, acero)
	_pipe(root, "x", Vector2(2.95, 15.62), -18.0, -5.0, 0.09, acero)
	_pipe(root, "x", Vector2(2.95, 15.62), 5.0, 18.0, 0.09, acero)
	for dx in [-17.0, -6.0, 6.0, 17.0]:
		_pipe(root, "y", Vector2(dx, 15.68), 0.3, 3.4, 0.14, acero, false)
		_elbow(root, 0.15, Vector3(dx, 3.4, 15.68), acero)
		_valve(root, Vector3(dx, 1.4, 15.68), Vector3(0, 0, -1), acero)
	# Conducto de ventilación alto sobre el muro sur, con difusores:
	# va a 10 m, muy por encima de los vanos y sus dinteles.
	_visual_box(root, Vector3(16.0, 0.8, 1.1), Vector3(0, 10.35, 15.55), acero)
	for dx2 in [-7.5, -2.5, 2.5, 7.5]:
		_visual_box(root, Vector3(1.4, 0.55, 0.95), Vector3(dx2, 9.75, 15.55), acero)
		_visual_cyl(root, 0.025, 1.3, Vector3(dx2, 11.35, 15.55), acero)

	# --- Directorio del hall: paneles someros contra el muro sur --------
	# Uno a cada lado del corredor de entrada: marco y rejilla, sin
	# volumen nuevo. El del oeste es la placa clave de la zona.
	for cx2 in [-11.0, 11.0]:
		var panel_dir := _visual_box(root, Vector3(3.4, 2.3, 0.3), Vector3(cx2, 1.15, 15.82), dark)
		if cx2 < 0.0:
			panel_dir.name = "PlacaDirectorioG"
		for i in 5:
			_visual_box(root, Vector3(2.9, 0.08, 0.06), Vector3(cx2, 0.5 + i * 0.35, 15.65), acero)

	# --- Suelo: retícula de paneles, guías de paso y medallón -----------
	for gx in [-7.0, -3.5, 3.5, 7.0]:
		_visual_box(root, Vector3(0.06, 0.006, 32.0), Vector3(gx, 0.014, 0), marking)
	for gz in [-12.0, -6.0, 6.0, 12.0]:
		_visual_box(root, Vector3(20.0, 0.006, 0.14), Vector3(0, 0.014, gz), marking)
	# Guías del eje norte-sur hacia el corredor y del eje este-oeste.
	for mx in [-1.8, 1.8]:
		_visual_box(root, Vector3(0.14, 0.006, 9.0), Vector3(mx, 0.014, 11.0), marking)
	for mx2 in [-12.0, 12.0]:
		_visual_box(root, Vector3(14.0, 0.006, 0.14), Vector3(mx2, 0.014, 1.8), marking)
	# Medallón central del hall, al sur de la maquinaria de loop y
	# al norte de la mesa-escondite: lámina plana, no frena a nadie.
	var medallon := _visual_cyl(root, 0.9, 0.012, Vector3(0, 0.012, 5.5), dark)
	medallon.name = "MedallonCentralG"
	_visual_torus(root, 0.80, 0.90, Vector3(0, 0.025, 5.5), marking, Vector3.ZERO)

	# --- Cenefas: la franja institucional del hall ------------------------
	for cx3 in [-11.0, 11.0]:
		_visual_box(root, Vector3(13.6, 0.45, 0.1), Vector3(cx3, 6.0, 15.94), acero)
		_visual_box(root, Vector3(13.6, 0.45, 0.1), Vector3(cx3, 9.0, 15.94), dark)
	_visual_box(root, Vector3(20.0, 0.45, 0.1), Vector3(0, 10.15, -14.94), acero)
	_visual_box(root, Vector3(20.0, 0.3, 0.1), Vector3(0, 11.8, -14.94), dark)

	# --- Señalética fría del Banco ----------------------------------------
	# «CENTRAL BANK» preside el hall desde la viga de la columnata;
	# el Bitcoin NO aparece aquí: su único acento sigue siendo el
	# panel ₿ de la cámara norte, al fondo. En el muro sur, el
	# nombre del hall y el directorio CBDC, a ambos lados del
	# corredor de entrada.
	_sign(root, "CENTRAL BANK", Vector3(0, 11.0, -14.9), 0.0, Vector2(6.5, 0.95), 96, sign_panel)
	_sign(root, "CENTRAL HALL · G", Vector3(-11.0, 4.8, 15.9), 180.0, Vector2(5.2, 0.9), 96, sign_panel)
	_sign(root, "CBDC · DIRECTORIO", Vector3(11.0, 4.8, 15.9), 180.0, Vector2(5.2, 0.9), 96, sign_panel)

	# --- Atmósfera --------------------------------------------------------
	_caged_lamp(root, Vector3(-7, 8.3, -8), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(7, 8.3, -8), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(-7, 8.3, 8), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(7, 8.3, 8), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(0, 5.8, -8), shaft_mat)
	_light_shaft(root, Vector3(0, 5.8, 8), shaft_mat)
	_dust(root, Vector3(0, 5.6, -8))
	_dust(root, Vector3(0, 5.6, 8))


func _dress_zone_i(level: Node3D) -> void:
	# Vestido de la Zona I · LA CISTERNA (Etapa 5, estándar aprobado
	# 2026-12-20, el de las Zonas H, A, B, C, D, E, F y G): el vaso
	# inundado de la banda sureste (x en [6, 52], z en [16.5, 48],
	# 46 x 31,5 m, muros de 12 m), con su cuarto de bombas al
	# noroeste, la pasarela elevada (losa en y en [2.7, 3.0], x en
	# [24, 36], z en [32, 40]) y las dos islas de bombas ya
	# construidas. Materiales PBR reales: el acero del muelle y,
	# por primera vez en el vestido de una zona, dos materiales
	# del kit AAA (concrete034 en el techo y el
	# revestimiento, metal_plates013 en la cubierta de la pasarela
	# y las placas de paso del vaso).
	# TODO el vestido es VISUAL y va pegado a los muros, a la
	# pasarela, a las islas o al techo: las puertas H<->I del muro
	# oeste (z ~ 20 y z ~ 42), la ventana E<->I (x = 20, muro
	# norte), la compuerta K<->I (x en [38, 42], muro norte), la
	# puerta del cuarto de bombas (x en [13, 15], z = 23.5) y la
	# zona oscura bajo la pasarela quedan libres; ni la geometría,
	# ni las colisiones ni la navegación cambian — ningún cuerpo
	# nuevo.
	var root := Node3D.new()
	root.name = "ZoneIDressing"
	level.add_child(root)
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	# Variantes FRÍAS del kit: las mismas texturas PBR con el tinte
	# rebajado al registro del juego — el concrete034 y el
	# metal_plates013 tal cual salen del kit se leían casi blancos
	# y anaranjados bajo los valores ILUM_* vigentes (verificado en
	# las capturas de esta sesión).
	var kit_hormigon: Material = load("res://assets/kit-aaa/materiales/concrete034/concrete034_frio.tres")
	var kit_metal: Material = load("res://assets/kit-aaa/materiales/metal_plates013/metal_plates013_frio.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var wet := StandardMaterial3D.new()
	wet.albedo_color = Color(0.035, 0.055, 0.05)
	wet.roughness = 0.07
	wet.metallic = 0.1
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: el vaso deja de abrirse al vacío -----------------------
	# Dos losas de hormigón del kit AAA a la altura de los muros; la
	# franja central (z en [30, 33]) la cierra la viga ya construida
	# de la cisterna, que sobresale sobre ambas. Vigas de acero en
	# retícula por debajo y difusores fríos fuera de los paneles de
	# los dos focos existentes ((28, 31.5) y (42, 42)).
	_visual_box(root, Vector3(46.5, 0.4, 13.5), Vector3(29, 12.2, 23.25), kit_hormigon)
	_visual_box(root, Vector3(46.5, 0.4, 15.0), Vector3(29, 12.2, 40.5), kit_hormigon)
	for bx in [12.0, 20.0, 28.0, 36.0, 44.0]:
		_visual_box(root, Vector3(0.8, 1.1, 30.5), Vector3(bx, 11.45, 32.25), acero)
	for bz in [21.0, 26.0, 37.0, 43.0]:
		_visual_box(root, Vector3(45.5, 1.1, 0.8), Vector3(29, 11.45, bz), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(16, 11.96, 24), lamp_panel)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(44, 11.96, 20), lamp_panel)
	for dx in [12.0, 20.0, 28.0, 36.0, 44.0]:
		for dz in [20.0, 26.0, 38.0, 44.0]:
			if (dx == 28.0 and dz == 20.0) or (dx == 44.0 and dz == 44.0):
				continue  # los huecos de los paneles de foco y de luz
			_visual_box(root, Vector3(1.2, 0.1, 1.2), Vector3(dx, 11.9, dz), acero)
	# Carreras de tubería a ambos lados de la viga, con sus bridas.
	_pipe(root, "x", Vector2(10.8, 28.6), 8.0, 50.0, 0.11, acero)
	_pipe(root, "x", Vector2(10.8, 34.4), 8.0, 50.0, 0.11, acero)

	# --- Pasarela revestida ---------------------------------------------
	# Cubierta de placas metálicas del kit AAA sobre la losa, cantos
	# de acero, barandilla en los dos bordes largos (la pasarela se
	# mira desde el vaso y desde su zona oscura) y pilares revestidos
	# con zócalo y cenefa. La tira de luz bajo la losa alumbra la
	# zona oscura sin tocar su condición de escondite.
	var cubierta := _visual_box(root, Vector3(12.4, 0.08, 8.4), Vector3(30, 3.05, 36), kit_metal)
	cubierta.name = "CubiertaPasarelaI"
	for ez in [31.9, 40.1]:
		_visual_box(root, Vector3(12.4, 0.22, 0.12), Vector3(30, 2.95, ez), acero)
	for ex in [23.9, 36.1]:
		_visual_box(root, Vector3(0.12, 0.22, 8.4), Vector3(ex, 2.95, 36), acero)
	for rz in [32.15, 39.85]:
		for rx in [24.6, 27.0, 29.4, 31.8, 34.2, 35.6]:
			_visual_box(root, Vector3(0.07, 0.95, 0.07), Vector3(rx, 3.55, rz), acero)
		_visual_box(root, Vector3(11.6, 0.07, 0.07), Vector3(30, 4.05, rz), acero)
		_visual_box(root, Vector3(11.6, 0.05, 0.05), Vector3(30, 3.6, rz), acero)
	for px in [24.8, 35.2]:
		for pz in [32.8, 39.2]:
			_visual_box(root, Vector3(1.05, 0.4, 1.05), Vector3(px, 0.2, pz), dark)
			_visual_box(root, Vector3(1.05, 0.3, 1.05), Vector3(px, 1.5, pz), acero)
			_visual_box(root, Vector3(1.05, 0.3, 1.05), Vector3(px, 2.45, pz), dark)
	_visual_box(root, Vector3(3.2, 0.1, 1.0), Vector3(30, 2.62, 36), lamp_panel)

	# --- Islas de bombas vestidas ----------------------------------------
	# Placa de trabajo, carcasa de acero sobre el cuerpo de bomba,
	# montante que sube a la retícula del techo y válvula en la cara
	# sur. Todo pegado a la isla ya construida: su colisión no cambia.
	for isla in [Vector3(15.5, 0, 35.5), Vector3(41.5, 0, 41.5)]:
		var placa := _visual_box(root, Vector3(3.7, 0.05, 3.7), Vector3(isla.x, 0.03, isla.z), dark)
		if isla.x < 20.0:
			placa.name = "PlacaBombaI"
		_visual_box(root, Vector3(2.2, 0.35, 2.2), Vector3(isla.x, 1.62, isla.z), acero)
		_visual_box(root, Vector3(3.15, 0.18, 3.15), Vector3(isla.x, 1.32, isla.z), acero)
		_pipe(root, "y", Vector2(isla.x, isla.z), 1.9, 10.8, 0.09, acero, false)
		_elbow(root, 0.11, Vector3(isla.x, 10.8, isla.z), acero)
		_valve(root, Vector3(isla.x, 1.05, isla.z - 1.62), Vector3(0, 0, -1), acero)

	# --- Red de servicio del muro sur ------------------------------------
	# Dos carreras contra la cara del muro (z = 47.68) con bajantes
	# valvulados y el conducto de ventilación alto con difusores.
	_pipe(root, "x", Vector2(3.4, 47.68), 8.0, 50.0, 0.14, acero)
	_pipe(root, "x", Vector2(2.95, 47.7), 8.0, 50.0, 0.09, acero)
	for dx2 in [10.0, 22.0, 34.0, 46.0]:
		_pipe(root, "y", Vector2(dx2, 47.68), 0.3, 3.4, 0.14, acero, false)
		_elbow(root, 0.15, Vector3(dx2, 3.4, 47.68), acero)
		_valve(root, Vector3(dx2, 1.4, 47.68), Vector3(0, 0, -1), acero)
	_visual_box(root, Vector3(36.0, 0.8, 1.1), Vector3(29, 10.35, 47.45), acero)
	for dx3 in [14.0, 24.0, 34.0, 44.0]:
		_visual_box(root, Vector3(1.4, 0.55, 0.95), Vector3(dx3, 9.75, 47.45), acero)
		_visual_cyl(root, 0.025, 1.3, Vector3(dx3, 11.35, 47.45), acero)
	# Revestimiento bajo del muro sur: paneles de hormigón del kit
	# con su cenefa de acero, entre bajante y bajante.
	for px2 in [13.0, 19.5, 26.0, 32.5, 39.0, 45.5]:
		_solid_visual_box(root, Vector3(5.6, 3.1, 0.14), Vector3(px2, 1.55, 47.9), kit_hormigon)
		_visual_box(root, Vector3(5.6, 0.22, 0.1), Vector3(px2, 3.2, 47.9), acero)

	# --- Red de servicio del muro este -----------------------------------
	# Carreras en z contra la cara del muro (x = 51.68), bajantes
	# valvulados y revestimiento bajo con cenefa. El armario de
	# mantenimiento del vaso este (50, 24) queda libre: la carrera
	# pasa a 3,4 m, por encima de su altura.
	_pipe(root, "z", Vector2(51.68, 3.4), 20.0, 44.0, 0.14, acero)
	_pipe(root, "z", Vector2(51.7, 2.95), 20.0, 44.0, 0.09, acero)
	for dz2 in [24.0, 36.0]:
		_pipe(root, "y", Vector2(51.68, dz2), 0.3, 3.4, 0.14, acero, false)
		_elbow(root, 0.15, Vector3(51.68, 3.4, dz2), acero)
		_valve(root, Vector3(51.68, 1.4, dz2), Vector3(-1, 0, 0), acero)
	for pz2 in [27.0, 33.0, 39.0, 45.0]:
		_solid_visual_box(root, Vector3(0.14, 3.1, 5.4), Vector3(51.9, 1.55, pz2), kit_hormigon)
		_visual_box(root, Vector3(0.1, 0.22, 5.4), Vector3(51.9, 3.2, pz2), acero)

	# --- Cuarto de bombas: panel de control y su montante -----------------
	# El panel preside la pared norte del cuarto (cara en z = 17):
	# marco oscuro con rejilla, contra la pared y sin volumen nuevo.
	# Es la placa clave de la zona.
	var panel_bombas := _solid_visual_box(root, Vector3(3.4, 2.3, 0.3), Vector3(11, 1.15, 17.18), dark)
	panel_bombas.name = "PlacaBombasI"
	for i in 5:
		_visual_box(root, Vector3(2.9, 0.08, 0.06), Vector3(11, 0.5 + i * 0.35, 17.36), acero)
	_pipe(root, "z", Vector2(6.35, 2.8), 18.0, 23.0, 0.11, acero)
	_valve(root, Vector3(6.35, 1.5, 20.0), Vector3(1, 0, 0), acero)

	# --- Suelo: retícula, placas de paso y lámina húmeda -------------------
	for gx in [10.0, 14.0, 18.0, 22.0, 26.0, 30.0, 34.0, 38.0, 42.0, 46.0, 50.0]:
		_visual_box(root, Vector3(0.06, 0.006, 30.0), Vector3(gx, 0.014, 32.5), marking)
	for gz in [20.0, 24.0, 28.0, 34.0, 38.0, 42.0, 46.0]:
		_visual_box(root, Vector3(44.0, 0.006, 0.14), Vector3(29, 0.014, gz), marking)
	# Placas de paso de metal del kit AAA: la ruta perimetral sur y
	# este del vaso, láminas planas que no frenan a nadie.
	for px3 in [9.5, 13.9, 18.3, 22.7, 27.1, 31.5, 35.9, 40.3, 44.7, 49.1]:
		_visual_box(root, Vector3(4.0, 0.012, 2.2), Vector3(px3, 0.012, 46.2), kit_metal)
	for pz3 in [21.0, 25.4, 29.8, 34.2, 38.6, 43.0]:
		_visual_box(root, Vector3(2.2, 0.012, 4.0), Vector3(50.4, 0.012, pz3), kit_metal)
	# Lámina húmeda del vaso: el brillo bajo de la cisterna inundada.
	_visual_box(root, Vector3(12.0, 0.004, 9.0), Vector3(22, 0.008, 27.5), wet)
	_visual_box(root, Vector3(10.0, 0.004, 7.0), Vector3(43, 0.008, 27.0), wet)

	# --- Cenefas: la franja institucional de la cisterna -------------------
	_visual_box(root, Vector3(40.0, 0.45, 0.1), Vector3(29, 6.0, 47.94), acero)
	_visual_box(root, Vector3(40.0, 0.3, 0.1), Vector3(29, 9.0, 47.94), dark)
	_visual_box(root, Vector3(0.1, 0.45, 28.0), Vector3(51.94, 6.0, 32.0), acero)
	_visual_box(root, Vector3(0.1, 0.3, 28.0), Vector3(51.94, 9.0, 32.0), dark)
	for nx in [33.25, 47.0]:
		_visual_box(root, Vector3(9.0, 0.45, 0.1), Vector3(nx, 6.0, 17.06), acero)

	# --- Segunda pasada de densidad (estándar de la Zona G) ---------------
	# Difusores secundarios del techo, bandejas de cables colgantes,
	# zócalos del revestimiento bajo, arriostres de la pasarela, la
	# carrera del tramo norte K y la salida de servicio del cuarto
	# de bombas por su tabique este.
	for dx4 in [10.0, 16.0, 22.0, 28.0, 34.0, 40.0, 46.0]:
		for dz4 in [22.0, 36.0, 42.0]:
			_visual_box(root, Vector3(1.2, 0.1, 1.2), Vector3(dx4, 11.9, dz4), acero)
	for tx in [20.0, 38.0]:
		var tz := 24.0 if tx < 30.0 else 42.0
		_visual_box(root, Vector3(8.0, 0.15, 0.6), Vector3(tx, 11.2, tz), acero)
		for rx2 in [-3.4, 3.4]:
			_visual_cyl(root, 0.025, 0.75, Vector3(tx + rx2, 11.65, tz), acero)
			_visual_cyl(root, 0.025, 0.75, Vector3(tx + rx2, 11.65, tz + 0.2), acero)
	for px4 in [13.0, 19.5, 26.0, 32.5, 39.0, 45.5]:
		_visual_box(root, Vector3(5.6, 0.18, 0.1), Vector3(px4, 0.25, 47.9), acero)
	for pz4 in [27.0, 33.0, 39.0, 45.0]:
		_visual_box(root, Vector3(0.1, 0.18, 5.4), Vector3(51.9, 0.25, pz4), acero)
	for bx2 in [24.8, 35.2]:
		_visual_cyl(root, 0.05, 6.2, Vector3(bx2, 1.35, 36), acero, Vector3(90, 0, 0))
		_visual_box(root, Vector3(0.3, 0.18, 7.6), Vector3(bx2, 2.55, 36), acero)
	_pipe(root, "x", Vector2(3.4, 17.32), 44.0, 51.0, 0.11, acero)
	_pipe(root, "y", Vector2(47.0, 17.32), 0.3, 3.4, 0.11, acero, false)
	_elbow(root, 0.13, Vector3(47, 3.4, 17.32), acero)
	_valve(root, Vector3(47, 1.4, 17.32), Vector3(0, 0, 1), acero)
	_pipe(root, "z", Vector2(18.68, 2.8), 18.0, 23.0, 0.11, acero)
	_valve(root, Vector3(18.68, 1.5, 20.5), Vector3(1, 0, 0), acero)
	# Placas de paso de la ruta oeste-este del vaso, a la altura de
	# la galería H<->I: láminas planas del kit, como las perimetrales.
	for px5 in [9.5, 13.9, 18.3, 22.7, 27.1, 31.5, 35.9, 40.3, 44.7, 49.1]:
		_visual_box(root, Vector3(4.0, 0.012, 2.2), Vector3(px5, 0.012, 20.5), kit_metal)

	# --- Señalética fría del Banco -----------------------------------------
	_sign(root, "LA CISTERNA · I", Vector3(29, 4.8, 47.9), 180.0, Vector2(5.6, 0.95), 96, sign_panel)
	_sign(root, "CBDC · CISTERNA", Vector3(51.9, 4.8, 32), -90.0, Vector2(5.2, 0.9), 96, sign_panel)
	_sign(root, "CUARTO DE BOMBAS", Vector3(14, 3.6, 24.58), 0.0, Vector2(4.4, 0.85), 96, sign_panel)

	# --- Atmósfera -----------------------------------------------------------
	_caged_lamp(root, Vector3(16, 8.3, 40), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(44, 8.3, 24), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(11, 5.2, 20), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(28, 5.8, 31.5), shaft_mat)
	_light_shaft(root, Vector3(42, 5.8, 42), shaft_mat)
	_dust(root, Vector3(28, 5.6, 31.5))
	_dust(root, Vector3(42, 5.6, 42))


func _dress_zone_j(level: Node3D) -> void:
	# Vestido de la Zona J · EL ARCHIVO DE LA DEUDA (Etapa 5,
	# estándar aprobado 2026-12-20, el de las Zonas H, A, B, C, D,
	# E, F, G e I): la banda norte completa (x en [-52, 52], z en
	# [-48, -28.5], 104 x 19,5 m, muros de 12 m), con sus 3 filas
	# de estanterías del Archivo (z centradas en -34, -39 y -44),
	# las dos transversales del callejón central, la sala del
	# Ledger en la bahía central norte y el despacho del Banquero
	# al fondo (x en [-4, 4], z en [-48, -42]).
	# Materiales PBR reales: el acero del muelle y los dos
	# materiales del kit AAA ya rebajados al registro frío del
	# juego (concrete034_frio en el techo y el revestimiento,
	# metal_plates013_frio en las tapas de estantería y las placas
	# de paso).
	# El vestido va pegado a los muros, a las estanterías, al
	# despacho o al techo: los arcos B<->J y D<->J, la puerta
	# sellable F<->J, los pasos J<->L y J<->K, la boca de conducto
	# del cuarto técnico, los huecos entre filas, los armarios del
	# archivo, las zonas oscuras, el Nodo J y la puerta de bóveda
	# del despacho quedan libres. Regla «nada traspasa nada»
	# (Sr. Stone, 2026-12-21 22:58): las piezas que sobresalen al
	# espacio jugable (revestimientos de los cuatro muros, placas
	# del Ledger y jambas de la bóveda) van CON cuerpo exacto
	# (_solid_visual_box), como mandó la auditoría de colisiones
	# para la Zona I; el resto, pegado a geometría ya sólida o
	# fuera del alcance del cuerpo, sigue visual.
	var root := Node3D.new()
	root.name = "ZoneJDressing"
	level.add_child(root)
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var caja: Material = load("res://assets/materials/muelle/mat_caja_industrial.tres")
	var kit_hormigon: Material = load("res://assets/kit-aaa/materiales/concrete034/concrete034_frio.tres")
	var kit_metal: Material = load("res://assets/kit-aaa/materiales/metal_plates013/metal_plates013_frio.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: la banda deja de abrirse al vacío -------------------
	# Dos losas de hormigón del kit AAA a la altura de los muros;
	# la franja central (z en [-39.5, -36.5]) la cierra la viga ya
	# construida del Archivo, que sobresale sobre ambas. Retícula
	# de vigas de acero por debajo y difusores fríos fuera de los
	# paneles de los tres focos existentes ((-24, -36.5),
	# (24, -36.5) y (0, -41.5)).
	_visual_box(root, Vector3(104.5, 0.4, 8.5), Vector3(0, 12.2, -43.75), kit_hormigon)
	_visual_box(root, Vector3(104.5, 0.4, 8.0), Vector3(0, 12.2, -32.5), kit_hormigon)
	for bx in [-44.0, -36.0, -28.0, -20.0, -12.0, -4.0, 4.0, 12.0, 20.0, 28.0, 36.0, 44.0]:
		_visual_box(root, Vector3(0.8, 1.1, 8.0), Vector3(bx, 11.45, -44), acero)
		_visual_box(root, Vector3(0.8, 1.1, 7.5), Vector3(bx, 11.45, -32.5), acero)
	for bz in [-47.0, -41.0]:
		_visual_box(root, Vector3(104.0, 1.1, 0.8), Vector3(0, 11.45, bz), acero)
	for bz2 in [-35.0, -29.8]:
		_visual_box(root, Vector3(104.0, 1.1, 0.8), Vector3(0, 11.45, bz2), acero)
	for dx in [-48.0, -40.0, -32.0, -24.0, -16.0, -8.0, 0.0, 8.0, 16.0, 24.0, 32.0, 40.0, 48.0]:
		for dz in [-46.0, -42.0]:
			if dx == 0.0 and dz == -42.0:
				continue  # el hueco del panel del foco del Ledger
			_visual_box(root, Vector3(1.2, 0.1, 1.2), Vector3(dx, 11.9, dz), acero)
		for dz3 in [-34.0, -30.0]:
			_visual_box(root, Vector3(1.2, 0.1, 1.2), Vector3(dx, 11.9, dz3), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(-16, 11.96, -31), lamp_panel)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(40, 11.96, -45), lamp_panel)
	# Carreras de tubería del techo, a ambos lados de la viga.
	_pipe(root, "x", Vector2(10.8, -40.6), -50.0, 50.0, 0.11, acero)
	_pipe(root, "x", Vector2(10.8, -35.9), -50.0, 50.0, 0.11, acero)

	# --- Las filas de estanterías, vestidas ---------------------------
	# Tapa de placas metálicas del kit AAA, cenefas de acero en
	# ambas caras, montantes periódicos y frentes de cajas de
	# archivo (la deuda en papel: caja industrial y oscuro,
	# alternando dos alturas de balda). Todo pegado al bloque ya
	# construido de cada fila: su colisión no cambia y los huecos
	# entre filas quedan libres.
	var filas: Array = [
		[-34.0, [[-46.0, -18.0], [-10.0, 22.0], [30.0, 46.0]]],
		[-39.0, [[-46.0, -41.0], [-35.0, -18.0], [-10.0, 14.0], [22.0, 35.0], [41.0, 46.0]]],
		[-44.0, [[-46.0, -41.0], [-32.0, -12.0], [12.0, 28.0], [41.0, 46.0]]],
	]
	var frente_idx := 0
	for fila in filas:
		var zc: float = fila[0]
		for seg in fila[1]:
			var x0: float = seg[0]
			var x1: float = seg[1]
			var largo := x1 - x0
			var midx := (x0 + x1) * 0.5
			_visual_box(root, Vector3(largo, 0.08, 1.34), Vector3(midx, 3.05, zc), kit_metal)
			for cara in [-0.60, 0.60]:
				_visual_box(root, Vector3(largo, 0.16, 0.07), Vector3(midx, 2.82, zc + cara), acero)
				_visual_box(root, Vector3(largo, 0.14, 0.07), Vector3(midx, 0.12, zc + cara), dark)
			var ux := x0 + 0.35
			while ux < x1 - 0.2:
				_solid_visual_box(root, Vector3(0.14, 3.0, 1.3), Vector3(ux, 1.5, zc), acero)
				ux += 5.5
			var fx := x0 + 0.85
			while fx < x1 - 0.45:
				for cara2 in [-0.635, 0.635]:
					var alto := 0.85 if frente_idx % 2 == 0 else 1.95
					var fmat: Material = caja if frente_idx % 3 != 2 else dark
					_visual_box(root, Vector3(1.05, 0.62, 0.06), Vector3(fx, alto, zc + cara2), fmat)
					frente_idx += 1
				fx += 1.9
	# Las dos transversales del callejón central, con el mismo
	# lenguaje (tapa del kit, cenefas y frentes en sus caras x).
	for tx in [-15.0, 18.0]:
		_visual_box(root, Vector3(1.34, 0.08, 3.94), Vector3(tx, 3.05, -36.5), kit_metal)
		for cara3 in [-0.60, 0.60]:
			_visual_box(root, Vector3(0.07, 0.16, 3.8), Vector3(tx + cara3, 2.82, -36.5), acero)
			_visual_box(root, Vector3(0.07, 0.14, 3.8), Vector3(tx + cara3, 0.12, -36.5), dark)
		for fz in [-37.9, -36.0]:
			for cara4 in [-0.635, 0.635]:
				_visual_box(root, Vector3(0.06, 0.62, 1.05), Vector3(tx + cara4, 1.4, fz), caja)

	# --- Revestimiento bajo de los muros --------------------------------
	# Paneles de hormigón del kit AAA con su cenefa de acero. El
	# norte los lleva fuera del despacho; el sur solo sobre sus
	# tramos macizos (los pasos J<->L y J<->K y la boca de
	# conducto quedan libres); este y oeste, entre fila y fila.
	for px in [-48.0, -42.0, -30.0, -24.0, -18.0, -12.0, 12.0, 18.0, 24.0, 30.0, 42.0, 48.0]:
		_solid_visual_box(root, Vector3(5.6, 3.1, 0.14), Vector3(px, 1.55, -47.9), kit_hormigon)
		_visual_box(root, Vector3(5.6, 0.22, 0.1), Vector3(px, 3.2, -47.9), acero)
	for par in [[-49.0, 4.6], [-44.6, 4.4], [-30.8, 4.4], [33.0, 5.6], [44.5, 4.6], [49.0, 4.6]]:
		_solid_visual_box(root, Vector3(par[1], 3.1, 0.14), Vector3(par[0], 1.55, -27.9), kit_hormigon)
		_visual_box(root, Vector3(par[1], 0.22, 0.1), Vector3(par[0], 3.2, -27.9), acero)
	for pz in [-45.0, -38.5, -32.0]:
		_solid_visual_box(root, Vector3(0.14, 3.1, 5.4), Vector3(51.9, 1.55, pz), kit_hormigon)
		_visual_box(root, Vector3(0.1, 0.22, 5.4), Vector3(51.9, 3.2, pz), acero)
		_solid_visual_box(root, Vector3(0.14, 3.1, 5.4), Vector3(-51.9, 1.55, pz), kit_hormigon)
		_visual_box(root, Vector3(0.1, 0.22, 5.4), Vector3(-51.9, 3.2, pz), acero)

	# --- Redes de servicio ------------------------------------------------
	# Carreras contra la cara de los muros norte y este, con
	# bajantes valvulados. La del sur corre alta (y = 10,8), por
	# encima de los dinteles de los pasos.
	_pipe(root, "x", Vector2(10.8, -47.68), -50.0, 50.0, 0.14, acero)
	_pipe(root, "x", Vector2(10.35, -47.7), -50.0, 50.0, 0.09, acero)
	for dx2 in [-36.0, -20.0, 20.0, 36.0]:
		_pipe(root, "y", Vector2(dx2, -47.68), 0.3, 3.4, 0.11, acero, false)
		_elbow(root, 0.13, Vector3(dx2, 3.4, -47.68), acero)
		_valve(root, Vector3(dx2, 1.4, -47.68), Vector3(0, 0, 1), acero)
	_pipe(root, "x", Vector2(10.8, -27.85), -50.0, 50.0, 0.11, acero)
	_pipe(root, "z", Vector2(51.68, 3.4), -46.0, -30.0, 0.14, acero)
	for dz4 in [-44.0, -32.0]:
		_pipe(root, "y", Vector2(51.68, dz4), 0.3, 3.4, 0.11, acero, false)
		_elbow(root, 0.13, Vector3(51.68, 3.4, dz4), acero)
		_valve(root, Vector3(51.68, 1.4, dz4), Vector3(-1, 0, 0), acero)

	# --- Sala del Ledger y despacho del Banquero ---------------------------
	# Dos paneles del Ledger contra el muro norte, a ambos lados
	# del despacho: marco oscuro con rejilla de acero. El de
	# poniente es la placa clave de la zona.
	var placa := _solid_visual_box(root, Vector3(3.4, 2.3, 0.3), Vector3(-8, 1.15, -47.8), dark)
	placa.name = "PlacaLedgerJ"
	_solid_visual_box(root, Vector3(3.4, 2.3, 0.3), Vector3(8, 1.15, -47.8), dark)
	for i in 5:
		_visual_box(root, Vector3(2.9, 0.08, 0.06), Vector3(-8, 0.5 + i * 0.35, -47.62), acero)
		_visual_box(root, Vector3(2.9, 0.08, 0.06), Vector3(8, 0.5 + i * 0.35, -47.62), acero)
	_pipe(root, "z", Vector2(-11.5, 2.8), -47.0, -44.0, 0.11, acero)
	_valve(root, Vector3(-11.5, 1.5, -45.0), Vector3(1, 0, 0), acero)
	# Marco de acero de la puerta de bóveda, sobre la cara sur del
	# despacho (z = -42): jambas y dintel fuera del vano, y la
	# placa-umbral del kit en su base.
	var marco := _solid_visual_box(root, Vector3(0.3, 3.6, 0.24), Vector3(-1.68, 1.8, -41.88), acero)
	marco.name = "MarcoBovedaJ"
	_solid_visual_box(root, Vector3(0.3, 3.6, 0.24), Vector3(1.68, 1.8, -41.88), acero)
	_visual_box(root, Vector3(3.66, 0.3, 0.24), Vector3(0, 3.62, -41.88), acero)
	_visual_box(root, Vector3(3.4, 0.012, 1.6), Vector3(0, 0.012, -41.2), kit_metal)

	# --- Suelo: retícula y placas de paso del kit ---------------------------
	for gz in [-31.0, -36.9, -41.5, -46.8]:
		_visual_box(root, Vector3(100.0, 0.006, 0.14), Vector3(0, 0.014, gz), marking)
	var gx := -48.0
	while gx <= 48.0:
		_visual_box(root, Vector3(0.06, 0.006, 18.5), Vector3(gx, 0.014, -38.25), marking)
		gx += 4.0
	# Placas de paso de metal del kit AAA: la ruta del callejón
	# sur y la del callejón del Nodo J (saltando el propio nodo,
	# x en [24, 32]): láminas planas que no frenan a nadie.
	var px3 := -49.1
	while px3 <= 49.1:
		_visual_box(root, Vector3(4.0, 0.012, 2.2), Vector3(px3, 0.012, -31.0), kit_metal)
		if px3 < 22.0 or px3 > 34.0:
			_visual_box(root, Vector3(4.0, 0.012, 2.2), Vector3(px3, 0.012, -41.5), kit_metal)
		px3 += 4.4

	# --- Cenefas: la franja institucional del Archivo -----------------------
	_visual_box(root, Vector3(96.0, 0.45, 0.1), Vector3(0, 6.0, -47.94), acero)
	_visual_box(root, Vector3(96.0, 0.3, 0.1), Vector3(0, 9.0, -47.94), dark)
	_visual_box(root, Vector3(40.0, 0.45, 0.1), Vector3(-31, 6.0, -27.94), acero)
	_visual_box(root, Vector3(40.0, 0.45, 0.1), Vector3(31, 6.0, -27.94), acero)

	# --- Señalética fría del Banco -------------------------------------------
	_sign(root, "EL ARCHIVO DE LA DEUDA · J", Vector3(-30, 4.8, -47.9), 0.0, Vector2(5.6, 0.95), 96, sign_panel)
	_sign(root, "SALA DEL LEDGER", Vector3(5.15, 3.6, -45), 90.0, Vector2(4.4, 0.85), 96, sign_panel)
	_sign(root, "CBDC · ARCHIVO", Vector3(51.9, 4.8, -38), -90.0, Vector2(5.2, 0.9), 96, sign_panel)

	# --- Atmósfera --------------------------------------------------------------
	_caged_lamp(root, Vector3(-36, 8.3, -31), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(36, 8.3, -31), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(-20, 8.3, -46.5), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(-24, 5.8, -36.5), shaft_mat)
	_light_shaft(root, Vector3(24, 5.8, -36.5), shaft_mat)
	_light_shaft(root, Vector3(0, 5.8, -41.5), shaft_mat)
	_dust(root, Vector3(-24, 5.6, -36.5))
	_dust(root, Vector3(0, 5.6, -41.5))


func _dress_zone_k(level: Node3D) -> void:
	# Vestido de la Zona K · LA TESORERÍA Y LA ESCLUSA (Etapa 5,
	# estándar aprobado 2026-12-20, el de las Zonas H, A, B, C, D,
	# E, F, G, I y J): la banda este completa (x en [28.5, 52],
	# z en [-28.5, 16.5], 23,5 x 45 m, muros de 12 m), con sus
	# tres salas del diseño: LA TESORERÍA al norte (z en
	# [-28.5, -8.5]), LA ESCLUSA al centro (z en [-8.5, 7.5]) y
	# LA ANTESALA DE SERVICIO al sur (z en [7.5, 16.5]).
	# Materiales PBR reales: el acero del muelle, la caja
	# industrial y los dos materiales del kit AAA ya rebajados
	# al registro frío del juego (concrete034_frio en el techo
	# y el revestimiento, metal_plates013_frio en las placas de
	# paso y las tapas del rack R3 y de las coberturas).
	# El vestido va pegado a los muros, a los tabiques, al rack
	# R3, a las coberturas de la esclusa o al techo: el arco
	# D<->K, la ventana E<->K, la puerta sellable E<->K, el
	# portal del núcleo, la puerta de extracción, las puertas
	# de 4 m de los dos tabiques (x en [38, 42]), los pasos
	# J<->K y K<->I, el armario de la tesorería, la mesa-consola
	# de la esclusa y el punto de patrulla quedan libres.
	# Regla «nada traspasa nada» (Sr. Stone, 2026-12-21 22:58):
	# las piezas que sobresalen al espacio jugable
	# (revestimientos de los muros este, sur y oeste y de los
	# dos tabiques, y la placa de la tesorería) van CON cuerpo
	# exacto (_solid_visual_box), como en las Zonas I y J; el
	# palé y los barriles llevan su cuerpo propio de los
	# ayudantes de la casa; el resto, pegado a geometría ya
	# sólida o fuera del alcance del cuerpo, sigue visual.
	# Miss Bunny en la Esclusa NO entra en esta partida: es la
	# partida siguiente de la cola estética.
	var root := Node3D.new()
	root.name = "ZoneKDressing"
	level.add_child(root)
	var acero: Material = load("res://assets/materials/muelle/mat_acero_oscuro.tres")
	var caja: Material = load("res://assets/materials/muelle/mat_caja_industrial.tres")
	var kit_hormigon: Material = load("res://assets/kit-aaa/materiales/concrete034/concrete034_frio.tres")
	var kit_metal: Material = load("res://assets/kit-aaa/materiales/metal_plates013/metal_plates013_frio.tres")
	var dark := _mat(Color(0.05, 0.06, 0.07), Color(0, 0, 0), 0.0, 0.5)
	var sign_panel := _mat(Color(0.05, 0.065, 0.08), Color(0.35, 0.48, 0.62), 0.5, 0.3)
	var lamp_panel := _mat(Color(0.10, 0.11, 0.12), Color(0.8, 0.9, 1.0), 1.5)
	var marking := _mat(Color(0.30, 0.32, 0.30))
	var shaft_mat := StandardMaterial3D.new()
	shaft_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	shaft_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	shaft_mat.albedo_color = Color(0.66, 0.80, 0.73, 0.045)
	shaft_mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED

	# --- Techo: la banda deja de abrirse al vacío -------------------
	# Dos losas de hormigón del kit AAA a la altura de los muros;
	# la franja central (x en [39, 42]) la cierra la viga ya
	# construida de la banda, que sobresale sobre ambas. Retícula
	# de vigas de acero por debajo y difusores fríos fuera de los
	# paneles de los tres focos existentes ((40.5, -20),
	# (40.5, 0) y (40.5, 12), colgados de la viga).
	_visual_box(root, Vector3(10.5, 0.4, 45.5), Vector3(33.75, 12.2, -6), kit_hormigon)
	_visual_box(root, Vector3(10.0, 0.4, 45.5), Vector3(47, 12.2, -6), kit_hormigon)
	for bx in [32.0, 36.0, 44.0, 48.0]:
		_visual_box(root, Vector3(0.8, 1.1, 44.0), Vector3(bx, 11.45, -6), acero)
	for bz in [-24.0, -16.0, -8.0, 0.0, 8.0]:
		_visual_box(root, Vector3(23.0, 1.1, 0.8), Vector3(40.25, 11.45, bz), acero)
	for dx in [30.5, 34.5, 38.5, 43.5, 47.5, 50.5]:
		for dz in [-26.0, -20.0, -14.0, -10.0, -4.0, 2.0, 6.0, 10.0, 14.0]:
			_visual_box(root, Vector3(1.2, 0.1, 1.2), Vector3(dx, 11.9, dz), acero)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(34, 11.96, -24), lamp_panel)
	_visual_box(root, Vector3(3.2, 0.12, 1.1), Vector3(47, 11.96, 8), lamp_panel)
	# Carreras de tubería del techo, a ambos lados de la banda.
	_pipe(root, "z", Vector2(30.2, 10.8), -27.0, 15.0, 0.11, acero)
	_pipe(root, "z", Vector2(50.8, 10.8), -27.0, 15.0, 0.11, acero)

	# --- Revestimiento bajo de los muros y tabiques -------------------
	# Paneles de hormigón del kit AAA con su cenefa de acero,
	# TODOS con cuerpo exacto. El muro norte es el sur de la
	# Zona J y su revestimiento ya entró con aquella partida;
	# aquí van el este (saltando la puerta de extracción), el
	# sur (saltando el paso K<->I), el oeste (saltando el arco
	# D<->K, la ventana, el portal y la sellable) y las dos
	# caras de los dos tabiques (saltando sus puertas de 4 m).
	for pz in [-25.5, -19.6, -13.7, 4.5, 10.0]:
		_solid_visual_box(root, Vector3(0.14, 3.1, 5.4), Vector3(51.9, 1.55, pz), kit_hormigon)
		_visual_box(root, Vector3(0.1, 0.22, 5.4), Vector3(51.9, 3.2, pz), acero)
	for px in [33.0, 46.0]:
		_solid_visual_box(root, Vector3(5.6, 3.1, 0.1), Vector3(px, 1.55, 15.94), kit_hormigon)
		_visual_box(root, Vector3(5.6, 0.22, 0.1), Vector3(px, 3.2, 15.94), acero)
	for pz2 in [-14.0, 5.0]:
		_solid_visual_box(root, Vector3(0.14, 3.1, 5.4), Vector3(29.1, 1.55, pz2), kit_hormigon)
		_visual_box(root, Vector3(0.1, 0.22, 5.4), Vector3(29.1, 3.2, pz2), acero)
	for par in [[35.5, 4.6], [47.0, 5.6]]:
		_solid_visual_box(root, Vector3(par[1], 3.1, 0.14), Vector3(par[0], 1.55, -8.57), kit_hormigon)
		_visual_box(root, Vector3(par[1], 0.22, 0.1), Vector3(par[0], 3.2, -8.57), acero)
		_solid_visual_box(root, Vector3(par[1], 3.1, 0.14), Vector3(par[0], 1.55, -7.43), kit_hormigon)
		_visual_box(root, Vector3(par[1], 0.22, 0.1), Vector3(par[0], 3.2, -7.43), acero)
	for px3 in [33.0, 47.0]:
		_solid_visual_box(root, Vector3(5.6, 3.1, 0.14), Vector3(px3, 1.55, 7.43), kit_hormigon)
		_visual_box(root, Vector3(5.6, 0.22, 0.1), Vector3(px3, 3.2, 7.43), acero)
		_solid_visual_box(root, Vector3(5.6, 3.1, 0.14), Vector3(px3, 1.55, 8.57), kit_hormigon)
		_visual_box(root, Vector3(5.6, 0.22, 0.1), Vector3(px3, 3.2, 8.57), acero)

	# --- Placa de la tesorería -----------------------------------------
	# Panel de control de la cámara contra el muro este, entre
	# la esclusa y el rack: marco oscuro con rejilla de acero,
	# con cuerpo exacto. Es la placa clave de la zona.
	var placa := _solid_visual_box(root, Vector3(0.3, 2.3, 3.4), Vector3(51.82, 1.15, -4), dark)
	placa.name = "PlacaTesoreriaK"
	for i in 5:
		_visual_box(root, Vector3(0.06, 0.08, 2.9), Vector3(51.64, 0.5 + i * 0.35, -4), acero)
	_pipe(root, "y", Vector2(51.68, -4.0), 2.3, 3.4, 0.11, acero, false)
	_elbow(root, 0.13, Vector3(51.68, 3.4, -4), acero)

	# --- Redes de servicio ------------------------------------------------
	# Carreras contra la cara del muro este en dos tramos (la
	# puerta de extracción queda libre), con bajantes valvulados,
	# y la carrera del muro oeste en dos tramos (el portal queda
	# libre). El conducto de ventilación alto corre por el este.
	_pipe(root, "z", Vector2(51.68, 3.4), -26.0, -3.0, 0.14, acero)
	_pipe(root, "z", Vector2(51.68, 3.4), 3.0, 14.0, 0.14, acero)
	_pipe(root, "z", Vector2(51.7, 2.95), -26.0, -3.0, 0.09, acero)
	_pipe(root, "z", Vector2(51.7, 2.95), 3.0, 14.0, 0.09, acero)
	for dz2 in [-22.0, -16.0]:
		_pipe(root, "y", Vector2(51.68, dz2), 0.3, 3.4, 0.11, acero, false)
		_elbow(root, 0.13, Vector3(51.68, 3.4, dz2), acero)
		_valve(root, Vector3(51.68, 1.4, dz2), Vector3(-1, 0, 0), acero)
	_pipe(root, "z", Vector2(29.32, 3.4), -26.0, -3.0, 0.11, acero)
	_pipe(root, "z", Vector2(29.32, 3.4), 3.0, 15.0, 0.11, acero)
	_valve(root, Vector3(29.32, 1.4, -20.0), Vector3(1, 0, 0), acero)
	_visual_box(root, Vector3(0.9, 0.8, 30.0), Vector3(51.5, 10.35, -10), acero)
	for dz3 in [-22.0, -14.0, -6.0, 2.0]:
		_visual_box(root, Vector3(0.95, 0.55, 1.4), Vector3(51.5, 9.75, dz3), acero)
		_visual_cyl(root, 0.025, 1.3, Vector3(51.5, 11.35, dz3), acero)

	# --- El rack R3 y las coberturas de la esclusa, vestidos --------------
	# Tapa de placas metálicas del kit AAA, cenefas de acero y
	# frentes de cajas sobre el cuerpo ya construido del rack;
	# tapas del kit y placa base sobre las dos consolas de
	# cobertura. Todo pegado a geometría ya sólida: su colisión
	# no cambia.
	_visual_box(root, Vector3(1.34, 0.08, 3.24), Vector3(40, 2.64, -12), kit_metal)
	_visual_box(root, Vector3(0.07, 0.16, 3.0), Vector3(39.32, 2.4, -12), acero)
	_visual_box(root, Vector3(0.07, 0.14, 3.0), Vector3(39.32, 0.12, -12), dark)
	for fz in [-13.2, -12.0, -10.8]:
		_visual_box(root, Vector3(0.06, 0.62, 1.05), Vector3(39.32, 1.4, fz), caja)
	for cz in [-3.5, 3.5]:
		_visual_box(root, Vector3(2.54, 0.08, 0.94), Vector3(45, 1.24, cz), kit_metal)
		_visual_box(root, Vector3(2.6, 0.06, 1.0), Vector3(45, 0.03, cz), dark)

	# --- Utilería de suelo con cuerpo propio -------------------------------
	# Un palé con cajas de valores contra el muro norte de la
	# tesorería (fuera de los paneles de la Zona J y del eje del
	# paso J<->K) y dos barriles en las esquinas de la banda:
	# piezas de suelo con su colisión de los ayudantes de la
	# casa, como manda la regla.
	_pallet_stack(root, Vector3(37, 0, -27.6), 0.0, 2, caja, [Vector3(1.0, 0.55, 1.0)])
	_barrel(root, Vector3(30.0, 0, -27.0), acero, dark)
	_barrel(root, Vector3(50.8, 0, 14.5), acero, dark)

	# --- Suelo: retícula, placas de paso y umbral del kit -------------------
	for gz in [-24.0, -16.0, -8.0, 0.0, 8.0]:
		_visual_box(root, Vector3(22.0, 0.006, 0.14), Vector3(40.25, 0.014, gz), marking)
	for gx in [32.0, 36.0, 44.0, 48.0]:
		_visual_box(root, Vector3(0.06, 0.006, 42.0), Vector3(gx, 0.014, -6), marking)
	# Placas de paso de metal del kit AAA: la ruta del eje de la
	# banda (x = 40, la de las puertas de los tabiques) y la
	# perimetral este: láminas planas que no frenan a nadie.
	for pz3 in [-25.0, -20.5, -16.0, -6.0, -1.5, 3.0, 10.5, 14.0]:
		_visual_box(root, Vector3(2.2, 0.012, 4.0), Vector3(40, 0.012, pz3), kit_metal)
	for pz4 in [-20.0, -15.5, -11.0, -6.5, 5.5, 10.0, 14.5]:
		_visual_box(root, Vector3(2.2, 0.012, 4.0), Vector3(49.6, 0.012, pz4), kit_metal)
	# Placa-umbral del kit en la base de la puerta de extracción.
	_visual_box(root, Vector3(1.6, 0.012, 3.4), Vector3(50.6, 0.012, 0), kit_metal)

	# --- Cenefas: la franja institucional de la banda este -------------------
	_visual_box(root, Vector3(0.1, 0.45, 40.0), Vector3(51.94, 6.0, -6), acero)
	_visual_box(root, Vector3(0.1, 0.3, 40.0), Vector3(51.94, 9.0, -6), dark)
	_visual_box(root, Vector3(0.1, 0.45, 40.0), Vector3(29.06, 6.0, -6), acero)
	_visual_box(root, Vector3(7.0, 0.45, 0.1), Vector3(34.5, 6.0, 15.95), acero)
	_visual_box(root, Vector3(6.0, 0.45, 0.1), Vector3(46, 6.0, 15.95), acero)

	# --- Segunda pasada de densidad (estándar de la Zona G) ---------------
	# Zócalos del revestimiento bajo, bandejas de cables colgantes
	# y difusores secundarios del techo.
	for pz5 in [-25.5, -19.6, -13.7, 4.5, 10.0]:
		_visual_box(root, Vector3(0.1, 0.18, 5.4), Vector3(51.9, 0.25, pz5), acero)
	for px4 in [33.0, 46.0]:
		_visual_box(root, Vector3(5.6, 0.18, 0.1), Vector3(px4, 0.25, 15.94), acero)
	for tx in [34.0, 46.0]:
		var tz := -20.0 if tx < 40.0 else 4.0
		_visual_box(root, Vector3(0.6, 0.15, 8.0), Vector3(tx, 11.2, tz), acero)
		for rz in [-3.4, 3.4]:
			_visual_cyl(root, 0.025, 0.75, Vector3(tx, 11.65, tz + rz), acero)
			_visual_cyl(root, 0.025, 0.75, Vector3(tx + 0.2, 11.65, tz + rz), acero)
	for dx2 in [30.5, 38.5, 43.5, 50.5]:
		for dz4 in [-22.0, -12.0, -2.0, 8.0]:
			_visual_box(root, Vector3(1.2, 0.1, 1.2), Vector3(dx2, 11.9, dz4), acero)

	# --- Señalética fría del Banco -----------------------------------------
	_sign(root, "LA TESORERÍA · K", Vector3(51.9, 4.8, -20), -90.0, Vector2(5.6, 0.95), 96, sign_panel)
	_sign(root, "LA ESCLUSA · K", Vector3(29.1, 4.8, 0), 90.0, Vector2(5.2, 0.9), 96, sign_panel)
	_sign(root, "ANTESALA DE SERVICIO", Vector3(40, 4.8, 15.93), 180.0, Vector2(5.6, 0.95), 96, sign_panel)

	# --- Atmósfera -----------------------------------------------------------
	_caged_lamp(root, Vector3(34, 8.3, -20), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(46, 8.3, 0), 11.9, lamp_panel, acero)
	_caged_lamp(root, Vector3(34, 8.3, 12), 11.9, lamp_panel, acero)
	_light_shaft(root, Vector3(40.5, 5.8, -20), shaft_mat)
	_light_shaft(root, Vector3(40.5, 5.8, 0), shaft_mat)
	_light_shaft(root, Vector3(40.5, 5.8, 12), shaft_mat)
	_dust(root, Vector3(40.5, 5.6, -20))
	_dust(root, Vector3(40.5, 5.6, 0))


# --- Escena del jugador -------------------------------------------------------

func _build_player() -> Node3D:
	# Jugador del PROTOTIPO de tercera persona (2026-12-17): CameraRig
	# con SpringArm3D sobre el hombro y maniquí visible del infiltrado
	# animado por infiltrator_visual.gd. Esta estructura vive aquí, en
	# el constructor, para que regenerar las escenas nunca la pierda.
	var root := CharacterBody3D.new()
	root.name = "Player"
	root.collision_layer = 2  # Tarea 5: jugador
	root.collision_mask = 13  # Tarea 5: mundo_estatico(1)+enemigos_cuerpo(3)+drones(4)
	root.add_to_group("player", true)
	root.set_script(load("res://scripts/player/player_controller.gd"))
	var cs := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.35
	cap.height = 1.8
	cs.shape = cap
	root.add_child(cs)
	# Rig de cámara: pivote a la altura del hombro, brazo con resorte
	# (se acorta contra paredes) y cámara al extremo.
	var rig := Node3D.new()
	rig.name = "CameraRig"
	rig.position = Vector3(0, 0.72, 0)
	root.add_child(rig)
	var spring := SpringArm3D.new()
	spring.name = "SpringArm3D"
	spring.spring_length = 3.4
	spring.position = Vector3(0.55, 0, 0)  # desplazamiento de hombro
	rig.add_child(spring)
	var cam := Camera3D.new()
	cam.name = "Camera3D"
	spring.add_child(cam)
	# Maniquí del infiltrado: primitivas oscuras, parche ₿ naranja.
	var cloth := _mat(Color(0.05, 0.05, 0.07), Color(0, 0, 0), 0.0, 0.2)
	var cloth2 := _mat(Color(0.09, 0.09, 0.11), Color(0, 0, 0), 0.0, 0.2)
	var visual := Node3D.new()
	visual.name = "Visual"
	visual.set_script(load("res://scripts/player/infiltrator_visual.gd"))
	root.add_child(visual)
	var body := Node3D.new()
	body.name = "Body"
	visual.add_child(body)
	_visual_box(body, Vector3(0.4, 0.18, 0.26), Vector3(0, 0.02, 0), cloth2)  # pelvis
	var torso := Node3D.new()
	torso.name = "Torso"
	torso.position = Vector3(0, -0.02, 0)
	body.add_child(torso)
	_visual_box(torso, Vector3(0.52, 0.62, 0.3), Vector3(0, 0.33, 0), cloth)  # torso
	var hood := MeshInstance3D.new()
	var hm := SphereMesh.new()
	hm.radius = 0.17
	hm.height = 0.36
	hm.material = cloth2
	hood.mesh = hm
	hood.position = Vector3(0, 0.82, 0)
	torso.add_child(hood)
	_visual_box(torso, Vector3(0.4, 0.5, 0.16), Vector3(0, 0.33, 0.24), cloth2)  # mochila
	var patch := Label3D.new()
	patch.text = "₿"
	patch.font_size = 96
	patch.modulate = Color(1.0, 0.5, 0.08)
	patch.position = Vector3(0, 0.36, 0.34)
	patch.scale = Vector3(0.0035, 0.0035, 0.0035)
	torso.add_child(patch)
	_visual_box(torso, Vector3(0.16, 0.1, 0.32), Vector3(-0.34, 0.58, 0), cloth2)  # hombrera L
	_visual_box(torso, Vector3(0.16, 0.1, 0.32), Vector3(0.34, 0.58, 0), cloth2)   # hombrera R
	for side in [-1.0, 1.0]:
		var arm := Node3D.new()
		arm.name = "ArmL" if side < 0.0 else "ArmR"
		arm.position = Vector3(0.34 * side, 0.55, 0)
		torso.add_child(arm)
		_visual_box(arm, Vector3(0.13, 0.58, 0.13), Vector3(0, -0.27, 0), cloth)
		var leg := Node3D.new()
		leg.name = "LegL" if side < 0.0 else "LegR"
		leg.position = Vector3(0.13 * side, -0.02, 0)
		body.add_child(leg)
		_visual_box(leg, Vector3(0.16, 0.82, 0.16), Vector3(0, -0.43, 0), cloth2)
		_visual_box(leg, Vector3(0.17, 0.1, 0.3), Vector3(0, -0.86, -0.04), cloth)  # bota
	var emp := Node3D.new()
	emp.name = "EMPDevice"
	emp.set_script(load("res://scripts/items/emp_device.gd"))
	root.add_child(emp)
	var flipper := Node3D.new()
	flipper.name = "FlipperDevice"
	flipper.set_script(load("res://scripts/items/flipper_device.gd"))
	root.add_child(flipper)
	var frank := Node3D.new()
	frank.name = "Frankenstein"
	frank.set_script(load("res://scripts/items/frankenstein.gd"))
	root.add_child(frank)
	return root


# --- Arsenal: recogibles y estaciones (GDD §3J) --------------------------------

func _build_pickup(pickup_name: String, item_id: String, kind: String, label: String, pos: Vector3, scrap_amount := 1) -> Node3D:
	var root := Node3D.new()
	root.name = pickup_name
	root.add_to_group("pickups", true)
	root.set_script(load("res://scripts/items/pickup_item.gd"))
	root.set("item_id", item_id)
	root.set("item_kind", kind)
	root.set("display_name", label)
	root.set("scrap_amount", scrap_amount)
	root.position = pos
	var is_scrap := kind == "scrap"
	var mat := _mat(Color(0.10, 0.07, 0.02) if not is_scrap else Color(0.07, 0.07, 0.08),
		Color(1.0, 0.5, 0.1) if not is_scrap else Color(0.5, 0.55, 0.6), 1.6 if not is_scrap else 0.8, 0.4)
	_visual_box(root, Vector3(0.42, 0.3, 0.42) if not is_scrap else Vector3(0.7, 0.35, 0.55), Vector3(0, 0.35, 0), mat)
	var tag := Label3D.new()
	tag.text = "BASURA" if is_scrap else "PIEZA"
	tag.font_size = 64
	tag.modulate = Color(1.0, 0.6, 0.2) if not is_scrap else Color(0.7, 0.75, 0.8)
	tag.position = Vector3(0, 0.85, 0)
	tag.scale = Vector3(0.004, 0.004, 0.004)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


func _build_station(station_name: String, station_id: String, kind: String, label: String, pos: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = station_name
	root.add_to_group("workshop_stations", true)
	root.set_script(load("res://scripts/items/workshop_station.gd"))
	root.set("station_id", station_id)
	root.set("station_kind", kind)
	root.set("display_name", label)
	root.position = pos
	var metal := _mat(Color(0.09, 0.1, 0.12), Color(0, 0, 0), 0.0, 0.6)
	_visual_box(root, Vector3(2.2, 1.0, 0.9), Vector3(0, 0.5, 0), metal)
	_visual_box(root, Vector3(1.8, 0.5, 0.7), Vector3(0, 1.25, 0),
		_mat(Color(0.05, 0.08, 0.05), Color(0.3, 0.9, 0.4) if kind == "processor" else Color(1.0, 0.5, 0.1), 1.4))
	var tag := Label3D.new()
	tag.text = label
	tag.font_size = 64
	tag.modulate = Color(0.9, 0.95, 1.0)
	tag.position = Vector3(0, 1.9, 0)
	tag.scale = Vector3(0.004, 0.004, 0.004)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


# --- Nodo Bitcoin (computadora hackeable) --------------------------------------

func _build_node(node_name: String, pos: Vector3, puzzle: String) -> Node3D:
	var root := Node3D.new()
	root.name = node_name
	root.add_to_group("bitcoin_nodes", true)
	root.set_script(load("res://scripts/computers/bitcoin_node.gd"))
	root.set("puzzle_type", puzzle)
	root.set("time_limit", 45.0)
	root.position = pos
	var body := StaticBody3D.new()
	body.collision_layer = 1  # Tarea 5: mundo_estatico
	body.collision_mask = 0
	root.add_child(body)
	var desk_mat := _mat(Color(0.08, 0.08, 0.1), Color(0, 0, 0), 0.0, 0.3)
	_box(body, Vector3(1.8, 0.85, 0.8), Vector3(0, 0.43, 0), desk_mat)
	# Monitor y pantalla naranja (único acento cálido; cambia de color por estado)
	_visual_box(root, Vector3(1.2, 0.75, 0.07), Vector3(0, 1.35, -0.18), desk_mat)
	var screen := _visual_box(root, Vector3(1.05, 0.6, 0.03), Vector3(0, 1.35, -0.13),
		_mat(Color(0.08, 0.03, 0.0), Color(1.0, 0.45, 0.05), 2.2))
	screen.name = "Screen"
	_visual_box(root, Vector3(0.9, 0.06, 0.3), Vector3(0, 0.9, 0.05), desk_mat)  # teclado
	var glow := OmniLight3D.new()
	glow.light_color = Color(1.0, 0.5, 0.15)
	glow.light_energy = 0.7
	glow.omni_range = 5.0
	glow.position = Vector3(0, 1.4, 0.6)
	root.add_child(glow)
	return root


# --- Drones: retirados del Bloque 001 -------------------------------------------
# Los constructores de Scout/Guardian de este builder se retiran
# con el despliegue (decisión de Sr. Stone, 2026-12-20,
# DECISION-DRONES-DEL-WATCHER-2026-12-20.md): los drones son el
# poder de The Watcher (bloques 004–006) y su código vive
# intacto en scripts/drones/; los constructores de los demás
# bloques conservan sus propias copias.


# --- Escena del Banco Central ---------------------------------------------------

func _build_bank() -> Node3D:
	var root := CharacterBody3D.new()
	root.name = "CentralBank"
	root.collision_layer = 4  # Tarea 5: enemigos_cuerpo (capa 3)
	root.collision_mask = 3  # Tarea 5: mundo_estatico(1)+jugador(2)
	root.add_to_group("central_bank", true)
	root.set_script(load("res://scripts/ai/central_bank.gd"))
	var cs := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.4
	cap.height = 2.3
	cs.shape = cap
	cs.position = Vector3(0, 1.15, 0)  # origen del cuerpo a ras de suelo (nav)
	root.add_child(cs)
	# FOCO ESTÉTICO 100 % (2026-12-21): la cápsula negra con
	# el ojo rojo desaparece — la entidad que persigue se ve
	# como THE BANKER. Su cuerpo BankerVisual se construye
	# en tiempo de ejecución desde central_bank.gd (el mismo
	# patrón que la presentación de la Zona J), así que aquí
	# no se guarda ninguna malla: solo la colisión y la
	# navegación, que no cambian.
	var nav := NavigationAgent3D.new()
	nav.name = "NavigationAgent3D"
	nav.path_desired_distance = 0.6
	nav.target_desired_distance = 0.8
	nav.max_speed = 6.0
	root.add_child(nav)
	return root


# --- Escondite (GDD §3G) ---------------------------------------------------------

func _build_hiding_spot(spot_name: String, spot_id: String, spot_type: String, pos: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = spot_name
	root.set_script(load("res://scripts/items/hiding_spot.gd"))
	root.set("spot_id", spot_id)
	root.set("spot_type", spot_type)
	root.position = pos
	if spot_type == "locker":
		root.set("exit_offset", Vector3(0, 0, 1.8))
		# Armario con puertas: el escondite anima sus hojas al
		# entrar y al salir (dictado 2026-12-20, ver hiding_spot).
		root.set("has_doors", true)
		var metal := _mat(Color(0.09, 0.1, 0.12), Color(0, 0, 0), 0.0, 0.6)
		_visual_box(root, Vector3(1.3, 2.5, 0.9), Vector3(0, 1.25, 0), metal)
		# Rendija de ventilación tenue: marca visual del armario.
		_visual_box(root, Vector3(0.9, 0.06, 0.03), Vector3(0, 2.0, 0.47),
			_mat(Color(0.02, 0.05, 0.08), Color(0.3, 0.6, 0.9), 1.0))
		_visual_box(root, Vector3(0.9, 0.06, 0.03), Vector3(0, 1.85, 0.47),
			_mat(Color(0.02, 0.05, 0.08), Color(0.3, 0.6, 0.9), 1.0))
	elif spot_type == "desk":
		root.set("exit_offset", Vector3(0, 0, 1.8))
		var desk_mat := _mat(Color(0.08, 0.08, 0.1), Color(0, 0, 0), 0.0, 0.3)
		_visual_box(root, Vector3(2.4, 0.08, 1.2), Vector3(0, 0.78, 0), desk_mat)
		for lx in [-1.05, 1.05]:
			for lz in [-0.45, 0.45]:
				_visual_box(root, Vector3(0.08, 0.78, 0.08), Vector3(lx, 0.39, lz), desk_mat)
		_visual_box(root, Vector3(0.8, 0.5, 0.05), Vector3(0, 1.1, -0.4), desk_mat)  # monitor apagado
	else:  # dark_zone
		root.set("exit_offset", Vector3(0, 0, 2.2))
		_visual_box(root, Vector3(2.6, 0.04, 2.6), Vector3(0, 0.03, 0),
			_mat(Color(0.03, 0.04, 0.03), Color(0.1, 0.25, 0.12), 0.6))
	return root


# --- Protocol Loop: puerta de persecución y ventana saltable (GDD §3I) -----------

func _build_chase_door(door_name: String, door_id: String, pos: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = door_name
	root.set_script(load("res://scripts/items/chase_door.gd"))
	root.set("door_id", door_id)
	root.position = pos
	# Dintel fijo sobre el vano (visual, sin colisión propia).
	_visual_box(root, Vector3(5.6, 0.5, 0.5), Vector3(0, 3.45, 0), _mat(MAT_PILLAR))
	var body := StaticBody3D.new()
	body.collision_layer = 1  # Tarea 5: mundo_estatico
	body.collision_mask = 0
	body.name = "DoorBody"
	root.add_child(body)
	var panel := _visual_box(body, Vector3(5.2, 3.2, 0.3), Vector3(5.4, 1.6, 0),
		_mat(Color(0.11, 0.12, 0.14), Color(0, 0, 0), 0.0, 0.6))
	panel.name = "DoorPanelMesh"
	# Franja de aviso naranja tenue, hija del panel: se mueve con él.
	var stripe := _visual_box(panel, Vector3(5.2, 0.18, 0.34), Vector3(0, 1.0, 0),
		_mat(Color(0.2, 0.08, 0.0), Color(1.0, 0.45, 0.05), 1.2))
	stripe.name = "DoorStripe"
	var cs := CollisionShape3D.new()
	cs.name = "DoorShape"
	var bs := BoxShape3D.new()
	bs.size = Vector3(5.2, 3.2, 0.3)
	cs.shape = bs
	cs.position = Vector3(5.4, 1.6, 0)  # nace abierta: panel escondido en el pilar
	body.add_child(cs)
	return root


func _build_vault_window(win_name: String, win_id: String, pos: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = win_name
	root.set_script(load("res://scripts/items/vault_window.gd"))
	root.set("window_id", win_id)
	root.position = pos
	var body := StaticBody3D.new()
	body.collision_layer = 1  # Tarea 5: mundo_estatico
	body.collision_mask = 0
	root.add_child(body)
	# Barrera baja: el jugador la salta con E; el Banco Central no cabe.
	_box(body, Vector3(5.2, 1.05, 0.4), Vector3(0, 0.52, 0), _mat(MAT_PILLAR))
	_visual_box(root, Vector3(5.2, 0.1, 0.46), Vector3(0, 1.08, 0),
		_mat(Color(0.12, 0.12, 0.14), Color(0, 0, 0), 0.0, 0.7))
	return root


# --- Nivel ----------------------------------------------------------------------

func _navmesh() -> NavigationMesh:
	var rects: Array[Rect2] = [
		Rect2(Vector2(-27.5, -27.5), Vector2(55, 43)),  # salón + cámara norte
		Rect2(Vector2(-3.5, 15.5), Vector2(7, 16)),     # corredor de entrada
	]
	var verts := PackedVector3Array()
	var polys: Array[PackedInt32Array] = []
	var step := 4.0
	var gx := -28.0
	while gx < 28.0:
		var gz := -28.0
		while gz < 32.0:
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


func _build_level() -> Node3D:
	var level := Node3D.new()
	level.name = "Level01"
	level.set_script(load("res://scripts/levels/level_01.gd"))

	# Ambiente oscuro — VARIANTE OSCURA Y SUCIA de la muestra de
	# aspecto (2026-12-19, orden de Sr. Stone; traída a main con el
	# vestido de la entrada, 2026-12-20): la receta anterior (ambiente
	# azul ×3,2, brillo 1,15) leía clara y azul; la variante baja el
	# ambiente a ×2,6 y lo lleva al frío verdoso de la bóveda, con
	# menos brillo y saturación, niebla ligera para profundidad y
	# SSAO/glow que solo actúan en Forward+ (el hardware objetivo);
	# en Compatibility la oclusión la ponen los mapas AO horneados de
	# los materiales. La legibilidad la cargan los prácticos
	# dirigidos, no el ambiente.
	# CORRECCIÓN 2026-12-21: jugando la v14, Sr. Stone dictaminó que
	# aun así «sigue muy obscura la iluminación» — medido sobre
	# capturas, la sala central tenía el 54 % del encuadre en negro
	# casi puro. Los valores suben a las constantes ILUM_* (inicio
	# del archivo): mismo frío verdoso y mismo registro tenebroso,
	# con el relleno, la exposición y la niebla recalibrados para
	# que el nivel se LEA. Ver DIAGNOSTICO-ILUMINACION-2026-12-21.md.
	var we := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = ILUM_FONDO
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = ILUM_AMBIENTE_COLOR
	env.ambient_light_energy = ILUM_AMBIENTE_ENERGIA
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.adjustment_enabled = true
	env.adjustment_brightness = ILUM_BRILLO
	env.adjustment_contrast = ILUM_CONTRASTE
	env.adjustment_saturation = ILUM_SATURACION
	env.fog_enabled = true
	env.fog_light_color = ILUM_NIEBLA_COLOR
	env.fog_light_energy = 1.0
	env.fog_sky_affect = 0.0
	env.fog_density = ILUM_NIEBLA_DENSIDAD
	env.ssao_enabled = true
	env.ssao_radius = 1.2
	env.ssao_intensity = 1.6
	env.glow_enabled = true
	env.glow_intensity = 0.35
	env.glow_strength = 0.9
	env.glow_bloom = 0.06
	we.environment = env
	level.add_child(we)

	# Navegación
	var region := NavigationRegion3D.new()
	region.name = "NavigationRegion3D"
	region.navigation_mesh = _navmesh()
	level.add_child(region)

	# Geometría del mundo
	var world := StaticBody3D.new()
	world.collision_layer = 1  # Tarea 5: mundo_estatico
	world.collision_mask = 0
	world.name = "World"
	level.add_child(world)
	# Materiales base PBR para la arquitectura estructural del núcleo.
	# Se usan texturas ya incluidas en el proyecto (sin compras ni
	# dependencias externas) y proyección triplanar mundial para evitar
	# estirar UVs en las cajas grandes del blockout original.
	var concrete: Material = load("res://assets/materials/production/mat_concrete_institutional.tres")
	var floorm: Material = load("res://assets/materials/production/mat_floor_marble_dark.tres")
	var pillar: Material = load("res://assets/materials/production/mat_pillar_concrete.tres")
	if concrete == null:
		concrete = _mat(MAT_CONCRETE)
	if floorm == null:
		floorm = _mat(MAT_FLOOR)
	if pillar == null:
		pillar = _mat(MAT_PILLAR)
	# Suelos
	_box(world, Vector3(56, 1, 44), Vector3(0, -0.5, -6), floorm)
	_box(world, Vector3(8, 1, 16), Vector3(0, -0.5, 24), floorm)
	# Muros perimetrales
	# Norte: segmentado en la sesión de la Zona J — arcos B<->J en
	# x=-20 y D<->J en x=+20 y puerta sellable F<->J en x=0 (4 m de
	# ancho, 3,2 m de alto cada vano; DISENO-MAPA §3.5). Es el
	# tercer cambio que la cáscara hace sobre el núcleo.
	_box(world, Vector3(6.5, 12, 1), Vector3(-25.25, 6, -28.5), concrete)  # norte oeste
	_box(world, Vector3(16, 12, 1), Vector3(-10, 6, -28.5), concrete)      # norte centro-oeste
	_box(world, Vector3(16, 12, 1), Vector3(10, 6, -28.5), concrete)       # norte centro-este
	_box(world, Vector3(6.5, 12, 1), Vector3(25.25, 6, -28.5), concrete)   # norte este
	_box(world, Vector3(4, 8.8, 1), Vector3(-20, 7.6, -28.5), concrete)     # dintel B<->J
	_box(world, Vector3(4, 8.8, 1), Vector3(0, 7.6, -28.5), concrete)       # dintel F<->J
	_box(world, Vector3(4, 8.8, 1), Vector3(20, 7.6, -28.5), concrete)      # dintel D<->J
	# Oeste: segmentado en la sesión de la Zona L — puerta de
	# servicio B<->L en z=-22, arco abierto C<->L en z=-6,
	# ventana saltable C<->L en z=0 y puerta sellable C<->L en
	# z=+8 (4 m de ancho cada vano; DISENO-MAPA §3.5), más la
	# BOCA DE CONDUCTO de la sala de bombas en z=13 (abertura
	# baja de 1,4 m x 1,1 m, §4.2: el cuerpo de pie no cabe; su
	# tránsito entra como sistema en la Etapa 2). Es el cuarto
	# cambio que la cáscara hace sobre el núcleo — y el último:
	# con L el mapa del Bloque 001 queda completo.
	_box(world, Vector3(1, 12, 4), Vector3(-28.5, 6, -26), concrete)      # oeste norte
	_box(world, Vector3(1, 8.8, 4), Vector3(-28.5, 7.6, -22), concrete)   # dintel B<->L
	_box(world, Vector3(1, 12, 12), Vector3(-28.5, 6, -14), concrete)     # oeste centro-norte
	_box(world, Vector3(1, 8.8, 4), Vector3(-28.5, 7.6, -6), concrete)    # dintel C<->L (arco)
	_box(world, Vector3(1, 12, 2), Vector3(-28.5, 6, -3), concrete)       # oeste centro (arco-ventana)
	_box(world, Vector3(1, 10.87, 4), Vector3(-28.5, 6.56, 0), concrete)  # sobre la ventana C<->L
	_box(world, Vector3(1, 12, 4), Vector3(-28.5, 6, 4), concrete)        # oeste centro-sur
	_box(world, Vector3(1, 8.8, 4), Vector3(-28.5, 7.6, 8), concrete)     # dintel C<->L (sellable)
	_box(world, Vector3(1, 12, 2.3), Vector3(-28.5, 6, 11.15), concrete)  # oeste sur (boca, norte)
	_box(world, Vector3(1, 10.9, 1.4), Vector3(-28.5, 6.55, 13), concrete) # sobre la boca de conducto
	_box(world, Vector3(1, 12, 2.3), Vector3(-28.5, 6, 14.85), concrete)  # oeste sur (boca, sur)
	# Este: segmentado en la sesión de la Zona K — arco D<->K en
	# z=-20, ventana saltable E<->K en z=-8 y puerta sellable
	# E<->K en z=+12 (4 m de ancho cada vano; DISENO-MAPA §3.5).
	# El tramo del portal (z=0) queda como estaba: la puerta del
	# este es intocable y ahora desemboca en la esclusa.
	_box(world, Vector3(1, 12, 6), Vector3(28.5, 6, -25), concrete)      # este norte
	_box(world, Vector3(1, 8.8, 4), Vector3(28.5, 7.6, -20), concrete)   # dintel D<->K
	_box(world, Vector3(1, 12, 8), Vector3(28.5, 6, -14), concrete)      # este centro-norte
	_box(world, Vector3(1, 10.87, 4), Vector3(28.5, 6.56, -8), concrete) # sobre la ventana E<->K
	_box(world, Vector3(1, 12, 16), Vector3(28.5, 6, 2), concrete)       # este centro (portal)
	_box(world, Vector3(1, 8.8, 4), Vector3(28.5, 7.6, 12), concrete)    # dintel E<->K
	_box(world, Vector3(1, 12, 2), Vector3(28.5, 6, 15), concrete)       # este sur
	# Sur izq.: segmentado en la Etapa 1 — vano de galería C<->H en
	# x=-20 (4 m de ancho, 3,2 m de alto; DISENO-MAPA §3.5). Es uno
	# de los dos únicos cambios que la cáscara hace sobre el núcleo.
	_box(world, Vector3(6, 12, 1), Vector3(-25, 6, 16.5), concrete)     # sur izq. oeste
	_box(world, Vector3(14, 12, 1), Vector3(-11, 6, 16.5), concrete)    # sur izq. este
	_box(world, Vector3(4, 8.8, 1), Vector3(-20, 7.6, 16.5), concrete)   # dintel C<->H
	# Sur der.: segmentado en la sesión de la Zona I — vano abierto
	# E<->I en x=+20 (4 m de ancho, 3,2 m de alto; DISENO-MAPA §3.5).
	_box(world, Vector3(14, 12, 1), Vector3(11, 6, 16.5), concrete)     # sur der. oeste
	_box(world, Vector3(6, 12, 1), Vector3(25, 6, 16.5), concrete)      # sur der. este
	_box(world, Vector3(4, 8.8, 1), Vector3(20, 7.6, 16.5), concrete)   # dintel E<->I
	_box(world, Vector3(1, 12, 16), Vector3(-4.5, 6, 24), concrete)     # corredor oeste
	_box(world, Vector3(1, 12, 16), Vector3(4.5, 6, 24), concrete)      # corredor este
	# Fondo del corredor: segmentado en la Etapa 1 — desembocadura
	# A<->H en x=0 (4 m de ancho, 3,2 m de alto; DISENO-MAPA §3.5).
	_box(world, Vector3(3, 12, 1), Vector3(-3.5, 6, 32.5), concrete)    # fondo oeste
	_box(world, Vector3(3, 12, 1), Vector3(3.5, 6, 32.5), concrete)     # fondo este
	_box(world, Vector3(4, 8.8, 1), Vector3(0, 7.6, 32.5), concrete)     # dintel A<->H
	# Columnas del salón
	for cx in [-14.0, 14.0]:
		for cz in [-8.0, 8.0]:
			_box(world, Vector3(2.5, 12, 2.5), Vector3(cx, 6, cz), pillar)
	# Columnata hacia la cámara norte (z = -16) con huecos anchos
	for px in [-24.0, -16.0, -8.0, 0.0, 8.0, 16.0, 24.0]:
		_box(world, Vector3(2, 12, 2), Vector3(px, 6, -16), pillar)
	_box(world, Vector3(56, 2, 2), Vector3(0, 11, -16), concrete)       # viga
	# Vigas de techo del salón
	for bx in [-14.0, 14.0]:
		_box(world, Vector3(3, 1.5, 32), Vector3(bx, 11.5, 0), concrete)

	# Panel ₿ naranja en la pared del fondo (único acento cálido)
	var btc := _mat(Color(0.25, 0.1, 0.0), Color(1.0, 0.45, 0.05), 3.0)
	_visual_box(level, Vector3(6, 6, 0.3), Vector3(0, 4, -27.9), btc)
	var orange := OmniLight3D.new()
	orange.light_color = Color(1.0, 0.5, 0.15)
	orange.light_energy = 1.6
	orange.omni_range = 20.0
	orange.position = Vector3(0, 4, -23)
	level.add_child(orange)

	# Luces frías cenitales + paneles luminosos
	var panel_mat := _mat(Color(0.1, 0.1, 0.12), Color(0.8, 0.9, 1.0), 2.0)
	for lx in [-14.0, 14.0]:
		for lz in [-8.0, 8.0]:
			var spot := SpotLight3D.new()
			spot.light_color = Color(0.75, 0.85, 1.0)
			spot.light_energy = ILUM_SPOT_NUCLEO
			spot.spot_range = 26.0
			spot.spot_angle = 52.0
			spot.position = Vector3(lx, 11, lz)
			spot.rotation_degrees = Vector3(-90, 0, 0)
			level.add_child(spot)
			_visual_box(level, Vector3(4, 0.2, 4), Vector3(lx, 11.8, lz), panel_mat)
	var spot_n := SpotLight3D.new()
	spot_n.light_color = Color(0.75, 0.85, 1.0)
	spot_n.light_energy = ILUM_SPOT_NUCLEO_N
	spot_n.spot_range = 26.0
	spot_n.spot_angle = 55.0
	spot_n.position = Vector3(0, 11, -22)
	spot_n.rotation_degrees = Vector3(-90, 0, 0)
	level.add_child(spot_n)

	# Puntos de patrulla
	var patrol_parent := Node3D.new()
	patrol_parent.name = "PatrolPoints"
	level.add_child(patrol_parent)
	var markers: Array[Node3D] = []
	# Los 4 puntos del núcleo + los de la cáscara según se construye
	# (H: el muelle, NUNCA la sala de recepción; I: las bombas; J: el
	# Archivo; K: la tesorería; L: la sala de bombas del anillo —
	# DISENO §4.6). Cada punto nuevo va el último para no
	# alterar el arranque de la patrulla. SALVEDAD de J: el diseño
	# pone el punto en (0, -38), que es exactamente donde §4.3
	# coloca el rack R2; el punto queda en (0, -35.5), en el mismo
	# callejón central, de frente al rack. SALVEDAD de L: el diseño
	# pone el punto en (-40, +8), que cae en la desembocadura de
	# la sellable C<->L, junto al mamparo de la espina; el punto
	# queda en (-40, +10.5), dentro de la sala de bombas.
	for p in [Vector3(-20, 0, -24), Vector3(20, 0, -24), Vector3(20, 0, 10), Vector3(-20, 0, 10), Vector3(-20, 0, 38), Vector3(28, 0, 30), Vector3(0, 0, -35.5), Vector3(40, 0, -18), Vector3(-40, 0, 10.5)]:
		var mk := Marker3D.new()
		mk.position = p
		patrol_parent.add_child(mk)
		markers.append(mk)

	# Jugador (spawn en el muelle de la Zona H desde la Etapa 1:
	# (0, +44), de espaldas al exterior, mirando al norte hacia la
	# recepción y el corredor; DISENO-MAPA §4.7)
	var player_ps: PackedScene = load("res://scenes/player/player.tscn")
	var player := player_ps.instantiate()
	player.position = Vector3(0, 0.95, 44)
	level.add_child(player)

	# Banco Central (spawn en la cámara norte)
	var bank_ps: PackedScene = load("res://scenes/enemies/central_bank.tscn")
	var bank := bank_ps.instantiate()
	bank.position = Vector3(0, 0.05, -22)
	bank.set("patrol_points", markers)
	level.add_child(bank)

	# Racks de servidores alrededor de los nodos B (oeste) y D (este)
	var rack_mat := _mat(Color(0.07, 0.08, 0.1), Color(0, 0, 0), 0.0, 0.4)
	var strip_mat := _mat(Color(0.02, 0.05, 0.08), Color(0.3, 0.6, 0.9), 1.4)
	for rx in [-25.0, -23.5, -16.5, -15.0, 15.0, 16.5, 23.5, 25.0]:
		_box(world, Vector3(1.1, 2.6, 0.9), Vector3(rx, 1.3, -26.5), rack_mat)
		_visual_box(level, Vector3(0.9, 0.08, 0.05), Vector3(rx, 2.0, -26.0), strip_mat)
		_visual_box(level, Vector3(0.9, 0.08, 0.05), Vector3(rx, 1.4, -26.0), strip_mat)

	# Nodos Bitcoin: B (oeste), D (este), F (centro, frente al panel)
	level.add_child(_build_node("NodeB", Vector3(-20, 0, -23.5), "hash"))
	level.add_child(_build_node("NodeD", Vector3(20, 0, -23.5), "block_sequence"))
	level.add_child(_build_node("NodeF", Vector3(0, 0, -25.0), "nonce"))
	# Cinco computadoras (decisión de Sr. Stone, 2026-12-20): el
	# Bloque 001 suma NodeJ en el Archivo y NodeI en el cuarto de
	# bombas de la Cisterna. Posiciones y tipos:
	# DecryptionSystem.TERMINALS_001 y
	# DISENO-SISTEMA-CINCO-COMPUTADORAS-001-2026-12-20.md §2.
	# NodeJ se mueve del callejón central (18, -37) al callejón
	# sur (28, -41.5) por el mínimo M3 del estudio de cobertura
	# (ESTUDIO-COBERTURA-ESCONDITES-COD-DBD-2026-12-20.md): en su
	# sitio viejo quedaba a 13,6 m del NodeD — el único «doble
	# nodo» del mapa, vigilable desde un solo punto. En el nuevo:
	# D-J = 19,7 m y F-J = 32,5 m, todos los pares >= 18 m.
	# SALVEDAD frente a la cifra del estudio (~(8, -40)): esa
	# posición dejaba F-J en 17,0 m (bajo el propio mínimo M3) y
	# caía a 1,9 m de la pieza 5 de la Halvin-Gun (6.4, -40.8);
	# se sigue el nivel construido, no la cifra.
	level.add_child(_build_node("NodeJ", Vector3(28, 0, -41.5), "transaction_routing"))
	# NodeI va a (15,5, 0, 19) y no a la coordenada primera del
	# diseño (12, 0, 20,5): allí su escritorio tapaba el armario
	# del cuarto de bombas (corrección registrada en
	# DecryptionSystem.TERMINALS_001).
	level.add_child(_build_node("NodeI", Vector3(15.5, 0, 19), "signal"))

	# SIN drones en el Bloque 001 (decisión de Sr. Stone,
	# 2026-12-20, DECISION-DRONES-DEL-WATCHER-2026-12-20.md):
	# los drones responden a los poderes del killer y son de
	# The Watcher (bloques 004–006); el Banquero no los tiene
	# entre sus poderes, así que este constructor ya no
	# despliega Scout ni Guardian. El código de los drones
	# (scripts/drones/) se conserva intacto para el Watcher.

	# Protocol Loop (GDD §3I): la columnata (z = -16) tiene 6 vanos entre
	# pilares (centros x = -20, -12, -4, 4, 12, 20). Los dos centrales
	# llevan puerta de persecución corredera; los de x = ±20, ventana
	# saltable (barrera baja); los de x = ±12 quedan abiertos. Cada vano
	# ofrece una posibilidad de persecución distinta.
	level.add_child(_build_chase_door("ChaseDoorWest", "puerta_oeste_z16", Vector3(-4, 0, -16)))
	level.add_child(_build_chase_door("ChaseDoorEast", "puerta_este_z16", Vector3(4, 0, -16)))
	level.add_child(_build_vault_window("VaultWindowWest", "ventana_oeste_z16", Vector3(-20, 0, -16)))
	level.add_child(_build_vault_window("VaultWindowEast", "ventana_este_z16", Vector3(20, 0, -16)))
	# SALVEDAD registrada (mínimo M5 del estudio de cobertura,
	# 2026-12-20): esta ventana y la E<->K (28.5, -8) distan
	# 11,7 m, bajo la regla interna de 14 m entre cortadores de
	# la misma clase. Las recolocaciones que propone el estudio
	# no cuadran con el nivel construido: llevar la E<->K a
	# z=-14 las ACERCA (8,7 m), llevar esta a z=-20.5 la deja sin
	# muro (en plena cámara norte, a 3 m del Nodo D), y el único
	# vano libre de la columnata (x=12) ya lleva la trampa de
	# bolsas (12, -16), que no se mueve. La pareja queda a 11,7 m
	# como punto abierto para Sr. Stone; no se fuerza la cifra.

	# Escondites (GDD §3G): armario oeste (C), mesa central-sur, armario este (E)
	level.add_child(_build_hiding_spot("HideLockerWest", "armario_oeste_c", "locker", Vector3(-24, 0, 8)))
	level.add_child(_build_hiding_spot("HideDeskCenter", "mesa_centro_sur", "desk", Vector3(0, 0, 10)))
	level.add_child(_build_hiding_spot("HideLockerEast", "armario_este_e", "locker", Vector3(24, 0, 8)))
	# Protocol Loop fase 4 (GDD §3I): las salas de SIGILO (C y E) ganan
	# una zona oscura cada una (ocultación 0.7), y el salón G — sala de
	# LOOPING — una maquinaria central baja que se puede rodear en
	# persecución (mesa de loop: el jugador y el Banco la circulan).
	level.add_child(_build_hiding_spot("HideDarkWest", "zona_oscura_oeste_c", "dark_zone", Vector3(-20, 0, 0)))
	level.add_child(_build_hiding_spot("HideDarkEast", "zona_oscura_este_e", "dark_zone", Vector3(20, 0, 0)))
	# Mínimos M1 del estudio de cobertura (2026-12-20): los 3
	# escondites que DISENO §4.2 preveía para la cámara norte y
	# nunca se construyeron — la cámara entera (B+D+F, 3 de los 5
	# nodos) no tenía ningún escondite y hackear sin ruptura de
	# visión en la zona era una trampa de diseño. Posiciones del
	# papel: sombras de racks en (-25, -27) y (+25, -27) y la mesa
	# bajo la consola en (+8, -27). SALVEDAD de las sombras: van
	# 0,5 m más al norte (-27.5) porque en -27 la cápsula del
	# jugador (r = 0,35) solapaba la fila de racks (su cara norte
	# llega a -26.95); en -27.5 la cápsula cabe exacta en el hueco
	# de 1,05 m entre los racks y el muro. Distancias al nodo:
	# B 6,4 m · D 6,4 m · F 8,2 m — todas <= 12 m (mínimo M1).
	level.add_child(_build_hiding_spot("HideDarkServerB", "sombra_racks_b", "dark_zone", Vector3(-25, 0, -27.5)))
	level.add_child(_build_hiding_spot("HideDarkServerD", "sombra_racks_d", "dark_zone", Vector3(25, 0, -27.5)))
	level.add_child(_build_hiding_spot("HideDeskConsoleF", "mesa_consola_f", "desk", Vector3(8, 0, -27)))
	var loop_body := StaticBody3D.new()
	loop_body.collision_layer = 1  # Tarea 5: mundo_estatico
	loop_body.collision_mask = 0
	loop_body.name = "LoopMachineryG"
	level.add_child(loop_body)
	_box(loop_body, Vector3(7.0, 1.1, 2.6), Vector3(0, 0.55, -4), rack_mat)
	_visual_box(level, Vector3(7.0, 0.08, 0.05), Vector3(0, 0.9, -2.68), strip_mat)
	_visual_box(level, Vector3(7.0, 0.08, 0.05), Vector3(0, 0.9, -5.32), strip_mat)

	# Mínimo M8 del estudio de cobertura (2026-12-20): el frente
	# sur del salón central era el otro vacío de cobertura del
	# mapa. Pareja espejo de cobertura media (~1,2 m) a ambos
	# lados del eje sur: una maquinaria baja y una pila de cajas
	# de suministro que suman 1,2 m, a 14 m una de otra y sin
	# cerrar el paso del salón (la mesa-escondite central queda
	# libre entre ambas).
	var cover_g := StaticBody3D.new()
	cover_g.collision_layer = 1  # mundo_estatico
	cover_g.collision_mask = 0
	cover_g.name = "CoberturaSurG"
	level.add_child(cover_g)
	_box(cover_g, Vector3(2.6, 1.2, 1.1), Vector3(-7, 0.6, 12), rack_mat)
	_box(cover_g, Vector3(2.2, 0.65, 1.0), Vector3(7, 0.325, 12), rack_mat)
	_box(cover_g, Vector3(1.8, 0.55, 0.9), Vector3(7, 0.925, 12), rack_mat)
	_visual_box(level, Vector3(2.6, 0.08, 0.05), Vector3(-7, 1.05, 11.42), strip_mat)

	# Arsenal (GDD §3J): los 5 componentes de FRANKENSTEIN repartidos
	# por las salas de los nodos y los pasillos, 3 pilas de basura para
	# SCRAP FUEL, el taller en el pasillo oeste (C) y el procesador en
	# el este (E). PEACEMAKER y GHOST no se colocan: en la campaña se
	# encuentran en los Bloques 011 y 008.
	# Los 5 componentes de LA HALVIN-GUN ya NO son recogibles de
	# escena: desde la Etapa 4 (propuesta de escondites aprobada
	# por Sr. Stone, 2026-12-20) los coloca el sistema
	# HalvinPieces en tiempo de ejecución, en sus cinco escondites
	# del diseño (taller de C, armario de D, bombas de I,
	# casilleros de L, Ledger de J), con su registro y su señal.
	# Aquí solo queda la basura (SCRAP) como recogible de escena.
	level.add_child(_build_pickup("ScrapEntry", "scrap", "scrap", "Basura recuperable", Vector3(2.5, 0, 24), 2))
	level.add_child(_build_pickup("ScrapCentralWest", "scrap", "scrap", "Basura recuperable", Vector3(-8, 0, 5), 2))
	level.add_child(_build_pickup("ScrapCentralEast", "scrap", "scrap", "Basura recuperable", Vector3(8, 0, -11), 2))
	level.add_child(_build_station("WorkshopStation", "taller_oeste_c", "workshop", "TALLER", Vector3(-26, 0, -8)))
	level.add_child(_build_station("ProcessorStation", "procesador_este_e", "processor", "PROCESADOR DE BASURA", Vector3(26, 0, -8)))

	# Threat Director (registro de hábitos; decisiones en la siguiente fase)
	var director := Node.new()
	director.name = "ThreatDirector"
	director.set_script(load("res://scripts/managers/threat_director.gd"))
	level.add_child(director)

	# Sound Manager (GDD §3F): eventos de ruido con propagación por las
	# zonas A–G definidas en scripts/audio/sound_manager.gd, cuyos
	# rectángulos coinciden con la geometría de este constructor:
	# A corredor de entrada, B/D/F salas de los nodos, C/E pasillos
	# laterales con los armarios y G el salón central.
	var sound_manager := Node.new()
	sound_manager.name = "SoundManager"
	sound_manager.set_script(load("res://scripts/audio/sound_manager.gd"))
	level.add_child(sound_manager)

	# Luz de alarma (apagada; la enciende una explosión)
	var alarm := OmniLight3D.new()
	alarm.name = "AlarmLight"
	alarm.light_color = Color(1.0, 0.1, 0.08)
	alarm.light_energy = 0.0
	alarm.omni_range = 30.0
	alarm.position = Vector3(0, 7, -20)
	level.add_child(alarm)

	# Puerta de escape en la pared este (x = 27.4): marco, panel, luz y zona
	var portal := Node3D.new()
	portal.name = "ExitPortal"
	portal.position = Vector3(27.2, 0, 0)
	portal.rotation_degrees = Vector3(0, -90, 0)
	level.add_child(portal)
	var pbody := StaticBody3D.new()
	pbody.collision_layer = 1  # Tarea 5: mundo_estatico
	pbody.collision_mask = 0
	portal.add_child(pbody)
	_box(pbody, Vector3(0.7, 5.2, 0.6), Vector3(-1.9, 2.6, 0), pillar)
	_box(pbody, Vector3(0.7, 5.2, 0.6), Vector3(1.9, 2.6, 0), pillar)
	_box(pbody, Vector3(4.5, 0.7, 0.6), Vector3(0, 5.2, 0), concrete)
	var door_body := StaticBody3D.new()
	door_body.collision_layer = 1  # Tarea 5: mundo_estatico
	door_body.collision_mask = 0
	door_body.name = "DoorBody"
	portal.add_child(door_body)
	var dshape := CollisionShape3D.new()
	dshape.name = "DoorShape"
	var dbox := BoxShape3D.new()
	dbox.size = Vector3(3.1, 4.8, 0.35)
	dshape.shape = dbox
	dshape.position = Vector3(0, 2.4, 0)
	door_body.add_child(dshape)
	var panel := _visual_box(portal, Vector3(3.1, 4.8, 0.3), Vector3(0, 2.4, 0),
		_mat(Color(0.1, 0.1, 0.12), Color(0, 0, 0), 0.0, 0.5))
	panel.name = "DoorPanel"
	var glow := _visual_box(portal, Vector3(3.0, 4.6, 0.1), Vector3(0, 2.3, -0.25),
		_mat(Color(0.2, 0.08, 0.0), Color(1.0, 0.5, 0.08), 2.5))
	glow.name = "GlowPlane"
	glow.visible = false
	var dlight := OmniLight3D.new()
	dlight.name = "DoorLight"
	dlight.light_color = Color(1.0, 0.15, 0.1)
	dlight.light_energy = 1.2
	dlight.omni_range = 9.0
	dlight.position = Vector3(0, 3.4, 1.8)
	portal.add_child(dlight)
	var zone := Area3D.new()
	zone.name = "ExitZone"
	var zshape := CollisionShape3D.new()
	var zbox := BoxShape3D.new()
	zbox.size = Vector3(3.4, 3.0, 2.4)
	zshape.shape = zbox
	zshape.position = Vector3(0, 1.5, 0.4)
	zone.add_child(zshape)
	portal.add_child(zone)

	# --- Cáscara: Zona H · EL MUELLE DE RECEPCIÓN (Etapa 1) -----------
	# Geometría construida con Cyclops 1.0.2 y convertida a malla
	# estándar (tools/build_zone_h.gd + tools/convert_zone_h.gd); la
	# escena instanciada no contiene ningún nodo del addon.
	var zone_h_ps: PackedScene = load("res://scenes/levels/zone_h.tscn")
	var zone_h := zone_h_ps.instantiate()
	zone_h.name = "ZoneH"
	level.add_child(zone_h)

	# Punto de recepción de MISS BUNNY (DISENO §4.7): (0, +30,5), en
	# el borde norte de la recepción, de frente a la desembocadura
	# del corredor A. Su personaje y su escena llegan en su etapa;
	# el punto y el espacio quedan construidos.
	var bunny := Marker3D.new()
	bunny.name = "MissBunnyReception"
	bunny.position = Vector3(0, 0, 30.5)
	level.add_child(bunny)

	# Puerta de persecución del muelle (galería recepción–muelle),
	# en el hueco del tabique de z=37 (DISENO §4.4).
	level.add_child(_build_chase_door("ChaseDoorDock", "puerta_muelle_h", Vector3(-27, 0, 37)))

	# Rack R4 (DISENO §4.3): bloque físico en el paso de la galería
	# (x=-16, hueco z en [26,31] del tabique). La mecánica derribable
	# entra con el sistema de racks (reescritura T3 de la guía); por
	# ahora es el mueble del archivo ocupando su paso, con el mismo
	# lenguaje visual que los racks de los nodos.
	# Vestido de la entrada (Etapa 5): material PBR compartido para
	# los props de H, el de la calibración aprobada.
	var mat_acero_h: Material = load(
		"res://assets/materials/muelle/mat_acero_oscuro.tres")
	var rack_r4 := StaticBody3D.new()
	rack_r4.collision_layer = 1  # mundo_estatico
	rack_r4.collision_mask = 0
	rack_r4.name = "RackR4"
	level.add_child(rack_r4)
	_box(rack_r4, Vector3(1.2, 2.6, 3.1), Vector3(-16, 1.3, 28.5), mat_acero_h)
	_visual_box(level, Vector3(0.05, 0.08, 0.9), Vector3(-15.35, 2.0, 28.5), strip_mat)
	_visual_box(level, Vector3(0.05, 0.08, 0.9), Vector3(-15.35, 1.4, 28.5), strip_mat)

	# Escondites de H (DISENO §4.2): taquillas del muelle y mostrador
	# de recepción. SALVEDAD registrada: el diseño pone el mostrador
	# en (-2, 24), que cae DENTRO del corredor A (núcleo validado,
	# intocable); se coloca en (-2, 35), en la sala de recepción
	# junto a la desembocadura, que es su sitio en el flujo.
	var locker_h := _build_hiding_spot("HideLockerDock", "taquillas_muelle_h", "locker", Vector3(-30, 0, 44))
	level.add_child(locker_h)
	_dress_prop(locker_h, mat_acero_h)
	var desk_h := _build_hiding_spot("HideDeskReception", "mostrador_recepcion_h", "desk", Vector3(-2, 0, 35))
	level.add_child(desk_h)
	_dress_prop(desk_h, mat_acero_h)
	# Acento cálido de la recepción (calibración aprobada): el
	# ÚNICO cálido de la zona (Art Bible §3) — una barra de luz
	# naranja Bitcoin sobre el mostrador y su omni localizada, que
	# baña el mostrador y el punto de recepción sin tocar el resto
	# del muelle, que sigue frío. Sin colisión ni papel en el juego.
	_visual_box(level, Vector3(0.7, 0.05, 0.10), Vector3(-2, 0.90, 34.55),
		load("res://assets/materials/muelle/mat_lampara_recepcion.tres"))
	var warm := OmniLight3D.new()
	warm.name = "LuzCalidaRecepcion"
	warm.light_color = Color(1.0, 0.60, 0.16)
	warm.light_energy = 1.35
	warm.omni_range = 7.0
	warm.omni_attenuation = 1.2
	warm.position = Vector3(-1.0, 2.6, 33.0)
	level.add_child(warm)

	# Mínimo M2 del estudio de cobertura (2026-12-20): H era la
	# zona con menos refugios del mapa (1 cada 914 m2). La
	# galería gana las taquillas del personal junto al paso
	# L<->H: 1 refugio más sin tocar el muelle ni la recepción.
	# Vestido de la entrada: recibe el mismo acero que las demás
	# taquillas de la zona (la calibración es anterior a este
	# escondite; se le extiende el acabado, sin moverlo).
	var locker_g := _build_hiding_spot("HideLockerGallery", "taquillas_galeria_h", "locker", Vector3(-45, 0, 19))
	level.add_child(locker_g)
	_dress_prop(locker_g, mat_acero_h)

	# Luces del muelle y de la recepción (DISENO §4.10): prácticos
	# fríos como los del salón, colgando de las vigas de la zona.
	# Vestido de la entrada (calibración aprobada): los dos focos
	# del muelle suben a 3,1 (haces definidos sobre el suelo
	# húmedo) y el de la recepción queda a 2,0 — es el contraluz
	# frío contra el que se recorta MISS BUNNY (DISENO §4.10.2).
	# Color más verdoso (frío de bóveda, no azul de oficina) y
	# conos más cerrados (47°: luz escasa y dirigida, charcos de
	# luz sobre el suelo mojado).
	for lp in [Vector3(-30, 11, 43), Vector3(0, 11, 43), Vector3(-10.5, 11, 28)]:
		var hspot := SpotLight3D.new()
		hspot.light_color = Color(0.66, 0.80, 0.73)
		hspot.light_energy = 3.1 if lp.z > 40.0 else 2.0
		hspot.spot_range = 26.0
		hspot.spot_angle = 47.0
		hspot.position = lp
		hspot.rotation_degrees = Vector3(-90, 0, 0)
		level.add_child(hspot)
		_visual_box(level, Vector3(4, 0.2, 4), Vector3(lp.x, 11.8, lp.z), panel_mat)

	# --- Cáscara: Zona I · LA CISTERNA (Etapa 1) ----------------------
	# Geometría construida con Cyclops 1.0.2 y convertida a malla
	# estándar (tools/build_zone_i.gd + tools/convert_zone_i.gd).
	var zone_i_ps: PackedScene = load("res://scenes/levels/zone_i.tscn")
	var zone_i := zone_i_ps.instantiate()
	zone_i.name = "ZoneI"
	level.add_child(zone_i)

	# Mínimo M5 del estudio de cobertura (2026-12-20): el frente
	# sur del núcleo solo tenía vanos abiertos. El vano E<->I
	# gana su ventana saltable (barrera baja en el vano x=20 del
	# muro sur; el Banco paga su salto o rodea por el corredor):
	# la Cisterna suma su segundo cortador y el frente deja de
	# ser un arco libre. Sin enlace de navegación, como las
	# ventanas C<->L y E<->K: la malla la lee como obstáculo.
	level.add_child(_build_vault_window("VaultWindowSouthI", "ventana_sur_i", Vector3(20, 0, 16.5)))

	# Mínimo M5: LA SEGUNDA COMPUERTA del diseño (DISENO §4.4:
	# «Canal de I · mamparo de la espina de L»). La del canal
	# sellaba el paso K<->I mientras K no existía y la sesión de
	# la Zona K la retiró al abrir el paso; vuelve ahora como lo
	# que el diseño manda: una compuerta pesada FUNCIONAL en el
	# vano x en [38, 42] del muro norte de I — el jugador la
	# cruza libre y el Banco tarda 6,0 s en forzarla, como la de
	# la espina de L. Su dintel propio queda embebido en el
	# dintel de la zona (DintelNorteK), como el panel abierto
	# queda embebido en el muro este del paso.
	var compuerta_i := _build_chase_door("CompuertaCanalI", "compuerta_canal_i", Vector3(40, 0, 16.5))
	compuerta_i.set("bank_force_delay", 6.0)
	level.add_child(compuerta_i)

	# Escondites de I (DISENO §4.2): armario del cuarto de bombas
	# (+12, 19) y zona oscura bajo la pasarela (+30, 36).
	level.add_child(_build_hiding_spot("HideLockerPumpRoom", "armario_bombas_i", "locker", Vector3(12, 0, 19)))
	level.add_child(_build_hiding_spot("HideDarkCatwalk", "zona_oscura_pasarela_i", "dark_zone", Vector3(30, 0, 36)))
	# Mínimo M2 del estudio de cobertura (2026-12-20): el vaso
	# este de la Cisterna no tenía ningún refugio (I iba a 1 cada
	# 724 m2). Armario de mantenimiento contra el muro este.
	level.add_child(_build_hiding_spot("HideLockerTankEast", "armario_vaso_este_i", "locker", Vector3(50, 0, 24)))

	# Luces de la cisterna (DISENO §4.10): prácticos fríos sobre el
	# vaso; el del este cuelga libre (la viga solo cubre z en [30,33]).
	for lp in [Vector3(28, 11, 31.5), Vector3(42, 11, 42)]:
		var ispot := SpotLight3D.new()
		ispot.light_color = Color(0.75, 0.85, 1.0)
		ispot.light_energy = ILUM_SPOT_ZONA
		ispot.spot_range = 26.0
		ispot.spot_angle = 55.0
		ispot.position = lp
		ispot.rotation_degrees = Vector3(-90, 0, 0)
		level.add_child(ispot)
		_visual_box(level, Vector3(4, 0.2, 4), Vector3(lp.x, 11.8, lp.z), panel_mat)

	# --- Cáscara: Zona J · EL ARCHIVO DE LA DEUDA (Etapa 1) ---------
	# Geometría construida con Cyclops 1.0.2 y convertida a malla
	# estándar (tools/build_zone_j.gd + tools/convert_zone_j.gd).
	var zone_j_ps: PackedScene = load("res://scenes/levels/zone_j.tscn")
	var zone_j := zone_j_ps.instantiate()
	zone_j.name = "ZoneJ"
	level.add_child(zone_j)

	# Puerta sellable F<->J (DISENO §4.4/§6.5): corredera en el vano
	# central del muro norte; nace abierta como las de persecución,
	# pero el Banco tarda 4,0 s en forzarla (el valor de la clase
	# sellable, no los 3,0 s de la clase de persecución).
	var sealable_fj := _build_chase_door("SealableDoorFJ", "puerta_sellable_f_j", Vector3(0, 0, -28.5))
	sealable_fj.set("bank_force_delay", 4.0)
	level.add_child(sealable_fj)

	# Rótulo BITCOIN de la puerta de bóveda del despacho (DISENO
	# §4.8: la puerta rotulada de su imagen oficial), sobre el panel
	# macizo que construye la zona.
	var vault_label := Label3D.new()
	vault_label.name = "VaultDoorLabel"
	vault_label.text = "BITCOIN"
	vault_label.font_size = 96
	vault_label.modulate = Color(1.0, 0.5, 0.08)
	vault_label.position = Vector3(0, 1.8, -41.7)
	vault_label.scale = Vector3(0.003, 0.003, 0.003)
	level.add_child(vault_label)

	# El Scout 3 que patrullaba el Archivo (DISENO §4.6) se
	# retira con el resto de drones del bloque (decisión de
	# Sr. Stone, 2026-12-20): el Archivo queda vigilado por
	# las cámaras de cáscara y la patrulla del Banco.

	# Rack R2 (DISENO §4.3): bloque físico en el callejón central
	# del Archivo, adosado a la cara sur de la fila 2 (el diseño lo
	# pone en (0, -38), el eje del callejón; el bloque queda a ras
	# en (0, -37.8) para no interpenetrar la fila). La mecánica
	# derribable entra con el sistema de racks (reescritura T3 de
	# la guía); por ahora es el mueble del archivo cortando su
	# callejón, con el mismo lenguaje visual que R4.
	var rack_r2 := StaticBody3D.new()
	rack_r2.collision_layer = 1  # mundo_estatico
	rack_r2.collision_mask = 0
	rack_r2.name = "RackR2"
	level.add_child(rack_r2)
	_box(rack_r2, Vector3(3.1, 2.6, 1.2), Vector3(0, 1.3, -37.8), rack_mat)
	_visual_box(level, Vector3(0.9, 0.08, 0.05), Vector3(0, 2.0, -37.15), strip_mat)
	_visual_box(level, Vector3(0.9, 0.08, 0.05), Vector3(0, 1.4, -37.15), strip_mat)

	# Escondites de J (DISENO §4.2): los dos armarios del archivo,
	# en los huecos de la fila norte, y la zona oscura del callejón
	# sin luz.
	level.add_child(_build_hiding_spot("HideLockerArchiveWest", "armario_archivo_oeste_j", "locker", Vector3(-34, 0, -44)))
	level.add_child(_build_hiding_spot("HideLockerArchiveEast", "armario_archivo_este_j", "locker", Vector3(34, 0, -44)))
	level.add_child(_build_hiding_spot("HideDarkArchive", "zona_oscura_archivo_j", "dark_zone", Vector3(-14, 0, -41)))
	# Mínimo M1 del estudio de cobertura (2026-12-20): el Nodo J
	# (movido al callejón sur, ver NodeJ arriba) gana su zona
	# oscura en el mismo callejón, a 8 m del nodo (<= 12 m); el
	# armario este del archivo queda además a 6,5 m tras la fila 3.
	level.add_child(_build_hiding_spot("HideDarkSouthAlley", "zona_oscura_callejon_sur_j", "dark_zone", Vector3(20, 0, -41.5)))

	# Luces del Archivo (DISENO §4.10): haces fríos entre
	# estanterías y la lámpara de la sala del Ledger.
	for lp in [Vector3(-24, 11, -36.5), Vector3(24, 11, -36.5), Vector3(0, 11, -41.5)]:
		var jspot := SpotLight3D.new()
		jspot.light_color = Color(0.75, 0.85, 1.0)
		jspot.light_energy = ILUM_SPOT_ZONA
		jspot.spot_range = 26.0
		jspot.spot_angle = 55.0
		jspot.position = lp
		jspot.rotation_degrees = Vector3(-90, 0, 0)
		level.add_child(jspot)
		_visual_box(level, Vector3(4, 0.2, 4), Vector3(lp.x, 11.8, lp.z), panel_mat)

	# --- Cáscara: Zona K · LA TESORERÍA Y LA ESCLUSA (Etapa 1) -----
	# Geometría construida con Cyclops 1.0.2 y convertida a malla
	# estándar (tools/build_zone_k.gd + tools/convert_zone_k.gd).
	var zone_k_ps: PackedScene = load("res://scenes/levels/zone_k.tscn")
	var zone_k := zone_k_ps.instantiate()
	zone_k.name = "ZoneK"
	level.add_child(zone_k)

	# Ventana saltable E<->K (DISENO §4.4): barrera baja en el vano
	# z=-8 del muro este, girada 90° para correr a lo largo de Z;
	# su cruce va en X (cross_axis), con la caída dentro de la
	# esclusa por el hueco oeste de su tabique norte.
	var win_ek := _build_vault_window("VaultWindowEastK", "ventana_este_k", Vector3(28.5, 0, -8))
	win_ek.rotation_degrees = Vector3(0, 90, 0)
	win_ek.set("cross_axis", "x")
	level.add_child(win_ek)

	# Puerta sellable E<->K (DISENO §4.4): corredera en el vano
	# z=+12 del muro este, girada 90°; nace abierta y el Banco
	# tarda 4,0 s en forzarla (clase sellable).
	var sealable_ek := _build_chase_door("SealableDoorEK", "puerta_sellable_e_k", Vector3(28.5, 0, 12))
	sealable_ek.rotation_degrees = Vector3(0, 90, 0)
	sealable_ek.set("bank_force_delay", 4.0)
	level.add_child(sealable_ek)

	# Marco del portal en su cara de la esclusa: la puerta del
	# este, vista desde K — dos jambas y el dintel sobre el muro
	# (visual: el muro ya es macizo detrás).
	_visual_box(level, Vector3(0.5, 5.2, 0.6), Vector3(29.3, 2.6, -1.9), pillar)
	_visual_box(level, Vector3(0.5, 5.2, 0.6), Vector3(29.3, 2.6, 1.9), pillar)
	_visual_box(level, Vector3(0.5, 0.7, 4.4), Vector3(29.3, 5.2, 0), concrete)

	# Punto de extracción (DISENO §4.9): la puerta de la esclusa
	# en el muro exterior este (+50, 0), construida con el mismo
	# lenguaje que el portal — marco, panel macizo, luz y zona.
	# Su ACTIVACIÓN (solo con el código reconstruido) y la fase
	# de presión son lógica de la fase final del bloque (Etapa
	# 2); el punto, su puerta y su zona existen desde esta etapa
	# y la esclusa se puede visitar antes, patrullada.
	var extraction := Node3D.new()
	extraction.name = "ExtractionPoint"
	extraction.position = Vector3(51.5, 0, 0)
	extraction.rotation_degrees = Vector3(0, -90, 0)
	level.add_child(extraction)
	var ebody := StaticBody3D.new()
	ebody.collision_layer = 1  # Tarea 5: mundo_estatico
	ebody.collision_mask = 0
	extraction.add_child(ebody)
	_box(ebody, Vector3(0.7, 5.2, 0.6), Vector3(-1.9, 2.6, 0), pillar)
	_box(ebody, Vector3(0.7, 5.2, 0.6), Vector3(1.9, 2.6, 0), pillar)
	_box(ebody, Vector3(4.5, 0.7, 0.6), Vector3(0, 5.2, 0), concrete)
	var edoor_body := StaticBody3D.new()
	edoor_body.collision_layer = 1  # Tarea 5: mundo_estatico
	edoor_body.collision_mask = 0
	edoor_body.name = "ExtractionDoorBody"
	extraction.add_child(edoor_body)
	var edshape := CollisionShape3D.new()
	edshape.name = "ExtractionDoorShape"
	var edbox := BoxShape3D.new()
	edbox.size = Vector3(3.1, 4.8, 0.35)
	edshape.shape = edbox
	edshape.position = Vector3(0, 2.4, 0)
	edoor_body.add_child(edshape)
	var epanel := _visual_box(extraction, Vector3(3.1, 4.8, 0.3), Vector3(0, 2.4, 0),
		_mat(Color(0.1, 0.1, 0.12), Color(0, 0, 0), 0.0, 0.5))
	epanel.name = "ExtractionPanel"
	var eglow := _visual_box(extraction, Vector3(3.0, 4.6, 0.1), Vector3(0, 2.3, -0.25),
		_mat(Color(0.2, 0.08, 0.0), Color(1.0, 0.5, 0.08), 2.5))
	eglow.name = "ExtractionGlow"
	eglow.visible = false
	var elight := OmniLight3D.new()
	elight.name = "ExtractionLight"
	elight.light_color = Color(0.75, 0.85, 1.0)
	elight.light_energy = 1.2
	elight.omni_range = 9.0
	elight.position = Vector3(0, 3.4, 1.8)
	extraction.add_child(elight)
	var ezone := Area3D.new()
	ezone.name = "ExtractionZone"
	var ezshape := CollisionShape3D.new()
	var ezbox := BoxShape3D.new()
	ezbox.size = Vector3(3.4, 3.0, 2.4)
	ezshape.shape = ezbox
	ezshape.position = Vector3(0, 1.5, 0.4)
	ezone.add_child(ezshape)
	extraction.add_child(ezone)
	var elabel := Label3D.new()
	elabel.name = "ExtractionLabel"
	elabel.text = "EXTRACCIÓN"
	elabel.font_size = 96
	elabel.modulate = Color(1.0, 0.5, 0.08)
	elabel.position = Vector3(0, 5.9, 0.35)
	elabel.scale = Vector3(0.003, 0.003, 0.003)
	extraction.add_child(elabel)

	# El Guardian de la esclusa (DISENO §4.6) se retira del
	# bloque (decisión de Sr. Stone, 2026-12-20): qué vigila
	# la Tesorería sin él es el punto abierto (a) de la
	# decisión — se resuelve con el arsenal propio del
	# Banquero, no con el sistema de otro killer.

	# Rack R3 (DISENO §4.3): bloque físico en el pasillo principal
	# de la tesorería (+40, -12), con el mismo lenguaje que R2 y
	# R4. La mecánica derribable entra con el sistema de racks.
	var rack_r3 := StaticBody3D.new()
	rack_r3.collision_layer = 1  # mundo_estatico
	rack_r3.collision_mask = 0
	rack_r3.name = "RackR3"
	level.add_child(rack_r3)
	_box(rack_r3, Vector3(1.2, 2.6, 3.1), Vector3(40, 1.3, -12), rack_mat)
	_visual_box(level, Vector3(0.05, 0.08, 0.9), Vector3(39.35, 2.0, -12), strip_mat)
	_visual_box(level, Vector3(0.05, 0.08, 0.9), Vector3(39.35, 1.4, -12), strip_mat)

	# Mínimo M8 del estudio de cobertura (2026-12-20): cobertura
	# media en PAREJA ESPEJO frente a la Esclusa. El vano de la
	# extracción era un pasillo liso de 23 m sin nada entre el
	# jugador y cualquier línea larga; dos consolas de
	# verificación de 1,2 m (la altura estándar de la cobertura
	# media: cubre al jugador agachado y deja ver por encima) se
	# miran a 6,2 m de paso libre — el flujo de la esclusa no se
	# estrecha (M9) y ninguna es un fortín: su pareja de enfrente
	# la contesta.
	var cover_k := StaticBody3D.new()
	cover_k.collision_layer = 1  # mundo_estatico
	cover_k.collision_mask = 0
	cover_k.name = "CoberturaEsclusaK"
	level.add_child(cover_k)
	_box(cover_k, Vector3(2.4, 1.2, 0.8), Vector3(45, 0.6, -3.5), rack_mat)
	_box(cover_k, Vector3(2.4, 1.2, 0.8), Vector3(45, 0.6, 3.5), rack_mat)
	_visual_box(level, Vector3(2.4, 0.08, 0.05), Vector3(45, 1.05, -3.12), strip_mat)
	_visual_box(level, Vector3(2.4, 0.08, 0.05), Vector3(45, 1.05, 3.12), strip_mat)

	# Escondites de K (DISENO §4.2): el armario de la tesorería
	# (+48, -24) y la mesa-consola de la esclusa (+36, +4) — el
	# rincón que la cámara K-2 no ve, cuando exista.
	level.add_child(_build_hiding_spot("HideLockerTreasury", "armario_tesoreria_k", "locker", Vector3(48, 0, -24)))
	level.add_child(_build_hiding_spot("HideDeskAirlock", "consola_esclusa_k", "desk", Vector3(36, 0, 4)))

	# Luces de K (DISENO §4.10): la luz fría de tesorería, la más
	# «oficina» del piso — un práctico por sala, colgando de la
	# viga de la banda.
	for lp in [Vector3(40.5, 11, -20), Vector3(40.5, 11, 0), Vector3(40.5, 11, 12)]:
		var kspot := SpotLight3D.new()
		kspot.light_color = Color(0.75, 0.85, 1.0)
		kspot.light_energy = ILUM_SPOT_ZONA
		kspot.spot_range = 26.0
		kspot.spot_angle = 55.0
		kspot.position = lp
		kspot.rotation_degrees = Vector3(-90, 0, 0)
		level.add_child(kspot)
		_visual_box(level, Vector3(4, 0.2, 4), Vector3(lp.x, 11.8, lp.z), panel_mat)

	# --- Cáscara: Zona L · EL ANILLO DE MANTENIMIENTO (Etapa 1) ---
	# LA ÚLTIMA ZONA: con L la cáscara queda cerrada y el mapa
	# del Bloque 001 completo. Geometría construida con Cyclops
	# 1.0.2 y convertida a malla estándar (tools/build_zone_l.gd
	# + tools/convert_zone_l.gd). Es la ruta ciega del diseño:
	# CERO cámaras a propósito.
	var zone_l_ps: PackedScene = load("res://scenes/levels/zone_l.tscn")
	var zone_l := zone_l_ps.instantiate()
	zone_l.name = "ZoneL"
	level.add_child(zone_l)

	# Ventana saltable C<->L (DISENO §4.4): barrera baja en el
	# vano z=0 del muro oeste, girada 90° para correr a lo largo
	# de Z; su cruce va en X (cross_axis), espejo de la E<->K,
	# con la caída dentro de la espina de conductos.
	var win_cl := _build_vault_window("VaultWindowWestL", "ventana_oeste_l", Vector3(-28.5, 0, 0))
	win_cl.rotation_degrees = Vector3(0, 90, 0)
	win_cl.set("cross_axis", "x")
	level.add_child(win_cl)

	# Puerta sellable C<->L (DISENO §4.4): corredera en el vano
	# z=+8 del muro oeste, girada 90°; nace abierta y el Banco
	# tarda 4,0 s en forzarla (clase sellable).
	var sealable_cl := _build_chase_door("SealableDoorCL", "puerta_sellable_c_l", Vector3(-28.5, 0, 8))
	sealable_cl.rotation_degrees = Vector3(0, 90, 0)
	sealable_cl.set("bank_force_delay", 4.0)
	level.add_child(sealable_cl)

	# LA COMPUERTA de la espina (DISENO §4.4): el mamparo del
	# tabique sur de L (espina <-> sala de bombas), en su vano
	# x en [-42, -38] a z=9 (el tabique va 1 m al sur del
	# espejo de K: la sellable C<->L de z=+8 desemboca en la
	# espina, no contra el tabique — desviación registrada en
	# tools/build_zone_l.gd); corre a lo largo de X, sin giro.
	# Es el cortador pesado del anillo: el Banco tarda 6,0 s en
	# forzarla y su golpe se oye a 22 m (el perfil de sonido de
	# la puerta de persecución es el de la casa).
	var compuerta := _build_chase_door("CompuertaEspinaL", "compuerta_espina_l", Vector3(-40, 0, 9))
	compuerta.set("bank_force_delay", 6.0)
	level.add_child(compuerta)

	# Marcos de las dos bocas de conducto (§4.2) en su cara del
	# anillo: jambas y dintel visuales que las leen como lo que
	# son — aberturas bajas con nombre, no agujeros. La de la
	# sala de bombas (a C) en el muro oeste del núcleo; la del
	# cuarto técnico (a J) en el muro sur del Archivo.
	var mouth_mat := _mat(Color(0.1, 0.1, 0.12), Color(0, 0, 0), 0.0, 0.5)
	_visual_box(level, Vector3(0.2, 1.2, 0.3), Vector3(-29.1, 0.6, 12.15), mouth_mat)
	_visual_box(level, Vector3(0.2, 1.2, 0.3), Vector3(-29.1, 0.6, 13.85), mouth_mat)
	_visual_box(level, Vector3(0.2, 0.2, 2.0), Vector3(-29.1, 1.2, 13), mouth_mat)
	_visual_box(level, Vector3(0.3, 1.2, 0.2), Vector3(-34.85, 0.6, -27.9), mouth_mat)
	_visual_box(level, Vector3(0.3, 1.2, 0.2), Vector3(-33.15, 0.6, -27.9), mouth_mat)
	_visual_box(level, Vector3(2.0, 0.2, 0.2), Vector3(-34, 1.2, -27.9), mouth_mat)

	# Escondites de L (DISENO §4.2): el armario del cuarto
	# técnico (-48, -24) y la zona oscura de la espina — el
	# diseño la pone en (-40, -8), exactamente sobre el eje de
	# la puerta del tabique norte; queda en (-40, -5), sobre el
	# mismo eje y ya dentro de la espina (desviación registrada
	# en tools/build_zone_l.gd).
	level.add_child(_build_hiding_spot("HideLockerTechRoom", "armario_cuarto_tecnico_l", "locker", Vector3(-48, 0, -24)))
	level.add_child(_build_hiding_spot("HideDarkSpine", "zona_oscura_espina_l", "dark_zone", Vector3(-40, 0, -5)))

	# Luces de L (DISENO §4.10): penumbra de servicio — luces
	# tenues (ILUM_SPOT_ZONA_L, por debajo de las zonas hermanas) y
	# parpadeantes en la espina; el parpadeo es Etapa 5. Un
	# práctico por pieza, colgando de la viga de la banda.
	for lp in [Vector3(-40.5, 11, -20), Vector3(-40.5, 11, 0), Vector3(-40.5, 11, 12)]:
		var lspot := SpotLight3D.new()
		lspot.light_color = Color(0.75, 0.85, 1.0)
		lspot.light_energy = ILUM_SPOT_ZONA_L
		lspot.spot_range = 26.0
		lspot.spot_angle = 55.0
		lspot.position = lp
		lspot.rotation_degrees = Vector3(-90, 0, 0)
		level.add_child(lspot)
		_visual_box(level, Vector3(4, 0.2, 4), Vector3(lp.x, 11.8, lp.z), panel_mat)

	# Vestido completo de la Zona H (Etapa 5, la entrada: techo,
	# tuberías, utilería con función, el telón de MISS BUNNY y
	# atmósfera — ver _dress_zone_h). Se aplica con el nivel entero
	# ya construido, como en la calibración aprobada; la geometría
	# jugable de la zona no se toca.
	_dress_zone_h(level)

	# Vestido completo de la Zona A (Etapa 5: techo, agua, drenaje,
	# señalética y atmósfera — ver _dress_zone_a). Solo visual, pegado
	# a muros y techo: la ruta del corredor no se toca.
	_dress_zone_a(level)

	# Vestido completo de la Zona B (Etapa 5: techo, refrigeración,
	# bandeja de los racks, suelo técnico, señalética y atmósfera —
	# ver _dress_zone_b). Solo visual, pegado a muros y techo: las
	# rutas entre racks y la navegación de la sala no se tocan.
	_dress_zone_b(level)

	# Vestido completo de la Zona C (Etapa 5: techo, red de servicio
	# del taller, conducto de ventilación, placa de trabajo,
	# señalética y atmósfera — ver _dress_zone_c). Solo visual,
	# pegado a muros y techo: las rutas de loop y la zona oscura
	# del pasillo no se tocan.
	_dress_zone_c(level)

	# Vestido completo de la Zona D (Etapa 5: techo, troncales de
	# red, paneles de parcheo, bandeja de los racks, suelo técnico,
	# señalética y atmósfera — ver _dress_zone_d). Solo visual,
	# pegado a muros y techo: las rutas entre racks y la navegación
	# de la sala no se tocan.
	_dress_zone_d(level)

	# Vestido completo de la Zona E (Etapa 5: techo, red de servicio
	# del procesador, conducto de ventilación, placa de trabajo,
	# señalética y atmósfera — ver _dress_zone_e). Solo visual,
	# pegado a muros y techo: las rutas de loop y la zona oscura
	# del pasillo no se tocan.
	_dress_zone_e(level)

	# Vestido completo de la Zona F (Etapa 5: techo, red de servicio
	# del núcleo en dos tramos que dejan libre la puerta F<->J,
	# consolas del núcleo, bandeja del NodeF, placa de la terminal,
	# señalética y atmósfera — ver _dress_zone_f). Solo visual,
	# pegado a muros y techo: la cámara norte y su loop no se tocan.
	_dress_zone_f(level)

	# Vestido completo de la Zona G (Etapa 5: techo, columnas y
	# columnata revestidas, red de servicio y directorio del muro
	# sur, suelo con retícula y medallón, cenefas, señalética y
	# atmósfera — ver _dress_zone_g). Solo visual, pegado a muros,
	# columnas y techo: el paso norte-sur y este-oeste del hall,
	# los vanos de la columnata, las puertas y las ventanas no
	# se tocan.
	_dress_zone_g(level)

	# Vestido completo de la Zona I (Etapa 5: techo de hormigón
	# del kit AAA en dos losas, pasarela revestida con cubierta
	# de metal del kit, islas de bombas vestidas, redes de
	# servicio de los muros sur y este, panel del cuarto de
	# bombas, suelo con retícula, placas de paso y lámina húmeda,
	# cenefas, señalética y atmósfera — ver _dress_zone_i). Solo
	# visual, pegado a muros, pasarela, islas y techo: las puertas
	# H<->I, la ventana E<->I, la compuerta K<->I, la puerta del
	# cuarto de bombas y la zona oscura bajo la pasarela no se
	# tocan.
	_dress_zone_i(level)

	# Vestido completo de la Zona J (Etapa 5: techo de hormigón
	# del kit AAA en dos losas que dejan la viga del Archivo,
	# filas de estanterías vestidas con tapas del kit y frentes
	# de cajas de archivo, revestimiento bajo de los muros,
	# redes de servicio, paneles del Ledger, marco de la puerta
	# de bóveda del despacho, suelo con retícula y placas de
	# paso del kit, cenefas, señalética y atmósfera — ver
	# _dress_zone_j). Solo visual, pegado a muros, estanterías,
	# despacho y techo: los arcos B<->J y D<->J, la puerta
	# sellable F<->J, los pasos J<->L y J<->K, la boca de
	# conducto, los huecos entre filas, los armarios, las zonas
	# oscuras, el Nodo J y la puerta de bóveda no se tocan.
	_dress_zone_j(level)

	# Vestido completo de la Zona K (Etapa 5: techo de hormigón
	# del kit AAA en dos losas que dejan la viga de la banda,
	# revestimiento bajo con cuerpo exacto de los muros este,
	# sur y oeste y de los dos tabiques, redes de servicio,
	# placa de la tesorería, rack R3 y coberturas de la esclusa
	# vestidos, utilería de suelo con cuerpo, suelo con
	# retícula y placas de paso del kit, cenefas, señalética y
	# atmósfera — ver _dress_zone_k). Pegado a muros, tabiques,
	# rack, coberturas y techo: el arco D<->K, la ventana
	# E<->K, la sellable E<->K, el portal, la extracción, las
	# puertas de los tabiques, los pasos J<->K y K<->I, el
	# armario y la mesa-consola no se tocan. Miss Bunny en la
	# Esclusa queda para su propia partida posterior.
	_dress_zone_k(level)

	# HUD (nombres fijos: los lee level_01.gd)
	var canvas := CanvasLayer.new()
	canvas.name = "HUD"
	level.add_child(canvas)
	var white := Color(0.85, 0.9, 1.0)
	_hud_label(canvas, "ObjectiveLabel", "", Vector2(16, 10), 18, white)
	_hud_label(canvas, "StatusLabel", "", Vector2(16, 36), 18, white)
	_hud_label(canvas, "MessageLabel", "", Vector2(16, 66), 20, Color(1.0, 0.7, 0.3))
	_hud_label(canvas, "HackLabel", "", Vector2(16, 560), 22, Color(1.0, 0.6, 0.2))
	_hud_label(canvas, "PromptLabel", "", Vector2(16, 596), 22, white)
	var big := _hud_label(canvas, "BigLabel", "", Vector2(240, 260), 44, Color(1.0, 0.85, 0.6))
	big.visible = false
	return level


func _hud_label(parent: Node, label_name: String, text: String, pos: Vector2, size: int, color: Color) -> Label:
	var l := Label.new()
	l.name = label_name
	l.text = text
	l.position = pos
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	parent.add_child(l)
	return l


func _ready() -> void:
	_save_scene(_build_player(), "res://scenes/player/player.tscn")
	_save_scene(_build_bank(), "res://scenes/enemies/central_bank.tscn")
	_save_scene(_build_level(), "res://scenes/levels/level_01.tscn")
	print("BUILD_OK")
	get_tree().quit()
