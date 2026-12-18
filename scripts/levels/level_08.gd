extends BaseLevel
## THE UPLINK (Bloque 008) — datos y sistema propio del bloque.
## La lógica común vive en BaseLevel (Fase 1.5, Tarea 4 Fase B);
## este script declara los datos del bloque (métodos virtuales,
## Condición 1) y su sistema propio: el centro de subida
## (UplinkSystem) — ventana de subida del satélite (40 s / 18 s),
## haz que barre sectores, auditorías despachadas a la posición
## DEL NODO —, los primeros secuaces humanos (2 AUDITORES, que
## solo reportan la última posición vista) y la GHOST, que se
## encuentra en este bloque (disparo con V por el gancho
## _handle_level_input, que llama el _input común de la base).
## Con este bloque se cierra el Acto II. Hunters como estándar.
##
## Posición de la interacción propia en la cadena de _try_interact
## (Condición 3): recoger la GHOST va EN MITAD de la cadena (tras
## las estaciones del Arsenal, antes de las puertas de
## persecución), servida por el gancho _try_level_interact_mid(),
## exactamente donde el original la evaluaba (comprobación en
## línea sobre _ghost_pickup, sin función _nearest_*). Su prompt
## va en _extra_prompts_early() (tras la ventana, antes de
## escondites), como en el original. El veto del NodeH sin
## ventana abierta va por _can_hack/_on_hack_denied.

const FRAGMENTS := {"NodeB": "6D", "NodeD": "2F", "NodeF": "B8", "NodeH": "93"}
const PUZZLES := {"NodeB": "nonce", "NodeD": "nonce", "NodeF": "hash", "NodeH": "nonce"}
const PUZZLE_SEEDS := {"NodeB": 8001, "NodeD": 8002, "NodeF": 8003, "NodeH": 8004}
const FINAL_CODE_SEED := 80808
const CAMPAIGN_BLOCK := 8
const NODE_TITLES := {
	"NodeB": "B - RELE OESTE",
	"NodeD": "D - RELE ESTE",
	"NodeF": "F - AMPLIFICADOR DE SENAL",
	"NodeH": "H - NUCLEO DE SUBIDA",
}
const GHOST_RANGE := 3.0

var _hunters: Array = []
var _hunter_boosted := false
var _up_sys: UplinkSystem = null
var _auditors: Array = []
var _ghost: Node = null
var _has_ghost := false
var _ghost_pickup: Node3D = null
var _dish_eye: MeshInstance3D = null
var _up_tick_timer := 0.0
var _report_cooldown := 0.0
var _window_was_open := true
var _armed_announced := false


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
	_show_message("BLOQUE 008 THE UPLINK: el satelite del Banco pasa cada 40 s y abre la ventana de subida 18 s — el nucleo H solo responde con la ventana abierta. Los AUDITORES vigilan y auditan cada nodo que tocas. En el pasillo oeste duerme la GHOST.", 7.0)
	return true


func _register_level_systems() -> void:
	# Hunters estandar del Acto II: activos desde el inicio, con
	# su pulso de expulsion conectado al flujo del nivel.
	_hunters.clear()
	for hn in ["HunterDrone1", "HunterDrone2"]:
		var h = get_node_or_null(hn)
		if h:
			_hunters.append(h)
			if h.has_signal("flush_player"):
				h.flush_player.connect(_on_hunter_flush)
			if h.has_method("activate_hunter"):
				h.activate_hunter()
	_up_sys = UplinkSystem.new()
	_window_was_open = _up_sys.is_window_open()
	_auditors = get_tree().get_nodes_in_group("auditors")
	for a in _auditors:
		if a.has_signal("report_player"):
			a.report_player.connect(_on_auditor_reported)
	# La GHOST (GDD §3J): su nodo vive en el nivel, sigue al
	# jugador cada tick y solo dispara tras recogerla del suelo.
	_ghost = get_node_or_null("GhostWeapon")
	if _ghost and _ghost.has_method("setup"):
		_ghost.setup("ghost", 18)
	_ghost_pickup = get_tree().get_first_node_in_group("ghost_pickup")
	var dish := get_node_or_null("UplinkDish")
	if dish:
		_dish_eye = dish.get_node_or_null("Eye") as MeshInstance3D
	_update_dish_visual()


func _tick_level_systems(delta: float) -> void:
	_apply_uplink(delta)


## Disparo de la GHOST (V): entrada propia del bloque, llamada
## por el _input común de la base tras las acciones comunes,
## como en el original.
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_ghost_fire()


## Interacción propia en su posición original de la cadena (mid):
## recoger la GHOST del suelo (comprobación en línea, como el
## original: no hay función _nearest_* para este candidato).
func _try_level_interact_mid() -> bool:
	if _ghost_pickup != null and not bool(_ghost_pickup.get("collected")):
		if _player.global_position.distance_to(_ghost_pickup.global_position) <= PICKUP_RANGE:
			_collect_ghost()
			return true
	return false


