extends BaseLevel
## THE MIRROR VAULT (Bloque 017) — datos y sistema propio
## del bloque. La lógica común vive en BaseLevel (Fase 1.5,
## Tarea 4 Fase B); este script declara los datos del bloque
## (métodos virtuales, Condición 1) y su sistema propio:
## la bóveda de espejos (MirrorVaultSystem), sin killer —
## la ANULACIÓN ESPEJO vuelve la capa digital contra los
## drones 15 s (el nivel desactiva a todos los enemigos
## electrónicos durante esa ventana; el Banco Central no
## es electrónico: solo pierde a sus ojos), con
## enfriamiento global de 30 s, y la MEJORA DE
## FRANKENSTEIN del acto: con 3 nodos completados, el
## NÚCLEO ESPEJO del salón se puede instalar (upgrade_level
## 2: su cadena pasa de 3 a 4 objetivos). Con los 5 nodos
## la bóveda queda ABIERTA. La PEACEMAKER del 011 sigue
## en el pasillo oeste. Rompecabezas dominantes:
## combinados Routing + Nonce (routing en B/F/K, nonce en
## D/H), temporizadores de 40 s. Densidad de drones:
## 3 Scout + 2 Hunter. Sin killer: la salida solo exige
## el código.
##
## Posiciones de la interacción propia en la cadena de
## _try_interact (Condición 3): la recogida de la
## PEACEMAKER (comprobación en línea sobre _pm_pickup, sin
## función _nearest_*, como el original) va ENTRE los
## pickups del Arsenal y las estaciones, servida por el
## gancho genérico _try_level_interact_after_pickups(); los
## controles de espejo (_nearest_mirror_control) van en
## MID (tras las estaciones, antes de las puertas de
## persecución), por _try_level_interact_mid(). Sus prompts
## van en _extra_prompts_early() (tras la ventana, antes de
## los escondites) en el mismo orden que el original:
## primero la PEACEMAKER y después el control de espejo
## (con su texto propio según sea el núcleo o un control
## de anulación). El disparo con V va por
## _handle_level_input() (en el original la acción
## weapon_fire se evaluaba antes que la carga de la
## FRANKENSTEIN; son acciones distintas y no se solapan).
##
## Objetivo: el original construía la línea como
## «…FRANKENSTEIN: %s - PEACEMAKER… - %s%s%s» (frank,
## peacemaker, sufijo, adaptaciones, espejos), es decir,
## con un separador literal « - » ANTES del sufijo de
## código/salida. La base compone frank + early + sufijo
## + adaptaciones + extra, así que ese separador literal
## se preserva devolviendo un segmento vacío tras el de la
## PEACEMAKER en _extra_objective_lines_early() y el
## segmento ESPEJOS en _extra_objective_lines(): el
## resultado es idéntico al original en los estados de la
## huella.

const FRAGMENTS := {"NodeB": "7D", "NodeD": "2B", "NodeF": "E6", "NodeH": "49", "NodeK": "C1"}
const PUZZLES := {"NodeB": "transaction_routing", "NodeD": "nonce", "NodeF": "transaction_routing", "NodeH": "nonce", "NodeK": "transaction_routing"}
const PUZZLE_SEEDS := {"NodeB": 17001, "NodeD": 17002, "NodeF": 17003, "NodeH": 17004, "NodeK": 17005}
const FINAL_CODE_SEED := 170170
const CAMPAIGN_BLOCK := 17
const NODE_TITLES := {
	"NodeB": "B - ESPEJO OESTE",
	"NodeD": "D - ESPEJO ESTE",
	"NodeF": "F - CAMARA DE REFLEJOS",
	"NodeH": "H - NUCLEO ESPEJO",
	"NodeK": "K - BOVEDA PRIMA",
}
const MIRROR_CONTROL_RANGE := 2.8

var _hunters: Array = []
var _hunter_boosted := false
var _mirror_sys: MirrorVaultSystem = null
var _mirror_controls: Array = []
var _mirror_open_announced := false
var _upgrade_announced := false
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
	_show_message("BLOQUE 017 THE MIRROR VAULT: el corazon de la vigilancia — los CONTROLES DE ESPEJO (oeste, este y salon) vuelven la capa digital contra los drones 15 s (enfriamiento 30 s); el Banco Central solo pierde a sus ojos, nunca se apaga. Con 3 nodos, el NUCLEO ESPEJO del salon mejora FRANKENSTEIN (cadena de 4 objetivos). Dominantes: Routing + Nonce combinados, 40 s por nodo. La PEACEMAKER esta en el suelo del pasillo oeste.", 9.0)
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
	_mirror_sys = MirrorVaultSystem.new()
	_mirror_controls = get_tree().get_nodes_in_group("mirror_controls")
	_pm = get_node_or_null("PeacemakerWeapon")
	if _pm and _pm.has_method("setup"):
		_pm.setup("peacemaker", 8)
	_pm_pickup = get_tree().get_first_node_in_group("peacemaker_pickup")


func _tick_level_systems(delta: float) -> void:
	_apply_mirror(delta)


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
## (mid): los controles de espejo (la anulación que vuelve
## la capa contra los drones, o el núcleo que mejora el
## arma).
func _try_level_interact_mid() -> bool:
	var mctl := _nearest_mirror_control()
	if mctl != null:
		_use_mirror_control(mctl)
		return true
	return false


