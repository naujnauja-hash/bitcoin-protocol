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
## PASE DE CARA FINAL (2026-12-22, orden directa de Sr.
## Stone: «Enfócate en los cuerpos finos… la cara vacía es
## el defecto»): la cabeza ya no es una esfera de piel en
## blanco. Sobre el mismo esqueleto se modelan 70+ piezas
## nombradas según el retrato oficial: papada y mentón,
## mejillas, nariz, orejas, ojos con iris y párpados tras
## cristales transparentes con montura gruesa completa,
## cejas, sonrisa de suficiencia con dientes, lunares, el
## pelo ondulado en mechones de dos tonos (castaño grisáceo
## y cana) con casquete, sienes y nuca, piel con dispersión
## subsuperficial, camisa blanca con cuello y la tela del
## traje con raya diplomática procedural. El mismo cuerpo
## sirve a la presentación y a la persecución (central_bank).
## Evidencia: tools/capture_banker_face (frente, tres
## cuartos y cuerpo entero) + capture_banker_chase en escena.
##
## PASE DE CORPULENCIA (2026-12-22 12:24 AST, dictado
## directo de Sr. Stone: «Tiene que ser mucho más gordo»):
## el retrato oficial es un hombre MUY corpulento de conjunto
## — barriga prominente, torso ancho, cara llena y papada —
## y la silueta anterior fallaba por lo contrario: una esfera
## de barriga sobre un maniquí fino, con brazos y piernas de
## fábrica. Este pase ENGORDA el cuerpo entero con volúmenes
## de traje sobre el mismo esqueleto: cadera ancha, barriga
## mayor e integrada, torso bajo y pecho anchos, hombros,
## brazos, antebrazos, muslos y pantorrillas gruesos, cuello
## grueso y cráneo/mejillas más llenos; chaleco, camisa,
## corbata y cadena se reubican sobre el nuevo volumen para
## que nada quede enterrado ni traspase. La malla TripoSR
## local (prueba-aaa-banquero/banquero-triposr.glb) salió
## demasiado fina y queda solo como referencia de lo que NO
## debe ser la silueta.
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
var _piezas_cara := 0


## Piezas modeladas de la cara y el pelo (lo usa la prueba
## del pase de cara final: ninguna cara en blanco pasa con
## menos de 40 piezas nombradas).
func cara_piezas() -> int:
	return _piezas_cara


var _conteo_piezas := {}

var _piezas_cuerpo := 0
var _conteo_cuerpo := {}


## Piezas de volumen de la corpulencia (lo usa la prueba
## del pase de corpulencia 2026-12-22).
func cuerpo_piezas() -> int:
	return _piezas_cuerpo


## Conteo por tipo de pieza de cuerpo («CuerpoMuslo»…).
func cuerpo_piezas_por(tipo: String) -> int:
	return int(_conteo_cuerpo.get(tipo, 0))


## Pieza esférica de volumen corporal sobre un hueso; se
## registra aparte de la cara. Devuelve null si el hueso no
## existe en el esqueleto base (nunca rompe el cuerpo).
func _pieza_cuerpo_esfera(bone: String, nombre: String, pos: Vector3,
		radio: float, escala: Vector3, mat: Material) -> MeshInstance3D:
	if _skeleton.find_bone(bone) == -1:
		return null
	var att := _attach(bone)
	var mi := MeshInstance3D.new()
	var sm3 := SphereMesh.new()
	sm3.radius = radio
	sm3.height = radio * 2.0
	sm3.radial_segments = 18
	sm3.rings = 12
	mi.mesh = sm3
	mi.material_override = mat
	mi.position = pos
	mi.scale = escala
	mi.name = nombre
	att.add_child(mi)
	_piezas_cuerpo += 1
	_conteo_cuerpo[nombre] = int(_conteo_cuerpo.get(nombre, 0)) + 1
	return mi


## Conteo por tipo de pieza («PeloMechon», «CaraOjo»…).
## Hace falta porque Godot renumera a nombres internos
## (@MeshInstance3D@N) los nodos repetidos bajo el mismo
## padre: el nombre no sirve para contar, el registro sí.
func cara_piezas_por(tipo: String) -> int:
	return int(_conteo_piezas.get(tipo, 0))


