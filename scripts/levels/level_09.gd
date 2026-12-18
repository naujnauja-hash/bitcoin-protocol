extends BaseLevel
## MONETARY CONTROL (Bloque 009) — datos y sistema propio del
## bloque. La lógica común vive en BaseLevel (Fase 1.5, Tarea 4
## Fase B); este script declara los datos del bloque (métodos
## virtuales, Condición 1) y su sistema propio: la cámara de
## compensación (OilKingSystem) con el tercer killer, THE OIL
## KING (GDD §3K) — raciona la cámara congelando un sector por
## ranura (su nodo no responde sin energía y la oscuridad tapa
## al jugador dentro), detecta por sensores de consumo (cada
## nodo completado lo despacha a auditar la posición DEL NODO
## en persona) y los picos de consumo falsos le venden
## auditorías inventadas. Los AUDITORES del 008 vigilan la
## cámara (en el sector congelado detectan peor: la oscuridad
## suma ocultación del sistema). Sin GHOST nueva: se encontró
## en el 008; su lógica de disparo queda inerte sin recogida,
## servida por el gancho _handle_level_input (V), como en el
## original. Con este bloque se abre el Acto III.
##
## Posición de la interacción propia en la cadena de _try_interact
## (Condición 3): MID (tras las estaciones del Arsenal, antes de
## las puertas de persecución), servida por el gancho
## _try_level_interact_mid(), exactamente donde el original la
## evaluaba: primero la recogida de la GHOST (comprobación en
## línea sobre _ghost_pickup, sin función _nearest_*, como el
## original; inerte en este bloque) y después los controles de
## la cámara (_nearest_oil_control: picos de consumo falsos y
## la consola de liquidación/sellado). Su prompt va en
## _extra_prompts_early() (tras la ventana, antes de
## escondites) en el mismo orden interno: GHOST, luego control
## de la cámara. El veto del nodo sin energía va por
## _can_hack/_on_hack_denied. La salida no se abre con el Rey
## libre (_can_exit), pero el original SÍ abría el panel del
## código final con el Rey libre y sellaba solo la salida
## dejando el código resuelto (_code_solved): eso se preserva
## con los ganchos genéricos _can_open_final() (devuelve true)
## y _on_exit_blocked_level() (registra el código resuelto).

const FRAGMENTS := {"NodeB": "A7", "NodeD": "3C", "NodeF": "E9", "NodeH": "5B"}
const PUZZLES := {"NodeB": "hash", "NodeD": "transaction_routing", "NodeF": "hash", "NodeH": "transaction_routing"}
const PUZZLE_SEEDS := {"NodeB": 9001, "NodeD": 9002, "NodeF": 9003, "NodeH": 9004}
const FINAL_CODE_SEED := 90909
const CAMPAIGN_BLOCK := 9
const NODE_TITLES := {
	"NodeB": "B - CAMARA OESTE",
	"NodeD": "D - RESERVA ESTE",
	"NodeF": "F - EMISION ONE",
	"NodeH": "H - CONSOLA DE LIQUIDACION",
}
const GHOST_RANGE := 3.0
const OIL_CONTROL_RANGE := 2.8

var _hunters: Array = []
var _hunter_boosted := false
var _oil_sys: OilKingSystem = null
var _auditors: Array = []
var _ghost: Node = null
var _has_ghost := false
var _ghost_pickup: Node3D = null
var _oil_controls: Array = []
var _king: Node3D = null
var _king_defeated := false
var _code_solved := false
var _oil_tick_timer := 0.0
var _report_cooldown := 0.0
var _frozen_sector := ""
var _settlement_announced := false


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
	_show_message("BLOQUE 009 MONETARY CONTROL: THE OIL KING raciona la camara — congela un sector por ranura y su nodo no responde sin energia. Cada nodo que completes lo trae a auditarlo EN PERSONA. Su calendario se revela resolviendo Hash + Routing. Su caida: la consola de liquidacion, con el dentro de la reserva del este.", 8.0)
	return true


func _register_level_systems() -> void:
	# Hunters estandar: activos desde el inicio, con su pulso
	# de expulsion conectado al flujo del nivel.
	_hunters.clear()
	for hn in ["HunterDrone1", "HunterDrone2"]:
		var h = get_node_or_null(hn)
		if h:
			_hunters.append(h)
			if h.has_signal("flush_player"):
				h.flush_player.connect(_on_hunter_flush)
			if h.has_method("activate_hunter"):
				h.activate_hunter()
	_oil_sys = OilKingSystem.new()
	_oil_controls = get_tree().get_nodes_in_group("oil_controls")
	_king = get_node_or_null("OilKing")
	_auditors = get_tree().get_nodes_in_group("auditors")
	for a in _auditors:
		if a.has_signal("report_player"):
			a.report_player.connect(_on_auditor_reported)
	# Sin GHOST nueva en este bloque: se encontro en el 008.
	# (El nodo GhostWeapon no se coloca aqui; la logica de
	# disparo queda inerte sin recogida.)


