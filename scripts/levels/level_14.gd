extends BaseLevel
## THE CORE (Bloque 014) — datos y sistema propio del
## bloque. La lógica común vive en BaseLevel (Fase 1.5,
## Tarea 4 Fase B); este script declara los datos del bloque
## (métodos virtuales, Condición 1) y su sistema propio: el
## núcleo de la instalación (CoreSystem,
## scripts/levels/core_system.gd) — NODOS DE DOS ETAPAS:
## cada uno de los 5 nodos (B, D, F, H y el NÚCLEO PRIMO K)
## exige resolver dos rompecabezas en secuencia; la etapa 1
## vuelve el nodo a IDLE con su progreso a la mitad y
## dispara una SOBRECARGA DEL NÚCLEO de 12 s (ruido
## core_surge en la posición del nodo: el Banco Central
## investiga el EVENTO, nunca al jugador). TODOS LOS TIPOS
## DE DRON A LA VEZ: 3 Scout + 2 Hunter + 2 Guardian
## anclados a NodeF y NodeH (sin escudo de bóveda: ese era
## el sistema del 010). Y en este bloque sigue la
## PEACEMAKER del 011, en el suelo del pasillo oeste.
## Rompecabezas combinado: etapa 1 hash / block_sequence /
## transaction_routing / nonce / key_chain y etapa 2 con el
## tipo cruzado de cada nodo. Código final de 5 fragmentos.
## Threat Director en el nivel del Acto IV. Sin killer: la
## salida solo exige el código.
##
## La variante de dos etapas va como PARÁMETRO DE ETAPA en
## PuzzlePanel (orden de Sr. Stone para este bloque, no
## como copia del panel): el nivel declara los diccionarios
## de la etapa 2 (_get_puzzles_stage2/_get_puzzle_seeds_stage2)
## y reporta la etapa vigente de cada nodo por el gancho
## genérico _puzzle_stage(); PuzzlePanel.make_puzzle elige
## el diccionario con ese parámetro. La resolución de la
## etapa 1 se consume por el gancho genérico
## _on_puzzle_stage_solved() (registra la etapa en el
## CoreSystem y deja el nodo sin completar); la de la etapa
## 2 devuelve false y la base completa el nodo como siempre.
## El ruido core_stage al empezar a hackear durante la
## sobrecarga va por el gancho genérico
## _on_hack_started_level() (en el original se emitía justo
## antes de start_hacking; aquí justo después — el evento
## es el mismo y ningún sistema lo consume entre ambos
## puntos).
##
## Posición de la interacción propia en la cadena de
## _try_interact (Condición 3): la recogida de la
## PEACEMAKER (comprobación en línea sobre _pm_pickup, como
## el original) va ENTRE los pickups del Arsenal y las
## estaciones, servida por el gancho genérico
## _try_level_interact_after_pickups(). El 014 no tiene
## control propio en mid. El prompt de la PEACEMAKER va en
## _extra_prompts_early() en su posición original exacta
## (tras la ventana saltable, antes de los escondites) y el
## prompt de nodo con su etapa («ETAPA 1»/«ETAPA 2») va por
## _node_denied_prompt(), que la base consulta para cada
## nodo cercano en la cadena de prompts.
##
## Objetivo: el original construía la línea como
## «…FRANKENSTEIN: %s - PEACEMAKER… - %s%s%s» (frank,
## peacemaker, sufijo, adaptaciones, núcleo), es decir,
## con un separador literal « - » ANTES del sufijo de
## código/salida. La base compone frank + early + sufijo
## + adaptaciones + extra, así que ese separador literal
## se preserva devolviendo un segmento vacío tras el de la
## PEACEMAKER en _extra_objective_lines_early() y el
## segmento NUCLEO en _extra_objective_lines(): el
## resultado es idéntico al original en los estados de la
## huella.

const FRAGMENTS := {"NodeB": "9E", "NodeD": "1A", "NodeF": "C3", "NodeH": "77", "NodeK": "5D"}
const PUZZLES := {"NodeB": "hash", "NodeD": "block_sequence", "NodeF": "transaction_routing", "NodeH": "nonce", "NodeK": "key_chain"}
const PUZZLES_STAGE2 := {"NodeB": "nonce", "NodeD": "hash", "NodeF": "key_chain", "NodeH": "transaction_routing", "NodeK": "block_sequence"}
const PUZZLE_SEEDS := {"NodeB": 14001, "NodeD": 14002, "NodeF": 14003, "NodeH": 14004, "NodeK": 14005}
const PUZZLE_SEEDS_STAGE2 := {"NodeB": 14101, "NodeD": 14102, "NodeF": 14103, "NodeH": 14104, "NodeK": 14105}
const FINAL_CODE_SEED := 140140
const CAMPAIGN_BLOCK := 14
const NODE_TITLES := {
	"NodeB": "B - ANILLO OESTE",
	"NodeD": "D - ANILLO ESTE",
	"NodeF": "F - REACTOR DE DATOS",
	"NodeH": "H - NUCLEO DE ENLACE",
	"NodeK": "K - NUCLEO PRIMO",
}

var _hunters: Array = []
var _hunter_boosted := false
var _core_sys: CoreSystem = null
var _guardians: Array = []
var _pm: Node = null
var _has_pm := false
var _pm_pickup: Node3D = null


func _get_fragments() -> Dictionary:
	return FRAGMENTS


func _get_puzzles() -> Dictionary:
	return PUZZLES


func _get_puzzle_seeds() -> Dictionary:
	return PUZZLE_SEEDS


func _get_puzzles_stage2() -> Dictionary:
	return PUZZLES_STAGE2


