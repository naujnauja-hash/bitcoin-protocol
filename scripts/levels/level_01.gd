extends BaseLevel
## THE UNDERGROUND (Bloque 001) — datos propios del bloque.
## Toda la lógica común vive en BaseLevel (Fase 1.5, Tarea 4 Fase B,
## migración del 001); este script solo declara los datos del bloque
## y los devuelve por los métodos virtuales de la base (Condición 1
## de la aprobación de Sr. Stone, 2026-12-18: la base nunca lee
## constantes de la hija).
##
## - 5 nodos Bitcoin hackeables (decisión de Sr. Stone, 2026-12-20:
##   el Bloque 001 sube a CINCO computadoras): NodeB = Hash
##   Alignment, NodeD = Blockchain Validation, NodeF = Code
##   Reconstruction, NodeJ = Network Reconstruction (Archivo) y
##   NodeI = Signal Decryption (Cisterna); cada uno entrega su
##   fragmento (7F / A3 / 9C / E1 / 4B).
## - Con los 5 fragmentos hay que reconstruir el código a mano en la
##   puerta del este (GDD §3H); el Banco Central nunca conoce la
##   posición del jugador mágicamente.
## Los valores de los cinco terminales viven en UN solo lugar
## (DecryptionSystem.TERMINALS_001); estas constantes los reflejan
## para las herramientas que leen los datos del bloque, y la
## prueba del sistema (tools/test_decryption.gd) verifica que
## ambos registros coinciden.