## Prompts propios en su posición original de la cadena de
## prompts (tras la ventana saltable, antes de los
## escondites): primero la PEACEMAKER en el suelo y después
## el control de espejo más cercano, con su texto propio
## según sea el núcleo o un control de anulación.
func _extra_prompts_early() -> String:
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: PEACEMAKER (escopeta, ruido extremo)"
	var mctl := _nearest_mirror_control()
	if mctl != null:
		if String(mctl.get("control_kind")) == "core":
			return "[E] Instalar NUCLEO ESPEJO en FRANKENSTEIN (cadena de 4)"
		else:
			return "[E] Anulacion espejo: volver la capa contra los drones (15 s)"
	return ""


## Disparo de la PEACEMAKER con V (acción weapon_fire).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_peacemaker_fire()


## Al caer un nodo: se registra en el MirrorVaultSystem.
## Con 2 nodos los Hunters cazan más rápido; con 3, el
## NÚCLEO ESPEJO queda accesible; con los 5, la bóveda
## queda abierta para siempre. (El conteo ya incrementado
## por la base equivale al +1 del original.)
func _on_node_completed_level(node_id: String) -> void:
	if _mirror_sys:
		var n = _find_node(node_id)
		if n == null:
			return
		_mirror_sys.register_node_completed(node_id)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("Con 2 nodos los espejos se inquietan — los HUNTERS cazan mas rapido.", 5.0)
		if _mirror_sys.upgrade_available() and not _upgrade_announced:
			_upgrade_announced = true
			_emit_noise("mirror_core", n.global_position, 0.6)
			_show_message("NUCLEO ESPEJO ACCESIBLE: instala la mejora de FRANKENSTEIN en el control del salon (cadena de 4 objetivos).", 5.0)
		if _mirror_sys.mirror_open and not _mirror_open_announced:
			_mirror_open_announced = true
			_emit_noise("uplink_open", n.global_position, 0.8)
			_show_message("BOVEDA ABIERTA: los 5 nodos son tuyos y los espejos ya no miran para el Banco. Reconstruye el codigo en la puerta del ESTE.", 6.0)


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
	if _mirror_sys:
		return ["ESPEJOS: %s" % _mirror_sys.summary()]
	return []


func _extra_status() -> String:
	if _mirror_sys:
		if _mirror_sys.mirror_open:
			return "ESPEJOS: BOVEDA ABIERTA"
		elif _mirror_sys.is_override_active():
			return "ESPEJOS: ANULACION %ds" % int(ceil(_mirror_sys.override_time_left()))
		elif _mirror_sys.upgrade_available():
			return "ESPEJOS: NUCLEO LISTO"
		else:
			return "ESPEJOS: ENFRIAMIENTO %ds" % int(ceil(_mirror_sys.cooldown_left()))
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


## --- LOS ESPEJOS: anulación, núcleo y la PEACEMAKER ---

func _nearest_mirror_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := MIRROR_CONTROL_RANGE
	for c in _mirror_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


## Usar un control de espejo: la anulación vuelve la capa
## digital contra los drones 15 s (el nivel desactiva a
## todos los enemigos electrónicos durante la ventana; el
## Banco Central no es electrónico y solo pierde a sus
## ojos), o el NÚCLEO ESPEJO mejora FRANKENSTEIN.
func _use_mirror_control(ctl: Node3D) -> void:
	if _mirror_sys == null:
		return
	if String(ctl.get("control_kind")) == "core":
		if _mirror_sys.install_upgrade():
			if _frank:
				_frank.set("upgrade_level", MirrorVaultSystem.FRANKENSTEIN_UPGRADE_LEVEL)
			_emit_noise("mirror_core", ctl.global_position, 0.6)
			_show_message("NUCLEO ESPEJO INSTALADO: FRANKENSTEIN sube a nivel 2 — su cadena conecta hasta 4 objetivos.", 5.0)
		elif _mirror_sys.upgrade_installed:
			_show_message("NUCLEO ESPEJO YA INSTALADO: la cadena de FRANKENSTEIN ya conecta 4 objetivos.", 3.0)
		else:
			_emit_noise("mirror_denied", ctl.global_position, 0.5)
			_show_message("NUCLEO ESPEJO SELLADO: hacen falta %d nodos completados (tienes %d)." % [MirrorVaultSystem.UPGRADE_NODES, _mirror_sys.nodes_completed], 3.5)
		_update_objective()
		return
	if _mirror_sys.activate_override():
		_emit_noise("mirror_override", ctl.global_position, 0.8)
		for e in get_tree().get_nodes_in_group("electronic_enemies"):
			if e.has_method("disable_for"):
				e.disable_for(MirrorVaultSystem.OVERRIDE_SECONDS)
		_show_message("ANULACION ESPEJO: la capa digital se vuelve contra los drones durante 15 s. El Banco Central sigue despierto — solo perdio a sus ojos.", 5.0)
	elif _mirror_sys.mirror_open:
		_show_message("BOVEDA ABIERTA: los espejos ya no miran para el Banco; la anulacion ya no hace falta.", 3.0)
	elif _mirror_sys.is_override_active():
		_show_message("ANULACION YA ACTIVA (%.0f s): los drones siguen ciegos." % _mirror_sys.override_time_left(), 3.0)
	else:
		_emit_noise("mirror_denied", ctl.global_position, 0.5)
		_show_message("ESPEJOS EN ENFRIAMIENTO (%.0f s): la capa tarda en volver a confiar en sus espejos." % _mirror_sys.cooldown_left(), 3.0)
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


## Ciclo de los espejos: temporizadores del sistema puro
## (ventana de anulación y enfriamiento) y el arma
## encontrada siguiendo al jugador.
func _apply_mirror(delta: float) -> void:
	if _pm != null and _player != null:
		_pm.global_position = _player.global_position
	if _mirror_sys == null:
		return
	_mirror_sys.tick(delta)
