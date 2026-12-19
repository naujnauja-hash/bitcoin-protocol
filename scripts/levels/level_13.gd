extends BaseLevel
## THE FREEZE (Bloque 013) — datos y sistema propio del
## bloque. La lógica común vive en BaseLevel (Fase 1.5,
## Tarea 4 Fase B); este script declara los datos del bloque
## (métodos virtuales, Condición 1) y su sistema propio: la
## reserva fría (FreezeSystem) sin killer, con la que se
## cierra el Acto III — una OLEADA DE BLOQUEO recorre los
## sectores en orden fijo B->D->F->H: aviso de 4 s y 16 s
## CONGELADO (uno solo a la vez; 6 s de respiro entre
## sectores). El sector congelado no responde al hackeo y
## su frío/oscuridad tapa al jugador (+0.10 de ocultación).
## Al congelarse un sector, el ruido freeze_wave suena en
## la posición de su nodo y el Banco Central investiga el
## EVENTO, nunca al jugador. Los 3 controles de deshielo
## descongelan el sector actual al instante y avanzan la
## oleada, con enfriamiento global de 20 s. Con los 4
## nodos la reserva queda descongelada para siempre. La
## PEACEMAKER del 011 sigue en el pasillo oeste.
## Rompecabezas dominante: Nonce Challenge difícil (35 s
## por nodo) en B/D/H y hash en F. Densidad de drones:
## 3 Scout + 2 Hunter. Sin killer: la salida solo exige
## el código.
##
## Posiciones de la interacción propia en la cadena de
## _try_interact (Condición 3): la recogida de la
## PEACEMAKER (comprobación en línea sobre _pm_pickup, sin
## función _nearest_*, como el original) va ENTRE los
## pickups del Arsenal y las estaciones, servida por el
## gancho genérico _try_level_interact_after_pickups(); los
## controles de deshielo (_nearest_freeze_control) van en
## MID (tras las estaciones, antes de las puertas de
## persecución), por _try_level_interact_mid(). Sus prompts
## van en _extra_prompts_early() (tras la ventana, antes de
## los escondites) en el mismo orden que el original:
## primero la PEACEMAKER y después el control de deshielo.
## El veto del nodo del sector congelado va por
## _can_hack/_on_hack_denied (el ruido freeze_denied lo
## emite el gancho de denegación) y su prompt alternativo
## por _node_denied_prompt(), como en el original. El
## disparo con V va por _handle_level_input() (en el
## original la acción weapon_fire se evaluaba antes que la
## carga de la FRANKENSTEIN; son acciones distintas y no se
## solapan). El bono de ocultación del frío va por el
## gancho genérico nuevo _extra_room_concealment(): en el
## original _apply_freeze sumaba el bono sobre el de sala
## tras _apply_chase_rooms, y la base lo suma dentro de su
## _apply_chase_rooms con ese gancho.
##
## Objetivo: el original construía la línea como
## «…FRANKENSTEIN: %s - PEACEMAKER… - %s%s%s» (frank,
## peacemaker, sufijo, adaptaciones, reserva), es decir,
## con un separador literal « - » ANTES del sufijo de
## código/salida. La base compone frank + early + sufijo
## + adaptaciones + extra, así que ese separador literal
## se preserva devolviendo un segmento vacío tras el de la
## PEACEMAKER en _extra_objective_lines_early() y el
## segmento RESERVA en _extra_objective_lines(): el
## resultado es idéntico al original en los estados de la
## huella.

const FRAGMENTS := {"NodeB": "7A", "NodeD": "4C", "NodeF": "D9", "NodeH": "26"}
const PUZZLES := {"NodeB": "nonce", "NodeD": "nonce", "NodeF": "hash", "NodeH": "nonce"}
const PUZZLE_SEEDS := {"NodeB": 13001, "NodeD": 13002, "NodeF": 13003, "NodeH": 13004}
const FINAL_CODE_SEED := 130130
const CAMPAIGN_BLOCK := 13
const NODE_TITLES := {
	"NodeB": "B - CAMARA OESTE",
	"NodeD": "D - CAMARA ESTE",
	"NodeF": "F - NUCLEO DE RESERVA",
	"NodeH": "H - NUCLEO DE CONGELACION",
}
const FREEZE_CONTROL_RANGE := 2.8

