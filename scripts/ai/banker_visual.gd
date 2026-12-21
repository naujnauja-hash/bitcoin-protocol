class_name BankerVisual
extends Node3D
## CUERPO VISIBLE DE THE BANKER — Paso 4 (construcción del
## Banquero en persona; orden de Sr. Stone del 2026-12-20,
## 21:13 AST). El maniquí de la Universal Animation Library de
## Quaternius (CC0, verificada en LICENCIAS-ACTIVOS.md) sobre
## EL MISMO esqueleto base del proyecto (53 huesos, el del
## jugador), vestido de banquero según su retrato oficial
## (assets/concepto-final/the-banker-oficial.jpg) con geometría
## simple y materiales del proyecto, sin activos externos:
##
## - el maniquí entero se tiñe de traje oscuro (su silueta de
##   base es el traje; la cabeza lleva su propia esfera de
##   piel encima);
## - la BARRIGA (esfera amplia sobre la cadera) da su masa de
##   dueño: el poder que no se levanta porque el mundo viene
##   a él (retrato oficial y manifiesto de manifestación);
## - chaleco bordado oscuro y corbata roja oscura sobre el
##   pecho (el rojo va como TELA apagada de su retrato, nunca
##   como señal ni luz: la regla de paleta prohíbe el rojo
##   como señal de amenaza añadida, y aquí es vestimenta
##   mate del personaje, como en la imagen oficial);
## - gafas sobre la cabeza, PURO en la boca con su brasa
##   mínima (el «punto mínimo» del beat 1 del manifiesto);
## - la CADENA de oro frío (mate, NUNCA emisivo — Art Bible
##   §3) cruzándole la barriga, y el reloj de oro frío en la
##   muñeca derecha;
## - las TARJETAS CBDC en la mano izquierda: pantalla azul
##   holográfica (capa mediática/de pantalla de la Biblia,
##   no metal físico) con su rótulo.
##
## La máquina de estados se construye en código con el patrón
## probado del cuerpo del jugador (quaternius_visual.gd) y la
## conduce LA PRESENTACIÓN (banker_presentation.gd): este nodo
## es SOLO visual — sin colisión, sin grupos de objetivo, sin
## física. Los estados traducen el set de animación de
## presentación aprobado en el manifiesto (reposo con el puro,
## andar de dueño, contar billetes/ofrecer, reacción):
##   Idle        → «Idle»         (reposo con el puro)
##   Walk        → «Walk_Formal» (andar de dueño, formal)
##   Count       → «Interact»     (el gesto de repasar la
##                                 cuenta con las tarjetas)
##   Talk        → «Idle_Talking» (la anotación en voz alta)

## INTERRUPTOR DEL CUERPO — UN SOLO LUGAR: con false, este
## nodo se apaga entero (la presentación sigue su guion sin
## cuerpo visible, como estaba el bloque antes de este paso).
const USE_BANKER_BODY := true

const GLB_PATH := "res://assets/animaciones/quaternius/AnimationLibrary_Godot_Standard.glb"
## Su presencia manda: el cuerpo va un 10 % por encima del
## maniquí base (la escala del retrato: masa e inmovilidad
## de poder).
const ESCALA_CUERPO := 1.10

const ESTADO_ANIM := {
	"Idle": "Idle",
	"Walk": "Walk_Formal",
	"Count": "Interact",
	"Talk": "Idle_Talking",
}

var _playback: AnimationNodeStateMachinePlayback
var _estado := ""
var _cuerpo: Node3D # la instancia del .glb
var _skeleton: Skeleton3D
var _tarjetas: Node3D # el conjunto de tarjetas CBDC (mano izq.)
var _contando := false
var _tiempo := 0.0


