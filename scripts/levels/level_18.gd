extends BaseLevel
## THE DECISION CHAMBER (Bloque 018) — datos y sistema
## propio del bloque. La lógica común vive en BaseLevel
## (Fase 1.5, Tarea 4 Fase B); este script declara los
## datos del bloque (métodos virtuales, Condición 1) y su
## sistema propio: la cámara ceremonial donde se firman
## las decisiones, con el CAPÍTULO DOBLE del poder visible
## (GDD §3K): primero THE TECHNOCRAT (el operador que
## redacta) y después THE PRESIDENT (el firmante que
## firma), en secuencia (DecisionChamberSystem,
## scripts/levels/decision_chamber_system.gd): el
## Tecnócrata REESCRIBE la cámara cada 20 s con retardo de
## trámite; cegar sus 3 terminales de gestión (+8 s por
## canal) lo hace DESCENDER a su mesa, y el control de su
## silla registra su caída (pilar operador). Solo entonces
## entra el Presidente: su ciclo de firma promulga medidas
## que sellan sectores en rotación, interrumpibles por
## ruido fuerte cercano; reconstruir el código final
## (promulgar la decisión del jugador) lo derriba (pilar
## firmante) y abre la salida. La presión física la aporta
## THE SENTENCE, secuaz de élite pesado que captura como
## el Banco (sin caída de campaña), más 2 Auditores.
## Arsenal completo: FRANKENSTEIN mejorado (nivel 2, la
## mejora del 017 ya instalada), PEACEMAKER y GHOST con
## sus pickups en el nivel. Rompecabezas dominante del
## bloque (Campaign): Private Key Fragment en su forma
## final (key_chain) en los 5 nodos B/D/F/H/K, 45 s por
## nodo. Densidad de drones: 3 Scout + 2 Hunter.
##
## Posiciones de la interacción propia en la cadena de
## _try_interact (Condición 3): la PEACEMAKER y la GHOST
## en el suelo (comprobaciones en línea sobre sus pickups,
## sin función _nearest_*, como el original) van ENTRE los
## pickups del Arsenal y las estaciones, en ese orden
## (primero la PEACEMAKER), servidas por el gancho
## genérico _try_level_interact_after_pickups(); los
## controles de la cámara (_nearest_decision_control:
## terminales de gestión, la silla del Tecnócrata y la
## interrupción de la firma) van en MID (tras las
## estaciones, antes de las puertas de persecución), por
## _try_level_interact_mid(). El disparo con V va por
## _handle_level_input() (en el original la acción
## weapon_fire se evaluaba antes que la carga de la
## FRANKENSTEIN; son acciones distintas y no se solapan).
##
## Prompts: en el original los prompts de la PEACEMAKER,
## la GHOST y el control de la cámara iban DESPUÉS de la
## ventana saltable y ANTES de los escondites, en ese
## orden relativo, así que los tres se sirven desde
## _extra_prompts_early() (tras la ventana, antes de los
## escondites) en el mismo orden.
##
## Nodos y código final: la cámara deniega el hackeo de
## un nodo reescrito o sellado por una medida firmada —
## _can_hack() devuelve el motivo propio (con el porqué y
## los segundos de denegación del sistema) y
## _on_hack_denied() emite su ruido de denegación, como en
## el original. Sin la caída del Tecnócrata el panel del
## código final NO responde (la cámara se reescribe):
## _can_open_final() lo bloquea; el Presidente cae con el
## propio código reconstruido, en _on_exit_opened_level()
## (la base abre la salida y el nivel registra la caída
## del firmante y su pilar en la campaña).
##
## Objetivo: el original construía la línea como
## «…FRANKENSTEIN: %s - PEACEMAKER… · GHOST…%s%s%s»
## (frank, armas, sufijo, adaptaciones, cámara), es
## decir, con un separador literal « - » ANTES del sufijo
## de código/salida. La base compone frank + early +
## sufijo + adaptaciones + extra, así que ese separador
## literal se preserva devolviendo un segmento vacío tras
## el de las armas en _extra_objective_lines_early() y el
## segmento CAMARA en _extra_objective_lines(). El sufijo
## del 018 NO es el estándar (con el código listo manda
## primero la caída del Tecnócrata, y después derribar al
## Presidente): lo devuelve el gancho genérico nuevo
## _objective_suffix(), que la base llama desde
## _update_objective(). El estado de la cámara va en
## _extra_status().
##
## Ruido: el _emit_noise del original, tras entregar el
## ruido, interrumpía la firma del Presidente si el ruido
## era fuerte y cercano mientras firmaba. Esa reacción va
## por el gancho genérico nuevo _on_noise_emitted(), que
## la base llama al final de su _emit_noise() — así la
## reaccionan TODOS los ruidos del nivel, como en el
## original. El reporte de los Auditores se conecta a un
## método propio del nivel (_on_auditor_reported, como en
## el 008/009/012) para no chocar con la firma del gancho
## _on_auditor_report de la base.