## Prompt propio en su posición original de la cadena de prompts
## (tras la ventana saltable, antes de los escondites).
func _extra_prompts_early() -> String:
	if _ghost_pickup != null and not bool(_ghost_pickup.get("collected")):
		if _player.global_position.distance_to(_ghost_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: GHOST (pistola con silenciador)"
	return ""


## El núcleo de subida solo responde con la ventana abierta.
func _can_hack(node_id: String) -> String:
	if node_id == "NodeH" and _up_sys != null and not _up_sys.can_open_uplink():
		return "EL NUCLEO DE SUBIDA no responde: la VENTANA DE SUBIDA esta cerrada (abre en %.0f s). El satelite pasa cada 40 s." % _up_sys.window_time_left()
	return ""


func _on_hack_denied(n: Node3D) -> void:
	if String(n.name) == "NodeH":
		_emit_noise("network_denied", n.global_position, 0.45)


## Al caer un nodo: auditoría despachada a la posición DEL NODO
## (el conteo ya incrementado por la base equivale al +1 del
## original), Hunters con 2 nodos y enlace armado con 4.
func _on_node_completed_level(node_id: String) -> void:
	if _up_sys:
		var n = _find_node(node_id)
		if n == null:
			return
		_up_sys.set_nodes_completed(fragments_collected)
		_up_sys.dispatch_audit(n.global_position)
		var auditor := _nearest_free_auditor(n.global_position)
		if auditor != null:
			auditor.set_audit_target(n.global_position)
			_show_message("AUDITORIA DESPACHADA: un AUDITOR va a inspeccionar el nodo %s. No te quedes en su zona." % _node_title(n), 4.5)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("Con 2 nodos el enlace te sigue el hilo — los HUNTERS cazan mas rapido.", 5.0)
		if _up_sys.uplink_armed and not _armed_announced:
			_armed_announced = true
			_emit_noise("uplink_open", n.global_position, 0.8)
			_show_message("ENLACE DE SUBIDA ARMADO: los 4 nodos alimentan la antena. Reconstruye el codigo en la puerta del este y sal.", 6.0)


## Segmento GHOST del objetivo: en el original iba tras
## FRANKENSTEIN y antes del sufijo de código (gancho early).
func _extra_objective_lines_early() -> Array:
	if _has_ghost and _ghost:
		return ["GHOST: %d/%d + %d (V)%s" % [
			int(_ghost.get("ammo_in_chamber")), 6, int(_ghost.get("reserve_ammo")),
			" RECARGANDO" if _ghost.is_reloading() else ""]]
	if _has_ghost:
		return ["GHOST: RECOGIDA"]
	return ["GHOST: EN EL PASILLO OESTE"]


func _extra_objective_lines() -> Array:
	if _up_sys:
		return ["SUBIDA: %s" % _up_sys.summary()]
	return []


func _extra_status() -> String:
	if _up_sys:
		return "VENTANA %s %.0fs - HAZ %s" % [
			"ABIERTA" if _up_sys.is_window_open() else "CERRADA",
			_up_sys.window_time_left(),
			_up_sys.beam_sector() if _up_sys.beam_sector() != "" else "-"]
	return ""


## El pulso de un Hunter completó su carga: el nivel saca al
## jugador del escondite por su propio flujo y el pulso hace ruido.
func _on_hunter_flush() -> void:
	if _current_spot == null or _player == null or not bool(_player.get("is_hiding")):
		return
	_emit_noise("hunter_flush", _player.global_position, 0.7)
	_exit_hiding()
	_show_message("EL HUNTER TE EXPULSO DEL ESCONDITE con su pulso. No te escondas a su alcance.", 3.5)


## --- EL CENTRO DE SUBIDA: ventana, haz, auditores y la GHOST ---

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
## propio del nivel (lo conecta este nivel, no la base).
func _on_auditor_reported(seen_position: Vector3) -> void:
	if _bank and _bank.has_method("receive_sound"):
		_bank.receive_sound(seen_position, 0.95)
	_emit_noise("auditor_report", seen_position, 0.85)
	if _report_cooldown <= 0.0:
		_report_cooldown = 6.0
		_show_message("UN AUDITOR TE HA REPORTADO: el Banco Central investiga tu ultima posicion vista. Rompe su linea de vision.", 4.0)


## Ojo de la antena de subida: naranja con la ventana abierta,
## gris con la ventana cerrada.
func _update_dish_visual() -> void:
	if _dish_eye == null or _up_sys == null:
		return
	var col := Color(1.0, 0.55, 0.1) if _up_sys.is_window_open() else Color(0.35, 0.38, 0.42)
	var mat := StandardMaterial3D.new()
	mat.albedo_color = col * 0.3
	mat.emission_enabled = true
	mat.emission = col
	mat.emission_energy_multiplier = 2.4
	_dish_eye.material_override = mat


## Ciclo del centro de subida: temporizadores del sistema,
## transiciones de la ventana (aviso y ruido de la antena),
## la GHOST siguiendo al jugador y la vigilancia de los
## AUDITORES (observan por vision real; bajo el haz del
## sector, detectan x1.25).
func _apply_uplink(delta: float) -> void:
	if _ghost != null and _player != null:
		_ghost.global_position = _player.global_position
	if _up_sys == null:
		return
	_up_sys.tick(delta)
	if _report_cooldown > 0.0:
		_report_cooldown -= delta
	var open_now := _up_sys.is_window_open()
	if open_now != _window_was_open:
		_window_was_open = open_now
		_update_dish_visual()
		_emit_noise("uplink_window", _exit_position(), 0.7)
		if open_now:
			_show_message("VENTANA DE SUBIDA ABIERTA (18 s): el NUCLEO H responde. El haz barre los sectores B-D-F-H.", 4.0)
		else:
			_show_message("VENTANA DE SUBIDA CERRADA: el satelite se fue; vuelve en %.0f s." % _up_sys.window_time_left(), 3.5)
	_up_tick_timer += delta
	if _up_tick_timer < 0.2:
		return
	var step := _up_tick_timer
	_up_tick_timer = 0.0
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
	var mult: float = _up_sys.beam_vision_mult(zone)
	for a in _auditors:
		a.observe(_player.global_position, concealment, step, mult)