const FRAGMENTS := {
	"NodeB": "7F", "NodeD": "A3", "NodeF": "9C",
	"NodeJ": "E1", "NodeI": "4B",
}
const PUZZLES := {
	"NodeB": "hash", "NodeD": "block_sequence", "NodeF": "key_chain",
	"NodeJ": "transaction_routing", "NodeI": "signal",
}
const PUZZLE_SEEDS := {
	"NodeB": 1207, "NodeD": 3401, "NodeF": 517,
	"NodeJ": 7712, "NodeI": 6604,
}
const FINAL_CODE_SEED := 90210
const CAMPAIGN_BLOCK := 1
## El killer del tramo de este bloque (001–003): THE BANKER.
## Lo consume la regla de activación de las cámaras
## (ShellCamera.cameras_functional_for): con el Banker las
## cámaras del 001 son SOLO VISUALES (Sr. Stone, 2026-12-20).
const STRETCH_KILLER_ID := "banker"
const NODE_TITLES := {
	"NodeB": "B - SERVER ROOM",
	"NodeD": "D - NETWORK ROOM",
	"NodeF": "F - CORE TERMINAL",
	"NodeJ": "J - ARCHIVO DE LA DEUDA",
	"NodeI": "I - LA CISTERNA",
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


## Bienvenida propia del 001 (arreglo de textos del playtest
## 2026-12-20): el mensaje genérico de la base ordena evitar
## «al Banco Central y a los drones», pero en este bloque NO
## hay drones — son del Watcher (tramo 004–006, decisión de
## Sr. Stone). El objetivo del 001 no los nombra.
func _show_welcome() -> bool:
	_show_message("Infiltra los %d nodos. Evita al Banco Central." % _total_fragments(), 6.0)
	return true


## El orden del código final del 001 es el orden canónico de la
## cadena que entrega la pista de orden (NodeJ): B → D → F → J → I.
## La base recorre su lista histórica de claves (B/D/F/H/K), que no
## conoce los dos terminales nuevos de la cáscara; este nivel la
## sustituye por el orden de DecryptionSystem, así la Esclusa
## reconstruye la contraseña maestra de CINCO fragmentos
## (7F-A3-9C-E1-4B) y no la antigua de tres.
func _ordered_fragments() -> Array:
	var out: Array = []
	for node_id in DecryptionSystem.CANONICAL_ORDER:
		out.append(String(FRAGMENTS[node_id]))
	return out


## Los nombres de esos mismos nodos, para que las instrucciones
## del código final nombren los CINCO terminales del bloque.
func _ordered_fragment_nodes() -> Array:
	var out: Array = []
	for node_id in DecryptionSystem.CANONICAL_ORDER:
		out.append(String(node_id).trim_prefix("Node"))
	return out


## --- Etapa 2 · THE BANKER: el campo de bolsas de monedas --------
## Las 8 bolsas del diseño del mapa (§4.8) viven en CoinBagTrap
## (valores en un solo lugar); este nivel solo las coloca y mueve
## su ciclo: pisar → atada (−40 % y ruido) → corte quieto con [E].
var _coin_bags: Array[CoinBagTrap] = []
var _attached_bag: CoinBagTrap = null

## El cuchillo de las trampas (DECISIÓN de Sr. Stone 2026-12-20):
## no se lleva encima; al caer alguien en una bolsa aparece en el
## punto más lejano del mapa (por ruta) y sin él no se corta. El
## sistema vive en TrapKnifeSystem; este nivel solo lo crea, lo
## cicla y le pregunta si el jugador lleva la hoja al cortar.
var _knife_system: TrapKnifeSystem = null

## --- Paso 4 · LA APARICIÓN DE THE BANKER (OPCIÓN A) --------
## La presentación guionizada de ≈42 s en la Zona J (OPCIÓN A
## aprobada por Sr. Stone el 2026-12-20) vive en
## BankerPresentation (guion, valores y reglas en un solo
## lugar); este nivel solo la crea, le pasa el contexto (el
## jugador, el bus de sonido, el rótulo de su puerta), le
## avisa de los dos canales que no son suyos (un nodo tocado
## la arma; una bolsa pisada es su variante (c)) y mueve su
## ciclo en el tick de sistemas. Entidad escénica: no toca la
## FSM del Banco ni el estado del bloque.
var _banker_presentation: BankerPresentation = null

## --- Etapa 2 · la capa de vigilancia: sensores de suelo -------
## Las 5 zonas del diseño (§4.5) viven en FloorSensor (valores en
## un solo lugar); el nivel las coloca y mueve su ciclo: cruzar
## de pie registra un paso en el Director, agachado no; la
## consola de cada zona la desactiva en 4 s agachado, y la
## quietud de 60 s cerca despierta al sensor dormido.
var _floor_sensors: Array[FloorSensor] = []

## --- Etapa 2 · T3: los racks derribables -----------------------
## Los racks (4 del diseño §4.3 + R5/R6 del mínimo M4 del
## estudio de cobertura) viven en ChaseRack (valores en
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
## EN EL 001 SON SOLO VISUALES (regla de Sr. Stone,
## 2026-12-20): el killer del bloque es THE BANKER y las
## cámaras solo detectan/alertan con THE WATCHER y THE
## TECHNOCRAT. Aquí quedan como aspecto del edificio: el
## nivel las coloca con functional = false vía el interruptor
## de ShellCamera y su ciclo de observación es inerte.
var _shell_cameras: Array[ShellCamera] = []

## --- Etapa 2 · el tránsito por conductos ----------------------
## Los 2 enlaces del diseño (§4.2) viven en DuctLink (valores
## en un solo lugar); el nivel los coloca y mueve su ciclo:
## agachado junto a una boca, [E] entra → gateo lento con
## ocultación total (el Banco no cabe) → salida por la otra
## boca, agachado, en la otra zona. Las bocas ya llevan su
## zona de sensor (FloorSensor): entrar/salir de pie deja el
## paso registrado; el tránsito en sí no revela a nadie — el
## ruido de entrada/salida sale EN LA BOCA, nunca dentro.
var _ducts: Array[DuctLink] = []
var _active_duct: DuctLink = null

## --- Etapa 2 · el Guardian de la esclusa: RETIRADO -----------
## La cobertura rotativa del Guardian en la Zona K se retira
## del nivel (decisión de Sr. Stone, 2026-12-20,
## DECISION-DRONES-DEL-WATCHER-2026-12-20.md): los drones
## son el poder de The Watcher (bloques 004–006), no entorno
## del banco. El cuerpo GuardianDrone y su espera rotativa
## se conservan intactos en scripts/drones/ para su tramo.

## --- Etapa 2 · el punto de extracción y la fase de presión ---
## El sistema ExtractionGate (valores en un solo lugar) gobierna
## el cierre del bloque (§4.9/§5.6): este nivel NO se completa
## en el portal — el portal da a la esclusa de K y el cierre es
## el punto de extracción (+50, 0), activo solo con el código
## reconstruido. Sus dos momentos de presión: al completarse el
## último nodo, el Banco entra en SEARCH sostenido sobre el
## sector de la salida; al iniciarse la reconstrucción, UNA
## escalada de contención sella la puerta F<->J. Sin
## temporizador de muerte.
var _extraction: ExtractionGate = null

## --- Etapa 4 · LOS HALLAZGOS: las 5 piezas de LA HALVIN-GUN --
## El sistema HalvinPieces (valores y colocación en un solo
## lugar) coloca las 5 piezas en sus escondites aprobados
## (propuesta de Sr. Stone, 2026-12-20): taller de C, armario
## de D, bombas de I, casilleros de L, Ledger de J — cada una
## con su coste distinto y la señal única (destello cálido de
## cerca). Este nivel las registra al verse, concede el
## componente a Frankenstein al recogerse, vuelca el registro
## en la rueda y retiene la salida de la esclusa si quedan
## piezas sin recoger (aviso + confirmación deliberada).
var _halvin_pieces: HalvinPieces = null
## El aviso de la esclusa ya se mostró: la segunda acción
## deliberada (tecla junto al punto o reentrada) confirma.
var _departure_warned := false

## --- Etapa 3 · EL JUGADOR: el arsenal y la PEACEMAKER inicial --
## El sistema ArsenalSystem (valores en un solo lugar) lleva el
## inventario del bloque: en el 001 la PEACEMAKER es equipo
## INICIAL con 2 cartuchos y SIN reserva (decisión de Sr. Stone,
## 2026-12-19) — no se recoge del suelo como en el 011: se lleva
## puesta desde la entrada y se dispara con [V] (weapon_fire),
## con su ruido extremo de siempre y jamás contra el Banco.
## GHOST nace bloqueada en la rueda (se encuentra) y LA
## HALVIN-GUN sin construir (se ensambla en el taller).
var _arsenal: ArsenalSystem = null
var _peacemaker: Node = null

## --- Disparos al mundo (decisión de Sr. Stone, 2026-12-20) ---
## DECISION-DISPAROS-MUNDO-001: las cámaras y las cadenas son
## blanco de la PEACEMAKER (FoundWeapon los resuelve por el
## grupo «shootable_world») y LA BALA DORADA — hallazgo único
## en la Tesorería — ciega al Banco 7 s si el disparo lo alcanza.
## Los gabinetes de cadena se instancian desde ChainLock.LOCKS_001
## y la bala desde GoldenBulletPickup.POSITION_001: los valores
## viven en sus sistemas, aquí solo se colocan y se escuchan.
var _golden_bullet: GoldenBulletPickup = null
var _chain_locks: Array = []
## Radio de recogida de la bala dorada: el de la casa (1,3 m,
## el de las piezas de LA HALVIN-GUN) — recoger es deliberado.
const GOLDEN_COLLECT_RANGE := 1.3
## --- Paso 4 · MISS BUNNY: la anfitriona del umbral ----------
## Su recepción en la Zona H es parte de completar el bloque
## (GDD §3L y su guion cerrado del 2026-12-19): está EN PERSONA
## en el punto MissBunnyReception de la escena (0, +30,5), tras
## su telón rojo, y su bienvenida se registra aquí al terminar.
## Su presencia en la salida (la Esclusa de la Zona K) es el
## siguiente paso declarado de su construcción — la directiva
## de entrada y salida no cambia la lógica de extracción.
var _miss_bunny: MissBunny = null
var bunny_reception_done := false

## --- Cinco computadoras: el sistema de descifrado y su panel ---
## El DecryptionSystem (valores en un solo lugar) registra las
## pistas del sistema HÍBRIDO a medida que cada terminal se
## completa, y el CryptoInventory las presenta organizadas en el
## HUD (en el mundo las muestra cada terminal; en el inventario
## quedan ordenadas por la cadena). La contraseña maestra solo
## se deriva con las cinco pistas: el panel la muestra al
## completarse la cadena y la Esclusa la exige fragmento a
## fragmento (vía _ordered_fragments()).
var _decryption: DecryptionSystem = null
var _crypto_inventory: CryptoInventory = null


func _uses_extraction_gate() -> bool:
	return true


func _register_level_systems() -> void:
	_decryption = DecryptionSystem.new()
	_crypto_inventory = CryptoInventory.new()
	_crypto_inventory.name = "CryptoInventory"
	add_child(_crypto_inventory)
	var hud_node := get_node_or_null("HUD") as CanvasLayer
	if hud_node:
		_crypto_inventory.setup(hud_node, _decryption)
	_arsenal = ArsenalSystem.new()
	_arsenal.apply_starting_loadout_001()
	# LA HALVIN-GUN sobre el arsenal (Etapa 3): el cuerpo sigue
	# siendo el Frankenstein del jugador (BaseLevel lo localiza
	# como _frank); al ENSAMBLARLA, su señal assembled desbloquea
	# la pieza «halvin» en el ArsenalSystem del 001, para que la
	# rueda la pueda seleccionar y su foto vuelque el estado vivo
	# (combustible y carga). Sin ensamblar, sigue bloqueada.
	if _frank != null:
		if not _frank.assembled.is_connected(_on_halvin_assembled):
			_frank.assembled.connect(_on_halvin_assembled)
		_sync_halvin_arsenal()
	_peacemaker = Node3D.new()
	_peacemaker.name = "PeacemakerWeapon"
	_peacemaker.set_script(load("res://scripts/items/found_weapon.gd"))
	add_child(_peacemaker)
	_peacemaker.setup("peacemaker", ArsenalSystem.PEACEMAKER_START_RESERVE)
	_extraction = ExtractionGate.new()
	_extraction.name = "ExtractionGate"
	add_child(_extraction)
	_extraction.bind_gate(get_node_or_null("ExtractionPoint") as Node3D)
	for link_data in DuctLink.LINKS_001:
		var duct := DuctLink.new()
		duct.link_id = String(link_data["id"])
		duct.mouth_a = link_data["mouth_a"]
		duct.mouth_b = link_data["mouth_b"]
		duct.name = "DuctLink_" + duct.link_id
		duct.position = duct.midpoint()
		duct.transit_started.connect(_on_duct_started)
		duct.transit_completed.connect(_on_duct_completed)
		add_child(duct)
		_ducts.append(duct)
	for cam_data in ShellCamera.CAMERAS_001:
		var cam := ShellCamera.new()
		cam.camera_id = String(cam_data["id"])
		cam.functional = ShellCamera.cameras_functional_for(
			STRETCH_KILLER_ID)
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
	# El cuchillo de las trampas: vigila el campo ya colocado —
	# aparece al dispararse una bolsa y se retira al cortarla.
	_knife_system = TrapKnifeSystem.new()
	_knife_system.name = "TrapKnifeSystem"
	add_child(_knife_system)
	_knife_system.setup(_player)
	_knife_system.watch_traps(_coin_bags)
	# La aparición de THE BANKER (OPCIÓN A): su sistema crea
	# la puerta articulada con su bloqueo, adopta el rótulo
	# BITCOIN de la puerta y deja el cuerpo en su despacho.
	# El detonante se arma con el primer nodo tocado: la señal
	# hacking_started de cada terminal la alimenta.
	_banker_presentation = BankerPresentation.new()
	_banker_presentation.name = "BankerPresentation"
	add_child(_banker_presentation)
	_banker_presentation.setup(_player, _sound,
		get_node_or_null("VaultDoorLabel"))
	_banker_presentation.line_spoken.connect(_on_banker_line_spoken)
	for n in get_tree().get_nodes_in_group("bitcoin_nodes"):
		if n.has_signal("hacking_started"):
			n.hacking_started.connect(_on_banker_node_touched)
	# Etapa 4: las 5 piezas de LA HALVIN-GUN en sus escondites.
	_halvin_pieces = HalvinPieces.new()
	_halvin_pieces.name = "HalvinPieces"
	add_child(_halvin_pieces)
	_halvin_pieces.setup(_player)
	_halvin_pieces.piece_seen.connect(_on_halvin_piece_seen)
	_halvin_pieces.piece_collected.connect(_on_halvin_piece_collected)
	# Disparos al mundo (2026-12-20): LA BALA DORADA en su caja
	# fuerte de la Tesorería y los dos gabinetes de cadena.
	_golden_bullet = GoldenBulletPickup.new()
	_golden_bullet.name = "GoldenBullet"
	_golden_bullet.position = GoldenBulletPickup.POSITION_001
	add_child(_golden_bullet)
	for lock_data in ChainLock.LOCKS_001:
		var lock := ChainLock.new()
		lock.lock_id = String(lock_data["id"])
		lock.shells_inside = int(lock_data["shells"])
		lock.name = "ChainLock_" + lock.lock_id
		lock.position = lock_data["center"]
		lock.rotation.y = float(lock_data["facing"])
		lock.broken.connect(_on_chain_broken)
		add_child(lock)
		_chain_locks.append(lock)
	# Paso 4: MISS BUNNY en su punto de recepción. El marcador
	# de la escena fija su sitio y ella mira hacia el muelle
	# del que llega el jugador (su frente local es +Z y el
	# spawn está a +Z de ella: sin rotación ya lo encara).
	_miss_bunny = MissBunny.new()
	_miss_bunny.name = "MissBunny"
	var bunny_marker := get_node_or_null("MissBunnyReception") as Node3D
	if bunny_marker:
		_miss_bunny.position = bunny_marker.position
	_miss_bunny.line_spoken.connect(_on_bunny_line)
	_miss_bunny.reception_completed.connect(_on_bunny_reception_completed)
	add_child(_miss_bunny)


## Las líneas de Miss Bunny van a la línea de mensajes del HUD
## con su nombre; los susurros duran más en pantalla porque son
## los datos del bloque (guion §10.4: la información se oye —
## y se lee — con claridad total).
func _on_bunny_line(text: String, whisper: bool) -> void:
	_show_message("MISS BUNNY: " + text, 7.0 if whisper else 5.5)


## La recepción cumplida queda registrada: sin ella el bloque
## no se da por terminado (GDD §3L).
func _on_bunny_reception_completed() -> void:
	bunny_reception_done = true


func _tick_level_systems(delta: float) -> void:
	if _player == null:
		return
	if _peacemaker != null:
		_peacemaker.global_position = _player.global_position
	if _extraction != null:
		_extraction.tick(delta)
	if _halvin_pieces != null:
		_halvin_pieces.tick(delta)
	if _knife_system != null:
		_knife_system.tick(delta)
	if _golden_bullet != null:
		_golden_bullet.tick(delta, _player)
	if _banker_presentation != null:
		# La escena es del mundo: corre aunque el jugador esté
		# en un conducto o cortando una bolsa — por eso va
		# antes de los retornos tempranos del tick.
		_banker_presentation.tick(delta,
			Input.is_action_pressed("interact"), _attached_bag != null)
	_tick_departure_confirmation()
	if _active_duct != null:
		# Gateando: el resto de sistemas del nivel espera — el
		# jugador no está en ninguna zona transitable, está en
		# el vano. Al completarse, la señal coloca la salida.
		_active_duct.transit_tick(delta)
		return
	for rack in _chase_racks:
		rack.break_tick(delta, _bank)
	_tick_floor_sensors(delta)
	_tick_ledger_terminals(delta)
	_tick_shell_cameras(delta)
	if _attached_bag != null:
		# Cortar exige quedarse quieto y expuesto con la hoja en
		# la mano ([E] sostenido); moverse pierde el progreso. Y
		# exige LA HOJA: sin el cuchillo (TrapKnifeSystem) no hay
		# corte posible — hay que ir a por él, cojeando, o que un
		# compañero lo traiga (DECISIÓN 2026-12-20).
		var flat_speed := Vector2(_player.velocity.x,
			_player.velocity.z).length()
		if flat_speed < 0.1 and Input.is_action_pressed("interact"):
			_attached_bag.cut_tick(delta, false,
				_knife_system != null
				and _knife_system.is_held_by(_player))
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


## Etapa 4: recoger una pieza de LA HALVIN-GUN va en el gancho
## FIRST de la cadena — antes que los recogibles comunes y las
## estaciones: llegar al mueble de un escondite y pulsar [E] es
## primero la pieza (la estación del taller sigue a un segundo
## [E], ya sin la pieza en medio). La concesión del componente
## la hace _on_halvin_piece_collected al escuchar la señal.
func _try_level_interact_first() -> bool:
	if _player == null:
		return false
	if _halvin_pieces != null:
		var piece_id := _halvin_pieces.nearest_collectable(
			_player.global_position)
		if piece_id != "":
			return _halvin_pieces.collect(piece_id)
	# LA BALA DORADA (2026-12-20): el otro hallazgo del bloque
	# en este mismo gancho — llegar a la caja fuerte de la
	# Tesorería y pulsar [E] la recoge, deliberadamente.
	if _golden_bullet != null and not _golden_bullet.collected:
		if _player.global_position.distance_to(
				_golden_bullet.global_position) <= GOLDEN_COLLECT_RANGE:
			return _collect_golden_bullet()
	return false


## La bala dorada se recoge: pasa al arsenal como munición
## especial separada (no toca la recámara ni los cartuchos),
## la telemetría lo anota y el mensaje enseña su uso una vez.
func _collect_golden_bullet() -> bool:
	if _golden_bullet == null or not _golden_bullet.collect():
		return false
	if _arsenal != null:
		_arsenal.grant_golden_bullet()
	Telemetry.record("golden_bullet_collected", {"id": "bala_dorada"})
	_emit_noise("pickup", _golden_bullet.global_position, 0.25)
	_show_message("LA BALA DORADA: una sola. Cárgala desde la rueda del arsenal — si el disparo alcanza al Banco, lo ciega 7 s (no te ve; sí te oye).", 5.0)
	return true


## Una cadena se rompió de un disparo: el gabinete queda
## abierto para siempre y su contenido entra en el flujo común
## de recogida del nivel. La telemetría lo registra aquí; el
## ruido ya lo hizo el propio disparo.
func _on_chain_broken(lock: ChainLock) -> void:
	Telemetry.record("chain_broken", {"id": lock.lock_id})
	lock.reveal_content()
	var content := lock.content_pickup()
	if content != null and not _pickups.has(content):
		_pickups.append(content)


## Recogida propia del 001: los cartuchos de los gabinetes de
## cadena (kind «shells») van a la RESERVA de la PEACEMAKER;
## el resto de recogibles sigue el camino común de la base.
func _collect_pickup(pickup: Node3D) -> void:
	if String(pickup.get("item_kind")) == "shells":
		if not pickup.collect():
			return
		_emit_noise("pickup", pickup.global_position, 0.25)
		var amount := int(pickup.get("shells_amount"))
		if _peacemaker != null and _peacemaker.has_method("add_reserve"):
			_peacemaker.add_reserve(amount)
		Telemetry.record("shells_collected", {"amount": amount})
		_show_message("Cartuchos de PEACEMAKER: +%d de reserva." % amount, 3.0)
		_update_objective()
		return
	super(pickup)


## La pieza entró en el registro como VISTA (distancia y línea
## de visión reales, canal justo del sistema): se anota y se
## dice una sola vez — el registro la guarda con su zona.
func _on_halvin_piece_seen(piece_id: String) -> void:
	Telemetry.record("halvin_piece_seen", {
		"id": piece_id, "zone": _halvin_pieces.zone_of(piece_id)})
	_show_message("Pieza vista: %s — %s. El registro la anota como VISTA: queda por recoger." % [
		_halvin_pieces.name_of(piece_id),
		_halvin_pieces.zone_of(piece_id)], 4.0)


## La pieza se recogió: el componente pasa a Frankenstein por
## el camino de siempre, la telemetría lo anota y el objetivo
## se refresca (PIEZAS n/5 sale del conteo de Frankenstein).
func _on_halvin_piece_collected(piece_id: String) -> void:
	if _frank != null:
		_frank.collect_component(piece_id)
	Telemetry.record("halvin_piece_collected", {
		"id": piece_id, "zone": _halvin_pieces.zone_of(piece_id)})
	var msg := "Pieza de LA HALVIN-GUN: %s (%d/5) — recogida en %s." % [
		_halvin_pieces.name_of(piece_id),
		_halvin_pieces.collected_count(),
		_halvin_pieces.zone_of(piece_id)]
	if _halvin_pieces.all_collected():
		msg += " Ya están las 5: ensambla LA HALVIN-GUN en el TALLER (oeste)."
	_show_message(msg, 4.5)
	_update_objective()


## Derribar un rack es herramienta de huida: va en el gancho
## mid de la cadena de interacción, en la misma posición que
## la guía manda (tras las estaciones, antes de las puertas de
## persecución, que son la otra herramienta de huida).
func _try_level_interact_mid() -> bool:
	var rack := _nearest_usable_rack()
	if rack != null:
		# La señal `dropped` del rack ya llama a _on_rack_dropped
		# (ruido, telemetría y mensaje): aquí no se duplica.
		rack.try_drop(_player.global_position, _bank)
		return true
	# Conductos (§4.2): agachado junto a una boca, [E] entra en
	# el tránsito. De pie no cabe — sin agacharse no hay entrada
	# y la interacción sigue su cadena normal.
	var duct := _usable_duct()
	if duct == null:
		return false
	# La señal `transit_started` ya llama a _on_duct_started
	# (posición en el vano, estado del jugador, telemetría,
	# ruido en la boca y mensaje): aquí no se duplica.
	duct.start_transit(_player.global_position,
		bool(_player.get("is_crouching")))
	return true


## El enlace de conducto usable ahora: libre, con el jugador
## agachado junto a una de sus bocas. (Nombre sin el prefijo
## de los candidatos comunes a propósito: la entrada al
## conducto no altera el orden dorado de _try_interact — vive
## al final del gancho mid, tras los racks.)
func _usable_duct() -> DuctLink:
	if _player == null or _active_duct != null:
		return null
	if not bool(_player.get("is_crouching")):
		return null
	for duct in _ducts:
		if duct.can_enter(_player.global_position, true):
			return duct
	return null


## Algún enlace con boca junto al jugador (para el aviso,
## entre o no agachado).
func _duct_in_range() -> DuctLink:
	if _player == null or _active_duct != null:
		return null
	for duct in _ducts:
		if duct.is_at_mouth(_player.global_position):
			return duct
	return null


func _on_duct_started(duct: DuctLink) -> void:
	_active_duct = duct
	# El jugador desaparece DENTRO del vano: su posición pasa a
	# ser el punto intermedio del conducto, donde el cuerpo del
	# Banco no cabe, con ocultación total y en silencio.
	_player.global_position = Vector3(duct.midpoint().x,
		_player.global_position.y, duct.midpoint().z)
	if _player.has_method("enter_duct"):
		_player.enter_duct()
	Telemetry.record("duct_enter", {"id": duct.link_id})
	if _director != null and _sound != null \
			and _director.has_method("register_zone_activity"):
		_director.register_zone_activity(
			_sound.zone_at(duct.entry_mouth))
	# El ruido sale EN LA BOCA de entrada (diseño de sonido §L:
	# el tubo delata el tránsito en sus bocas, sin posición
	# clara entre ellas) — nunca en la posición del jugador.
	_emit_noise("crouch", duct.entry_mouth, 0.1)
	_show_message("Entras en el conducto %s. El Banco Central no cabe aquí: gateas en silencio (%.0f s)." % [duct.link_id, duct.transit_duration], 4.0)


func _on_duct_completed(duct: DuctLink) -> void:
	_active_duct = null
	# Salida por la otra boca, agachado (la postura con la que
	# se entró: el jugador sigue agachado si mantiene la tecla;
	# la posición de salida es la boca, en la otra zona).
	_player.global_position = Vector3(duct.exit_mouth.x,
		_player.global_position.y, duct.exit_mouth.z)
	if _player.has_method("exit_duct"):
		_player.exit_duct()
	Telemetry.record("duct_exit", {"id": duct.link_id})
	if _director != null and _sound != null \
			and _director.has_method("register_zone_activity"):
		_director.register_zone_activity(
			_sound.zone_at(duct.exit_mouth))
	_emit_noise("crouch", duct.exit_mouth, 0.1)
	_show_message("Sales del conducto %s. Otra zona — y la boca registró el sitio de salida." % duct.link_id, 3.5)


## Un terminal empezó a hackearse: es el «nodo tocado» que
## arma el detonante de la aparición del Banquero.
func _on_banker_node_touched(_node: Node) -> void:
	if _banker_presentation != null:
		_banker_presentation.notify_node_touched()


## La frase de cobrador de la aparición (su anotación en la
## cuenta) se lee en el canal de mensajes del nivel.
func _on_banker_line_spoken(text: String) -> void:
	_show_message("THE BANKER: «%s»" % text, 4.5)


## Cada terminal completado registra su pista en el sistema
## híbrido y refresca el inventario criptográfico del HUD. El
## mensaje de la base («fragmento del código») sale un instante
## antes en el mismo marco; este mensaje lo sustituye con la
## lectura híbrida completa: qué clase de pista es, cómo se lee
## en el mundo y cómo queda guardada en el inventario.
func _on_node_completed_level(node_id: String) -> void:
	# Un nodo completado también es un nodo tocado: la
	# aparición del Banquero queda armada (su detonante).
	if _banker_presentation != null:
		_banker_presentation.notify_node_touched()
	if _decryption == null:
		return
	var clue := _decryption.complete_terminal(node_id)
	if clue.is_empty():
		return
	Telemetry.record("clue_registered", {
		"id": node_id, "clue": String(clue["clue_kind"])})
	if _crypto_inventory != null:
		_crypto_inventory.refresh()
	var count := _decryption.completed_count()
	var total := DecryptionSystem.terminal_count()
	match String(clue["clue_kind"]):
		DecryptionSystem.CLUE_ORDER:
			_show_message("INVENTARIO CRIPTOGRÁFICO (%d/%d): la RED fija el ORDEN de la cadena — B → D → F → J → I — y entrega su pieza: %s." % [count, total, String(clue["piece"])], 6.0)
		DecryptionSystem.CLUE_TRANSFORM:
			_show_message("INVENTARIO CRIPTOGRÁFICO (%d/%d): en el mundo la pieza se lee «%s»; la señal llega INVERTIDA y el inventario la guarda como «%s»." % [count, total, String(clue["world_piece"]), String(clue["piece"])], 6.0)
		_:
			_show_message("INVENTARIO CRIPTOGRÁFICO (%d/%d): pieza %s registrada — %s." % [count, total, String(clue["piece"]), String(clue["kind"])], 5.0)


## Momento 1 de la fase de presión (§4.9): con el último nodo
## completado, el Banco pasa a SEARCH SOSTENIDO sobre el sector
## de la salida — el portal, un sector que el Banco conoce por
## su propio mapa, nunca la posición del jugador.
func _on_code_ready_level() -> void:
	if _extraction == null or _extraction.pressure_started:
		return
	_extraction.pressure_started = true
	if _bank != null and _bank.has_method("begin_sustained_search"):
		_bank.begin_sustained_search(ExtractionGate.EXIT_SECTOR_POSITION)
	Telemetry.record("pressure_search", {"sector": "salida"})
	_show_message("Con el último nodo, el Banco Central pasa a BUSCAR sin descanso sobre el sector de la salida. La presión sube: no hay reloj, hay vigilancia.", 5.0)


## Momento 2 (§4.9): al INICIARSE la reconstrucción, el Director
## ejecuta UNA escalada de contención — sella la puerta de la
## cáscara F<->J (nunca la esclusa ni sus dos accesos).
func _on_final_reconstruction_started_level() -> void:
	if _extraction == null or _extraction.escalation_done:
		return
	var door := get_node_or_null("SealableDoorFJ") as ChaseDoor
	if not _extraction.seal_door(door):
		return
	Telemetry.record("pressure_escalation",
		{"door": ExtractionGate.SEALED_DOOR_ID})
	_show_message("CONTENCIÓN: el Banco sella la puerta del Archivo. La esclusa conserva sus dos accesos: el portal y la antesala.", 5.0)


## Etapa 4 · la retención de la esclusa (propuesta aprobada):
## con la salida abierta y piezas SIN recoger, la primera
## llegada al punto de extracción NO completa el bloque: se
## muestra el aviso del registro (qué queda, dónde se vio lo
## visto, cuántas faltan por localizar — nunca el mapa de lo
## no visto) y la salida queda retenida. La confirmación es
## una SEGUNDA acción deliberada: pulsar [E] junto al punto
## (ver _tick_departure_confirmation) o entrar de nuevo en la
## zona tras el aviso. Con las 5 recogidas, no hay retención.
func _extraction_departure_blocked() -> bool:
	if _halvin_pieces == null or _extraction == null or not _exit_open:
		return false
	if _halvin_pieces.all_collected() or _extraction.departure_confirmed:
		return false
	if _departure_warned:
		_extraction.confirm_departure()
		Telemetry.record("extraction_departure_confirmed",
			{"via": "reentrada"})
		return false
	_departure_warned = true
	var rep := _halvin_pieces.missing_report()
	Telemetry.record("extraction_departure_warned", {
		"vistas": (rep["seen"] as Array).size(),
		"sin_localizar": int(rep["unseen_count"])})
	_show_message(_halvin_pieces.warning_text(), 9.0)
	return true


## La confirmación por tecla: avisado y junto al punto de
## extracción, [E] confirma la salida y el cierre sigue su
## curso normal (la extracción completa en _finish_escape).
func _tick_departure_confirmation() -> void:
	if not _departure_warned or _finished or _extraction == null:
		return
	if _extraction.departure_confirmed or _player == null:
		return
	# A mitad de un salto de ventana no se confirma nada: el
	# jugador está comprometido hasta aterrizar.
	if bool(_player.get("is_vaulting")):
		return
	if _player.global_position.distance_to(
			ExtractionGate.DESIGN_POSITION) > 3.5:
		return
	if Input.is_action_just_pressed("interact"):
		_extraction.confirm_departure()
		Telemetry.record("extraction_departure_confirmed",
			{"via": "tecla"})
		_show_message("Sales sin todas las piezas de LA HALVIN-GUN. El registro conserva cuáles quedaron vistas.", 4.0)
		_finish_escape()


## La salida se abrió: la extracción se ACTIVA (su puerta se
## abre en el tick del sistema y su resplandor se enciende).
## Cruzar el portal ya no basta: hay que cruzar la esclusa
## hasta el punto de extracción.
func _on_exit_opened_level() -> void:
	if _extraction != null and _extraction.activate():
		Telemetry.record("extraction_active", {})
		_show_message("CÓDIGO RECONSTRUIDO: el portal da a la ESCLUSA. Cruza la esclusa hasta el punto de EXTRACCIÓN del muro este.", 6.0)


func _extra_prompts() -> String:
	# Etapa 4: la confirmación de salida retenida manda junto
	# al punto de extracción; recoger una pieza manda en su
	# mueble. Ambos prompts van antes que los de la Etapa 2.
	if _departure_warned and _extraction != null \
			and not _extraction.departure_confirmed \
			and _player != null \
			and _player.global_position.distance_to(
				ExtractionGate.DESIGN_POSITION) <= 3.5:
		return "[E] Salir igualmente — quedan piezas de LA HALVIN-GUN sin recoger"
	if _halvin_pieces != null and _player != null:
		var pid := _halvin_pieces.nearest_collectable(
			_player.global_position)
		if pid != "":
			return "[E] Recoger: %s" % _halvin_pieces.name_of(pid)
	var term := _nearest_usable_terminal()
	if term != null:
		return term.get_prompt()
	if _nearest_usable_rack() != null:
		return "[E] Derribar el rack"
	if _usable_duct() != null:
		return "[E] Entrar en el conducto (gateo lento, ocultación total)"
	if _duct_in_range() != null:
		return "Conducto: agáchate para entrar — de pie no cabes"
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
	# Si la aparición del Banquero está en curso, la bolsa
	# pisada es su canal declarado: la variante (c).
	if _banker_presentation != null:
		_banker_presentation.notify_bag_triggered(trap.global_position)
	if _director != null and _sound != null \
			and _director.has_method("register_zone_activity"):
		_director.register_zone_activity(
			_sound.zone_at(trap.global_position))
	var knife_zone := ""
	if _knife_system != null:
		knife_zone = _knife_system.announce_zone(_player.global_position)
	if knife_zone != "":
		_show_message("¡Bolsa de monedas atada a tu pierna! −40 % de velocidad y ruido al moverte. El cuchillo para cortarla apareció en el punto más lejano: %s." % knife_zone, 6.0)
	else:
		_show_message("¡Bolsa de monedas atada a tu pierna! −40 % de velocidad y ruido al moverte. El cuchillo para cortarla apareció en el punto más lejano del mapa.", 6.0)
	_emit_noise("coin_bag", _player.global_position, 0.7)


func _on_coin_bag_cut_free(_body: Node3D) -> void:
	_attached_bag = null
	_show_message("Bolsa cortada. Pierna libre.", 3.0)


## Rueda radial del arsenal (Etapa 3): la foto sale del
## ArsenalSystem con el estado VIVO de cada cuerpo — munición de
## la PEACEMAKER, cargas del EMP y cadencia del FLIPPER — sin
## inventar conteos de lo que no se tiene (GHOST/HALVIN salen
## bloqueadas en su hueco, como manda el diseño de la rueda).
## LA HALVIN-GUN ensamblada = pieza «halvin» del arsenal: se
## concede una sola vez (grant es idempotente en la práctica:
## assembled solo se emite al ensamblar) y queda registrada en
## telemetría como momento del bloque.
func _on_halvin_assembled() -> void:
	_sync_halvin_arsenal()
	Telemetry.record("halvin_assembled", {})


func _sync_halvin_arsenal() -> void:
	if _arsenal == null or _frank == null:
		return
	if bool(_frank.get("is_assembled")):
		_arsenal.grant("halvin")


func _arsenal_snapshot() -> Array:
	if _arsenal == null:
		return []
	var live := {}
	if _frank:
		if bool(_frank.get("is_charging")):
			live["halvin"] = {"state": "CARGANDO %d%%" % int(round(
				float(_frank.get("charge_fraction")) * 100.0))}
		elif bool(_frank.get("is_assembled")):
			live["halvin"] = {"state": "FUEL %d" % int(
				_frank.get("scrap_fuel"))}
		else:
			# Sin ensamblar, la rueda muestra el registro de la
			# cacería (Etapa 4): cuántas van y en qué zonas se ha
			# VISTO alguna sin recoger — el registro en la rueda,
			# sin marcadores en el mundo para lo no visto.
			var st := "PIEZAS %d/5" % int(
				_frank.call("components_collected"))
			if _halvin_pieces != null:
				var seen_txt := _halvin_pieces.seen_zones_text()
				if seen_txt != "":
					st += " · VISTA: " + seen_txt
			live["halvin"] = {"state": st}
	if _peacemaker:
		live["peacemaker"] = {
			"ammo": int(_peacemaker.get("ammo_in_chamber")),
			"reserve": int(_peacemaker.get("reserve_ammo")),
		}
	if _emp:
		live["emp"] = {"charges": int(_emp.get("charges"))}
	if _flipper:
		live["flipper"] = {"state": "LISTO" if _flipper.can_use() else "EN CADENCIA"}
	return _arsenal.wheel_snapshot(live)


## La mano del Bloque 001 (decisión de Sr. Stone, 2026-12-21:
## apuntar con L2 es de las pistolas): hay pistola en la mano
## si la pieza seleccionada en la rueda es PEACEMAKER o GHOST
## y se tiene. Con LA BALA DORADA cargada la seleccionada ya
## es «peacemaker» (ArsenalSystem la carga en la pistola), así
## que la dorada también se apunta con la misma mano.
func _hand_is_pistol() -> bool:
	if _arsenal == null:
		return false
	return _arsenal.selected in ["peacemaker", "ghost"] \
		and _arsenal.has_piece(_arsenal.selected)


## Confirmación de la rueda: solo se puede seleccionar lo que se
## tiene (ArsenalSystem lo valida); avisar solo si cambia la pieza.
func _on_wheel_piece_selected(piece: String) -> void:
	if _arsenal == null:
		return
	var prev := _arsenal.selected
	if _arsenal.select_piece(piece) and piece != prev:
		_show_message("Arsenal: %s seleccionada." % piece.to_upper(), 1.5)


## Disparo de la PEACEMAKER inicial con [V] (acción weapon_fire),
## el mismo gesto que en los bloques donde se encuentra (008/011).
func _handle_level_input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_fire"):
		_try_peacemaker_fire()


## PEACEMAKER inicial (Etapa 3): sin blanco en rango no gasta
## cartucho; sin cartuchos y sin reserva, [V] lo dice y no pasa
## nada más. El disparo hace su ruido extremo por el Sound
## Manager, se registra en el Director y en telemetría, e
## incapacita drones/secuaces — jamás al Banco Central
## (FoundWeapon lo excluye por grupo). Desde 2026-12-20 el
## blanco válido incluye las cosas del mundo que responden a
## una bala: las cámaras y las cadenas de los gabinetes.
func _try_peacemaker_fire() -> void:
	if _arsenal == null or not _arsenal.has_piece("peacemaker"):
		return
	if _peacemaker == null or _finished:
		return
	if bool(_player.get("is_hiding")) or _active_node != null \
			or _final_puzzle != null:
		return
	if _peacemaker.is_reloading():
		return
	# Con LA BALA DORADA cargada manda su propio camino: la
	# bala especial es la carga y no depende de la recámara.
	if _arsenal.is_golden_loaded():
		_try_golden_fire()
		return
	if int(_peacemaker.get("ammo_in_chamber")) <= 0:
		if _peacemaker.start_reload():
			_show_message("PEACEMAKER: recargando...", 2.0)
		else:
			_show_message("PEACEMAKER sin munición: llevabas 2 cartuchos y no hay reserva en este bloque.", 2.5)
		return
	# MISS BUNNY (Paso 4): si el disparo va hacia ella, su ojo
	# lo traga (MISS-BUNNY-OJO-VORTICE-2026-12-20): el cartucho
	# se gasta y el disparo se oye en todo el bloque, pero ella
	# no recibe daño — la bala deja de existir en el vórtice.
	# Desde el segundo disparo, su línea llega por su señal.
	if _miss_bunny != null and _miss_bunny.is_shot_at_by(_player):
		_peacemaker.set("ammo_in_chamber", int(_peacemaker.get("ammo_in_chamber")) - 1)
		Telemetry.record("peacemaker_fire", {"target": "MissBunny"})
		_emit_noise("peacemaker", _player.global_position, 1.0)
		if _director and _director.has_method("register_weapon_use"):
			_director.register_weapon_use("peacemaker")
		_miss_bunny.swallow_projectile(_player.global_position)
		if _miss_bunny.shots_swallowed < 2:
			_show_message("El disparo se pierde dentro del ojo de Miss Bunny.", 3.0)
		return
	var target: Node3D = _peacemaker.fire()
	if target == null:
		_show_message("PEACEMAKER: ningún blanco en rango (12 m).", 2.0)
		return
	_register_shot_hit(target)


## Disparo con LA BALA DORADA cargada (decisión 2026-12-20):
## su blanco es EL BANCO — si está en rango (12 m), la bala se
## gasta y lo ciega 7 s, SOLO la vista. Sin el Banco en rango,
## la dorada vale como un disparo sobre el mundo (cámara,
## cadena, secuaz) y también se gasta; sin ningún blanco válido
## no se gasta, como el resto del sistema.
func _try_golden_fire() -> void:
	var range_m := 12.0
	if _peacemaker.has_method("spec"):
		range_m = float(_peacemaker.spec().get("range", 12.0))
	if _bank != null and _bank.has_method("apply_blind"):
		var d := _player.global_position.distance_to(
			_bank.global_position)
		if d <= range_m:
			_arsenal.consume_golden_bullet()
			_bank.apply_blind(ArsenalSystem.GOLDEN_BLIND_SECONDS)
			Telemetry.record("golden_blind", {
				"seconds": ArsenalSystem.GOLDEN_BLIND_SECONDS})
			Telemetry.record("peacemaker_fire", {
				"target": "Banco Central", "golden": true})
			_emit_noise("peacemaker", _player.global_position, 1.0)
			if _director and _director.has_method("register_weapon_use"):
				_director.register_weapon_use("peacemaker")
			_show_message("EL BANCO ESTÁ CIEGO: 7 s — no te ve; sí te oye. Muévete en silencio o corre.", 3.5)
			return
	var target: Node3D = _peacemaker.fire_special()
	if target == null:
		_show_message("BALA DORADA: ningún blanco en rango (12 m) — sigue cargada.", 2.0)
		return
	_arsenal.consume_golden_bullet()
	_register_shot_hit(target)


## Lo que todo disparo acertado deja registrado, sea con
## munición normal o con la dorada: telemetría del disparo, el
## ruido extremo que oye todo el bloque, el aprendizaje del
## Director y el mensaje según lo alcanzado.
func _register_shot_hit(target: Node3D) -> void:
	Telemetry.record("peacemaker_fire", {"target": String(target.name)})
	_emit_noise("peacemaker", _player.global_position, 1.0)
	if _director and _director.has_method("register_weapon_use"):
		_director.register_weapon_use("peacemaker")
	if target is ShellCamera:
		Telemetry.record("camera_destroyed", {
			"id": (target as ShellCamera).camera_id})
		_show_message("PEACEMAKER: cámara destruida. TODO el bloque oyó ese disparo.", 3.5)
	elif target is ChainLock:
		_show_message("PEACEMAKER: cadena rota — el gabinete queda abierto. TODO el bloque oyó ese disparo.", 3.5)
	else:
		_show_message("PEACEMAKER: %s incapacitado. TODO el bloque oyó ese disparo." % target.name, 3.5)
