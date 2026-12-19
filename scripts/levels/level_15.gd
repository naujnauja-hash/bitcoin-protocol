extends BaseLevel
## THE LEDGER (Bloque 015) — datos y sistema propio del
## bloque. La lógica común vive en BaseLevel (Fase 1.5,
## Tarea 4 Fase B); este script declara los datos del bloque
## (métodos virtuales, Condición 1) y su sistema propio: el
## gran libro (HarvestLordSystem) con el quinto killer, THE
## HARVEST LORD (GDD §3K), la casa de los alimentos y las
## medicinas de THE FAMILY — cada nodo, escondite y
## explosion escribe una entrada con la posicion DEL EVENTO
## que el Lord lee con 6 s de RETARDO y que envejece a los
## 50 s; los HABITOS (escondites, EMP, loops) alimentan su
## patron y con 3 repeticiones despliega UNA contramedida.
## Las estaciones de ENTRADA FALSA le venden un pasado
## inventado; las terminales BORRAN entradas. Guardianes EN
## PAREJA sobre los nodos clave: 3 Scout + 2 Hunter + 4
## Guardian. La caida: QUEMAR el LIBRO MAESTRO dentro del
## archivo del este y SELLAR el archivo con el dentro, con
## los 5 nodos completados; sin su caida la salida no se
## abre. Y en este bloque sigue la PEACEMAKER del 011, en
## el suelo del pasillo oeste. Rompecabezas dominantes:
## key_chain en F/K, hash en B/H y block_sequence en D.
## Threat Director en el nivel del Acto IV.
##
## Posiciones de la interacción propia en la cadena de
## _try_interact (Condición 3): la recogida de la
## PEACEMAKER (comprobación en línea sobre _pm_pickup, sin
## función _nearest_*, como el original) va ENTRE los
## pickups del Arsenal y las estaciones, servida por el
## gancho genérico _try_level_interact_after_pickups(); los
## controles del gran libro (_nearest_ledger_control:
## entradas falsas, terminales de borrado, quemar el libro
## y sellar el archivo) van en MID (tras las estaciones,
## antes de las puertas de persecución), por
## _try_level_interact_mid(). El registro del escondite
## usado en el libro va por el gancho genérico nuevo
## _on_exit_hiding_level() (en el original vivía dentro de
## _exit_hiding, tras el registro del Director); los
## hábitos de loop (puertas/ventanas de la cadena común) le
## llegan por _on_chase_route_used() — el nivel recupera la
## posición de la ruta por su id — y el hábito de EMP por
## _on_emp_level(). El disparo con V va por
## _handle_level_input() (en el original la acción
## weapon_fire se evaluaba antes que la carga de la
## FRANKENSTEIN; son acciones distintas y no se solapan).
##
## Prompts: en el original el prompt del control del libro
## iba ANTES que los de puerta/ventana y el de la
## PEACEMAKER DESPUÉS de la ventana, ambos antes de los
## escondites. En la escena ningún control del libro queda
## dentro del alcance combinado de una puerta o ventana
## (ni la PEACEMAKER de un control del libro), así que
## servir ambos desde _extra_prompts_early() (tras la
## ventana, antes de los escondites) — control primero y
## PEACEMAKER después, su orden relativo original —
## preserva todos los casos alcanzables.
##
## La salida no se abre con el Lord libre (_can_exit),
## pero el original SÍ abría el panel del código final con
## el Lord libre y sellaba solo la salida dejando el
## código resuelto (_code_solved): eso se preserva con los
## ganchos genéricos _can_open_final() (devuelve true) y
## _on_exit_blocked_level() (registra el código resuelto),
## como en el 009/012.
##
## Objetivo: el original construía la línea como
## «…FRANKENSTEIN: %s - PEACEMAKER… - %s%s%s» (frank,
## peacemaker, sufijo, adaptaciones, libro), es decir,
## con un separador literal « - » ANTES del sufijo de
## código/salida. La base compone frank + early + sufijo
## + adaptaciones + extra, así que ese separador literal
## se preserva devolviendo un segmento vacío tras el de la
## PEACEMAKER en _extra_objective_lines_early() y el
## segmento LIBRO en _extra_objective_lines(): el
## resultado es idéntico al original en los estados de la
## huella. (El estado «código resuelto con el Lord libre»
## no lo captura la huella; como en el 009/012, se anota
## con el segmento SALIDA SELLADA POR EL LORD tras LIBRO.)
##
## Bienvenida: el original mostraba por error de copiado
## el texto del Bloque 014 («BLOQUE 014 THE CORE…») en vez
## de uno propio del 015; se preserva literal, como quedó
## en el código original (su corrección sería un cambio de
## contenido, no de migración).

