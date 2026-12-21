class_name BaseLevel
extends Node3D
## Base común de nivel — Fase 1.5, Tarea 4 Fase B (migración del
## Bloque 001; patrón para los demás bloques). Contiene TODO el bucle
## común que los 18 scripts de nivel duplicaban: HUD (vía el
## componente LevelHud), paneles de puzzle y de código final (vía el
## componente PuzzlePanel), interacciones (pickups, estaciones,
## puertas y ventanas del Protocol Loop, escondites, nodos), EMP,
## Flipper, carga/descarga de FRANKENSTEIN, aplicación del Threat
## Director, Sound Manager, ChaseRooms, campaña y cierre del bloque.
##
## Los datos propios de cada bloque llegan SOLO por los métodos
## virtuales _get_*() de abajo (Condición 1 de la aprobación de
## Sr. Stone, 2026-12-18): la base NUNCA referencia constantes de la
## clase hija. Cada nivel sobrescribe esos métodos devolviendo sus
## constantes, y las interacciones propias de su sistema se enganchan
## con los ganchos virtuales _register_level_systems(),
## _tick_level_systems(delta), _try_level_interact_first(),
## _try_level_interact_last(), _can_hack(node_id), _can_exit(),
## _on_node_completed_level(node_id), _on_node_exploded_level(node_id),
## _on_exit_opened_level(), _extra_objective_lines(),
## _objective_suffix(), _extra_prompts(), _extra_status(),
## _handle_level_input(event),
## _on_emp_level(pos), _on_hunter_flush(drone),
## _can_open_final(), _on_exit_blocked_level(),
## _on_exit_hiding_level(spot),
## _on_noise_emitted(tipo, pos, intensidad) — todos vacíos o neutros por defecto, así
## que un nivel sin sistema propio se comporta como el 001 original.
##
## La versión mostrada en el HUD sale de un solo lugar:
## LevelHud.version_string() lee application/config/version.

const INTERACT_RANGE := 3.0
const EXIT_RANGE := 4.0
## Marco de campaña (GDD §5): la compleción del bloque, el uso del
## Flipper y el nivel del Threat Director se registran en el estado
## persistido de Campaign. El número de bloque llega por
## _get_campaign_block(); la ruta de guardado es común a todos.
const CAMPAIGN_SAVE_PATH := "user://bitcoin_protocol_campaign.json"


## --- Datos del bloque (Condición 1: métodos virtuales) -----------------

func _get_fragments() -> Dictionary:
	return {}


func _get_puzzles() -> Dictionary:
	return {}


func _get_puzzle_seeds() -> Dictionary:
	return {}


## Diccionarios de la ETAPA 2 para los bloques con nodos de dos
## etapas (solo el 014); vacíos en los demás. La etapa vigente
## de cada nodo la reporta _puzzle_stage() y PuzzlePanel elige
## el diccionario con ese parámetro (ver make_puzzle).
func _get_puzzles_stage2() -> Dictionary:
	return {}


func _get_puzzle_seeds_stage2() -> Dictionary:
	return {}


func _get_final_code_seed() -> int:
	return 1


func _get_campaign_block() -> int:
	return 0


func _get_node_titles() -> Dictionary:
	return {}


## Fragmentos en el orden del código final (orden de los nodos).
func _ordered_fragments() -> Array:
	var out: Array = []
	for key in ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]:
		if _get_fragments().has(key):
			out.append(String(_get_fragments()[key]))
	return out


## Nombres cortos de los nodos de _ordered_fragments(), en el mismo
## orden: las instrucciones del código final nombran los nodos
## reales del bloque (un bloque de cinco nombra cinco). Los niveles
## que sobrescriben _ordered_fragments() sobrescriben también esto.
func _ordered_fragment_nodes() -> Array:
	var out: Array = []
	for key in ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]:
		if _get_fragments().has(key):
			out.append(key.trim_prefix("Node"))
	return out


func _total_fragments() -> int:
	return _get_fragments().size()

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

var _hud: LevelHud = null
var _panels: PuzzlePanel = null
var _pause_menu: PauseMenu = null
var _arsenal_wheel: ArsenalWheel = null
var _door_panel: MeshInstance3D
var _door_shape: CollisionShape3D
var _door_light: OmniLight3D
var _door_glow: MeshInstance3D
var _alarm_light: OmniLight3D

var _puzzle: NodePuzzle = null
## Referencias a los paneles que crea el componente PuzzlePanel (las
## pruebas existentes leen _puzzle_panel/_final_panel del nivel).
var _puzzle_panel: PanelContainer

var _sound: Node = null
var _current_zone := ""
var _bank_zone := ""

## Señal de proximidad de vigilancia (T4 de la guía; NN #21/#22):
## la calcula ProximitySignal solo con distancias — sin línea de
## vista y sin dirección. El canal principal es el OÍDO (Paso 2
## del plan de cierre de brechas): ProximityPulse convierte el
## anillo en un latido que se acelera y sube al acercarse la
## amenaza; el texto del HUD queda como apoyo, no como canal.
var _proximity: ProximitySignal = null
var _proximity_ring := 0
var _proximity_pulse: ProximityPulse = null

## Retroalimentación de estados (Paso 2, punto 3 del plan de
## cierre de brechas): StateFeedback convierte la salud del
## jugador y el estado del Banco en imagen (viñeta fría que
## respira/late; marco cálido por régimen) y en sonido de
## transición; las etiquetas del HUD quedan como apoyo.
var _state_feedback: StateFeedback = null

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

