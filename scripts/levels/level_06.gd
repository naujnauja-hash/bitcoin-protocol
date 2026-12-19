extends BaseLevel
## THE PACKET HALL (Bloque 006) — datos y sistema propio del
## bloque. La lógica común vive en BaseLevel (Fase 1.5, Tarea 4
## Fase B); este script declara los datos del bloque (métodos
## virtuales, Condición 1) y su sistema propio: THE BROADCASTER
## (BroadcasterSystem; cuerpo en scripts/ai/broadcaster.gd) — no
## persigue por detrás: corta el camino (intercepción sobre la
## última posición conocida), redirige las compuertas y detecta
## por sensores de flujo. Cae cerrado en la esclusa del este;
## sin su caída la salida no se abre. Hunters como estándar.
##
## Posición de la interacción propia en la cadena de _try_interact
## (Condición 3): los controles de paquetes y las compuertas del
## salón van EN MITAD de la cadena (tras las estaciones del
## Arsenal, antes de las puertas de persecución), servidos por
## el gancho _try_level_interact_mid(), exactamente donde el
## original evaluaba _nearest_packet_control() y _gate_at_player().
## Las rutas de loop (puertas/ventanas de la cadena común) le
## llegan por el gancho _on_chase_route_used(), y el aturdimiento
## de su visor por EMP, por _on_emp_level().

const FRAGMENTS := {"NodeB": "9D", "NodeD": "3E", "NodeF": "7B", "NodeH": "A6"}
const PUZZLES := {"NodeB": "transaction_routing", "NodeD": "transaction_routing", "NodeF": "transaction_routing", "NodeH": "key_chain"}
const PUZZLE_SEEDS := {"NodeB": 6001, "NodeD": 6002, "NodeF": 6003, "NodeH": 6004}
const FINAL_CODE_SEED := 60606
const CAMPAIGN_BLOCK := 6
const NODE_TITLES := {
	"NodeB": "B - ENRUTADOR OESTE",
	"NodeD": "D - ENRUTADOR ESTE",
	"NodeF": "F - CONMUTADOR CENTRAL",
	"NodeH": "H - NUCLEO DE EMISION",
}
const PACKET_RANGE := 3.0
const GATE_RANGE := 3.2

var _hunters: Array = []
var _hunter_boosted := false
var _caster_sys: BroadcasterSystem = null
var _caster: Node3D = null
var _packet_controls: Array = []
var _gate_panels := {}
var _airlock_door_panel: MeshInstance3D = null
var _airlock_door_shape: CollisionShape3D = null
var _caster_tick_timer := 0.0
var _caster_locked := false
var _bank_was_chasing := false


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
	_show_message("BLOQUE 006 THE PACKET HALL: THE BROADCASTER no te persigue — te corta el camino. Rompe tu orden de hackeo, vendele senales falsas y, con el trafico inundado, cierralo en la esclusa del este.", 7.0)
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
	_caster_sys = BroadcasterSystem.new()
	_caster = get_node_or_null("Broadcaster")
	_packet_controls = get_tree().get_nodes_in_group("packet_controls")
	for gn in ["GateWest", "GateEast"]:
		var gp = get_node_or_null(gn)
		if gp:
			_gate_panels[gn] = gp
	_airlock_door_panel = get_node_or_null("AirlockDoorPanel")
	_airlock_door_shape = get_node_or_null("AirlockDoorBody/AirlockDoorShape")
	if _bank and _bank.has_signal("state_changed"):
		_bank.state_changed.connect(_on_bank_state_changed)
	_update_packet_visuals()


func _tick_level_systems(delta: float) -> void:
	_apply_broadcaster(delta)


## Interacción propia en su posición original de la cadena (mid):
## primero los controles de paquetes y después las compuertas.
func _try_level_interact_mid() -> bool:
	var pctl := _nearest_packet_control()
	if pctl != null:
		_use_packet_control(pctl)
		return true
	var gate_id := _gate_at_player()
	if gate_id != "":
		if _caster_sys and _caster_sys.toggle_gate(gate_id):
			_emit_noise("gate_redirect", _player.global_position, 0.6)
			_update_packet_visuals()
			_show_message("Compuerta %s %s." % [gate_id, "cerrada" if _caster_sys.is_gate_closed(gate_id) else "abierta"], 2.5)
		return true
	return false


