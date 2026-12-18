extends Node3D
## THE DECISION CHAMBER — Bloque 018 (v0.30): la camara
## ceremonial donde se firman las decisiones, con el
## CAPITULO DOBLE del poder visible (GDD §3K): primero
## THE TECHNOCRAT (el operador que redacta) y despues
## THE PRESIDENT (el firmante que firma), en secuencia.
## Hereda integro el bucle de los bloques anteriores
## (rompecabezas, codigo final manual, escondites, Flipper,
## Sound Manager, Protocol Loop, Arsenal completo y
## Hunters) y anade lo suyo (DecisionChamberSystem,
## scripts/levels/decision_chamber_system.gd): el
## Tecnocrata REESCRIBE la camara cada 20 s con retardo de
## tramite; cegar sus 3 terminales de gestion (+8 s por
## canal) lo hace DESCENDER a su mesa, y el control de su
## silla registra su caida (pilar operador). Solo entonces
## entra el Presidente: su ciclo de firma promulga medidas
## que sellan sectores en rotacion, interrumpibles por
## ruido fuerte cercano; reconstruir el codigo final
## (promulgar la decision del jugador) lo derriba (pilar
## firmante) y abre la salida. La presion fisica la aporta
## THE SENTENCE, secuaz de elite pesado que captura como
## el Banco (sin caida de campana), mas 2 Auditores.
## Arsenal completo: FRANKENSTEIN mejorado (nivel 2, la
## mejora del 017 ya instalada), PEACEMAKER y GHOST con
## sus pickups en el nivel. Rompecabezas dominante del
## bloque (Campaign): Private Key Fragment en su forma
## final (key_chain) en los 5 nodos B/D/F/H/K, 45 s por
## nodo. Densidad de drones: 3 Scout + 2 Hunter.



const FRAGMENTS := {"NodeB": "3A", "NodeD": "F7", "NodeF": "08", "NodeH": "C9", "NodeK": "5E"}
const PUZZLES := {"NodeB": "key_chain", "NodeD": "key_chain", "NodeF": "key_chain", "NodeH": "key_chain", "NodeK": "key_chain"}
const PUZZLE_SEEDS := {"NodeB": 18001, "NodeD": 18002, "NodeF": 18003, "NodeH": 18004, "NodeK": 18005}
const FINAL_CODE_SEED := 180180
const INTERACT_RANGE := 3.0
const EXIT_RANGE := 4.0
## Marco de campaña (GDD §5): este nivel es el Bloque 018 y su
## compleción, el uso del Flipper y el nivel del Threat Director se
## registran en el estado persistido de Campaign.
const CAMPAIGN_BLOCK := 18
const CAMPAIGN_SAVE_PATH := "user://bitcoin_protocol_campaign.json"

var _player: Node3D
var _bank: Node3D
var _emp: Node
var _flipper: Node
var _frank: Node = null
var _pickups: Array = []
var _stations: Array = []
var _nodes: Array = []
var _active_node: Node3D = null
var fragments_collected := 0
var _exit_open := false
var _finished := false
var _cooldowns := {}
var _alarm_timer := 0.0
var _noise_timer := 0.0
var _restart_timer := -1.0

var _hud_objective: Label
var _hud_status: Label
var _hud_prompt: Label
var _hud_hack: Label
var _hud_message: Label
var _hud_big: Label
var _door_panel: MeshInstance3D
var _door_shape: CollisionShape3D
var _door_light: OmniLight3D
var _door_glow: MeshInstance3D
var _alarm_light: OmniLight3D

var _puzzle: NodePuzzle = null
var _puzzle_panel: PanelContainer
var _puzzle_title: Label
var _puzzle_info: Label
var _puzzle_feedback: Label
var _puzzle_buttons: Array[Button] = []

var _sound: Node = null
var _current_zone := ""
var _bank_zone := ""

var _hiding_spots: Array = []
var _chase_doors: Array = []
var _vault_windows: Array = []
var _current_spot: Node3D = null
var _hide_duration := 0.0
var _director: Node = null
var _campaign: Campaign = null
var _campaign_result: Dictionary = {}
var _director_timer := 0.0
var _run_flush := 0.0
var _puzzle_started_msec := 0
var _announced_adaptations := {}
var _was_chasing := false
var _since_chase_ended := -1.0
var _lock_applied := {}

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

var _code_ready := false
var _final_puzzle: FinalCodePuzzle = null
var _final_panel: PanelContainer
var _final_title: Label
var _final_info: Label
var _final_feedback: Label
var _final_code_label: Label
var _final_buttons: Array[Button] = []


