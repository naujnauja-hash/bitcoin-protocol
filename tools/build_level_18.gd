extends Node
## Constructor del Bloque 018: genera level_18.tscn (THE
## DECISION CHAMBER) reutilizando la planta de los bloques
## anteriores como camara ceremonial de decisiones y
## anadiendo lo del bloque: el capitulo doble vive en el
## nivel (DecisionChamberSystem), 5 nodos key_chain (Private
## Key Fragment forma final) a 45 s, el quinto nodo NodeK
## al oeste del salon, 3 terminales de gestion "blind"
## (oeste, este y salon), la SILLA del Tecnocrata (mesa
## central) y el control de interrupcion de firma, los
## cuerpos del Tecnocrata y del Presidente (este nace
## oculto: entra tras la caida), THE SENTENCE como secuaz
## de elite pesado, 2 Auditores reutilizados, y la
## PEACEMAKER (pasillo oeste) y la GHOST (pasillo este)
## con sus nodos de arma. Densidad de drones:
## 3 Scout + 2 Hunter. Se ejecuta con:
## godot --headless tools/builder18.tscn

const MAT_CONCRETE := Color(0.16, 0.16, 0.18)
const MAT_FLOOR := Color(0.10, 0.10, 0.12)
const MAT_PILLAR := Color(0.13, 0.13, 0.15)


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


# --- Escena del jugador -------------------------------------------------------

func _build_player() -> Node3D:
	# Jugador del PROTOTIPO de tercera persona (2026-12-17): CameraRig
	# con SpringArm3D sobre el hombro y maniquí visible del infiltrado
	# animado por infiltrator_visual.gd. Esta estructura vive aquí, en
	# el constructor, para que regenerar las escenas nunca la pierda.
	var root := CharacterBody3D.new()
	root.name = "Player"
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


# --- Dron Scout ------------------------------------------------------------------

func _build_drone(drone_name: String, pos: Vector3, markers: Array) -> Node3D:
	var root := CharacterBody3D.new()
	root.collision_layer = 8  # Tarea 6: drones (capa 4)
	root.collision_mask = 3  # Tarea 6: mundo_estatico(1)+jugador(2)
	root.motion_mode = CharacterBody3D.MOTION_MODE_FLOATING
	root.name = drone_name
	root.set_script(load("res://scripts/drones/scout_drone.gd"))
	root.position = pos
	var drone_cs := CollisionShape3D.new()
	var drone_sphere := SphereShape3D.new()
	drone_sphere.radius = 0.45  # Tarea 6: esfera del cuerpo del dron
	drone_cs.shape = drone_sphere
	root.add_child(drone_cs)
	var body_mat := _mat(Color(0.05, 0.05, 0.07), Color(0, 0, 0), 0.0, 0.7)
	var body := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.42
	sm.height = 0.55
	sm.material = body_mat
	body.mesh = sm
	root.add_child(body)
	var eye := MeshInstance3D.new()
	eye.name = "Eye"
	var em := SphereMesh.new()
	em.radius = 0.11
	em.height = 0.22
	em.material = _mat(Color(0.2, 0.0, 0.0), Color(1.0, 0.08, 0.08), 4.0)
	eye.mesh = em
	eye.position = Vector3(0, 0.02, -0.36)
	root.add_child(eye)
	for rx in [-0.5, 0.5]:
		_visual_box(root, Vector3(0.28, 0.05, 0.28), Vector3(rx, 0.22, 0), body_mat)
	var light := OmniLight3D.new()
	light.name = "EyeLight"
	light.light_color = Color(1.0, 0.15, 0.1)
	light.light_energy = 0.8
	light.omni_range = 5.0
	root.add_child(light)
	root.set("patrol_points", markers)
	return root


# --- Escena del Banco Central ---------------------------------------------------

func _build_bank() -> Node3D:
	var root := CharacterBody3D.new()
	root.name = "CentralBank"
	root.add_to_group("central_bank", true)
	root.set_script(load("res://scripts/ai/central_bank.gd"))
	var cs := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.4
	cap.height = 2.3
	cs.shape = cap
	cs.position = Vector3(0, 1.15, 0)  # origen del cuerpo a ras de suelo (nav)
	root.add_child(cs)
	var mi := MeshInstance3D.new()
	var cm := CapsuleMesh.new()
	cm.radius = 0.4
	cm.height = 2.3
	cm.material = _mat(Color(0.03, 0.03, 0.045), Color(0, 0, 0), 0.0, 0.6)
	mi.mesh = cm
	mi.position = Vector3(0, 1.15, 0)
	root.add_child(mi)
	var eye := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.09
	sm.height = 0.18
	sm.material = _mat(Color(0.2, 0.0, 0.0), Color(1.0, 0.08, 0.08), 4.0)
	eye.mesh = sm
	eye.position = Vector3(0, 1.85, -0.37)
	root.add_child(eye)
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