const FRAGMENTS := {"NodeB": "3A", "NodeD": "F7", "NodeF": "08", "NodeH": "C9", "NodeK": "5E"}
const PUZZLES := {"NodeB": "key_chain", "NodeD": "key_chain", "NodeF": "key_chain", "NodeH": "key_chain", "NodeK": "key_chain"}
const PUZZLE_SEEDS := {"NodeB": 18001, "NodeD": 18002, "NodeF": 18003, "NodeH": 18004, "NodeK": 18005}
const FINAL_CODE_SEED := 180180
const CAMPAIGN_BLOCK := 18
const NODE_TITLES := {
	"NodeB": "B - MESA DE TASAS OESTE",
	"NodeD": "D - MESA DE TASAS ESTE",
	"NodeF": "F - CONSOLA DE DECISION",
	"NodeH": "H - MESA DE FIRMAS",
	"NodeK": "K - FRAGMENTO PRIMO",
}
const DECISION_CONTROL_RANGE := 2.8

var _hunters: Array = []
var _hunter_boosted := false

var _dc_sys: DecisionChamberSystem = null
var _dc_controls: Array = []
var _technocrat: Node3D = null
var _president: Node3D = null
var _sentence: Node3D = null
var _auditors: Array = []
var _tech_defeated := false
var _pres_defeated := false
var _pres_announced := false
var _code_solved := false
var _sentence_noise_timer := 0.0
var _dc_event_timer := 0.0
var _pm: Node = null
var _has_pm := false
var _pm_pickup: Node3D = null
var _ghost: Node = null
var _has_ghost := false
var _ghost_pickup: Node3D = null
var _active_weapon := ""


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
	_show_message("BLOQUE 018 THE DECISION CHAMBER: el capitulo doble del poder visible. EL TECNOCRATA reescribe la camara cada 20 s con retardo de tramite: ciega sus 3 TERMINALES DE GESTION (+8 s por canal) y descendera a su mesa — su SILLA registra su caida. Solo entonces entra EL PRESIDENTE a firmar: cada firma sella un sector; un ruido fuerte cerca de el la interrumpe. Reconstruir el codigo final promulga TU decision y lo derriba. THE SENTENCE patrulla pesado y captura como el Banco. Arsenal completo: FRANKENSTEIN mejorado, PEACEMAKER (oeste) y GHOST (este). Dominante: Private Key Fragment forma final, 45 s por nodo.", 10.0)
	return true