func _ready() -> void:
	_player = get_tree().get_first_node_in_group("player")
	_bank = get_tree().get_first_node_in_group("central_bank")
	if _player:
		_emp = _player.get_node_or_null("EMPDevice")
		_flipper = _player.get_node_or_null("FlipperDevice")
		_frank = _player.get_node_or_null("Frankenstein")
		if _frank:
			_frank.discharged.connect(_on_frankenstein_discharged)
			_frank.charge_started.connect(_on_frankenstein_charge_started)
	_pickups = get_tree().get_nodes_in_group("pickups")
	_stations = get_tree().get_nodes_in_group("workshop_stations")
	_hiding_spots = get_tree().get_nodes_in_group("hiding_spots")
	_chase_doors = get_tree().get_nodes_in_group("chase_doors")
	_vault_windows = get_tree().get_nodes_in_group("vault_windows")
	for d in _chase_doors:
		if d.has_signal("forced_open"):
			d.forced_open.connect(_on_door_forced_open)
	_director = get_node_or_null("ThreatDirector")
	_sound = get_node_or_null("SoundManager")
	# Marco de campaña (GDD §5): cargar el estado persistido, fijar
	# el nivel del Threat Director según el acto del bloque y
	# restaurar la disponibilidad del Flipper entre bloques (§3E).
	_campaign = Campaign.new()
	_campaign.load_from(CAMPAIGN_SAVE_PATH)
	if _director:
		_director.set("current_level", Campaign.tier_for_block(CAMPAIGN_BLOCK))
	if _flipper and _flipper.has_method("advance_to_level"):
		_flipper.advance_to_level(CAMPAIGN_BLOCK)
		if _flipper.has_method("restore_last_used_level"):
			_flipper.restore_last_used_level(_campaign.flipper_last_used_block)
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
			a.report_player.connect(_on_auditor_report)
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
	_nodes = get_tree().get_nodes_in_group("bitcoin_nodes")
	if _director:
		for s in _hiding_spots:
			_director.register_spot_position(String(s.get("spot_id")), s.global_position)
		for n in _nodes:
			_director.register_node_position(String(n.name), n.global_position)
			if _director.has_method("register_node_order"):
				_director.register_node_order(["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"])
		if _director.has_method("register_window_position"):
			for w in _vault_windows:
				_director.register_window_position(String(w.get("window_id")), w.global_position)
				if _director.has_method("register_window_wait_position"):
					_director.register_window_wait_position(String(w.get("window_id")), w.global_position + Vector3(0, 0, -3.4))
		if _director.has_method("register_door_position"):
			for d in _chase_doors:
				_director.register_door_position(String(d.get("door_id")), d.global_position)
	for n in _nodes:
		n.node_completed.connect(_on_node_completed)
		n.node_exploded.connect(_on_node_exploded)
		_cooldowns[n.name] = 0.0
	if _bank and _bank.has_signal("player_caught"):
		_bank.player_caught.connect(_on_player_caught)
	var exit_zone := get_node_or_null("ExitPortal/ExitZone") as Area3D
	if exit_zone:
		exit_zone.body_entered.connect(_on_exit_body_entered)
	_door_panel = get_node_or_null("ExitPortal/DoorPanel")
	_door_shape = get_node_or_null("ExitPortal/DoorBody/DoorShape")
	_door_light = get_node_or_null("ExitPortal/DoorLight")
	_door_glow = get_node_or_null("ExitPortal/GlowPlane")
	_alarm_light = get_node_or_null("AlarmLight")
	_hud_objective = get_node_or_null("HUD/ObjectiveLabel")
	_hud_status = get_node_or_null("HUD/StatusLabel")
	_hud_prompt = get_node_or_null("HUD/PromptLabel")
	_hud_hack = get_node_or_null("HUD/HackLabel")
	_hud_message = get_node_or_null("HUD/MessageLabel")
	_hud_big = get_node_or_null("HUD/BigLabel")
	_build_puzzle_ui()
	_build_final_ui()
	_update_objective()
	_show_message("BLOQUE 018 THE DECISION CHAMBER: el capitulo doble del poder visible. EL TECNOCRATA reescribe la camara cada 20 s con retardo de tramite: ciega sus 3 TERMINALES DE GESTION (+8 s por canal) y descendera a su mesa — su SILLA registra su caida. Solo entonces entra EL PRESIDENTE a firmar: cada firma sella un sector; un ruido fuerte cerca de el la interrumpe. Reconstruir el codigo final promulga TU decision y lo derriba. THE SENTENCE patrulla pesado y captura como el Banco. Arsenal completo: FRANKENSTEIN mejorado, PEACEMAKER (oeste) y GHOST (este). Dominante: Private Key Fragment forma final, 45 s por nodo.", 10.0)


func _input(event: InputEvent) -> void:
	if _finished:
		return
	if event.is_action_pressed("interact"):
		_try_interact()
	elif event.is_action_pressed("emp"):
		_try_emp()
	elif event.is_action_pressed("flipper"):
		_try_flipper()
	elif event.is_action_pressed("weapon_fire"):
		_try_weapon_fire()
	elif event.is_action_pressed("weapon_charge"):
		_try_charge_start()
	elif event.is_action_released("weapon_charge"):
		_try_charge_release()


## Emite un ruido por el Sound Manager; sin manager, entrega directa
## al Banco Central con la intensidad base del perfil equivalente.
func _emit_noise(noise_type: String, pos: Vector3, fallback_intensity: float) -> void:
	if _sound and _sound.has_method("emit_noise"):
		_sound.emit_noise(noise_type, pos)
	elif _bank and _bank.has_method("receive_sound"):
		_bank.receive_sound(pos, fallback_intensity)
	# Firma del Presidente: un ruido fuerte (intensidad
	# >= 0.7) a <= 14 m de el mientras firma la interrumpe
	# y la medida se anula (DecisionChamberSystem).
	if _dc_sys and _president and _dc_sys.is_signing():
		var dist: float = pos.distance_to(_president.global_position)
		if _dc_sys.report_noise(fallback_intensity, dist):
			_show_message("FIRMA INTERRUMPIDA POR EL RUIDO: la medida se ANULA antes de entrar en vigor. El Presidente tendra que volver a sentarse.", 4.5)
			_update_objective()


## Protocol Loop fase 4 (GDD §3I): aplica a jugador y Banco Central
## los modificadores de la habitación (ChaseRooms) según la zona en
## la que está cada uno. Idempotente; el nivel lo llama cada tick
## físico y las pruebas lo invocan tras teletransportar.
func _apply_chase_rooms() -> void:
	if _sound == null:
		return
	if _player:
		var pz: String = _sound.zone_at(_player.global_position)
		var pp := ChaseRooms.profile_for_zone(pz)
		_player.set("room_concealment_bonus", float(pp["concealment_bonus"]))
		_player.set("room_stamina_regen_mult", float(pp["stamina_regen_mult"]))
	if _bank:
		var bz: String = _sound.zone_at(_bank.global_position)
		_bank_zone = bz
		var bp := ChaseRooms.profile_for_zone(bz)
		var bank_speed := float(bp["bank_speed_mult"])
		_bank.set("room_speed_multiplier", bank_speed)
		_bank.set("room_view_multiplier", float(bp["bank_view_mult"]))


func _exit_position() -> Vector3:
	var portal := get_node_or_null("ExitPortal") as Node3D
	if portal:
		return portal.global_position
	return Vector3(27.2, 0, 0)


func _near_exit() -> bool:
	if _player == null:
		return false
	return _player.global_position.distance_to(_exit_position()) <= EXIT_RANGE


const HIDE_RANGE := 2.4


func _nearest_hiding_spot() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := HIDE_RANGE
	for s in _hiding_spots:
		var d: float = _player.global_position.distance_to(s.global_position)
		if d <= best_dist:
			best = s
			best_dist = d
	return best


func _enter_hiding(spot: Node3D) -> void:
	# Protocol Loop fase 3: esconderse dentro de los 12 s siguientes
	# al fin de una persecución es el patrón que el Director aprende.
	if _since_chase_ended >= 0.0 and _director and _director.has_method("register_hide_after_chase"):
		_director.register_hide_after_chase(String(spot.get("spot_id")))
		_since_chase_ended = -1.0
	_current_spot = spot
	_hide_duration = 0.0
	var p: Vector3 = spot.hide_position()
	_player.global_position = Vector3(p.x, _player.global_position.y, p.z)
	_player.enter_hiding(spot, float(spot.concealment()))
	_show_message("Escondido: %s. Pulsa E para salir." % spot.display_name(), 3.0)


