extends Node
## Threat Director — sistema de dificultad adaptativa ACTIVO (GDD §5).
##
## Registra los hábitos del jugador y, a partir de ellos, decide
## adaptaciones concretas que el nivel aplica al Banco Central y a los
## drones. Las estadísticas viven aquí, separadas de las decisiones,
## para poder ajustar la dificultad sin reescribir la IA.
##
## Reglas innegociables (GDD §3D y §3I):
## - La adaptación crea variaciones, no un castigo automático.
## - NUNCA se contrarresta todo a la vez: el número de adaptaciones
##   activas simultáneas está limitado por el tope del nivel
##   (adaptation_caps: nivel 1 = 1, nivel 5 = 5), eligiendo siempre
##   las de mayor señal primero.
## - No crece indefinidamente: cada adaptación dura
##   adaptation_duration segundos y expira (periodo de recuperación);
##   solo se renueva si el hábito que la provocó continúa.
## - El Director nunca revela la posición del jugador: sus decisiones
##   son posiciones de interés aprendidas (escondite favorito, siguiente
##   estación probable), no la posición real en cada momento.

signal adaptation_activated(adaptation_id: String)
signal adaptation_expired(adaptation_id: String)

# --- Registro de hábitos (contadores) ---------------------------------------

var hiding_total := 0
var hiding_by_spot: Dictionary = {}
var hiding_time_total := 0.0
var running_time_total := 0.0
var emp_uses := 0
var weapon_uses := 0
var weapon_by_kind: Dictionary = {}
var flipper_uses := 0
var flipper_last_drone := ""
var computer_explosions := 0
var puzzle_times: Array[float] = []
var hack_order: Array[String] = []
# Protocol Loop fase 3 (GDD §3I): patrones de persecución.
var vault_total := 0
var vault_by_window: Dictionary = {}
var door_uses_total := 0
var door_by_id: Dictionary = {}
var chases_ended := 0
var hides_after_chase := 0
# Sensores de suelo del Bloque 001 (Etapa 2, diseño §4.5): pasos
# registrados por zona. Un paso es un DATO de hábito, nunca una
# posición revelada: el Director solo suma que alguien cruzó.
var sensor_steps := 0
var sensor_by_id: Dictionary = {}
# Terminales del Ledger del Bloque 001 (Etapa 2, diseño §4.8):
# actividad registrada POR ZONA (eventos que el Director recibe
# por sus canales normales: pasos de sensor, derribos, trampas,
# nodos completados o explotados, consultas del propio Ledger).
# Es un conteo de ESTADO por zona — jamás una posición: el
# Director suma que algo pasó EN una zona, igual que suma que
# alguien cruzó un sensor. Las consultas del Ledger también se
# anotan como costumbre: usar el libro del Banquero deja firma.
var zone_activity: Dictionary = {}
var ledger_consults := 0
var ledger_by_terminal: Dictionary = {}
# Cámaras de la cáscara del Bloque 001 (Etapa 2, diseño §4.5):
# alertas completadas. Una alerta es un EVENTO en la cámara —
# el Director solo suma que la capa de vigilancia reportó; la
# posición que el Banco investiga es la de la cámara, y el
# Director no guarda posición alguna del jugador por este canal.
var camera_alerts := 0
var camera_by_id: Dictionary = {}
## Actividad que hace a una zona TEMPLADA en el Ledger.
const ZONE_HEAT_WARM := 1
## Actividad que hace a una zona CALIENTE en el Ledger.
const ZONE_HEAT_HOT := 3

# --- Límites por nivel -------------------------------------------------------

var adaptation_caps := {1: 1, 2: 2, 3: 3, 4: 4, 5: 5}
var current_level := 1
## Segundos que dura una adaptación activa antes de expirar si el
## hábito no se refuerza (periodo de recuperación del GDD §5).
var adaptation_duration := 45.0

# --- Conocimiento del escenario (lo registra el nivel) -----------------------