var _hunters: Array = []
var _hunter_boosted := false
var _freeze_sys: FreezeSystem = null
var _freeze_controls: Array = []
var _reserve_announced := false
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
	_show_message("BLOQUE 013 THE FREEZE: una OLEADA DE BLOQUEO recorre la reserva B->D->F->H — aviso de 4 s y 16 s CONGELADO: su nodo no responde, pero el frio te tapa (+0.10). Los CONTROLES DE DESHIELO descongelan el sector actual y avanzan la oleada (enfriamiento 20 s). La PEACEMAKER esta en el suelo del pasillo oeste. Dominante: Nonce Challenge (35 s). Con este bloque se cierra el ACTO III.", 9.0)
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
	_freeze_sys = FreezeSystem.new()
	_freeze_controls = get_tree().get_nodes_in_group("freeze_controls")
	_pm = get_node_or_null("PeacemakerWeapon")
	if _pm and _pm.has_method("setup"):
		_pm.setup("peacemaker", 8)
	_pm_pickup = get_tree().get_first_node_in_group("peacemaker_pickup")


func _tick_level_systems(delta: float) -> void:
	_apply_freeze(delta)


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
## (mid): los controles de deshielo (descongelan el sector
## congelado actual y avanzan la oleada).
func _try_level_interact_mid() -> bool:
	var fctl := _nearest_freeze_control()
	if fctl != null:
		_use_freeze_control(fctl)
		return true
	return false


## Prompts propios en su posición original de la cadena de
## prompts (tras la ventana saltable, antes de los
## escondites): primero la PEACEMAKER en el suelo y después
## el control de deshielo más cercano.
func _extra_prompts_early() -> String:
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: PEACEMAKER (escopeta, ruido extremo)"
	var fctl := _nearest_freeze_control()
	if fctl != null:
		return "[E] Usar: %s" % String(fctl.get("display_name"))
	return ""


## Oleada de bloqueo: el nodo de un sector CONGELADO no
## responde al hackeo.
func _can_hack(node_id: String) -> String:
	if _freeze_sys != null and not _freeze_sys.can_hack(node_id):
		return "SECTOR %s CONGELADO: su nodo no responde. Espera a que pase la oleada o usa un CONTROL DE DESHIELO." % node_id.trim_prefix("Node")
	return ""


func _on_hack_denied(n: Node3D) -> void:
	_emit_noise("freeze_denied", n.global_position, 0.5)


## Prompt alternativo del nodo del sector congelado, como
## en el original.
func _node_denied_prompt(node: Node3D) -> String:
	if _freeze_sys != null and not _freeze_sys.can_hack(String(node.name)):
		return "Sector CONGELADO: el nodo no responde"
	return ""


## Disparo de la PEACEMAKER con V (acción weapon_fire).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_peacemaker_fire()


## Ocultación del frío: el bono del sector congelado se
## suma sobre el bono de sala dentro del _apply_chase_rooms
## de la base, como hacía el original tras aplicarlo.
func _extra_room_concealment() -> float:
	if _freeze_sys != null and _player != null:
		return _freeze_sys.concealment_bonus(_sector_at(_player.global_position))
	return 0.0