func _register_level_systems() -> void:
	# Hunters estandar del Acto II: activos desde el inicio (no
	# dormidos como el primer Hunter del 004), con su pulso de
	# expulsion conectado al flujo del nivel.
	_hunters.clear()
	for hn in ["HunterDrone1", "HunterDrone2"]:
		var h = get_node_or_null(hn)
		if h:
			_hunters.append(h)
			if h.has_signal("flush_player"):
				h.flush_player.connect(_on_hunter_flush)
			if h.has_method("activate_hunter"):
				h.activate_hunter()
	_dc_sys = DecisionChamberSystem.new()
	_dc_controls = get_tree().get_nodes_in_group("decision_controls")
	_technocrat = get_node_or_null("Technocrat")
	if _technocrat:
		_technocrat.set("desk_position", Vector3(0, 0, -14))
	_president = get_node_or_null("President")
	if _president:
		_president.set("desk_position", Vector3(8, 0, -23.5))
		_president.visible = false
	_sentence = get_node_or_null("Sentence")
	if _sentence and _sentence.has_signal("player_caught"):
		_sentence.player_caught.connect(_on_player_caught)
	_auditors = get_tree().get_nodes_in_group("auditors")
	for a in _auditors:
		if a.has_signal("report_player"):
			a.report_player.connect(_on_auditor_reported)
	_pm = get_node_or_null("PeacemakerWeapon")
	if _pm and _pm.has_method("setup"):
		_pm.setup("peacemaker", 8)
	_pm_pickup = get_tree().get_first_node_in_group("peacemaker_pickup")
	_ghost = get_node_or_null("GhostWeapon")
	if _ghost and _ghost.has_method("setup"):
		_ghost.setup("ghost", 18)
	_ghost_pickup = get_tree().get_first_node_in_group("ghost_pickup")
	# Arsenal completo del 018: FRANKENSTEIN llega MEJORADO
	# (la mejora del NUCLEO ESPEJO del 017 ya instalada:
	# cadena de 4 objetivos desde el inicio del bloque).
	if _frank:
		_frank.set("upgrade_level", 2)


func _tick_level_systems(delta: float) -> void:
	_apply_decision(delta)


## Interacción propia entre los pickups y las estaciones
## (su posición original): recoger la PEACEMAKER y después
## la GHOST del suelo (comprobaciones en línea, como el
## original).
func _try_level_interact_after_pickups() -> bool:
	# La PEACEMAKER en el suelo (Bloque 011): recogerla tiene
	# prioridad en su radio corto, como la GHOST en el 008.
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			_collect_peacemaker()
			return true
	if _ghost_pickup != null and not bool(_ghost_pickup.get("collected")):
		if _player.global_position.distance_to(_ghost_pickup.global_position) <= PICKUP_RANGE:
			_collect_ghost()
			return true
	return false


## Interacción propia en su posición original de la cadena
## (mid): los controles de la camara (terminales de
## gestion, la silla del Tecnocrata y la interrupcion
## de la firma del Presidente).
func _try_level_interact_mid() -> bool:
	var mctl := _nearest_decision_control()
	if mctl != null:
		_use_decision_control(mctl)
		return true
	return false