var spot_positions: Dictionary = {}  # spot_id -> Vector3
var window_positions: Dictionary = {}  # window_id -> Vector3
var door_positions: Dictionary = {}  # door_id -> Vector3
var node_positions: Dictionary = {}  # node_id -> Vector3
var node_completed: Dictionary = {}  # node_id -> bool
## Orden de nodos DEL NIVEL (Fase 1.5, Tarea 3): lo registra cada
## nivel con register_node_order(). Sin orden registrado, el Director
## NO inventa uno (antes usaba el del Bloque 001): no aplica la
## adaptación guard_next_station y avisa una sola vez.
var node_order: Array[String] = []
## Posición de espera (salida) de cada ventana, registrada por el
## nivel con register_window_wait_position(). Sin ella, la
## intercepción de ventana no se aplica.
var window_wait_positions: Dictionary = {}  # window_id -> Vector3
var _warned_no_node_order := false
var _warned_no_window_wait := false

# --- Adaptaciones activas -----------------------------------------------------
## id -> { "remaining": float, "score": float }
var active_adaptations: Dictionary = {}
## Último conjunto de modificadores calculado por evaluate_adaptations().
var last_modifiers: Dictionary = {}


func register_spot_position(spot_id: String, pos: Vector3) -> void:
	spot_positions[spot_id] = pos


func register_window_position(window_id: String, pos: Vector3) -> void:
	window_positions[window_id] = pos


func register_door_position(door_id: String, pos: Vector3) -> void:
	door_positions[door_id] = pos


func register_node_position(node_id: String, pos: Vector3) -> void:
	node_positions[node_id] = pos
	if not node_completed.has(node_id):
		node_completed[node_id] = false


## Registra el orden canónico de nodos DE ESTE NIVEL (p. ej.
## ["NodeB", "NodeD", "NodeF", "NodeH"]). Lo llama cada nivel al
## arrancar; el Director no trae ningún orden de fábrica.
func register_node_order(ids: Array) -> void:
	node_order.clear()
	for id in ids:
		node_order.append(String(id))


## Registra dónde debe esperar el Banco al otro lado de una ventana
## (su salida). Cada nivel da la suya según su geometría.
func register_window_wait_position(window_id: String, pos: Vector3) -> void:
	window_wait_positions[window_id] = pos


# --- API de registro (la llaman los demás sistemas) --------------------------

func register_hiding(spot_id: String, duration: float) -> void:
	hiding_total += 1
	hiding_time_total += duration
	hiding_by_spot[spot_id] = int(hiding_by_spot.get(spot_id, 0)) + 1


func register_running(duration: float) -> void:
	running_time_total += duration


func register_emp_use() -> void:
	emp_uses += 1


## Arsenal (GDD §3J): el ruido de cada arma alimenta al Director; los
## usos de armas cuentan junto al EMP para las contramedidas.
func register_weapon_use(kind: String) -> void:
	weapon_uses += 1
	weapon_by_kind[kind] = int(weapon_by_kind.get(kind, 0)) + 1


func register_flipper_use(drone_name: String) -> void:
	flipper_uses += 1
	flipper_last_drone = drone_name


func register_vault(window_id: String) -> void:
	vault_total += 1
	vault_by_window[window_id] = int(vault_by_window.get(window_id, 0)) + 1


func register_door_use(door_id: String) -> void:
	door_uses_total += 1
	door_by_id[door_id] = int(door_by_id.get(door_id, 0)) + 1


func register_chase_ended() -> void:
	chases_ended += 1


## Esconderse poco después de que termina una persecución (patrón
## Stealth Escape repetido, GDD §3I). spot_id alimenta el favorito.
func register_hide_after_chase(spot_id: String) -> void:
	hides_after_chase += 1
	if spot_id != "":
		register_hiding(spot_id, 0.0)


## Un sensor de suelo registró un paso en su zona (cruce sin
## agacharse, o despertar del sensor dormido). Solo cuenta el
## hábito; no guarda posición alguna del jugador.
func register_sensor_step(sensor_id: String) -> void:
	sensor_steps += 1
	sensor_by_id[sensor_id] = int(sensor_by_id.get(sensor_id, 0)) + 1


## Suma actividad a una zona (terminales del Ledger, §4.8).
## `zone_id` es la letra de zona del SoundManager; una zona
## vacía no suma nada. Solo cuenta el evento: no guarda quién,
## dónde dentro de la zona, ni cuándo con precisión reutilizable.
func register_zone_activity(zone_id: String, amount: int = 1) -> void:
	if zone_id == "":
		return
	zone_activity[zone_id] = int(zone_activity.get(zone_id, 0)) + amount