## Al caer un nodo: se registra en el FreezeSystem. Con 2
## nodos los Hunters cazan más rápido; al cuarto, la
## reserva queda descongelada para siempre y la oleada se
## detiene. (El conteo ya incrementado por la base equivale
## al +1 del original.)
func _on_node_completed_level(node_id: String) -> void:
	if _freeze_sys:
		var n = _find_node(node_id)
		if n == null:
			return
		_freeze_sys.register_node_completed(node_id)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("Con 2 nodos la reserva aprieta — los HUNTERS cazan mas rapido.", 5.0)
		if _freeze_sys.reserve_thawed and not _reserve_announced:
			_reserve_announced = true
			_emit_noise("uplink_open", n.global_position, 0.8)
			_show_message("RESERVA DESCONGELADA: los 4 nodos son tuyos y la oleada se detuvo para siempre. Reconstruye el codigo en la puerta del ESTE.", 6.0)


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
	if _freeze_sys:
		return ["RESERVA: %s" % _freeze_sys.summary()]
	return []


func _extra_status() -> String:
	if _freeze_sys:
		var froz := _freeze_sys.frozen_sector()
		var warn2 := _freeze_sys.warning_sector()
		if froz != "":
			return "OLEADA: CONGELADO " + froz.trim_prefix("Node")
		elif warn2 != "":
			return "OLEADA: AVISO " + warn2.trim_prefix("Node")
		elif _freeze_sys.reserve_thawed:
			return "OLEADA: RESERVA DESCONGELADA"
		else:
			return "OLEADA: respiro"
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


## --- LA RESERVA: oleada de bloqueo, deshielo y la PEACEMAKER ---

func _nearest_freeze_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := FREEZE_CONTROL_RANGE
	for c in _freeze_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


## Sector (nodo) más cercano a una posición: la oleada congela
## por sectores de nodo y la ocultación se juzga por ese sector.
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


## Usar un control de deshielo: la ventilación descongela el
## sector congelado actual al instante y avanza la oleada,
## con enfriamiento global de 20 s en el sistema.
func _use_freeze_control(ctl: Node3D) -> void:
	if _freeze_sys == null:
		return
	if _freeze_sys.thaw_vent():
		_emit_noise("thaw_vent", ctl.global_position, 0.7)
		_show_message("DESHIELO: el sector congelado se libero y la oleada avanzo. Enfriamiento de ventilacion: 20 s.", 4.0)
	elif _freeze_sys.frozen_sector() == "":
		_show_message("SIN SECTOR CONGELADO: la ventilacion solo actua mientras la oleada tiene un sector bajo cero.", 3.0)
	else:
		_show_message("VENTILACION EN ENFRIAMIENTO (%.0f s): el deshielo necesita recargar." % _freeze_sys.thaw_cooldown_left(), 3.0)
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
	_show_message("PEACEMAKER: %s incapacitado. TODO el piso oyo ese disparo." % target.name, 3.5)
	_update_objective()


## Ciclo de la reserva: temporizadores del sistema puro,
## eventos de la oleada (el aviso anuncia el sector; al
## congelarse, el ruido freeze_wave suena en la posición del
## nodo de ese sector y el Banco Central investiga el EVENTO,
## nunca al jugador) y el arma encontrada siguiendo al
## jugador. La ocultación del frío se aplica sobre el bono
## de sala por el gancho _extra_room_concealment().
func _apply_freeze(delta: float) -> void:
	if _pm != null and _player != null:
		_pm.global_position = _player.global_position
	if _freeze_sys == null:
		return
	_freeze_sys.tick(delta)
	var warn := _freeze_sys.consume_warning_event()
	if warn != "":
		_show_message("OLEADA DE BLOQUEO: aviso en el sector %s — se congelara en 4 s." % warn.trim_prefix("Node"), 2.5)
	var frozen := _freeze_sys.consume_freeze_event()
	if frozen != "":
		var fn := _node_by_id(frozen)
		if fn != null:
			_emit_noise("freeze_wave", fn.global_position, 0.9)
			_show_message("SECTOR %s CONGELADO (16 s): su nodo no responde; el frio te tapa dentro (+0.10)." % frozen.trim_prefix("Node"), 3.0)