func _get_puzzle_seeds_stage2() -> Dictionary:
	return PUZZLE_SEEDS_STAGE2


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
	_core_sys = CoreSystem.new()
	_guardians.clear()
	for gn in ["GuardianF", "GuardianH"]:
		var g = get_node_or_null(gn)
		if g:
			_guardians.append(g)
	_pm = get_node_or_null("PeacemakerWeapon")
	if _pm and _pm.has_method("setup"):
		_pm.setup("peacemaker", 8)
	_pm_pickup = get_tree().get_first_node_in_group("peacemaker_pickup")


func _tick_level_systems(delta: float) -> void:
	_apply_core(delta)


## Etapa vigente de cada nodo según el CoreSystem: es el
## parámetro de etapa con el que PuzzlePanel crea el puzzle
## (0 = etapa 1, 1 = etapa 2).
func _puzzle_stage(node_id: String) -> int:
	if _core_sys:
		return _core_sys.stage_of(node_id)
	return 0


## Al empezar a hackear un nodo con la sobrecarga activa,
## el hackeo hace mas ruido (perfil core_stage en la
## posición del nodo), como en el original.
func _on_hack_started_level(node: Node3D) -> void:
	if _core_sys and _core_sys.surge_active():
		_emit_noise("core_stage", node.global_position, 0.55)


## Resolución de un puzzle: si el nodo aún no está completo
## en el CoreSystem, se registra la etapa; la etapa 1 se
## consume aquí (el nodo vuelve a IDLE al 50% y suena la
## sobrecarga) y la etapa 2 devuelve false para que la base
## complete el nodo como siempre.
func _on_puzzle_stage_solved(node: Node3D) -> bool:
	if _core_sys == null or _core_sys.is_complete(String(node.name)):
		return false
	var stage_result: Dictionary = _core_sys.register_stage(String(node.name))
	if bool(stage_result["complete"]):
		return false
	node.set_progress(0.5)
	node.cancel_hacking()
	_active_node = null
	_close_puzzle()
	_hud.set_hack("")
	_emit_noise("core_stage", node.global_position, 0.55)
	_show_message("ETAPA 1 de %s ABIERTA: la carcasa cedio. Vuelve a hackearlo para la ETAPA 2 — y la sobrecarga ya sono en este nodo." % _node_title(node), 5.0)
	_update_objective()
	return true


## Interacción propia entre los pickups y las estaciones
## (su posición original): recoger la PEACEMAKER del suelo
## (comprobación en línea, como el original).
func _try_level_interact_after_pickups() -> bool:
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			_collect_peacemaker()
			return true
	return false


## Prompt de la PEACEMAKER en su posición original (tras la
## ventana saltable, antes de los escondites).
func _extra_prompts_early() -> String:
	if _pm_pickup != null and not bool(_pm_pickup.get("collected")):
		if _player.global_position.distance_to(_pm_pickup.global_position) <= PICKUP_RANGE:
			return "[E] Recoger: PEACEMAKER (escopeta, ruido extremo)"
	return ""


## Prompt de hackeo con la etapa del nodo, como el original
## («ETAPA 1» si no ha cerrado ninguna, «ETAPA 2» si cerró
## la primera).
func _node_denied_prompt(node: Node3D) -> String:
	var stage := 0
	if _core_sys:
		stage = _core_sys.stage_of(String(node.name))
	return "[E] Hackear nodo %s - ETAPA %d" % [_node_title(node), 2 if stage == 1 else 1]


## Disparo de la PEACEMAKER con V (acción weapon_fire).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_peacemaker_fire()


## Al caer un nodo: con 2 nodos completos los Hunters cazan
## mas rapido (presión del Acto IV). (El conteo ya
## incrementado por la base equivale al +1 del original.)
func _on_node_completed_level(_node_id: String) -> void:
	if _core_sys and fragments_collected >= 2 and not _hunter_boosted:
		_hunter_boosted = true
		var n = _find_node(_node_id)
		for h in _hunters:
			h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
			h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
		if n:
			_emit_noise("hunter_active", n.global_position, 0.85)
		_show_message("Con 2 nodos el nucleo aprieta — los HUNTERS cazan mas rapido.", 5.0)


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
	if _core_sys:
		return ["NUCLEO: %s" % _core_sys.summary()]
	return []


func _extra_status() -> String:
	if _core_sys:
		if _core_sys.all_complete():
			return "NUCLEO: ABIERTO"
		elif _core_sys.surge_active():
			return "NUCLEO: SOBRECARGA %ds" % int(ceil(_core_sys.surge_left()))
		else:
			return "NUCLEO: etapas %d/10" % _core_sys.stages_completed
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


## --- EL NUCLEO: dos etapas, sobrecarga y la PEACEMAKER ---

func _node_by_id(node_id: String) -> Node3D:
	for n in _nodes:
		if String(n.name) == node_id:
			return n
	return null


## Ciclo del núcleo: temporizador de la sobrecarga del
## sistema puro y su evento (al dispararse, el ruido
## core_surge suena en la posición del nodo de la etapa 1 y
## el Banco Central investiga el EVENTO, nunca al jugador);
## el arma encontrada sigue al jugador.
func _apply_core(delta: float) -> void:
	if _pm != null and _player != null:
		_pm.global_position = _player.global_position
	if _core_sys == null:
		return
	_core_sys.tick(delta)
	var surge := _core_sys.consume_surge_event()
	if surge != "":
		var sn := _node_by_id(surge)
		if sn != null:
			_emit_noise("core_surge", sn.global_position, 0.9)
			_show_message("SOBRECARGA DEL NUCLEO en %s (12 s): el Banco Central investiga el evento. Hackear ahora hace mas ruido." % surge.trim_prefix("Node"), 3.0)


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