## Una consulta completada a un terminal del Ledger: el
## Director anota la costumbre (el libro es del Banquero y
## consultar su libro te apunta en él).
func register_ledger_consult(terminal_id: String) -> void:
	ledger_consults += 1
	ledger_by_terminal[terminal_id] = \
		int(ledger_by_terminal.get(terminal_id, 0)) + 1


## Una cámara de la cáscara completó su alerta (1,5 s de
## exposición continua en su cono): el Banco investiga la
## posición de la cámara. El Director solo anota el evento
## como hábito de exposición a la capa de vigilancia.
func register_camera_alert(camera_id: String) -> void:
	camera_alerts += 1
	camera_by_id[camera_id] = int(camera_by_id.get(camera_id, 0)) + 1


## Nivel de calor de UNA zona según su actividad registrada:
## 0 = fría · 1 = templada · 2 = caliente. Es el dato que el
## Ledger muestra: estado, nunca posición.
func zone_heat_level(zone_id: String) -> int:
	var count := int(zone_activity.get(zone_id, 0))
	if count >= ZONE_HEAT_HOT:
		return 2
	if count >= ZONE_HEAT_WARM:
		return 1
	return 0


## Mapa zona -> nivel de calor (0/1/2) de todas las zonas con
## actividad registrada. Lo consume el informe del Ledger.
func zone_heat() -> Dictionary:
	var out: Dictionary = {}
	for zid in zone_activity:
		out[zid] = zone_heat_level(String(zid))
	return out


func register_computer_explosion() -> void:
	computer_explosions += 1


func register_puzzle_completed(node_id: String, time_taken: float) -> void:
	puzzle_times.append(time_taken)
	hack_order.append(node_id)
	node_completed[node_id] = true


# --- Evaluación activa ---------------------------------------------------------

## Avanza los temporizadores de recuperación. Las adaptaciones cuyo
## tiempo se agota expiran y dejan de aplicarse.
func tick(delta: float) -> void:
	var expired: Array[String] = []
	for aid in active_adaptations:
		var entry: Dictionary = active_adaptations[aid]
		entry["remaining"] = float(entry["remaining"]) - delta
		active_adaptations[aid] = entry
		if float(entry["remaining"]) <= 0.0:
			expired.append(aid)
	for aid in expired:
		active_adaptations.erase(aid)
		adaptation_expired.emit(aid)
	if not expired.is_empty():
		last_modifiers = _build_modifiers()


## Evalúa los hábitos, activa las adaptaciones que correspondan
## (respetando el tope del nivel, mayor señal primero) y devuelve los
## modificadores que el nivel debe aplicar. Llamarla periódicamente.
func evaluate_adaptations() -> Dictionary:
	var candidates: Array = []  # [score, id]
	if hiding_total >= 3 or int(hiding_by_spot.get(_favorite_spot(), 0)) >= 2:
		if spot_positions.has(_favorite_spot()):
			candidates.append([float(hiding_total) + float(int(hiding_by_spot.get(_favorite_spot(), 0))), "inspect_favorite_spot"])
	if running_time_total >= 20.0:
		candidates.append([running_time_total / 10.0, "acoustic_vigilance"])
	if emp_uses + weapon_uses >= 2:
		candidates.append([float(emp_uses + weapon_uses) * 2.0, "electronic_countermeasures"])
	if computer_explosions >= 1:
		candidates.append([float(computer_explosions) * 4.0, "heightened_alert"])
	if _next_node_id() != "":
		# Orden aprendido: tras al menos 1 nodo, vigilar el siguiente
		# probable según el orden canónico observado en este nivel.
		if hack_order.size() >= 1:
			candidates.append([float(hack_order.size()) * 1.5, "guard_next_station"])
	# Protocol Loop fase 3 (GDD §3I): aprender los loops del jugador.
	# Ventana repetida (>=2 en la misma) -> intercepción en su salida.
	var fav_win := _favorite_window()
	if fav_win != "" and int(vault_by_window.get(fav_win, 0)) >= 2 and window_positions.has(fav_win):
		candidates.append([float(int(vault_by_window[fav_win])) * 2.0 + float(vault_total) * 0.5, "intercept_favorite_window"])
	# Puerta repetida (>=3 en la misma) -> bloqueo electrónico.
	var fav_door := _favorite_door()
	if fav_door != "" and int(door_by_id.get(fav_door, 0)) >= 3:
		candidates.append([float(int(door_by_id[fav_door])) * 1.8, "lock_favorite_door"])
	# Esconderse tras cada persecución (>=2) -> inspección post-persecución.
	if hides_after_chase >= 2 and spot_positions.has(_favorite_spot()) and _favorite_spot() != "":
		candidates.append([float(hides_after_chase) * 3.5, "post_chase_inspection"])
	candidates.sort_custom(func(a, b): return float(a[0]) > float(b[0]))
	var cap: int = int(adaptation_caps.get(current_level, 1))
	var chosen := candidates.slice(0, mini(cap, candidates.size()))
	for pair in chosen:
		var aid := String(pair[1])
		if not active_adaptations.has(aid):
			adaptation_activated.emit(aid)
		active_adaptations[aid] = {"remaining": adaptation_duration, "score": float(pair[0])}
	# Una adaptación ya no candidata y no activa en esta pasada no se
	# fuerza fuera: expira por su temporizador (recuperación gradual).
	last_modifiers = _build_modifiers()
	return last_modifiers