func _ready() -> void:
	if not USE_BANKER_BODY:
		visible = false
		set_process(false)
		return
	scale = Vector3.ONE * ESCALA_CUERPO
	var packed := load(GLB_PATH) as PackedScene
	if packed == null:
		push_warning("banker_visual: no se pudo cargar " + GLB_PATH)
		return
	_cuerpo = packed.instantiate() as Node3D
	add_child(_cuerpo)
	# ORIENTACIÓN MEDIDA, NO SUPUESTA (sonda
	# tools/probe_banker_facing.gd, 2026-12-20): el frente
	# anatómico del maniquí Quaternius — la dirección de los
	# dedos del pie sobre el esqueleto — apunta a +Z en su
	# espacio local (punto con +Z = 0,9998), al contrario de
	# la convención del proyecto (frente = −Z, la del
	# controlador del jugador). Sin este giro, el cuerpo
	# caminaría de espaldas («moonwalk», el defecto visto en
	# el playtest de la v13). La instancia se gira π aquí, en
	# un solo lugar, y TODO lo demás — la fórmula de rumbo de
	# la presentación, la visión por −basis.z, el vestuario —
	# trabaja ya en la convención del proyecto.
	_cuerpo.rotation.y = PI
	_skeleton = _cuerpo.find_child("Skeleton3D", true, false) as Skeleton3D
	var anim_player := _cuerpo.find_child("AnimationPlayer", true, false) as AnimationPlayer
	if _skeleton == null or anim_player == null:
		push_warning("banker_visual: el .glb no trae esqueleto o AnimationPlayer")
		return
	_vestir()
	# Máquina de estados en código, como la del jugador:
	# transiciones directas entre todos los estados.
	var sm := AnimationNodeStateMachine.new()
	for estado in ESTADO_ANIM:
		var node_anim := AnimationNodeAnimation.new()
		node_anim.animation = _resolver(anim_player, ESTADO_ANIM[estado])
		sm.add_node(estado, node_anim)
	for a in ESTADO_ANIM:
		for b in ESTADO_ANIM:
			if a == b:
				continue
			var tr := AnimationNodeStateMachineTransition.new()
			tr.advance_mode = AnimationNodeStateMachineTransition.ADVANCE_MODE_ENABLED
			tr.xfade_time = 0.18
			sm.add_transition(a, b, tr)
	var tree := AnimationTree.new()
	tree.tree_root = sm
	add_child(tree)
	tree.anim_player = tree.get_path_to(anim_player)
	tree.active = true
	_playback = tree.get("parameters/playback") as AnimationNodeStateMachinePlayback
	_playback.start("Idle")
	_estado = "Idle"


func _process(delta: float) -> void:
	_tiempo += delta
	if _tarjetas != null:
		# Al contar, las tarjetas suben y bajan apenas: la mano
		# repasa la cuenta. Sin contar, quedan quietas.
		var bob := 0.0
		if _contando:
			bob = sin(_tiempo * 2.4) * 0.012
		_tarjetas.position.y = _tarjetas_base_y + bob


## Pide un estado de la máquina (Idle/Walk/Count/Talk).
func play_state(estado: String) -> void:
	if _playback == null or estado == _estado:
		return
	if not ESTADO_ANIM.has(estado):
		return
	_playback.travel(estado)
	_estado = estado


## Estado actual de la máquina (lo usa la prueba).
func current_state() -> String:
	return _estado


## El gesto de contar: las tarjetas se mueven en la mano.
func set_counting(activo: bool) -> void:
	_contando = activo


## Posición de sus ojos para la percepción de la presentación
## (la altura de la cabeza con la escala del cuerpo aplicada).
func eye_position() -> Vector3:
	return global_position + Vector3.UP * 1.72 * ESCALA_CUERPO


## El esqueleto base (lo usa la prueba: 53 huesos).
func skeleton_node() -> Skeleton3D:
	return _skeleton


## ¿Se construyó el cuerpo? (lo usa la prueba).
func body_built() -> bool:
	return _cuerpo != null and _skeleton != null


var _tarjetas_base_y := 0.0


