class_name UplinkSystem
extends RefCounted
## Sistema de subida — Bloque 008 THE UPLINK (GDD §5).
##
## Logica pura y determinista (sin escena, probada headless). El
## centro de subida es la puerta de la instalacion al exterior:
## una antena que solo puede transmitir cuando el satelite del
## Banco pasa sobre la fortaleza. Tres piezas, ninguna conoce la
## posicion del jugador magicamente:
##
## - VENTANA DE SUBIDA: el paso del satelite abre una ventana
##   de WINDOW_OPEN segundos cada WINDOW_PERIOD segundos (el
##   ciclo arranca abierto). El NUCLEO DE SUBIDA (NodeH) solo
##   acepta el hackeo con la ventana abierta: fuera de ventana
##   el enlace no existe y el nodo ni siquiera responde.
## - HAZ DE SUBIDA: mientras la ventana esta abierta, el haz
##   del enlace barre los sectores de los nodos (B -> D -> F ->
##   H) cambiando cada BEAM_STEP segundos. El sector bajo el
##   haz esta iluminado por el enlace: quien vigila alli
##   (auditores) detecta mejor (vision xBEAM_VISION_MULT). Con
##   la ventana cerrada no hay haz.
## - AUDITORIA: los primeros secuaces del Banco, los
##   AUDITORES, no patrullan a ciegas tras un hackeo: el
##   sistema despacha una auditoria al nodo completado — la
##   posicion DEL NODO, nunca la del jugador — y el auditor
##   asignado va a inspeccionarla durante AUDIT_DURATION
##   segundos. Un nodo nuevo reemplaza la auditoria anterior.
##
## Sin killer en este bloque (el del capitulo es el del 009):
## escapar solo exige el codigo final. Aqui se encuentra la
## GHOST (GDD §3J): el nivel la coloca y la entrega al jugador;
## este sistema solo registra el enlace.

const WINDOW_PERIOD := 40.0
const WINDOW_OPEN := 18.0
const BEAM_STEP := 9.0
const BEAM_SECTORS := ["B", "D", "F", "H"]
## Sector del haz -> zona del Sound Manager donde detecta mejor.
const BEAM_ZONES := {"B": "B", "D": "D", "F": "F", "H": "G"}
const BEAM_VISION_MULT := 1.25
const AUDIT_DURATION := 25.0
const NODES_TOTAL := 4

var _phase := 0.0  # posicion dentro del ciclo de ventana
var _beam_time := 0.0  # tiempo acumulado con la ventana abierta
var _audit_left := 0.0
var audit_position := Vector3.ZERO
var has_audit := false
var audits_dispatched := 0
var nodes_completed := 0
var uplink_armed := false


## La ventana esta abierta en la primera WINDOW_OPEN segundos
## de cada ciclo de WINDOW_PERIOD.
func is_window_open() -> bool:
	return _phase < WINDOW_OPEN


## Segundos hasta que la ventana cambie de estado (se cierre
## si esta abierta; se abra si esta cerrada).
func window_time_left() -> float:
	if is_window_open():
		return WINDOW_OPEN - _phase
	return WINDOW_PERIOD - _phase


## El nucleo de subida solo se hackea con la ventana abierta.
func can_open_uplink() -> bool:
	return is_window_open()


## Sector bajo el haz ahora ("B"/"D"/"F"/"H"), o "" sin haz
## (ventana cerrada).
func beam_sector() -> String:
	if not is_window_open():
		return ""
	var idx := int(_beam_time / BEAM_STEP) % BEAM_SECTORS.size()
	return String(BEAM_SECTORS[idx])


## Zona del mapa bajo el haz ("" si no hay haz).
func beam_zone() -> String:
	var s := beam_sector()
	if s == "":
		return ""
	return String(BEAM_ZONES[s])


## Multiplicador de vision para un vigilante en `zone`: el haz
## ilumina su sector; fuera del haz o sin ventana, x1.0.
func beam_vision_mult(zone: String) -> float:
	if zone != "" and zone == beam_zone():
		return BEAM_VISION_MULT
	return 1.0


## Despacha una auditoria a la posicion de un nodo completado
## (la posicion del nodo, jamas la del jugador). Reemplaza la
## auditoria anterior si la habia. Devuelve la posicion.
func dispatch_audit(node_pos: Vector3) -> Vector3:
	audit_position = node_pos
	has_audit = true
	_audit_left = AUDIT_DURATION
	audits_dispatched += 1
	return audit_position


func audit_time_left() -> float:
	return _audit_left


func set_nodes_completed(n: int) -> void:
	nodes_completed = n
	if n >= NODES_TOTAL:
		uplink_armed = true


func tick(delta: float) -> void:
	_phase = fmod(_phase + delta, WINDOW_PERIOD)
	if is_window_open():
		_beam_time += delta
	if _audit_left > 0.0:
		_audit_left = maxf(_audit_left - delta, 0.0)
		if _audit_left <= 0.0:
			has_audit = false


func summary() -> String:
	var win := "VENTANA ABIERTA %.0fs" % window_time_left() if is_window_open() \
		else "VENTANA CERRADA %.0fs" % window_time_left()
	var beam := beam_sector()
	return "ENLACE %s · HAZ %s · AUDITORIAS %d · SUBIDA %s" % [
		win, beam if beam != "" else "-", audits_dispatched,
		"ARMADA" if uplink_armed else "pendiente"]
