class_name SettlementVaultSystem
extends RefCounted
## Sistema de THE SETTLEMENT VAULT — Bloque 010 (GDD §5).
##
## Logica pura y determinista (sin escena, probada headless).
## Las bovedas de liquidacion protegen cada nodo con un dron
## GUARDIAN anclado a el: mientras el Guardian esta EN SU
## PUESTO (base "station"), su ESCUDO cubre el nodo y el
## nodo NO responde al hackeo. El escudo cae solo por medios
## reales, nunca por magia:
##
## - EMP / dano: el cuerpo del Guardian queda "disabled"
##   (temporal) o "down" (incapacitado, dominado por el
##   Flipper o destruido: permanente en el bloque) — el
##   nivel sincroniza ese estado fisico con set_guardian_base.
## - SENUelo DE BOVEDA: las estaciones de senuelo del bloque
##   venden al Guardian de UN nodo una liquidacion falsa en
##   otro punto: el Guardian abandona su puesto LURE_SECONDS
##   ("lured") y su nodo queda descubierto mientras dura.
##
## Con los 4 nodos completados la boveda queda intervenida
## (vault_open) y el codigo final puede reconstruirse: este
## bloque no tiene killer, la salida solo exige el codigo.
## Los Guardianes que caen ("down") no vuelven: la boveda
## pierde cobertura de forma permanente, nodo a nodo.

const NODES: Array[String] = ["NodeB", "NodeD", "NodeF", "NodeH"]
const GUARDIAN_OF := {
	"NodeB": "GuardianB", "NodeD": "GuardianD",
	"NodeF": "GuardianF", "NodeH": "GuardianH",
}
const NODE_OF_GUARDIAN := {
	"GuardianB": "NodeB", "GuardianD": "NodeD",
	"GuardianF": "NodeF", "GuardianH": "NodeH",
}
const LURE_SECONDS := 20.0
const NODES_TOTAL := 4

var _base := {}  # node_id -> "station" | "disabled" | "down"
var _lure_left := {}  # node_id -> segundos de senuelo restantes
var nodes_completed := 0
var vault_open := false
var lures_used := 0
var guardians_down := 0


func _init() -> void:
	for n in NODES:
		_base[n] = "station"
		_lure_left[n] = 0.0


static func guardian_of(node_id: String) -> String:
	return String(GUARDIAN_OF.get(node_id, ""))


static func node_of_guardian(guardian_id: String) -> String:
	return String(NODE_OF_GUARDIAN.get(guardian_id, ""))


## El nivel sincroniza el estado FISICO del cuerpo del
## Guardian: "station" (en su puesto), "disabled" (EMP,
## temporal) o "down" (incapacitado/dominado/destruido).
func set_guardian_base(node_id: String, state: String) -> void:
	if not _base.has(node_id):
		return
	var prev := String(_base[node_id])
	_base[node_id] = state
	if state == "down" and prev != "down":
		guardians_down += 1


func guardian_base(node_id: String) -> String:
	return String(_base.get(node_id, "station"))


## Estado efectivo: un senuelo activo saca al Guardian de su
## puesto solo si su base sigue siendo "station".
func guardian_state(node_id: String) -> String:
	if guardian_base(node_id) != "station":
		return guardian_base(node_id)
	if float(_lure_left.get(node_id, 0.0)) > 0.0:
		return "lured"
	return "station"


func is_shielded(node_id: String) -> bool:
	return guardian_state(node_id) == "station"


## Un nodo responde solo si su Guardian no esta en su puesto.
func can_hack(node_id: String) -> bool:
	if not _base.has(node_id):
		return true
	return not is_shielded(node_id)


func lure_time_left(node_id: String) -> float:
	return float(_lure_left.get(node_id, 0.0))


## Senuelo de boveda: el Guardian de `node_id` abandona su
## puesto LURE_SECONDS para auditar una liquidacion falsa.
## No funciona sobre un Guardian caido o ya senuelado.
func start_lure(node_id: String) -> bool:
	if guardian_state(node_id) != "station":
		return false
	_lure_left[node_id] = LURE_SECONDS
	lures_used += 1
	return true


func register_node_completed(node_id: String) -> void:
	if not _base.has(node_id):
		return
	nodes_completed += 1
	if nodes_completed >= NODES_TOTAL:
		vault_open = true


## Nodos todavia cubiertos por su Guardian en su puesto.
func shielded_count() -> int:
	var c := 0
	for n in NODES:
		if is_shielded(n):
			c += 1
	return c


func tick(delta: float) -> void:
	for n in NODES:
		if float(_lure_left[n]) > 0.0:
			_lure_left[n] = maxf(float(_lure_left[n]) - delta, 0.0)


func summary() -> String:
	return "ESCUDOS %d/%d · GUARDIANES CAIDOS %d · SENUELOS %d · BOVEDA %s" % [
		shielded_count(), NODES_TOTAL, guardians_down, lures_used,
		"INTERVENIDA" if vault_open else "sellada"]