func get_modifiers() -> Dictionary:
	if last_modifiers.is_empty():
		return _build_modifiers()
	return last_modifiers


func active_list() -> Array:
	var out: Array = []
	for aid in active_adaptations:
		out.append(aid)
	out.sort()
	return out


func _build_modifiers() -> Dictionary:
	var m := {
		"hearing_mult": 1.0,
		"view_mult": 1.0,
		"drone_view_mult": 1.0,
		"patrol_speed_mult": 1.0,
		"search_duration_bonus": 0.0,
		"has_inspect": false,
		"inspect_position": Vector3.ZERO,
		"inspect_spot_id": "",
		"has_guard": false,
		"guard_position": Vector3.ZERO,
		"guard_node_id": "",
		"has_intercept": false,
		"intercept_position": Vector3.ZERO,
		"intercept_window_position": Vector3.ZERO,
		"intercept_window_id": "",
		"has_lock": false,
		"lock_door_id": "",
		"lock_duration": 8.0,
		"active": active_list(),
	}
	if active_adaptations.has("acoustic_vigilance"):
		m["hearing_mult"] = 1.5 if running_time_total >= 60.0 else 1.3
	if active_adaptations.has("electronic_countermeasures"):
		m["drone_view_mult"] = 1.25
		m["view_mult"] = 1.1
	if active_adaptations.has("heightened_alert"):
		m["search_duration_bonus"] = 4.0
		m["patrol_speed_mult"] = 1.15
	if active_adaptations.has("inspect_favorite_spot"):
		var fav := _favorite_spot()
		if spot_positions.has(fav):
			m["has_inspect"] = true
			m["inspect_position"] = spot_positions[fav]
			m["inspect_spot_id"] = fav
	if active_adaptations.has("guard_next_station"):
		var nid := _next_node_id()
		if nid != "" and node_positions.has(nid):
			m["has_guard"] = true
			m["guard_position"] = node_positions[nid]
			m["guard_node_id"] = nid
	if active_adaptations.has("intercept_favorite_window"):
		var wid := _favorite_window()
		if wid != "" and window_positions.has(wid):
			if window_wait_positions.has(wid):
				m["has_intercept"] = true
				m["intercept_window_position"] = window_positions[wid]
				# Salida registrada por el nivel: ahí espera el Banco
				# en vez de seguir al jugador por la ventana.
				m["intercept_position"] = window_wait_positions[wid]
				m["intercept_window_id"] = wid
			elif not _warned_no_window_wait:
				_warned_no_window_wait = true
				print("ThreatDirector: AVISO — el nivel no registró posición de espera para la ventana ", wid, "; intercepción no aplicada.")
	if active_adaptations.has("lock_favorite_door"):
		var did := _favorite_door()
		if did != "":
			m["has_lock"] = true
			m["lock_door_id"] = did
			m["lock_duration"] = 8.0
	if active_adaptations.has("post_chase_inspection"):
		var fav2 := _favorite_spot()
		if spot_positions.has(fav2):
			m["has_inspect"] = true
			m["inspect_position"] = spot_positions[fav2]
			m["inspect_spot_id"] = fav2
	return m


