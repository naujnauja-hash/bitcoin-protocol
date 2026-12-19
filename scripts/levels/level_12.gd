extends BaseLevel
## THE BOARDROOM (Bloque 012) — datos y sistema propio del
## bloque. La lógica común vive en BaseLevel (Fase 1.5,
## Tarea 4 Fase B); este script declara los datos del bloque
## (métodos virtuales, Condición 1) y su sistema propio: la
## sala de juntas (ArmsBrokerSystem) con el cuarto killer,
## THE ARMS BROKER (GDD §3K), la casa de las armas de THE
## FAMILY — el EXPEDIENTE DE AUTORIZACION que crece con cada
## nodo, explosion, disparo y reporte de auditor: BAJO, los
## 2 Auditores en pareja solo patrullan; MEDIO, inspeccionan
## los nodos completados; ALTO, el Broker entra EN PERSONA
## hacia la ultima posicion de su expediente. Las
## trituradoras borran expediente (-30); la convocatoria le
## vende una reunion donde el jugador quiera. La caida es
## ceremonial: sellarlo en la SALA DE PANICO del este con
## los 4 nodos completados; sin su caida la salida no se
## abre. Y en este bloque sigue la PEACEMAKER del 011, en el
## suelo del pasillo oeste; cada disparo suyo alimenta el
## expediente (+15). Rompecabezas dominante: Transaction
## Routing en B/D/H y hash en F. Densidad de drones:
## 3 Scout + 2 Hunter, mas 2 Auditores. El Threat Director
## corre en el nivel del Acto III (hasta 3 adaptaciones).
##
## Posiciones de la interacción propia en la cadena de
## _try_interact (Condición 3): la recogida de la PEACEMAKER
## (comprobación en línea sobre _pm_pickup, sin función
## _nearest_*, como el original) va ENTRE los pickups del
## Arsenal y las estaciones, servida por el gancho genérico
## _try_level_interact_after_pickups(); los controles de la
## sala (_nearest_boardroom_control: trituradoras,
## convocatoria y sellado de panico) van en MID (tras las
## estaciones, antes de las puertas de persecución), por
## _try_level_interact_mid(). Sus prompts van en
## _extra_prompts_early() (tras la ventana, antes de los
## escondites) en el mismo orden que el original: primero la
## PEACEMAKER y después el control de la sala. El disparo
## con V va por _handle_level_input() (en el original la
## acción weapon_fire se evaluaba antes que la carga de la
## FRANKENSTEIN; son acciones distintas y no se solapan).
## La descarga de FRANKENSTEIN alimenta el expediente por
## el gancho genérico _on_frankenstein_discharged_level()
## y la explosión de un nodo por _on_node_exploded_level().
## La salida no se abre con el Broker libre (_can_exit),
## pero el original SÍ abría el panel del código final con
## el Broker libre y sellaba solo la salida dejando el
## código resuelto (_code_solved): eso se preserva con los
## ganchos genéricos _can_open_final() (devuelve true) y
## _on_exit_blocked_level() (registra el código resuelto),
## como en el 009. El reporte del Auditor queda como método
## propio del nivel (_on_auditor_reported, conectado por el
## propio nivel a la señal report_player), como en el
## 008/009.
##
## Objetivo: el original construía la línea como
## «…FRANKENSTEIN: %s - PEACEMAKER… - %s%s - JUNTA: %s»
## (frank, peacemaker, sufijo, adaptaciones, junta), es
## decir, con un separador literal « - » ANTES del sufijo
## de código/salida. La base compone frank + early + sufijo
## + adaptaciones + extra, así que ese separador literal
## se preserva devolviendo un segmento vacío tras el de la
## PEACEMAKER en _extra_objective_lines_early() y el
## segmento JUNTA en _extra_objective_lines(): el
## resultado es idéntico al original en los estados de la
## huella. (El estado «código resuelto con el Broker libre»
## no lo captura la huella; como en el 009, se anota con el
## segmento SALIDA SELLADA POR EL BROKER tras JUNTA.)

const FRAGMENTS := {"NodeB": "B4", "NodeD": "7C", "NodeF": "2E", "NodeH": "91"}
const PUZZLES := {"NodeB": "transaction_routing", "NodeD": "transaction_routing", "NodeF": "hash", "NodeH": "transaction_routing"}
const PUZZLE_SEEDS := {"NodeB": 12001, "NodeD": 12002, "NodeF": 12003, "NodeH": 12004}
const FINAL_CODE_SEED := 120120
const CAMPAIGN_BLOCK := 12
const NODE_TITLES := {
	"NodeB": "B - JUNTA OESTE",
	"NodeD": "D - JUNTA ESTE",
	"NodeF": "F - MESA CEREMONIAL",
	"NodeH": "H - NUCLEO DE JUNTAS",
}
const BOARD_CONTROL_RANGE := 2.8

