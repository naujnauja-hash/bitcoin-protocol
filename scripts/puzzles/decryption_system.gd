class_name DecryptionSystem
extends RefCounted
## Sistema de descifrado de las computadoras — Bloque 001 con CINCO
## terminales (decisión de Sr. Stone, 2026-12-20 11:14 AST:
## DECISION-BLOQUE-001-CINCO-COMPUTADORAS-2026-12-20.md) y sistema
## de pistas HÍBRIDO presentado en el mundo y en el inventario
## criptográfico (decisión de Sr. Stone, 2026-12-20 11:16 AST:
## DECISION-SISTEMA-PISTAS-HIBRIDO-2026-12-20.md).
##
## Lógica pura y determinista: este script no conoce la escena.
## Los valores viven SOLO aquí (principio rector de la orden de
## producción del Bloque 001: todo parametrizado en un solo lugar).
## La colocación física de los dos terminales nuevos y su cableado
## en el nivel se hace en la sesión siguiente sobre esta base; los
## tres terminales del núcleo conservan su puzzle y su fragmento
## actuales (7F / A3 / 9C), así que su jugabilidad no cambia.
##
## Híbrido, en concreto:
## - Tres terminales entregan PIEZAS directas de la contraseña
##   maestra (fragmentos tal como se leen).
## - El terminal de RED (NodeJ, Archivo) entrega la LÓGICA DE
##   ORDEN: la secuencia canónica en que las piezas se encadenan.
## - El terminal de SEÑAL (NodeI, Cisterna) entrega la LÓGICA DE
##   TRANSFORMACIÓN: su pieza se lee invertida en el mundo
##   ("B4") y la regla de sustitución la convierte en la pieza
##   real ("4B"). Sin esa regla, la pieza no sirve.
## La contraseña maestra solo se puede derivar con las CINCO
## pistas: faltando cualquiera, master_fragments() devuelve [].

## Tipos de desafío de la propuesta adoptada, uno por terminal.
const KIND_HASH := "Hash Alignment"
const KIND_BLOCKCHAIN := "Blockchain Validation"
const KIND_CODE := "Code Reconstruction"
const KIND_NETWORK := "Network Reconstruction"
const KIND_SIGNAL := "Signal Decryption"

## Clases de pista del sistema híbrido.
const CLUE_PIECE := "piece"        ## fragmento directo
const CLUE_ORDER := "order"        ## lógica de orden
const CLUE_TRANSFORM := "transform"  ## lógica de transformación + pieza cifrada

## Terminales del Bloque 001, en orden canónico de la cadena.
## position: colocación decidida para los dos nuevos (ver el
## diseño DISENO-SISTEMA-CINCO-COMPUTADORAS-001-2026-12-20.md);
## los tres del núcleo llevan su posición validada actual.
## Corrección de integración del paso 2 (2026-12-20): NodeI se
## mueve dentro del cuarto de bombas de (12, 0, 20,5) a
## (15,5, 0, 19) — en la coordenada del diseño, el escritorio
## del terminal tapaba la aproximación al armario de la misma
## sala (12, 0, 19; su cuerpo de prueba llega por (12, 0, 20)),
## y el diseño manda que el armario sea el refugio del terminal
## en su misma sala. Misma sala, misma zona, mismo desafío.
const TERMINALS_001: Array = [
	{
		"node_id": "NodeB", "kind": KIND_HASH, "puzzle_type": "hash",
		"zone": "B", "position": Vector3(-20, 0, -23.5),
		"clue_kind": CLUE_PIECE, "piece": "7F", "world_piece": "7F",
		"seed": 1207,
	},
	{
		"node_id": "NodeD", "kind": KIND_BLOCKCHAIN,
		"puzzle_type": "block_sequence",
		"zone": "D", "position": Vector3(20, 0, -23.5),
		"clue_kind": CLUE_PIECE, "piece": "A3", "world_piece": "A3",
		"seed": 3401,
	},
	{
		"node_id": "NodeF", "kind": KIND_CODE, "puzzle_type": "key_chain",
		"zone": "F", "position": Vector3(0, 0, -25.0),
		"clue_kind": CLUE_PIECE, "piece": "9C", "world_piece": "9C",
		"seed": 517,
	},
	{
		"node_id": "NodeJ", "kind": KIND_NETWORK,
		"puzzle_type": "transaction_routing",
		"zone": "J", "position": Vector3(28, 0, -41.5),
		"clue_kind": CLUE_ORDER, "piece": "E1", "world_piece": "E1",
		"seed": 7712,
	},
	{
		"node_id": "NodeI", "kind": KIND_SIGNAL, "puzzle_type": "signal",
		"zone": "I", "position": Vector3(15.5, 0, 19),
		"clue_kind": CLUE_TRANSFORM, "piece": "4B", "world_piece": "B4",
		"seed": 6604,
	},
]

