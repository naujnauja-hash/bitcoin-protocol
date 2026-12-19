extends BaseLevel
## PROOF OF WORK (Bloque 016) — datos y sistema propio del
## bloque. La lógica común vive en BaseLevel (Fase 1.5,
## Tarea 4 Fase B); este script declara los datos del bloque
## (métodos virtuales, Condición 1) y su sistema propio:
## las calderas de hash de la propia instalación
## (ProofOfWorkSystem), sin killer, con las que se abre el
## tramo final del Acto IV — RUIDO EXTREMO Y CONSTANTE: una
## caldera ruge a la vez rotando por los sectores
## B->D->F->H->K cada 12 s; el sector que ruge da COBERTURA
## SONORA total (los pasos del jugador no se emiten allí),
## pero cada rotación suena en la posición del nodo de ese
## sector y el Banco Central investiga el EVENTO, nunca al
## jugador. El CALOR sube con cada nodo completado (+25) y
## cada explosión (+20) y decae despacio; al llegar a 100,
## SOBRECALENTAMIENTO: ventilación de emergencia de 10 s en
## la que NINGÚN nodo responde. Los 3 controles de caldera
## (oeste, este, salón) ventilan -35 de calor con
## enfriamiento global de 15 s. TEMPORIZADORES AL LÍMITE:
## 28 s por nodo. Con los 5 nodos las calderas quedan
## ESTABILIZADAS. La PEACEMAKER del 011 sigue en el pasillo
## oeste. Rompecabezas dominante: Hash Puzzle (máxima
## dificultad) en B/D/F/H/K. Densidad de drones: 3 Scout +
## 2 Hunter. Sin killer: la salida solo exige el código.
##
## Posiciones de la interacción propia en la cadena de
## _try_interact (Condición 3): la recogida de la
## PEACEMAKER (comprobación en línea sobre _pm_pickup, sin
## función _nearest_*, como el original) va ENTRE los
## pickups del Arsenal y las estaciones, servida por el
## gancho genérico _try_level_interact_after_pickups(); los
## controles de caldera (_nearest_boiler_control) van en
## MID (tras las estaciones, antes de las puertas de
## persecución), por _try_level_interact_mid(). Sus prompts
## van en _extra_prompts_early() (tras la ventana, antes de
## los escondites) en el mismo orden que el original:
## primero la PEACEMAKER y después el control de caldera
## (con su texto propio «Ventilar calderas (-35 de
## calor)»). El veto del nodo durante la ventilación de
## emergencia va por _can_hack/_on_hack_denied (el ruido
## pow_denied lo emite el gancho de denegación) y su prompt
## alternativo por _node_denied_prompt(), como en el
## original. El disparo con V va por _handle_level_input()
## (en el original la acción weapon_fire se evaluaba antes
## que la carga de la FRANKENSTEIN; son acciones distintas
## y no se solapan). La cobertura sonora del rugido va por
## _effective_player_noise(): en el original los pasos no
## se emitían en el sector que ruge (ruido -1, centinela);
## por el gancho el ruido efectivo es 0.0, que el Sound
## Manager trata igual (no emite por debajo de 0.05) y que
## sin manager tampoco llega al Banco (exige > 0.3), como
## en el 011.
##
## Objetivo: el original construía la línea como
## «…FRANKENSTEIN: %s - PEACEMAKER… - %s%s%s» (frank,
## peacemaker, sufijo, adaptaciones, calderas), es decir,
## con un separador literal « - » ANTES del sufijo de
## código/salida. La base compone frank + early + sufijo
## + adaptaciones + extra, así que ese separador literal
## se preserva devolviendo un segmento vacío tras el de la
## PEACEMAKER en _extra_objective_lines_early() y el
## segmento CALDERAS en _extra_objective_lines(): el
## resultado es idéntico al original en los estados de la
## huella.

