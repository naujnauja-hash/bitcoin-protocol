extends BaseLevel
## THE TRADING FLOOR (Bloque 011) — datos y sistema propio
## del bloque. La lógica común vive en BaseLevel (Fase 1.5,
## Tarea 4 Fase B); este script declara los datos del bloque
## (métodos virtuales, Condición 1) y su sistema propio: el
## piso de operaciones (TradingFloorSystem) sin killer — el
## CAOS SONORO de un ciclo de timbres por sector que el Banco
## Central investiga como evento (nunca al jugador) y que
## TAPA los pasos del jugador en el sector que suena; las
## consolas de distracción venden campanas falsas en sectores
## lejanos. Y en este bloque se encuentra la PEACEMAKER
## (GDD §3J): en el suelo del pasillo oeste, se recoge con E
## y se dispara con V (ruido extremo). El Threat Director
## corre en el nivel del Acto III (hasta 3 adaptaciones).
## Rompecabezas dominante: Block Sequence a velocidad
## (30 s por nodo) en B/D/H y hash en F. Densidad de drones:
## 3 Scout + 2 Hunter. Sin killer: la salida solo exige el
## código.
##
## Posiciones de la interacción propia en la cadena de
## _try_interact (Condición 3): la recogida de la PEACEMAKER
## (comprobación en línea sobre _pm_pickup, sin función
## _nearest_*, como el original) va ENTRE los pickups del
## Arsenal y las estaciones, servida por el gancho genérico
## _try_level_interact_after_pickups(); los controles del
## piso (_nearest_trading_control) van en MID (tras las
## estaciones, antes de las puertas de persecución), por
## _try_level_interact_mid(). Sus prompts van en
## _extra_prompts_early() (tras la ventana, antes de los
## escondites) en el mismo orden que el original: primero la
## PEACEMAKER y después el control del piso. El disparo con
## V va por _handle_level_input() (en el original la acción
## weapon_fire se evaluaba antes que la carga de la
## FRANKENSTEIN; son acciones distintas y no se solapan).
## El tapado de pasos del caos va por el gancho genérico
## _effective_player_noise().
##
## Objetivo: el original construía la línea como
## «…FRANKENSTEIN: %s - PEACEMAKER… - %s%s%s» (frank,
## peacemaker, sufijo, adaptaciones, piso), es decir, con un
## separador literal « - » ANTES del sufijo de código/salida.
## La base compone frank + early + sufijo + adaptaciones +
## extra, así que ese separador literal se preserva
## devolviendo un segmento vacío tras el de la PEACEMAKER en
## _extra_objective_lines_early() y el segmento PISO en
## _extra_objective_lines(): el resultado es idéntico al
## original en los cuatro estados de la huella.

const FRAGMENTS := {"NodeB": "3F", "NodeD": "9A", "NodeF": "C7", "NodeH": "2D"}
const PUZZLES := {"NodeB": "block_sequence", "NodeD": "block_sequence", "NodeF": "hash", "NodeH": "block_sequence"}
const PUZZLE_SEEDS := {"NodeB": 11001, "NodeD": 11002, "NodeF": 11003, "NodeH": 11004}
const FINAL_CODE_SEED := 110110
const CAMPAIGN_BLOCK := 11
const NODE_TITLES := {
	"NodeB": "B - MESA OESTE",
	"NodeD": "D - MESA ESTE",
	"NodeF": "F - PANTALLA CENTRAL",
	"NodeH": "H - NUCLEO DE OPERACIONES",
}
const TRADING_CONTROL_RANGE := 2.8

var _hunters: Array = []
var _hunter_boosted := false
var _trade_sys: TradingFloorSystem = null
var _trade_controls: Array = []
var _floor_armed_announced := false
var _pm: Node = null
var _has_pm := false
var _pm_pickup: Node3D = null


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
	_show_message("BLOQUE 011 THE TRADING FLOOR: el piso abandonado SUENA solo — los timbres ciclicos distraen al Banco Central y TAPAN tus pasos cerca del sector que suena. Las consolas venden campanas falsas. La PEACEMAKER esta en el suelo del pasillo oeste. Dominante: Block Sequence a velocidad (30 s).", 9.0)
	return true