const FRAGMENTS := {"NodeB": "B2", "NodeD": "6F", "NodeF": "A9", "NodeH": "3D", "NodeK": "C8"}
const PUZZLES := {"NodeB": "hash", "NodeD": "block_sequence", "NodeF": "key_chain", "NodeH": "hash", "NodeK": "key_chain"}
const PUZZLE_SEEDS := {"NodeB": 15001, "NodeD": 15002, "NodeF": 15003, "NodeH": 15004, "NodeK": 15005}
const FINAL_CODE_SEED := 150150
const CAMPAIGN_BLOCK := 15
const NODE_TITLES := {
	"NodeB": "B - ARCHIVO OESTE",
	"NodeD": "D - ARCHIVO ESTE · SALA SELLABLE",
	"NodeF": "F - SALA DE RACIONES",
	"NodeH": "H - SALA DE REMEDIOS",
	"NodeK": "K - INDICE MAESTRO",
}
const LEDGER_CONTROL_RANGE := 2.8

var _hunters: Array = []
var _hunter_boosted := false
var _harvest_sys: HarvestLordSystem = null
var _guardians: Array = []
var _lord: Node3D = null
var _lord_defeated := false
var _code_solved := false
var _ledger_controls: Array = []
var _counter_announced := ""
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
	_show_message("BLOQUE 014 THE CORE: el nucleo de la instalacion — abre el ACTO IV. Cada nodo exige DOS ETAPAS de rompecabezas; la etapa 1 dispara una SOBRECARGA de 12 s en ese nodo (el Banco investiga el evento). Todos los tipos de dron a la vez: Scout, Hunter y Guardian. La PEACEMAKER esta en el suelo del pasillo oeste. Dominante: combinado, codigo final de 5 fragmentos.", 9.0)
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
	_harvest_sys = HarvestLordSystem.new()
	_lord = get_node_or_null("HarvestLord")
	_ledger_controls = get_tree().get_nodes_in_group("ledger_controls")
	_guardians.clear()
	for gn in ["GuardianF1", "GuardianF2", "GuardianH1", "GuardianH2"]:
		var g = get_node_or_null(gn)
		if g:
			_guardians.append(g)
	_pm = get_node_or_null("PeacemakerWeapon")
	if _pm and _pm.has_method("setup"):
		_pm.setup("peacemaker", 8)
	_pm_pickup = get_tree().get_first_node_in_group("peacemaker_pickup")


func _tick_level_systems(delta: float) -> void:
	_apply_ledger(delta)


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
## (mid): los controles del gran libro (entradas falsas,
## terminales de borrado, el libro maestro y el sellado).
func _try_level_interact_mid() -> bool:
	var lctl := _nearest_ledger_control()
	if lctl != null:
		_use_ledger_control(lctl)
		return true
	return false


## Prompts propios: primero el control del libro más
## cercano y después la PEACEMAKER en el suelo (su orden
## relativo original; ver la nota del encabezado).
func _extra_prompts_early() -> String:
	var lctl := _nearest_ledger_control()
	if lctl != null:
		return "[E] Usar: %s" % String(lctl.get("display_name"))
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: PEACEMAKER (escopeta, ruido extremo)"
	return ""


## Disparo de la PEACEMAKER con V (acción weapon_fire).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_peacemaker_fire()


## El gran libro: cada escondite usado escribe una entrada
## y alimenta el habito que el Lord contrarresta (en el
## original vivía dentro de _exit_hiding).
func _on_exit_hiding_level(spot: Node3D) -> void:
	if _harvest_sys:
		_harvest_sys.register_habit("hiding", spot.global_position)
		_harvest_sys.register_entry("hiding", spot.global_position)


## Las rutas de loop que el jugador usa (puertas y ventanas
## de la cadena común) alimentan el habito de loop del
## libro, con la posicion de la ruta, como el original.
func _on_chase_route_used(route_id: String) -> void:
	if _harvest_sys == null:
		return
	for d in _chase_doors:
		if String(d.get("door_id")) == route_id:
			_harvest_sys.register_habit("loop", d.global_position)
			return
	for w in _vault_windows:
		if String(w.get("window_id")) == route_id:
			_harvest_sys.register_habit("loop", w.global_position)
			return