var _hunters: Array = []
var _hunter_boosted := false
var _broker_sys: ArmsBrokerSystem = null
var _board_controls: Array = []
var _broker: Node3D = null
var _broker_defeated := false
var _auditors: Array = []
var _report_cooldown := 0.0
var _code_solved := false
var _board_armed_announced := false
var _tier_announced := 0
var _broker_tick_timer := 0.0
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
	_show_message("BLOQUE 012 THE BOARDROOM: THE ARMS BROKER no caza con los pies — caza con su EXPEDIENTE: cada nodo, explosion, disparo y reporte lo engorda. BAJO: sus Auditores patrullan; MEDIO: inspeccionan; ALTO: entra EL en persona. Las TRITURADORAS borran expediente; la CONVOCATORIA lo atrae. Sellalo en la SALA DE PANICO del este. Dominante: Transaction Routing.", 9.0)
	return true


func _register_level_systems() -> void:
	# Hunters estandar del Acto II: activos desde el inicio
	# (no dormidos como el primer Hunter del 004), con su
	# pulso de expulsion conectado al flujo del nivel.
	_hunters.clear()
	for hn in ["HunterDrone1", "HunterDrone2"]:
		var h = get_node_or_null(hn)
		if h:
			_hunters.append(h)
			if h.has_signal("flush_player"):
				h.flush_player.connect(_on_hunter_flush)
			if h.has_method("activate_hunter"):
				h.activate_hunter()
	_broker_sys = ArmsBrokerSystem.new()
	_board_controls = get_tree().get_nodes_in_group("boardroom_controls")
	_broker = get_node_or_null("ArmsBroker")
	_auditors = get_tree().get_nodes_in_group("auditors")
	for a in _auditors:
		if a.has_signal("report_player"):
			a.report_player.connect(_on_auditor_reported)
	_pm = get_node_or_null("PeacemakerWeapon")
	if _pm and _pm.has_method("setup"):
		_pm.setup("peacemaker", 8)
	_pm_pickup = get_tree().get_first_node_in_group("peacemaker_pickup")


func _tick_level_systems(delta: float) -> void:
	_apply_boardroom(delta)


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
## (mid): los controles de la sala de juntas (trituradoras
## de expedientes, la convocatoria y el sellado de panico).
func _try_level_interact_mid() -> bool:
	var bctl := _nearest_boardroom_control()
	if bctl != null:
		_use_boardroom_control(bctl)
		return true
	return false


## Prompts propios en su posición original de la cadena de
## prompts (tras la ventana saltable, antes de los
## escondites): primero la PEACEMAKER en el suelo y después
## el control de la sala más cercano.
func _extra_prompts_early() -> String:
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: PEACEMAKER (escopeta, ruido extremo)"
	var bctl := _nearest_boardroom_control()
	if bctl != null:
		return "[E] Usar: %s" % String(bctl.get("display_name"))
	return ""


## Disparo de la PEACEMAKER con V (acción weapon_fire).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_peacemaker_fire()


## Sin la caída del ARMS BROKER la salida no se abre.
func _can_exit() -> bool:
	return _broker_sys == null or _broker_sys.defeated


## El original abría el panel del código final con el
## Broker libre: solo la salida quedaba sellada (ver
## _can_exit).
func _can_open_final() -> bool:
	return true


## El código quedó reconstruido pero el Broker sigue libre:
## el código queda resuelto (_code_solved) y la salida
## sellada; al sellarlo en la sala de panico, el control de
## sellado abre la salida llamando a _open_exit() de nuevo.
func _on_exit_blocked_level() -> void:
	_code_solved = true
	_show_message("CODIGO RECONSTRUIDO (B4-7C-2E-91) — pero la salida sigue sellada: THE ARMS BROKER manda en el piso. Sellalo en la SALA DE PANICO del este.", 6.0)
	_update_objective()