var _code_ready := false
var _final_puzzle: FinalCodePuzzle = null
var _final_panel: PanelContainer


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
		_director.set("current_level", Campaign.tier_for_block(_get_campaign_block()))
	if _flipper and _flipper.has_method("advance_to_level"):
		_flipper.advance_to_level(_get_campaign_block())
		if _flipper.has_method("restore_last_used_level"):
			_flipper.restore_last_used_level(_campaign.flipper_last_used_block)
	_nodes = get_tree().get_nodes_in_group("bitcoin_nodes")
	if _director:
		for s in _hiding_spots:
			_director.register_spot_position(String(s.get("spot_id")), s.global_position)
		for n in _nodes:
			_director.register_node_position(String(n.name), n.global_position)
			if _director.has_method("register_node_order"):
				_director.register_node_order(_get_fragments().keys())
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
	# Telemetría del bloque (Etapa 2, T2 reescrita): el registro de
	# la partida arranca con el nivel y se engancha al Banco (sus
	# persecuciones y capturas entran solas). Informe con F10.
	Telemetry.reset()
	Telemetry.record("level_start", {"block": _get_campaign_block()})
	_proximity = ProximitySignal.new()
	_proximity.ring_changed.connect(_on_proximity_ring_changed)
	_proximity_pulse = ProximityPulse.new()
	_proximity_pulse.name = "ProximityPulse"
	add_child(_proximity_pulse)
	_state_feedback = StateFeedback.new()
	_state_feedback.name = "StateFeedback"
	add_child(_state_feedback)
	if _bank:
		Telemetry.attach_bank(_bank)
	var exit_zone := get_node_or_null("ExitPortal/ExitZone") as Area3D
	if exit_zone:
		exit_zone.body_entered.connect(_on_exit_body_entered)
	# Punto de extracción (Bloque 001, Etapa 2): solo los bloques
	# que declaran _uses_extraction_gate() lo tienen como cierre;
	# en el resto la zona ni se conecta.
	var extraction_zone := get_node_or_null(
		"ExtractionPoint/ExtractionZone") as Area3D
	if extraction_zone:
		extraction_zone.body_entered.connect(_on_extraction_body_entered)
	_door_panel = get_node_or_null("ExitPortal/DoorPanel")
	_door_shape = get_node_or_null("ExitPortal/DoorBody/DoorShape")
	_door_light = get_node_or_null("ExitPortal/DoorLight")
	_door_glow = get_node_or_null("ExitPortal/GlowPlane")
	_alarm_light = get_node_or_null("AlarmLight")
	var hud_node := get_node_or_null("HUD") as CanvasLayer
	_hud = LevelHud.new()
	add_child(_hud)
	if hud_node:
		_hud.setup(hud_node)
	_panels = PuzzlePanel.new()
	add_child(_panels)
	# Menú de pausa del flujo (Tarea 7): la tecla «pause» lo abre
	# desde _input y él mismo se cierra con la misma tecla.
	_pause_menu = PauseMenu.new()
	add_child(_pause_menu)
	# Rueda radial del arsenal (Etapa 3): mantener «inventory»
	# (Tab / L1) la abre y soltar confirma; solo se abre en los
	# bloques que vuelcan una foto del arsenal (gancho virtual).
	_arsenal_wheel = ArsenalWheel.new()
	add_child(_arsenal_wheel)
	_arsenal_wheel.wheel_confirmed.connect(_on_wheel_piece_selected)
	if hud_node:
		_panels.build(hud_node, _total_fragments())
		_panels.puzzle_option_chosen.connect(_on_puzzle_option)
		_panels.final_option_chosen.connect(_on_final_option)
		_puzzle_panel = _panels.puzzle_panel
		_final_panel = _panels.final_panel
	_register_level_systems()
	_update_objective()
	if not _show_welcome():
		_show_message("Infiltra los %d nodos. Evita al Banco Central y a los drones." % _total_fragments(), 6.0)


## Informe de telemetría (T2): F10 lo muestra en pantalla, lo
## imprime y lo guarda en user://telemetry_last.json.
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F10:
		var rep := Telemetry.report()
		_show_message(rep, 8.0)
		print(rep)
		print("Guardado en: ", Telemetry.save())


func _input(event: InputEvent) -> void:
	# Paso 2, punto 2: memoria del último dispositivo para los
	# avisos del HUD (InputPrompts); se registra antes que
	# nada para que el prompt de ESTE mismo gesto ya salga
	# con el glifo de la familia que lo hizo.
	InputPrompts.note_event(event)
	# La pausa manda sobre cualquier otro gesto (Tarea 7): abre el
	# menú de pausa; cerrarlo es cosa del propio menú, que sigue
	# recibiendo entrada con el árbol pausado.
	if event.is_action_pressed("pause"):
		if _pause_menu and not get_tree().paused:
			_pause_menu.open_pause()
			# Sin esto, el MISMO evento seguiría hasta el
			# _unhandled_input del menú de pausa y lo cerraría
			# en el acto (apertura y cierre en un solo gesto).
			get_viewport().set_input_as_handled()
		return
	if _finished:
		return
	# Salto de ventana en curso: el jugador está COMPROMETIDO
	# (dictado de Sr. Stone 2026-12-20) — ningún gesto de juego
	# (interactuar, EMP, Flipper, cargar el arma, disparar vía
	# _handle_level_input, abrir la rueda) se atiende hasta que
	# aterriza al otro lado.
	if _player != null and bool(_player.get("is_vaulting")):
		return
	# Rueda del arsenal: soltar «inventory» con la rueda abierta
	# confirma la pieza destacada; pulsarlo sin rueda la abre si
	# el bloque tiene arsenal que mostrar.
	if _arsenal_wheel and _arsenal_wheel.is_open:
		if event.is_action_released("inventory"):
			_arsenal_wheel.close_wheel(true)
			get_viewport().set_input_as_handled()
		return
	if event.is_action_pressed("inventory"):
		var snap := _arsenal_snapshot()
		if not snap.is_empty() and _arsenal_wheel:
			_arsenal_wheel.open_wheel(snap)
			get_viewport().set_input_as_handled()
		return
	if event.is_action_pressed("interact"):
		_try_interact()
	elif event.is_action_pressed("emp"):
		_try_emp()
	elif event.is_action_pressed("flipper"):
		_try_flipper()
	# El eje de «weapon_charge» es también el de «weapon_aim»
	# (L2/LT, decisión de Sr. Stone 2026-12-21): SOLO en el
	# mando hay gesto compartido, y ahí la REGLA DE LA MANO
	# decide — con una pistola en la mano, L2 apunta y la carga
	# de LA HALVIN-GUN no se atiende en ese gesto; con cualquier
	# otra pieza, L2 carga como siempre. En teclado no hay
	# conflicto (Q carga y el clic derecho apunta: gestos
	# distintos) y ambos verbos quedan vivos como hasta hoy.
	elif event.is_action_pressed("weapon_charge") \
			and not _aim_shares_this_event(event):
		_try_charge_start()
	elif event.is_action_released("weapon_charge") \
			and not _aim_shares_this_event(event):
		_try_charge_release()
	else:
		_handle_level_input(event)


## Emite un ruido por el Sound Manager; sin manager, entrega directa
## al Banco Central con la intensidad base del perfil equivalente.
func _emit_noise(noise_type: String, pos: Vector3, fallback_intensity: float) -> void:
	if _sound and _sound.has_method("emit_noise"):
		_sound.emit_noise(noise_type, pos)
	elif _bank and _bank.has_method("receive_sound"):
		_bank.receive_sound(pos, fallback_intensity)
	_on_noise_emitted(noise_type, pos, fallback_intensity)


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
		_player.set("room_concealment_bonus", float(pp["concealment_bonus"]) + _extra_room_concealment())
		_player.set("room_stamina_regen_mult", float(pp["stamina_regen_mult"]))
	if _bank:
		var bz: String = _sound.zone_at(_bank.global_position)
		_bank_zone = bz
		var bp := ChaseRooms.profile_for_zone(bz)
		_bank.set("room_speed_multiplier", float(bp["bank_speed_mult"]) * _bank_room_speed_mult())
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
	Telemetry.record("hide_enter", {"id": String(spot.get("spot_id"))})
	_hide_duration = 0.0
	var p: Vector3 = spot.hide_position()
	_player.global_position = Vector3(p.x, _player.global_position.y, p.z)
	_player.enter_hiding(spot, float(spot.concealment()))
	_play_spot_doors(spot, "enter")
	_show_message("Escondido: %s. Pulsa [E] para salir." % spot.display_name(), 3.0)


