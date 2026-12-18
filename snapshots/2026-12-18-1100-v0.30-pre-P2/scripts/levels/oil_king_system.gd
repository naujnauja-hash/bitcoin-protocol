class_name OilKingSystem
extends RefCounted
## Sistema de THE OIL KING — Bloque 009 MONETARY CONTROL (GDD §3K y §5).
##
## Logica pura y determinista (sin escena, probada headless). El
## patriarca de la casa de la energia RACIONA la camara de
## compensacion: congela sectores a voluntad y congelar un sector
## es cortarle la energia — el sector se apaga (sus nodos no
## responden mientras dure el corte) y quien este dentro gana la
## oscuridad a cambio de no poder hackear. Ninguna pieza conoce
## la posicion del jugador magicamente:
##
## - CICLO DE RACIONAMIENTO: los sectores de los nodos (B, D, F
##   y H — el de la consola de liquidacion) rotan en un
##   calendario fijo: cada SLOT_SECONDS se anuncia el siguiente
##   sector (WARN_SECONDS de sellado) y despues queda CONGELADO
##   FREEZE_SECONDS. El calendario es legible: sector_at_slot()
##   dice que sector toca en cada ranura, pasado y futuro.
## - SENSORES DE CONSUMO: cada hackeo completado en un sector
##   con energia es un gasto visible — el sistema despacha al
##   Rey a AUDITAR la posicion DEL NODO en persona (nunca la
##   del jugador). Los picos de consumo falsos (los senuelos
##   del bloque) le venden una auditoria inventada y mandan
##   sobre la auditoria real.
## - CALENDARIO REVELADO: los rompecabezas combinados del
##   bloque (Hash + Routing) revelan su calendario de
##   suministro: al completar un nodo hash y uno routing, el
##   jugador lee que sector se congela y cuando (el HUD lo
##   muestra; sin revelar, solo se ve el sector actual).
## - LA CAIDA es su propio corte devuelto: con los 4 nodos
##   completados, atraerlo a la RESERVA del este (su camara a
##   oscuras, rectangulo de este sistema) y disparar su corte
##   desde la CONSOLA DE LIQUIDACION (el nodo final): queda
##   sellado en la reserva a oscuras y WHO KNOWS WHO pierde el
##   pilar de la energia (Campaign lo registra). Tras su caida
##   la red pasa a MODO MANUAL: el ciclo se detiene y ningun
##   sector vuelve a congelarse en este bloque — los ciclos
##   fijos y predecibles que deja su caida para la campana.

const SECTORS: Array[String] = ["B", "D", "F", "H"]
## Sector -> zona del Sound Manager (el nucleo H vive en el
## salon central G, como en los bloques anteriores).
const SECTOR_ZONES := {"B": "B", "D": "D", "F": "F", "H": "G"}
const NODE_SECTORS := {"NodeB": "B", "NodeD": "D", "NodeF": "F", "NodeH": "H"}
const SLOT_SECONDS := 30.0
const WARN_SECONDS := 5.0
const NODES_TOTAL := 4
## La reserva del este: la camara a oscuras del Rey (sala D).
const RESERVE_RECT := Rect2(10.5, -28.5, 18.0, 12.0)
const DARK_CONCEALMENT := 0.15

var _slot_time := 0.0  # tiempo dentro de la ranura actual
var _slot_index := 0  # ranura actual del calendario
var calendar_revealed := false
var _hash_done := false
var _routing_done := false
var nodes_completed := 0
var settlement_ready := false
var audit_position := Vector3.ZERO
var has_audit := false
var audits_dispatched := 0
var spike_active := false
var spike_position := Vector3.ZERO
var spikes_planted := 0
var defeated := false
var manual_mode := false


## Sector que toca en la ranura `i` del calendario (fijo y
## legible: B -> D -> F -> H -> B ...).
static func sector_at_slot(i: int) -> String:
	return SECTORS[((i % SECTORS.size()) + SECTORS.size()) % SECTORS.size()]


func current_sector() -> String:
	return sector_at_slot(_slot_index)


func next_sector() -> String:
	return sector_at_slot(_slot_index + 1)


