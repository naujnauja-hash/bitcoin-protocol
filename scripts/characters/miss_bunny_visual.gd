class_name MissBunnyVisual
extends Node3D
## Cuerpo visible de MISS BUNNY (Paso 4 — construcción del
## personaje, orden de Sr. Stone del 2026-12-20 «ve haciendo a
## miss bunny»). Su figura se construye sobre el esqueleto base
## ÚNICO del proyecto (Quaternius, 53 huesos, CC0 — el mismo del
## jugador y de THE BANKER), conducida por una AnimationTree con
## dos estados: Idle (la espera: ella ya estaba ahí) e
## Idle_Talking (la recepción hablada). El kit V2 de su guía
## sirve como VOLUMEN INICIAL y referencia de piezas (contraste
## registrado en referencias/miss-bunny-paquetes-guia-2026-12-20):
## la máscara de porcelana agrietada con orejas e interior rosa,
## los ojos huecos, el pelo rubio miel ondulado, el corsé con
## varillas y su lazo, la falda de capas con encaje, los guantes
## de encaje y los pendientes. Su rig propio y sus drivers de
## deambulación NO se usan: ella es presencia guionizada de
## umbral, no deambula.
##
## Las piezas de vestuario cuelgan de los huesos con
## BoneAttachment3D para seguir la animación; el maniquí base se
## tiñe a tono de piel SOLO en esta instancia (el jugador, que
## comparte el .glb, no se toca). El acabado fino (esculpido,
## materiales, pelo real) es de la Etapa 5, como el resto del
## elenco: esto es su figura construida y animada, no su retrato
## final.
##
## El maniquí mira hacia +Z en su espacio local: su frente es
## +Z y el telón queda a su espalda (−Z).

const GLB_PATH := "res://assets/animaciones/quaternius/AnimationLibrary_Godot_Standard.glb"

## El telón rojo es la forma de la puerta del Bloque 001
## (MISS-BUNNY-ENTRADA-Y-SALIDA-2026-12-20); en la Esclusa la
## puerta tendrá otra forma, así que la instancia de salida
## podrá apagarlo sin tocar este código.
var show_curtain := true

var _playback: AnimationNodeStateMachinePlayback
var _estado := ""
var _postura: Node3D ## Grupo que recibe la inclinación (el susurro se actúa pegándose)
var _vortice: Node3D ## El agujero negro de su ojo (oculto hasta que le disparan)


func _ready() -> void:
	_postura = Node3D.new()
	_postura.name = "Postura"
	add_child(_postura)
	var packed := load(GLB_PATH) as PackedScene
	if packed == null:
		push_warning("miss_bunny_visual: no se pudo cargar " + GLB_PATH)
		return
	var cuerpo := packed.instantiate() as Node3D
	_postura.add_child(cuerpo)
	var skel := cuerpo.find_child("Skeleton3D", true, false) as Skeleton3D
	var anim_player := cuerpo.find_child("AnimationPlayer", true, false) as AnimationPlayer
	if skel == null or anim_player == null:
		push_warning("miss_bunny_visual: el .glb no trae esqueleto o AnimationPlayer")
		return
	_tenir_piel(cuerpo)
	_construir_piezas(skel)
	_construir_arbol(anim_player)
	if show_curtain:
		_construir_telon()


## La inclinación del cuerpo entero (el susurro es acercamiento
## físico: guion §4.3). 0 = derecha; ~0,08 = pegada al oído.
func set_lean(cantidad: float) -> void:
	if _postura:
		_postura.rotation.x = cantidad


## Su paso hacia el jugador mueve SOLO el cuerpo (la Postura):
## el telón es escenografía fija y no la sigue.
func set_step(distancia: float) -> void:
	if _postura:
		_postura.position.z = distancia


## Estado actual de la máquina (lo usa la prueba).
func current_state() -> String:
	return _estado


## Ella habla: Idle_Talking mientras dura la recepción; la
## espera es Idle puro (quietud: su poder se actúa sin moverse).
func set_talking(hablando: bool) -> void:
	if _playback == null:
		return
	var destino := "Habla" if hablando else "Espera"
	if destino != _estado:
		_playback.travel(destino)
		_estado = destino


## El vórtice de su ojo, visible mientras se traga una bala.
func vortex_set_visible(v: bool) -> void:
	if _vortice:
		_vortice.visible = v


## Gira el anillo del vórtice (lo llama su lógica cada frame
## mientras el efecto dura).
func vortex_spin(delta: float) -> void:
	if _vortice and _vortice.visible:
		_vortice.rotate_z(delta * 7.0)
		_vortice.rotate_y(delta * 3.0)


