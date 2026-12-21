extends Node
## PRUEBA DE LA LOCOMOCIÓN QUATERNIUS DEL JUGADOR — Paso 4,
## paso 1 (conectar la locomoción al jugador; orden de
## Sr. Stone del 2026-12-20). La base (esqueleto + librería)
## la cubre test_quaternius; aquí va la INTEGRACIÓN contra el
## jugador real (scenes/player/player.tscn) sobre suelo plano:
##
##   1. el interruptor de quaternius_visual.gd deja el cuerpo
##      Quaternius visible y el maniquí de primitivas oculto,
##      con el esqueleto base (53 huesos) dentro del jugador;
##   2. la máquina de estados responde al estado REAL del
##      controlador: reposo → Idle, correr sano → Sprint,
##      correr herido (3,6 m/s) → Jog, caminar → Walk,
##      agachado quieto → CrouchIdle, agachado en marcha →
##      CrouchFwd;
##   3. PIES PLANTADOS (la medición que faltó con el maniquí
##      de primitivas, cuyas piernas se hundían hasta −0,37 m
##      al agacharse): en reposo, corriendo (mínimo del ciclo)
##      y agachado, el fondo del pie más bajo no baja del
##      suelo más de 0,05 m. El fondo se mide con la SUELA
##      REAL de la malla — los vértices de la región del pie
##      posados por el esqueleto — y no con el origen de los
##      huesos: al agacharse la puntera rota y el origen del
##      hueso dedo baja aunque la suela no se mueva (con los
##      huesos, la Crouch_Idle «hunde» −0,199 m; con los
##      vértices, −0,001 m: la librería planta bien y no
##      necesita compensación).
##
##      La medición es sobre las poses ASENTADAS (tras 0,3 s
##      en el estado), que es lo que el jugador ve de forma
##      sostenida. Aparte queda el transitorio de la mezcla
##      entre estados: al entrar/salir del agacharse, la
##      interpolación lineal de la máquina hunde la suela
##      hasta ≈ −0,09…−0,17 m durante < 0,2 s (medido con la
##      serie temporal del jugador real); es un artefacto de
##      la transición, no de la pose, y no es el hundimiento
##      permanente (−0,19/−0,37 m) del maniquí de primitivas.
##
##   4. ORIENTACIÓN DEL FRENTE (arreglo del playtest v13,
##      2026-12-20): el .glb trae el frente del maniquí
##      hacia +Z y el nodo «Visual» lo espera hacia −Z;
##      sin la rotación de 180° del conductor el cuerpo
##      corría de espaldas («moonwalk»: dot(frente,
##      velocidad) medido = −0,9999). En Sprint, Walk y
##      CrouchFwd el frente anatómico (puntera−pie de los
##      huesos, en mundo) debe apuntar hacia donde viaja
##      el jugador: dot > 0,7 (tras el arreglo: ≈ +0,99).

const HUESOS_SUELA := ["DEF-foot.L", "DEF-foot.R", "DEF-toe.L", "DEF-toe.R"]
const TOLERANCIA_HUNDIMIENTO := -0.05

var _assert: TestAssert
var _player: CharacterBody3D
var _cuerpo: Node
var _skel: Skeleton3D
# Vértices de la región del pie de la malla del jugador:
# [posición en reposo, [[índice de hueso, peso], ...]]
var _verts_pie: Array = []


func _make_floor() -> void:
	var body := StaticBody3D.new()
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(200.0, 1.0, 200.0)
	shape.shape = box
	body.position = Vector3(0.0, -0.5, 0.0)
	body.add_child(shape)
	add_child(body)


func _step_frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


## Recoge los vértices de la malla del jugador dominados por
## los huesos de pie/dedo (peso >= 0,3), con sus influencias
## traducidas a índices del esqueleto del jugador.
func _preparar_vertices_pie() -> void:
	var mesh_inst := _cuerpo.find_child("Mannequin", true, false) as MeshInstance3D
	var malla := mesh_inst.mesh as ArrayMesh
	var piel := mesh_inst.skin
	var pie_idx := {}
	for nombre in HUESOS_SUELA:
		pie_idx[_skel.find_bone(nombre)] = true
	for s in malla.get_surface_count():
		var arrays := malla.surface_get_arrays(s)
		var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var huesos_var: Variant = arrays[Mesh.ARRAY_BONES]
		var pesos_var: Variant = arrays[Mesh.ARRAY_WEIGHTS]
		if huesos_var == null or pesos_var == null:
			continue
		var por_vert: int = int(huesos_var.size()) / verts.size()
		for v in verts.size():
			var influencias: Array = []
			var es_pie := false
			for k in por_vert:
				var j: int = huesos_var[v * por_vert + k]
				var nombre_piel: String = piel.get_bind_name(j)
				var idx := _skel.find_bone(nombre_piel) if nombre_piel != "" else piel.get_bind_bone(j)
				var w: float = pesos_var[v * por_vert + k]
				if w > 0.001:
					influencias.append([idx, w])
					if pie_idx.has(idx) and w >= 0.3:
						es_pie = true
			if es_pie:
				_verts_pie.append([verts[v], influencias])


