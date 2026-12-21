extends Node3D
## Cuerpo animado del jugador — QUATERNIUS (Paso 4, paso 1:
## conectar la locomoción al jugador; orden de Sr. Stone del
## 2026-12-20). El maniquí de la Universal Animation Library de
## Quaternius (CC0, verificada en LICENCIAS-ACTIVOS.md) sobre el
## esqueleto base del proyecto (53 huesos), conducido por una
## AnimationTree con la máquina de estados probada en
## tools/test_quaternius.gd y alimentada por el estado REAL del
## controlador: la velocidad horizontal efectiva (que ya lleva
## los multiplicadores de salud, bolsa de monedas, carga del
## arma e impulso tras golpe) y las banderas is_crouching /
## is_hiding / in_duct de player_controller.gd.
##
## La FÍSICA no cambia: la cápsula y el controlador quedan
## intactos; este nodo es SOLO visual. Cuelga del nodo «Visual»
## para heredar su rotación (la fija el controlador hacia donde
## camina el modelo) y su visibilidad (la cámara cerrada lo
## oculta, como al maniquí de primitivas).

## INTERRUPTOR DEL CUERPO VISIBLE — UN SOLO LUGAR: con true el
## jugador se ve con el cuerpo Quaternius y el maniquí de
## primitivas (el nodo «Body» que anima infiltrator_visual.gd)
## queda oculto; con false, este nodo se apaga y el maniquí de
## primitivas vuelve tal como estaba, sin tocar nada más.
const USE_QUATERNIUS_BODY := true

const GLB_PATH := "res://assets/animaciones/quaternius/AnimationLibrary_Godot_Standard.glb"
## El origen del jugador es el centro de su cápsula (1,8 m de
## alto), así que el suelo local está a −0,9 m. La instancia
## del .glb se apoya en ese plano, con la compensación vertical
## que fija la prueba de locomoción (tools/test_locomocion.gd):
## pies plantados con tolerancia de −0,05 m.
const SUELO_LOCAL := -0.9
const COMPENSACION_PIES := 0.0
## El .glb de Quaternius trae el frente anatómico del
## maniquí hacia +Z (medido con la sonda de orientación:
## puntera−pie = (0,0,+1) en reposo y durante Walk), pero
## el nodo «Visual» orienta el modelo con el frente hacia
## −Z — la convención del controlador (su −Z sigue a la
## velocidad, dot = 1) y del maniquí de primitivas (la
## mochila va a +Z). Sin compensar, el cuerpo corría de
## espaldas a la dirección de viaje («moonwalk», playtest
## v13 de Sr. Stone, 2026-12-20: dot(frente, velocidad)
## medido = −0,9999). La instancia se gira 180° en ESTE
## único lugar y el frente coincide con el viaje en todos
## los estados; la prueba de locomoción lo verifica.
const ROTACION_FRENTE_GLB := PI
## Sin compensación de agachado: medido con la suela real de
## la malla (vértices posados, tools/test_locomocion.gd), la
## Crouch_Idle de la librería mantiene la suela plantada
## (−0,001 m en su ciclo completo). El origen de los huesos
## del pie engaña en esta postura (la puntera rota y su
## origen baja aunque la suela no), por eso la medición
## oficial es la de los vértices y no la de los huesos.

## Bandas de velocidad horizontal (m/s) que reparten las
## animaciones según la tabla aprobada «NUESTROS NÚMEROS»:
## caminar 2,6 (y sus variantes con penalización) → Walk;
## correr herido 3,6 / correr crítico 3,0 → Jog_Fwd; correr
## sano 4,0 (y el impulso tras golpe, hasta 6,0) → Sprint.
const BANDA_CAMINAR_MAX := 2.85
const BANDA_TROTAR_MAX := 3.75
const VELOCIDAD_QUIETO := 0.15

## Estado de la máquina → animación base de la librería (el
## sufijo «_Loop» se resuelve como en test_quaternius).
## El vault va en TRES FASES (dictado de Sr. Stone 2026-12-21:
## «copia la animación de Dead by Daylight cuando te metes por
## una ventana»): DbD vende el gesto como apoyo de manos en el
## marco → paso del cuerpo y las piernas por el vano → salida
## que absorbe la caída. La librería Standard NO trae un clip
## de vault/climb/step-over (catálogo de 46 clips verificado),
## así que el gesto se compone con sus tres clips de salto —
## Jump_Start (anticipación/apoyo) → Jump (el paso) →
## Jump_Land (la absorción) — repartidos por el progreso real
## del vault. LÍMITE HONESTO: la composición reproduce el
## ritmo del gesto, no el contacto exacto de las manos con el
## marco; el gesto literal espera un clip externo de vault
## (ruta Mixamo de Paso 4). Ver REGLAS-TRAVESIA-Y-
## AGACHARSE-2026-12-21 §2.
const ESTADO_ANIM := {
	"Idle": "Idle",
	"Walk": "Walk",
	"Jog": "Jog_Fwd",
	"Sprint": "Sprint",
	"CrouchIdle": "Crouch_Idle",
	"CrouchFwd": "Crouch_Fwd",
	"VaultStart": "Jump_Start",
	"Vault": "Jump",
	"VaultLand": "Jump_Land",
}