## Puertas de armario (dictado de Sr. Stone, 2026-12-20): los
## escondites con puertas — la propiedad `has_doors` del propio
## escondite; en el Bloque 001 son los armarios y taquillas —
## abren y cierran sus hojas al entrar y al salir, como en Dead
## by Daylight. El estado del jugador NO espera a la animación:
## posición y ocultación se aplican en el mismo frame de
## siempre y ningún tiempo aprobado cambia; las hojas son la
## ceremonia alrededor. El ruido es el de puerta del modelo
## vigente: mismo tipo («door») y misma intensidad base (0.4)
## que las puertas de persecución, un evento por entrada y uno
## por salida.
func _play_spot_doors(spot: Node3D, phase: String) -> void:
	if not bool(spot.get("has_doors")):
		return
	if spot.has_method("play_door_cycle"):
		spot.play_door_cycle()
	Telemetry.record("locker_doors", {"id": String(spot.get("spot_id")), "phase": phase})
	_emit_noise("door", spot.global_position, 0.4)


func _exit_hiding() -> void:
	if _current_spot == null:
		return
	var spot := _current_spot
	var p: Vector3 = spot.exit_position()
	_player.global_position = Vector3(p.x, _player.global_position.y, p.z)
	_player.exit_hiding()
	_play_spot_doors(spot, "exit")
	_current_spot = null
	if _director and _director.has_method("register_hiding"):
		_director.register_hiding(String(spot.get("spot_id")), _hide_duration)
	_on_exit_hiding_level(spot)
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
	Telemetry.record("door", {"id": String(door.get("door_id")), "forced": true})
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
	if _try_level_interact_first():
		return
	# Arsenal (GDD §3J): recoger componentes/basura y usar estaciones
	# tiene prioridad en su radio corto, como los escondites.
	var pickup := _nearest_pickup()
	if pickup != null:
		_collect_pickup(pickup)
		return
	# Interacción propia entre los pickups del Arsenal y las
	# estaciones (p. ej. el arma en el suelo del 011, que el
	# original recogía en ese punto exacto de la cadena).
	if _try_level_interact_after_pickups():
		return
	var station := _nearest_station()
	if station != null:
		_use_station(station)
		return
	# Interacción propia en ESTA posición de la cadena (tras las
	# estaciones del Arsenal y antes de las puertas de persecución):
	# es donde los bloques 002/003/006 evalúan sus controles propios
	# (compuertas, archivo, paquetes). Ver la tabla de migración de
	# la Condición 3 en el registro de la Tarea 4.
	if _try_level_interact_mid():
		return
	# Protocol Loop (GDD §3I): puerta de persecución y ventana saltable
	# tienen prioridad en su radio (son herramientas de huida).
	var door := _nearest_chase_door()
	if door != null:
		if door.toggle():
			Telemetry.record("door", {"id": String(door.get("door_id"))})
			if _director and _director.has_method("register_door_use"):
				_director.register_door_use(String(door.get("door_id")))
			_on_chase_route_used(String(door.get("door_id")))
			_emit_noise("door", door.global_position, 0.4)
			_show_message("Puerta %s." % ("cerrada" if door.get("is_closed") else "abierta"), 2.0)
		else:
			_show_message("Puerta bloqueada electrónicamente (%.0f s)." % float(door.get("lock_remaining")), 2.5)
		return
	var win := _nearest_vault_window()
	if win != null:
		var target: Vector3 = win.validated_cross_position(_player.global_position)
		if target == Vector3.INF:
			# El otro lado está ocupado por un sólido: cruzar
			# materializaría al jugador dentro de la geometría.
			# Se cancela con aviso, sin coste ni teletransporte.
			_show_message("El otro lado de la ventana está bloqueado.", 2.5)
			return
		Telemetry.record("vault", {"id": String(win.get("window_id"))})
		# El cruce ya NO es un teletransporte (dictado de
		# Sr. Stone 2026-12-20: «debe hacer el MOVIMIENTO como
		# en Dead by Daylight»): el controlador conduce el
		# cuerpo a través del vano con el salto animado, y el
		# destino validado arriba es el que manda — si algo se
		# cierra a mitad de salto, el salto se completa hasta
		# ese punto. Sin begin_vault (jugador de prueba sin el
		# método), el cruce clásico queda como reserva.
		var tier := ""
		if _player.has_method("begin_vault"):
			tier = String(_player.begin_vault(target))
			if tier == "":
				return
		else:
			_player.global_position = target
		if _director and _director.has_method("register_vault"):
			_director.register_vault(String(win.get("window_id")))
		_on_chase_route_used(String(win.get("window_id")))
		if _player.has_method("spend_stamina"):
			_player.spend_stamina(float(win.get("stamina_cost")))
		# Ruido del salto (estudio DbD): el rápido y el medio
		# avisan al Banco; el lento (llegando agachado) es
		# silencioso.
		if tier != "slow":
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
		_open_final()
		_show_message("Reconstruye el codigo final. El Banco Central sigue patrullando.", 3.0)
		return
	for n in _nodes:
		if n.state == n.NodeState.IDLE and _cooldowns.get(n.name, 0.0) <= 0.0:
			if _player.global_position.distance_to(n.global_position) <= INTERACT_RANGE:
				var denied := _can_hack(String(n.name))
				if denied != "":
					_on_hack_denied(n)
					_show_message(denied, 2.5)
					return
				_active_node = n
				n.start_hacking()
				_on_hack_started_level(n)
				_open_puzzle(n)
				_show_message("Hackeando %s... no te alejes." % _node_title(n), 3.0)
				return
	_try_level_interact_last()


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
		_show_message("Componente: %s (%d/5). Ensambla LA HALVIN-GUN en el TALLER (oeste)." % [
			String(pickup.get("display_name")), _frank.components_collected()], 3.5)
	_update_objective()


func _use_station(station: Node3D) -> void:
	if _frank == null:
		return
	if String(station.get("station_kind")) == "workshop":
		if bool(_frank.get("is_assembled")):
			_show_message("LA HALVIN-GUN ya está ensamblada. Mantén [Q] para cargarla (3 s) y suelta para la descarga en cadena.", 3.5)
		elif _frank.assemble():
			_emit_noise("craft", station.global_position, 0.45)
			_show_message("LA HALVIN-GUN ENSAMBLADA. Necesita SCRAP FUEL: procesa basura en el PROCESADOR (este).", 5.0)
		else:
			_show_message("Faltan componentes para LA HALVIN-GUN: %d/5 recogidos." % _frank.components_collected(), 3.5)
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
		_show_message("LA HALVIN-GUN aún no existe: recoge sus 5 componentes y ensámblala en el TALLER (oeste).", 3.0)
		return
	if not _frank.start_charge():
		_show_message("LA HALVIN-GUN sin SCRAP FUEL: procesa basura en el PROCESADOR (este).", 3.0)


