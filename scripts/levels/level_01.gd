extends BaseLevel
## THE UNDERGROUND (Bloque 001) — datos propios del bloque.
## Toda la lógica común vive en BaseLevel (Fase 1.5, Tarea 4 Fase B,
## migración del 001); este script solo declara los datos del bloque
## y los devuelve por los métodos virtuales de la base (Condición 1
## de la aprobación de Sr. Stone, 2026-12-18: la base nunca lee
## constantes de la hija).
##
## - 3 nodos Bitcoin hackeables: NodeB = Hash Puzzle (Proof of Work
##   real con SHA-256), NodeD = Block Sequence, NodeF = Private Key
##   Fragment; cada uno entrega su fragmento (7F / A3 / 9C).
## - Con los 3 fragmentos hay que reconstruir el código a mano en la
##   puerta del este (GDD §3H); el Banco Central nunca conoce la
##   posición del jugador mágicamente.

const FRAGMENTS := {"NodeB": "7F", "NodeD": "A3", "NodeF": "9C"}
const PUZZLES := {"NodeB": "hash", "NodeD": "block_sequence", "NodeF": "key_chain"}
const PUZZLE_SEEDS := {"NodeB": 1207, "NodeD": 3401, "NodeF": 517}
const FINAL_CODE_SEED := 90210
const CAMPAIGN_BLOCK := 1
const NODE_TITLES := {
	"NodeB": "B - SERVER ROOM",
	"NodeD": "D - NETWORK ROOM",
	"NodeF": "F - CORE TERMINAL",
}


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


## --- Etapa 2 · THE BANKER: el campo de bolsas de monedas --------
## Las 8 bolsas del diseño del mapa (§4.8) viven en CoinBagTrap
## (valores en un solo lugar); este nivel solo las coloca y mueve
## su ciclo: pisar → atada (−40 % y ruido) → corte quieto con [E].
var _coin_bags: Array[CoinBagTrap] = []
var _attached_bag: CoinBagTrap = null

## --- Etapa 2 · la capa de vigilancia: sensores de suelo -------
## Las 5 zonas del diseño (§4.5) viven en FloorSensor (valores en
## un solo lugar); el nivel las coloca y mueve su ciclo: cruzar
## de pie registra un paso en el Director, agachado no; la
## consola de cada zona la desactiva en 4 s agachado, y la
## quietud de 60 s cerca despierta al sensor dormido.
var _floor_sensors: Array[FloorSensor] = []

## --- Etapa 2 · T3: los racks derribables -----------------------
## Los 4 racks del diseño (§4.3) viven en ChaseRack (valores en
## un solo lugar); el nivel los coloca, les enlaza su prop de
## escena cuando existe (RackR2/R3/R4, de las zonas J/K/H) y
## mueve su ciclo: [E] derriba → ruido real → el Banco pierde
## ~3 s rompiéndolo (1,5 s aturdido si estaba pegado).
var _chase_racks: Array[ChaseRack] = []

## --- Etapa 2 · los terminales del Ledger ----------------------
## Los 2 terminales del diseño (§4.8) viven en LedgerTerminal
## (valores en un solo lugar); el nivel los coloca y mueve su
## ciclo: mantener [E] 3 s junto al terminal → ruido bajo
## (ledger_entry), el Director anota la costumbre y suma la
## zona, y el jugador lee el ESTADO de las zonas (nunca
## posiciones) en el mensaje del libro.
var _ledger_terminals: Array[LedgerTerminal] = []

## --- Etapa 2 · las cámaras de la cáscara ---------------------
## Las 6 cámaras del diseño (§4.5) viven en ShellCamera
## (valores en un solo lugar); el nivel las coloca y mueve su
## ciclo: barrido de 45 s, alerta a 1,5 s de exposición
## continua, y la alerta manda al Banco a investigar LA
## CÁMARA — nunca la posición del jugador. Solo cáscara:
## el núcleo no lleva ninguna y L lleva cero a propósito.
var _shell_cameras: Array[ShellCamera] = []