## Al caer un nodo: se registra en el ArmsBrokerSystem
## (+20 al expediente, con la posicion DEL NODO; en MEDIO un
## Auditor va a inspeccionarlo), con 2 nodos los Hunters
## cazan mas rapido y al cuarto la sala de panico queda
## lista para el sellado. (El conteo ya incrementado por la
## base equivale al +1 del original.)
func _on_node_completed_level(node_id: String) -> void:
	if _broker_sys:
		var n = _find_node(node_id)
		if n == null:
			return
		_broker_sys.register_node_completed(node_id, n.global_position)
		_emit_noise("dossier_feed", n.global_position, 0.6)
		if _broker_sys.auditors_can_inspect():
			var auditor := _nearest_free_auditor(n.global_position)
			if auditor != null:
				auditor.set_audit_target(n.global_position)
		_apply_broker_target()
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("Con 2 nodos el piso aprieta — los HUNTERS cazan mas rapido.", 5.0)
		if _broker_sys.board_armed and not _board_armed_announced:
			_board_armed_announced = true
			_emit_noise("uplink_open", n.global_position, 0.8)
			_show_message("EXPEDIENTE COMPLETO: los 4 nodos son tuyos. Atrae al BROKER a la SALA DE PANICO (este) con la CONVOCATORIA y SELLALA. Reconstruye el codigo en la puerta del ESTE.", 6.0)


## La explosión de un nodo engorda el expediente (+20).
func _on_node_exploded_level(_node_id: String) -> void:
	if _broker_sys:
		_broker_sys.register_event("explosion")


## La descarga de FRANKENSTEIN cuenta como disparo de arma
## en el expediente del Broker (+15).
func _on_frankenstein_discharged_level(_targets: Array) -> void:
	if _broker_sys:
		_broker_sys.register_event("weapon")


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
	if _broker_sys:
		var lines: Array = ["JUNTA: %s" % _broker_sys.summary()]
		if not _broker_defeated and _code_solved:
			lines.append("SALIDA SELLADA POR EL BROKER")
		return lines
	return []


func _extra_status() -> String:
	if _broker_sys:
		return "EXPEDIENTE: %d (%s)%s" % [_broker_sys.dossier, _broker_sys.tier_name(), "  -  BROKER SELLADO" if _broker_defeated else ""]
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


## --- LA SALA DE JUNTAS: expediente, Auditores y el Broker ---

func _nearest_boardroom_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := BOARD_CONTROL_RANGE
	for c in _board_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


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


## Un AUDITOR lleno su deteccion y reporta la ultima posicion
## VISTA: el Banco Central investiga ese punto y el reporte
## engorda el expediente del Broker (+15). Método propio del
## nivel (lo conecta este nivel, no la base; se llama
## _on_auditor_reported y no _on_auditor_report para no
## chocar con el gancho de la base, como en el 008/009).
func _on_auditor_reported(seen_position: Vector3) -> void:
	if _bank and _bank.has_method("receive_sound"):
		_bank.receive_sound(seen_position, 0.95)
	_emit_noise("auditor_report", seen_position, 0.85)
	if _broker_sys:
		_broker_sys.register_event("auditor_report")
		_apply_broker_target()
	if _report_cooldown <= 0.0:
		_report_cooldown = 6.0
		_show_message("UN AUDITOR TE HA REPORTADO: el Banco Central investiga tu ultima posicion vista y el EXPEDIENTE del Broker crece.", 4.0)


## El Broker solo se mueve en persona con el expediente ALTO:
## su objetivo es la convocatoria que le vendieron o la
## auditoria del ultimo nodo (nunca la posicion del jugador).
func _apply_broker_target() -> void:
	if _broker == null or _broker_sys == null:
		return
	var t: Dictionary = _broker_sys.broker_target()
	if bool(t["has_target"]):
		_broker.set_target(t["position"], String(t["source"]))
	else:
		_broker.clear_target()


