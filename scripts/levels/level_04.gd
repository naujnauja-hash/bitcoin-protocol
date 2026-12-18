extends BaseLevel
## THE ASCENT (Bloque 004) — datos y sistema propio del bloque.
## La lógica común vive en BaseLevel (Fase 1.5, Tarea 4 Fase B,
## lote 002–006); este script declara los datos del bloque (por los
## métodos virtuales de la base, Condición 1) y su sistema propio:
## la verticalidad de AscentSystem (pasarela superior y pozos) y el
## primer dron HUNTER, que despierta al caer el segundo nodo.
##
## Posición de la interacción propia en la cadena de _try_interact
## (Condición 3): el 004 no añade interacciones propias a la cadena;
## su orden guardado en la huella es el de la cadena común.

const FRAGMENTS := {"NodeB": "3B", "NodeD": "D4", "NodeF": "6E"}
const PUZZLES := {"NodeB": "nonce", "NodeD": "nonce", "NodeF": "hash"}
const PUZZLE_SEEDS := {"NodeB": 4001, "NodeD": 4002, "NodeF": 5150}
const FINAL_CODE_SEED := 40404
const CAMPAIGN_BLOCK := 4
const NODE_TITLES := {
	"NodeB": "B - POZO OESTE",
	"NodeD": "D - POZO ESTE",
	"NodeF": "F - PASARELA SUPERIOR",
}

var _ascent: AscentSystem = null
var _hunter: Node3D = null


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
	_show_message("BLOQUE 004 THE ASCENT: sube por los pozos a la pasarela (NodeF y la salida estan arriba). Con 2 nodos despertara el primer HUNTER.", 7.0)
	return true


func _register_level_systems() -> void:
	_ascent = AscentSystem.new()
	_hunter = get_node_or_null("HunterDrone")
	if _hunter and _hunter.has_signal("flush_player"):
		_hunter.flush_player.connect(_on_hunter_flush)


func _tick_level_systems(_delta: float) -> void:
	_apply_ascent()


## Sigue la banda de altura del jugador (AscentSystem): registrar
## el pozo usado al cambiar de banda y avisar.
func _apply_ascent() -> void:
	if _ascent == null or _player == null:
		return
	var used := _ascent.track_altitude(_player.global_position)
	if used != "":
		_show_message("Pozo %s: subes al conducto vertical. El Banco Central no puede seguirte por aqui." % ("OESTE" if used == "west" else "ESTE"), 2.5)


## Al caer un nodo: contar nodos en AscentSystem y despertar al
## Hunter al llegar al umbral (2 nodos). En la base,
## fragments_collected ya se incrementó cuando este gancho corre,
## así que equivale al fragments_collected + 1 del código original.
func _on_node_completed_level(_node_id: String) -> void:
	if _ascent:
		_ascent.set_nodes_completed(fragments_collected)
		if _ascent.hunter_should_activate():
			_ascent.activate_hunter()
			if _hunter and _hunter.has_method("activate_hunter"):
				_hunter.activate_hunter()
			var hn = _find_node(_node_id)
			_emit_noise("hunter_active", _hunter.global_position if _hunter else (hn.global_position if hn else _player.global_position), 0.85)
			_show_message("EL HUNTER DESPIERTA: un dron cazador patrulla ya todo el bloque, pasarela incluida. Su pulso te saca de los escondites cercanos.", 6.0)


func _extra_objective_lines() -> Array:
	if _ascent:
		return ["ASCENT: %s" % _ascent.summary()]
	return []


func _extra_status_early() -> String:
	if _player:
		return AscentSystem.altitude_label(_player.global_position)
	return ""


## El pulso del Hunter completó su carga: el nivel saca al jugador
## del escondite por su propio flujo y el pulso hace ruido.
func _on_hunter_flush() -> void:
	if _current_spot == null or _player == null or not bool(_player.get("is_hiding")):
		return
	_emit_noise("hunter_flush", _player.global_position, 0.7)
	_exit_hiding()
	_show_message("EL HUNTER TE EXPULSO DEL ESCONDITE con su pulso. No te escondas a su alcance.", 3.5)