## Prompts propios: primero la PEACEMAKER, después la
## GHOST y después el control de la camara más cercano
## (su orden relativo original; ver la nota del
## encabezado).
func _extra_prompts_early() -> String:
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: PEACEMAKER (escopeta, ruido extremo)"
	if _ghost_pickup != null and not bool(_ghost_pickup.get("collected")):
		if _player.global_position.distance_to(_ghost_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: GHOST (pistola con silenciador, ruido bajo)"
	var mctl := _nearest_decision_control()
	if mctl != null:
		match String(mctl.get("control_kind")):
			"blind":
				return "[E] Cegar canal de gestion del Tecnocrata (+8 s de retardo)"
			"chair":
				return "[E] La silla del operador: registrar la caida del Tecnocrata descendido"
			"interrupt":
				return "[E] Interrumpir la firma del Presidente (anula la medida)"
			_:
				return "[E] Usar control de la camara"
	return ""


## Disparo del arma activa con V (acción weapon_fire).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_weapon_fire()


## Firma del Presidente: un ruido fuerte (intensidad
## >= 0.7) a <= 14 m de el mientras firma la interrumpe
## y la medida se anula (DecisionChamberSystem). En el
## original vivía dentro de _emit_noise; aquí llega por
## el gancho genérico _on_noise_emitted de la base, que
## recibe cada ruido del nivel tras entregarlo.
func _on_noise_emitted(_noise_type: String, pos: Vector3, fallback_intensity: float) -> void:
	if _dc_sys and _president and _dc_sys.is_signing():
		var dist: float = pos.distance_to(_president.global_position)
		if _dc_sys.report_noise(fallback_intensity, dist):
			_show_message("FIRMA INTERRUMPIDA POR EL RUIDO: la medida se ANULA antes de entrar en vigor. El Presidente tendra que volver a sentarse.", 4.5)
			_update_objective()


## Veto de hackeo de la camara: sector denegado por
## reescritura o sellado por una medida firmada; el
## motivo devuelto es el mensaje exacto del original.
func _can_hack(node_id: String) -> String:
	if _dc_sys and not _dc_sys.can_hack(node_id):
		var n = _find_node(node_id)
		var why := "DENEGADO POR REESCRITURA del Tecnocrata" if _dc_sys.denied_sector() == node_id else "SELLADO POR UNA MEDIDA FIRMADA del Presidente"
		return "NODO %s %s: no responde (%.0f s). La camara manda — por ahora." % [_node_title(n) if n else node_id, why, DecisionChamberSystem.NODE_DENY_SECONDS]
	return ""


## La denegación de un nodo hace su ruido en el nodo,
## como en el original.
func _on_hack_denied(node: Node3D) -> void:
	_emit_noise("decision_denied", node.global_position, 0.5)


## Sin la caida del Tecnocrata el panel del codigo final
## NO responde: la camara se reescribe
## (DecisionChamberSystem.can_reconstruct_code).
func _can_open_final() -> bool:
	return _dc_sys == null or _dc_sys.can_reconstruct_code()


## Al caer un nodo: el nodo es un tramite que pasa por la
## mesa del Tecnocrata (con retardo, se registra el evento
## con la posicion DEL NODO) y con 2 nodos los Hunters
## cazan mas rapido; un Auditor libre va a inspeccionar la
## posicion DEL NODO. (El conteo ya incrementado por la
## base equivale al +1 del original.)
func _on_node_completed_level(node_id: String) -> void:
	var n = _find_node(node_id)
	if n == null:
		return
	# La camara de decisiones (Bloque 018): cada nodo es un
	# tramite que pasa por la mesa del Tecnocrata (con
	# retardo) y un gasto visible para los Auditores, que
	# van a inspeccionar la posicion DEL NODO.
	if _dc_sys:
		_dc_sys.register_event(n.global_position)
	if fragments_collected >= 2 and not _hunter_boosted:
		_hunter_boosted = true
		for h in _hunters:
			h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
			h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
		_emit_noise("hunter_active", n.global_position, 0.85)
		_show_message("Con 2 nodos la camara se inquieta — los HUNTERS cazan mas rapido.", 5.0)
	var auditor := _nearest_free_auditor(n.global_position)
	if auditor != null:
		auditor.set_audit_target(n.global_position)


## La salida se abre (la base ya la abrió): reconstruir el
## codigo con el Tecnocrata caido PROMULGA la decision del
## jugador y derriba al Presidente (pilar firmante), como
## hacía el _open_exit del original antes de abrir.
func _on_exit_opened_level() -> void:
	# Capitulo doble: sin la caida del Tecnocrata el panel
	# ni siquiera responde (ver _can_open_final); reconstruir el
	# codigo con el Tecnocrata caido PROMULGA la decision del
	# jugador y derriba al Presidente (pilar firmante).
	if not _pres_defeated and _dc_sys:
		var pillar: String = _dc_sys.defeat_president_by_code()
		if pillar != "":
			_pres_defeated = true
			if _president:
				_president.mark_defeated()
			_emit_noise("president_fall", _exit_position(), 0.95)
			if _campaign:
				_campaign.defeat_killer("president")
				_campaign.save_to(CAMPAIGN_SAVE_PATH)
			_show_message("TU DECISION QUEDA PROMULGADA: EL PRESIDENTE CAE sin nadie que firme por el — WHO KNOWS WHO pierde el pilar del FIRMANTE. Y sin operador ni firmante, la salida se abre.", 6.0)


## Sufijo propio del 018 (gancho genérico _objective_suffix):
## con el codigo listo y el Tecnocrata vivo manda su
## caida; con el Tecnocrata caido, reconstruir derriba al
## Presidente.
func _objective_suffix() -> String:
	if _code_ready and not _exit_open and _dc_sys and not _dc_sys.can_reconstruct_code():
		return " - CODIGO LISTO: PRIMERO DEBE CAER EL TECNOCRATA"
	elif _code_ready and not _exit_open:
		return " - CODIGO: RECONSTRUYE EN LA PUERTA (ESTE) Y DERRIBA AL PRESIDENTE"
	elif _exit_open:
		return " - SALIDA ABIERTA"
	return ""


## Segmento de las armas (PEACEMAKER · GHOST) y el
## segmento vacío que preserva el separador literal « - »
## que el original ponía antes del sufijo de código/salida
## (ver la nota del encabezado).
func _extra_objective_lines_early() -> Array:
	var pm_txt := "PEACEMAKER: EN EL PASILLO OESTE"
	if _has_pm and _pm:
		pm_txt = "PEACEMAKER: %d/%d + %d (V)%s" % [
			int(_pm.get("ammo_in_chamber")), 2, int(_pm.get("reserve_ammo")),
			" RECARGANDO" if _pm.is_reloading() else ""]
	elif _has_pm:
		pm_txt = "PEACEMAKER: RECOGIDA"
	var gh_txt := "GHOST: EN EL PASILLO ESTE"
	if _has_ghost and _ghost:
		gh_txt = "GHOST: %d/%d + %d (V)%s" % [
			int(_ghost.get("ammo_in_chamber")), 6, int(_ghost.get("reserve_ammo")),
			" RECARGANDO" if _ghost.is_reloading() else ""]
	elif _has_ghost:
		gh_txt = "GHOST: RECOGIDA"
	return [pm_txt + " · " + gh_txt, ""]


func _extra_objective_lines() -> Array:
	if _dc_sys:
		return ["CAMARA: %s" % _dc_sys.summary()]
	return []


func _extra_status() -> String:
	if _dc_sys:
		if _pres_defeated:
			return "CAMARA: PODER VISIBLE CAIDO"
		elif _dc_sys.president_entered:
			if _dc_sys.is_signing():
				return "CAMARA: EL PRESIDENTE ESTA FIRMANDO (%ds)" % int(ceil(_dc_sys.sign_time_left()))
			else:
				return "CAMARA: FIRMA EN %ds" % int(ceil(_dc_sys.next_sign_in()))
		elif _dc_sys.technocrat_descended:
			return "CAMARA: TECNOCRATA DESCENDIDO — SU SILLA LE ESPERA"
		else:
			return "CAMARA: REESCRITURA EN %ds · CANALES %d/3" % [int(ceil(_dc_sys.rewrite_time_left())), _dc_sys.channels_blinded]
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


## --- LA CAMARA DE DECISIONES: controles, jefes y armas ---

func _nearest_decision_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := DECISION_CONTROL_RANGE
	for c in _dc_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


func _nearest_free_auditor(pos: Vector3) -> Node3D:
	var best: Node3D = null
	var best_dist := 1e9
	for a in _auditors:
		if bool(a.get("incapacitated")) or bool(a.get("has_target")):
			continue
		var d: float = pos.distance_to(a.global_position)
		if d < best_dist:
			best = a
			best_dist = d
	return best


## Reporte de un Auditor: el Banco Central investiga la
## posicion que el auditor VIO (nunca una magica). Se
## llama _on_auditor_reported y no _on_auditor_report
## para no chocar con la firma del gancho de la base
## (como en el 008/009/012).
func _on_auditor_reported(seen_position: Vector3) -> void:
	_emit_noise("auditor_report", seen_position, 0.85)
	if _bank and _bank.has_method("receive_sound"):
		_bank.receive_sound(seen_position, 0.85)


## Usar un control de la camara: cegar un canal del
## Tecnocrata, activar su silla con el descendido (su
## caida) o interrumpir la firma del Presidente.
func _use_decision_control(ctl: Node3D) -> void:
	if _dc_sys == null:
		return
	match String(ctl.get("control_kind")):
		"blind":
			if _dc_sys.blind_channel(String(ctl.get("control_id"))):
				_emit_noise("channel_blind", ctl.global_position, 0.55)
				if _dc_sys.technocrat_descended:
					if _technocrat:
						_technocrat.descend_to_desk(Vector3(0, 0, -14))
					_show_message("TERCER CANAL CEGADO: al Tecnocrata ya no le ejecuta nadie. DESCIENDE en persona a su mesa central — ahi queda expuesto: activa el control de su SILLA.", 6.0)
				else:
					_show_message("CANAL CEGADO (%d/3): cada orden del Tecnocrata tarda +8 s mas en ejecutarse. Su reescritura ahora llega cada %d s." % [_dc_sys.channels_blinded, int(DecisionChamberSystem.new().effective_rewrite_interval()) if false else int(20.0 + 8.0 * _dc_sys.channels_blinded)], 4.5)
			elif _tech_defeated:
				_show_message("EL TECNOCRATA YA CAYO: sus terminales no responden a nadie.", 3.0)
			elif _dc_sys.all_channels_blinded():
				_show_message("TODOS LOS CANALES CEGADOS: el Tecnocrata ya descendio a su mesa.", 3.0)
			else:
				_show_message("ESTE CANAL YA ESTA CEGADO: busca las otras terminales de gestion.", 3.0)
		"chair":
			var pillar: String = _dc_sys.defeat_technocrat()
			if pillar != "":
				_tech_defeated = true
				if _technocrat:
					_technocrat.mark_defeated()
				_emit_noise("technocrat_fall", ctl.global_position, 0.9)
				if _campaign:
					_campaign.defeat_killer("technocrat")
					_campaign.save_to(CAMPAIGN_SAVE_PATH)
				if _president:
					_president.enter_chamber()
				_show_message("LA SILLA QUEDA VACIA: THE TECHNOCRAT CAE y WHO KNOWS WHO pierde el pilar del OPERADOR — los sistemas ya no se reescriben en directo. Y la puerta se abre para el que firma: EL PRESIDENTE entra en la camara.", 7.0)
			elif _tech_defeated:
				_show_message("LA SILLA DEL OPERADOR SIGUE VACIA: el Tecnocrata ya cayo.", 3.0)
			else:
				_emit_noise("decision_denied", ctl.global_position, 0.5)
				_show_message("LA SILLA NO RESPONDE: el Tecnocrata sigue operando desde arriba. Ciega sus 3 terminales de gestion y descendera en persona.", 4.0)
		"interrupt":
			if _dc_sys.interrupt_signature():
				_emit_noise("decision_rewrite", ctl.global_position, 0.75)
				_show_message("FIRMA INTERRUMPIDA POR EL CONTROL: la medida se ANULA antes de entrar en vigor. El Presidente tendra que volver a sentarse.", 4.5)
			elif _pres_defeated:
				_show_message("EL PRESIDENTE YA CAYO: nadie firma en esta camara.", 3.0)
			elif not _dc_sys.president_entered:
				_show_message("SIN FIRMANTE TODAVIA: el Presidente solo entra cuando cae el Tecnocrata.", 3.0)
			else:
				_show_message("EL PRESIDENTE NO ESTA FIRMANDO AHORA: espera a que se siente (o haz ruido fuerte cerca de el mientras firma).", 3.5)
	_update_objective()


## Recoger la PEACEMAKER: el arma pasa al jugador con su
## municion de reserva; desde ese momento V dispara el
## arma activa (la ultima recogida).
func _collect_peacemaker() -> void:
	if _pm_pickup == null or not _pm_pickup.collect():
		return
	_has_pm = true
	_active_weapon = "peacemaker"
	_emit_noise("peacemaker_pickup", _pm_pickup.global_position, 0.3)
	_show_message("PEACEMAKER RECOGIDA: escopeta de doble canon (V para disparar, 2 en el canon + 8 de reserva). Ruido EXTREMO: cada disparo avisa a todo el piso. Incapacita secuaces y drones; jamas al Banco Central.", 6.0)
	_update_objective()


## Recoger la GHOST: pistola con silenciador, precisa y de
## ruido bajo; pasa a ser el arma activa (V).
func _collect_ghost() -> void:
	if _ghost_pickup == null or not _ghost_pickup.collect():
		return
	_has_ghost = true
	_active_weapon = "ghost"
	_emit_noise("ghost_pickup", _ghost_pickup.global_position, 0.3)
	_show_message("GHOST RECOGIDA: pistola con silenciador (V para disparar, 6 en el cargador + 18 de reserva). Precisa y de ruido bajo — pero no nulo. Incapacita secuaces y drones; jamas al Banco Central.", 6.0)
	_update_objective()


## Disparo del arma activa (V): sin blanco en rango no gasta
## cartucho; sin cartuchos, V inicia la recarga temporizada.
## PEACEMAKER: ruido extremo. GHOST: ruido bajo. Un disparo
## cerca del Presidente mientras firma interrumpe la firma
## si su ruido le llega fuerte (ver _apply_decision).
func _try_weapon_fire() -> void:
	if _finished or bool(_player.get("is_hiding")) or _active_node != null or _final_puzzle != null:
		return
	var w: Node = null
	var label := ""
	if _active_weapon == "peacemaker" and _has_pm:
		w = _pm
		label = "PEACEMAKER"
	elif _active_weapon == "ghost" and _has_ghost:
		w = _ghost
		label = "GHOST"
	else:
		return
	if w.is_reloading():
		return
	if int(w.get("ammo_in_chamber")) <= 0:
		if w.start_reload():
			_show_message("%s: recargando..." % label, 2.0)
		else:
			_show_message("%s sin municion." % label, 2.0)
		return
	var target: Node3D = w.fire()
	if target == null:
		_show_message("%s: ningun secuaz en rango." % label, 2.0)
		return
	_emit_noise(w.noise_profile(), _player.global_position, 1.0 if label == "PEACEMAKER" else 0.35)
	if target.is_in_group("auditors"):
		_emit_noise("auditor_down", target.global_position, 0.5)
	if _director and _director.has_method("register_weapon_use"):
		_director.register_weapon_use(label.to_lower())
	_show_message("%s: %s incapacitado." % [label, target.name], 3.5)
	_update_objective()


## Ciclo de la camara: temporizadores del sistema puro, los
## eventos de reescritura y de medida consumidos por el
## nivel, los cuerpos de los dos jefes, los Auditores, el
## paso pesado de THE SENTENCE y las armas siguiendo al
## jugador. El Tecnocrata solo conoce posiciones PASADAS
## ya tramitadas; el Presidente firma en su mesa.
func _apply_decision(delta: float) -> void:
	if _pm != null and _player != null:
		_pm.global_position = _player.global_position
	if _ghost != null and _player != null:
		_ghost.global_position = _player.global_position
	if _dc_sys == null:
		return
	_dc_sys.tick(delta)
	# Tramites: el nivel registra la posicion del jugador
	# cada segundo; el sistema solo la conoce 5 s despues.
	_dc_event_timer += delta
	if _dc_event_timer >= 1.0 and _player != null:
		_dc_event_timer = 0.0
		_dc_sys.register_event(_player.global_position)
	# Evento de reescritura: el nivel aplica el efecto que
	# no vive en el sistema puro (puerta o temporizador).
	var ev: Dictionary = _dc_sys.consume_rewrite_event()
	if not ev.is_empty():
		_emit_noise("decision_rewrite", _player.global_position if _player else Vector3.ZERO, 0.75)
		match String(ev.get("kind", "")):
			"node_deny":
				_show_message("REESCRITURA DEL TECNOCRATA: el sector %s queda DENEGADO %d s. Detecta con retardo de tramite: esto responde a donde ESTUVISTE." % [String(ev.get("sector", "")).trim_prefix("Node"), int(DecisionChamberSystem.NODE_DENY_SECONDS)], 4.5)
			"door_lock":
				var locked := false
				for d in _chase_doors:
					if d.has_method("lock_for") and not d.is_locked():
						d.lock_for(float(ev.get("door_lock_seconds", 8.0)))
						locked = true
						break
				_show_message("REESCRITURA DEL TECNOCRATA: una puerta de persecucion queda RE-SELLADA %d s (retardo de tramite)." % int(ev.get("door_lock_seconds", 8.0)) if locked else "REESCRITURA DEL TECNOCRATA: intento re-sellar una puerta, pero todas ya estaban bloqueadas.", 4.0)
			"timer_cut":
				if _active_node != null:
					_active_node.remaining_time = maxf(_active_node.remaining_time - float(ev.get("timer_cut_seconds", 5.0)), 1.0)
					_show_message("REESCRITURA DEL TECNOCRATA: el temporizador de tu nodo se ACORTA %d s." % int(ev.get("timer_cut_seconds", 5.0)), 4.0)
				else:
					_show_message("REESCRITURA DEL TECNOCRATA: recalcula los parametros de la camara (sin nodo en hackeo, el recorte no muerde).", 3.5)
	# Medida promulgada por una firma completada.
	var sealed := _dc_sys.consume_measure_event()
	if sealed != "":
		_emit_noise("measure_sealed", _president.global_position if _president else Vector3.ZERO, 0.9)
		_show_message("MEDIDA PROMULGADA: el Presidente FIRMO y el sector %s queda SELLADO %d s. Una firma interrumpida — ruido fuerte cerca de el — la habria anulado." % [sealed.trim_prefix("Node"), int(DecisionChamberSystem.SEAL_SECONDS)], 5.0)
	# El Tecnocrata se mueve a lo ultimo que su tramite ya
	# proceso (nunca a la posicion actual del jugador).
	if _technocrat and not _tech_defeated and not bool(_technocrat.get("descended")):
		if _dc_sys.has_known_position():
			_technocrat.set_target(_dc_sys.known_position(), "paperwork_delay")
	# El Presidente: entra tras la caida, firma en su mesa.
	if _president and _dc_sys.president_entered and not _pres_defeated:
		if not _pres_announced:
			_pres_announced = true
			_emit_noise("signature_pen", _president.global_position, 0.3)
		var signing_now: bool = _dc_sys.is_signing()
		_president.set("signing", signing_now)
		if signing_now:
			_president.set_target(Vector3(8, 0, -23.5), "signing_desk")
			if _president.global_position.distance_to(Vector3(8, 0, -21.5)) > 2.5:
				_president.global_position = Vector3(8, 0, -21.5)
	# Auditores: vigilan por vision real (deteccion 0..1).
	if _player != null:
		var concealment := 0.0
		if _player.has_method("effective_concealment"):
			concealment = _player.effective_concealment()
		elif bool(_player.get("is_hiding")):
			concealment = 1.0
		for a in _auditors:
			a.observe(_player.global_position, concealment, delta)
	# THE SENTENCE se oye venir: paso pesado periodico.
	if _sentence and bool(_sentence.get("is_moving")) and not bool(_sentence.get("incapacitated")):
		_sentence_noise_timer -= delta
		if _sentence_noise_timer <= 0.0:
			_sentence_noise_timer = 1.1
			_emit_noise("sentence_steps", _sentence.global_position, 0.65)
