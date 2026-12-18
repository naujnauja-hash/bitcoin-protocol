class_name NetworkSystem
extends RefCounted
## Sistema de THE NETWORK — Bloque 005 (GDD §5, Acto II).
##
## Logica pura y determinista (sin escena, probada headless). La
## novedad del bloque es la RED EN MALLA: el nivel ya no tiene 3
## nodos sueltos sino 4 nodos conectados por enlaces, y un nodo
## solo se puede hackear si la red LLEGA hasta el: el nodo de
## entrada (NodeB) siempre esta alcanzado; cualquier otro exige
## un vecino ya completado (la senal avanza enlace a enlace,
## nunca salta magicamente por el mapa). El nucleo de enlace
## ascendente (NodeH, el UPLINK CORE) es mas exigente: exige
## TODOS sus vecinos completados (NodeD y NodeF), asi que siempre
## es el ultimo tramo de la red.
##
## Piezas:
## - Enlaces: B-D, B-F, D-F, D-H, F-H (5). Un enlace se ENCIENDE
##   cuando sus dos extremos estan completados; la integridad de
##   la malla es enlaces encendidos / enlaces totales.
## - Rastro de red: cada nodo completado sube el rastro (trace).
##   Con 2+ nodos la red ya "huele" la intrusion: los Hunters del
##   bloque — estandar desde este bloque — reciben la alerta de
##   rastro y cazan mas rapido (lo aplica el nivel, una sola vez).
## - Administracion de recursos (objetivo del Acto II): el orden
##   de hackeo es una decision — D y F se abren tras B en el orden
##   que el jugador elija, pero H no perdona atajos.

const NODES: Array[String] = ["NodeB", "NodeD", "NodeF", "NodeH"]
const ENTRY_NODE := "NodeB"
const CORE_NODE := "NodeH"
## Enlaces de la malla como pares de ids.
const LINKS: Array = [
	["NodeB", "NodeD"],
	["NodeB", "NodeF"],
	["NodeD", "NodeF"],
	["NodeD", "NodeH"],
	["NodeF", "NodeH"],
]
## Con este rastro los Hunters reciben la alerta de red.
const HUNTER_TRACE_THRESHOLD := 2

var completed: Dictionary = {}  # node_id -> true


func _init() -> void:
	for n in NODES:
		completed[n] = false


static func is_node(node_id: String) -> bool:
	return node_id in NODES


## Vecinos directos de un nodo en la malla.
static func neighbors(node_id: String) -> Array:
	var out: Array = []
	for link in LINKS:
		if String(link[0]) == node_id:
			out.append(String(link[1]))
		elif String(link[1]) == node_id:
			out.append(String(link[0]))
	return out


func is_completed(node_id: String) -> bool:
	return bool(completed.get(node_id, false))


func completed_count() -> int:
	var c := 0
	for n in NODES:
		if is_completed(n):
			c += 1
	return c


## ¿La red llega a este nodo? Entrada siempre; el nucleo exige
## todos sus vecinos; el resto, al menos un vecino completado.
## Un nodo completado ya no se puede hackear.
func can_hack(node_id: String) -> bool:
	if not is_node(node_id) or is_completed(node_id):
		return false
	if node_id == ENTRY_NODE:
		return true
	var ns := neighbors(node_id)
	if node_id == CORE_NODE:
		for nb in ns:
			if not is_completed(String(nb)):
				return false
		return true
	for nb in ns:
		if is_completed(String(nb)):
			return true
	return false


## Nodos alcanzables y aun no completados, en orden canonico.
func reachable_nodes() -> Array:
	var out: Array = []
	for n in NODES:
		if can_hack(n):
			out.append(n)
	return out


## Registra un nodo completado si la red llegaba a el. Devuelve
## {"accepted": bool, "links_lit": int, "integrity": float,
## "trace": int, "core_unlocked": bool}.
func complete_node(node_id: String) -> Dictionary:
	var result := {"accepted": false, "links_lit": links_lit(),
		"integrity": integrity(), "trace": completed_count(),
		"core_unlocked": can_hack(CORE_NODE)}
	if not can_hack(node_id):
		return result
	completed[node_id] = true
	result["accepted"] = true
	result["links_lit"] = links_lit()
	result["integrity"] = integrity()
	result["trace"] = completed_count()
	result["core_unlocked"] = can_hack(CORE_NODE)
	return result


## Enlaces encendidos: ambos extremos completados.
func links_lit() -> int:
	var lit := 0
	for link in LINKS:
		if is_completed(String(link[0])) and is_completed(String(link[1])):
			lit += 1
	return lit


func total_links() -> int:
	return LINKS.size()


## Integridad de la malla 0.0-1.0.
func integrity() -> float:
	return float(links_lit()) / float(maxi(total_links(), 1))


## Rastro de red: nodos completados (la red nota la intrusion).
func trace_level() -> int:
	return completed_count()


## Con 2+ nodos la red alerta a los Hunters (una sola condicion,
## el nivel aplica el refuerzo una vez).
func hunters_alerted() -> bool:
	return trace_level() >= HUNTER_TRACE_THRESHOLD


func is_complete() -> bool:
	return completed_count() == NODES.size()


func summary() -> String:
	return "RED %d/%d NODOS · ENLACES %d/%d · RASTRO %d%s" % [
		completed_count(), NODES.size(), links_lit(), total_links(),
		trace_level(), " · HUNTERS ALERTADOS" if hunters_alerted() else ""]