## Pieza esférica nombrada sobre un aditamento óseo; cuenta
## para el detalle de la cara cuando cuelga de la cabeza.
func _pieza_esfera(padre: Node3D, nombre: String, pos: Vector3,
		radio: float, escala: Vector3, mat: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var sm2 := SphereMesh.new()
	sm2.radius = radio
	sm2.height = radio * 2.0
	sm2.radial_segments = 16
	sm2.rings = 10
	mi.mesh = sm2
	mi.material_override = mat
	mi.position = pos
	mi.scale = escala
	mi.name = nombre
	padre.add_child(mi)
	_piezas_cara += 1
	_conteo_piezas[nombre] = int(_conteo_piezas.get(nombre, 0)) + 1
	return mi


## Pieza en caja nombrada, con rotación opcional en grados.
func _pieza_caja(padre: Node3D, nombre: String, pos: Vector3,
		tam: Vector3, mat: Material, rot_deg := Vector3.ZERO) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bx := BoxMesh.new()
	bx.size = tam
	mi.mesh = bx
	mi.material_override = mat
	mi.position = pos
	mi.rotation_degrees = rot_deg
	mi.name = nombre
	padre.add_child(mi)
	_piezas_cara += 1
	_conteo_piezas[nombre] = int(_conteo_piezas.get(nombre, 0)) + 1
	return mi


## El vestuario: piezas simples sujetas a los huesos con
## BoneAttachment3D (siguen la animación sin física propia).
func _vestir() -> void:
	var mat_traje := StandardMaterial3D.new()
	mat_traje.albedo_color = Color(0.075, 0.07, 0.095)
	mat_traje.roughness = 0.82
	# Tela real, no color plano: raya diplomática fina y
	# grano de tejido generados en código (recurso gratis,
	# sin activos externos) como textura del traje a rayas
	# del retrato oficial.
	mat_traje.albedo_texture = _textura_traje()
	mat_traje.uv1_scale = Vector3(3.0, 2.0, 1.0)
	# El maniquí entero se tiñe de traje oscuro.
	for m in _cuerpo.find_children("*", "MeshInstance3D", true, false):
		(m as MeshInstance3D).material_override = mat_traje

	var mat_piel := StandardMaterial3D.new()
	mat_piel.albedo_color = Color(0.82, 0.60, 0.46)
	mat_piel.roughness = 0.55
	# Piel con dispersión subsuperficial leve (Forward+): la
	# cara deja de leer como plástico mate y coge la luz como
	# carne — pase de cara final 2026-12-22.
	mat_piel.subsurf_scatter_enabled = true
	mat_piel.subsurf_scatter_strength = 0.35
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

	# --- CORPULENCIA INTEGRADA (dictado 2026-12-22 12:24
	# AST: «mucho más gordo»): el volumen va en TODO el
	# cuerpo, como en el retrato oficial, no solo en la
	# barriga. OJO: los desplazamientos Z del vestuario van
	# en el espacio local de cada hueso, cuyo frente
	# anatómico es +Z (medido con la sonda); por eso las
	# piezas delanteras llevan Z POSITIVO.
	# Cadera ancha: la base del traje deja de ser la del
	# maniquí fino.
	_pieza_cuerpo_esfera("DEF-hips", "CuerpoCadera",
		Vector3(0.0, 0.02, 0.01), 0.26, Vector3(1.38, 0.88, 1.06), mat_traje)
	# Torso bajo ancho (sobre la barriga, integra su masa).
	_pieza_cuerpo_esfera("DEF-spine.002", "CuerpoTorso",
		Vector3(0.0, 0.01, 0.03), 0.265, Vector3(1.42, 0.95, 1.04), mat_traje)
	# Pecho ancho de dueño: hombros y caja anchos.
	_pieza_cuerpo_esfera("DEF-spine.003", "CuerpoTorso",
		Vector3(0.0, -0.01, 0.02), 0.255, Vector3(1.46, 0.98, 1.00), mat_traje)
	# Hombros, brazos, antebrazos, muslos y pantorrillas
	# gruesos: fuera las extremidades finas de fábrica.
	for lado_x in ["L", "R"]:
		_pieza_cuerpo_esfera("DEF-upper_arm." + lado_x, "CuerpoHombro",
			Vector3(0.0, 0.03, 0.0), 0.115, Vector3(1.05, 1.30, 1.05), mat_traje)
		_pieza_cuerpo_esfera("DEF-upper_arm." + lado_x, "CuerpoBrazo",
			Vector3(0.0, -0.13, 0.0), 0.106, Vector3(1.0, 1.55, 1.0), mat_traje)
		_pieza_cuerpo_esfera("DEF-forearm." + lado_x, "CuerpoAntebrazo",
			Vector3(0.0, -0.11, 0.0), 0.082, Vector3(0.95, 1.50, 0.95), mat_traje)
		_pieza_cuerpo_esfera("DEF-thigh." + lado_x, "CuerpoMuslo",
			Vector3(0.0, -0.10, 0.0), 0.128, Vector3(1.05, 1.45, 1.05), mat_traje)
		_pieza_cuerpo_esfera("DEF-thigh." + lado_x, "CuerpoMuslo",
			Vector3(0.0, -0.27, 0.0), 0.112, Vector3(1.0, 1.35, 1.0), mat_traje)
		_pieza_cuerpo_esfera("DEF-shin." + lado_x, "CuerpoPantorrilla",
			Vector3(0.0, -0.10, 0.0), 0.096, Vector3(0.98, 1.45, 0.98), mat_traje)
		_pieza_cuerpo_esfera("DEF-shin." + lado_x, "CuerpoPantorrilla",
			Vector3(0.0, -0.26, 0.0), 0.080, Vector3(0.92, 1.35, 0.92), mat_traje)

	# --- La barriga: su masa de dueño (cadera/columna baja),
	# mayor e integrada con la cadera y el torso de arriba
	# (primera pieza del aditamento: la prueba de marcha la
	# usa como frente del cuerpo).
	var barriga := _attach("DEF-spine.001")
	var esfera := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.30
	sm.height = 0.60
	sm.radial_segments = 20
	sm.rings = 12
	esfera.mesh = sm
	esfera.material_override = mat_traje
	esfera.scale = Vector3(1.42, 0.96, 1.06)
	esfera.position = Vector3(0.0, 0.06, 0.11)
	esfera.name = "CuerpoBarriga"
	barriga.add_child(esfera)
	_piezas_cuerpo += 1
	_conteo_cuerpo["CuerpoBarriga"] = 1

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
	toro.position = Vector3(0.0, -0.02, 0.315)
	toro.rotation_degrees = Vector3(-74.0, 0.0, -8.0)
	cadena.add_child(toro)

	# --- Camisa blanca bajo el chaleco (retrato oficial: la
	# camisa y su cuello enmarcan la corbata).
	var mat_camisa := StandardMaterial3D.new()
	mat_camisa.albedo_color = Color(0.88, 0.87, 0.84)
	mat_camisa.roughness = 0.6
	var pecho0 := _attach("DEF-spine.003")
	_pieza_caja(pecho0, "CamisaPanel", Vector3(0.0, 0.155, 0.262),
		Vector3(0.13, 0.10, 0.02), mat_camisa)
	for lado_c in [-1.0, 1.0]:
		_pieza_caja(pecho0, "CamisaCuello", Vector3(0.042 * lado_c, 0.19, 0.225),
			Vector3(0.072, 0.028, 0.014), mat_camisa,
			Vector3(-14.0, 0.0, -22.0 * lado_c))

	# --- Chaleco bordado y corbata (pecho).
	var pecho := _attach("DEF-spine.003")
	var panel := MeshInstance3D.new()
	var pb := BoxMesh.new()
	pb.size = Vector3(0.30, 0.34, 0.03)
	panel.mesh = pb
	panel.material_override = mat_chaleco
	panel.position = Vector3(0.0, 0.03, 0.262)
	pecho.add_child(panel)
	var corbata := MeshInstance3D.new()
	var cb := BoxMesh.new()
	cb.size = Vector3(0.055, 0.24, 0.014)
	corbata.mesh = cb
	corbata.material_override = mat_corbata
	corbata.position = Vector3(0.0, 0.10, 0.288)
	corbata.rotation_degrees = Vector3(6.0, 0.0, 0.0)
	pecho.add_child(corbata)

	# --- Cabeza y CARA FINAL (orden directa 2026-12-22: la
	# cara vacía era el defecto señalado). Sobre la esfera
	# base se modela el rostro del retrato oficial con
	# geometría real pieza a pieza: papada, mejillas, nariz,
	# orejas, ojos con iris tras cristales transparentes,
	# cejas, sonrisa de suficiencia con dientes, lunares de
	# la mejilla y el pelo ondulado grisáceo en mechones —
	# nunca una cara en blanco ni un bloque plástico.
	var cabeza := _attach("DEF-head")
	var bola := MeshInstance3D.new()
	var bm := SphereMesh.new()
	bm.radius = 0.118
	bm.height = 0.236
	bm.radial_segments = 24
	bm.rings = 14
	bola.mesh = bm
	bola.material_override = mat_piel
	bola.position = Vector3(0.0, 0.10, 0.005)
	bola.scale = Vector3(1.20, 1.12, 1.02)
	bola.name = "CaraCraneo"
	cabeza.add_child(bola)
	_piezas_cara += 1
	# Papada: la masa bajo la mandíbula del retrato, baja y
	# contenida para NO tragarse la boca (primera captura del
	# pase: la papada cubría la sonrisa entera).
	_pieza_esfera(cabeza, "CaraPapada", Vector3(0.0, -0.012, 0.020),
		0.092, Vector3(1.32, 0.66, 0.90), mat_piel)
	# Cuello grueso del retrato: la cabeza asienta sobre
	# masa, no sobre el cuello fino del maniquí.
	_pieza_esfera(cabeza, "CaraCuello", Vector3(0.0, -0.060, 0.005),
		0.070, Vector3(1.35, 0.70, 1.25), mat_piel)
	# Mentón de piel: cubre la mandíbula del maniquí base, que
	# asomaba oscura (teñida de traje) bajo la esfera de piel
	# en las capturas del pase.
	_pieza_esfera(cabeza, "CaraMenton", Vector3(0.0, 0.002, 0.045),
		0.075, Vector3(1.05, 0.75, 0.95), mat_piel)
	# Mejillas llenas.
	for lado_m in [-1.0, 1.0]:
		_pieza_esfera(cabeza, "CaraMejilla", Vector3(0.076 * lado_m, 0.060, 0.055),
			0.052, Vector3(1.05, 0.95, 0.72), mat_piel)
		# Orejas.
		_pieza_esfera(cabeza, "CaraOreja", Vector3(0.118 * lado_m, 0.098, 0.0),
			0.032, Vector3(0.35, 1.0, 0.72), mat_piel)
	# Nariz: puente y bola.
	_pieza_caja(cabeza, "CaraNarizPuente", Vector3(0.0, 0.098, 0.118),
		Vector3(0.020, 0.045, 0.018), mat_piel, Vector3(-12.0, 0.0, 0.0))
	_pieza_esfera(cabeza, "CaraNariz", Vector3(0.0, 0.072, 0.128),
		0.027, Vector3(1.05, 0.85, 0.9), mat_piel)
	# Ojos: blanco e iris, visibles tras el cristal.
	var mat_ojo := StandardMaterial3D.new()
	mat_ojo.albedo_color = Color(0.93, 0.91, 0.87)
	mat_ojo.roughness = 0.32
	var mat_iris := StandardMaterial3D.new()
	mat_iris.albedo_color = Color(0.09, 0.06, 0.04)
	mat_iris.roughness = 0.22
	for lado_o in [-1.0, 1.0]:
		_pieza_esfera(cabeza, "CaraOjo", Vector3(0.048 * lado_o, 0.118, 0.108),
			0.0165, Vector3(1.0, 0.82, 0.55), mat_ojo)
		_pieza_esfera(cabeza, "CaraIris", Vector3(0.048 * lado_o, 0.120, 0.121),
			0.0078, Vector3(1.0, 1.0, 0.5), mat_iris)
		# Párpado superior caído: la mirada de quien no se
		# levanta por nadie.
		_pieza_esfera(cabeza, "CaraParpado", Vector3(0.048 * lado_o, 0.125, 0.107),
			0.0175, Vector3(1.05, 0.48, 0.6), mat_piel)
	# Cejas pobladas, grisáceas, arqueadas con suficiencia.
	var mat_ceja := StandardMaterial3D.new()
	mat_ceja.albedo_color = Color(0.30, 0.27, 0.24)
	mat_ceja.roughness = 0.6
	for lado_cj in [-1.0, 1.0]:
		_pieza_caja(cabeza, "CaraCeja", Vector3(0.050 * lado_cj, 0.150, 0.110),
			Vector3(0.058, 0.012, 0.013), mat_ceja,
			Vector3(-10.0, 0.0, -9.0 * lado_cj))
	# Sonrisa de suficiencia: arco de esferas solapadas que
	# dibujan la comisura subida, con la hilera de dientes.
	var mat_boca := StandardMaterial3D.new()
	mat_boca.albedo_color = Color(0.26, 0.10, 0.09)
	mat_boca.roughness = 0.6
	var mat_diente := StandardMaterial3D.new()
	mat_diente.albedo_color = Color(0.94, 0.92, 0.86)
	mat_diente.roughness = 0.38
	_pieza_caja(cabeza, "CaraDientes", Vector3(-0.004, 0.037, 0.109),
		Vector3(0.042, 0.009, 0.006), mat_diente, Vector3(4.0, 0.0, 3.0))
	for i in 13:
		var t := -1.0 + 2.0 * float(i) / 12.0
		var sx := t * 0.046
		var sy := 0.032 + absf(t) * 0.012
		var sz := 0.112 - t * t * 0.014
		_pieza_esfera(cabeza, "CaraSonrisa", Vector3(sx, sy, sz),
			0.0062, Vector3(1.5, 0.5, 0.45), mat_boca)
	# Lunares de la mejilla izquierda (rasgo del retrato).
	var mat_lunar := StandardMaterial3D.new()
	mat_lunar.albedo_color = Color(0.16, 0.09, 0.06)
	mat_lunar.roughness = 0.7
	_pieza_esfera(cabeza, "CaraLunar", Vector3(-0.082, 0.082, 0.088),
		0.0042, Vector3(1.0, 1.0, 0.5), mat_lunar)
	_pieza_esfera(cabeza, "CaraLunar", Vector3(-0.070, 0.048, 0.104),
		0.0034, Vector3(1.0, 1.0, 0.5), mat_lunar)
	# --- El pelo: casquete trasero + mechones ondulados en
	# dos tonos (castaño grisáceo y cana), colocados mechón a
	# mechón sobre la línea del pelo, las sienes y la nuca.
	var mat_pelo := StandardMaterial3D.new()
	mat_pelo.albedo_color = Color(0.145, 0.115, 0.09)
	mat_pelo.roughness = 0.46
	mat_pelo.metallic = 0.08
	var mat_cana := StandardMaterial3D.new()
	mat_cana.albedo_color = Color(0.44, 0.42, 0.39)
	mat_cana.roughness = 0.5
	mat_cana.metallic = 0.08
	_pieza_esfera(cabeza, "PeloCasquete", Vector3(0.0, 0.146, -0.030),
		0.120, Vector3(1.07, 1.06, 1.04), mat_pelo)
	# Línea frontal ondulada: mechones alternos en arco.
	for i in 11:
		var t2 := -1.0 + 2.0 * float(i) / 10.0
		var ang := t2 * 1.15
		var hx := sin(ang) * 0.108
		var hz := cos(ang) * 0.104 + 0.006
		var hy := 0.202 - absf(t2) * 0.028 + (0.006 if i % 2 == 0 else -0.004)
		var mat_m := mat_cana if i % 3 == 0 else mat_pelo
		_pieza_esfera(cabeza, "PeloMechon", Vector3(hx, hy, hz),
			0.034, Vector3(1.25, 0.72, 1.0), mat_m)
	# Sienes y laterales hasta las orejas, y nuca.
	for lado_p in [-1.0, 1.0]:
		for j in 3:
			_pieza_esfera(cabeza, "PeloLateral",
				Vector3(0.112 * lado_p, 0.168 - 0.030 * float(j), -0.018 - 0.026 * float(j)),
				0.028, Vector3(0.72, 1.05, 1.0),
				mat_cana if j == 2 else mat_pelo)
		for j in 2:
			_pieza_esfera(cabeza, "PeloNuca",
				Vector3(0.055 * lado_p, 0.150 - 0.034 * float(j), -0.104),
				0.030, Vector3(1.1, 0.9, 0.8), mat_pelo)
	# Las gafas de montura gruesa: aro completo por ojo,
	# puente y patillas hasta las orejas; el cristal ahora
	# es transparente y deja ver los ojos.
	var mat_montura := StandardMaterial3D.new()
	mat_montura.albedo_color = Color(0.015, 0.015, 0.018)
	mat_montura.roughness = 0.28
	mat_montura.metallic = 0.15
	mat_cristal.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat_cristal.albedo_color = Color(0.55, 0.65, 0.75, 0.16)
	mat_cristal.roughness = 0.08
	for lado in [-1.0, 1.0]:
		var cx: float = 0.048 * float(lado)
		_pieza_caja(cabeza, "GafasAro", Vector3(cx, 0.141, 0.116),
			Vector3(0.064, 0.007, 0.009), mat_montura)
		_pieza_caja(cabeza, "GafasAro", Vector3(cx, 0.095, 0.116),
			Vector3(0.064, 0.007, 0.009), mat_montura)
		_pieza_caja(cabeza, "GafasAro", Vector3(cx - 0.030 * lado, 0.118, 0.116),
			Vector3(0.007, 0.052, 0.009), mat_montura)
		_pieza_caja(cabeza, "GafasAro", Vector3(cx + 0.030 * lado, 0.118, 0.116),
			Vector3(0.007, 0.052, 0.009), mat_montura)
		_pieza_caja(cabeza, "GafasPatilla", Vector3(0.086 * lado, 0.126, 0.055),
			Vector3(0.007, 0.007, 0.115), mat_montura)
		var lente := MeshInstance3D.new()
		var lb := BoxMesh.new()
		lb.size = Vector3(0.054, 0.042, 0.004)
		lente.mesh = lb
		lente.material_override = mat_cristal
		lente.position = Vector3(cx, 0.118, 0.114)
		lente.name = "GafasCristal"
		cabeza.add_child(lente)
		_piezas_cara += 1
	_pieza_caja(cabeza, "GafasPuente", Vector3(0.0, 0.124, 0.116),
		Vector3(0.034, 0.008, 0.009), mat_montura)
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


## Textura procedural del traje: fondo oscuro azulado con
## raya diplomática rojiza fina cada 32 px y grano de tela
## determinista (semilla fija: la misma tela en cada run).
func _textura_traje() -> ImageTexture:
	var img := Image.create(256, 256, false, Image.FORMAT_RGB8)
	var rng := RandomNumberGenerator.new()
	rng.seed = 20261222
	for y in 256:
		for x in 256:
			var grano := rng.randf_range(-0.012, 0.012)
			var c := Color(0.075 + grano, 0.070 + grano, 0.095 + grano)
			if x % 32 == 0:
				c = Color(0.30, 0.10, 0.12)
			elif x % 32 == 1:
				c = Color(0.16, 0.08, 0.10)
			img.set_pixel(x, y, c)
	return ImageTexture.create_from_image(img)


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