func _exit_hiding() -> void:
	if _current_spot == null:
		return
	var spot := _current_spot
	var p: Vector3 = spot.exit_position()
	_player.global_position = Vector3(p.x, _player.global_position.y, p.z)
	_player.exit_hiding()
	_current_spot = null
	if _director and _director.has_method("register_hiding"):
		_director.register_hiding(String(spot.get("spot_id")), _hide_duration)
	_show_message("Saliste del escondite.", 2.0)


const DOOR_RANGE := 2.8
const VAULT_RANGE := 2.6


func _nearest_chase_door() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := DOOR_RANGE
	for d in _chase_doors:
		var dist: float = _player.global_position.distance_to(d.global_position)
		if dist <= best_dist:
			best = d
			best_dist = dist
	return best


func _nearest_vault_window() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := VAULT_RANGE
	for w in _vault_windows:
		var dist: float = _player.global_position.distance_to(w.global_position)
		if dist <= best_dist:
			best = w
			best_dist = dist
	return best


func _on_door_forced_open(door: Node3D) -> void:
	_emit_noise("door", door.global_position, 0.4)
	_show_message("El Banco Central forzó la puerta %s." % door.get("door_id"), 3.0)


func _try_interact() -> void:
	if _player == null:
		return
	# Escondido: E siempre sale del escondite.
	if bool(_player.get("is_hiding")):
		_exit_hiding()
		return
	if _active_node != null or _final_puzzle != null:
		return
	# Arsenal (GDD §3J): recoger componentes/basura y usar estaciones
	# tiene prioridad en su radio corto, como los escondites.
	var pickup := _nearest_pickup()
	if pickup != null:
		_collect_pickup(pickup)
		return
	# La PEACEMAKER en el suelo (Bloque 011): recogerla tiene
	# prioridad en su radio corto, como la GHOST en el 008.
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			_collect_peacemaker()
			return
	if _ghost_pickup != null and not bool(_ghost_pickup.get("collected")):
		if _player.global_position.distance_to(_ghost_pickup.global_position) <= PICKUP_RANGE:
			_collect_ghost()
			return
	var station := _nearest_station()
	if station != null:
		_use_station(station)
		return
	# Controles de la camara (Bloque 018): terminales de
	# gestion, la silla del Tecnocrata y la interrupcion
	# de la firma del Presidente.
	var mctl := _nearest_decision_control()
	if mctl != null:
		_use_decision_control(mctl)
		return
	# Protocol Loop (GDD §3I): puerta de persecución y ventana saltable
	# tienen prioridad en su radio (son herramientas de huida).
	var door := _nearest_chase_door()
	if door != null:
		if door.toggle():
			if _director and _director.has_method("register_door_use"):
				_director.register_door_use(String(door.get("door_id")))
			_emit_noise("door", door.global_position, 0.4)
			_show_message("Puerta %s." % ("cerrada" if door.get("is_closed") else "abierta"), 2.0)
		else:
			_show_message("Puerta bloqueada electrónicamente (%.0f s)." % float(door.get("lock_remaining")), 2.5)
		return
	var win := _nearest_vault_window()
	if win != null:
		var target: Vector3 = win.cross_position(_player.global_position)
		_player.global_position = target
		if _director and _director.has_method("register_vault"):
			_director.register_vault(String(win.get("window_id")))
		if _player.has_method("spend_stamina"):
			_player.spend_stamina(float(win.get("stamina_cost")))
		_emit_noise("vault", win.global_position, 0.5)
		_show_message("Saltaste la ventana. El Banco Central tendrá que rodear.", 2.5)
		return
	# Esconderse tiene prioridad sobre nodos/puerta en su radio corto.
	var spot := _nearest_hiding_spot()
	if spot != null:
		_enter_hiding(spot)
		return
	# Prioridad: reconstrucción del código final en la puerta de escape.
	if _code_ready and not _exit_open and _near_exit():
		# Sin la caida del Tecnocrata el panel NO responde:
		# la camara se reescribe (DecisionChamberSystem).
		if _dc_sys and not _dc_sys.can_reconstruct_code():
			_emit_noise("decision_denied", _exit_position(), 0.5)
			_show_message("EL PANEL DEL CODIGO NO RESPONDE: la camara se reescribe mientras el Tecnocrata opere. Ciega sus 3 terminales, hazlo descender y vacia su SILLA primero.", 5.0)
			return
		_open_final()
		_show_message("Reconstruye el codigo final: promulgar TU decision derriba al Presidente. El Banco Central sigue patrullando.", 3.0)
		return
	for n in _nodes:
		if n.state == n.NodeState.IDLE and _cooldowns.get(n.name, 0.0) <= 0.0:
			if _player.global_position.distance_to(n.global_position) <= INTERACT_RANGE:
				# La camara se defiende: sector denegado por
				# reescritura o sellado por una medida firmada.
				if _dc_sys and not _dc_sys.can_hack(String(n.name)):
					_emit_noise("decision_denied", n.global_position, 0.5)
					var why := "DENEGADO POR REESCRITURA del Tecnocrata" if _dc_sys.denied_sector() == String(n.name) else "SELLADO POR UNA MEDIDA FIRMADA del Presidente"
					_show_message("NODO %s %s: no responde (%.0f s). La camara manda — por ahora." % [_node_title(n), why, DecisionChamberSystem.NODE_DENY_SECONDS], 3.5)
					return
				_active_node = n
				n.start_hacking()
				_open_puzzle(n)
				_show_message("Hackeando %s... no te alejes." % _node_title(n), 3.0)
				return


const PICKUP_RANGE := 2.6
const STATION_RANGE := 3.0


func _nearest_pickup() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := PICKUP_RANGE
	for p in _pickups:
		if bool(p.get("collected")):
			continue
		var d: float = _player.global_position.distance_to(p.global_position)
		if d <= best_dist:
			best = p
			best_dist = d
	return best


func _nearest_station() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := STATION_RANGE
	for s in _stations:
		var d: float = _player.global_position.distance_to(s.global_position)
		if d <= best_dist:
			best = s
			best_dist = d
	return best


func _collect_pickup(pickup: Node3D) -> void:
	if _frank == null or not pickup.collect():
		return
	_emit_noise("pickup", pickup.global_position, 0.25)
	if String(pickup.get("item_kind")) == "scrap":
		_frank.add_scrap(int(pickup.get("scrap_amount")))
		_show_message("Basura recogida: %d restos. Llévala al PROCESADOR (este) para hacer SCRAP FUEL." % int(_frank.get("scrap_carried")), 3.5)
	else:
		_frank.collect_component(String(pickup.get("item_id")))
		_show_message("Componente: %s (%d/5). Ensambla FRANKENSTEIN en el TALLER (oeste)." % [
			String(pickup.get("display_name")), _frank.components_collected()], 3.5)
	_update_objective()


