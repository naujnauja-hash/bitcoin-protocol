class_name ArmsBrokerSystem
extends RefCounted
## Sistema de THE ARMS BROKER — Bloque 012 THE BOARDROOM (GDD §3K y §5).
##
## Logica pura y determinista (sin escena, probada headless). El
## patriarca de la casa de las armas no caza con los pies: caza
## con EL EXPEDIENTE DE AUTORIZACION — un dossier que crece con
## cada alarma, cada ruido fuerte, cada avistamiento y cada
## hackeo del nivel (se alimenta de lo que el nivel registra).
## Su pelea no empieza cuando lo ves: empieza con el primer
## ruido que haces. Tu sigilo es su barra de vida al reves.
##
## - EXPEDIENTE (0..100): nodo completado +20, explosion +20,
##   arma disparada +15, reporte de auditor +15. Niveles de
##   autorizacion: BAJO (<40) sus Auditores solo patrullan;
##   MEDIO (40-69) los Auditores pueden INSPECCIONAR (van a los
##   nodos completados) y el Broker acelera; ALTO (>=70) entra
##   EL EN PERSONA: se despliega hacia la ultima posicion
##   conocida por su expediente (la posicion DEL NODO o del
##   reporte, nunca la actual del jugador) y sus refuerzos
##   quedan autorizados.
## - TRITURADORAS: las estaciones del piso destruyen parte del
##   expediente (-30) con enfriamiento global: jugar limpio y
##   borrar el rastro es la contra-jugada del jugador.
## - CONVOCATORIA: una estacion de convocatoria le vende al
##   Broker una reunion urgente en esa posicion — su objetivo
##   pasa a ser ese punto y manda sobre la auditoria. Es la
##   forma de atraerlo donde el jugador quiere.
## - LA CAIDA es el entorno ceremonial: con los 4 nodos
##   completados, atraerlo a la SALA DE PANICO del este (sala D,
##   rectangulo de este sistema) y SELLARLA desde su control:
##   queda incapacitado permanente y WHO KNOWS WHO pierde el
##   pilar de las armas (Campaign lo registra). Sin su caida
##   la salida no se abre tras reconstruir el codigo.

const NODES_TOTAL := 4
const DOSSIER_MAX := 100
const TIER_MEDIUM := 40
const TIER_HIGH := 70
const EVENT_VALUES := {
	"node": 20, "explosion": 20, "weapon": 15, "auditor_report": 15,
}
const SHRED_AMOUNT := 30
const SHRED_COOLDOWN := 20.0
## La sala de panico ceremonial: la camara sellable del este (sala D).
const PANIC_RECT := Rect2(10.5, -28.5, 18.0, 12.0)

var dossier := 0
var nodes_completed := 0
var board_armed := false
var audit_position := Vector3.ZERO
var has_audit := false
var audits_dispatched := 0
var summon_active := false
var summon_position := Vector3.ZERO
var summons_used := 0
var shreds_used := 0
var defeated := false
var _shred_cooldown := 0.0


## Nivel de autorizacion del expediente: 0 bajo, 1 medio, 2 alto.
func tier() -> int:
	if dossier >= TIER_HIGH:
		return 2
	if dossier >= TIER_MEDIUM:
		return 1
	return 0


func tier_name() -> String:
	match tier():
		2:
			return "ALTO"
		1:
			return "MEDIO"
		_:
			return "BAJO"


## Expediente medio: los Auditores dejan de solo patrullar y
## pasan a inspeccionar los nodos completados.
func auditors_can_inspect() -> bool:
	return tier() >= 1 and not defeated


## Expediente alto: el Broker entra en persona y sus refuerzos
## quedan autorizados.
func broker_deployed() -> bool:
	return tier() >= 2 and not defeated


func reinforcements_authorized() -> bool:
	return broker_deployed()


## El expediente crece con lo que el nivel registra. Devuelve
## el nivel de autorizacion tras el evento.
func register_event(kind: String) -> int:
	if defeated:
		return tier()
	dossier = mini(dossier + int(EVENT_VALUES.get(kind, 0)), DOSSIER_MAX)
	return tier()


## Un hackeo completado es la entrada mas pesada del expediente:
## el Broker anota la posicion DEL NODO (nunca la del jugador)
## y, con expediente medio, un Auditor va a inspeccionarlo.
func register_node_completed(node_id: String, node_pos: Vector3) -> void:
	nodes_completed += 1
	register_event("node")
	audit_position = node_pos
	has_audit = true
	audits_dispatched += 1
	if nodes_completed >= NODES_TOTAL:
		board_armed = true


## Trituradora de expedientes: destruye SHRED_AMOUNT del
## dossier. Falla con el enfriamiento global activo o sin
## nada que triturar.
func shred() -> bool:
	if defeated or _shred_cooldown > 0.0 or dossier <= 0:
		return false
	dossier = maxi(dossier - SHRED_AMOUNT, 0)
	_shred_cooldown = SHRED_COOLDOWN
	shreds_used += 1
	return true


func shred_ready() -> bool:
	return _shred_cooldown <= 0.0


## Convocatoria: le vende al Broker una reunion urgente en
## `pos`; su objetivo pasa a ser ese punto.
func summon(pos: Vector3) -> void:
	if defeated:
		return
	summon_position = pos
	summon_active = true
	summons_used += 1


func clear_summon() -> void:
	summon_active = false


## Objetivo del Broker: solo actua en persona con el expediente
## ALTO. La convocatoria manda; despues, la auditoria del
## ultimo nodo completado. Sin objetivo, patrulla su sala.
func broker_target() -> Dictionary:
	if not broker_deployed():
		return {"has_target": false, "position": Vector3.ZERO, "source": "none"}
	if summon_active:
		return {"has_target": true, "position": summon_position, "source": "summon"}
	if has_audit:
		return {"has_target": true, "position": audit_position, "source": "audit"}
	return {"has_target": false, "position": Vector3.ZERO, "source": "none"}


static func is_in_panic_room(pos: Vector3) -> bool:
	return PANIC_RECT.has_point(Vector2(pos.x, pos.z))


static func panic_room_center() -> Vector3:
	return Vector3(19.5, 0, -22.5)


## El sellado de la sala de panico solo se puede disparar con
## los 4 nodos completados y el Broker dentro de la sala.
func can_seal(broker_pos: Vector3) -> bool:
	return board_armed and not defeated and is_in_panic_room(broker_pos)


## Sella la sala de panico con el Broker dentro: queda
## incapacitado permanente. Devuelve el pilar perdido por
## WHO KNOWS WHO ("armas") o "" si no se pudo.
func seal(broker_pos: Vector3) -> String:
	if not can_seal(broker_pos):
		return ""
	defeated = true
	summon_active = false
	has_audit = false
	return "armas"


func tick(delta: float) -> void:
	if _shred_cooldown > 0.0:
		_shred_cooldown = maxf(_shred_cooldown - delta, 0.0)


func summary() -> String:
	if defeated:
		return "BROKER SELLADO EN LA SALA DE PANICO · PILAR ARMAS PERDIDO"
	return "EXPEDIENTE %d/100 (%s) · AUDITORIAS %d · TRITURADAS %d · SALA %s" % [
		dossier, tier_name(), audits_dispatched, shreds_used,
		"LISTA" if board_armed else "pendiente"]
