extends BaseLevel
## THE SETTLEMENT VAULT (Bloque 010) — datos y sistema propio
## del bloque. La lógica común vive en BaseLevel (Fase 1.5,
## Tarea 4 Fase B); este script declara los datos del bloque
## (métodos virtuales, Condición 1) y su sistema propio: las
## bóvedas de liquidación (SettlementVaultSystem) sin killer —
## cada nodo está protegido por un dron GUARDIAN anclado a él:
## mientras el Guardian está en su puesto, su ESCUDO cubre el
## nodo y el nodo NO responde. El escudo cae por medios
## reales: EMP (temporal), arsenal o Flipper (permanente) o
## los SEÑUELOS DE BÓVEDA (controles vault_control.gd), que
## venden al Guardian una liquidación falsa y lo sacan de su
## puesto 20 s. El Threat Director corre en el nivel del
## Acto III (hasta 3 adaptaciones). Rompecabezas dominante:
## Private Key Fragment (key_chain) en B/D/H y hash en F.
## Densidad de drones: 2 Scout + 2 Hunter + 4 Guardianes.
## Sin killer: la salida solo exige el código.
##
## Posición de la interacción propia en la cadena de
## _try_interact (Condición 3): MID (tras las estaciones del
## Arsenal, antes de las puertas de persecución), servida por
## el gancho _try_level_interact_mid(), exactamente donde el
## original evaluaba los controles de la bóveda
## (_nearest_vault_control). Su prompt va en
## _extra_prompts_early() (tras la ventana, antes de los
## escondites), la misma posición que en el original. El veto
## del nodo cubierto por el escudo va por
## _can_hack/_on_hack_denied (el ruido guardian_shield lo
## emite el gancho de denegación).
##
## Objetivo: el original construía la línea como
## «…FRANKENSTEIN: %s - %s%s%s» (frank, sufijo, adaptaciones,
## bóveda), es decir, con un separador literal « - » ANTES
## del sufijo de código/salida y el segmento de bóveda tras
## las adaptaciones. La base compone frank + early + sufijo +
## adaptaciones + extra, así que ese separador literal se
## preserva devolviendo un segmento vacío en
## _extra_objective_lines_early() y el segmento BOVEDA en
## _extra_objective_lines(): el resultado es idéntico al
## original en los cuatro estados de la huella.

const FRAGMENTS := {"NodeB": "D1", "NodeD": "6A", "NodeF": "F2", "NodeH": "8E"}
const PUZZLES := {"NodeB": "key_chain", "NodeD": "key_chain", "NodeF": "hash", "NodeH": "key_chain"}
const PUZZLE_SEEDS := {"NodeB": 10001, "NodeD": 10002, "NodeF": 10003, "NodeH": 10004}
const FINAL_CODE_SEED := 100100
const CAMPAIGN_BLOCK := 10
const NODE_TITLES := {
	"NodeB": "B - BOVEDA OESTE",
	"NodeD": "D - BOVEDA ESTE",
	"NodeF": "F - CAMARA DE SELLOS",
	"NodeH": "H - NUCLEO DE LIQUIDACION",
}
const VAULT_CONTROL_RANGE := 2.8

var _hunters: Array = []
var _hunter_boosted := false
var _vault_sys: SettlementVaultSystem = null
var _guardians := {}  # node_id -> dron Guardian
var _guardian_down_announced := {}
var _vault_controls: Array = []
var _vault_tick_timer := 0.0
var _vault_open_announced := false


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
	_show_message("BLOQUE 010 THE SETTLEMENT VAULT: cada nodo tiene un dron GUARDIAN anclado — con el Guardian en su puesto, su ESCUDO tapa el nodo y no responde. Saca al Guardian de su puesto: EMP, arsenal, Flipper o un SENUELO DE BOVEDA (20 s). Dominante: Private Key Fragment.", 8.0)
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
	_vault_sys = SettlementVaultSystem.new()
	_vault_controls = get_tree().get_nodes_in_group("vault_controls")
	_guardians.clear()
	for gname in ["GuardianB", "GuardianD", "GuardianF", "GuardianH"]:
		var g = get_node_or_null(gname)
		if g:
			_guardians[String(g.get("guard_node_id"))] = g


func _tick_level_systems(delta: float) -> void:
	_apply_vault(delta)


## Interacción propia en su posición original de la cadena
## (mid): los controles de la bóveda (señuelos que sacan al
## Guardian de un nodo de su puesto durante 20 s).
func _try_level_interact_mid() -> bool:
	var vctl := _nearest_vault_control()
	if vctl != null:
		_use_vault_control(vctl)
		return true
	return false


## Prompt propio en su posición original de la cadena de
## prompts (tras la ventana saltable, antes de los
## escondites): el control de bóveda más cercano.
func _extra_prompts_early() -> String:
	var vctl := _nearest_vault_control()
	if vctl != null:
		return "[E] Usar: %s" % String(vctl.get("display_name"))
	return ""