## Fondo real del pie más bajo ahora mismo (m sobre el suelo):
## el vértice posado más bajo de la región del pie.
func _fondo_minimo() -> float:
	var m := 1e9
	for entrada in _verts_pie:
		var v: Vector3 = entrada[0]
		var pos := Vector3.ZERO
		for par in entrada[1]:
			var idx: int = par[0]
			var w: float = par[1]
			var mat: Transform3D = _skel.get_bone_global_pose(idx) * _skel.get_bone_global_rest(idx).inverse()
			pos += w * (mat * v)
		var mundo: Vector3 = _skel.global_transform * pos
		m = minf(m, mundo.y)
	return m


## Mínimo del fondo del pie a lo largo de n frames físicos.
func _muestrear_fondo(n: int) -> float:
	var m := 1e9
	for i in n:
		await get_tree().physics_frame
		m = minf(m, _fondo_minimo())
	return m


func _velocidad_h() -> float:
	var v := _player.velocity
	return Vector2(v.x, v.z).length()


## Frente anatómico del cuerpo en el mundo: la media de
## (puntera − pie) de ambos lados, en horizontal. Las
## punteras señalan el frente del modelo; si el cuerpo
## corriera de espaldas («moonwalk»), este vector apuntaría
## contra la velocidad.
func _frente_cuerpo() -> Vector3:
	var f := Vector3.ZERO
	for lado in ["L", "R"]:
		var pie_i := _skel.find_bone("DEF-foot." + lado)
		var toe_i := _skel.find_bone("DEF-toe." + lado)
		var pie: Vector3 = _skel.global_transform * _skel.get_bone_global_pose(pie_i).origin
		var toe: Vector3 = _skel.global_transform * _skel.get_bone_global_pose(toe_i).origin
		f += toe - pie
	f.y = 0.0
	return f.normalized()


## Aserción de orientación en marcha: el frente del cuerpo
## y la velocidad real deben apuntar al mismo lado.
func _check_orientacion(contexto: String) -> void:
	for i in 3:
		await get_tree().process_frame
	var vel := _player.velocity
	vel.y = 0.0
	var dot := _frente_cuerpo().dot(vel.normalized())
	_assert.check(dot > 0.7,
		"locomoción: %s, el frente del cuerpo apunta hacia donde viaja (dot %.3f)" % [contexto, dot])