## El EMP tambien alimenta el habito que el Lord
## contrarresta (su escolta protegida), como el original.
func _on_emp_level(pos: Vector3) -> void:
	if _harvest_sys:
		_harvest_sys.register_habit("emp", pos)


## Sin la caida del HARVEST LORD la salida no se abre.
func _can_exit() -> bool:
	return _harvest_sys == null or _harvest_sys.defeated


## El original abría el panel del código final con el
## Lord libre: solo la salida quedaba sellada (ver
## _can_exit).
func _can_open_final() -> bool:
	return true


## El código quedó reconstruido pero el Lord sigue libre:
## el código queda resuelto (_code_solved) y la salida
## sellada; al sellarlo en el archivo, el control de
## sellado abre la salida llamando a _open_exit() de nuevo.
func _on_exit_blocked_level() -> void:
	_code_solved = true
	_show_message("CODIGO RECONSTRUIDO (B2-6F-A9-3D-C8) — pero la salida sigue sellada: THE HARVEST LORD manda en el archivo. Quema el LIBRO MAESTRO (archivo del ESTE) y SELLALO dentro.", 6.0)
	_update_objective()


## Al caer un nodo: el nodo completado escribe su entrada
## en el gran libro (la posicion DEL NODO) y con 2 nodos
## los Hunters cazan mas rapido (Acto IV). (El conteo ya
## incrementado por la base equivale al +1 del original.)
func _on_node_completed_level(node_id: String) -> void:
	if _harvest_sys:
		var n = _find_node(node_id)
		if n == null:
			return
		_harvest_sys.register_node_completed(node_id, n.global_position)
		_emit_noise("ledger_entry", n.global_position, 0.5)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("Con 2 nodos el libro aprieta — los HUNTERS cazan mas rapido.", 5.0)


## La explosión de un nodo escribe su entrada en el libro
## (la posicion DEL NODO).
func _on_node_exploded_level(node_id: String) -> void:
	if _harvest_sys:
		var n = _find_node(node_id)
		if n:
			_harvest_sys.register_entry("explosion", n.global_position)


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
	if _harvest_sys:
		var lines: Array = ["LIBRO: %s" % _harvest_sys.summary()]
		if not _lord_defeated and _code_solved:
			lines.append("SALIDA SELLADA POR EL LORD")
		return lines
	return []


func _extra_status() -> String:
	if _harvest_sys:
		if _lord_defeated:
			return "HARVEST LORD: SELLADO EN EL ARCHIVO"
		elif _harvest_sys.master_book_burned:
			return "LIBRO: MAESTRO QUEMADO · NODOS %d/5" % _harvest_sys.nodes_completed
		else:
			return "LIBRO: %d entradas (%d legibles)" % [
				_harvest_sys.entries_written, _harvest_sys.readable_entries().size()]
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


## --- EL GRAN LIBRO: el Lord, sus entradas y su caida ------

func _nearest_ledger_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := LEDGER_CONTROL_RANGE
	for c in _ledger_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


## Objetivo del Lord: solo entradas LEGIBLES del libro (con
## retardo) o su contramedida de patron; sin objetivo vuelve
## a la terminal del libro a leer, quieto y vulnerable.
## Nunca la posicion actual del jugador.
func _apply_lord_target() -> void:
	if _lord == null or _harvest_sys == null:
		return
	_lord.set("speed_mult", _harvest_sys.lord_speed_mult())
	var t: Dictionary = _harvest_sys.lord_target()
	if bool(t["has_target"]):
		_lord.set("reading", false)
		_lord.set_target(t["position"], String(t["source"]))
	elif _harvest_sys.should_read():
		_lord.set_target(HarvestLordSystem.BOOK_POSITION, "book")
		if _lord.global_position.distance_to(HarvestLordSystem.BOOK_POSITION) < 1.6:
			if not bool(_lord.get("reading")):
				_emit_noise("lord_read", _lord.global_position, 0.35)
			_lord.set("reading", true)
	else:
		_lord.set("reading", false)
		_lord.clear_target()