func _register_level_systems() -> void:
	# Hunters estándar del Acto II: activos desde el inicio
	# (no dormidos como el primer Hunter del 004), con su
	# pulso de expulsión conectado al flujo del nivel.
	_hunters.clear()
	for hn in ["HunterDrone1", "HunterDrone2"]:
		var h = get_node_or_null(hn)
		if h:
			_hunters.append(h)
			if h.has_signal("flush_player"):
				h.flush_player.connect(_on_hunter_flush)
			if h.has_method("activate_hunter"):
				h.activate_hunter()
	_trade_sys = TradingFloorSystem.new()
	_trade_controls = get_tree().get_nodes_in_group("trading_controls")
	_pm = get_node_or_null("PeacemakerWeapon")
	if _pm and _pm.has_method("setup"):
		_pm.setup("peacemaker", 8)
	_pm_pickup = get_tree().get_first_node_in_group("peacemaker_pickup")


func _tick_level_systems(delta: float) -> void:
	_apply_trading(delta)


## Interacción propia entre los pickups y las estaciones
## (su posición original): recoger la PEACEMAKER del suelo
## (comprobación en línea, como el original).
func _try_level_interact_after_pickups() -> bool:
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			_collect_peacemaker()
			return true
	return false


## Interacción propia en su posición original de la cadena
## (mid): las consolas de distracción del piso (campana
## falsa en un sector lejano).
func _try_level_interact_mid() -> bool:
	var tctl := _nearest_trading_control()
	if tctl != null:
		_use_trading_control(tctl)
		return true
	return false


## Prompts propios en su posición original de la cadena de
## prompts (tras la ventana saltable, antes de los
## escondites): primero la PEACEMAKER en el suelo y después
## el control del piso más cercano.
func _extra_prompts_early() -> String:
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: PEACEMAKER (escopeta, ruido extremo)"
	var tctl := _nearest_trading_control()
	if tctl != null:
		return "[E] Usar: %s" % String(tctl.get("display_name"))
	return ""


## Caos sonoro: si el sector del jugador está sonando, el
## timbre TAPA sus pasos — el ruido efectivo emitido es 0.
func _effective_player_noise(noise: float) -> float:
	if _trade_sys and _trade_sys.is_masked(_sector_at(_player.global_position)):
		return 0.0
	return noise


## Disparo de la PEACEMAKER con V (acción weapon_fire).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_peacemaker_fire()


## Al caer un nodo: se registra en el TradingFloorSystem.
## Con 2 nodos los Hunters cazan más rápido; al cuarto, el
## piso queda intervenido. (El conteo ya incrementado por
## la base equivale al +1 del original.)
func _on_node_completed_level(node_id: String) -> void:
	if _trade_sys:
		var n = _find_node(node_id)
		if n == null:
			return
		_trade_sys.register_node_completed(node_id)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("Con 2 nodos el piso aprieta — los HUNTERS cazan mas rapido.", 5.0)
		if _trade_sys.floor_armed and not _floor_armed_announced:
			_floor_armed_announced = true
			_emit_noise("uplink_open", n.global_position, 0.8)
			_show_message("PISO INTERVENIDO: los 4 nodos son tuyos. Reconstruye el codigo en la puerta del ESTE.", 6.0)


## Segmento de la PEACEMAKER y el segmento vacío que
## preserva el separador literal « - » que el original
## ponía antes del sufijo de código/salida (ver la nota
## del encabezado).
func _extra_objective_lines_early() -> Array:
	var pm_txt := "PEACEMAKER: EN EL PASILLO OESTE"
	if _has_pm and _pm:
		pm_txt = "PEACEMAKER: %d/%d + %d (V)%s" % [
			int(_pm.get("ammo_in_chamber")), 2, int(_pm.get("reserve_ammo")),
			" RECARGANDO" if _pm.is_reloading() else ""]
	elif _has_pm:
		pm_txt = "PEACEMAKER: RECOGIDA"
	return [pm_txt, ""]


func _extra_objective_lines() -> Array:
	if _trade_sys:
		return ["PISO: %s" % _trade_sys.summary()]
	return []


func _extra_status() -> String:
	if _trade_sys:
		var ring := _trade_sys.ringing_sector()
		return "CAOS: %s" % (("SUENA " + ring.trim_prefix("Node")) if ring != "" else "silencio")
	return ""


