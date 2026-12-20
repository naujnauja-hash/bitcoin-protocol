class_name ExtractionGate
extends Node3D
## Punto de extracción y fase de presión — Etapa 2 del Bloque 001
## (diseño del mapa §4.9 y §5.6; diseño de HUD §2.10).
##
## La salida del Bloque 001 NO es el portal del este: el portal da
## a la ESCLUSA de la Zona K y el bloque solo se completa al
## cruzar la esclusa (≈20 m) hasta el PUNTO DE EXTRACCIÓN del
## muro exterior este (+50, 0). La geometría del punto (marco,
## panel, luz y zona) la construye el builder desde la Etapa 1;
## este sistema es su LÓGICA:
##
##  - INACTIVO hasta que el código final se reconstruye: entrar
##    antes en la esclusa es legal, inútil y patrullado por el
##    Guardian — la zona de extracción no completa nada.
##  - Al activarse, su puerta se abre (el panel sube, como el
##    portal), el resplandor se enciende y su luz pasa a naranja.
##  - LA FASE DE PRESIÓN (sin temporizador de muerte — la
##    reconversión del Endgame Collapse adoptado): al completarse
##    el último nodo, el Banco pasa a SEARCH SOSTENIDO sobre el
##    sector de la salida (el portal, un sector que el Banco
##    conoce, no la posición del jugador: nadie gana magia); al
##    INICIARSE la reconstrucción, el Director ejecuta UNA
##    escalada de contención: sella UNA puerta de la cáscara y
##    el Guardian se fija en la esclusa. La presión escala; no
##    cuenta atrás hasta matar a nadie.
##
## La puerta sellada es la F<->J (`puerta_sellable_f_j`): es una
## puerta de la cáscara y NO es la esclusa ni ninguno de sus dos
## accesos (el portal y la antesala de K), que quedan siempre
## abiertos — la esclusa conserva siempre dos accesos (§4.9).
## El sello es electrónico y dura el resto del bloque para el
## jugador; el Banco la fuerza en sus 4,0 s de sellable, como
## siempre: sellar corta un atajo, no encierra a nadie.
##
## Construcción modular (orden de producción del Bloque 001):
## todos los valores viven AQUÍ; el nivel solo coloca el sistema
## sobre el nodo del builder, mueve su ciclo y ejecuta los dos
## momentos de la fase de presión.

## El punto de extracción del diseño, en el muro exterior este.
const DESIGN_POSITION := Vector3(50, 0, 0)
## El sector de la salida que el Banco vigila en SEARCH sostenido:
## el portal del este (27,2, 0), en la zona E (§4.9).
const EXIT_SECTOR_POSITION := Vector3(27.2, 0, 0)
## La puerta de la cáscara que el Director sella en la escalada
## (§4.9; qué puerta sella es variable de diseño, §7 del mapa).
const SEALED_DOOR_ID := "puerta_sellable_f_j"
## El sello dura el resto del bloque (contención, no sentencia:
## sin temporizador de muerte en ninguna dirección).
const SEAL_LOCK_SECONDS := 9999.0
## El puesto de la esclusa donde el Guardian se fija (§4.6).
const AIRLOCK_POST := Vector3(40, 2.3, -2)
## Apertura de la puerta de extracción: el panel sube hasta esta
## altura, a la misma velocidad que el panel del portal.
const DOOR_OPEN_HEIGHT := 6.8
const DOOR_RISE_SPEED := 1.6

## La extracción ya acepta al jugador (código reconstruido).
var is_active := false
## Salida confirmada a sabiendas (Etapa 4, propuesta de
## escondites aprobada 2026-12-20): el nivel puede RETENER la
## primera llegada al punto si quedan piezas de LA HALVIN-GUN
## sin recoger — avisa y exige una confirmación deliberada.
## Este sistema solo guarda el hecho; qué retiene y qué avisa
## lo decide el nivel (gancho _extraction_departure_blocked).
var departure_confirmed := false
## Momento 1 cumplido: SEARCH sostenido del Banco en marcha.
var pressure_started := false
## Momento 2 cumplido: la escalada de contención ya se ejecutó
## (es UNA sola: no se repite si la reconstrucción se reabre).
var escalation_done := false
## Id de la puerta sellada por la escalada ("" si ninguna).
var sealed_door_id := ""

var _panel: Node3D = null
var _shape: CollisionShape3D = null
var _glow: Node3D = null
var _light: OmniLight3D = null


## Enlaza el sistema con la geometría que el builder dejó en el
## nodo ExtractionPoint (panel, forma de su puerta, resplandor
## y luz). Sin ese nodo el sistema queda inerte y el nivel lo
## dice: la extracción no existe en ese bloque.
func bind_gate(gate_node: Node3D) -> bool:
	if gate_node == null:
		return false
	_panel = gate_node.get_node_or_null("ExtractionPanel") as Node3D
	_shape = gate_node.get_node_or_null(
		"ExtractionDoorBody/ExtractionDoorShape") as CollisionShape3D
	_glow = gate_node.get_node_or_null("ExtractionGlow") as Node3D
	_light = gate_node.get_node_or_null("ExtractionLight") as OmniLight3D
	return _panel != null and _shape != null


## Activa la extracción (el código final se reconstruyó): la
## puerta empieza a abrirse en tick() y el resplandor se
## enciende. Solo la primera vez cuenta.
func activate() -> bool:
	if is_active:
		return false
	is_active = true
	if _glow:
		_glow.visible = true
	if _light:
		_light.light_color = Color(1.0, 0.55, 0.1)
		_light.light_energy = 3.0
	return true


## La confirmación deliberada de salida (segunda acción del
## jugador tras el aviso): una sola vez, no se deshace.
func confirm_departure() -> bool:
	if departure_confirmed:
		return false
	departure_confirmed = true
	return true


## Ciclo de la puerta: abierta la extracción, el panel sube
## hasta DOOR_OPEN_HEIGHT y su forma lo sigue (como el portal).
func tick(delta: float) -> void:
	if not is_active or _panel == null:
		return
	if _panel.position.y < DOOR_OPEN_HEIGHT:
		_panel.position.y = minf(
			_panel.position.y + delta * DOOR_RISE_SPEED,
			DOOR_OPEN_HEIGHT)
		if _shape:
			_shape.position.y = _panel.position.y


## La escalada de contención sella UNA puerta: la cierra y la
## bloquea electrónicamente para el jugador por el resto del
## bloque. El Banco la fuerza igual tras su retardo de sellable.
func seal_door(door: ChaseDoor) -> bool:
	if door == null or escalation_done:
		return false
	door.set_closed(true)
	door.lock_for(SEAL_LOCK_SECONDS)
	sealed_door_id = door.door_id
	escalation_done = true
	return true