## Prompt propio en su posición original de la cadena de prompts
## (tras la ventana saltable, antes de los escondites).
func _extra_prompts_early() -> String:
	var pctl := _nearest_packet_control()
	if pctl != null:
		return "[E] Usar: %s" % String(pctl.get("display_name"))
	if _gate_at_player() != "":
		return "[E] Redirigir esta compuerta"
	return ""


## Las rutas de loop que el jugador usa alimentan el sistema
## del Broadcaster (aprende la ruta repetida), como el original.
func _on_chase_route_used(route_id: String) -> void:
	if _caster_sys:
		_caster_sys.register_route_use(route_id)


## Visor sensorial (GDD §3K): un EMP cercano aturde al
## Broadcaster 4 s — punto ciego breve, nunca incapacitación.
func _on_emp_level(_pos: Vector3) -> void:
	if _caster_sys and _caster and _caster_sys.try_stun(_player.global_position, _caster.global_position):
		_emit_noise("visor_stun", _caster.global_position, 0.6)
		_show_message("EL EMP ATURDE EL VISOR DE THE BROADCASTER (4 s). Su punto ciego: aprovecha.", 3.5)


## Sin la caída del BROADCASTER la salida no se abre.
func _can_exit() -> bool:
	return _caster_sys == null or _caster_sys.defeated


## Al caer un nodo: sensores de flujo del salón (el conteo ya
## incrementado por la base equivale al +1 del original),
## alerta de Hunters con 2 nodos y tráfico inundado con 4.
func _on_node_completed_level(node_id: String) -> void:
	if _caster_sys:
		var n = _find_node(node_id)
		_caster_sys.register_hack(node_id)
		_caster_sys.set_nodes_completed(fragments_collected)
		if _caster_sys.pattern_traceable() and fragments_collected >= 2:
			_show_message("PATRON RASTREABLE: hackeas en orden canonico y THE BROADCASTER lo esta leyendo. Rompe el orden.", 4.5)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			if n:
				_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("RASTRO DE FLUJO: con 2 nodos el salon huele la intrusion — los HUNTERS cazan mas rapido.", 5.0)
		if _caster_sys.traffic_flooded and n:
			_emit_noise("uplink_open", n.global_position, 0.8)
			_show_message("TRAFICO INUNDADO: el salon se satura y las intercepciones de THE BROADCASTER empiezan a fallar. Atraelo a la esclusa del este con su senuelo y CIERRALA.", 6.0)


func _extra_objective_lines() -> Array:
	if _caster_sys:
		return ["BOSS: %s" % _caster_sys.summary()]
	return []


## El pulso de un Hunter completó su carga: el nivel saca al
## jugador del escondite por su propio flujo y el pulso hace ruido.
func _on_hunter_flush() -> void:
	if _current_spot == null or _player == null or not bool(_player.get("is_hiding")):
		return
	_emit_noise("hunter_flush", _player.global_position, 0.7)
	_exit_hiding()
	_show_message("EL HUNTER TE EXPULSO DEL ESCONDITE con su pulso. No te escondas a su alcance.", 3.5)


## --- THE BROADCASTER: intercepcion, compuertas, senuelos y esclusa -----

func _nearest_packet_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := PACKET_RANGE
	for c in _packet_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


## La compuerta oeste cierra el vano x=-12; la este, el x=+12.
func _gate_at_player() -> String:
	if _player == null or _caster_sys == null:
		return ""
	if absf(_player.global_position.x + 12.0) < 4.0 and absf(_player.global_position.z + 16.0) < 3.2:
		return "gate_west"
	if absf(_player.global_position.x - 12.0) < 4.0 and absf(_player.global_position.z + 16.0) < 3.2:
		return "gate_east"
	return ""


