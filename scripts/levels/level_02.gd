extends BaseLevel
## THE FLOODGATES (Bloque 002) — datos y sistema propio del bloque.
## La lógica común vive en BaseLevel (Fase 1.5, Tarea 4 Fase B);
## este script declara los datos del bloque (por los métodos
## virtuales de la base, Condición 1) y su sistema propio: las
## compuertas y el agua de FloodgateSystem — tres cuencas con
## niveles 0..3, dos compuertas y un drenaje central. NodeF (este)
## nace inundado (3) y no se puede hackear hasta bajar el este a 1;
## el agua frena y delata al jugador y frena al Banco en su cuenca.
##
## Posición de la interacción propia en la cadena de _try_interact
## (Condición 3): los controles de agua van EN MITAD de la cadena
## (tras las estaciones del Arsenal, antes de las puertas de
## persecución), servidos por el gancho _try_level_interact_mid(),
## exactamente donde el original evaluaba _nearest_flood_control().

const FRAGMENTS := {"NodeB": "4D", "NodeD": "B7", "NodeF": "1E"}
const PUZZLES := {"NodeB": "block_sequence", "NodeD": "block_sequence", "NodeF": "hash"}
const PUZZLE_SEEDS := {"NodeB": 777, "NodeD": 2101, "NodeF": 4242}
const FINAL_CODE_SEED := 31337
const CAMPAIGN_BLOCK := 2
const NODE_TITLES := {
	"NodeB": "B - WEST BASIN",
	"NodeD": "D - CENTRAL CHANNEL",
	"NodeF": "F - EAST BASIN",
}
const FLOOD_RANGE := 3.0

var _flood: FloodgateSystem = null
var _flood_controls: Array = []
var _water_planes := {}
var _gate_panels := {}
var _gate_bodies := {}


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
	_show_message("BLOQUE 002 THE FLOODGATES: el nodo del este esta inundado. Abre las compuertas y drena el centro para bajar el agua.", 7.0)
	return true


func _register_level_systems() -> void:
	_flood = FloodgateSystem.new()
	_flood_controls = get_tree().get_nodes_in_group("floodgate_controls")
	for wn in ["WaterWest", "WaterCentral", "WaterEast"]:
		var wp = get_node_or_null(wn)
		if wp:
			_water_planes[wn] = wp
	for gn in ["GatePanelWest", "GatePanelEast"]:
		var gp = get_node_or_null(gn)
		if gp:
			_gate_panels[gn] = gp
	for bn in ["GateBodyWest", "GateBodyEast"]:
		var gb = get_node_or_null(bn)
		if gb:
			_gate_bodies[bn] = gb
	_update_floodgate_visuals()


func _tick_level_systems(_delta: float) -> void:
	_apply_water()


## El agua de la cuenca del Banco lo frena (en _apply_chase_rooms
## de la base, vía este multiplicador propio).
func _bank_room_speed_mult() -> float:
	if _flood and _bank:
		return _flood.bank_speed_mult(FloodgateSystem.sector_at(_bank.global_position))
	return 1.0


## Interacción propia en su posición original de la cadena (mid).
func _try_level_interact_mid() -> bool:
	var fctl := _nearest_flood_control()
	if fctl != null:
		_use_flood_control(fctl)
		return true
	return false


## Prompt propio en su posición original de la cadena de prompts
## (tras la ventana saltable, antes de los escondites).
func _extra_prompts_early() -> String:
	var fctl := _nearest_flood_control()
	if fctl != null:
		return "[E] Usar: %s" % String(fctl.get("display_name"))
	return ""


## Veto de hackeo: un nodo cuya cuenca está inundada no responde.
func _can_hack(node_id: String) -> String:
	var n = _find_node(node_id)
	if n != null and _flood:
		var nsector := FloodgateSystem.sector_at(n.global_position)
		if not _flood.node_accessible(nsector):
			return "Nodo %s INUNDADO (agua %d/3 en su cuenca). Abre las compuertas y usa el DRENAJE central hasta bajar el este a 1. Agua: %s." % [
				_node_title(n), _flood.water_level(nsector), _flood.summary()]
	return ""


func _node_denied_prompt(node: Node3D) -> String:
	if _flood:
		var nsec := FloodgateSystem.sector_at(node.global_position)
		if not _flood.node_accessible(nsec):
			return "Nodo inundado: drena su cuenca (agua %d/3)" % _flood.water_level(nsec)
	return ""


func _extra_objective_lines() -> Array:
	if _flood:
		return ["AGUA %s" % _flood.summary()]
	return []


## --- Compuertas y agua de THE FLOODGATES (sistema propio) -------------------

func _nearest_flood_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := FLOOD_RANGE
	for c in _flood_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


func _use_flood_control(ctl: Node3D) -> void:
	if _flood == null:
		return
	if String(ctl.get("control_kind")) == "drain":
		var drained: bool = _flood.drain()
		_emit_noise("drain", ctl.global_position, 0.85)
		if drained:
			_show_message("DRENAJE: salio agua del centro (total drenado %d). Agua: %s." % [
				_flood.total_drained, _flood.summary()], 4.0)
		else:
			_show_message("DRENAJE: el centro esta seco; el asentamiento movio el agua. Agua: %s." % _flood.summary(), 4.0)
	else:
		var gid := String(ctl.get("control_id"))
		var now_open: bool = _flood.toggle_gate(gid)
		_emit_noise("floodgate", ctl.global_position, 0.75)
		_show_message("COMPUERTA %s %s. Agua: %s." % [
			gid.trim_prefix("gate_").to_upper(), "ABIERTA" if now_open else "CERRADA", _flood.summary()], 4.0)
	_update_floodgate_visuals()
	_update_objective()


## Refleja el estado del agua en la escena: altura/visibilidad de
## los planos de agua por cuenca y paneles de compuerta subidos
## (abierta) o bajados (cerrada).
func _update_floodgate_visuals() -> void:
	if _flood == null:
		return
	var by_sector := {"WaterWest": "west", "WaterCentral": "central", "WaterEast": "east"}
	for wn in by_sector:
		var wp = _water_planes.get(wn)
		if wp:
			var lvl: int = _flood.water_level(String(by_sector[wn]))
			wp.visible = lvl > 0
			wp.position.y = 0.04 + float(lvl) * 0.16
	for gn in _gate_panels:
		var gp = _gate_panels[gn]
		var gid := "gate_west" if gn == "GatePanelWest" else "gate_east"
		gp.position.y = 3.4 if _flood.is_gate_open(gid) else 1.5
	# El cuerpo físico de cada compuerta sigue a su panel
	# (corrección 2026-12-19: sin cuerpo, la compuerta cerrada
	# se atravesaba andando).
	for bn in _gate_bodies:
		var gb = _gate_bodies[bn]
		var gid2 := "gate_west" if bn == "GateBodyWest" else "gate_east"
		gb.position.y = 3.4 if _flood.is_gate_open(gid2) else 1.5


## Aplica al jugador los efectos de su cuenca: velocidad y
## chapoteo (el Banco recibe el suyo en _apply_chase_rooms).
func _apply_water() -> void:
	if _flood == null or _player == null:
		return
	var sector := FloodgateSystem.sector_at(_player.global_position)
	_player.set("water_speed_mult", _flood.player_speed_mult(sector))
	_player.set("water_noise_bonus", _flood.player_noise_bonus(sector))