func _use_station(station: Node3D) -> void:
	if _frank == null:
		return
	if String(station.get("station_kind")) == "workshop":
		if bool(_frank.get("is_assembled")):
			_show_message("FRANKENSTEIN ya está ensamblada. Mantén Q para cargarla (3 s) y suelta para la descarga en cadena.", 3.5)
		elif _frank.assemble():
			_emit_noise("craft", station.global_position, 0.45)
			_show_message("FRANKENSTEIN ENSAMBLADA. Necesita SCRAP FUEL: procesa basura en el PROCESADOR (este).", 5.0)
		else:
			_show_message("Faltan componentes para FRANKENSTEIN: %d/5 recogidos." % _frank.components_collected(), 3.5)
	else:
		var made: int = _frank.process_scrap()
		if made > 0:
			_emit_noise("craft", station.global_position, 0.45)
			_show_message("Procesados: +%d SCRAP FUEL (total %d). Cada descarga gasta 1 por objetivo." % [made, int(_frank.get("scrap_fuel"))], 4.0)
		else:
			_show_message("Sin basura suficiente: cada SCRAP FUEL cuesta 2 restos (tienes %d)." % int(_frank.get("scrap_carried")), 3.5)
	_update_objective()


func _try_charge_start() -> void:
	if _frank == null or bool(_player.get("is_hiding")) or _active_node != null or _final_puzzle != null:
		return
	if not bool(_frank.get("is_assembled")):
		_show_message("FRANKENSTEIN aún no existe: recoge sus 5 componentes y ensámblala en el TALLER (oeste).", 3.0)
		return
	if not _frank.start_charge():
		_show_message("FRANKENSTEIN sin SCRAP FUEL: procesa basura en el PROCESADOR (este).", 3.0)


func _try_charge_release() -> void:
	if _frank == null or not bool(_frank.get("is_charging")):
		return
	var was_full: bool = float(_frank.get("charge_fraction")) >= 0.99
	_frank.release_charge()
	if not was_full:
		_show_message("Carga interrumpida: perdiste la mitad de la energía. Mantén Q los 3 s completos.", 3.0)
	_update_objective()


func _on_frankenstein_charge_started() -> void:
	_emit_noise("frankenstein_charge", _player.global_position, 0.55)
	_show_message("CHARGE → HASH → CONNECT… mantén Q: la cadena conecta a los drones cercanos.", 3.0)


func _on_frankenstein_discharged(targets: Array) -> void:
	_emit_noise("frankenstein_discharge", _player.global_position, 0.85)
	if _director and _director.has_method("register_weapon_use"):
		_director.register_weapon_use("frankenstein")
	_show_message("BLOCKCHAIN DISCHARGE: %d objetivo(s) incapacitado(s) en cadena. SCRAP FUEL restante: %d." % [
		targets.size(), int(_frank.get("scrap_fuel"))], 4.5)
	_update_objective()


func _try_flipper() -> void:
	if _flipper == null or not _flipper.has_method("activate_flipper"):
		return
	if not _flipper.can_use():
		_show_message("Flipper en enfriamiento de campaña: vuelve en el nivel %d." % _flipper.next_available_level(), 3.0)
		return
	var ally = _flipper.activate_flipper()
	if ally != null:
		_emit_noise("flipper", _player.global_position, 0.45)
		if _campaign:
			_campaign.record_flipper_use(CAMPAIGN_BLOCK)
			_campaign.save_to(CAMPAIGN_SAVE_PATH)
		if _director and _director.has_method("register_flipper_use"):
			_director.register_flipper_use(String(ally.name))
		_show_message("FLIPPER: %s dominado. Te sigue y ataca drones hostiles hasta que lo destruyan." % ally.name, 4.0)
	else:
		_show_message("Flipper: ningún dron enemigo a menos de 6 m.", 2.5)
	_update_objective()


func _try_emp() -> void:
	if _emp and _emp.has_method("activate_emp"):
		if _emp.activate_emp():
			_emit_noise("emp", _player.global_position, 0.5)
			# El EMP tambien aturde el equipo de vigilancia de
			# los AUDITORES alcanzados (disable_for, en el grupo
			# electronico): no incapacita personas, las ciega.
			if _director and _director.has_method("register_emp_use"):
				_director.register_emp_use()
			_show_message("EMP activado. Drones cercanos desactivados 12 s.", 3.0)
		else:
			_show_message("Sin cargas EMP.", 2.0)
		_update_objective()


const ADAPTATION_NAMES := {
	"inspect_favorite_spot": "inspeccionara tu escondite favorito",
	"acoustic_vigilance": "vigilancia acustica reforzada",
	"electronic_countermeasures": "contramedidas electronicas en los drones",
	"heightened_alert": "alerta reforzada y busquedas mas largas",
	"guard_next_station": "vigila la siguiente estacion probable",
	"intercept_favorite_window": "interceptara tu ventana favorita",
	"lock_favorite_door": "bloqueo electronico en tu puerta repetida",
	"post_chase_inspection": "inspeccionara escondites tras la persecucion",
}


func _apply_director() -> void:
	if _director == null:
		return
	_director.tick(1.0)
	var m: Dictionary = _director.evaluate_adaptations()
	if _bank and _bank.has_method("apply_director_modifiers"):
		_bank.apply_director_modifiers(m)
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		d.set("director_view_multiplier", float(m.get("drone_view_mult", 1.0)))
	for aid in m.get("active", []):
		if not _announced_adaptations.has(aid):
			_announced_adaptations[aid] = true
			_show_message("EL BANCO CENTRAL SE ADAPTA: %s." % ADAPTATION_NAMES.get(aid, aid), 4.0)
	# Bloqueo electrónico (fase 3): al activarse la adaptación, el
	# Director bloquea UNA vez la puerta aprendida; si expira, podrá
	# volver a bloquearla en una activación posterior.
	if bool(m.get("has_lock", false)):
		var lid := String(m.get("lock_door_id", ""))
		if lid != "" and not _lock_applied.has(lid):
			for d in _chase_doors:
				if String(d.get("door_id")) == lid and d.has_method("lock_for"):
					d.lock_for(float(m.get("lock_duration", 8.0)))
					_lock_applied[lid] = true
					_show_message("EL BANCO CENTRAL BLOQUEA ELECTRONICAMENTE LA PUERTA %s." % lid, 4.0)
	else:
		_lock_applied.clear()
	_update_objective()