func _try_charge_release() -> void:
	if _frank == null or not bool(_frank.get("is_charging")):
		return
	var was_full: bool = float(_frank.get("charge_fraction")) >= 0.99
	_frank.release_charge()
	if not was_full:
		_show_message("Carga interrumpida: perdiste la mitad de la energía. Mantén [Q] los 3 s completos.", 3.0)
	_update_objective()


func _on_frankenstein_charge_started() -> void:
	_emit_noise("frankenstein_charge", _player.global_position, 0.55)
	_show_message("CHARGE → HASH → CONNECT… mantén [Q]: la cadena conecta a los drones cercanos.", 3.0)


func _on_frankenstein_discharged(targets: Array) -> void:
	_emit_noise("frankenstein_discharge", _player.global_position, 0.85)
	_on_frankenstein_discharged_level(targets)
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
			_campaign.record_flipper_use(_get_campaign_block())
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
			_on_emp_level(_player.global_position if _player else Vector3.ZERO)
			_emit_noise("emp", _player.global_position, 0.5)
			if _director and _director.has_method("register_emp_use"):
				_director.register_emp_use()
			_show_message("EMP activado. Electrónica cercana desactivada 12 s.", 3.0)
		elif int(_emp.get("charges")) <= 0:
			_show_message("Sin cargas EMP.", 2.0)
		else:
			# Hay cargas pero ningún blanco en rango: el
			# dispositivo no gastó nada (su regla desde el
			# playtest 2026-12-20) y el aviso lo dice.
			_show_message("SIN BLANCOS EN RANGO", 2.0)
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
	_tick_level_systems(delta)
	# Apuntar con las pistolas (decisión 2026-12-21): la mano
	# del bloque alimenta al controlador (aim_pistol_in_hand) y
	# la retícula del HUD sigue el estado vivo de apuntar.
	if _player:
		_player.set("aim_pistol_in_hand", _hand_is_pistol())
		if _hud:
			_hud.set_aim_reticle(bool(_player.get("is_aiming")))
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
			var noise: float = _effective_player_noise(
				float(_player.get("current_noise_level")))
			if _sound and _sound.has_method("emit_player_noise"):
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
				_hud.set_hack("")
			else:
				_hud.set_hack("HACKEO %s  %d%%  -  SOBRECARGA EN %d s" % [
					_node_title(n), int(n.progress * 100.0), int(ceil(n.remaining_time))])
		else:
			_active_node = null
			_close_puzzle()
			_hud.set_hack("")

	# Reconstrucción en curso: hay que quedarse junto a la puerta.
	if _final_puzzle != null and not _finished:
		if not _near_exit():
			_close_final()
			_show_message("Reconstruccion interrumpida: te alejaste de la puerta.", 3.0)
			_hud.set_hack("")
		else:
			_hud.set_hack("CODIGO FINAL  %s  (%d/%d)" % [
				_final_puzzle.code_so_far(), _final_puzzle.placed_count(), _total_fragments()])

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
	Telemetry.record("node_done", {"id": n.name})
	_emit_noise("node_complete", n.global_position, 0.4)
	if _director and _director.has_method("register_puzzle_completed"):
		var secs := 0.0
		if _puzzle_started_msec > 0:
			secs = float(Time.get_ticks_msec() - _puzzle_started_msec) / 1000.0
		_director.register_puzzle_completed(String(n.name), secs)
		# El Ledger (Bloque 001, §4.8) lee la actividad por zona
		# del Director: completar un nodo suma a SU zona (evento
		# recibido por el canal normal, nunca posición del
		# jugador).
		if _sound and _director.has_method("register_zone_activity"):
			_director.register_zone_activity(_sound.zone_at(n.global_position))
	fragments_collected += 1
	_set_screen(n, Color(0.2, 1.0, 0.45))
	_show_message("NODO %s COMPLETADO - Fragmento del codigo: %s  (%d/%d)" % [
		_node_title(n), _get_fragments().get(n.name, "??"), fragments_collected, _total_fragments()], 5.0)
	if _active_node == n:
		_active_node = null
		_close_puzzle()
		_hud.set_hack("")
	_on_node_completed_level(String(n.name))
	if fragments_collected >= _total_fragments() and not _code_ready:
		_code_ready = true
		_on_code_ready_level()
		_show_message("FRAGMENTOS COMPLETOS (%d/%d). Ve a la puerta del ESTE y pulsa [E] para reconstruir el codigo final." % [_total_fragments(), _total_fragments()], 7.0)
	_update_objective()


func _on_node_exploded(n: Node3D) -> void:
	Telemetry.record("node_fail", {"id": n.name})
	_on_node_exploded_level(String(n.name))
	if _director and _director.has_method("register_computer_explosion"):
		_director.register_computer_explosion()
		if _sound and _director.has_method("register_zone_activity"):
			_director.register_zone_activity(_sound.zone_at(n.global_position))
	_set_screen(n, Color(1.0, 0.1, 0.1))
	_cooldowns[n.name] = 10.0
	_alarm_timer = 5.0
	_emit_noise("explosion", n.global_position, 1.0)
	_show_message("SOBRECARGA: el nodo exploto y el Banco Central conoce tu zona.", 5.0)
	if _active_node == n:
		_active_node = null
		_close_puzzle()
		_hud.set_hack("")


func _open_exit() -> void:
	if not _can_exit():
		_on_exit_blocked_level()
		return
	_exit_open = true
	_emit_noise("door", _exit_position(), 0.4)
	if _door_glow:
		_door_glow.visible = true
	if _door_light:
		_door_light.light_color = Color(1.0, 0.55, 0.1)
		_door_light.light_energy = 3.0
	_show_message("CODIGO RECONSTRUIDO (%s) - LA SALIDA DEL ESTE ESTA ABIERTA. SAL AHORA." % "-".join(_ordered_fragments()), 6.0)
	_on_exit_opened_level()


func _on_exit_body_entered(body: Node3D) -> void:
	# Un bloque con punto de extracción (el 001, Etapa 2) NO se
	# completa en el portal: el portal da a la esclusa y el cierre
	# es la extracción (ver _on_extraction_body_entered).
	if _uses_extraction_gate():
		return
	if body.is_in_group("player"):
		_finish_escape()


## La zona del punto de extracción recibió un cuerpo: en un
## bloque con extracción, SOLO aquí se completa el bloque, y
## solo con la salida abierta (el código reconstruido es lo que
## activa la extracción; entrar antes en la esclusa es legal e
## inútil, §4.9).
func _on_extraction_body_entered(body: Node3D) -> void:
	if not _uses_extraction_gate():
		return
	if body.is_in_group("player"):
		# El bloque puede RETENER esta salida (aviso + confirmación
		# deliberada, Etapa 4 del 001): el gancho decide y avisa;
		# por defecto ningún bloque retiene nada.
		if _extraction_departure_blocked():
			return
		_finish_escape()