func _use_packet_control(ctl: Node3D) -> void:
	if _caster_sys == null:
		return
	match String(ctl.get("control_kind")):
		"lock":
			var bpos: Vector3 = _caster.global_position if _caster else Vector3.ZERO
			var pillar: String = _caster_sys.lock_airlock(bpos)
			if pillar != "":
				_caster_locked = true
				_emit_noise("airlock_lock", ctl.global_position, 0.9)
				if _caster and _caster.has_method("mark_defeated"):
					_caster.mark_defeated()
				if _campaign:
					_campaign.defeat_killer("broadcaster")
					_campaign.save_to(CAMPAIGN_SAVE_PATH)
				_update_packet_visuals()
				_show_message("THE BROADCASTER ENCERRADO EN LA ESCLUSA. WHO KNOWS WHO pierde el pilar: %s. Reconstruye el codigo en la puerta del este." % pillar.to_upper(), 7.0)
				if _code_ready and not _exit_open:
					_open_exit()
			elif not _caster_sys.traffic_flooded:
				_show_message("ESCLUSA INACTIVA: primero completa los 4 nodos para inundar el salon de trafico.", 4.0)
			else:
				_show_message("ESCLUSA: THE BROADCASTER no esta dentro. Planta la SENAL FALSA DE ESCLUSA para atraerlo.", 4.0)
		"gate":
			var gid := String(ctl.get("gate_id"))
			if _caster_sys.toggle_gate(gid):
				_emit_noise("gate_redirect", ctl.global_position, 0.6)
				_update_packet_visuals()
				_show_message("Compuerta %s %s: quien redirige la senal, redirige las rutas." % [gid, "cerrada" if _caster_sys.is_gate_closed(gid) else "abierta"], 3.0)
		_:
			var lure_pos: Vector3 = BroadcasterSystem.airlock_center() if String(ctl.get("control_id")) == "decoy_airlock" else ctl.global_position
			_caster_sys.place_false_signal(lure_pos)
			_emit_noise("false_signal", ctl.global_position, 0.7)
			_show_message("SENAL FALSA plantada: THE BROADCASTER correra a interceptar una ruta que no existe.", 4.0)
	_update_objective()


## Refleja compuertas (bajadas = cerradas) y la puerta de la
## esclusa (bajada y sellada cuando el jefe cae dentro).
func _update_packet_visuals() -> void:
	if _caster_sys == null:
		return
	var by_gate := {"GateWest": "gate_west", "GateEast": "gate_east"}
	for gn in by_gate:
		var gp = _gate_panels.get(gn)
		if gp:
			var closed: bool = _caster_sys.is_gate_closed(String(by_gate[gn]))
			gp.visible = closed
			var body = gp.get_node_or_null("GateBody/GateShape") as CollisionShape3D
			if body:
				body.disabled = not closed
	if _airlock_door_panel:
		_airlock_door_panel.position.y = 1.6 if _caster_sys.defeated else 5.6
	if _airlock_door_shape:
		_airlock_door_shape.disabled = not _caster_sys.defeated


## El Banco entra en persecucion: THE BROADCASTER corta el paso
## (intercepcion sobre la ultima posicion conocida, no la actual)
## y redirige las compuertas del lado del jugador.
func _on_bank_state_changed(new_state: int) -> void:
	if _caster_sys == null or _caster_sys.defeated:
		return
	if new_state == 3:  # CHASE
		_bank_was_chasing = true
		var last_known: Vector3 = _bank.get("last_known_position") if _bank else _player.global_position
		var point: String = _caster_sys.begin_intercept(last_known)
		if _caster_sys.redirect_gates(last_known):
			_emit_noise("gate_redirect", _caster.global_position if _caster else last_known, 0.6)
			_update_packet_visuals()
		if point == "degraded":
			_show_message("EL TRAFICO INUNDADO CIEGA A THE BROADCASTER: su intercepcion falla al centro del salon.", 4.0)
		else:
			_show_message("THE BROADCASTER CORTA EL CAMINO hacia %s y redirige las compuertas." % point.to_upper(), 4.0)
	elif _bank_was_chasing:
		_bank_was_chasing = false
		_caster_sys.end_intercept()


## Ciclo del jefe: aturdimiento del visor, velocidad segun el
## patron de flujo y movimiento del cuerpo hacia su objetivo
## (intercepcion o senal falsa; nunca la posicion actual).
func _apply_broadcaster(delta: float) -> void:
	if _caster_sys == null:
		return
	_caster_sys.tick(delta)
	# Las rutas de loop que el jugador usa (puertas/ventanas en
	# _try_interact) ya alimentan register_route_use del sistema.
	_caster_tick_timer += delta
	if _caster and _caster_tick_timer >= 0.5:
		_caster_tick_timer = 0.0
		_caster.set("speed_mult", _caster_sys.boss_speed_mult())
		_caster.set_stunned(_caster_sys.is_stunned())
		var tgt: Dictionary = _caster_sys.boss_target()
		if bool(tgt.get("has_target", false)):
			_caster.set_target(tgt["position"], String(tgt["source"]))
			if String(tgt["source"]) == "decoy" and _caster.global_position.distance_to(tgt["position"]) < 1.5:
				_caster_sys.clear_decoy()
		else:
			_caster.clear_target()
