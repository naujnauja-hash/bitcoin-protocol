class_name DecisionChamberSystem
extends RefCounted
## Sistema de THE DECISION CHAMBER — Bloque 018 (GDD §3K y §5).
##
## Logica pura y determinista (sin escena, probada headless).
## Capitulo doble EN SECUENCIA del poder visible: primero
## THE TECHNOCRAT (el operador, el que redacta) y despues
## THE PRESIDENT (el firmante, el que firma). Uno no entra
## sin la caida del otro.
##
## --- EL TECNOCRATA (poder visible, no electo) ---
## - REESCRIBE LA CAMARA cada REWRITE_INTERVAL (20 s): un
##   evento de reescritura consumible por el nivel, en
##   rotacion fija de efectos implementables con la
##   infraestructura existente:
##     1. "node_deny": deniega temporalmente el sector de
##        un nodo en rotacion B->D->F->H->K durante
##        NODE_DENY_SECONDS (can_hack falso, estilo
##        FreezeSystem del 013).
##     2. "door_lock": el nivel re-sella una puerta de
##        persecucion durante DOOR_LOCK_SECONDS (8 s) con
##        el lock_for del Protocol Loop (§3I).
##     3. "timer_cut": el nivel acorta el temporizador del
##        nodo en hackeo (TIMER_CUT_SECONDS), si lo hay.
## - DETECTA CON RETARDO DE TRAMITE: el nivel registra
##   eventos/posiciones del jugador y el sistema solo los
##   hace "conocibles" DELAY_SECONDS despues (known_position
##   devuelve la posicion pasada mas reciente ya tramitada,
##   nunca la actual).
## - 3 TERMINALES DE GESTION (controles "blind"): cada
##   canal cegado suma +BLIND_BONUS_SECONDS (8 s) de retardo
##   al intervalo de reescritura. Con los 3 canales cegados
##   el Tecnocrata DESCIENDE en persona (technocrat_descended)
##   a su mesa de operador.
## - SU CAIDA (sistemica): con el descendido, el jugador
##   activa el control de su silla/mesa (kind "chair") y la
##   caida se registra: pilar "operador". Sin su caida NO
##   entra el Presidente y el panel del codigo final NO
##   responde (can_reconstruct_code falso: la camara se
##   reescribe).
##
## --- EL PRESIDENTE (magnate ficticio hecho presidente) ---
## - Entra SOLO tras la caida del Tecnocrata
##   (president_entered).
## - CICLO DE FIRMA: cada SIGN_INTERVAL se sienta a firmar
##   durante SIGN_SECONDS (is_signing). Si la firma se
##   COMPLETA, promulga una medida: sella un sector en
##   rotacion B->D->F->H->K durante SEAL_SECONDS
##   (can_hack falso para ese nodo, estilo FreezeSystem) y
##   el nivel consume el evento con consume_measure_event.
## - Una firma se INTERRUMPE si el nivel reporta un ruido
##   fuerte (intensidad >= NOISE_INTERRUPT_INTENSITY) a
##   <= NOISE_INTERRUPT_RANGE del Presidente mientras firma
##   (report_noise), o un control de interrupcion
##   (interrupt_signature): la medida se ANULA.
## - SU CAIDA: al reconstruir el jugador el codigo final
##   (promulgar su propia decision) el Presidente cae:
##   pilar "firmante" (defeat_president_by_code) y la
##   salida se abre. La salida exige Tecnocrata caido +
##   codigo reconstruido.

const REWRITE_INTERVAL := 20.0
const BLIND_BONUS_SECONDS := 8.0
const CHANNELS_TOTAL := 3
const DELAY_SECONDS := 5.0
const NODE_DENY_SECONDS := 12.0
const DOOR_LOCK_SECONDS := 8.0
const TIMER_CUT_SECONDS := 5.0
const SIGN_INTERVAL := 22.0
const SIGN_SECONDS := 8.0
const SEAL_SECONDS := 18.0
const NOISE_INTERRUPT_INTENSITY := 0.7
const NOISE_INTERRUPT_RANGE := 14.0
const SECTORS: Array[String] = ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]
const REWRITE_EFFECTS: Array[String] = ["node_deny", "door_lock", "timer_cut"]