## El cierre del escape, compartido por el portal (la mayoría
## de bloques) y por el punto de extracción (el 001).
func _finish_escape() -> void:
	if _finished or not _exit_open or not _can_exit():
		return
	_finished = true
	Telemetry.record("level_done", {"block": _get_campaign_block()})
	Telemetry.save()
	# Marco de campaña (GDD §5): el bloque queda completado en el
	# estado persistido y se anuncia el siguiente de la cadena.
	var next_label := "FIN DE LA CADENA"
	if _campaign:
		_campaign_result = _campaign.complete_block(_get_campaign_block())
		_campaign.save_to(CAMPAIGN_SAVE_PATH)
		var nb := int(_campaign_result.get("next_block", 0))
		if nb > 0:
			var info := Campaign.block_info(nb)
			next_label = "SIGUIENTE: %s %s (ACTO %s)" % [
				info["label"], info["title"], info["act_roman"]]
	_hud.show_big("ESCAPASTE\nBLOQUE %03d COMPLETADO\n%s" % [_get_campaign_block(), next_label])
	# Flujo real (Tarea 7): si el nivel ES la escena en curso,
	# se pasa a la pantalla de transición, que presenta el
	# siguiente bloque y lo carga. En las escenas de prueba el
	# nivel va embebido en otra escena y se conserva el
	# comportamiento de siempre (reinicio del nivel).
	if get_tree().current_scene == self:
		GameFlow.register_escape(_get_campaign_block(), _campaign_result)
		get_tree().call_deferred("change_scene_to_file",
			GameFlow.TRANSITION_SCENE)
	else:
		_restart_timer = 5.0


func _on_player_caught() -> void:
	if _finished:
		return
	_finished = true
	_hud.show_big("CAPTURADO POR EL BANCO CENTRAL")
	_restart_timer = 3.5


func _node_title(n: Node3D) -> String:
	var titles := _get_node_titles()
	if titles.has(n.name):
		return String(titles[n.name])
	return n.name


func _find_node(key: String):
	for n in _nodes:
		if n.name == key:
			return n
	return null


## Ayudantes puros sobre _nodes (categoría (a) de la Fase A):
## vivían idénticos solo en los niveles cuyo sistema propio los
## usa (011/013/014/016); suben a la base en el cierre de la
## Tarea 4 para que ningún level_XX defina funciones de la
## categoría (a).
func _node_by_id(node_id: String) -> Node3D:
	for n in _nodes:
		if String(n.name) == node_id:
			return n
	return null


func _sector_at(pos: Vector3) -> String:
	var best := ""
	var best_dist := 1e9
	for n in _nodes:
		var d: float = pos.distance_to(n.global_position)
		if d < best_dist:
			best_dist = d
			best = String(n.name)
	return best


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
	if _hud == null:
		return
	var charges := 0
	if _emp:
		charges = _emp.get("charges")
	var frags := ""
	for key in _get_fragments().keys():
		var n = _find_node(key)
		var got: bool = n != null and n.is_completed()
		frags += " %s:%s" % [String(key).trim_prefix("Node"), _get_fragments()[key] if got else "--"]
	var suffix := _objective_suffix()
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
	var extra_early := _extra_objective_lines_early()
	var early_txt := "" if extra_early.is_empty() else " - " + " - ".join(extra_early)
	var extra := _extra_objective_lines()
	var extra_txt := "" if extra.is_empty() else " - " + " - ".join(extra)
	# Segmento de bloque: el 001 original no lo llevaba; los bloques
	# 002+ sí ("- BLOQUE 002 -"). Sale del número de bloque del nivel.
	var block_seg := ""
	if _get_campaign_block() > 1:
		block_seg = " - BLOQUE %03d" % _get_campaign_block()
	_hud.set_objective("BITCOIN PROTOCOL %s%s - NODOS %d/%d - FRAGMENTOS%s - EMP: %d (F) - FLIPPER: %s - HALVIN-GUN: %s%s%s%s%s" % [
		LevelHud.version_string(), block_seg, fragments_collected, _total_fragments(), frags, charges, flip, frank_txt, early_txt, suffix, adapt, extra_txt])


func _update_prompt() -> void:
	if _hud == null or _player == null:
		return
	if _active_node != null or _final_puzzle != null:
		_hud.set_prompt("")
		return
	var text := ""
	if bool(_player.get("is_hiding")):
		_hud.set_prompt("[E] Salir del escondite")
		return
	var pickup := _nearest_pickup()
	if pickup != null:
		_hud.set_prompt("[E] Recoger: %s" % String(pickup.get("display_name")))
		return
	var station := _nearest_station()
	if station != null:
		_hud.set_prompt("[E] Usar: %s" % String(station.get("display_name")))
		return
	var door := _nearest_chase_door()
	if door != null:
		if bool(door.get("is_closed")) and door.is_locked():
			_hud.set_prompt("Puerta bloqueada electrónicamente (%.0f s)" % float(door.get("lock_remaining")))
		else:
			_hud.set_prompt("[E] %s puerta de persecución" % ("Abrir" if bool(door.get("is_closed")) else "Cerrar"))
		return
	var win := _nearest_vault_window()
	if win != null:
		_hud.set_prompt("[E] Saltar la ventana (resistencia -%d)" % int(float(win.get("stamina_cost"))))
		return
	var early_prompt := _extra_prompts_early()
	if early_prompt != "":
		_hud.set_prompt(early_prompt)
		return
	var spot := _nearest_hiding_spot()
	if spot != null:
		_hud.set_prompt("[E] Esconderse: %s" % spot.display_name())
		return
	if _code_ready and not _exit_open and _near_exit():
		text = "[E] Reconstruir el codigo final"
		_hud.set_prompt(text)
		return
	var extra_prompts := _extra_prompts()
	if extra_prompts != "":
		_hud.set_prompt(extra_prompts)
		return
	for n in _nodes:
		if n.state == n.NodeState.IDLE and _cooldowns.get(n.name, 0.0) <= 0.0:
			if _player.global_position.distance_to(n.global_position) <= INTERACT_RANGE:
				var denied_prompt := _node_denied_prompt(n)
				text = denied_prompt if denied_prompt != "" else "[E] Hackear nodo %s" % _node_title(n)
				break
	if text == "" and _flipper and _flipper.has_method("can_use") and _flipper.can_use():
		for d in get_tree().get_nodes_in_group("electronic_enemies"):
			if d is Node3D and _player.global_position.distance_to(d.global_position) <= 6.0:
				text = "[R] Flipper: dominar %s" % d.name
				break
	if text == "":
		text = _fire_hint_prompt()
	_hud.set_prompt(text)