# --- Dron Hunter (Bloque 004): dormido en su bahia hasta activarse -------------

func _build_hunter(hunter_name: String, pos: Vector3, markers: Array) -> Node3D:
	var root := CharacterBody3D.new()
	root.collision_layer = 8  # Tarea 6: drones (capa 4)
	root.collision_mask = 3  # Tarea 6: mundo_estatico(1)+jugador(2)
	root.motion_mode = CharacterBody3D.MOTION_MODE_FLOATING
	root.name = hunter_name
	root.set_script(load("res://scripts/drones/hunter_drone.gd"))
	root.position = pos
	var drone_cs := CollisionShape3D.new()
	var drone_sphere := SphereShape3D.new()
	drone_sphere.radius = 0.45  # Tarea 6: esfera del cuerpo del dron
	drone_cs.shape = drone_sphere
	root.add_child(drone_cs)
	root.set("patrol_points", markers)
	root.set("patrol_speed", 3.0)
	root.set("chase_speed", 4.8)
	root.set("view_distance", 13.0)
	root.set("hover_height", 2.0)
	var body_mat := _mat(Color(0.07, 0.04, 0.10), Color(0, 0, 0), 0.0, 0.7)
	var body := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.34
	sm.height = 0.46
	sm.material = body_mat
	body.mesh = sm
	body.scale = Vector3(1.0, 1.0, 1.35)  # cuerpo alargado: entra en espacios pequenos
	root.add_child(body)
	var eye := MeshInstance3D.new()
	eye.name = "Eye"
	var em := SphereMesh.new()
	em.radius = 0.10
	em.height = 0.20
	em.material = _mat(Color(0.1, 0.02, 0.14), Color(0.45, 0.1, 0.7), 3.0)
	eye.mesh = em
	eye.position = Vector3(0, 0.02, -0.42)
	root.add_child(eye)
	for rx in [-0.4, 0.4]:
		_visual_box(root, Vector3(0.22, 0.05, 0.22), Vector3(rx, 0.18, 0), body_mat)
	var light := OmniLight3D.new()
	light.name = "EyeLight"
	light.light_color = Color(0.6, 0.2, 0.9)
	light.light_energy = 0.9
	light.omni_range = 5.0
	root.add_child(light)
	var tag := Label3D.new()
	tag.text = "HUNTER"
	tag.font_size = 56
	tag.modulate = Color(0.75, 0.5, 1.0)
	tag.position = Vector3(0, 0.65, 0)
	tag.scale = Vector3(0.004, 0.004, 0.004)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


# --- Controles de la camara, jefes y secuaces (Bloque 018) ---