var channels_blinded := 0
var technocrat_descended := false
var technocrat_defeated := false
var president_entered := false
var president_defeated := false
var rewrites_applied := 0
var signatures_completed := 0
var signatures_interrupted := 0
var measures_promulgated := 0

var _blinded: Dictionary = {}
var _time := 0.0
var _rewrite_timer := REWRITE_INTERVAL
var _rewrite_pending: Dictionary = {}
var _effect_index := 0
var _deny_sector := ""
var _deny_left := 0.0
var _deny_rotation := 0
var _events: Array = []  # {pos, time} — tramites en curso
var _sign_phase := "absent"  # absent | waiting | signing
var _sign_timer := SIGN_INTERVAL
var _seal_sector := ""
var _seal_left := 0.0
var _seal_rotation := 0
var _measure_pending := ""


# --- El Tecnocrata: canales, retardo y reescritura ---------------------------

func effective_rewrite_interval() -> float:
	return REWRITE_INTERVAL + float(channels_blinded) * BLIND_BONUS_SECONDS


func rewrite_time_left() -> float:
	return _rewrite_timer


## Cegar un canal de gestion (terminal "blind"): cada canal
## suma +8 s al intervalo de reescritura. Con los 3, el
## Tecnocrata desciende en persona a su mesa.
func blind_channel(channel_id: String) -> bool:
	if technocrat_defeated or _blinded.has(channel_id):
		return false
	if channels_blinded >= CHANNELS_TOTAL:
		return false
	_blinded[channel_id] = true
	channels_blinded += 1
	if channels_blinded >= CHANNELS_TOTAL:
		technocrat_descended = true
	return true


func all_channels_blinded() -> bool:
	return channels_blinded >= CHANNELS_TOTAL


## El nivel registra cada accion/posicion del jugador como
## un tramite que pasa por la mesa del Tecnocrata.
func register_event(pos: Vector3) -> void:
	_events.append({"pos": pos, "time": _time})


## Posicion PASADA ya tramitada (edad >= DELAY_SECONDS): la
## mas reciente de las tramitadas. Nunca la posicion actual.
func known_position() -> Vector3:
	var best := Vector3.ZERO
	var best_time := -1.0
	for e in _events:
		var t := float(e["time"])
		if _time - t >= DELAY_SECONDS and t > best_time:
			best_time = t
			best = e["pos"]
	return best


func has_known_position() -> bool:
	for e in _events:
		if _time - float(e["time"]) >= DELAY_SECONDS:
			return true
	return false


## Evento de reescritura consumible por el nivel (una sola
## vez). Diccionario vacio si no hay ninguno pendiente.
func consume_rewrite_event() -> Dictionary:
	var ev := _rewrite_pending
	_rewrite_pending = {}
	return ev


## Sector denegado ahora por una reescritura ("" si ninguno).
func denied_sector() -> String:
	return _deny_sector if _deny_left > 0.0 else ""


## La caida sistemica del Tecnocrata: solo con el descendido
## (los 3 canales cegados) y el control de su silla. Devuelve
## el pilar perdido ("operador") o "" si no procede.
func defeat_technocrat() -> String:
	if technocrat_defeated or not technocrat_descended:
		return ""
	technocrat_defeated = true
	president_entered = true
	_sign_phase = "waiting"
	_sign_timer = SIGN_INTERVAL
	_rewrite_pending = {}
	return "operador"


func can_defeat_technocrat() -> bool:
	return technocrat_descended and not technocrat_defeated


## Sin la caida del Tecnocrata el panel del codigo final no
## responde: la camara se reescribe.
func can_reconstruct_code() -> bool:
	return technocrat_defeated


# --- El Presidente: ciclo de firma y medidas ---------------------------------

func is_signing() -> bool:
	return _sign_phase == "signing"


func sign_time_left() -> float:
	return _sign_timer if _sign_phase == "signing" else 0.0


func next_sign_in() -> float:
	return _sign_timer if _sign_phase == "waiting" else 0.0


## Sector sellado ahora por una medida promulgada.
func sealed_sector() -> String:
	return _seal_sector if _seal_left > 0.0 else ""


## Medida promulgada consumible por el nivel ("" si ninguna).
func consume_measure_event() -> String:
	var s := _measure_pending
	_measure_pending = ""
	return s