## Aviso de disparo (Paso 2, cierre de la capa de avisos):
## si el jugador lleva un arma de fuego con munición y
## ningún prompt contextual manda, la línea de prompt
## enseña el gesto de disparar — hasta hoy nada en el
## juego nombraba esa tecla/gatillo y el arma no se usaba.
## Sale de la foto del arsenal (la misma de la rueda): sin
## arsenal, sin arma propia o sin munición no hay aviso;
## manda el arma seleccionada y, si no lo es ninguna, la
## primera con munición. El glifo lo pone el embudo del
## HUD según el dispositivo ([V] / [R2] / [RT]).
func _fire_hint_prompt() -> String:
	var snap := _arsenal_snapshot()
	if snap.is_empty():
		return ""
	var fallback := ""
	for entry in snap:
		var piece := String(entry.get("piece", ""))
		if piece != "peacemaker" and piece != "ghost":
			continue
		if not bool(entry.get("owned", false)):
			continue
		var ammo := int(entry.get("ammo", -1))
		var reserve := int(entry.get("reserve", -1))
		if ammo >= 0 and reserve >= 0 and ammo + reserve <= 0:
			continue
		var hint := "[V] Disparar: %s" % piece.to_upper()
		if bool(entry.get("selected", false)):
			return hint
		if fallback == "":
			fallback = hint
	return fallback


## Barra de terminal de 5 bloques para una fracción 0..1
## (Paso 2, estados sin formato de depuración): ▮ por cada
## 20 % y ▯ por el resto. La línea de estado la usa para la
## resistencia y la carga de FRANKENSTEIN en vez de
## porcentajes.
func _bar(frac: float) -> String:
	var filled := clampi(int(round(
		clampf(frac, 0.0, 1.0) * 5.0)), 0, 5)
	return "▮".repeat(filled) + "▯".repeat(5 - filled)


func _update_status() -> void:
	if _hud == null or _bank == null:
		return
	var names := ["VIGILANCIA", "SOSPECHA", "BUSQUEDA", "PERSECUCION", "CONTENCION"]
	var idx: int = _bank.get("current_state")
	var zone_txt := ""
	if _sound and _current_zone != "":
		# Sin formato de depuración (Paso 2): el estilo de
		# persecución de la zona («[LOOPING]») es vocabulario
		# interno del Director y no se muestra; el jugador
		# lee la zona y el estado del Banco, que ya dice la
		# situación.
		zone_txt = "  -  ZONA %s" % _sound.zone_label(
			_player.global_position)
	var early_status := _extra_status_early()
	if early_status != "":
		zone_txt += "  -  " + early_status
	var stam_txt := ""
	if _player:
		# Sin porcentajes (Paso 2): la resistencia se lee en
		# bloques de terminal, como las cargas EMP del
		# diseño de HUD (§2.2) — 5 bloques, uno por 20 %.
		stam_txt = "  -  RESISTENCIA %s%s" % [
			_bar(float(_player.get("stamina")) / 100.0),
			" AGOTADO" if bool(_player.get("is_exhausted")) else ""]
	var charge_txt := ""
	if _frank and bool(_frank.get("is_charging")):
		charge_txt = "  -  ₿ CARGA %s - CADENA: %s" % [
			_bar(float(_frank.get("charge_fraction"))),
			", ".join(_frank.chain_ids()) if not _frank.chain_ids().is_empty() else "sin objetivos"]
	var extra_status := _extra_status()
	if extra_status != "":
		extra_status = "  -  " + extra_status
	_hud.set_status("BANCO CENTRAL: %s%s%s%s%s" % [names[clampi(idx, 0, 4)], zone_txt, stam_txt, charge_txt, extra_status], idx >= 3)
	if _state_feedback:
		_state_feedback.set_threat(idx)
		if _player:
			_state_feedback.set_health(int(_player.get("health_state")))
	_update_proximity()


## Señal de proximidad (T4): emisores del nivel — el Banco en
## régimen estándar y los Scout puros en su anillo interior
## débil (12 m). Hunter no tiene anillo en patrulla y el
## Guardian solo presagia dentro de su zona (diseño de sonido
## §1.4): no entran como emisores aquí. Un Scout desactivado,
## incapacitado o destruido no emite. La señal usa SOLO
## distancias: ni línea de vista ni dirección (NN #21).
func _update_proximity() -> void:
	if _hud == null or _player == null or _proximity == null:
		return
	var emitters: Array = []
	if _bank != null:
		emitters.append({"pos": _bank.global_position,
			"regime": ProximitySignal.Regime.STANDARD})
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		var script := (d as Node).get_script() as Script
		if script == null or not script.resource_path.ends_with("scout_drone.gd"):
			continue
		if bool(d.get("disabled")) or bool(d.get("incapacitated")) \
				or bool(d.get("destroyed")):
			continue
		emitters.append({"pos": (d as Node3D).global_position,
			"regime": ProximitySignal.Regime.SCOUT})
	_proximity_ring = _proximity.update(_player.global_position, emitters)
	if _proximity_pulse:
		_proximity_pulse.set_ring(_proximity_ring)
	if _proximity_ring == ProximitySignal.Ring.NONE:
		_hud.set_proximity("")
	else:
		_hud.set_proximity("SEÑAL DE VIGILANCIA: "
			+ ProximitySignal.ring_label(_proximity_ring))


func _on_proximity_ring_changed(new_ring: int, distance: float) -> void:
	Telemetry.record("proximity_ring", {
		"ring": ProximitySignal.ring_label(new_ring),
		"dist": snappedf(distance, 0.1) if not is_inf(distance) else -1.0})


## --- Rompecabezas criptográficos (paneles del componente PuzzlePanel) ---

func _open_puzzle(n: Node3D) -> void:
	_puzzle_started_msec = Time.get_ticks_msec()
	if _panels:
		_puzzle = _panels.make_puzzle(String(n.name), _puzzle_stage(String(n.name)),
			_get_puzzles(), _get_puzzle_seeds(), _get_puzzles_stage2(), _get_puzzle_seeds_stage2())
	else:
		_puzzle = NodePuzzle.create(String(_get_puzzles().get(n.name, "hash")), int(_get_puzzle_seeds().get(n.name, 1)))
	if _panels:
		_panels.refresh_puzzle(_puzzle, "Resuelve el desafío antes de la sobrecarga.")
		_panels.set_puzzle_visible(true)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _close_puzzle() -> void:
	_puzzle = null
	if _panels:
		_panels.set_puzzle_visible(false)
	if not _finished:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _refresh_puzzle_ui(feedback: String) -> void:
	if _panels:
		_panels.refresh_puzzle(_puzzle, feedback)