func _physics_process(delta: float) -> void:
	# Protocol Loop fase 3: detectar el fin de una persecución para
	# poder registrar el escondite inmediato posterior (12 s).
	if _bank:
		var chasing_now: bool = int(_bank.get("current_state")) == 3
		if _was_chasing and not chasing_now:
			_since_chase_ended = 0.0
			if _director and _director.has_method("register_chase_ended"):
				_director.register_chase_ended()
		_was_chasing = chasing_now
	if _since_chase_ended >= 0.0:
		_since_chase_ended += delta
		if _since_chase_ended > 12.0:
			_since_chase_ended = -1.0
	if _player and bool(_player.get("is_hiding")):
		_hide_duration += delta
	# Threat Director activo: registrar correr y reevaluar cada 1 s.
	if _player and bool(_player.get("is_running")) and float(_player.get("current_noise_level")) > 0.3:
		_run_flush += delta
		if _run_flush >= 1.0:
			if _director and _director.has_method("register_running"):
				_director.register_running(_run_flush)
			_run_flush = 0.0
	_director_timer += delta
	if _director_timer >= 1.0:
		_director_timer = 0.0
		_apply_director()
	# Sound Manager (GDD §3F): los pasos del jugador se emiten como
	# eventos con propagación por zonas A–G; sin manager, puente directo.
	_noise_timer -= delta
	if _noise_timer <= 0.0:
		_noise_timer = 0.3
		if _player:
			var noise: float = _player.get("current_noise_level")
			if noise >= 0.0 and _sound and _sound.has_method("emit_player_noise"):
				_sound.emit_player_noise(noise, _player.global_position,
					bool(_player.get("is_crouching")))
			elif noise > 0.3 and _bank and _bank.has_method("receive_sound"):
				_bank.receive_sound(_player.global_position, noise)
	# Zona actual del jugador (HUD): cambia al cruzar de sector.
	if _player and _sound:
		var zid: String = _sound.zone_at(_player.global_position)
		if zid != _current_zone:
			_current_zone = zid
	# Habitaciones diferenciadas (fase 4): aplicar los modificadores
	# de la sala de cada uno (jugador y Banco) cuando cambian de zona.
	_apply_chase_rooms()
	_apply_decision(delta)

	for key in _cooldowns:
		if _cooldowns[key] > 0.0:
			_cooldowns[key] = maxf(_cooldowns[key] - delta, 0.0)
			if _cooldowns[key] == 0.0:
				var n = _find_node(key)
				if n and n.state == n.NodeState.EXPLODED:
					n.state = n.NodeState.IDLE
					_set_screen(n, Color(1.0, 0.45, 0.05))

	if _alarm_timer > 0.0:
		_alarm_timer -= delta
		if _alarm_light:
			_alarm_light.light_energy = 2.5 + sin(Time.get_ticks_msec() / 90.0) * 1.5
		if _alarm_timer <= 0.0 and _alarm_light:
			_alarm_light.light_energy = 0.0

	# Hackeo en curso: el progreso lo marca el rompecabezas (ver
	# _on_puzzle_option); aquí solo se vigila la cercanía y el temporizador.
	if _active_node != null and not _finished:
		var n = _active_node
		if n.state == n.NodeState.HACKING:
			if _player.global_position.distance_to(n.global_position) > INTERACT_RANGE + 0.6:
				n.cancel_hacking()
				_active_node = null
				_close_puzzle()
				_show_message("Conexion interrumpida: te alejaste del nodo.", 3.0)
				_hud_hack.text = ""
			else:
				_hud_hack.text = "HACKEO %s  %d%%  -  SOBRECARGA EN %d s" % [
					_node_title(n), int(n.progress * 100.0), int(ceil(n.remaining_time))]
		else:
			_active_node = null
			_close_puzzle()
			_hud_hack.text = ""

	# Reconstrucción en curso: hay que quedarse junto a la puerta.
	if _final_puzzle != null and not _finished:
		if not _near_exit():
			_close_final()
			_show_message("Reconstruccion interrumpida: te alejaste de la puerta.", 3.0)
			_hud_hack.text = ""
		else:
			_hud_hack.text = "CODIGO FINAL  %s  (%d/5)" % [
				_final_puzzle.code_so_far(), _final_puzzle.placed_count()]

	_update_prompt()
	_update_status()

	if _restart_timer > 0.0:
		_restart_timer -= delta
		if _restart_timer <= 0.0:
			get_tree().reload_current_scene()


func _process(delta: float) -> void:
	# Animación de apertura de la puerta de escape.
	if _exit_open and _door_panel and _door_panel.position.y < 6.8:
		_door_panel.position.y = minf(_door_panel.position.y + delta * 1.6, 6.8)
		if _door_shape:
			_door_shape.position.y = _door_panel.position.y


func _on_node_completed(n: Node3D) -> void:
	_emit_noise("node_complete", n.global_position, 0.4)
	# La camara de decisiones (Bloque 018): cada nodo es un
	# tramite que pasa por la mesa del Tecnocrata (con
	# retardo) y un gasto visible para los Auditores, que
	# van a inspeccionar la posicion DEL NODO.
	if _dc_sys:
		_dc_sys.register_event(n.global_position)
	if fragments_collected + 1 >= 2 and not _hunter_boosted:
		_hunter_boosted = true
		for h in _hunters:
			h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
			h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
		_emit_noise("hunter_active", n.global_position, 0.85)
		_show_message("Con 2 nodos la camara se inquieta — los HUNTERS cazan mas rapido.", 5.0)
	var auditor := _nearest_free_auditor(n.global_position)
	if auditor != null:
		auditor.set_audit_target(n.global_position)
	if _director and _director.has_method("register_puzzle_completed"):
		var secs := 0.0
		if _puzzle_started_msec > 0:
			secs = float(Time.get_ticks_msec() - _puzzle_started_msec) / 1000.0
		_director.register_puzzle_completed(String(n.name), secs)
	fragments_collected += 1
	_set_screen(n, Color(0.2, 1.0, 0.45))
	_show_message("NODO %s COMPLETADO - Fragmento del codigo: %s  (%d/5)" % [
		_node_title(n), FRAGMENTS.get(n.name, "??"), fragments_collected], 5.0)
	if _active_node == n:
		_active_node = null
		_close_puzzle()
		_hud_hack.text = ""
	if fragments_collected >= 5 and not _code_ready:
		_code_ready = true
		_show_message("FRAGMENTOS COMPLETOS (5/5). Ve a la puerta del ESTE y pulsa E para reconstruir el codigo final.", 7.0)
	_update_objective()