## Ruido reportado por el nivel: si el Presidente esta
## firmando y el ruido es fuerte (>= 0.7) y cercano
## (<= 14 m de el), la firma se interrumpe y la medida se
## anula. Devuelve true si interrumpio.
func report_noise(intensity: float, distance_to_president: float) -> bool:
	if not is_signing():
		return false
	if intensity < NOISE_INTERRUPT_INTENSITY:
		return false
	if distance_to_president > NOISE_INTERRUPT_RANGE:
		return false
	return interrupt_signature()


## Interrupcion por control/senuelo: anula la firma en curso.
func interrupt_signature() -> bool:
	if not is_signing():
		return false
	_sign_phase = "waiting"
	_sign_timer = SIGN_INTERVAL
	signatures_interrupted += 1
	return true


## Su caida: el jugador promulga su propia decision
## (reconstruye el codigo final) y el Presidente cae.
## Devuelve el pilar perdido ("firmante") o "".
func defeat_president_by_code() -> String:
	if president_defeated or not president_entered:
		return ""
	president_defeated = true
	_sign_phase = "absent"
	_seal_left = 0.0
	_seal_sector = ""
	return "firmante"


# --- Comun -------------------------------------------------------------------

## Un nodo responde al hackeo salvo que el Tecnocrata lo
## haya denegado por reescritura o una medida del Presidente
## haya sellado su sector.
func can_hack(node_id: String) -> bool:
	if denied_sector() == node_id:
		return false
	if sealed_sector() == node_id:
		return false
	return true


func tick(delta: float) -> void:
	_time += delta
	if _deny_left > 0.0:
		_deny_left = maxf(_deny_left - delta, 0.0)
		if _deny_left <= 0.0:
			_deny_sector = ""
	if _seal_left > 0.0:
		_seal_left = maxf(_seal_left - delta, 0.0)
		if _seal_left <= 0.0:
			_seal_sector = ""
	# Reescritura del Tecnocrata (solo mientras siga en pie).
	if not technocrat_defeated:
		_rewrite_timer -= delta
		if _rewrite_timer <= 0.0:
			_rewrite_timer += effective_rewrite_interval()
			_apply_rewrite()
	# Ciclo de firma del Presidente.
	if president_entered and not president_defeated:
		_sign_timer -= delta
		if _sign_timer <= 0.0:
			if _sign_phase == "waiting":
				_sign_phase = "signing"
				_sign_timer = SIGN_SECONDS
			elif _sign_phase == "signing":
				_promulgate()


func _apply_rewrite() -> void:
	var effect: String = REWRITE_EFFECTS[_effect_index % REWRITE_EFFECTS.size()]
	_effect_index += 1
	rewrites_applied += 1
	var sector := ""
	if effect == "node_deny":
		sector = SECTORS[_deny_rotation % SECTORS.size()]
		_deny_rotation += 1
		_deny_sector = sector
		_deny_left = NODE_DENY_SECONDS
	_rewrite_pending = {"kind": effect, "sector": sector,
		"door_lock_seconds": DOOR_LOCK_SECONDS,
		"timer_cut_seconds": TIMER_CUT_SECONDS}


func _promulgate() -> void:
	signatures_completed += 1
	measures_promulgated += 1
	_seal_sector = SECTORS[_seal_rotation % SECTORS.size()]
	_seal_rotation += 1
	_seal_left = SEAL_SECONDS
	_measure_pending = _seal_sector
	_sign_phase = "waiting"
	_sign_timer = SIGN_INTERVAL


func summary() -> String:
	if president_defeated:
		return "PODER VISIBLE CAIDO · REESCRITURAS %d · FIRMAS %d/%d" % [
			rewrites_applied, signatures_completed, signatures_interrupted]
	if technocrat_defeated:
		var seal := sealed_sector()
		return "PRESIDENTE EN LA CAMARA · FIRMA EN %ds%s · MEDIDAS %d" % [
			int(ceil(_sign_timer)), (" · SELLADO " + seal.trim_prefix("Node")) if seal != "" else "",
			measures_promulgated]
	if technocrat_descended:
		return "TECNOCRATA DESCENDIDO · CANALES %d/3 · SU SILLA LE ESPERA" % channels_blinded
	return "CANALES %d/3 · REESCRITURA EN %ds (+%ds POR CANAL)" % [
		channels_blinded, int(ceil(_rewrite_timer)),
		int(channels_blinded * BLIND_BONUS_SECONDS)]