func _on_puzzle_option(idx: int) -> void:
	if _puzzle == null or _active_node == null:
		return
	var n = _active_node
	var result: Dictionary = _puzzle.choose(idx)
	if bool(result["solved"]):
		# Bloques con nodos de dos etapas (el 014): si el nivel
		# consume la resolución como cierre de una etapa
		# intermedia, el nodo NO se completa todavía.
		if _on_puzzle_stage_solved(n):
			return
		n.set_progress(1.0)
		n.complete_hacking()
		return
	if bool(result["ok"]):
		n.set_progress(float(result["progress"]))
		if _puzzle.puzzle_type == "nonce":
			_emit_noise("hack", n.global_position, 0.35)
			_refresh_puzzle_ui("Intento %d: nonce %d sin prefijo valido. Sigue minando." % [
				_puzzle.nonce_attempts, _puzzle.nonce_current])
		elif _puzzle.puzzle_type == "signal":
			# Signal Decryption (Bloque 001): cada ajuste hace
			# ruido de hackeo por el canal de siempre, como el
			# Nonce Challenge (diseño de las cinco computadoras
			# §3), y el panel muestra la señal resultante.
			_emit_noise("hack", n.global_position, 0.35)
			_refresh_puzzle_ui("Ajuste %d: desplazamiento %+d (objetivo %+d). Sigue sintonizando." % [
				_puzzle.signal_attempts, _puzzle.signal_current,
				_puzzle.signal_target])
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

func _open_final() -> void:
	if not _can_open_final():
		return
	_final_puzzle = FinalCodePuzzle.create_with_fragments(_get_final_code_seed(), _ordered_fragments(), _ordered_fragment_nodes())
	_on_final_reconstruction_started_level()
	if _panels:
		_panels.refresh_final(_final_puzzle, "Coloca los %d fragmentos en orden." % _total_fragments())
		_panels.set_final_visible(true)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _close_final() -> void:
	_final_puzzle = null
	if _panels:
		_panels.set_final_visible(false)
	if not _finished:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _refresh_final_ui(feedback: String) -> void:
	if _panels:
		_panels.refresh_final(_final_puzzle, feedback)


func _on_final_option(idx: int) -> void:
	if _final_puzzle == null:
		return
	var result: Dictionary = _final_puzzle.choose(idx)
	if bool(result["solved"]):
		_close_final()
		_hud.set_hack("")
		_open_exit()
		_update_objective()
		return
	if bool(result["ok"]):
		_refresh_final_ui("Correcto. %d de %d fragmentos colocados." % [_final_puzzle.placed_count(), _total_fragments()])
	else:
		_emit_noise("final_error", _exit_position(), 0.7)
		_refresh_final_ui("Orden incorrecto: se deshizo el ultimo fragmento y el ruido alerta al Banco Central.")


func _show_message(text: String, seconds: float) -> void:
	if _hud:
		_hud.show_message(text, seconds)


## --- Ganchos virtuales (el nivel sobrescribe solo los que necesita) ------

## Registro de los sistemas propios del bloque (llamado al final de
## _ready, tras montar HUD, paneles, Director, sonido y campaña).
func _register_level_systems() -> void:
	pass


## Tick de los sistemas propios del bloque (inicio de _physics_process).
func _tick_level_systems(_delta: float) -> void:
	pass


## Interacción propia ANTES de la cadena común de _try_interact.
## Devolver true si la tecla quedó consumida. (Condición 3.)
func _try_level_interact_first() -> bool:
	return false


## Interacción propia DESPUÉS de la cadena común de _try_interact.
## Devolver true si la tecla quedó consumida. (Condición 3.)
func _try_level_interact_last() -> bool:
	return false


## Interacción propia entre los pickups del Arsenal y las
## estaciones de _try_interact: la posición exacta donde algunos
## bloques evalúan una recogida propia (p. ej. el arma en el
## suelo del 011). Devolver true si la tecla quedó consumida.
## (Condición 3.)
func _try_level_interact_after_pickups() -> bool:
	return false


## Ruido de pasos efectivo del jugador antes de emitirlo por el
## Sound Manager: un sistema de bloque puede taparlo (p. ej. el
## caos sonoro del 011 tapa los pasos en el sector que suena).
## Por defecto, el ruido pasa sin cambio.
func _effective_player_noise(noise: float) -> float:
	return noise


## Interacción propia en la posición intermedia documentada de la
## cadena (tras estaciones, antes de puertas de persecución), donde
## los bloques 002/003/006 evalúan sus controles propios.
## Devolver true si la tecla quedó consumida. (Condición 3.)
func _try_level_interact_mid() -> bool:
	return false


## Mensaje de bienvenida propio del bloque: si el nivel lo muestra
## (y devuelve true), la base no muestra su mensaje genérico.
func _show_welcome() -> bool:
	return false


## Efecto propio cuando _can_hack() deniega un nodo (p. ej. el ruido
## de denegación de la red del 005), antes de mostrar el motivo.
func _on_hack_denied(_node: Node3D) -> void:
	pass


## Etapa vigente de un nodo para elegir su puzzle (parámetro de
## etapa de PuzzlePanel.make_puzzle): 0 en los bloques de una
## sola etapa; el 014 devuelve las etapas de su CoreSystem
## (0 = etapa 1, 1 = etapa 2).
func _puzzle_stage(_node_id: String) -> int:
	return 0


## Efecto propio justo tras start_hacking() de un nodo y antes
## de abrir su panel (p. ej. el 014 hace ruido core_stage si se
## hackea durante la sobrecarga del núcleo). Sin efecto por
## defecto.
func _on_hack_started_level(_node: Node3D) -> void:
	pass


## Consumo propio de un puzzle RESUELTO antes de completar el
## nodo: devolver true si la resolución cerró solo una etapa
## intermedia y el nodo debe quedar sin completar (el 014 con
## su CoreSystem: la etapa 1 devuelve el nodo a IDLE al 50% y
## dispara la sobrecarga). Por defecto false: el nodo se
## completa como siempre.
func _on_puzzle_stage_solved(_node: Node3D) -> bool:
	return false


## Línea de estado propia que va ANTES de la resistencia (p. ej. la
## altitud del 004: "PLANTA BAJA" / "PASARELA SUPERIOR").
func _extra_status_early() -> String:
	return ""


## Multiplicador propio sobre la velocidad de sala del Banco (p. ej.
## el agua del 002 frena al Banco en su cuenca). 1.0 = sin cambio.
func _bank_room_speed_mult() -> float:
	return 1.0


## Ocultación extra de sala del jugador, sumada al bono de la
## habitación en _apply_chase_rooms (p. ej. el frío del sector
## congelado del 013 tapa al jugador +0.10 en ese sector; en el
## original ese bono se sumaba sobre el de sala tras aplicar las
## habitaciones). 0.0 = sin cambio.
func _extra_room_concealment() -> float:
	return 0.0


## Prompt propio en la posición temprana de la cadena de prompts
## (tras la ventana saltable, antes de los escondites), donde los
## bloques con controles propios muestran su prompt ("" si no hay).
func _extra_prompts_early() -> String:
	return ""


## Prompt alternativo cuando un nodo cercano no se puede hackear
## por el sistema propio (p. ej. nodo inundado del 002); "" = prompt
## normal de hackeo.
func _node_denied_prompt(_node: Node3D) -> String:
	return ""


## Veto de hackeo del sistema propio: "" si el nodo se puede hackear,
## o el motivo (se muestra al jugador) si no.
func _can_hack(_node_id: String) -> String:
	return ""