## Siguiente nodo probable: el primero no completado en el orden
## registrado POR EL NIVEL tras el último hackeado (o el primero
## libre). Sin orden registrado no hay predicción: se avisa una vez
## y no se aplica la adaptación (nada de datos de otro bloque).
func _next_node_id() -> String:
	if node_order.is_empty():
		if not _warned_no_node_order:
			_warned_no_node_order = true
			print("ThreatDirector: AVISO — el nivel no registró orden de nodos (register_node_order); guard_next_station no se aplica.")
		return ""
	var start := 0
	if not hack_order.is_empty():
		var idx := node_order.find(hack_order[hack_order.size() - 1])
		if idx >= 0:
			start = idx + 1
	for i in range(start, node_order.size()):
		if not bool(node_completed.get(node_order[i], false)):
			return node_order[i]
	for i in range(0, start):
		if not bool(node_completed.get(node_order[i], false)):
			return node_order[i]
	return ""


# --- Perfil ------------------------------------------------------------------

func get_profile() -> Dictionary:
	return {
		"uso_escondites": _classify(float(hiding_total), 3.0, 8.0),
		"uso_emp": _classify(float(emp_uses), 1.0, 3.0),
		"uso_flipper": _classify(float(flipper_uses), 1.0, 2.0),
		"ruido_generado": _classify(running_time_total, 20.0, 60.0),
		"escondite_favorito": _favorite_spot(),
		"ventana_favorita": _favorite_window(),
		"puerta_favorita": _favorite_door(),
		"saltos_ventana": vault_total,
		"usos_puerta": door_uses_total,
		"escondites_tras_persecucion": hides_after_chase,
		"pasos_sensor": sensor_steps,
		"consultas_ledger": ledger_consults,
		"alertas_camara": camera_alerts,
		"actividad_por_zona": zone_activity.duplicate(),
		"orden_predecible": _hack_order_is_predictable(),
		"tiempo_medio_puzzle": _average_puzzle_time(),
		"adaptacion_maxima": int(adaptation_caps.get(current_level, 1)),
		"adaptaciones_activas": active_list(),
	}


func reset_stats() -> void:
	hiding_total = 0
	hiding_by_spot.clear()
	hiding_time_total = 0.0
	running_time_total = 0.0
	emp_uses = 0
	weapon_uses = 0
	weapon_by_kind.clear()
	flipper_uses = 0
	flipper_last_drone = ""
	computer_explosions = 0
	vault_total = 0
	vault_by_window.clear()
	door_uses_total = 0
	door_by_id.clear()
	chases_ended = 0
	hides_after_chase = 0
	sensor_steps = 0
	sensor_by_id.clear()
	zone_activity.clear()
	ledger_consults = 0
	ledger_by_terminal.clear()
	camera_alerts = 0
	camera_by_id.clear()
	puzzle_times.clear()
	hack_order.clear()
	active_adaptations.clear()
	last_modifiers = {}
	for nid in node_completed:
		node_completed[nid] = false


# --- Internos -----------------------------------------------------------------

func _classify(value: float, medium_threshold: float, high_threshold: float) -> String:
	if value >= high_threshold:
		return "alto"
	if value >= medium_threshold:
		return "medio"
	return "bajo"


func _favorite_window() -> String:
	var best_id := ""
	var best_count := 0
	for wid in vault_by_window:
		var count := int(vault_by_window[wid])
		if count > best_count:
			best_count = count
			best_id = wid
	return best_id


func _favorite_door() -> String:
	var best_id := ""
	var best_count := 0
	for did in door_by_id:
		var count := int(door_by_id[did])
		if count > best_count:
			best_count = count
			best_id = did
	return best_id


func _favorite_spot() -> String:
	var best_id := ""
	var best_count := 0
	for spot_id in hiding_by_spot:
		var count := int(hiding_by_spot[spot_id])
		if count > best_count:
			best_count = count
			best_id = spot_id
	return best_id


func _hack_order_is_predictable() -> bool:
	return hack_order.size() >= 3 and computer_explosions == 0 and puzzle_times.size() >= 3 and _average_puzzle_time() < 10.0


func _average_puzzle_time() -> float:
	if puzzle_times.is_empty():
		return 0.0
	var total := 0.0
	for t in puzzle_times:
		total += t
	return total / puzzle_times.size()