func _on_node_exploded(n: Node3D) -> void:
	if _director and _director.has_method("register_computer_explosion"):
		_director.register_computer_explosion()
	_set_screen(n, Color(1.0, 0.1, 0.1))
	_cooldowns[n.name] = 10.0
	_alarm_timer = 5.0
	_emit_noise("explosion", n.global_position, 1.0)
	_show_message("SOBRECARGA: el nodo exploto y el Banco Central conoce tu zona.", 5.0)
	if _active_node == n:
		_active_node = null
		_close_puzzle()
		_hud_hack.text = ""


func _open_exit() -> void:
	# Capitulo doble: sin la caida del Tecnocrata el panel
	# ni siquiera responde (ver _open_final); reconstruir el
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
	_exit_open = true
	_emit_noise("door", _exit_position(), 0.4)
	if _door_glow:
		_door_glow.visible = true
	if _door_light:
		_door_light.light_color = Color(1.0, 0.55, 0.1)
		_door_light.light_energy = 3.0
	_show_message("CODIGO RECONSTRUIDO (3A-F7-08-C9-5E) - LA SALIDA ESTA ABIERTA. SAL AHORA.", 6.0)


func _on_exit_body_entered(body: Node3D) -> void:
	if _finished or not _exit_open:
		return
	if body.is_in_group("player"):
		_finished = true
		# Marco de campaña (GDD §5): el bloque queda completado en el
		# estado persistido y se anuncia el siguiente de la cadena.
		var next_label := "FIN DE LA CADENA"
		if _campaign:
			_campaign_result = _campaign.complete_block(CAMPAIGN_BLOCK)
			_campaign.save_to(CAMPAIGN_SAVE_PATH)
			var nb := int(_campaign_result.get("next_block", 0))
			if nb > 0:
				var info := Campaign.block_info(nb)
				next_label = "SIGUIENTE: %s %s (ACTO %s)" % [
					info["label"], info["title"], info["act_roman"]]
		_hud_big.text = "ESCAPASTE\nBLOQUE 018 COMPLETADO\n%s" % next_label
		_hud_big.visible = true
		_restart_timer = 5.0


func _on_player_caught() -> void:
	if _finished:
		return
	_finished = true
	_hud_big.text = "CAPTURADO POR EL BANCO CENTRAL"
	_hud_big.visible = true
	_restart_timer = 3.5


func _node_title(n: Node3D) -> String:
	match n.name:
		"NodeB":
			return "B - MESA DE TASAS OESTE"
		"NodeD":
			return "D - MESA DE TASAS ESTE"
		"NodeF":
			return "F - CONSOLA DE DECISION"
		"NodeH":
			return "H - MESA DE FIRMAS"
		"NodeK":
			return "K - FRAGMENTO PRIMO"
	return n.name


## --- Hunters estandar (heredado del Acto II) ---

## El pulso de un Hunter completo su carga: el nivel saca al
## jugador del escondite por su propio flujo (registro en el
## Director y reposicion incluidos) y el pulso hace ruido.
func _on_hunter_flush() -> void:
	if _current_spot == null or _player == null or not bool(_player.get("is_hiding")):
		return
	_emit_noise("hunter_flush", _player.global_position, 0.7)
	_exit_hiding()
	_show_message("EL HUNTER TE EXPULSO DEL ESCONDITE con su pulso. No te escondas a su alcance.", 3.5)


## --- LA CAMARA DE DECISIONES: controles, jefes y armas ---

const DECISION_CONTROL_RANGE := 2.8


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
## posicion que el auditor VIO (nunca una magica).
func _on_auditor_report(seen_position: Vector3) -> void:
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


func _find_node(key: String):
	for n in _nodes:
		if n.name == key:
			return n
	return null


func _set_screen(n: Node3D, color: Color) -> void:
	var screen := n.get_node_or_null("Screen") as MeshInstance3D
	if screen:
		var mat := StandardMaterial3D.new()
		mat.albedo_color = color * 0.3
		mat.emission_enabled = true
		mat.emission = color
		mat.emission_energy_multiplier = 2.2
		screen.material_override = mat


func _update_objective() -> void:
	if _hud_objective == null:
		return
	var charges := 0
	if _emp:
		charges = _emp.get("charges")
	var frags := ""
	for key in ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]:
		var n = _find_node(key)
		var got: bool = n != null and n.is_completed()
		frags += " %s:%s" % [key.trim_prefix("Node"), FRAGMENTS[key] if got else "--"]
	var suffix := ""
	if _code_ready and not _exit_open and _dc_sys and not _dc_sys.can_reconstruct_code():
		suffix = " - CODIGO LISTO: PRIMERO DEBE CAER EL TECNOCRATA"
	elif _code_ready and not _exit_open:
		suffix = " - CODIGO: RECONSTRUYE EN LA PUERTA (ESTE) Y DERRIBA AL PRESIDENTE"
	elif _exit_open:
		suffix = " - SALIDA ABIERTA"
	var flip := "LISTO (R)"
	if _flipper:
		var ally = _flipper.current_ally() if _flipper.has_method("current_ally") else null
		if ally != null:
			flip = "ALIADO %s HP:%d" % [ally.name, int(ally.get("ally_health"))]
		elif not _flipper.can_use():
			flip = "NIVEL %d" % _flipper.next_available_level()
	var adapt := ""
	if _director and _director.has_method("active_list"):
		var act: Array = _director.active_list()
		if not act.is_empty():
			adapt = " - ADAPTACION: %s" % ", ".join(act)
	var frank_txt := "SIN ENSAMBLAR"
	if _frank:
		if bool(_frank.get("is_assembled")):
			frank_txt = "LISTA - FUEL %d - BASURA %d" % [int(_frank.get("scrap_fuel")), int(_frank.get("scrap_carried"))]
		else:
			frank_txt = "PIEZAS %d/5 - BASURA %d" % [_frank.components_collected(), int(_frank.get("scrap_carried"))]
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
	var up_txt := ""
	if _dc_sys:
		up_txt = " - CAMARA: %s" % _dc_sys.summary()
	_hud_objective.text = "BITCOIN PROTOCOL v0.30 - BLOQUE 018 - NODOS %d/5 - FRAGMENTOS%s - EMP: %d (F) - FLIPPER: %s - FRANKENSTEIN: %s - %s - %s%s%s" % [
		fragments_collected, frags, charges, flip, frank_txt, pm_txt + " · " + gh_txt, suffix, adapt, up_txt]