## Escudo del Guardian: con su Guardian en su puesto, el
## nodo no responde al hackeo.
func _can_hack(node_id: String) -> String:
	if _vault_sys != null and not _vault_sys.can_hack(node_id):
		return "EL NODO %s NO RESPONDE: su GUARDIAN esta en su puesto y su escudo lo cubre. EMP, arsenal, Flipper o un senuelo de boveda lo sacan de ahi." % String(NODE_TITLES.get(node_id, node_id))
	return ""


func _on_hack_denied(n: Node3D) -> void:
	_emit_noise("guardian_shield", n.global_position, 0.5)


## Al caer un nodo: se registra en el SettlementVaultSystem
## — su Guardian ya no lo cubre (cayó o fue señuelado) y la
## bóveda cuenta hacia su intervención total. Con 2 nodos
## los Hunters cazan más rápido; al cuarto, la bóveda queda
## intervenida. (El conteo ya incrementado por la base
## equivale al +1 del original.)
func _on_node_completed_level(node_id: String) -> void:
	if _vault_sys:
		var n = _find_node(node_id)
		if n == null:
			return
		_vault_sys.register_node_completed(node_id)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("Con 2 nodos la boveda aprieta — los HUNTERS cazan mas rapido.", 5.0)
		if _vault_sys.vault_open and not _vault_open_announced:
			_vault_open_announced = true
			_emit_noise("uplink_open", n.global_position, 0.8)
			_show_message("BOVEDA INTERVENIDA: los 4 nodos son tuyos. Reconstruye el codigo en la puerta del ESTE.", 6.0)


## Segmento vacío que preserva el separador literal « - »
## que el original ponía entre FRANKENSTEIN y el sufijo de
## código/salida (ver la nota del encabezado).
func _extra_objective_lines_early() -> Array:
	return [""]


func _extra_objective_lines() -> Array:
	if _vault_sys:
		return ["BOVEDA: %s" % _vault_sys.summary()]
	return []


func _extra_status() -> String:
	if _vault_sys:
		return "ESCUDOS ACTIVOS: %d/4" % _vault_sys.shielded_count()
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


## --- LA BÓVEDA: Guardianes, escudos y señuelos ---

func _nearest_vault_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := VAULT_CONTROL_RANGE
	for c in _vault_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


func _guardian_for(node_id: String) -> Node3D:
	return _guardians.get(node_id, null)


## Usar un señuelo de bóveda: vende al Guardian del nodo
## objetivo una liquidación falsa y lo saca de su puesto
## 20 s — su nodo queda sin escudo mientras dura.
func _use_vault_control(ctl: Node3D) -> void:
	if _vault_sys == null:
		return
	var node_id := String(ctl.get("target_node"))
	if _vault_sys.start_lure(node_id):
		var g := _guardian_for(node_id)
		if g and g.has_method("lure_to"):
			g.lure_to(ctl.global_position)
		_emit_noise("guardian_lure", ctl.global_position, 0.7)
		_show_message("SENUELO DE BOVEDA: el Guardian de %s abandona su puesto 20 s — su nodo queda SIN ESCUDO." % node_id.trim_prefix("Node"), 4.0)
	else:
		_show_message("SENUELO SIN EFECTO: el Guardian de %s no esta en su puesto (caido, desactivado o ya senuelado)." % node_id.trim_prefix("Node"), 3.0)
	_update_objective()


## Ciclo de la bóveda: temporizadores de señuelo y
## sincronización del estado FÍSICO de cada Guardian
## (EMP/arsenal/Flipper) con el sistema puro. Cuando un
## Guardian cae de forma permanente se anuncia una vez y
## su nodo queda descubierto para siempre.
func _apply_vault(delta: float) -> void:
	if _vault_sys == null:
		return
	_vault_sys.tick(delta)
	for node_id in _guardians:
		var g: Node3D = _guardians[node_id]
		if g == null or not g.has_method("guard_state"):
			continue
		var before := _vault_sys.guardian_state(node_id)
		_vault_sys.set_guardian_base(node_id, String(g.guard_state()))
		var now := _vault_sys.guardian_state(node_id)
		if now == "lured" and g.has_method("lure_to"):
			# Mantenerlo en el señuelo: su instinto de
			# investigación decae al llegar al punto falso.
			var ctl_pos := Vector3.ZERO
			for c in _vault_controls:
				if String(c.get("target_node")) == node_id:
					ctl_pos = c.global_position
			if ctl_pos != Vector3.ZERO:
				g.lure_to(ctl_pos)
		if now == "down" and before != "down" and not _guardian_down_announced.has(node_id):
			_guardian_down_announced[node_id] = true
			_emit_noise("guardian_down", g.global_position, 0.6)
			_show_message("GUARDIAN DE %s FUERA DE COMBATE: su nodo queda sin escudo para siempre." % node_id.trim_prefix("Node"), 4.0)
