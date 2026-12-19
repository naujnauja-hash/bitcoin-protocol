extends BaseLevel
## THE WIRETAP (Bloque 007) — datos y sistema propio del
## bloque. La lógica común vive en BaseLevel (Fase 1.5, Tarea 4
## Fase B); este script declara los datos del bloque (métodos
## virtuales, Condición 1) y su sistema propio: la capa digital
## del Banco (WiretapSystem) — 4 cámaras con barrido que solo
## reportan lo que ven, sensores de suelo que se disparan al
## correr y estaciones de señal falsa que ciegan una cámara
## 20 s y desvían la investigación a una posición inventada.
## Sin killer: escapar solo exige reconstruir el código final.
## Hunters como estándar del Acto II.
##
## Posición de la interacción propia en la cadena de _try_interact
## (Condición 3): las estaciones de señal falsa van EN MITAD de
## la cadena (tras las estaciones del Arsenal, antes de las
## puertas de persecución), servidas por el gancho
## _try_level_interact_mid(), exactamente donde el original
## evaluaba _nearest_wiretap_control(). Su prompt va en
## _extra_prompts_early() (tras la ventana, antes de escondites),
## como en el original. El apagado de cámaras por EMP llega por
## _on_emp_level().

const FRAGMENTS := {"NodeB": "5C", "NodeD": "91", "NodeF": "E3", "NodeH": "48"}
const PUZZLES := {"NodeB": "block_sequence", "NodeD": "block_sequence", "NodeF": "hash", "NodeH": "key_chain"}
const PUZZLE_SEEDS := {"NodeB": 7001, "NodeD": 7002, "NodeF": 7003, "NodeH": 7004}
const FINAL_CODE_SEED := 70707
const CAMPAIGN_BLOCK := 7
const NODE_TITLES := {
	"NodeB": "B - ESCUCHA OESTE",
	"NodeD": "D - ESCUCHA ESTE",
	"NodeF": "F - CONMUTADOR DE VIGILANCIA",
	"NodeH": "H - NUCLEO DE ESCUCHA",
}
const WIRETAP_RANGE := 3.0

var _hunters: Array = []
var _hunter_boosted := false
var _wire_sys: WiretapSystem = null
var _wire_controls: Array = []
var _camera_eyes := {}
var _wire_tick_timer := 0.0
var _camera_report_cooldown := 0.0
var _feed_loop_announced := false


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
	_show_message("BLOQUE 007 THE WIRETAP: las camaras del Banco lo ven todo — pero puedes alimentarlas con senales falsas. Resuelve la secuencia de bloques bajo su mirada, ciegalas y escapa.", 7.0)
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
	_wire_sys = WiretapSystem.new()
	_wire_controls = get_tree().get_nodes_in_group("wiretap_controls")
	for cam_id in WiretapSystem.CAMERAS:
		var cam_node = get_node_or_null(String(WiretapSystem.CAMERAS[cam_id]["node"]))
		if cam_node:
			var eye = cam_node.get_node_or_null("Eye")
			if eye:
				_camera_eyes[cam_id] = eye
	_update_camera_visuals()


func _tick_level_systems(delta: float) -> void:
	_apply_wiretap(delta)


## Interacción propia en su posición original de la cadena (mid):
## las estaciones de señal falsa del centro de escucha.
func _try_level_interact_mid() -> bool:
	var wctl := _nearest_wiretap_control()
	if wctl != null:
		_use_wiretap_control(wctl)
		return true
	return false


## Prompt propio en su posición original de la cadena de prompts
## (tras la ventana saltable, antes de los escondites).
func _extra_prompts_early() -> String:
	var wctl := _nearest_wiretap_control()
	if wctl != null:
		return "[E] Usar: %s" % String(wctl.get("display_name"))
	return ""


## Capa digital: un EMP cercano también apaga las cámaras en
## su radio durante 12 s.
func _on_emp_level(_pos: Vector3) -> void:
	if _wire_sys:
		var off: Array = _wire_sys.apply_emp(_player.global_position)
		if not off.is_empty():
			_emit_noise("camera_off", _player.global_position, 0.5)
			_update_camera_visuals()
			_show_message("EMP: %d camara(s) apagada(s) 12 s. La capa digital parpadea." % off.size(), 3.5)


## Al caer un nodo: el nivel registra los nodos en el
## WiretapSystem (el conteo ya incrementado por la base equivale
## al +1 del original); con 2 nodos el rastro alerta a los
## Hunters, y al cuarto el feed entra en loop.
func _on_node_completed_level(node_id: String) -> void:
	if _wire_sys:
		var n = _find_node(node_id)
		_wire_sys.set_nodes_completed(fragments_collected)
		if fragments_collected >= 2 and not _hunter_boosted:
			_hunter_boosted = true
			for h in _hunters:
				h.set("chase_speed", float(h.get("chase_speed")) + 0.5)
				h.set("patrol_speed", float(h.get("patrol_speed")) + 0.3)
			if n:
				_emit_noise("hunter_active", n.global_position, 0.85)
			_show_message("RASTRO DIGITAL: con 2 nodos la capa de vigilancia te sigue el hilo — los HUNTERS cazan mas rapido.", 5.0)
		if _wire_sys.feed_loop and not _feed_loop_announced:
			_feed_loop_announced = true
			if n:
				_emit_noise("uplink_open", n.global_position, 0.8)
			_update_camera_visuals()
			_show_message("FEED EN LOOP: la capa digital se satura y las camaras dejan de reportar. Tramo final a ciegas para el Banco: sal por el este.", 6.0)