func _update_prompt() -> void:
	if _hud_prompt == null or _player == null:
		return
	if _active_node != null or _final_puzzle != null:
		_hud_prompt.text = ""
		return
	var text := ""
	if bool(_player.get("is_hiding")):
		_hud_prompt.text = "[E] Salir del escondite"
		return
	var pickup := _nearest_pickup()
	if pickup != null:
		_hud_prompt.text = "[E] Recoger: %s" % String(pickup.get("display_name"))
		return
	var station := _nearest_station()
	if station != null:
		_hud_prompt.text = "[E] Usar: %s" % String(station.get("display_name"))
		return
	var door := _nearest_chase_door()
	if door != null:
		if bool(door.get("is_closed")) and door.is_locked():
			_hud_prompt.text = "Puerta bloqueada electrónicamente (%.0f s)" % float(door.get("lock_remaining"))
		else:
			_hud_prompt.text = "[E] %s puerta de persecución" % ("Abrir" if bool(door.get("is_closed")) else "Cerrar")
		return
	var win := _nearest_vault_window()
	if win != null:
		_hud_prompt.text = "[E] Saltar la ventana (resistencia -%d)" % int(float(win.get("stamina_cost")))
		return
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			_hud_prompt.text = "[E] Recoger: PEACEMAKER (escopeta, ruido extremo)"
			return
	if _ghost_pickup != null and not bool(_ghost_pickup.get("collected")):
		if _player.global_position.distance_to(_ghost_pickup.global_position) <= PICKUP_RANGE:
			_hud_prompt.text = "[E] Recoger: GHOST (pistola con silenciador, ruido bajo)"
			return
	var mctl := _nearest_decision_control()
	if mctl != null:
		match String(mctl.get("control_kind")):
			"blind":
				_hud_prompt.text = "[E] Cegar canal de gestion del Tecnocrata (+8 s de retardo)"
			"chair":
				_hud_prompt.text = "[E] La silla del operador: registrar la caida del Tecnocrata descendido"
			"interrupt":
				_hud_prompt.text = "[E] Interrumpir la firma del Presidente (anula la medida)"
			_:
				_hud_prompt.text = "[E] Usar control de la camara"
		return
	for n in _nodes:
		if n.state == n.NodeState.IDLE and _cooldowns.get(n.name, 0.0) <= 0.0:
			if _player.global_position.distance_to(n.global_position) <= INTERACT_RANGE:
				text = "[E] Hackear nodo %s" % _node_title(n)
				break
	if text == "" and _flipper and _flipper.has_method("can_use") and _flipper.can_use():
		for d in get_tree().get_nodes_in_group("electronic_enemies"):
			if d is Node3D and d.has_method("flip_to_ally") and _player.global_position.distance_to(d.global_position) <= 6.0:
				text = "[R] Flipper: dominar %s" % d.name
				break
	_hud_prompt.text = text


func _update_status() -> void:
	if _hud_status == null or _bank == null:
		return
	var names := ["VIGILANCIA", "SOSPECHA", "BUSQUEDA", "PERSECUCION", "CONTENCION"]
	var idx: int = _bank.get("current_state")
	var zone_txt := ""
	if _sound and _current_zone != "":
		zone_txt = "  -  ZONA %s [%s]" % [
			_sound.zone_label(_player.global_position),
			ChaseRooms.style_for_zone(_current_zone).to_upper()]
	var stam_txt := ""
	if _player:
		stam_txt = "  -  RESISTENCIA %d%%%s" % [
			int(round(float(_player.get("stamina")))),
			" AGOTADO" if bool(_player.get("is_exhausted")) else ""]
	var charge_txt := ""
	if _frank and bool(_frank.get("is_charging")):
		charge_txt = "  -  ₿ CARGA %d%% - CADENA: %s" % [
			int(round(float(_frank.get("charge_fraction")) * 100.0)),
			", ".join(_frank.chain_ids()) if not _frank.chain_ids().is_empty() else "sin objetivos"]
	var up_txt := ""
	if _dc_sys:
		if _pres_defeated:
			up_txt = "  -  CAMARA: PODER VISIBLE CAIDO"
		elif _dc_sys.president_entered:
			if _dc_sys.is_signing():
				up_txt = "  -  CAMARA: EL PRESIDENTE ESTA FIRMANDO (%ds)" % int(ceil(_dc_sys.sign_time_left()))
			else:
				up_txt = "  -  CAMARA: FIRMA EN %ds" % int(ceil(_dc_sys.next_sign_in()))
		elif _dc_sys.technocrat_descended:
			up_txt = "  -  CAMARA: TECNOCRATA DESCENDIDO — SU SILLA LE ESPERA"
		else:
			up_txt = "  -  CAMARA: REESCRITURA EN %ds · CANALES %d/3" % [int(ceil(_dc_sys.rewrite_time_left())), _dc_sys.channels_blinded]
	_hud_status.text = "BANCO CENTRAL: %s%s%s%s%s" % [names[clampi(idx, 0, 4)], zone_txt, stam_txt, charge_txt, up_txt]
	_hud_status.add_theme_color_override("font_color",
		Color(1.0, 0.25, 0.2) if idx >= 3 else Color(0.85, 0.9, 1.0))


## --- Rompecabezas criptográficos (panel construido por código) -------------

func _build_puzzle_ui() -> void:
	var hud := get_node_or_null("HUD") as CanvasLayer
	if hud == null:
		return
	_puzzle_panel = PanelContainer.new()
	_puzzle_panel.name = "PuzzlePanel"
	_puzzle_panel.set_anchors_preset(Control.PRESET_CENTER)
	_puzzle_panel.position = Vector2(-260, -190)
	_puzzle_panel.size = Vector2(520, 380)
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 8)
	_puzzle_panel.add_child(vbox)
	_puzzle_title = Label.new()
	_puzzle_title.add_theme_font_size_override("font_size", 20)
	_puzzle_title.add_theme_color_override("font_color", Color(1.0, 0.6, 0.2))
	vbox.add_child(_puzzle_title)
	_puzzle_info = Label.new()
	_puzzle_info.add_theme_font_size_override("font_size", 15)
	_puzzle_info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(_puzzle_info)
	for i in 4:
		var b := Button.new()
		b.add_theme_font_size_override("font_size", 16)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		var idx := i
		b.pressed.connect(func() -> void: _on_puzzle_option(idx))
		vbox.add_child(b)
		_puzzle_buttons.append(b)
	_puzzle_feedback = Label.new()
	_puzzle_feedback.add_theme_font_size_override("font_size", 15)
	vbox.add_child(_puzzle_feedback)
	_puzzle_panel.visible = false
	hud.add_child(_puzzle_panel)


