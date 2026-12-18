class_name ProofOfWorkSystem
extends RefCounted
## Sistema de PROOF OF WORK — Bloque 016 (GDD §5).
##
## Logica pura y determinista (sin escena, probada headless).
## Las calderas de hash de la instalacion defienden el bloque
## con RUIDO EXTREMO Y CONSTANTE y CALOR acumulado:
##
## - RUGIDO ROTATIVO: una caldera ruge a la vez, rotando por
##   los sectores B->D->F->H->K cada ROAR_SECONDS. El sector
##   que ruge da COBERTURA SONORA total: los pasos del jugador
##   en ese sector no se emiten (la caldera los tapa) — pero
##   cada rotacion emite su evento en la posicion del nodo de
##   ese sector y el Banco Central investiga el EVENTO, nunca
##   al jugador. Cobertura y peligro a la vez.
## - CALOR: cada nodo completado suma HEAT_PER_NODE y cada
##   explosion HEAT_PER_EXPLOSION; el calor decae despacio
##   (COOLING_RATE por segundo). Si el calor llega a
##   HEAT_MAX, SOBRECALENTAMIENTO: VENTILACION DE EMERGENCIA
##   de VENT_SECONDS durante la que NINGUN nodo responde
##   (can_hack -> false) y el calor cae a HEAT_AFTER_VENT.
## - VENTILACION MANUAL: los controles de caldera bajan el
##   calor VENT_AMOUNT al instante, con enfriamiento global
##   de VENT_COOLDOWN segundos. No actua durante la
##   ventilacion de emergencia ni sin calor que bajar.
## - TEMPORIZADORES AL LIMITE: el nivel fija el time_limit
##   de sus nodos a 28 s (maxima dificultad del Hash Puzzle).
## - Con los 5 nodos completados las calderas quedan
##   ESTABILIZADAS (stabilized): sin calor, sin rugido y sin
##   sobrecalentamiento para el tramo final.
##
## Sin killer: nada de sellado de salida; escapar solo
## exige reconstruir el codigo final de 5 fragmentos.

const SECTORS: Array[String] = ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]
const NODES_TOTAL := 5
const ROAR_SECONDS := 12.0
const HEAT_MAX := 100.0
const HEAT_PER_NODE := 25.0
const HEAT_PER_EXPLOSION := 20.0
const COOLING_RATE := 1.5
const VENT_SECONDS := 10.0
const HEAT_AFTER_VENT := 40.0
const VENT_AMOUNT := 35.0
const VENT_COOLDOWN := 15.0

var heat := 0.0
var nodes_completed := 0
var stabilized := false
var vents_used := 0
var overheats := 0
var roars_started := 0

var _completed: Dictionary = {}
var _roar_index := 0
var _roar_timer := ROAR_SECONDS
var _roar_pending := "NodeB"
var _vent_left := 0.0
var _vent_pending := false
var _vent_cooldown := 0.0


## Sector cuya caldera ruge ahora mismo ("" si estabilizado).
func roaring_sector() -> String:
	if stabilized:
		return ""
	return SECTORS[_roar_index]


## Cobertura sonora: el rugido tapa los pasos en su sector.
func noise_cover(sector: String) -> bool:
	return sector != "" and roaring_sector() == sector


func is_venting() -> bool:
	return _vent_left > 0.0


## Un nodo responde salvo durante la ventilacion de emergencia.
func can_hack(_node_id: String) -> bool:
	return not is_venting()


## Eventos consumibles para el nivel (una sola vez cada uno).
func consume_roar_event() -> String:
	var s := _roar_pending
	_roar_pending = ""
	return s


func consume_vent_event() -> bool:
	var v := _vent_pending
	_vent_pending = false
	return v


func vent_ready() -> bool:
	return _vent_cooldown <= 0.0


func vent_cooldown_left() -> float:
	return _vent_cooldown


## Ventilacion manual: baja el calor al instante. Devuelve
## false si esta estabilizado, ventilando, en enfriamiento
## o no hay calor que bajar.
func vent_heat() -> bool:
	if stabilized or is_venting():
		return false
	if _vent_cooldown > 0.0 or heat <= 0.0:
		return false
	heat = maxf(heat - VENT_AMOUNT, 0.0)
	_vent_cooldown = VENT_COOLDOWN
	vents_used += 1
	return true


func register_node_completed(node_id: String) -> void:
	if _completed.has(node_id):
		return
	_completed[node_id] = true
	nodes_completed += 1
	if nodes_completed >= NODES_TOTAL:
		stabilized = true
		heat = 0.0
		_roar_pending = ""
		return
	_add_heat(HEAT_PER_NODE)


func register_explosion() -> void:
	if stabilized:
		return
	_add_heat(HEAT_PER_EXPLOSION)


func _add_heat(amount: float) -> void:
	if is_venting():
		return
	heat = minf(heat + amount, HEAT_MAX)
	if heat >= HEAT_MAX:
		_vent_left = VENT_SECONDS
		_vent_pending = true
		overheats += 1


func tick(delta: float) -> void:
	if _vent_cooldown > 0.0:
		_vent_cooldown = maxf(_vent_cooldown - delta, 0.0)
	if stabilized:
		return
	if is_venting():
		_vent_left = maxf(_vent_left - delta, 0.0)
		if _vent_left <= 0.0:
			heat = HEAT_AFTER_VENT
		return
	if heat > 0.0:
		heat = maxf(heat - COOLING_RATE * delta, 0.0)
	# Rotacion del rugido: consume el tiempo sin perder resto.
	var remaining := delta
	var guard := 0
	while remaining > 0.0 and guard < 16:
		guard += 1
		if _roar_timer > remaining:
			_roar_timer -= remaining
			remaining = 0.0
		else:
			remaining -= _roar_timer
			_roar_timer = ROAR_SECONDS
			_roar_index = (_roar_index + 1) % SECTORS.size()
			_roar_pending = SECTORS[_roar_index]
			roars_started += 1


func summary() -> String:
	if stabilized:
		return "CALDERAS ESTABILIZADAS · VENTILACIONES %d" % vents_used
	if is_venting():
		return "VENTILANDO %ds · CALOR %d" % [int(ceil(_vent_left)), int(round(heat))]
	return "CALOR %d · RUGIDO %s · VENTILACIONES %d" % [
		int(round(heat)), roaring_sector().trim_prefix("Node"), vents_used]
