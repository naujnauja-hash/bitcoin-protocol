class_name FreezeSystem
extends RefCounted
## Sistema de THE FREEZE — Bloque 013 (GDD §5).
##
## Logica pura y determinista (sin escena, probada headless).
## La reserva de la camara fria se defiende con una OLEADA DE
## BLOQUEO que recorre los sectores en orden fijo B->D->F->H:
##
## - Cada sector pasa primero por AVISO (WARNING_SECONDS) y
##   despues queda CONGELADO (FREEZE_SECONDS). Solo hay un
##   sector congelado a la vez; entre sectores, un respiro
##   (RESPITE_SECONDS) sin nada congelado.
## - Sector congelado: su nodo NO responde al hackeo
##   (can_hack -> false) y el frio/oscuridad dan al jugador
##   ocultacion extra (+FREEZE_CONCEALMENT) en ese sector.
## - VENTILACION DE DESHIELO (thaw_vent): los controles del
##   nivel descongelan el sector actual al instante y la
##   oleada avanza al siguiente sector (tras el respiro);
##   enfriamiento global de THAW_COOLDOWN segundos.
## - Con los 4 nodos completados la reserva queda
##   DESCONGELADA PARA SIEMPRE (reserve_thawed): la oleada
##   se detiene y ningun sector vuelve a congelarse.
##
## Sin killer: nada de sellado de salida; escapar solo
## exige reconstruir el codigo final.

const SECTORS: Array[String] = ["NodeB", "NodeD", "NodeF", "NodeH"]
const WARNING_SECONDS := 4.0
const FREEZE_SECONDS := 16.0
const RESPITE_SECONDS := 6.0
const THAW_COOLDOWN := 20.0
const FREEZE_CONCEALMENT := 0.10
const NODES_TOTAL := 4

var _phase := "warning"  # warning | frozen | respite | done
var _sector_index := 0
var _timer := WARNING_SECONDS
var _warning_pending := "NodeB"
var _freeze_pending := ""
var _thaw_cooldown := 0.0
var _completed: Dictionary = {}
var nodes_completed := 0
var reserve_thawed := false
var thaws_used := 0
var freezes_started := 0


func _current_sector() -> String:
	if _sector_index < 0 or _sector_index >= SECTORS.size():
		return ""
	return SECTORS[_sector_index]


## Sector congelado ahora mismo ("" si ninguno).
func frozen_sector() -> String:
	if reserve_thawed or _phase != "frozen":
		return ""
	return _current_sector()


## Sector en aviso ahora mismo ("" si ninguno).
func warning_sector() -> String:
	if reserve_thawed or _phase != "warning":
		return ""
	return _current_sector()


func is_frozen(sector: String) -> bool:
	return frozen_sector() == sector and sector != ""


## Un nodo responde al hackeo salvo que su sector este
## congelado (y la reserva siga sin descongelarse).
func can_hack(node_id: String) -> bool:
	if reserve_thawed:
		return true
	return not is_frozen(node_id)


## Ocultacion extra del jugador en un sector: el frio y la
## oscuridad del sector congelado tapan (+0.10).
func concealment_bonus(sector: String) -> float:
	return FREEZE_CONCEALMENT if is_frozen(sector) else 0.0


## Eventos consumibles para el nivel (una sola vez cada uno).
func consume_freeze_event() -> String:
	var s := _freeze_pending
	_freeze_pending = ""
	return s


func consume_warning_event() -> String:
	var s := _warning_pending
	_warning_pending = ""
	return s


func thaw_ready() -> bool:
	return _thaw_cooldown <= 0.0


func thaw_cooldown_left() -> float:
	return _thaw_cooldown


## Ventilacion de deshielo: descongela el sector congelado
## al instante y avanza la oleada (respiro y siguiente
## sector). Devuelve false si no hay sector congelado o el
## enfriamiento global de 20 s sigue activo.
func thaw_vent() -> bool:
	if reserve_thawed or _phase != "frozen":
		return false
	if _thaw_cooldown > 0.0:
		return false
	_thaw_cooldown = THAW_COOLDOWN
	thaws_used += 1
	_advance_wave()
	return true


func _advance_wave() -> void:
	_sector_index = (_sector_index + 1) % SECTORS.size()
	_phase = "respite"
	_timer = RESPITE_SECONDS


func register_node_completed(node_id: String) -> void:
	if _completed.has(node_id):
		return
	_completed[node_id] = true
	nodes_completed += 1
	if nodes_completed >= NODES_TOTAL:
		reserve_thawed = true
		_phase = "done"
		_warning_pending = ""
		_freeze_pending = ""


func tick(delta: float) -> void:
	if _thaw_cooldown > 0.0:
		_thaw_cooldown = maxf(_thaw_cooldown - delta, 0.0)
	if reserve_thawed:
		return
	# Consume el tiempo fase a fase: un tick grande atraviesa
	# aviso -> congelado -> respiro sin perder el resto.
	var remaining := delta
	var guard := 0
	while remaining > 0.0 and guard < 16:
		guard += 1
		if _timer > remaining:
			_timer -= remaining
			remaining = 0.0
		else:
			remaining -= _timer
			_timer = 0.0
			match _phase:
				"warning":
					_phase = "frozen"
					_timer = FREEZE_SECONDS
					_freeze_pending = _current_sector()
					freezes_started += 1
				"frozen":
					_advance_wave()
				"respite":
					_phase = "warning"
					_timer = WARNING_SECONDS
					_warning_pending = _current_sector()
				_:
					remaining = 0.0


func summary() -> String:
	if reserve_thawed:
		return "RESERVA DESCONGELADA · DESHIELOS %d" % thaws_used
	var frozen := frozen_sector()
	var warn := warning_sector()
	var state := "OLEADA EN RESPIRO"
	if frozen != "":
		state = "CONGELADO " + frozen.trim_prefix("Node")
	elif warn != "":
		state = "AVISO " + warn.trim_prefix("Node")
	return "%s · DESHIELOS %d · ENFRIAMIENTO %ds" % [
		state, thaws_used, int(ceil(_thaw_cooldown))]