func _build_decision_control(ctl_name: String, ctl_id: String, kind: String, label: String, pos: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = ctl_name
	root.add_to_group("decision_controls", true)
	root.set_script(load("res://scripts/items/decision_control.gd"))
	root.position = pos
	root.set("control_id", ctl_id)
	root.set("control_kind", kind)
	root.set("display_name", label)
	var metal := _mat(Color(0.09, 0.1, 0.12), Color(0, 0, 0), 0.0, 0.6)
	_visual_box(root, Vector3(0.9, 1.1, 0.4), Vector3(0, 0.55, 0), metal)
	var glow_col := Color(0.45, 0.85, 0.9) if kind == "blind" else (Color(1.0, 0.5, 0.1) if kind == "chair" else Color(0.9, 0.35, 0.3))
	_visual_box(root, Vector3(0.5, 0.18, 0.06), Vector3(0, 1.0, -0.22),
		_mat(Color(0.05, 0.08, 0.08), glow_col, 1.8))
	var tag := Label3D.new()
	tag.text = label
	tag.font_size = 44
	tag.modulate = Color(0.65, 0.95, 1.0)
	tag.position = Vector3(0, 1.6, 0)
	tag.scale = Vector3(0.004, 0.004, 0.004)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


func _build_technocrat(pos: Vector3, patrol: Array) -> Node3D:
	var root := CharacterBody3D.new()
	root.collision_layer = 4  # Tarea 6: enemigos_cuerpo (capa 3)
	root.collision_mask = 3  # Tarea 6: mundo_estatico(1)+jugador(2)
	root.floor_snap_length = 0.3  # Tarea 6: mismo cuerpo que el Banco
	root.name = "Technocrat"
	root.set_script(load("res://scripts/ai/technocrat.gd"))
	root.position = pos
	root.set("patrol_points", patrol)
	var boss_cs := CollisionShape3D.new()
	boss_cs.name = "BodyCollision"
	var boss_cap := CapsuleShape3D.new()
	boss_cap.radius = 0.4  # Tarea 6: capsula de jefe (propuesta §2.1)
	boss_cap.height = 2.0
	boss_cs.shape = boss_cap
	boss_cs.position = Vector3(0, 1.0, 0)  # origen del cuerpo a ras de suelo
	root.add_child(boss_cs)
	var boss_nav := NavigationAgent3D.new()
	boss_nav.name = "NavigationAgent3D"
	boss_nav.path_desired_distance = 0.6
	boss_nav.target_desired_distance = 0.8
	boss_nav.max_speed = 6.0
	root.add_child(boss_nav)
	# El anti-Presidente: gris, preciso, sin carisma — traje
	# gris exacto, sin adornos, tableta de operador.
	var grey := _mat(Color(0.16, 0.16, 0.17), Color(0, 0, 0), 0.0, 0.3)
	var body := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.5
	sm.height = 1.6
	sm.material = grey
	body.mesh = sm
	body.position = Vector3(0, 1.1, 0)
	body.scale = Vector3(0.8, 1.0, 0.8)
	root.add_child(body)
	var head := MeshInstance3D.new()
	var hm := SphereMesh.new()
	hm.radius = 0.27
	hm.height = 0.54
	hm.material = grey
	head.mesh = hm
	head.position = Vector3(0, 2.08, 0)
	root.add_child(head)
	_visual_box(root, Vector3(0.4, 0.28, 0.05), Vector3(0, 1.3, -0.42),
		_mat(Color(0.05, 0.08, 0.08), Color(0.5, 0.7, 0.75), 1.2))  # tableta
	var tag := Label3D.new()
	tag.text = "THE TECHNOCRAT"
	tag.font_size = 56
	tag.modulate = Color(0.75, 0.8, 0.85)
	tag.position = Vector3(0, 2.65, 0)
	tag.scale = Vector3(0.004, 0.004, 0.004)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


func _build_president(pos: Vector3, patrol: Array) -> Node3D:
	var root := CharacterBody3D.new()
	root.collision_layer = 4  # Tarea 6: enemigos_cuerpo (capa 3)
	root.collision_mask = 3  # Tarea 6: mundo_estatico(1)+jugador(2)
	root.floor_snap_length = 0.3  # Tarea 6: mismo cuerpo que el Banco
	root.name = "President"
	root.set_script(load("res://scripts/ai/president.gd"))
	root.position = pos
	root.set("patrol_points", patrol)
	var boss_cs := CollisionShape3D.new()
	boss_cs.name = "BodyCollision"
	var boss_cap := CapsuleShape3D.new()
	boss_cap.radius = 0.4  # Tarea 6: capsula de jefe (propuesta §2.1)
	boss_cap.height = 2.0
	boss_cs.shape = boss_cap
	boss_cs.position = Vector3(0, 1.0, 0)  # origen del cuerpo a ras de suelo
	root.add_child(boss_cs)
	var boss_nav := NavigationAgent3D.new()
	boss_nav.name = "NavigationAgent3D"
	boss_nav.path_desired_distance = 0.6
	boss_nav.target_desired_distance = 0.8
	boss_nav.max_speed = 6.0
	root.add_child(boss_nav)
	# Magnate ficticio hecho presidente: personaje inventado,
	# levemente evocador — traje impecable oscuro, corbata
	# larga roja y pelo barrido claro. Sin nombre real.
	var suit := _mat(Color(0.05, 0.05, 0.10), Color(0, 0, 0), 0.0, 0.3)
	var body := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.52
	sm.height = 1.65
	sm.material = suit
	body.mesh = sm
	body.position = Vector3(0, 1.1, 0)
	body.scale = Vector3(0.95, 1.0, 0.9)
	root.add_child(body)
	var head := MeshInstance3D.new()
	var hm := SphereMesh.new()
	hm.radius = 0.28
	hm.height = 0.56
	hm.material = _mat(Color(0.45, 0.30, 0.18), Color(0, 0, 0), 0.0, 0.3)  # bronceado
	head.mesh = hm
	head.position = Vector3(0, 2.1, 0)
	root.add_child(head)
	_visual_box(root, Vector3(0.56, 0.10, 0.56), Vector3(0, 2.38, 0.02),
		_mat(Color(0.55, 0.45, 0.25), Color(0, 0, 0), 0.0, 0.3))  # pelo barrido
	_visual_box(root, Vector3(0.10, 0.62, 0.04), Vector3(0, 1.28, -0.46),
		_mat(Color(0.35, 0.04, 0.05), Color(0, 0, 0), 0.0, 0.3))  # corbata larga
	var tag := Label3D.new()
	tag.text = "THE PRESIDENT"
	tag.font_size = 56
	tag.modulate = Color(1.0, 0.8, 0.4)
	tag.position = Vector3(0, 2.75, 0)
	tag.scale = Vector3(0.004, 0.004, 0.004)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


func _build_sentence(pos: Vector3, patrol: Array) -> Node3D:
	var root := CharacterBody3D.new()
	root.collision_layer = 4  # Tarea 6: enemigos_cuerpo (capa 3)
	root.collision_mask = 3  # Tarea 6: mundo_estatico(1)+jugador(2)
	root.floor_snap_length = 0.3  # Tarea 6: mismo cuerpo que el Banco
	root.name = "Sentence"
	root.set_script(load("res://scripts/ai/sentence.gd"))
	root.position = pos
	root.set("patrol_points", patrol)
	var sen_cs := CollisionShape3D.new()
	sen_cs.name = "BodyCollision"
	var sen_cap := CapsuleShape3D.new()
	sen_cap.radius = 0.4  # Tarea 6: capsula del secuaz (propuesta §2.1)
	sen_cap.height = 2.0
	sen_cs.shape = sen_cap
	sen_cs.position = Vector3(0, 1.0, 0)  # origen del cuerpo a ras de suelo
	root.add_child(sen_cs)
	var sen_nav := NavigationAgent3D.new()
	sen_nav.name = "NavigationAgent3D"
	sen_nav.path_desired_distance = 0.6
	sen_nav.target_desired_distance = 0.8
	sen_nav.max_speed = 6.0
	root.add_child(sen_nav)
	# La guardia pesada del Banco: armadura oscura voluminosa,
	# ojo rojo — se le oye venir.
	var armor := _mat(Color(0.04, 0.04, 0.06), Color(0, 0, 0), 0.0, 0.7)
	var body := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.62
	sm.height = 1.9
	sm.material = armor
	body.mesh = sm
	body.position = Vector3(0, 1.2, 0)
	body.scale = Vector3(1.05, 1.0, 1.0)
	root.add_child(body)
	var eye := MeshInstance3D.new()
	eye.name = "Eye"
	var em := SphereMesh.new()
	em.radius = 0.11
	em.height = 0.22
	em.material = _mat(Color(0.2, 0.0, 0.0), Color(1.0, 0.08, 0.08), 4.0)
	eye.mesh = em
	eye.position = Vector3(0, 1.95, -0.5)
	root.add_child(eye)
	var tag := Label3D.new()
	tag.text = "THE SENTENCE"
	tag.font_size = 56
	tag.modulate = Color(1.0, 0.4, 0.35)
	tag.position = Vector3(0, 2.8, 0)
	tag.scale = Vector3(0.004, 0.004, 0.004)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


func _build_auditor(aud_name: String, pos: Vector3, patrol: Array) -> Node3D:
	var root := CharacterBody3D.new()
	root.collision_layer = 4  # Tarea 6: enemigos_cuerpo (capa 3)
	root.collision_mask = 3  # Tarea 6: mundo_estatico(1)+jugador(2)
	root.floor_snap_length = 0.3  # Tarea 6: mismo cuerpo que el Banco
	root.name = aud_name
	root.add_to_group("auditors", true)
	root.set_script(load("res://scripts/ai/auditor.gd"))
	root.position = pos
	root.set("patrol_points", patrol)
	var aud_cs := CollisionShape3D.new()
	aud_cs.name = "BodyCollision"
	var aud_cap := CapsuleShape3D.new()
	aud_cap.radius = 0.4  # Tarea 6: capsula del secuaz (propuesta §2.1)
	aud_cap.height = 2.0
	aud_cs.shape = aud_cap
	aud_cs.position = Vector3(0, 1.0, 0)  # origen del cuerpo a ras de suelo
	root.add_child(aud_cs)
	var aud_nav := NavigationAgent3D.new()
	aud_nav.name = "NavigationAgent3D"
	aud_nav.path_desired_distance = 0.6
	aud_nav.target_desired_distance = 0.8
	aud_nav.max_speed = 6.0
	root.add_child(aud_nav)
	var suit := _mat(Color(0.06, 0.06, 0.08), Color(0, 0, 0), 0.0, 0.3)
	var body := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.5
	sm.height = 1.6
	sm.material = suit
	body.mesh = sm
	body.position = Vector3(0, 1.1, 0)
	body.scale = Vector3(0.85, 1.0, 0.85)
	root.add_child(body)
	var head := MeshInstance3D.new()
	var hm := SphereMesh.new()
	hm.radius = 0.28
	hm.height = 0.56
	hm.material = suit
	head.mesh = hm
	head.position = Vector3(0, 2.1, 0)
	root.add_child(head)
	var visor := _visual_box(root, Vector3(0.44, 0.10, 0.06), Vector3(0, 2.12, -0.26), _mat(Color(0.10, 0.06, 0.01), Color(1.0, 0.6, 0.1), 2.2))
	visor.name = "Visor"
	_visual_box(root, Vector3(0.3, 0.2, 0.05), Vector3(0, 1.35, -0.42), _mat(Color(0.08, 0.08, 0.1), Color(1.0, 0.45, 0.05), 1.2))
	var tag := Label3D.new()
	tag.text = "AUDITOR"
	tag.font_size = 64
	tag.modulate = Color(1.0, 0.75, 0.35)
	tag.position = Vector3(0, 2.7, 0)
	tag.scale = Vector3(0.005, 0.005, 0.005)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


func _build_ghost_pickup(pos: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = "GhostPickup"
	root.add_to_group("ghost_pickup", true)
	root.set_script(load("res://scripts/items/ghost_pickup.gd"))
	root.position = pos
	var steel := _mat(Color(0.10, 0.11, 0.13), Color(0, 0, 0), 0.0, 0.8)
	_visual_box(root, Vector3(0.55, 0.10, 0.14), Vector3(0, 0.32, 0), steel)  # canon con silenciador
	_visual_box(root, Vector3(0.16, 0.24, 0.13), Vector3(-0.22, 0.2, 0), steel)  # empuñadura
	var tag := Label3D.new()
	tag.text = "GHOST"
	tag.font_size = 56
	tag.modulate = Color(0.6, 0.85, 1.0)
	tag.position = Vector3(0, 0.85, 0)
	tag.scale = Vector3(0.004, 0.004, 0.004)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


func _build_peacemaker_pickup(pos: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = "PeacemakerPickup"
	root.add_to_group("peacemaker_pickup", true)
	root.set_script(load("res://scripts/items/peacemaker_pickup.gd"))
	root.position = pos
	var wood := _mat(Color(0.16, 0.09, 0.04), Color(0, 0, 0), 0.0, 0.3)
	var steel := _mat(Color(0.14, 0.15, 0.17), Color(0, 0, 0), 0.0, 0.8)
	_visual_box(root, Vector3(0.85, 0.09, 0.16), Vector3(0, 0.32, 0), steel)  # canones
	_visual_box(root, Vector3(0.3, 0.12, 0.14), Vector3(-0.42, 0.28, 0), wood)  # culata
	var tag := Label3D.new()
	tag.text = "PEACEMAKER"
	tag.font_size = 56
	tag.modulate = Color(1.0, 0.55, 0.25)
	tag.position = Vector3(0, 0.85, 0)
	tag.scale = Vector3(0.004, 0.004, 0.004)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	root.add_child(tag)
	return root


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
	level.name = "Level18"
	level.set_script(load("res://scripts/levels/level_18.gd"))

	# Ambiente oscuro
	var we := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.015, 0.015, 0.025)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.55, 0.62, 0.78)
	env.ambient_light_energy = 3.2
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.adjustment_enabled = true
	env.adjustment_brightness = 1.15
	env.adjustment_contrast = 1.05
	env.adjustment_saturation = 1.05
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
	var concrete := _mat(MAT_CONCRETE)
	var floorm := _mat(MAT_FLOOR)
	var pillar := _mat(MAT_PILLAR)
	# Suelos
	_box(world, Vector3(56, 1, 44), Vector3(0, -0.5, -6), floorm)
	_box(world, Vector3(8, 1, 16), Vector3(0, -0.5, 24), floorm)
	# Muros perimetrales
	_box(world, Vector3(57, 12, 1), Vector3(0, 6, -28.5), concrete)     # norte
	_box(world, Vector3(1, 12, 44), Vector3(-28.5, 6, -6), concrete)    # oeste
	_box(world, Vector3(1, 12, 44), Vector3(28.5, 6, -6), concrete)     # este
	_box(world, Vector3(24, 12, 1), Vector3(-16, 6, 16.5), concrete)    # sur izq.
	_box(world, Vector3(24, 12, 1), Vector3(16, 6, 16.5), concrete)     # sur der.
	_box(world, Vector3(1, 12, 16), Vector3(-4.5, 6, 24), concrete)     # corredor oeste
	_box(world, Vector3(1, 12, 16), Vector3(4.5, 6, 24), concrete)      # corredor este
	_box(world, Vector3(10, 12, 1), Vector3(0, 6, 32.5), concrete)       # fondo corredor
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
			spot.light_energy = 2.2
			spot.spot_range = 26.0
			spot.spot_angle = 52.0
			spot.position = Vector3(lx, 11, lz)
			spot.rotation_degrees = Vector3(-90, 0, 0)
			level.add_child(spot)
			_visual_box(level, Vector3(4, 0.2, 4), Vector3(lx, 11.8, lz), panel_mat)
	var spot_n := SpotLight3D.new()
	spot_n.light_color = Color(0.75, 0.85, 1.0)
	spot_n.light_energy = 1.8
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
	for p in [Vector3(-20, 0, -24), Vector3(20, 0, -24), Vector3(20, 0, 10), Vector3(-20, 0, 10)]:
		var mk := Marker3D.new()
		mk.position = p
		patrol_parent.add_child(mk)
		markers.append(mk)

	# Jugador (spawn en el corredor de entrada, mirando al salón)
	var player_ps: PackedScene = load("res://scenes/player/player.tscn")
	var player := player_ps.instantiate()
	player.position = Vector3(0, 0.95, 29)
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

	# Nodos Bitcoin: Private Key Fragment en su forma final
	# (key_chain, dominante del bloque, 45 s por nodo) en
	# los 5 nodos; el quinto, NodeK (FRAGMENTO PRIMO), al
	# oeste del salon, junto a NodeH.
	level.add_child(_build_node("NodeB", Vector3(-20, 0, -23.5), "key_chain"))
	level.add_child(_build_node("NodeD", Vector3(20, 0, -23.5), "key_chain"))
	level.add_child(_build_node("NodeF", Vector3(0, 0, -23.5), "key_chain"))
	level.add_child(_build_node("NodeH", Vector3(0, 0, -8), "key_chain"))
	level.add_child(_build_node("NodeK", Vector3(-12, 0, -8), "key_chain"))
	for rx in [-3.2, 3.2, -15.2, -8.8]:
		_box(world, Vector3(1.1, 2.6, 0.9), Vector3(rx, 1.3, -9.5), rack_mat)
		_visual_box(level, Vector3(0.9, 0.08, 0.05), Vector3(rx, 2.0, -9.0), strip_mat)

	# Drones Scout con sus rutas de patrulla (marcadores hijos del nivel)
	var drone_parents := Node3D.new()
	drone_parents.name = "DronePatrolPoints"
	level.add_child(drone_parents)
	var d1_markers: Array[Node3D] = []
	for p in [Vector3(-24, 2.3, -12), Vector3(-8, 2.3, -20), Vector3(-8, 2.3, -4), Vector3(-24, 2.3, -4)]:
		var mk := Marker3D.new()
		mk.position = p
		drone_parents.add_child(mk)
		d1_markers.append(mk)
	var d2_markers: Array[Node3D] = []
	for p in [Vector3(24, 2.3, -4), Vector3(8, 2.3, -4), Vector3(8, 2.3, -20), Vector3(24, 2.3, -12)]:
		var mk2 := Marker3D.new()
		mk2.position = p
		drone_parents.add_child(mk2)
		d2_markers.append(mk2)
	level.add_child(_build_drone("DroneScout1", Vector3(-16, 2.3, -8), d1_markers))
	level.add_child(_build_drone("DroneScout2", Vector3(16, 2.3, -8), d2_markers))
	var d3_markers: Array[Node3D] = []
	for p in [Vector3(0, 2.3, -24), Vector3(12, 2.3, 6), Vector3(0, 2.3, 12), Vector3(-12, 2.3, 6)]:
		var mk3 := Marker3D.new()
		mk3.position = p
		drone_parents.add_child(mk3)
		d3_markers.append(mk3)
	level.add_child(_build_drone("DroneScout3", Vector3(0, 2.3, 4), d3_markers))
	# Protocol Loop (GDD §3I): la columnata (z = -16) tiene 6 vanos entre
	# pilares (centros x = -20, -12, -4, 4, 12, 20). Los dos centrales
	# llevan puerta de persecución corredera; los de x = ±20, ventana
	# saltable (barrera baja); los de x = ±12 quedan abiertos. Cada vano
	# ofrece una posibilidad de persecución distinta.
	level.add_child(_build_chase_door("ChaseDoorWest", "puerta_oeste_z16", Vector3(-4, 0, -16)))
	level.add_child(_build_chase_door("ChaseDoorEast", "puerta_este_z16", Vector3(4, 0, -16)))
	level.add_child(_build_vault_window("VaultWindowWest", "ventana_oeste_z16", Vector3(-20, 0, -16)))
	level.add_child(_build_vault_window("VaultWindowEast", "ventana_este_z16", Vector3(20, 0, -16)))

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
	var loop_body := StaticBody3D.new()
	loop_body.collision_layer = 1  # Tarea 5: mundo_estatico
	loop_body.collision_mask = 0
	loop_body.name = "LoopMachineryG"
	level.add_child(loop_body)
	_box(loop_body, Vector3(7.0, 1.1, 2.6), Vector3(0, 0.55, 3), rack_mat)
	_visual_box(level, Vector3(7.0, 0.08, 0.05), Vector3(0, 0.9, 4.32), strip_mat)
	_visual_box(level, Vector3(7.0, 0.08, 0.05), Vector3(0, 0.9, 1.68), strip_mat)

	# Arsenal (GDD §3J): los 5 componentes de FRANKENSTEIN repartidos
	# por las salas de los nodos y los pasillos, 3 pilas de basura para
	# SCRAP FUEL, el taller en el pasillo oeste (C) y el procesador en
	# el este (E). La PEACEMAKER se coloca abajo (es el hallazgo
	# de este bloque).
	level.add_child(_build_pickup("PickupCoil", "copper_coil", "component", "Bobina de cobre", Vector3(-25, 0, -20)))
	level.add_child(_build_pickup("PickupBoard", "circuit_board", "component", "Placa electrónica", Vector3(25, 0, -20)))
	level.add_child(_build_pickup("PickupFrame", "wooden_frame", "component", "Estructura de madera", Vector3(-25, 0, 13)))
	level.add_child(_build_pickup("PickupCables", "cables", "component", "Cables y conectores", Vector3(25, 0, 13)))
	level.add_child(_build_pickup("PickupParts", "industrial_parts", "component", "Piezas industriales", Vector3(6, 0, -21)))
	level.add_child(_build_pickup("ScrapEntry", "scrap", "scrap", "Basura recuperable", Vector3(2.5, 0, 24), 2))
	level.add_child(_build_pickup("ScrapCentralWest", "scrap", "scrap", "Basura recuperable", Vector3(-8, 0, 5), 2))
	level.add_child(_build_pickup("ScrapCentralEast", "scrap", "scrap", "Basura recuperable", Vector3(8, 0, -11), 2))
	level.add_child(_build_station("WorkshopStation", "taller_oeste_c", "workshop", "TALLER", Vector3(-26, 0, -8)))
	level.add_child(_build_station("ProcessorStation", "procesador_este_e", "processor", "PROCESADOR DE BASURA", Vector3(26, 0, -8)))

	# Hunters ESTANDAR del Acto II (Bloque 005): dos cazadores con
	# rutas que cubren planta oeste/este y el salon completo. Nacen
	# dormidos en la escena y el nivel los activa en _ready (son el
	# estandar del bloque, no una sorpresa final como en el 004).
	var hunter1_markers: Array[Node3D] = []
	for p in [Vector3(-20, 2.0, -23), Vector3(-4, 2.0, -12), Vector3(-20, 2.0, -2), Vector3(-6, 2.0, 10), Vector3(0, 2.0, -23)]:
		var hm1 := Marker3D.new()
		hm1.position = p
		drone_parents.add_child(hm1)
		hunter1_markers.append(hm1)
	level.add_child(_build_hunter("HunterDrone1", Vector3(-16, 2.0, -8), hunter1_markers))
	var hunter2_markers: Array[Node3D] = []
	for p in [Vector3(20, 2.0, -23), Vector3(4, 2.0, -12), Vector3(20, 2.0, -2), Vector3(6, 2.0, 10), Vector3(0, 2.0, -2)]:
		var hm2 := Marker3D.new()
		hm2.position = p
		drone_parents.add_child(hm2)
		hunter2_markers.append(hm2)
	level.add_child(_build_hunter("HunterDrone2", Vector3(16, 2.0, -8), hunter2_markers))

	# THE DECISION CHAMBER (Bloque 018): 3 terminales de
	# gestion "blind" (oeste, este y salon), la SILLA del
	# Tecnocrata junto a su mesa central (0,-14) y el control
	# de interrupcion de firma junto a la mesa del Presidente
	# (NodeH). Los dos jefes en secuencia, THE SENTENCE y
	# 2 Auditores; la PEACEMAKER en el pasillo oeste y la
	# GHOST en el este, con sus nodos de arma.
	level.add_child(_build_decision_control("BlindWestControl", "blind_west", "blind", "TERMINAL OESTE", Vector3(-20, 0, 10)))
	level.add_child(_build_decision_control("BlindEastControl", "blind_east", "blind", "TERMINAL ESTE", Vector3(20, 0, 10)))
	level.add_child(_build_decision_control("BlindHallControl", "blind_hall", "blind", "TERMINAL SALON", Vector3(-12, 0, 13)))
	level.add_child(_build_decision_control("ChairControl", "operator_chair", "chair", "SILLA DEL OPERADOR", Vector3(2.5, 0, -14)))
	level.add_child(_build_decision_control("InterruptControl", "signature_interrupt", "interrupt", "INTERRUMPIR FIRMA", Vector3(12, 0, -8)))
	level.add_child(_build_technocrat(Vector3(-8, 0, -20), [Vector3(-20, 0, -20), Vector3(-6, 0, -12), Vector3(-18, 0, -4), Vector3(-4, 0, -20)]))
	level.add_child(_build_president(Vector3(8, 0, -21.5), [Vector3(8, 0, -21.5), Vector3(16, 0, -12), Vector3(4, 0, -6), Vector3(14, 0, -20)]))
	level.add_child(_build_sentence(Vector3(0, 0, 6), [Vector3(-16, 0, 6), Vector3(16, 0, 6), Vector3(16, 0, -12), Vector3(-16, 0, -12)]))
	level.add_child(_build_auditor("Auditor1", Vector3(-14, 0, -12), [Vector3(-22, 0, -22), Vector3(-6, 0, -18), Vector3(-22, 0, 2), Vector3(-8, 0, 8)]))
	level.add_child(_build_auditor("Auditor2", Vector3(14, 0, -12), [Vector3(22, 0, -22), Vector3(6, 0, -18), Vector3(22, 0, 2), Vector3(8, 0, 8)]))
	level.add_child(_build_peacemaker_pickup(Vector3(-25, 0, -2)))
	var pm_weapon := Node3D.new()
	pm_weapon.name = "PeacemakerWeapon"
	pm_weapon.set_script(load("res://scripts/items/found_weapon.gd"))
	level.add_child(pm_weapon)
	level.add_child(_build_ghost_pickup(Vector3(25, 0, -2)))
	var ghost_weapon := Node3D.new()
	ghost_weapon.name = "GhostWeapon"
	ghost_weapon.set_script(load("res://scripts/items/found_weapon.gd"))
	level.add_child(ghost_weapon)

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

	# Puerta de escape en el extremo este de la camara norte: marco, panel, luz y zona
	var portal := Node3D.new()
	portal.name = "ExitPortal"
	portal.position = Vector3(26.8, 0, -23.25)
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
	_save_scene(_build_level(), "res://scenes/levels/level_18.tscn")
	print("BUILD_OK")
	get_tree().quit()