func _open_puzzle(n: Node3D) -> void:
	_puzzle_started_msec = Time.get_ticks_msec()
	var type: String = PUZZLES.get(n.name, "hash")
	_puzzle = NodePuzzle.create(type, int(PUZZLE_SEEDS.get(n.name, 1)))
	_refresh_puzzle_ui("Resuelve el desafío antes de la sobrecarga.")
	_puzzle_panel.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _close_puzzle() -> void:
	_puzzle = null
	if _puzzle_panel:
		_puzzle_panel.visible = false
	if not _finished:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _refresh_puzzle_ui(feedback: String) -> void:
	if _puzzle == null:
		return
	_puzzle_title.text = _puzzle.title()
	_puzzle_info.text = _puzzle.instructions()
	if _puzzle.puzzle_type == "nonce":
		_puzzle_info.text += "\nNONCE ACTUAL: %d  →  %s…" % [
			_puzzle.nonce_current, _puzzle.current_hash().substr(0, 20)]
	_puzzle_feedback.text = feedback
	for i in _puzzle_buttons.size():
		var b := _puzzle_buttons[i]
		if i >= _puzzle.options.size():
			b.visible = false
			continue
		b.visible = true
		var opt: Dictionary = _puzzle.options[i]
		match _puzzle.puzzle_type:
			"hash":
				b.text = "nonce %d  →  %s…" % [int(opt["nonce"]), String(opt["hash"]).substr(0, 16)]
			"nonce":
				b.text = "%s  →  probar nonce %d" % [
					String(opt["id"]), _puzzle.nonce_current + int(opt["delta"])]
			_:
				b.text = String(opt["label"])
		b.disabled = _puzzle.is_placed(i)


func _on_puzzle_option(idx: int) -> void:
	if _puzzle == null or _active_node == null:
		return
	var n = _active_node
	var result: Dictionary = _puzzle.choose(idx)
	if bool(result["solved"]):
		n.set_progress(1.0)
		n.complete_hacking()
		return
	if bool(result["ok"]):
		n.set_progress(float(result["progress"]))
		if _puzzle.puzzle_type == "nonce":
			_emit_noise("hack", n.global_position, 0.35)
			_refresh_puzzle_ui("Intento %d: nonce %d sin prefijo valido. Sigue minando." % [
				_puzzle.nonce_attempts, _puzzle.nonce_current])
		else:
			_refresh_puzzle_ui("Correcto. %d de 4 pasos." % _puzzle.placed_count())
	else:
		if _puzzle.puzzle_type == "hash":
			n.remaining_time = maxf(n.remaining_time - 5.0, 0.1)
			_emit_noise("puzzle_error", n.global_position, 0.6)
			_refresh_puzzle_ui("Hash inválido: -5 s de sobrecarga y ruido generado.")
		else:
			n.set_progress(float(result["progress"]))
			_refresh_puzzle_ui("Orden incorrecto: se deshizo el último paso.")


## --- Código final: reconstrucción manual en la puerta (GDD §3H) -----------

func _build_final_ui() -> void:
	var hud := get_node_or_null("HUD") as CanvasLayer
	if hud == null:
		return
	_final_panel = PanelContainer.new()
	_final_panel.name = "FinalCodePanel"
	_final_panel.set_anchors_preset(Control.PRESET_CENTER)
	_final_panel.position = Vector2(-260, -170)
	_final_panel.size = Vector2(520, 340)
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 8)
	_final_panel.add_child(vbox)
	_final_title = Label.new()
	_final_title.add_theme_font_size_override("font_size", 20)
	_final_title.add_theme_color_override("font_color", Color(1.0, 0.6, 0.2))
	vbox.add_child(_final_title)
	_final_info = Label.new()
	_final_info.add_theme_font_size_override("font_size", 15)
	_final_info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(_final_info)
	_final_code_label = Label.new()
	_final_code_label.add_theme_font_size_override("font_size", 22)
	_final_code_label.add_theme_color_override("font_color", Color(1.0, 0.75, 0.3))
	vbox.add_child(_final_code_label)
	for i in 6:
		var b := Button.new()
		b.add_theme_font_size_override("font_size", 16)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		var idx := i
		b.pressed.connect(func() -> void: _on_final_option(idx))
		vbox.add_child(b)
		_final_buttons.append(b)
	_final_feedback = Label.new()
	_final_feedback.add_theme_font_size_override("font_size", 15)
	vbox.add_child(_final_feedback)
	_final_panel.visible = false
	hud.add_child(_final_panel)


func _open_final() -> void:
	_final_puzzle = FinalCodePuzzle.create_with_fragments(FINAL_CODE_SEED, ["3A", "F7", "08", "C9", "5E"])
	_refresh_final_ui("Coloca los 5 fragmentos en orden.")
	_final_panel.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _close_final() -> void:
	_final_puzzle = null
	if _final_panel:
		_final_panel.visible = false
	if not _finished:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _refresh_final_ui(feedback: String) -> void:
	if _final_puzzle == null:
		return
	_final_title.text = _final_puzzle.title()
	_final_info.text = _final_puzzle.instructions()
	_final_code_label.text = "CODIGO: %s" % _final_puzzle.code_so_far()
	_final_feedback.text = feedback
	for i in _final_buttons.size():
		var b := _final_buttons[i]
		if i >= _final_puzzle.options.size():
			b.visible = false
			continue
		b.visible = true
		b.text = String(_final_puzzle.options[i]["label"])
		b.disabled = _final_puzzle.is_placed(i)


func _on_final_option(idx: int) -> void:
	if _final_puzzle == null:
		return
	var result: Dictionary = _final_puzzle.choose(idx)
	if bool(result["solved"]):
		_close_final()
		_hud_hack.text = ""
		_open_exit()
		_update_objective()
		return
	if bool(result["ok"]):
		_refresh_final_ui("Correcto. %d de 5 fragmentos colocados." % _final_puzzle.placed_count())
	else:
		_emit_noise("final_error", _exit_position(), 0.7)
		_refresh_final_ui("Orden incorrecto: se deshizo el ultimo fragmento y el ruido alerta al Banco Central.")


func _show_message(text: String, seconds: float) -> void:
	if _hud_message == null:
		return
	_hud_message.text = text
	var tw := create_tween()
	tw.tween_interval(seconds)
	tw.tween_callback(func() -> void:
		if _hud_message and _hud_message.text == text:
			_hud_message.text = "")