func _register_level_systems() -> void:
	for cam_data in ShellCamera.CAMERAS_001:
		var cam := ShellCamera.new()
		cam.camera_id = String(cam_data["id"])
		cam.watch_point = cam_data["watch"]
		cam.name = "ShellCamera_" + cam.camera_id
		cam.position = cam_data["mount"]
		cam.alert_reported.connect(_on_camera_alert)
		add_child(cam)
		_shell_cameras.append(cam)
	for term_data in LedgerTerminal.TERMINALS_001:
		var term := LedgerTerminal.new()
		term.terminal_id = String(term_data["id"])
		term.name = "LedgerTerminal_" + term.terminal_id
		term.position = term_data["center"]
		term.consulted.connect(_on_ledger_consulted)
		add_child(term)
		_ledger_terminals.append(term)
	for rack_data in ChaseRack.RACKS_001:
		var rack := ChaseRack.new()
		rack.rack_id = String(rack_data["id"])
		rack.name = "ChaseRack_" + rack.rack_id
		rack.position = rack_data["center"]
		var prop := get_node_or_null("Rack" + rack.rack_id) as Node3D
		rack.linked_prop = prop
		rack.dropped.connect(_on_rack_dropped)
		rack.broken_down.connect(_on_rack_broken)
		add_child(rack)
		_chase_racks.append(rack)
	for zone in FloorSensor.ZONES_001:
		var sensor := FloorSensor.new()
		sensor.sensor_id = String(zone["id"])
		sensor.zone_radius = float(zone["radius"])
		sensor.console_position = zone["console"]
		sensor.name = "FloorSensor_" + sensor.sensor_id
		sensor.position = zone["center"]
		sensor.step_registered.connect(_on_sensor_step)
		sensor.woke.connect(_on_sensor_woke)
		sensor.disabled.connect(_on_sensor_disabled)
		add_child(sensor)
		_floor_sensors.append(sensor)
	for i in CoinBagTrap.FIELD_POSITIONS_001.size():
		var trap := CoinBagTrap.new()
		trap.name = "CoinBag%d" % (i + 1)
		trap.position = CoinBagTrap.FIELD_POSITIONS_001[i]
		trap.triggered.connect(_on_coin_bag_triggered.bind(trap))
		trap.cut_free.connect(_on_coin_bag_cut_free)
		add_child(trap)
		_coin_bags.append(trap)


func _tick_level_systems(delta: float) -> void:
	if _player == null:
		return
	for rack in _chase_racks:
		rack.break_tick(delta, _bank)
	_tick_floor_sensors(delta)
	_tick_ledger_terminals(delta)
	_tick_shell_cameras(delta)
	if _attached_bag != null:
		# Cortar exige quedarse quieto y expuesto con la hoja en
		# la mano ([E] sostenido); moverse pierde el progreso.
		var flat_speed := Vector2(_player.velocity.x,
			_player.velocity.z).length()
		if flat_speed < 0.1 and Input.is_action_pressed("interact"):
			_attached_bag.cut_tick(delta)
		elif flat_speed >= 0.1:
			_attached_bag.interrupt_cut()
		return
	if bool(_player.get("is_hiding")):
		return
	for trap in _coin_bags:
		if trap.attach_to(_player):
			break


func _tick_floor_sensors(delta: float) -> void:
	var pos := _player.global_position
	var flat_speed := Vector2(_player.velocity.x,
		_player.velocity.z).length()
	var moving := flat_speed >= 0.1
	var crouching := bool(_player.get("is_crouching"))
	var hiding := bool(_player.get("is_hiding"))
	for sensor in _floor_sensors:
		# Escondido no se cruza zona alguna; la quietud, en cambio,
		# es justo lo que el sensor dormido vigila (§4.5, #26).
		if not hiding:
			sensor.step_check(pos, crouching)
		sensor.still_tick(delta, pos, moving)
		# Desactivar en la consola: agachado, quieto y con [E].
		if not hiding and Input.is_action_pressed("interact"):
			sensor.disable_tick(delta, pos, crouching, moving)
		elif sensor.disable_progress > 0.0 \
				and (moving or not sensor.is_at_console(pos)):
			sensor.interrupt_disable()


func _tick_ledger_terminals(delta: float) -> void:
	var hiding := bool(_player.get("is_hiding"))
	var held := Input.is_action_pressed("interact")
	for term in _ledger_terminals:
		if hiding:
			term.interrupt_consult()
		else:
			# La señal `consulted` ya llama a _on_ledger_consulted
			# (registro, ruido, telemetría e informe): aquí solo
			# se avanza el ciclo de la consulta sostenida.
			term.consult_tick(delta, _player.global_position, held)


func _tick_shell_cameras(delta: float) -> void:
	var concealment := 0.0
	if _player.has_method("effective_concealment"):
		concealment = float(_player.effective_concealment())
	elif bool(_player.get("is_hiding")):
		concealment = 1.0
	for cam in _shell_cameras:
		cam.tick(delta)
		# La señal `alert_reported` ya llama a _on_camera_alert
		# (investigación de la cámara, Director, telemetría):
		# aquí solo se avanza la observación del ciclo.
		cam.observe(delta, _player.global_position, concealment)


## Una cámara completó su alerta: el Banco investiga LA
## POSICIÓN DE LA CÁMARA por su red (canal declarado de la
## capa digital: el reporte llega al Banco como evento en un
## sitio, por eso se entrega como evento ya propagado y no
## como un sonido que deba oírse desde lejos). La posición
## del jugador no viaja en este canal: ni en el reporte de
## la cámara (que solo lleva su propia posición) ni aquí.
func _on_camera_alert(cam: ShellCamera) -> void:
	if _director != null and _director.has_method("register_camera_alert"):
		_director.register_camera_alert(cam.camera_id)
	if _director != null and _sound != null \
			and _director.has_method("register_zone_activity"):
		_director.register_zone_activity(
			_sound.zone_at(cam.global_position))
	Telemetry.record("camera_alert", {"id": cam.camera_id})
	if _bank != null and _bank.has_method("receive_sound_event"):
		_bank.receive_sound_event(cam.global_position, 0.95)
	_emit_noise("camera_alert", cam.global_position, 0.85)
	_show_message("Una cámara de la cáscara te tuvo 1,5 s en su cono: el Banco investiga LA CÁMARA. Aléjate de su zona.", 4.5)


