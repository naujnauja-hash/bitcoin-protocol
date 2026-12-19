extends BaseLevel
## THE NETWORK (Bloque 005) — datos y sistema propio del bloque.
## La lógica común vive en BaseLevel (Fase 1.5, Tarea 4 Fase B,
## lote 002–006); este script declara los datos del bloque (por los
## métodos virtuales de la base, Condición 1) y su sistema propio:
## la red en malla de NetworkSystem (4 nodos unidos por enlaces; un
## nodo solo se hackea si la red llega hasta él) y los Hunters como
## estándar, activos desde el inicio.
##
## Posición de la interacción propia en la cadena de _try_interact
## (Condición 3): el 005 no añade interacciones propias a la cadena;
## su veto de hackeo va en el gancho _can_hack() sobre el bucle
## común de nodos, en la misma posición que el original.

const FRAGMENTS := {"NodeB": "2A", "NodeD": "8F", "NodeF": "C4", "NodeH": "71"}
const PUZZLES := {"NodeB": "hash", "NodeD": "block_sequence", "NodeF": "hash", "NodeH": "key_chain"}
const PUZZLE_SEEDS := {"NodeB": 5001, "NodeD": 5002, "NodeF": 5003, "NodeH": 5004}
const FINAL_CODE_SEED := 50505
const CAMPAIGN_BLOCK := 5
const NODE_TITLES := {
	"NodeB": "B - ENTRADA DE RED OESTE",
	"NodeD": "D - GRANJA ESTE",
	"NodeF": "F - GRANJA CENTRAL",
	"NodeH": "H - UPLINK CORE",
}

var _network: NetworkSystem = null
var _hunters: Array = []
var _hunter_boosted := false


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


func _show_welcome() -> bool:
	_show_message("BLOQUE 005 THE NETWORK: la red tiene 4 nodos en malla — empieza por NodeB y avanza enlace a enlace; el UPLINK (NodeH) exige D y F. Dos HUNTERS patrullan desde ya.", 7.0)
	return true


func _register_level_systems() -> void:
	_network = NetworkSystem.new()
	# Hunters estándar del Acto II: activos desde el inicio (no
	# dormidos como el primer Hunter del 004), con su pulso de
	# expulsión conectado al flujo del nivel.
	_hunters.clear()
	for hn in ["HunterDrone1", "HunterDrone2"]:
		var h = get_node_or_null(hn)
		if h:
			_hunters.append(h)
			if h.has_signal("flush_player"):
				h.flush_player.connect(_on_hunter_flush)
			if h.has_method("activate_hunter"):
				h.activate_hunter()


## Red en malla (NetworkSystem): sin enlace no hay hackeo — la
## señal llega enlace a enlace.
func _can_hack(node_id: String) -> String:
	if _network and not _network.can_hack(node_id):
		if node_id == NetworkSystem.CORE_NODE:
			return "UPLINK SIN ENLACE: NodeH exige NodeD y NodeF completados — es el nucleo de la red."
		return "SIN ENLACE: la red no llega a %s. Completa primero un nodo enlazado (la entrada es NodeB)." % String(_get_node_titles().get(node_id, node_id))
	return ""


func _on_hack_denied(node: Node3D) -> void:
	_emit_noise("network_denied", node.global_position, 0.45)


## Al caer un nodo: registrarlo en la malla, avisar si el UPLINK
## quedó desbloqueado y alertar a los Hunters con 2 nodos.
func _on_node_completed_level(node_id: String) -> void:
	if _network:
		var n = _find_node(node_id)
		var res: Dictionary = _network.complete_node(node_id)
		if bool(res.get("accepted", false)) and n:
			_emit_noise("network_link", n.global_position, 0.5)
			if node_id != NetworkSystem.CORE_NODE and bool(res.get("core_unlocked", false)) and not _network.is_completed(NetworkSystem.CORE_NODE):
				_emit_noise("uplink_open", n.global_position, 0.8)
				_show_message("UPLINK DESBLOQUEADO: la red ya llega a NodeH — el nucleo de enlace ascendente esta alcanzable.", 5.0)
			if _network.hunters_alerted() and not _hunter_boosted:
				_hunter_boosted = true
				for h in _hunters:
					h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
					h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
				_emit_noise("hunter_active", n.global_position, 0.85)
				_show_message("RASTRO DE RED: con 2 nodos la red huele la intrusion — los HUNTERS cazan mas rapido.", 5.0)


func _extra_objective_lines() -> Array:
	if _network:
		return [_network.summary()]
	return []


## El pulso de un Hunter completó su carga: el nivel saca al
## jugador del escondite por su propio flujo y el pulso hace ruido.
func _on_hunter_flush() -> void:
	if _current_spot == null or _player == null or not bool(_player.get("is_hiding")):
		return
	_emit_noise("hunter_flush", _player.global_position, 0.7)
	_exit_hiding()
	_show_message("EL HUNTER TE EXPULSO DEL ESCONDITE con su pulso. No te escondas a su alcance.", 3.5)
