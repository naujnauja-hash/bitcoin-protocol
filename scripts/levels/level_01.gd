extends BaseLevel
## THE UNDERGROUND (Bloque 001) — datos propios del bloque.
## Toda la lógica común vive en BaseLevel (Fase 1.5, Tarea 4 Fase B,
## migración del 001); este script solo declara los datos del bloque
## y los devuelve por los métodos virtuales de la base (Condición 1
## de la aprobación de Sr. Stone, 2026-12-18: la base nunca lee
## constantes de la hija).
##
## - 3 nodos Bitcoin hackeables: NodeB = Hash Puzzle (Proof of Work
##   real con SHA-256), NodeD = Block Sequence, NodeF = Private Key
##   Fragment; cada uno entrega su fragmento (7F / A3 / 9C).
## - Con los 3 fragmentos hay que reconstruir el código a mano en la
##   puerta del este (GDD §3H); el Banco Central nunca conoce la
##   posición del jugador mágicamente.

const FRAGMENTS := {"NodeB": "7F", "NodeD": "A3", "NodeF": "9C"}
const PUZZLES := {"NodeB": "hash", "NodeD": "block_sequence", "NodeF": "key_chain"}
const PUZZLE_SEEDS := {"NodeB": 1207, "NodeD": 3401, "NodeF": 517}
const FINAL_CODE_SEED := 90210
const CAMPAIGN_BLOCK := 1
const NODE_TITLES := {
	"NodeB": "B - SERVER ROOM",
	"NodeD": "D - NETWORK ROOM",
	"NodeF": "F - CORE TERMINAL",
}


func _get_fragments() -> Dictionary:
	return FRAGMENTS


func _get_puzzles() -> Dictionary:
	return PUZZLES


func _get_puzzle_seeds() -> Dictionary:
	return PUZZLE_SEEDS


func _get_final_code_seed() -> int:
	return FINAL_CODE_SEED


func _get_campaign_block() -> int:
	return CAMPAIGN_BLOCK


func _get_node_titles() -> Dictionary:
	return NODE_TITLES