## Escala del vórtice (nace pequeño, se abre y se cierra).
func set_vortex_scale(s: float) -> void:
	if _vortice:
		_vortice.scale = Vector3.ONE * s


func _construir_arbol(anim_player: AnimationPlayer) -> void:
	var sm := AnimationNodeStateMachine.new()
	for par in [["Espera", "Idle"], ["Habla", "Idle_Talking"]]:
		var node_anim := AnimationNodeAnimation.new()
		node_anim.animation = _resolver(anim_player, par[1])
		sm.add_node(par[0], node_anim)
	for par in [["Espera", "Habla"], ["Habla", "Espera"]]:
		var tr := AnimationNodeStateMachineTransition.new()
		tr.advance_mode = AnimationNodeStateMachineTransition.ADVANCE_MODE_ENABLED
		tr.xfade_time = 0.25
		sm.add_transition(par[0], par[1], tr)
	var tree := AnimationTree.new()
	tree.tree_root = sm
	_postura.add_child(tree)
	tree.anim_player = tree.get_path_to(anim_player)
	tree.active = true
	_playback = tree.get("parameters/playback") as AnimationNodeStateMachinePlayback
	_playback.start("Espera")
	_estado = "Espera"


func _resolver(anim_player: AnimationPlayer, base: String) -> String:
	if anim_player.has_animation(base):
		return base
	if anim_player.has_animation(base + "_Loop"):
		return base + "_Loop"
	return ""


## El maniquí base trae los colores de fábrica de la librería;
## en SU instancia se tiñe a piel cálida para que la figura se
## lea como ella y no como el muñeco amarillo. Solo materiales
## de superficie de esta instancia: el activo compartido y el
## cuerpo del jugador quedan intactos.
func _tenir_piel(cuerpo: Node3D) -> void:
	var piel := StandardMaterial3D.new()
	piel.albedo_color = Color(0.86, 0.63, 0.50)
	piel.roughness = 0.62
	for nodo in cuerpo.find_children("*", "MeshInstance3D", true, false):
		var mi := nodo as MeshInstance3D
		if mi.mesh == null:
			continue
		for s in mi.mesh.get_surface_count():
			mi.set_surface_override_material(s, piel)