## Condición extra para completar el bloque por la salida (en los
## bloques con killer: que el jefe esté sellado/derrotado).
func _can_exit() -> bool:
	return true


## Si el panel del código final se puede abrir ya. Por defecto es
## la misma condición que la salida (_can_exit): en los bloques
## 003/006 el panel no se abre con el jefe libre. Un bloque cuyo
## original sí abría el panel con el jefe libre y sellaba solo la
## salida (el código queda resuelto a la espera de la caída) lo
## sobrescribe devolviendo true; en ese caso el bloqueo actúa en
## _open_exit() vía _on_exit_blocked_level().
func _can_open_final() -> bool:
	return _can_exit()


## Efecto propio cuando el código final se reconstruye (o un
## control llama a _open_exit) pero _can_exit() aún bloquea la
## salida: la base no abre nada y el nivel registra su estado
## (p. ej. «código resuelto, salida sellada») y avisa al jugador.
func _on_exit_blocked_level() -> void:
	pass


## Efecto propio tras completar un nodo (el registro común ya se hizo).
func _on_node_completed_level(_node_id: String) -> void:
	pass


## Efecto propio tras la explosión de un nodo.
func _on_node_exploded_level(_node_id: String) -> void:
	pass


## Efecto propio tras abrirse la salida.
func _on_exit_opened_level() -> void:
	pass


## Si el bloque se cierra en un PUNTO DE EXTRACCIÓN tras cruzar
## su esclusa (el 001, Etapa 2, §4.9), en vez de completarse al
## cruzar el portal. Por defecto, no: el portal es el cierre.
func _uses_extraction_gate() -> bool:
	return false


## Si el bloque RETIENE la salida en el punto de extracción
## esta vez (el 001 con piezas de LA HALVIN-GUN sin recoger,
## Etapa 4): el nivel que lo sobrescribe muestra su aviso y
## arma su confirmación ANTES de devolver true. Por defecto,
## ninguna retención: la extracción completa como siempre.
func _extraction_departure_blocked() -> bool:
	return false


## Efecto propio al completarse el ÚLTIMO fragmento (el código
## queda listo). Por defecto, ninguno.
func _on_code_ready_level() -> void:
	pass


## Efecto propio al INICIARSE la reconstrucción del código
## final en la puerta. Por defecto, ninguno.
func _on_final_reconstruction_started_level() -> void:
	pass


## Sufijo de código/salida de la línea de objetivo (con su
## separador « - » inicial, o "" si no aplica). Por defecto es
## el sufijo estándar de los bloques 001–017; un bloque cuyo
## original componía otro sufijo (el 018, según el estado de
## su capítulo doble) lo sobrescribe devolviendo el suyo en
## cada estado.
func _objective_suffix() -> String:
	if _code_ready and not _exit_open:
		return " - CODIGO: RECONSTRUYE EN LA PUERTA (ESTE)"
	if _exit_open:
		return " - SALIDA ABIERTA"
	return ""


## Líneas extra del objetivo propias del bloque (sin el separador).
func _extra_objective_lines() -> Array:
	return []


## Líneas extra del objetivo que van ANTES del sufijo de código/
## salida y de las adaptaciones (p. ej. el segmento de un arma
## encontrada del bloque, que en el original iba tras FRANKENSTEIN
## y antes del sufijo). Vacío = sin cambio.
func _extra_objective_lines_early() -> Array:
	return []


## Prompt propio del bloque si ninguno común aplica ("" si no hay).
func _extra_prompts() -> String:
	return ""


## Estado extra propio del bloque para la línea de estado ("" si no hay).
func _extra_status() -> String:
	return ""


## Entradas propias del bloque no cubiertas por las acciones comunes.
func _handle_level_input(_event: InputEvent) -> void:
	pass


## Foto del arsenal para la rueda radial (Etapa 3): vacío = este
## bloque no abre la rueda. El 001 la vuelca desde su ArsenalSystem.
func _arsenal_snapshot() -> Array:
	return []


## Pieza confirmada en la rueda radial; el bloque la valida contra
## su sistema de arsenal. Vacío = sin efecto.
func _on_wheel_piece_selected(_piece: String) -> void:
	pass


## ¿Lleva el jugador una PISTOLA en la mano ahora mismo?
## (decisión de Sr. Stone, 2026-12-21: apuntar con L2 es de
## las pistolas — PEACEMAKER/GHOST). Lo decide el sistema de
## arsenal de cada bloque; por defecto, ninguna: en los bloques
## sin ese sistema el gesto de L2 sigue siendo solo la carga
## de LA HALVIN-GUN y apuntar no hace nada.
func _hand_is_pistol() -> bool:
	return false


## ¿Es este evento el gesto COMPARTIDO de L2/LT con una
## pistola en la mano? Solo el gatillo del mando comparte
## acción entre cargar y apuntar (ver la puerta en _input);
## cualquier otro evento (la Q de teclado, p. ej.) no se
## reparte y sigue su camino de siempre.
func _aim_shares_this_event(event: InputEvent) -> bool:
	return event is InputEventJoypadMotion and _hand_is_pistol()


## Efecto propio de un EMP recién activado en `pos`.
func _on_emp_level(_pos: Vector3) -> void:
	pass


## Reacción propia a CADA ruido emitido por el nivel (la base
## lo llama al final de _emit_noise, tras entregarlo al Sound
## Manager o al Banco): un sistema de bloque puede reaccionar
## al ruido en sí (p. ej. en el 018 un ruido fuerte cerca del
## Presidente mientras firma interrumpe la firma). Por
## defecto, ninguna.
func _on_noise_emitted(_noise_type: String, _pos: Vector3, _fallback_intensity: float) -> void:
	pass


## Reacción propia al pulso de expulsión de un Hunter. La señal
## flush_player del Hunter no lleva argumentos: la firma es sin
## parámetros, como en los niveles que la conectan (004/005/006).
func _on_hunter_flush() -> void:
	pass


## Reacción propia al uso de una ruta de loop (puerta de
## persecución o ventana saltable) por la cadena común: algunos
## sistemas de bloque aprenden de las rutas repetidas (p. ej. el
## Broadcaster del 006 registra cada ruta en su sistema).
func _on_chase_route_used(_route_id: String) -> void:
	pass


## Efecto propio tras salir de un escondite (el registro común
## en el Director ya se hizo y el jugador ya fue repuesto):
## algunos sistemas de bloque registran el escondite usado
## (p. ej. el gran libro del 015 escribe una entrada y
## alimenta el hábito que el Lord contrarresta).
func _on_exit_hiding_level(_spot: Node3D) -> void:
	pass


## Efecto propio tras una descarga de FRANKENSTEIN (el registro
## común en el Director lo hace la base): algunos sistemas de
## bloque cuentan cada disparo de arma en su propio registro
## (p. ej. el expediente del Arms Broker del 012 crece con cada
## arma disparada).
func _on_frankenstein_discharged_level(_targets: Array) -> void:
	pass