## Cortes de fase del vault sobre su progreso (0..1): apoyo
## hasta el 35 %, paso por el vano hasta el 80 %, salida en
## el último 20 %.
const VAULT_FASE_APOYO := 0.35
const VAULT_FASE_PASO := 0.8

var _playback: AnimationNodeStateMachinePlayback
var _estado := ""
var _cuerpo: Node3D # la instancia del .glb


func _ready() -> void:
	if not USE_QUATERNIUS_BODY:
		visible = false
		set_process(false)
		return
	# El maniquí de primitivas se oculta; no se borra ni se
	# desactiva su script: el interruptor lo devuelve en un paso.
	var primitivas := get_parent().get_node_or_null("Body")
	if primitivas:
		primitivas.visible = false
	var packed := load(GLB_PATH) as PackedScene
	if packed == null:
		push_warning("quaternius_visual: no se pudo cargar " + GLB_PATH)
		return
	_cuerpo = packed.instantiate() as Node3D
	_cuerpo.position.y = SUELO_LOCAL + COMPENSACION_PIES
	_cuerpo.rotation.y = ROTACION_FRENTE_GLB
	add_child(_cuerpo)
	var anim_player := _cuerpo.find_child("AnimationPlayer", true, false) as AnimationPlayer
	if anim_player == null:
		push_warning("quaternius_visual: el .glb no trae AnimationPlayer")
		return
	# Máquina de estados construida en código, como la probada
	# en test_quaternius, con transiciones directas entre todos
	# los estados para que travel() no pase por intermedios.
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
			tr.xfade_time = 0.15
			sm.add_transition(a, b, tr)
	var tree := AnimationTree.new()
	tree.tree_root = sm
	add_child(tree)
	# La ruta al reproductor se calcula con ambos nodos ya
	# dentro del árbol (si no, get_path_to devuelve una ruta
	# inválida), igual que en la prueba de la base.
	tree.anim_player = tree.get_path_to(anim_player)
	tree.active = true
	_playback = tree.get("parameters/playback") as AnimationNodeStateMachinePlayback
	_playback.start("Idle")
	_estado = "Idle"


func _process(_delta: float) -> void:
	if _playback == null:
		return
	var p := _controlador()
	if p == null:
		return
	var destino := _estado_objetivo(p)
	if destino != _estado:
		_playback.travel(destino)
		_estado = destino


## Estado actual de la máquina (lo usa la prueba de locomoción).
func current_state() -> String:
	return _estado


## Los nombres del .glb traen sufijo «_Loop» en varias
## animaciones y el importador de Godot 4.3 los deja sin él;
## se resuelve el nombre real presente en la librería (misma
## regla que en test_quaternius).
func _resolver(anim_player: AnimationPlayer, base: String) -> String:
	if anim_player.has_animation(base):
		return base
	if anim_player.has_animation(base + "_Loop"):
		return base + "_Loop"
	return ""


## El controlador es el primer CharacterBody3D ancestro (el
## jugador); este nodo cuelga de «Visual», hijo del jugador.
func _controlador() -> Node:
	var n := get_parent()
	while n != null:
		if n is CharacterBody3D:
			return n
		n = n.get_parent()
	return null


## Traduce el estado real del controlador al estado de la
## máquina: el conducto es gateo (Crouch_Fwd sostenido), el
## escondite es agachado quieto, el agacharse reparte entre
## Crouch_Idle y Crouch_Fwd según la marcha, y el resto se
## reparte por la velocidad horizontal efectiva.
func _estado_objetivo(p: Node) -> String:
	var vel: Vector3 = p.get("velocity")
	var h := Vector2(vel.x, vel.z).length()
	if bool(p.get("is_vaulting")):
		# El gesto del vault, por fases según su progreso
		# real (ver ESTADO_ANIM): apoyo → paso → salida.
		var progreso := 0.0
		if p.has_method("vault_progress"):
			progreso = float(p.call("vault_progress"))
		if progreso < VAULT_FASE_APOYO:
			return "VaultStart"
		if progreso < VAULT_FASE_PASO:
			return "Vault"
		return "VaultLand"
	if bool(p.get("in_duct")):
		return "CrouchFwd"
	if bool(p.get("is_hiding")):
		return "CrouchIdle"
	if bool(p.get("is_crouching")):
		return "CrouchFwd" if h > VELOCIDAD_QUIETO else "CrouchIdle"
	if h <= VELOCIDAD_QUIETO:
		return "Idle"
	if h < BANDA_CAMINAR_MAX:
		return "Walk"
	if h < BANDA_TROTAR_MAX:
		return "Jog"
	return "Sprint"