func _material(color: Color, rugosidad: float = 0.6, emision: float = 0.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = rugosidad
	if emision > 0.0:
		m.emission_enabled = true
		m.emission = color
		m.emission_energy_multiplier = emision
	return m


func _pieza(padre: Node, malla: Mesh, mat: Material, pos: Vector3, escala: Vector3 = Vector3.ONE, rot: Vector3 = Vector3.ZERO, nombre: String = "") -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	if nombre != "":
		mi.name = nombre
	mi.mesh = malla
	if mat:
		mi.material_override = mat
	mi.position = pos
	mi.scale = escala
	mi.rotation = rot
	padre.add_child(mi)
	return mi


func _anexo(skel: Skeleton3D, hueso: String) -> BoneAttachment3D:
	var at := BoneAttachment3D.new()
	at.bone_name = hueso
	skel.add_child(at)
	return at


func _construir_piezas(skel: Skeleton3D) -> void:
	var porcelana := _material(Color(0.93, 0.90, 0.85), 0.34)
	var grieta := _material(Color(0.16, 0.13, 0.11), 0.8)
	var hueco := _material(Color(0.015, 0.015, 0.025), 0.95)
	var rosa := _material(Color(0.83, 0.52, 0.52), 0.55)
	var pelo := _material(Color(0.80, 0.59, 0.31), 0.5)
	var marfil := _material(Color(0.89, 0.85, 0.77), 0.48)
	var encaje := _material(Color(0.94, 0.91, 0.86), 0.7)
	var labios := _material(Color(0.46, 0.11, 0.16), 0.42)
	var oro := _material(Color(0.85, 0.64, 0.25), 0.3, 0.25)

	# --- CABEZA: la máscara oficial de porcelana agrietada ---
	var cabeza := _anexo(skel, "DEF-head")
	var esfera := SphereMesh.new()
	esfera.radius = 0.105
	esfera.height = 0.21
	esfera.radial_segments = 24
	esfera.rings = 16
	# La concha de la máscara: cubre frente, ojos y nariz; su
	# borde inferior queda sobre la boca — la boca humana se ve
	# bajo la máscara, como en su imagen oficial.
	_pieza(cabeza, esfera, porcelana, Vector3(0, 0.148, 0.030), Vector3(0.94, 1.28, 1.0), Vector3.ZERO, "Mascara")
	# Los ojos: dos huecos oscuros y estrechos sobre la
	# porcelana (la rendija almendrada de su imagen oficial).
	for lado in [-1.0, 1.0]:
		var ojo := SphereMesh.new()
		ojo.radius = 0.019
		ojo.height = 0.038
		_pieza(cabeza, ojo, hueco, Vector3(0.038 * lado, 0.163, 0.124), Vector3(1.45, 0.58, 0.55), Vector3.ZERO, "OjoHueco")
	# Las grietas de la porcelana, trazadas sobre la frente.
	var caja_grieta := BoxMesh.new()
	caja_grieta.size = Vector3(0.004, 0.085, 0.003)
	_pieza(cabeza, caja_grieta, grieta, Vector3(0.004, 0.228, 0.127), Vector3.ONE, Vector3(0, 0, 0.07), "Grieta")
	var caja_rama := BoxMesh.new()
	caja_rama.size = Vector3(0.003, 0.042, 0.003)
	_pieza(cabeza, caja_rama, grieta, Vector3(0.019, 0.243, 0.120), Vector3.ONE, Vector3(0, 0, -0.55))
	_pieza(cabeza, caja_rama, grieta, Vector3(-0.013, 0.198, 0.124), Vector3(0.8, 0.8, 1.0), Vector3(0, 0, 0.45))
	# Las orejas largas: porcelana fuera, rosa dentro.
	for lado in [-1.0, 1.0]:
		var oreja := SphereMesh.new()
		oreja.radius = 0.070
		oreja.height = 0.14
		var grupo := Node3D.new()
		grupo.name = "OrejaIzquierda" if lado < 0.0 else "OrejaDerecha"
		grupo.position = Vector3(0.054 * lado, 0.315, 0.0)
		grupo.rotation = Vector3(-0.07, 0, -0.11 * lado)
		cabeza.add_child(grupo)
		_pieza(grupo, oreja, porcelana, Vector3.ZERO, Vector3(0.44, 1.95, 0.62))
		var interior := SphereMesh.new()
		interior.radius = 0.05
		interior.height = 0.10
		_pieza(grupo, interior, rosa, Vector3(0, -0.008, 0.037), Vector3(0.34, 1.65, 0.20))
	# La boca humana bajo la máscara: sus labios.
	var caja_labios := BoxMesh.new()
	caja_labios.size = Vector3(0.036, 0.011, 0.012)
	_pieza(cabeza, caja_labios, labios, Vector3(0, 0.026, 0.094), Vector3.ONE, Vector3.ZERO, "Labios")
	# El pelo rubio miel: casquete y mechones que caen.
	var casquete := SphereMesh.new()
	casquete.radius = 0.114
	casquete.height = 0.228
	_pieza(cabeza, casquete, pelo, Vector3(0, 0.158, -0.020), Vector3(1.03, 1.05, 1.03), Vector3.ZERO, "Pelo")
	var mechon := CapsuleMesh.new()
	mechon.radius = 0.034
	mechon.height = 0.46
	_pieza(cabeza, mechon, pelo, Vector3(0, -0.06, -0.105), Vector3(1.15, 1.0, 0.8), Vector3(0.22, 0, 0))
	for lado in [-1.0, 1.0]:
		_pieza(cabeza, mechon, pelo, Vector3(0.098 * lado, -0.03, -0.015), Vector3(0.9, 0.8, 0.75), Vector3(0.1, 0, -0.14 * lado))
	# Los pendientes.
	var pend := SphereMesh.new()
	pend.radius = 0.011
	pend.height = 0.022
	for lado in [-1.0, 1.0]:
		_pieza(cabeza, pend, oro, Vector3(0.089 * lado, 0.028, 0.004), Vector3(0.8, 1.5, 0.8))

	# --- TORSO: el corsé de marfil con varillas y su lazo ---
	var cintura := _anexo(skel, "DEF-spine.002")
	var corse := CylinderMesh.new()
	corse.top_radius = 0.168
	corse.bottom_radius = 0.128
	corse.height = 0.46
	corse.radial_segments = 20
	_pieza(cintura, corse, marfil, Vector3(0, 0.03, 0.004), Vector3(1.14, 1.0, 0.74), Vector3.ZERO, "Corse")
	var varilla := BoxMesh.new()
	varilla.size = Vector3(0.006, 0.42, 0.004)
	for i in 7:
		var ang := -0.95 + 0.32 * float(i)
		_pieza(cintura, varilla, encaje, Vector3(sin(ang) * 0.183, 0.03, cos(ang) * 0.118), Vector3.ONE, Vector3(0, ang, 0))
	var pecho := _anexo(skel, "DEF-spine.003")
	var ala := BoxMesh.new()
	ala.size = Vector3(0.052, 0.020, 0.010)
	_pieza(pecho, ala, encaje, Vector3(-0.026, 0.075, 0.128), Vector3.ONE, Vector3(0, 0.25, 0.55), "Lazo")
	_pieza(pecho, ala, encaje, Vector3(0.026, 0.075, 0.128), Vector3.ONE, Vector3(0, -0.25, -0.55))
	var nudo := SphereMesh.new()
	nudo.radius = 0.013
	nudo.height = 0.026
	_pieza(pecho, nudo, encaje, Vector3(0, 0.075, 0.134))
	# La melena por la espalda.
	_pieza(pecho, mechon, pelo, Vector3(0, -0.10, -0.125), Vector3(1.5, 1.25, 0.8), Vector3(0.16, 0, 0))

	# --- CADERA: la falda de capas con la enagua de encaje ---
	var cadera := _anexo(skel, "DEF-hips")
	var capa1 := CylinderMesh.new()
	capa1.top_radius = 0.158
	capa1.bottom_radius = 0.255
	capa1.height = 0.24
	capa1.radial_segments = 20
	_pieza(cadera, capa1, marfil, Vector3(0, -0.115, 0), Vector3(1.1, 1.0, 0.8), Vector3.ZERO, "Falda")
	var capa2 := CylinderMesh.new()
	capa2.top_radius = 0.245
	capa2.bottom_radius = 0.325
	capa2.height = 0.17
	capa2.radial_segments = 20
	_pieza(cadera, capa2, encaje, Vector3(0, -0.285, 0), Vector3(1.08, 1.0, 0.78), Vector3.ZERO, "Enagua")

	# --- BRAZOS: las mangas de encaje hasta la mano ---
	for lado in ["L", "R"]:
		var antebrazo := _anexo(skel, "DEF-forearm." + lado)
		var manga := CylinderMesh.new()
		manga.top_radius = 0.047
		manga.bottom_radius = 0.040
		manga.height = 0.27
		_pieza(antebrazo, manga, encaje, Vector3(0, 0.10, 0), Vector3.ONE, Vector3.ZERO, "GuanteEncaje")

	# --- EL VÓRTICE: el agujero negro de su ojo izquierdo ---
	_vortice = Node3D.new()
	_vortice.name = "VorticeOjo"
	_vortice.position = Vector3(0.038, 0.163, 0.138)
	cabeza.add_child(_vortice)
	var negro := StandardMaterial3D.new()
	negro.shading_mode = StandardMaterial3D.SHADING_MODE_UNSHADED
	negro.albedo_color = Color(0, 0, 0)
	var bola := SphereMesh.new()
	bola.radius = 0.030
	bola.height = 0.060
	_pieza(_vortice, bola, negro, Vector3.ZERO, Vector3.ONE, Vector3.ZERO, "AgujeroNegro")
	var anillo_mat := _material(Color(0.30, 0.22, 0.42), 0.4, 0.7)
	var anillo := TorusMesh.new()
	anillo.inner_radius = 0.033
	anillo.outer_radius = 0.054
	anillo.rings = 24
	anillo.ring_segments = 10
	_pieza(_vortice, anillo, anillo_mat, Vector3.ZERO, Vector3.ONE, Vector3(PI / 2.0, 0, 0), "AnilloVortice")
	_vortice.visible = false


## El telón rojo de cabaret tras ella: dos paños y la cenefa.
## Es TELA, nunca luz (Art Bible: el rojo no baña la sala).
func _construir_telon() -> void:
	var tela := _material(Color(0.42, 0.05, 0.09), 0.92)
	var sombra := _material(Color(0.30, 0.03, 0.06), 0.95)
	var paño := BoxMesh.new()
	paño.size = Vector3(1.05, 2.9, 0.07)
	_pieza(self, paño, tela, Vector3(-0.78, 1.45, -0.62), Vector3.ONE, Vector3(0, 0.10, 0.015), "TelonIzquierdo")
	_pieza(self, paño, tela, Vector3(0.78, 1.45, -0.62), Vector3.ONE, Vector3(0, -0.10, -0.015), "TelonDerecho")
	var pliegue := BoxMesh.new()
	pliegue.size = Vector3(0.16, 2.9, 0.05)
	for x in [-1.28, -0.30, 0.30, 1.28]:
		_pieza(self, pliegue, sombra, Vector3(x, 1.45, -0.585), Vector3.ONE, Vector3(0, 0.05 if x < 0.0 else -0.05, 0))
	var cenefa := BoxMesh.new()
	cenefa.size = Vector3(2.5, 0.38, 0.09)
	_pieza(self, cenefa, tela, Vector3(0, 2.78, -0.60), Vector3.ONE, Vector3.ZERO, "Cenefa")