## Orden canónico que entrega la pista de orden (NodeJ): las piezas
## se encadenan en el orden de terminales de la cadena.
const CANONICAL_ORDER: Array[String] = ["NodeB", "NodeD", "NodeF", "NodeJ", "NodeI"]

var _completed: Dictionary = {}  # node_id -> true


static func terminal(node_id: String) -> Dictionary:
	for t in TERMINALS_001:
		if String(t["node_id"]) == node_id:
			return t
	return {}


static func terminal_count() -> int:
	return TERMINALS_001.size()


## La regla de transformación del terminal de señal: la pieza se
## lee invertida en el mundo; la pieza real es su reverso.
static func apply_transform(world_piece: String) -> String:
	var out := ""
	for i in range(world_piece.length() - 1, -1, -1):
		out += world_piece[i]
	return out


## Registra la compleción de un terminal. Devuelve la pista que
## entrega (diccionario con kind/clue_kind/piece/world_piece), o
## {} si el terminal no existe o ya estaba completado.
func complete_terminal(node_id: String) -> Dictionary:
	var t := terminal(node_id)
	if t.is_empty() or _completed.has(node_id):
		return {}
	_completed[node_id] = true
	return {
		"node_id": node_id,
		"kind": String(t["kind"]),
		"clue_kind": String(t["clue_kind"]),
		"piece": String(t["piece"]),
		"world_piece": String(t["world_piece"]),
		"zone": String(t["zone"]),
	}


func is_completed(node_id: String) -> bool:
	return _completed.has(node_id)


func completed_count() -> int:
	return _completed.size()


func all_completed() -> bool:
	return _completed.size() == TERMINALS_001.size()


## Entradas del inventario criptográfico: una por pista recogida,
## en orden canónico. Cada entrada conserva su presentación en el
## mundo (world_text) y su forma organizada de inventario.
func inventory_entries() -> Array:
	var out: Array = []
	for node_id in CANONICAL_ORDER:
		if not _completed.has(node_id):
			continue
		var t := terminal(node_id)
		out.append({
			"node_id": node_id,
			"kind": String(t["kind"]),
			"clue_kind": String(t["clue_kind"]),
			"world_text": String(t["world_piece"]),
			"piece": String(t["piece"]),
			"zone": String(t["zone"]),
		})
	return out


## Fragmentos de la contraseña maestra, en el orden de la pista
## de orden y con la transformación de la pista de señal aplicada.
## [] mientras falte CUALQUIER pista: la Esclusa no se puede
## descifrar a medias.
func master_fragments() -> Array:
	if not all_completed():
		return []
	var out: Array = []
	for node_id in CANONICAL_ORDER:
		var t := terminal(node_id)
		if String(t["clue_kind"]) == CLUE_TRANSFORM:
			out.append(apply_transform(String(t["world_piece"])))
		else:
			out.append(String(t["piece"]))
	return out


## Contraseña maestra completa, p. ej. "7F-A3-9C-E1-4B".
## "" mientras falte cualquier pista.
func master_code() -> String:
	var frags := master_fragments()
	if frags.is_empty():
		return ""
	var out := ""
	for i in frags.size():
		if i > 0:
			out += "-"
		out += String(frags[i])
	return out