## Espera a que el conductor llegue al estado pedido.
func _esperar_estado(estado: String, max_frames: int) -> bool:
	var frames := 0
	while frames < max_frames:
		if String(_cuerpo.call("current_state")) == estado:
			return true
		await get_tree().physics_frame
		frames += 1
	return String(_cuerpo.call("current_state")) == estado


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	_make_floor()
	_player = (load("res://scenes/player/player.tscn")
		as PackedScene).instantiate()
	_player.position = Vector3(0.0, 1.2, 0.0)
	add_child(_player)
	await _step_frames(30)
	_assert.check(_player.is_on_floor(),
		"locomoción: el jugador se asienta en el suelo")

	# --- 1. Interruptor, cuerpo y esqueleto ------------------
	_cuerpo = _player.get_node_or_null("Visual/CuerpoQuaternius")
	_assert.check(_cuerpo != null,
		"locomoción: el jugador trae el nodo CuerpoQuaternius")
	_assert.check(_cuerpo.visible,
		"locomoción: el cuerpo Quaternius está visible (interruptor activo)")
	var primitivas := _player.get_node_or_null("Visual/Body")
	_assert.check(primitivas != null and not primitivas.visible,
		"locomoción: el maniquí de primitivas queda oculto")
	_skel = _cuerpo.find_child("Skeleton3D", true, false) as Skeleton3D
	_assert.check(_skel != null,
		"locomoción: el cuerpo trae el Skeleton3D de la librería")
	_assert.check_eq(_skel.get_bone_count(), 53,
		"locomoción: el esqueleto base tiene 53 huesos")
	for nombre in HUESOS_SUELA:
		_assert.check(_skel.find_bone(nombre) != -1,
			"locomoción: hueso de suela presente: " + nombre)
	_preparar_vertices_pie()
	_assert.check(_verts_pie.size() > 40,
		"locomoción: la medición usa la suela real de la malla (%d vértices del pie)" % _verts_pie.size())

	# --- 2/3. Reposo: Idle y pies plantados ------------------
	_assert.check(await _esperar_estado("Idle", 60),
		"locomoción: en reposo la máquina está en Idle")
	var fondo_reposo := await _muestrear_fondo(20)
	_assert.check(fondo_reposo >= TOLERANCIA_HUNDIMIENTO,
		"locomoción: de pie, el pie más bajo no se hunde (fondo %.3f m)" % fondo_reposo)
	_assert.check(fondo_reposo <= 0.06,
		"locomoción: de pie, el pie más bajo no flota (fondo %.3f m)" % fondo_reposo)

	# --- Correr sano: Sprint y fondo del ciclo ---------------
	Input.action_press("move_forward")
	Input.action_press("run")
	var frames := 0
	while _velocidad_h() < 3.9 and frames < 150:
		await get_tree().physics_frame
		frames += 1
	_assert.check(_velocidad_h() >= 3.9,
		"locomoción: corriendo se alcanza la velocidad sana (%.2f m/s)" % _velocidad_h())
	_assert.check(await _esperar_estado("Sprint", 60),
		"locomoción: corriendo sano la máquina está en Sprint")
	await _step_frames(18) # pose asentada, fuera del transitorio de mezcla
	var fondo_carrera := await _muestrear_fondo(72)
	_assert.check(fondo_carrera >= TOLERANCIA_HUNDIMIENTO,
		"locomoción: corriendo, el fondo del ciclo no se hunde (fondo %.3f m)" % fondo_carrera)
	_assert.check(fondo_carrera <= 0.25,
		"locomoción: corriendo, algún pie toca el suelo en el ciclo (fondo %.3f m)" % fondo_carrera)
	await _check_orientacion("corriendo (Sprint)")

	# --- Correr herido: la salud manda → Jog -----------------
	_player.set("health_state", 1) # HERIDO: correr = 3,6 m/s
	frames = 0
	while _velocidad_h() > 3.74 and frames < 150:
		await get_tree().physics_frame
		frames += 1
	_assert.check(await _esperar_estado("Jog", 60),
		"locomoción: corriendo herido (%.2f m/s) la máquina está en Jog" % _velocidad_h())
	_player.set("health_state", 0) # SALUDABLE

	# --- Caminar: Walk ----------------------------------------
	Input.action_release("run")
	frames = 0
	while (_velocidad_h() > 2.84 or _velocidad_h() < 0.2) and frames < 150:
		await get_tree().physics_frame
		frames += 1
	_assert.check(await _esperar_estado("Walk", 60),
		"locomoción: caminando (%.2f m/s) la máquina está en Walk" % _velocidad_h())
	await _check_orientacion("caminando (Walk)")
	Input.action_release("move_forward")
	frames = 0
	while _velocidad_h() > 0.15 and frames < 150:
		await get_tree().physics_frame
		frames += 1
	_assert.check(await _esperar_estado("Idle", 60),
		"locomoción: al parar la máquina vuelve a Idle")

	# --- Agachado quieto: CrouchIdle y pies plantados --------
	Input.action_press("crouch")
	await _step_frames(5)
	_assert.check(bool(_player.get("is_crouching")),
		"locomoción: el controlador está agachado para la prueba")
	_assert.check(await _esperar_estado("CrouchIdle", 60),
		"locomoción: agachado quieto la máquina está en CrouchIdle")
	await _step_frames(18) # pose asentada, fuera del transitorio de mezcla
	var fondo_agachado := await _muestrear_fondo(30)
	_assert.check(fondo_agachado >= TOLERANCIA_HUNDIMIENTO,
		"locomoción: agachado, los pies quedan plantados (fondo %.3f m)" % fondo_agachado)
	_assert.check(fondo_agachado <= 0.06,
		"locomoción: agachado, los pies no flotan (fondo %.3f m)" % fondo_agachado)

	# --- Agachado en marcha: CrouchFwd y fondo del ciclo -----
	Input.action_press("move_forward")
	frames = 0
	while _velocidad_h() < 0.5 and frames < 150:
		await get_tree().physics_frame
		frames += 1
	_assert.check(await _esperar_estado("CrouchFwd", 60),
		"locomoción: agachado en marcha la máquina está en CrouchFwd")
	await _step_frames(18) # pose asentada, fuera del transitorio de mezcla
	var fondo_gateo := await _muestrear_fondo(72)
	_assert.check(fondo_gateo >= TOLERANCIA_HUNDIMIENTO,
		"locomoción: agachado en marcha, el fondo del ciclo no se hunde (fondo %.3f m)" % fondo_gateo)
	await _check_orientacion("agachado en marcha (CrouchFwd)")
	Input.action_release("move_forward")
	Input.action_release("crouch")
	await _step_frames(5)

	_assert.finish()