func _extra_objective_lines() -> Array:
	if _wire_sys:
		return ["CAPA DIGITAL: %s" % _wire_sys.summary()]
	return []


## El pulso de un Hunter completó su carga: el nivel saca al
## jugador del escondite por su propio flujo y el pulso hace ruido.
func _on_hunter_flush() -> void:
	if _current_spot == null or _player == null or not bool(_player.get("is_hiding")):
		return
	_emit_noise("hunter_flush", _player.global_position, 0.7)
	_exit_hiding()
	_show_message("EL HUNTER TE EXPULSO DEL ESCONDITE con su pulso. No te escondas a su alcance.", 3.5)


## --- LA CAPA DIGITAL: camaras, sensores y senales falsas ------

func _nearest_wiretap_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := WIRETAP_RANGE
	for c in _wire_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


## Estacion de senal falsa: ciega su camara 20 s y la capa
## digital pasa a reportar la posicion inventada de la estacion
## — el Banco investiga un fantasma mientras el jugador se mueve.
func _use_wiretap_control(ctl: Node3D) -> void:
	if _wire_sys == null:
		return
	var cam_id: String = _wire_sys.apply_false_feed(String(ctl.get("control_id")))
	if cam_id != "":
		_emit_noise("false_feed", ctl.global_position, 0.6)
		_update_camera_visuals()
		var tgt: Dictionary = _wire_sys.bank_investigation_target()
		if bool(tgt.get("has_target", false)) and _bank and _bank.has_method("receive_sound"):
			_bank.receive_sound(tgt["position"], 0.9)
		_show_message("SENAL FALSA en %s: la camara queda ciega 20 s y el Banco investiga una posicion inventada." % cam_id.to_upper(), 4.5)
	else:
		_show_message("Esa camara ya esta cegada por una senal falsa. Espera a que recupere el feed.", 3.0)
	_update_objective()


## Color del ojo de cada camara segun su estado: verde fosforo
## en vivo, rojo con la alerta alta, gris si esta ciega/apagada
## o el feed entro en loop.
func _update_camera_visuals() -> void:
	if _wire_sys == null:
		return
	for cam_id in _camera_eyes:
		var eye = _camera_eyes[cam_id] as MeshInstance3D
		if eye == null:
			continue
		var col := Color(0.2, 1.0, 0.45)
		if not _wire_sys.is_camera_active(cam_id):
			col = Color(0.35, 0.38, 0.42)
		elif _wire_sys.camera_alert(cam_id) > 0.4:
			col = Color(1.0, 0.15, 0.1)
		var mat := StandardMaterial3D.new()
		mat.albedo_color = col * 0.3
		mat.emission_enabled = true
		mat.emission = col
		mat.emission_energy_multiplier = 2.4
		eye.material_override = mat


## Ciclo de la capa digital: barrido y temporizadores del
## sistema, observacion de las camaras (solo reportan lo que
## ven) y sensores de suelo (solo si el jugador corre).
func _apply_wiretap(delta: float) -> void:
	if _wire_sys == null:
		return
	_wire_sys.tick(delta)
	if _camera_report_cooldown > 0.0:
		_camera_report_cooldown -= delta
	_wire_tick_timer += delta
	if _wire_tick_timer < 0.2:
		return
	var step := _wire_tick_timer
	_wire_tick_timer = 0.0
	if _player == null:
		return
	var concealment := 0.0
	if _player.has_method("effective_concealment"):
		concealment = _player.effective_concealment()
	elif bool(_player.get("is_hiding")):
		concealment = 1.0
	for cam_id in WiretapSystem.CAMERAS:
		var res: Dictionary = _wire_sys.observe_camera(cam_id, _player.global_position, concealment, step)
		if bool(res.get("reported", false)):
			# La camara reporta la ultima posicion VISTA: el Banco
			# investiga ese punto, nunca una posicion magica.
			if _bank and _bank.has_method("receive_sound"):
				_bank.receive_sound(_player.global_position, 0.95)
			_emit_noise("camera_alert", WiretapSystem.camera_position(cam_id), 0.85)
			if _camera_report_cooldown <= 0.0:
				_camera_report_cooldown = 6.0
				_show_message("UNA CAMARA TE HA REPORTADO: el Banco Central investiga tu ultima posicion vista. Rompe su linea de vision.", 4.0)
	var running := bool(_player.get("is_running"))
	var crouching := bool(_player.get("is_crouching"))
	for sid in WiretapSystem.SENSORS:
		if _wire_sys.check_sensor(sid, _player.global_position, running, crouching):
			_emit_noise("sensor_ping", WiretapSystem.SENSORS[sid]["position"], 0.7)
			_show_message("SENSOR DE SUELO: correr sobre la rejilla te ha delatado en ese punto. Agachado no suena.", 3.5)
	_update_camera_visuals()