const FRAGMENTS := {"NodeB": "4E", "NodeD": "B1", "NodeF": "8C", "NodeH": "2F", "NodeK": "6A"}
const PUZZLES := {"NodeB": "hash", "NodeD": "hash", "NodeF": "hash", "NodeH": "hash", "NodeK": "hash"}
const PUZZLE_SEEDS := {"NodeB": 16001, "NodeD": 16002, "NodeF": 16003, "NodeH": 16004, "NodeK": 16005}
const FINAL_CODE_SEED := 160160
const CAMPAIGN_BLOCK := 16
const NODE_TITLES := {
	"NodeB": "B - CALDERA OESTE",
	"NodeD": "D - CALDERA ESTE",
	"NodeF": "F - HORNO DE HASH",
	"NodeH": "H - NUCLEO DE MINADO",
	"NodeK": "K - CALDERA PRIMA",
}
const BOILER_CONTROL_RANGE := 2.8

var _hunters: Array = []
var _hunter_boosted := false
var _pow_sys: ProofOfWorkSystem = null
var _boiler_controls: Array = []
var _stabilized_announced := false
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
	_show_message("BLOQUE 016 PROOF OF WORK: las CALDERAS DE HASH rugen sin parar — una caldera ruge a la vez rotando B->D->F->H->K y su sector te TAPA los pasos, pero cada rotacion delata su nodo. El CALOR sube con cada nodo (+25) y cada explosion (+20): a 100, VENTILACION DE EMERGENCIA (10 s sin nodos). Los CONTROLES DE CALDERA bajan -35 de calor (enfriamiento 15 s). Temporizadores AL LIMITE: 28 s por nodo. Dominante: Hash Puzzle (maxima dificultad). La PEACEMAKER esta en el suelo del pasillo oeste.", 9.0)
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
	_pow_sys = ProofOfWorkSystem.new()
	_boiler_controls = get_tree().get_nodes_in_group("boiler_controls")
	_pm = get_node_or_null("PeacemakerWeapon")
	if _pm and _pm.has_method("setup"):
		_pm.setup("peacemaker", 8)
	_pm_pickup = get_tree().get_first_node_in_group("peacemaker_pickup")


func _tick_level_systems(delta: float) -> void:
	_apply_pow(delta)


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
## (mid): los controles de caldera (ventilan el calor
## acumulado antes de que las calderas se sobrecalienten).
func _try_level_interact_mid() -> bool:
	var bctl := _nearest_boiler_control()
	if bctl != null:
		_use_boiler_control(bctl)
		return true
	return false


## Prompts propios en su posición original de la cadena de
## prompts (tras la ventana saltable, antes de los
## escondites): primero la PEACEMAKER en el suelo y después
## el control de caldera más cercano, con su texto propio.
func _extra_prompts_early() -> String:
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: PEACEMAKER (escopeta, ruido extremo)"
	var bctl := _nearest_boiler_control()
	if bctl != null:
		return "[E] Ventilar calderas (-35 de calor)"
	return ""


## Ventilación de emergencia: durante el
## sobrecalentamiento NINGÚN nodo responde.
func _can_hack(node_id: String) -> String:
	if _pow_sys != null and not _pow_sys.can_hack(node_id):
		return "CALDERAS SOBRECALENTADAS: ventilando — ningun nodo responde hasta que el calor caiga."
	return ""


func _on_hack_denied(n: Node3D) -> void:
	_emit_noise("pow_denied", n.global_position, 0.5)


## Prompt alternativo del nodo durante la ventilación de
## emergencia, como en el original.
func _node_denied_prompt(node: Node3D) -> String:
	if _pow_sys != null and not _pow_sys.can_hack(String(node.name)):
		return "Calderas ventilando: el nodo no responde"
	return ""


## Disparo de la PEACEMAKER con V (acción weapon_fire).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_peacemaker_fire()


## Cobertura de caldera: si la caldera del sector del
## jugador está rugiendo, sus pasos no se emiten — el
## rugido los tapa por completo (ruido efectivo 0.0).
func _effective_player_noise(noise: float) -> float:
	if _pow_sys and _player and _pow_sys.noise_cover(_sector_at(_player.global_position)):
		return 0.0
	return noise