func _tick_level_systems(delta: float) -> void:
	_apply_oil_king(delta)


## Disparo de la GHOST (V): entrada propia del bloque, llamada
## por el _input común de la base tras las acciones comunes,
## como en el original (inerte aquí: no hay recogida).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_ghost_fire()


## Interacción propia en su posición original de la cadena (mid):
## primero recoger la GHOST (comprobación en línea, como el
## original) y después los controles de la cámara.
func _try_level_interact_mid() -> bool:
	if _ghost_pickup != null and not bool(_ghost_pickup.get("collected")):
		if _player.global_position.distance_to(_ghost_pickup.global_position) <= PICKUP_RANGE:
			_collect_ghost()
			return true
	var octl := _nearest_oil_control()
	if octl != null:
		_use_oil_control(octl)
		return true
	return false


## Prompt propio en su posición original de la cadena de prompts
## (tras la ventana saltable, antes de los escondites): primero
## la GHOST y después el control de la cámara, como el original.
func _extra_prompts_early() -> String:
	if _ghost_pickup != null and not bool(_ghost_pickup.get("collected")):
		if _player.global_position.distance_to(_ghost_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: GHOST (pistola con silenciador)"
	var octl := _nearest_oil_control()
	if octl != null:
		return "[E] Usar: %s" % String(octl.get("display_name"))
	return ""


## Racionamiento del Oil King: un nodo sin energía (sector
## congelado) no responde.
func _can_hack(node_id: String) -> String:
	if _oil_sys != null and not _oil_sys.can_hack(node_id):
		return "EL NODO %s NO RESPONDE: THE OIL KING congelo su sector (energia de vuelta en %.0f s). La oscuridad del sector, eso si, te tapa." % [String(NODE_TITLES.get(node_id, node_id)), _oil_sys.slot_time_left()]
	return ""


func _on_hack_denied(n: Node3D) -> void:
	_emit_noise("network_denied", n.global_position, 0.45)


## Sin la caída del OIL KING la salida no se abre.
func _can_exit() -> bool:
	return _oil_sys == null or _oil_sys.defeated


## El original abría el panel del código final con el Rey
## libre: solo la salida quedaba sellada (ver _can_exit).
func _can_open_final() -> bool:
	return true


## El código quedó reconstruido pero el Rey sigue libre: el
## código queda resuelto (_code_solved) y la salida sellada;
## al caer el Rey, la consola de liquidación abre la salida
## desde _use_oil_control llamando a _open_exit() de nuevo.
func _on_exit_blocked_level() -> void:
	_code_solved = true
	_show_message("CODIGO RECONSTRUIDO (A7-3C-E9-5B) — pero la salida sigue sellada: THE OIL KING manda en la camara. Sellalo en la RESERVA del este desde la CONSOLA H.", 6.0)
	_update_objective()


## Al caer un nodo: el hackeo se registra en el OilKingSystem
## (sensores de consumo: el Rey y el auditor libre van a la
## posición DEL NODO), Hash + Routing revelan su calendario,
## con 2 nodos los Hunters cazan más rápido y al cuarto la
## liquidación queda lista (el conteo ya incrementado por la
## base equivale al +1 del original).
func _on_node_completed_level(node_id: String) -> void:
	if _oil_sys:
		var n = _find_node(node_id)
		if n == null:
			return
		_oil_sys.register_node_completed(node_id, n.global_position, String(_get_puzzles().get(node_id, "")))
		var auditor := _nearest_free_auditor(n.global_position)
		if auditor != null:
			auditor.set_audit_target(n.global_position)
		_apply_king_target()
		_emit_noise("king_audit", n.global_position, 0.8)
		_show_message("CONSUMO DETECTADO: THE OIL KING viene a auditar el nodo %s EN PERSONA. No te quedes en su sector." % _node_title(n), 4.5)
		if _oil_sys.calendar_revealed:
			_show_message("CALENDARIO DE SUMINISTRO REVELADO: el HUD muestra que sector congela el Rey y cual sigue.", 4.0)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("Con 2 nodos la camara te sigue el gasto — los HUNTERS cazan mas rapido.", 5.0)
		if _oil_sys.settlement_ready and not _settlement_announced:
			_settlement_announced = true
			_emit_noise("uplink_open", n.global_position, 0.8)
			_show_message("LIQUIDACION LISTA: atrae al REY a la RESERVA del este (pico falso de reserva) y dispara su corte desde la CONSOLA H. Sin su caida la salida no se abre.", 6.0)


## Segmento GHOST del objetivo: en el original iba tras
## FRANKENSTEIN y antes del sufijo de código (gancho early).
func _extra_objective_lines_early() -> Array:
	if _has_ghost and _ghost:
		return ["GHOST: %d/%d + %d (V)%s" % [
			int(_ghost.get("ammo_in_chamber")), 6, int(_ghost.get("reserve_ammo")),
			" RECARGANDO" if _ghost.is_reloading() else ""]]
	if _has_ghost:
		return ["GHOST: RECOGIDA"]
	return ["GHOST: LA DEL 008 (sin recogida aqui)"]


func _extra_objective_lines() -> Array:
	if _oil_sys:
		var lines: Array = ["CAMARA: %s" % _oil_sys.summary()]
		if not _king_defeated and _code_solved:
			lines.append("SALIDA SELLADA POR EL REY")
		return lines
	return []


func _extra_status() -> String:
	if _oil_sys:
		if _oil_sys.calendar_revealed:
			return "SECTOR %s %s %.0fs - SIGUIENTE %s" % [
				_oil_sys.current_sector(),
				"SELLANDO" if _oil_sys.is_sealing(_oil_sys.current_sector()) else "CONGELADO",
				_oil_sys.slot_time_left(), _oil_sys.next_sector()]
		return "SECTOR SIN ENERGIA: %s (calendario oculto)" % (
			_frozen_sector if _frozen_sector != "" else "ninguno")
	return ""


## El pulso de un Hunter completó su carga: el nivel saca al
## jugador del escondite por su propio flujo y el pulso hace ruido.
func _on_hunter_flush() -> void:
	if _current_spot == null or _player == null or not bool(_player.get("is_hiding")):
		return
	_emit_noise("hunter_flush", _player.global_position, 0.7)
	_exit_hiding()
	_show_message("EL HUNTER TE EXPULSO DEL ESCONDITE con su pulso. No te escondas a su alcance.", 3.5)


## --- LOS AUDITORES Y LA GHOST (heredados del 008) ---

func _nearest_free_auditor(pos: Vector3) -> Node3D:
	var best: Node3D = null
	var best_dist := 1.0e9
	for a in _auditors:
		if bool(a.get("incapacitated")):
			continue
		var d: float = pos.distance_to(a.global_position)
		if d < best_dist:
			best = a
			best_dist = d
	return best


## Recoger la GHOST: el arma pasa al jugador con su municion
## de reserva; desde ese momento V dispara (ruido bajo, §3J).
func _collect_ghost() -> void:
	if _ghost_pickup == null or not _ghost_pickup.collect():
		return
	_has_ghost = true
	_emit_noise("ghost_pickup", _ghost_pickup.global_position, 0.3)
	_show_message("GHOST RECOGIDA: pistola con silenciador (V para disparar, 6 en el cargador + 18 de reserva). Ruido bajo — pero el Banco la oye si esta cerca. Incapacita secuaces y drones; jamas al Banco Central.", 6.0)
	_update_objective()


## Disparo de la GHOST (V): sin blanco en rango no gasta bala;
## sin balas, V inicia la recarga temporizada del arma.
func _try_ghost_fire() -> void:
	if not _has_ghost or _ghost == null or _finished:
		return
	if bool(_player.get("is_hiding")) or _active_node != null or _final_puzzle != null:
		return
	if _ghost.is_reloading():
		return
	if int(_ghost.get("ammo_in_chamber")) <= 0:
		if _ghost.start_reload():
			_show_message("GHOST: recargando...", 2.0)
		else:
			_show_message("GHOST sin municion.", 2.0)
		return
	var target: Node3D = _ghost.fire()
	if target == null:
		_show_message("GHOST: ningun secuaz en rango (22 m).", 2.0)
		return
	_emit_noise("ghost", _player.global_position, 0.35)
	if _director and _director.has_method("register_weapon_use"):
		_director.register_weapon_use("ghost")
	if target.is_in_group("auditors"):
		_emit_noise("auditor_down", target.global_position, 0.5)
		_show_message("AUDITOR INCAPACITADO con la GHOST. Un secuaz menos — y el Banco no lo sabe todavia.", 4.0)
	else:
		_show_message("GHOST: %s incapacitado." % target.name, 3.0)
	_update_objective()


## Un AUDITOR lleno su deteccion y reporta la ultima posicion
## VISTA: el Banco Central investiga ese punto (la senal trae
## la posicion que el auditor vio, nunca una magica). Método
## propio del nivel (lo conecta este nivel, no la base; se
## llama _on_auditor_reported y no _on_auditor_report para no
## chocar con el gancho de la base, como en el 008).
func _on_auditor_reported(seen_position: Vector3) -> void:
	if _bank and _bank.has_method("receive_sound"):
		_bank.receive_sound(seen_position, 0.95)
	_emit_noise("auditor_report", seen_position, 0.85)
	if _report_cooldown <= 0.0:
		_report_cooldown = 6.0
		_show_message("UN AUDITOR TE HA REPORTADO: el Banco Central investiga tu ultima posicion vista. Rompe su linea de vision.", 4.0)


## --- LA CAMARA DE COMPENSACION: racionamiento, el Rey y sus controles ---

func _nearest_oil_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := OIL_CONTROL_RANGE
	for c in _oil_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


## Fija el objetivo del Rey desde el sistema: el pico falso
## manda; despues, la auditoria del ultimo nodo completado.
func _apply_king_target() -> void:
	if _king == null or _oil_sys == null:
		return
	var t: Dictionary = _oil_sys.king_target()
	if bool(t["has_target"]):
		_king.set_target(t["position"], String(t["source"]))
	else:
		_king.clear_target()


## Usar un control de la camara: pico de consumo falso (el
## Rey correra a auditar una posicion inventada) o la consola
## de liquidacion (su propio corte, solo con los 4 nodos y el
## Rey dentro de la reserva del este).
func _use_oil_control(ctl: Node3D) -> void:
	if _oil_sys == null:
		return
	if String(ctl.get("control_kind")) == "settlement":
		if _king == null:
			return
		var kpos: Vector3 = _king.global_position
		var pillar: String = _oil_sys.settle(kpos)
		if pillar != "":
			_king_defeated = true
			_king.mark_defeated()
			_emit_noise("settlement_seal", ctl.global_position, 0.95)
			if _campaign:
				_campaign.defeat_killer("oil_king")
				_campaign.save_to(CAMPAIGN_SAVE_PATH)
			_show_message("THE OIL KING SELLADO EN SU RESERVA A OSCURAS: su propio corte lo apago. WHO KNOWS WHO pierde el pilar de la ENERGIA — la red pasa a modo manual y ningun sector vuelve a congelarse.", 7.0)
			if _code_solved and not _exit_open:
				_open_exit()
		elif not _oil_sys.settlement_ready:
			_show_message("CONSOLA DE LIQUIDACION: faltan nodos (%d/4). El corte solo se puede disparar con la camara intervenida entera." % fragments_collected, 3.5)
		else:
			_show_message("CONSOLA DE LIQUIDACION: el Rey no esta dentro de la RESERVA del este. Atraelo con el pico falso de reserva.", 3.5)
	else:
		_oil_sys.place_consumption_spike(ctl.global_position)
		_apply_king_target()
		_emit_noise("consumption_spike", ctl.global_position, 0.7)
		_show_message("PICO DE CONSUMO FALSO plantado: THE OIL KING correra a auditar un gasto que no existe.", 3.5)
	_update_objective()


## Ciclo de la camara: temporizadores del racionamiento (con
## aviso al cambiar el sector congelado), el objetivo del Rey
## y la vigilancia de los AUDITORES (vision real; en el sector
## congelado la oscuridad tapa al jugador, +ocultacion del
## sistema).
func _apply_oil_king(delta: float) -> void:
	if _oil_sys == null:
		return
	_oil_sys.tick(delta)
	if _report_cooldown > 0.0:
		_report_cooldown -= delta
	var frozen_now := ""
	for s in OilKingSystem.SECTORS:
		if _oil_sys.is_frozen(s):
			frozen_now = s
	if frozen_now != _frozen_sector:
		if frozen_now != "":
			_emit_noise("sector_cut", _exit_position(), 0.75)
			_show_message("THE OIL KING CONGELA EL SECTOR %s: sin energia, su nodo no responde — pero su oscuridad te tapa." % frozen_now, 4.0)
		_frozen_sector = frozen_now
	_oil_tick_timer += delta
	if _oil_tick_timer < 0.2:
		return
	var step := _oil_tick_timer
	_oil_tick_timer = 0.0
	if _player == null:
		return
	var concealment := 0.0
	if _player.has_method("effective_concealment"):
		concealment = _player.effective_concealment()
	elif bool(_player.get("is_hiding")):
		concealment = 1.0
	var zone := ""
	if _sound:
		zone = _sound.zone_at(_player.global_position)
	var sector := ""
	for s in OilKingSystem.SECTORS:
		if String(OilKingSystem.SECTOR_ZONES[s]) == zone:
			sector = s
	if sector != "":
		concealment = minf(concealment + _oil_sys.darkness_concealment(sector), 1.0)
	for a in _auditors:
		a.observe(_player.global_position, concealment, step, 1.0)