## Usar un control de la sala: trituradora (borra expediente),
## convocatoria (atrae al Broker a esa posicion) o el sellado
## de la sala de panico (su caida, con los 4 nodos).
func _use_boardroom_control(ctl: Node3D) -> void:
	if _broker_sys == null:
		return
	match String(ctl.get("control_kind")):
		"panic_seal":
			if _broker == null:
				return
			var pillar: String = _broker_sys.seal(_broker.global_position)
			if pillar != "":
				_broker_defeated = true
				_broker.mark_defeated()
				_emit_noise("panic_seal", ctl.global_position, 0.95)
				if _campaign:
					_campaign.defeat_killer("arms_broker")
					_campaign.save_to(CAMPAIGN_SAVE_PATH)
				_show_message("THE ARMS BROKER SELLADO EN LA SALA DE PANICO: WHO KNOWS WHO pierde el pilar de las ARMAS. Los Auditores pierden su cadena de autorizacion.", 6.0)
				if _code_solved and not _exit_open:
					_open_exit()
			elif not _broker_sys.board_armed:
				_show_message("EL SELLADO NO RESPONDE: faltan nodos (%d/4). La sala de panico solo se sella con el expediente completo." % fragments_collected, 3.5)
			else:
				_show_message("EL BROKER NO ESTA EN LA SALA DE PANICO: atraelos con la CONVOCATORIA de dentro de la sala (este) y vuelve a sellar.", 3.5)
		"summon":
			_broker_sys.summon(ctl.global_position)
			_apply_broker_target()
			_emit_noise("summon_call", ctl.global_position, 0.7)
			if _broker_sys.broker_deployed():
				_show_message("CONVOCATORIA ENVIADA: el Broker viene a esta posicion. Si es la de la sala de panico, sal y SELLA desde el control de fuera.", 4.5)
			else:
				_show_message("CONVOCATORIA ANOTADA, pero el expediente aun no es ALTO (%d/100): el Broker solo se mueve en persona con la autorizacion alta." % _broker_sys.dossier, 4.0)
		_:
			if _broker_sys.shred():
				_emit_noise("shredder", ctl.global_position, 0.55)
				_show_message("EXPEDIENTE TRITURADO: el dossier del Broker baja a %d/100 (%s). Su pelea pierde autorizacion." % [_broker_sys.dossier, _broker_sys.tier_name()], 4.0)
			else:
				_show_message("TRITURADORA EN ENFRIAMIENTO o expediente vacio: no hay nada que borrar ahora.", 3.0)
	_update_objective()


## Recoger la PEACEMAKER: el arma pasa al jugador con su
## municion de reserva; desde ese momento V dispara (ruido
## EXTREMADAMENTE alto, §3J) — y cada disparo engorda el
## expediente del Broker (+15).
func _collect_peacemaker() -> void:
	if _pm_pickup == null or not _pm_pickup.collect():
		return
	_has_pm = true
	_emit_noise("peacemaker_pickup", _pm_pickup.global_position, 0.3)
	_show_message("PEACEMAKER RECOGIDA: escopeta de doble canon (V para disparar, 2 en el canon + 8 de reserva). Ruido EXTREMO: cada disparo avisa a todo el piso Y alimenta el expediente del Broker. Incapacita secuaces y drones; jamas al Banco Central.", 6.0)
	_update_objective()


## Disparo de la PEACEMAKER (V): sin blanco en rango no gasta
## cartucho; sin cartuchos, V inicia la recarga temporizada.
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
	if _broker_sys:
		_broker_sys.register_event("weapon")
	_show_message("PEACEMAKER: %s incapacitado. TODO el piso oyo ese disparo — y el expediente del Broker crece." % target.name, 3.5)
	_update_objective()


## Ciclo de la sala: temporizadores del sistema puro, el arma
## encontrada siguiendo al jugador, el objetivo del Broker,
## los anuncios de nivel de autorizacion y la vigilancia de
## los Auditores en pareja (vision real con ocultacion).
func _apply_boardroom(delta: float) -> void:
	if _pm != null and _player != null:
		_pm.global_position = _player.global_position
	if _report_cooldown > 0.0:
		_report_cooldown -= delta
	if _broker_sys == null:
		return
	_broker_sys.tick(delta)
	_apply_broker_target()
	# La convocatoria se consume cuando el Broker llega a ella.
	if _broker != null and _broker_sys.summon_active:
		if _broker.global_position.distance_to(_broker_sys.summon_position) < 1.6:
			_broker_sys.clear_summon()
			_broker.clear_target()
	# Anuncios de nivel de autorizacion (una vez por subida).
	var t := _broker_sys.tier()
	if t > _tier_announced:
		_tier_announced = t
		if t == 1:
			_emit_noise("dossier_feed", _player.global_position, 0.6)
			_show_message("EXPEDIENTE EN MEDIO: los Auditores ya INSPECCIONAN los nodos que completes. Tritura el expediente para bajarlo.", 5.0)
		elif t == 2:
			_emit_noise("dossier_feed", _player.global_position, 0.6)
			_show_message("EXPEDIENTE EN ALTO: THE ARMS BROKER ENTRA EN PERSONA y sus refuerzos quedan autorizados. Tu sigilo era su barra de vida al reves.", 5.0)
	# Vigilancia de los Auditores, muestreada cada 0.2 s.
	_broker_tick_timer += delta
	if _broker_tick_timer < 0.2:
		return
	var step := _broker_tick_timer
	_broker_tick_timer = 0.0
	if _player == null:
		return
	var concealment := 0.0
	if _player.has_method("effective_concealment"):
		concealment = _player.effective_concealment()
	elif bool(_player.get("is_hiding")):
		concealment = 1.0
	for a in _auditors:
		a.observe(_player.global_position, concealment, step, 1.0)