## El vestuario: piezas simples sujetas a los huesos con
## BoneAttachment3D (siguen la animación sin física propia).
func _vestir() -> void:
	var mat_traje := StandardMaterial3D.new()
	mat_traje.albedo_color = Color(0.075, 0.07, 0.095)
	mat_traje.roughness = 0.82
	# El maniquí entero se tiñe de traje oscuro.
	for m in _cuerpo.find_children("*", "MeshInstance3D", true, false):
		(m as MeshInstance3D).material_override = mat_traje

	var mat_piel := StandardMaterial3D.new()
	mat_piel.albedo_color = Color(0.82, 0.60, 0.46)
	mat_piel.roughness = 0.65
	var mat_chaleco := StandardMaterial3D.new()
	mat_chaleco.albedo_color = Color(0.13, 0.075, 0.085)
	mat_chaleco.roughness = 0.7
	var mat_corbata := StandardMaterial3D.new()
	mat_corbata.albedo_color = Color(0.30, 0.045, 0.06)
	mat_corbata.roughness = 0.75
	var mat_oro := StandardMaterial3D.new()
	mat_oro.albedo_color = Color(0.48, 0.38, 0.19)
	mat_oro.metallic = 0.85
	mat_oro.roughness = 0.42 # oro frío y mate: nunca emisivo
	var mat_pantalla := StandardMaterial3D.new()
	mat_pantalla.albedo_color = Color(0.30, 0.68, 0.95)
	mat_pantalla.emission_enabled = true
	mat_pantalla.emission = Color(0.25, 0.60, 0.95)
	mat_pantalla.emission_energy_multiplier = 0.8
	var mat_cristal := StandardMaterial3D.new()
	mat_cristal.albedo_color = Color(0.02, 0.02, 0.03)
	mat_cristal.roughness = 0.25

	# --- La barriga: su masa de dueño (cadera/columna baja).
	var barriga := _attach("DEF-spine.001")
	var esfera := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.30
	sm.height = 0.60
	sm.radial_segments = 20
	sm.rings = 12
	esfera.mesh = sm
	esfera.material_override = mat_traje
	esfera.scale = Vector3(1.30, 1.02, 1.05)
	# OJO: los desplazamientos Z del vestuario van en el
	# espacio local de cada hueso, cuyo frente anatómico es
	# +Z (medido con la sonda); por eso las piezas delanteras
	# llevan Z POSITIVO.
	esfera.position = Vector3(0.0, 0.06, 0.10)
	barriga.add_child(esfera)

	# --- La cadena de oro frío cruzando la barriga.
	var cadena := _attach("DEF-spine.002")
	var toro := MeshInstance3D.new()
	var tm := TorusMesh.new()
	tm.inner_radius = 0.155
	tm.outer_radius = 0.175
	tm.rings = 24
	tm.ring_segments = 8
	toro.mesh = tm
	toro.material_override = mat_oro
	toro.position = Vector3(0.0, -0.02, 0.235)
	toro.rotation_degrees = Vector3(-74.0, 0.0, -8.0)
	cadena.add_child(toro)

	# --- Chaleco bordado y corbata (pecho).
	var pecho := _attach("DEF-spine.003")
	var panel := MeshInstance3D.new()
	var pb := BoxMesh.new()
	pb.size = Vector3(0.30, 0.34, 0.03)
	panel.mesh = pb
	panel.material_override = mat_chaleco
	panel.position = Vector3(0.0, 0.03, 0.155)
	pecho.add_child(panel)
	var corbata := MeshInstance3D.new()
	var cb := BoxMesh.new()
	cb.size = Vector3(0.055, 0.24, 0.014)
	corbata.mesh = cb
	corbata.material_override = mat_corbata
	corbata.position = Vector3(0.0, 0.10, 0.175)
	corbata.rotation_degrees = Vector3(6.0, 0.0, 0.0)
	pecho.add_child(corbata)

	# --- Cabeza: esfera de piel, gafas y el puro con su brasa.
	var cabeza := _attach("DEF-head")
	var bola := MeshInstance3D.new()
	var bm := SphereMesh.new()
	bm.radius = 0.118
	bm.height = 0.236
	bm.radial_segments = 20
	bm.rings = 12
	bola.mesh = bm
	bola.material_override = mat_piel
	bola.position = Vector3(0.0, 0.10, 0.005)
	bola.scale = Vector3(1.05, 1.12, 1.0)
	cabeza.add_child(bola)
	# Las gafas: dos cristales y el puente, ante los ojos.
	for lado in [-1.0, 1.0]:
		var lente := MeshInstance3D.new()
		var lb := BoxMesh.new()
		lb.size = Vector3(0.052, 0.040, 0.010)
		lente.mesh = lb
		lente.material_override = mat_cristal
		lente.position = Vector3(0.048 * lado, 0.115, 0.108)
		cabeza.add_child(lente)
	var puente := MeshInstance3D.new()
	var pb2 := BoxMesh.new()
	pb2.size = Vector3(0.036, 0.008, 0.010)
	puente.mesh = pb2
	puente.material_override = mat_cristal
	puente.position = Vector3(0.0, 0.118, 0.108)
	cabeza.add_child(puente)
	# El puro: cilindro corto a la comisura, con la brasa
	# mínima en la punta (el punto del beat 1 del manifiesto).
	var mat_puro := StandardMaterial3D.new()
	mat_puro.albedo_color = Color(0.23, 0.13, 0.07)
	mat_puro.roughness = 0.9
	var puro := MeshInstance3D.new()
	var pm := CylinderMesh.new()
	pm.top_radius = 0.009
	pm.bottom_radius = 0.010
	pm.height = 0.095
	puro.mesh = pm
	puro.material_override = mat_puro
	puro.position = Vector3(0.045, 0.045, 0.125)
	puro.rotation_degrees = Vector3(-96.0, 0.0, 14.0)
	cabeza.add_child(puro)
	var mat_brasa := StandardMaterial3D.new()
	mat_brasa.albedo_color = Color(0.85, 0.22, 0.04)
	mat_brasa.emission_enabled = true
	mat_brasa.emission = Color(1.0, 0.25, 0.03)
	mat_brasa.emission_energy_multiplier = 1.1
	var brasa := MeshInstance3D.new()
	var em := SphereMesh.new()
	em.radius = 0.0105
	em.height = 0.021
	brasa.mesh = em
	brasa.material_override = mat_brasa
	brasa.position = Vector3(0.056, 0.040, 0.168)
	cabeza.add_child(brasa)

	# --- Las tarjetas CBDC en la mano izquierda (pantalla).
	var mano := _attach("DEF-hand.L")
	_tarjetas = Node3D.new()
	_tarjetas.name = "TarjetasCBDC"
	_tarjetas.position = Vector3(0.0, 0.02, 0.075)
	_tarjetas.rotation_degrees = Vector3(18.0, 0.0, 10.0)
	mano.add_child(_tarjetas)
	_tarjetas_base_y = _tarjetas.position.y
	var tarjeta := MeshInstance3D.new()
	var tb := BoxMesh.new()
	tb.size = Vector3(0.165, 0.110, 0.004)
	tarjeta.mesh = tb
	tarjeta.material_override = mat_pantalla
	_tarjetas.add_child(tarjeta)
	var rotulo := Label3D.new()
	rotulo.text = "CBDC"
	rotulo.font_size = 64
	rotulo.modulate = Color(0.75, 0.92, 1.0)
	rotulo.position = Vector3(0.0, 0.0, -0.006)
	rotulo.scale = Vector3(0.0011, 0.0011, 0.0011)
	rotulo.rotation_degrees = Vector3(0.0, 180.0, 0.0)
	_tarjetas.add_child(rotulo)

	# --- El reloj de oro frío en la muñeca derecha.
	var muneca := _attach("DEF-hand.R")
	var reloj := MeshInstance3D.new()
	var rb := BoxMesh.new()
	rb.size = Vector3(0.055, 0.022, 0.055)
	reloj.mesh = rb
	reloj.material_override = mat_oro
	reloj.position = Vector3(0.0, 0.015, 0.0)
	muneca.add_child(reloj)


## Crea un BoneAttachment3D sobre el esqueleto base.
func _attach(bone: String) -> BoneAttachment3D:
	var att := BoneAttachment3D.new()
	att.bone_name = bone
	_skeleton.add_child(att)
	return att


## Los nombres del .glb traen sufijo «_Loop» en varias
## animaciones y el importador de Godot 4.3 los deja sin él;
## se resuelve el nombre real (misma regla que el jugador).
func _resolver(anim_player: AnimationPlayer, base: String) -> String:
	if anim_player.has_animation(base):
		return base
	if anim_player.has_animation(base + "_Loop"):
		return base + "_Loop"
	return ""