## Al caer un nodo: se registra en el ProofOfWorkSystem y
## suma calor. Con 2 nodos los Hunters cazan más rápido; al
## quinto, las calderas quedan estabilizadas y el rugido se
## detiene para siempre. (El conteo ya incrementado por la
## base equivale al +1 del original.)
func _on_node_completed_level(node_id: String) -> void:
	if _pow_sys:
		var n = _find_node(node_id)
		if n == null:
			return
		_pow_sys.register_node_completed(node_id)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("Con 2 nodos las calderas aprietan — los HUNTERS cazan mas rapido.", 5.0)
		if _pow_sys.stabilized and not _stabilized_announced:
			_stabilized_announced = true
			_emit_noise("uplink_open", n.global_position, 0.8)
			_show_message("CALDERAS ESTABILIZADAS: los 5 nodos son tuyos y el rugido se detuvo para siempre. Reconstruye el codigo en la puerta del ESTE.", 6.0)


## Al explotar un nodo: el ProofOfWorkSystem suma calor.
func _on_node_exploded_level(_node_id: String) -> void:
	if _pow_sys:
		_pow_sys.register_explosion()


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
	if _pow_sys:
		return ["CALDERAS: %s" % _pow_sys.summary()]
	return []


func _extra_status() -> String:
	if _pow_sys:
		if _pow_sys.stabilized:
			return "CALDERAS: ESTABILIZADAS"
		elif _pow_sys.is_venting():
			return "CALDERAS: VENTILANDO - CALOR %d" % int(round(_pow_sys.heat))
		else:
			return "CALDERAS: CALOR %d - RUGIDO %s" % [
				int(round(_pow_sys.heat)), _pow_sys.roaring_sector().trim_prefix("Node")]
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


## --- LAS CALDERAS: rugido, calor, ventilación y la PEACEMAKER ---

func _nearest_boiler_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := BOILER_CONTROL_RANGE
	for c in _boiler_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


## Sector (nodo) más cercano a una posición: el rugido rota
## por sectores de nodo y la cobertura se juzga por ese sector.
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


## Usar un control de caldera: la ventilación manual baja el
## calor 35 al instante, con enfriamiento global de 15 s.
func _use_boiler_control(ctl: Node3D) -> void:
	if _pow_sys == null:
		return
	if _pow_sys.vent_heat():
		_emit_noise("heat_vent", ctl.global_position, 0.7)
		_show_message("VENTILACION: el calor bajo a %d. Enfriamiento de ventilacion: 15 s." % int(round(_pow_sys.heat)), 4.0)
	elif _pow_sys.is_venting():
		_show_message("VENTILACION DE EMERGENCIA EN CURSO: las calderas ya estan ventilando el sobrecalentamiento.", 3.0)
	elif _pow_sys.heat <= 0.0:
		_show_message("SIN CALOR QUE VENTILAR: las calderas estan frias por ahora.", 3.0)
	else:
		_show_message("VENTILACION EN ENFRIAMIENTO (%.0f s): el control necesita recargar." % _pow_sys.vent_cooldown_left(), 3.0)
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


## Ciclo de las calderas: temporizadores del sistema puro,
## eventos del rugido (cada rotación suena en la posición del
## nodo de ese sector y el Banco Central investiga el EVENTO,
## nunca al jugador), la ventilación de emergencia del
## sobrecalentamiento y el arma encontrada siguiendo al jugador.
func _apply_pow(delta: float) -> void:
	if _pm != null and _player != null:
		_pm.global_position = _player.global_position
	if _pow_sys == null:
		return
	_pow_sys.tick(delta)
	var roar := _pow_sys.consume_roar_event()
	if roar != "":
		var rn := _node_by_id(roar)
		if rn != null:
			_emit_noise("boiler_roar", rn.global_position, 0.9)
	if _pow_sys.consume_vent_event():
		_emit_noise("overheat_vent", Vector3(0, 1.5, -8), 1.0)
		_show_message("SOBRECALENTAMIENTO: ventilacion de emergencia — ningun nodo responde durante 10 s.", 4.0)
