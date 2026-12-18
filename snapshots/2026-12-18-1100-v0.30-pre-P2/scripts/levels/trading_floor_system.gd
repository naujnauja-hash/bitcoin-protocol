class_name TradingFloorSystem
extends RefCounted
## Sistema de THE TRADING FLOOR — Bloque 011 (GDD §5).
##
## Logica pura y determinista (sin escena, probada headless).
## El piso de operaciones algoritmicas abandonado sigue sonando:
## pantallas, alarmas y timbres disparan un CAOS SONORO ciclico
## que el Banco Central escucha como cualquier otro ruido — va a
## investigar la posicion DEL EVENTO, nunca la del jugador.
##
## - CICLO DE CAOS: cada RING_INTERVAL segundos suena un sector
##   (rotacion fija B->D->F->H) durante RING_DURATION segundos.
##   El nivel consume el evento de timbre (consume_bell_event)
##   y lo emite por el Sound Manager en la posicion del nodo
##   del sector: el Banco investiga ese punto.
## - COBERTURA SONORA: mientras un sector suena, el ruido del
##   jugador cerca de ese sector queda TAPADO por el caos
##   (is_masked): moverse al ritmo de los timbres es la
##   herramienta de sigilo del bloque.
## - DISTRACCION: las consolas del piso venden una campana
##   falsa en un sector lejano (start_distraction): su timbre
##   suena DISTRACTION_SECONDS y manda sobre el ciclo normal
##   mientras dura. Enfriamiento global entre distracciones.
##
## Con los 4 nodos completados el piso queda intervenido
## (floor_armed) y el codigo final puede reconstruirse: este
## bloque no tiene killer, la salida solo exige el codigo.

const SECTORS: Array[String] = ["NodeB", "NodeD", "NodeF", "NodeH"]
const RING_INTERVAL := 14.0
const RING_DURATION := 6.0
const DISTRACTION_SECONDS := 8.0
const DISTRACTION_COOLDOWN := 10.0
const MASK_RADIUS := 12.0
const NODES_TOTAL := 4

var _cycle_timer := 0.0
var _ring_left := 0.0
var _ring_sector := ""
var _rotation := 0
var _bell_pending := ""
var _distraction_sector := ""
var _distraction_left := 0.0
var _distraction_cooldown := 0.0
var nodes_completed := 0
var floor_armed := false
var bells_rung := 0
var distractions_used := 0


## Sector que suena ahora: la distraccion manda sobre el ciclo.
func ringing_sector() -> String:
	if _distraction_left > 0.0:
		return _distraction_sector
	return _ring_sector


func is_ringing(sector: String) -> bool:
	return ringing_sector() == sector and sector != ""


func ring_time_left() -> float:
	if _distraction_left > 0.0:
		return _distraction_left
	return _ring_left


## El nivel llama a esto cada tick: si devuelve un sector, debe
## emitir el timbre en la posicion de ese nodo (una sola vez).
func consume_bell_event() -> String:
	var s := _bell_pending
	_bell_pending = ""
	return s


## Cobertura sonora: el caos tapa al jugador si el sector que
## suena es el suyo (el nivel traduce posicion -> sector).
func is_masked(player_sector: String) -> bool:
	return player_sector != "" and is_ringing(player_sector)


## Distraccion: campana falsa en `sector` durante
## DISTRACTION_SECONDS. Falla si hay otra distraccion activa
## o el enfriamiento global no ha terminado.
func start_distraction(sector: String) -> bool:
	if not SECTORS.has(sector):
		return false
	if _distraction_left > 0.0 or _distraction_cooldown > 0.0:
		return false
	if is_ringing(sector):
		return false
	_distraction_sector = sector
	_distraction_left = DISTRACTION_SECONDS
	_distraction_cooldown = DISTRACTION_SECONDS + DISTRACTION_COOLDOWN
	_bell_pending = sector
	bells_rung += 1
	distractions_used += 1
	return true


func distraction_ready() -> bool:
	return _distraction_left <= 0.0 and _distraction_cooldown <= 0.0


func register_node_completed(_node_id: String) -> void:
	nodes_completed += 1
	if nodes_completed >= NODES_TOTAL:
		floor_armed = true


func tick(delta: float) -> void:
	if _distraction_cooldown > 0.0:
		_distraction_cooldown = maxf(_distraction_cooldown - delta, 0.0)
	if _distraction_left > 0.0:
		_distraction_left = maxf(_distraction_left - delta, 0.0)
		if _distraction_left <= 0.0:
			_distraction_sector = ""
		return  # la distraccion pausa el ciclo normal
	if _ring_left > 0.0:
		_ring_left = maxf(_ring_left - delta, 0.0)
		if _ring_left <= 0.0:
			_ring_sector = ""
		return
	_cycle_timer += delta
	if _cycle_timer >= RING_INTERVAL:
		_cycle_timer = 0.0
		_ring_sector = SECTORS[_rotation % SECTORS.size()]
		_rotation += 1
		_ring_left = RING_DURATION
		_bell_pending = _ring_sector
		bells_rung += 1


func summary() -> String:
	var ring := ringing_sector()
	return "CAOS %s · TIMBRES %d · DISTRACCIONES %d · PISO %s" % [
		("SUENA " + ring.trim_prefix("Node")) if ring != "" else "EN SILENCIO",
		bells_rung, distractions_used,
		"INTERVENIDO" if floor_armed else "activo"]