## Capa de vigilancia: un EMP cercano también apaga las
## cámaras de la cáscara que caen en su radio (8 m) durante
## 12 s (§4.5), como en la capa digital del 007.
func _on_emp_level(pos: Vector3) -> void:
	var off := 0
	for cam in _shell_cameras:
		if cam.apply_emp(pos):
			off += 1
	if off > 0:
		_emit_noise("camera_off", pos, 0.5)
		Telemetry.record("camera_emp_off", {"count": off})
		_show_message("EMP: %d cámara(s) de la cáscara apagada(s) 12 s." % off, 3.5)


func _on_ledger_consulted(term: LedgerTerminal) -> void:
	if _director != null and _director.has_method("register_ledger_consult"):
		_director.register_ledger_consult(term.terminal_id)
	if _director != null and _sound != null \
			and _director.has_method("register_zone_activity"):
		_director.register_zone_activity(
			_sound.zone_at(term.global_position))
	Telemetry.record("ledger_consult", {"id": term.terminal_id})
	_emit_noise("ledger_entry", term.global_position,
		LedgerTerminal.NOISE_INTENSITY)
	_show_message(term.report(_director), 9.0)


func _nearest_usable_terminal() -> LedgerTerminal:
	if _player == null:
		return null
	for term in _ledger_terminals:
		if term.can_use(_player.global_position):
			return term
	return null


func _on_sensor_step(sensor: FloorSensor) -> void:
	if _director != null and _director.has_method("register_sensor_step"):
		_director.register_sensor_step(sensor.sensor_id)
	if _director != null and _sound != null \
			and _director.has_method("register_zone_activity"):
		_director.register_zone_activity(
			_sound.zone_at(sensor.global_position))
	Telemetry.record("sensor_step", {"id": sensor.sensor_id})
	_show_message("Un sensor de suelo registró tu paso. El Banco suma el dato a sus hábitos.", 4.0)


func _on_sensor_woke(sensor: FloorSensor) -> void:
	Telemetry.record("sensor_wake", {"id": sensor.sensor_id})
	_show_message("Llevas demasiado tiempo quieto: un sensor cercano despertó y registró tu paso.", 4.0)


func _on_sensor_disabled(sensor: FloorSensor) -> void:
	Telemetry.record("sensor_disabled", {"id": sensor.sensor_id})
	_show_message("Sensor de suelo desactivado desde su consola.", 3.0)


## Derribar un rack es herramienta de huida: va en el gancho
## mid de la cadena de interacción, en la misma posición que
## la guía manda (tras las estaciones, antes de las puertas de
## persecución, que son la otra herramienta de huida).
func _try_level_interact_mid() -> bool:
	var rack := _nearest_usable_rack()
	if rack == null:
		return false
	# La señal `dropped` del rack ya llama a _on_rack_dropped
	# (ruido, telemetría y mensaje): aquí no se duplica.
	rack.try_drop(_player.global_position, _bank)
	return true


func _extra_prompts() -> String:
	var term := _nearest_usable_terminal()
	if term != null:
		return term.get_prompt()
	if _nearest_usable_rack() != null:
		return "[E] Derribar el rack"
	return ""


func _nearest_usable_rack() -> ChaseRack:
	if _player == null:
		return null
	for rack in _chase_racks:
		if rack.can_use(_player.global_position):
			return rack
	return null


func _on_rack_dropped(rack: ChaseRack) -> void:
	Telemetry.record("rack_drop", {"id": rack.rack_id})
	if _director != null and _sound != null \
			and _director.has_method("register_zone_activity"):
		_director.register_zone_activity(
			_sound.zone_at(rack.global_position))
	_emit_noise("rack", rack.global_position, ChaseRack.NOISE_INTENSITY)
	_show_message("Derribaste el rack %s. El Banco tendrá que romperlo (~3 s)." % rack.rack_id, 3.0)


func _on_rack_broken(rack: ChaseRack) -> void:
	Telemetry.record("rack_broken", {"id": rack.rack_id})
	_show_message("El Banco rompió el rack %s. El paso está libre." % rack.rack_id, 3.0)


func _on_coin_bag_triggered(_body: Node3D, trap: CoinBagTrap) -> void:
	_attached_bag = trap
	if _director != null and _sound != null \
			and _director.has_method("register_zone_activity"):
		_director.register_zone_activity(
			_sound.zone_at(trap.global_position))
	_show_message("¡Bolsa de monedas atada a tu pierna! −40 % de velocidad y ruido al moverte. Quédate quieto y mantén [E] para cortarla (3,5 s).", 6.0)
	_emit_noise("coin_bag", _player.global_position, 0.7)


func _on_coin_bag_cut_free(_body: Node3D) -> void:
	_attached_bag = null
	_show_message("Bolsa cortada. Pierna libre.", 3.0)
