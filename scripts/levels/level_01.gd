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


## --- Etapa 2 · THE BANKER: el campo de bolsas de monedas --------
## Las 8 bolsas del diseño del mapa (§4.8) viven en CoinBagTrap
## (valores en un solo lugar); este nivel solo las coloca y mueve
## su ciclo: pisar → atada (−40 % y ruido) → corte quieto con [E].
var _coin_bags: Array[CoinBagTrap] = []
var _attached_bag: CoinBagTrap = null


func _register_level_systems() -> void:
	for i in CoinBagTrap.FIELD_POSITIONS_001.size():
		var trap := CoinBagTrap.new()
		trap.name = "CoinBag%d" % (i + 1)
		trap.position = CoinBagTrap.FIELD_POSITIONS_001[i]
		trap.triggered.connect(_on_coin_bag_triggered.bind(trap))
		trap.cut_free.connect(_on_coin_bag_cut_free)
		add_child(trap)
		_coin_bags.append(trap)


func _tick_level_systems(delta: float) -> void:
	if _player == null:
		return
	if _attached_bag != null:
		# Cortar exige quedarse quieto y expuesto con la hoja en
		# la mano ([E] sostenido); moverse pierde el progreso.
		var flat_speed := Vector2(_player.velocity.x,
			_player.velocity.z).length()
		if flat_speed < 0.1 and Input.is_action_pressed("interact"):
			_attached_bag.cut_tick(delta)
		elif flat_speed >= 0.1:
			_attached_bag.interrupt_cut()
		return
	if bool(_player.get("is_hiding")):
		return
	for trap in _coin_bags:
		if trap.attach_to(_player):
			break


func _on_coin_bag_triggered(_body: Node3D, trap: CoinBagTrap) -> void:
	_attached_bag = trap
	_show_message("¡Bolsa de monedas atada a tu pierna! −40 % de velocidad y ruido al moverte. Quédate quieto y mantén [E] para cortarla (3,5 s).", 6.0)
	_emit_noise("coin_bag", _player.global_position, 0.7)


func _on_coin_bag_cut_free(_body: Node3D) -> void:
	_attached_bag = null
	_show_message("Bolsa cortada. Pierna libre.", 3.0)