## El pulso de un Hunter completó su carga: el nivel saca al
## jugador del escondite por su propio flujo (registro en el
## Director y reposición incluidos) y el pulso hace ruido.
func _on_hunter_flush() -> void:
	if _current_spot == null or _player == null or not bool(_player.get("is_hiding")):
		return
	_emit_noise("hunter_flush", _player.global_position, 0.7)
	_exit_hiding()
	_show_message("EL HUNTER TE EXPULSO DEL ESCONDITE con su pulso. No te escondas a su alcance.", 3.5)


## --- EL PISO: caos sonoro, distracciones y la PEACEMAKER ---

func _nearest_trading_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := TRADING_CONTROL_RANGE
	for c in _trade_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


## Sector (nodo) más cercano a una posición: el caos suena
## por sectores de nodo y la cobertura se juzga por ese
## sector.
func _sector_at(pos: Vector3) -> String:
	var best := ""
	var best_dist := 1e9
	for n in _nodes:
		var d: float = pos.distance_to(n.global_position)
		if d < best_dist:
			best_dist = d
			best = String(n.name)
	return best


func _node_by_id(node_id: String) -> Node3D:
	for n in _nodes:
		if String(n.name) == node_id:
			return n
	return null


## Usar una consola de distracción: campana falsa en el
## sector objetivo durante 8 s — el Banco Central investiga
## ese punto y el caos tapa al jugador que se mueva por allí.
func _use_trading_control(ctl: Node3D) -> void:
	if _trade_sys == null:
		return
	var node_id := String(ctl.get("target_node"))
	if _trade_sys.start_distraction(node_id):
		_show_message("CAMPANA FALSA en el sector %s: el Banco Central investigara ese timbre. Muevete tapado por el caos.", 4.0)
	else:
		_show_message("CONSOLA EN ENFRIAMIENTO o ese sector ya suena: la distraccion necesita unos segundos.", 3.0)
	_update_objective()


## Recoger la PEACEMAKER: el arma pasa al jugador con su
## munición de reserva; desde ese momento V dispara (ruido
## EXTREMADAMENTE alto, §3J).
func _collect_peacemaker() -> void:
	if _pm_pickup == null or not _pm_pickup.collect():
		return
	_has_pm = true
	_emit_noise("peacemaker_pickup", _pm_pickup.global_position, 0.3)
	_show_message("PEACEMAKER RECOGIDA: escopeta de doble canon (V para disparar, 2 en el canon + 8 de reserva). Ruido EXTREMO: cada disparo avisa a todo el piso. Incapacita secuaces y drones; jamas al Banco Central.", 6.0)
	_update_objective()


## Disparo de la PEACEMAKER (V): sin blanco en rango no
## gasta cartucho; sin cartuchos, V inicia la recarga
## temporizada.
func _try_peacemaker_fire() -> void:
	if not _has_pm or _pm == null or _finished:
		return
	if bool(_player.get("is_hiding")) or _active_node != null or _final_puzzle != null:
		return
	if _pm.is_reloading():
		return
	if int(_pm.get("ammo_in_chamber")) <= 0:
		if _pm.start_reload():
			_show_message("PEACEMAKER: recargando...", 2.0)
		else:
			_show_message("PEACEMAKER sin municion.", 2.0)
		return
	var target: Node3D = _pm.fire()
	if target == null:
		_show_message("PEACEMAKER: ningun secuaz en rango (12 m).", 2.0)
		return
	_emit_noise("peacemaker", _player.global_position, 1.0)
	if _director and _director.has_method("register_weapon_use"):
		_director.register_weapon_use("peacemaker")
	_show_message("PEACEMAKER: %s incapacitado. TODO el piso oyo ese disparo." % target.name, 3.5)
	_update_objective()


## Ciclo del piso: temporizadores del sistema puro, timbres
## que el nivel emite por el Sound Manager en la posición
## del nodo del sector (el Banco investiga el EVENTO) y el
## arma encontrada siguiendo al jugador.
func _apply_trading(delta: float) -> void:
	if _pm != null and _player != null:
		_pm.global_position = _player.global_position
	if _trade_sys == null:
		return
	_trade_sys.tick(delta)
	var bell := _trade_sys.consume_bell_event()
	if bell != "":
		var bn := _node_by_id(bell)
		if bn != null:
			_emit_noise("trading_bell", bn.global_position, 0.9)
			_show_message("TIMBRE EN EL SECTOR %s: el Banco Central oye el caos del piso.", 2.5)