## Usar un control del libro: entrada falsa (senuelo),
## terminal de borrado, quemar el libro maestro (su
## conocimiento se borra y el Lord viene al archivo) o el
## sellado del archivo (su caida, con los 5 nodos).
func _use_ledger_control(ctl: Node3D) -> void:
	if _harvest_sys == null:
		return
	match String(ctl.get("control_kind")):
		"archive_seal":
			if _lord == null:
				return
			var pillar: String = _harvest_sys.seal(_lord.global_position)
			if pillar != "":
				_lord_defeated = true
				_lord.mark_defeated()
				_emit_noise("archive_seal", ctl.global_position, 0.95)
				if _campaign:
					_campaign.defeat_killer("harvest_lord")
					_campaign.save_to(CAMPAIGN_SAVE_PATH)
				_show_message("THE HARVEST LORD SELLADO EN EL ARCHIVO CON SU LIBRO ARDIENDO: WHO KNOWS WHO pierde el pilar de la COSECHA. Y su gran premio: la memoria del Threat Director ENTRE niveles queda destruida — desde el Bloque 016 el Director empieza cada nivel sabiendo mucho menos de ti. Las raciones y medicinas fuera de registro ya no se vigilan.", 7.0)
				if _code_solved and not _exit_open:
					_open_exit()
			elif not _harvest_sys.board_armed:
				_show_message("EL SELLADO NO RESPONDE: faltan nodos (%d/5). El archivo solo se sella con el libro completo.", 3.5)
			elif not _harvest_sys.master_book_burned:
				_show_message("EL SELLADO NO RESPONDE: el LIBRO MAESTRO sigue intacto dentro del archivo. Quemalo primero — su registro debe arder con el.", 3.5)
			else:
				_show_message("EL LORD NO ESTA EN EL ARCHIVO: quema el libro maestro para atraerlo o espera a que una entrada legible lo traiga al este, y vuelve a sellar.", 3.5)
		"burn_book":
			if _harvest_sys.burn_master_book(ctl.global_position):
				_emit_noise("book_burn", ctl.global_position, 0.9)
				_apply_lord_target()
				_show_message("LIBRO MAESTRO QUEMADO: todo el conocimiento del Lord — entradas y patrones — se borro al instante. Y el fuego ya escribio la unica entrada que lee sin retardo: viene al ARCHIVO. Sal y SELLA desde el control de fuera.", 6.0)
			else:
				_show_message("EL LIBRO MAESTRO YA ARDIO: no queda conocimiento que borrar.", 3.0)
		"erase":
			var erased: int = _harvest_sys.erase_entries()
			if erased > 0:
				_emit_noise("ledger_entry", ctl.global_position, 0.4)
				_show_message("ENTRADAS BORRADAS (%d): el libro ya no sabe donde estuviste. Sus PATRONES, no: eso solo cae con el libro maestro.", 4.0)
			else:
				_show_message("SIN ENTRADAS QUE BORRAR: el libro esta en blanco por ahora.", 3.0)
		_:
			_harvest_sys.register_entry("decoy", ctl.global_position, true)
			_emit_noise("false_entry", ctl.global_position, 0.6)
			_show_message("ENTRADA FALSA ESCRITA: el libro le vende al Lord un pasado inventado en esta posicion — la prioriza sobre las reales cuando sea legible (6 s).", 4.0)
	_update_objective()


## Ciclo del libro: temporizadores del sistema puro, el arma
## encontrada siguiendo al jugador, el objetivo del Lord y
## el anuncio de su contramedida cuando cambia.
func _apply_ledger(delta: float) -> void:
	if _pm != null and _player != null:
		_pm.global_position = _player.global_position
	if _harvest_sys == null:
		return
	_harvest_sys.tick(delta)
	_apply_lord_target()
	var c := _harvest_sys.countermeasure()
	if c != _counter_announced:
		_counter_announced = c
		if c != "":
			_emit_noise("ledger_entry", _player.global_position, 0.5)
			var what: String = String({"hiding": "pre-inspeccionara tu escondite favorito",
				"emp": "su escolta viene protegida (se mueve x1.25)",
				"loop": "se pre-posiciona en tu punto de loop repetido"}.get(c, c))
			_show_message("EL LIBRO APRENDIO TU PATRON (%s): THE HARVEST LORD despliega su contramedida — %s. Juega contra tu estilo y se le borra." % [c, what], 5.0)


## --- LA PEACEMAKER ---

## Recoger la PEACEMAKER: el arma pasa al jugador con su
## municion de reserva; desde ese momento V dispara (ruido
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