## La ranura anuncia primero (WARN_SECONDS de sellado) y
## despues congela el resto de la ranura.
func is_sealing(sector: String) -> bool:
	return not defeated and sector == current_sector() and _slot_time < WARN_SECONDS


func is_frozen(sector: String) -> bool:
	if defeated or manual_mode:
		return false
	return sector == current_sector() and _slot_time >= WARN_SECONDS


## Segundos hasta el fin de la ranura (cambio de sector).
func slot_time_left() -> float:
	return SLOT_SECONDS - _slot_time


## Un nodo responde solo si su sector tiene energia.
func can_hack(node_id: String) -> bool:
	var sector := String(NODE_SECTORS.get(node_id, ""))
	if sector == "":
		return true
	return not is_frozen(sector)


func sector_of_node(node_id: String) -> String:
	return String(NODE_SECTORS.get(node_id, ""))


## La oscuridad del sector congelado tapa al jugador (pero su
## nodo no responde: es el precio del corte).
func darkness_concealment(sector: String) -> float:
	return DARK_CONCEALMENT if is_frozen(sector) else 0.0


## Los hackeos alimentan los sensores de consumo: el Rey va a
## auditar la posicion DEL NODO completado. Los tipos hash y
## routing juntos revelan el calendario de suministro.
func register_node_completed(node_id: String, node_pos: Vector3, puzzle_type: String) -> void:
	nodes_completed += 1
	if puzzle_type == "hash":
		_hash_done = true
	elif puzzle_type == "transaction_routing":
		_routing_done = true
	if _hash_done and _routing_done:
		calendar_revealed = true
	audit_position = node_pos
	has_audit = true
	audits_dispatched += 1
	if nodes_completed >= NODES_TOTAL:
		settlement_ready = true


## Pico de consumo falso: el senuelo le vende al Rey una
## auditoria inventada en esa posicion; manda sobre la real.
func place_consumption_spike(pos: Vector3) -> void:
	spike_position = pos
	spike_active = true
	spikes_planted += 1


func clear_spike() -> void:
	spike_active = false


## Objetivo del Rey: el pico falso manda; despues la auditoria
## del ultimo nodo; sin nada, patrulla su camara.
func king_target() -> Dictionary:
	if defeated:
		return {"has_target": false, "position": Vector3.ZERO, "source": "none"}
	if spike_active:
		return {"has_target": true, "position": spike_position, "source": "spike"}
	if has_audit:
		return {"has_target": true, "position": audit_position, "source": "audit"}
	return {"has_target": false, "position": Vector3.ZERO, "source": "none"}


static func is_in_reserve(pos: Vector3) -> bool:
	return RESERVE_RECT.has_point(Vector2(pos.x, pos.z))


static func reserve_center() -> Vector3:
	return Vector3(19.5, 0, -22.5)


## El corte de liquidacion solo se puede disparar con los 4
## nodos completados y el Rey dentro de su reserva.
func can_settle(king_pos: Vector3) -> bool:
	return settlement_ready and not defeated and is_in_reserve(king_pos)


## Dispara su propio corte desde la consola: el Rey queda
## sellado en la reserva a oscuras. Devuelve el pilar perdido
## por WHO KNOWS WHO ("energia") o "" si no se pudo.
func settle(king_pos: Vector3) -> String:
	if not can_settle(king_pos):
		return ""
	defeated = true
	manual_mode = true
	spike_active = false
	has_audit = false
	return "energia"


func tick(delta: float) -> void:
	if defeated or manual_mode:
		return
	_slot_time += delta
	while _slot_time >= SLOT_SECONDS:
		_slot_time -= SLOT_SECONDS
		_slot_index += 1


func summary() -> String:
	if defeated:
		return "RED EN MODO MANUAL · REY SELLADO EN LA RESERVA"
	var state := "SELLANDO" if is_sealing(current_sector()) else "CONGELADO"
	return "SECTOR %s %s (%.0fs) · SIGUIENTE %s · CALENDARIO %s · AUDITORIAS %d · LIQUIDACION %s" % [
		current_sector(), state, slot_time_left(), next_sector(),
		"REVELADO" if calendar_revealed else "oculto",
		audits_dispatched,
		"LISTA" if settlement_ready else "pendiente"]
