extends CharacterBody3D
## CENTRAL BANK — antagonista híbrido (GDD §3D y §13).
##
## Una sola entidad con dos dimensiones: la digital (controla cámaras,
## puertas, drones y alarmas — se conecta vía señales y grupos) y la física
## (este cuerpo, que patrulla, investiga, busca y persigue).
##
## REGLA INNEGOCIABLE: nunca conoce mágicamente la posición del jugador.
## Solo actúa sobre `last_known_position`, que se actualiza únicamente por
## percepción propia (visión con línea de vista) o por eventos de sonido
## que le llegan a través de receive_sound().
##
## Máquina de estados finitos: PATROL / INVESTIGATE / SEARCH / CHASE /
## CONTAINMENT.

signal state_changed(new_state: State)
signal player_caught
signal security_protocol_requested

enum State {
	PATROL,
	INVESTIGATE,
	SEARCH,
	CHASE,
	CONTAINMENT,
}

## Velocidades de la fila «Banco Central» de la tabla aprobada
## («NUESTROS NÚMEROS» §7): patrulla 3,2 — debe poder evitarse con
## ruta y sigilo; su amenaza es la red, no las piernas —,
## investigación 3,8 — acercarse a mirar no es perseguir — y
## persecución 4,6 — la brecha íntegra de 0,6 m/s sobre el jugador
## que corre (4,0): en campo abierto alcanza, en los loops manda
## la arquitectura. (La clase 4,4 de THE BANKER es de SU cuerpo:
## Perception.BANKER_CLASS_SPEED; no se mezcla con esta fila.)
@export var patrol_speed := 3.2
@export var investigate_speed := 3.8
## Ajuste T5 (2026-12-20, con telemetría): 4,6 → 5,0. Medido en
## el 001: a 4,6 el jugador a esprint (6,0) abría los 18 m de
## vista en ~2 s y la persecución moría por distancia a los
## ~5 s (media 5,1 en 3 partidas; banda sana 8–45). A 5,0 la
## ventaja del esprint dura lo que dura la resistencia (~6 s)
## y luego el Banco recupera: la huida exige romper la línea de
## vista, no solo correr recto. Propuesta del plan §5, verificada
## por test_chase_tuning.
## RE-MEDICIÓN DEL PAQUETE DE ESCAPE (2026-12-20, sonda
## tools/probe_escape): el 5,0 era el parche de un modelo SIN
## ataque — con captura instantánea por contacto, la única
## presión posible era velocidad. Con el ataque DbD (lunge,
## recuperaciones, impulso del golpeado), la sonda midió los
## DOS lados a 5,0 y a 4,4: a 4,4 el caso del pilar NO vuelve
## (atasco 0,0 s; persecución 13,3 s — el lose_sight 6,0 y la
## inercia de rastro, que se quedan, son los que lo sostienen)
## y en campo abierto las persecuciones quedan en banda
## (10,0–19,2 s) sin que el jugador que camina reciba ni un
## golpe en los casos medidos (a 5,0 recibía el primero a los
## 10,4 s). Veredicto: se adopta la clase aprobada 4,4; el 5,0
## queda superado. Detalle: MEDICION-PAQUETE-ESCAPE-2026-12-20.
@export var chase_speed := 4.4
@export var search_speed := 3.8
## Distancia máxima a la que un sonido puede llegarle (antes de intensidad).
@export var hearing_range := 30.0
## Visión: distancia y semiángulo del cono visual, en grados.
@export var view_distance := 18.0
@export var view_angle_degrees := 55.0
## Segundos sin ver al jugador en CHASE antes de pasar a SEARCH.
## Ajuste T5 (2026-12-20, con telemetría): 3,0 → 6,0. Medido en
## el 001: la vista se rompe por la arquitectura a los ~2 s de
## huida y con 3,0 la persecución moría siempre a los ~5 s
## (media 5,1 en 3 partidas; banda sana 8–45) sin darle al Banco
## tiempo de rodear el obstáculo que rompió la vista ni al
## jugador la tensión de una caza que continúa tras el primer
## quiebre. Con 6,0 el Banco persigue la última posición
## conocida y su inercia (empuje T5) durante una ventana real
## de rodeo; si no reaviva el rastro, pasa a SEARCH igual.
@export var lose_sight_time := 6.0
## Segundos de búsqueda en SEARCH antes de volver a PATROL.
@export var search_duration := 8.0
## Distancia a la que captura al jugador.
@export var catch_distance := 1.6
## Puntos de patrulla (nodos del escenario, en orden cíclico).
@export var patrol_points: Array[Node3D] = []

var current_state: State = State.PATROL
var last_known_position := Vector3.ZERO
var suspicion := 0.0

## Modificadores del Threat Director activo (GDD §5): los fija el nivel
## con apply_director_modifiers(); por defecto son neutros (1.0 / 0).
var hearing_multiplier := 1.0
var view_multiplier := 1.0
var patrol_speed_multiplier := 1.0
var search_duration_bonus := 0.0
var _inspect_position := Vector3.ZERO
var _has_inspect_target := false
var _inspect_done := false
var _guard_position := Vector3.ZERO
var _has_guard_target := false
var _guard_cooldown := 0.0
## Habitaciones diferenciadas (Protocol Loop fase 4, GDD §3I): la
## sala en la que está el Banco condiciona su velocidad y su visión
## (racks que frenan giros, pasillos oscuros, agua). Los fija el nivel.
var room_speed_multiplier := 1.0
var room_view_multiplier := 1.0
# Protocol Loop fase 3: intercepción de la ventana favorita (GDD §3I).
var _intercept_position := Vector3.ZERO
var _intercept_window_position := Vector3.ZERO
var _has_intercept_target := false
var _intercept_cooldown := 0.0
## Racks derribables (Etapa 2 del Bloque 001, §4.3): aturdimiento
## al caerle un rack pegado y retención mientras rompe un rack
## caído. Mientras dura cualquiera de los dos, el Banco no se
## mueve, no percibe y no captura: está ocupado con el rack.
var _stun_left := 0.0
var _hold_left := 0.0

## --- Vault de ventana del killer (dictado de Sr. Stone,
## 2026-12-21; REGLAS-TRAVESIA-Y-AGACHARSE-2026-12-21 §1.3) ----
## El killer TAMBIÉN cruza las ventanas de vault, como en Dead
## by Daylight, pero a SU tiempo: 1,7 s (constantes universales
## DbD: «Saltar una ventana (el killer): 1.7 s»). Esto SUSTITUYE
## la regla anterior de la VaultWindow («el Banco no puede
## saltarla: debe rodear»): la ventaja del loop pasa a ser el
## TIEMPO — el jugador cruza en 0,5–1,5 s y el killer en 1,7 s —
## más el coste de resistencia del jugador como freno anti-loop.
## Durante el vault el killer está comprometido con el cruce:
## no ataca, no percibe y no navega; una vez empezado, el vault
## se completa aunque el estado cambie a mitad. El killer NO
## brinca (§1.4 del documento de reglas, interpretación de
## trabajo): su travesía es caminar, rodear o este vault.
const KILLER_VAULT_DURATION := 1.7
## Altura del arco: la misma del vault del jugador; con el
## origen del Banco a 1,15 m (su cápsula mide 2,3 m), la base
## libra la barrera de 1,05 m al pasar por el plano del vano.
const KILLER_VAULT_ARC_HEIGHT := 1.1
## Distancia máxima a la ventana para iniciar el vault, y
## margen de alineación con el vano a lo largo del muro.
const KILLER_VAULT_TRIGGER_DISTANCE := 3.0
const KILLER_VAULT_ALIGN_MARGIN := 0.6
var is_vaulting := false
## Duración del vault del killer (la lee la prueba del vault).
var vault_duration := KILLER_VAULT_DURATION
var _vault_from := Vector3.ZERO
var _vault_to := Vector3.ZERO
var _vault_elapsed := 0.0


## Progreso del vault del killer (0..1; 0 si no hay vault).
func vault_progress() -> float:
	if not is_vaulting:
		return 0.0
	return clampf(_vault_elapsed / KILLER_VAULT_DURATION, 0.0, 1.0)


## ¿Toca cruzar una ventana? Solo en persecución: el objetivo
## de la caza (la última posición conocida o su intercepción —
## nunca conocimiento mágico) está al otro lado de una ventana
## de vault y el Banco está junto a ella y alineado con su
## vano. Si alguna ventana cumple, inicia el vault hacia su
## aterrizaje validado y devuelve true.
func _try_begin_window_vault() -> bool:
	if current_state != State.CHASE:
		return false
	var target := get_chase_target()
	for w in get_tree().get_nodes_in_group("vault_windows"):
		var win := w as VaultWindow
		if win == null:
			continue
		if global_position.distance_to(win.global_position) \
				> KILLER_VAULT_TRIGGER_DISTANCE:
			continue
		var bank_side := 0.0
		var target_side := 0.0
		if win.cross_axis == "x":
			if absf(global_position.z - win.global_position.z) \
					> win.half_width + KILLER_VAULT_ALIGN_MARGIN:
				continue
			bank_side = signf(global_position.x
				- win.global_position.x)
			target_side = signf(target.x - win.global_position.x)
		else:
			if absf(global_position.x - win.global_position.x) \
					> win.half_width + KILLER_VAULT_ALIGN_MARGIN:
				continue
			bank_side = signf(global_position.z
				- win.global_position.z)
			target_side = signf(target.z - win.global_position.z)
		if bank_side == 0.0 or target_side == 0.0 \
				or bank_side == target_side:
			continue
		var dest := win.validated_cross_position(global_position)
		if dest == Vector3.INF:
			continue
		_vault_from = global_position
		_vault_to = dest
		_vault_elapsed = 0.0
		is_vaulting = true
		velocity = Vector3.ZERO
		Telemetry.record("bank_window_vault", {})
		return true
	return false


## Avance del vault del killer: trayectoria continua por el
## vano con el arco que libra la barrera, a 1,7 s — el cuerpo
## se conduce por frame, como el vault del jugador, sin
## teletransporte y sin ataque posible durante el cruce.
func _advance_window_vault(delta: float) -> void:
	_vault_elapsed += delta
	var t := clampf(_vault_elapsed / KILLER_VAULT_DURATION, 0.0, 1.0)
	var pos := _vault_from.lerp(_vault_to, t)
	pos.y = lerpf(_vault_from.y, _vault_to.y, t) \
		+ sin(PI * t) * KILLER_VAULT_ARC_HEIGHT
	global_position = pos
	velocity = Vector3.ZERO
	# El cuerpo mira hacia donde cruza.
	var flat := Vector2(_vault_to.x - _vault_from.x,
		_vault_to.z - _vault_from.z)
	if flat.length() > 0.01:
		var dir := Vector3(flat.x, 0.0, flat.y).normalized()
		var target_basis := Basis.looking_at(dir, Vector3.UP)
		global_transform.basis = global_transform.basis.slerp(
			target_basis, 0.2)
	if t >= 1.0:
		is_vaulting = false
		global_position = _vault_to

## --- Ataque (PAQUETE DE ESCAPE 2026-12-20; constantes
## universales DbD de CONSTANTES-UNIVERSALES-KILLER-DBD-2026-12-20
## y estudio §7 filas 7-8 y 11-12) --------------------------------
## El Banco YA NO captura por contacto: ATACA, como todo killer.
## Dos formas: toque corto (cerca) y embestida/lunge (mantener:
## velocidad ×1,5 con piso de base 4,6 → hasta 6,9 m/s, alcance
## típico ≈6 m, ventana 0,5 s). El golpe se resuelve si el
## jugador está al alcance de impacto durante la ventana — la
## embestida se compromete y se puede esquivar rompiendo la
## distancia, igual que en DbD.
## Al acertar: el golpe baja UN estado de salud del jugador
## (player.apply_hit) y el Banco entra en recuperación de 2,7 s
## con el movimiento reducido (la ventana de escape del herido,
## que además sale con su impulso de +50 % × 1,8 s). Al fallar:
## recuperación de 1,5 s. La CAPTURA solo ocurre cuando un golpe
## cae sobre un jugador ya en Crítico (tercer golpe): ahí se
## emite player_caught, la captura de siempre.
## catch_distance queda como dato de escena heredado; el alcance
## que manda ahora es ATTACK_HIT_REACH.
const ATTACK_QUICK_RANGE := 2.4 ## distancia que dispara el toque
const ATTACK_QUICK_TIME := 0.3 ## ventana del toque (sin embestida)
const ATTACK_HIT_REACH := 2.6 ## alcance de impacto de ambos ataques
const LUNGE_RANGE := 6.0 ## distancia que dispara la embestida
const LUNGE_TIME := 0.5 ## ventana de la embestida
const LUNGE_SPEED_MULT := 1.5
const LUNGE_BASE_FLOOR := 4.6 ## piso del estándar killer en el lunge
const LUNGE_SIGHT_FRESH := 0.35 ## el lunge exige rastro fresco (visto hace ≤ esto)
const RECOVERY_HIT_TIME := 2.7
const RECOVERY_MISS_TIME := 1.5
## Movimiento durante la recuperación: la wiki no publica el %
## exacto («notablemente reducido»); valor PROPIO declarado.
const RECOVERY_SPEED_MULT := 0.35
var _attack_left := 0.0
var _attack_is_lunge := false
var _attack_hit_done := false
var _recovery_left := 0.0


## ¿Está el Banco a mitad de un ataque (toque o embestida)?
func is_attacking() -> bool:
	return _attack_left > 0.0


## ¿Está el Banco recuperándose de un ataque (acertado o fallado)?
func is_in_recovery() -> bool:
	return _recovery_left > 0.0


## Aturde al Banco durante `seconds` (un rack que cae pegado a
## él). Se queda con el mayor valor si ya estaba aturdido.
## Un rack que cae CANCELA el ataque en curso: ni el toque ni
## la embestida sobreviven a tener un rack encima.
func apply_stun(seconds: float) -> void:
	_stun_left = maxf(_stun_left, seconds)
	_attack_left = 0.0
	velocity = Vector3.ZERO


## Retiene al Banco durante `seconds` (está rompiendo un rack
## caído que le corta el paso). El rack renueva la retención
## cada tick mientras sigue pegado a la barrera.
func apply_obstacle_hold(seconds: float) -> void:
	_hold_left = maxf(_hold_left, seconds)
	_attack_left = 0.0
	velocity = Vector3.ZERO


func is_stunned() -> bool:
	return _stun_left > 0.0


func is_held() -> bool:
	return _hold_left > 0.0


## Segundos de ceguera que le quedan (bala dorada, ver abajo).
var _blind_left := 0.0


## Ciega al Banco durante `seconds` (LA BALA DORADA — decisión
## de Sr. Stone, 2026-12-20, DECISION-DISPAROS-MUNDO-001): su
## percepción VISUAL cae a cero — no ve al jugador aunque lo
## tenga enfrente — pero el OÍDO y el resto de sentidos quedan
## intactos (amenaza justa: el ruido sigue delatando, y si está
## en persecución pierde el rastro solo por la vista, como
## cuando deja de ver). Es la ÚNICA excepción a la exclusión
## del Banco como blanco de las armas: la munición normal jamás
## pasa por aquí. Se queda con el mayor valor si ya estaba ciego.
func apply_blind(seconds: float) -> void:
	_blind_left = maxf(_blind_left, seconds)


func is_blind() -> bool:
	return _blind_left > 0.0


## Segundos de ceguera restantes (para el feedback y las pruebas).
func blind_time_left() -> float:
	return _blind_left


## Aplica los modificadores calculados por el Threat Director.
func apply_director_modifiers(m: Dictionary) -> void:
	hearing_multiplier = float(m.get("hearing_mult", 1.0))
	view_multiplier = float(m.get("view_mult", 1.0))
	patrol_speed_multiplier = float(m.get("patrol_speed_mult", 1.0))
	search_duration_bonus = float(m.get("search_duration_bonus", 0.0))
	if bool(m.get("has_inspect", false)):
		var pos: Vector3 = m.get("inspect_position", Vector3.ZERO)
		if not _has_inspect_target or pos.distance_to(_inspect_position) > 0.5:
			_inspect_done = false
		_inspect_position = pos
		_has_inspect_target = true
	else:
		_has_inspect_target = false
	if bool(m.get("has_guard", false)):
		_guard_position = m.get("guard_position", Vector3.ZERO)
		_has_guard_target = true
	else:
		_has_guard_target = false
	if bool(m.get("has_intercept", false)):
		_intercept_position = m.get("intercept_position", Vector3.ZERO)
		_intercept_window_position = m.get("intercept_window_position", Vector3.ZERO)
		_has_intercept_target = true
	else:
		_has_intercept_target = false


func has_intercept_target() -> bool:
	return _has_intercept_target


func get_intercept_target() -> Vector3:
	return _intercept_position


## Objetivo de persecución: si el Director aprendió la ventana
## favorita y la ÚLTIMA POSICIÓN CONOCIDA del jugador (lo último
## visto u oído) está cerca de ella, el Banco corre a su salida
## (intercepción) en vez de seguirlo a ciegas; en cualquier otro
## caso persigue la última posición conocida, como siempre.
## Fase 1.5, Tarea 3: la decisión usa SOLO last_known_position —
## nunca la posición real del jugador (conocimiento mágico).
func get_chase_target() -> Vector3:
	if _has_intercept_target:
		if last_known_position.distance_to(_intercept_window_position) <= 10.0:
			return _intercept_position
	return last_known_position


func get_search_target() -> Vector3:
	return _search_target


func has_inspect_target() -> bool:
	return _has_inspect_target and not _inspect_done

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D

var _player: Node3D
var _patrol_index := 0
var _state_time := 0.0
var _time_since_seen := 0.0
var _perception_timer := 0.0
var _search_target := Vector3.ZERO
var _has_search_target := false
## Dirección del último movimiento visto del jugador (memoria de
## percepción) y objetivo de empuje al perderlo tras un obstáculo.
var _last_seen_dir := Vector3.ZERO
var _push_target := Vector3.ZERO


## El mapa de navegación aún no hizo su primera sincronización: consultar
## rutas antes de eso produce el error de NavigationServer «before first
## map synchronization» (Fase 1.5, Tarea 5, paso 4). Hasta que llegue la
## señal map_changed, _move_to no consulta ninguna ruta.
var _nav_synced := false


## --- Cuerpo visible: THE BANKER (FOCO ESTÉTICO 100 %,
## 2026-12-21 19:09 AST; corrección de Sr. Stone de las
## 18:19 AST: «el killer del Bloque 1 ES el Banker») --------
## La entidad que persigue en el tramo 001–003 SE VE como
## The Banker: su cuerpo BankerVisual (el mismo de la
## presentación de la Zona J, con sus materiales finos) va
## montado sobre este cuerpo físico. La cápsula negra con el
## ojo rojo — el marcador de prototipo — desaparece del
## juego: se retira aquí, en el único lugar donde nace la
## entidad, para que ninguna escena guardada la resucite.
var _visual: BankerVisual


## El cuerpo del Banker que lleva la persecución (la prueba
## y las capturas lo leen por aquí).
func chase_visual() -> BankerVisual:
	return _visual


## ¿Queda alguna malla directa de la vieja cápsula negra?
## (Solo cuentan las MeshInstance3D HIJAS DIRECTAS: las del
## cuerpo del Banker viven dentro de su propio subárbol.)
func has_legacy_capsule() -> bool:
	for child in get_children():
		if child is MeshInstance3D:
			return true
	return false


func _build_chase_visual() -> void:
	for child in get_children():
		if child is MeshInstance3D:
			remove_child(child)
			child.queue_free()
	_visual = BankerVisual.new()
	_visual.name = "BankerBody"
	add_child(_visual)


## Conduce la animación del cuerpo desde el movimiento real:
## en marcha (patrulla, investigación, búsqueda, persecución
## o vault) anda como dueño; quieto (reposo, aturdido,
## retenido o en recuperación plantado) vuelve a Idle.
func _drive_visual() -> void:
	if _visual == null:
		return
	var flat_speed := Vector2(velocity.x, velocity.z).length()
	var moving := is_vaulting or flat_speed > 0.35
	_visual.play_state("Walk" if moving else "Idle")


func _ready() -> void:
	_build_chase_visual()
	_player = get_tree().get_first_node_in_group("player") as Node3D
	# La velocidad la aplicamos nosotros en _physics_process.
	nav_agent.velocity_computed.connect(_on_velocity_computed)
	NavigationServer3D.map_changed.connect(_on_nav_map_changed)
	_nav_sync_fallback()


## Respaldo de la espera: la primera sincronización del mapa ocurre al
## cerrar el primer frame físico; tras tres frames el mapa ya es válido
## aunque la señal se hubiera perdido.
func _nav_sync_fallback() -> void:
	for i in 3:
		await get_tree().physics_frame
	_nav_synced = true


func _on_nav_map_changed(_map: RID) -> void:
	if _map == nav_agent.get_navigation_map():
		_nav_synced = true


# --- Entradas de percepción (las llaman el Sound Manager y la visión) -------

## Evento de ruido. Solo reacciona si el sonido le llega (distancia e
## intensidad) — nunca por conocimiento mágico de la posición real.
func receive_sound(sound_position: Vector3, intensity: float) -> void:
	if global_position.distance_to(sound_position) > hearing_range * hearing_multiplier:
		return
	_hear(sound_position, intensity)


## Evento de ruido ya propagado por el Sound Manager (GDD §3F): la
## atenuación por distancia y zonas ya está aplicada a la intensidad,
## así que aquí no se repite el chequeo de alcance — el oído reforzado
## del Threat Director sí amplifica lo que finalmente le llega.
func receive_sound_event(sound_position: Vector3, intensity: float, _noise_type := "") -> void:
	_hear(sound_position, intensity * hearing_multiplier)


func _hear(sound_position: Vector3, intensity: float) -> void:
	if intensity > 0.3:
		last_known_position = sound_position
		suspicion = minf(suspicion + intensity, 1.0)
		if current_state != State.CHASE:
			_set_state(State.INVESTIGATE)


## El jugador fue visto (lo decide _perception_tick con línea de vista real).
func player_spotted(spotted_position: Vector3) -> void:
	# Inercia del rastro: la dirección del último movimiento VISTO
	# (entre dos avistamientos seguidos) es memoria de percepción
	# legítima — la usa _chase() para no quedarse ciego al llegar
	# a la última posición conocida (ajuste T5, 2026-12-20).
	var delta_pos := spotted_position - last_known_position
	delta_pos.y = 0.0
	if delta_pos.length() > 0.4:
		_last_seen_dir = delta_pos.normalized()
	last_known_position = spotted_position
	_time_since_seen = 0.0
	suspicion = 1.0
	_push_target = Vector3.ZERO
	_set_state(State.CHASE)


## Se perdió el rastro tras la persecución: a buscar en la última zona.
func player_lost() -> void:
	_has_search_target = false
	_push_target = Vector3.ZERO
	_set_state(State.SEARCH)


# --- Bucle principal ---------------------------------------------------------

func _physics_process(delta: float) -> void:
	_state_time += delta
	# La ceguera (bala dorada) corre siempre, también mientras
	# el Banco está aturdido o retenido: es un reloj del sentido,
	# no del cuerpo.
	_blind_left = maxf(_blind_left - delta, 0.0)
	_guard_cooldown = maxf(_guard_cooldown - delta, 0.0)
	_intercept_cooldown = maxf(_intercept_cooldown - delta, 0.0)
	# Aturdido o rompiendo un rack: no se mueve, no percibe y
	# no captura hasta que el temporizador se agota (§4.3).
	if _stun_left > 0.0 or _hold_left > 0.0:
		_stun_left = maxf(_stun_left - delta, 0.0)
		_hold_left = maxf(_hold_left - delta, 0.0)
		velocity = Vector3.ZERO
		move_and_slide()
		_drive_visual()
		return
	# Vault de ventana en curso (dictado 2026-12-21): el
	# sistema conduce el cuerpo por el vano; el Banco no
	# percibe, no navega y no ataca hasta aterrizar —
	# compromiso total, como el vault del jugador.
	if is_vaulting:
		_advance_window_vault(delta)
		_drive_visual()
		return
	_perception_tick(delta)

	match current_state:
		State.PATROL:
			_patrol()
		State.INVESTIGATE:
			if _move_to(last_known_position, investigate_speed * patrol_speed_multiplier * room_speed_multiplier):
				_set_state(State.SEARCH)
		State.SEARCH:
			_search(delta)
		State.CHASE:
			_chase(delta)
		State.CONTAINMENT:
			_activate_security_protocols()
	_drive_visual()


## Percepción visual: comprueba periódicamente si el jugador está dentro del
## cono de visión y sin obstáculos entre ambos (raycast físico).
func _perception_tick(delta: float) -> void:
	if _player == null:
		return
	_perception_timer -= delta
	if current_state == State.CHASE:
		_time_since_seen += delta

	if _perception_timer <= 0.0:
		_perception_timer = 0.15
		var sense := _sense_player()
		if bool(sense.get("visible", false)):
			var exposure := float(sense.get("exposure", 0.0))
			if current_state == State.CHASE or exposure >= 0.99:
				# Cuerpo entero a la vista (o ya en persecución, donde
				# cualquier vistazo refresca el rastro): detección
				# inmediata, como siempre.
				player_spotted(_player.global_position)
			else:
				# Detección GRADUAL por exposición (T1 de la guía):
				# ver una parte del cuerpo expone poco y solo levanta
				# sospecha; la sospecha llena caza, y a mitad de
				# sospecha el Banco va a mirar (INVESTIGATE) sin saber
				# aún qué ha visto.
				suspicion = minf(suspicion + exposure * SIGHT_GAIN, 1.0)
				if suspicion >= 1.0:
					player_spotted(_player.global_position)
				elif suspicion >= 0.45 and current_state == State.PATROL:
					last_known_position = _player.global_position
					_set_state(State.INVESTIGATE)
		elif current_state == State.CHASE and _time_since_seen > lose_sight_time:
			player_lost()
		elif current_state == State.PATROL:
			# Lo no visto se olvida despacio: la sospecha visual se
			# enfría en patrulla (la del oído la gestiona _hear).
			suspicion = maxf(suspicion - SIGHT_DECAY, 0.0)

	# Captura: YA NO es por proximidad (paquete de escape
	# 2026-12-20). Alcanzar al jugador en CHASE dispara un ATAQUE
	# (ver _chase y la sección de constantes): la captura solo la
	# produce el golpe que cae sobre un jugador en Crítico.
	# Nunca se ataca a un jugador escondido: no lo ha visto;
	# atraparlo exige encontrarlo físicamente — inspección en
	# SEARCH o flush del Hunter —, no proximidad a ciegas tras
	# el escondite.


## Ganancia de sospecha por tick de percepción (0,15 s) cuando la
## exposición es parcial: a exposición 2/3 la caza tarda ~0,45 s de
## exposición sostenida; a 1/3, ~0,9 s. La exposición total (3/3)
## detecta al instante y no pasa por aquí.
const SIGHT_GAIN := 0.34
## Enfriamiento de la sospecha visual por tick en patrulla.
const SIGHT_DECAY := 0.03


## La vista del Banco ES Perception.check (T1: un solo sistema de
## visión; ningún enemigo traza su propio rayo). Devuelve el
## Dictionary completo {visible, exposure, distance, ...}.
func _sense_player() -> Dictionary:
	# Ceguera (bala dorada, 2026-12-20): con la vista a cero el
	# Banco no ve NADA — ni exposición parcial ni cuerpo entero —
	# aunque el jugador esté enfrente. El oído no pasa por aquí:
	# receive_sound/_hear siguen intactos durante la ceguera.
	if _blind_left > 0.0:
		return {"visible": false, "exposure": 0.0}
	# Escondites (GDD §3G; corrección 2026-12-19): mientras el jugador
	# está escondido, el Banco NO lo ve — en ningún escondite.
	# Esconderse rompe la detección visual. Antes solo el armario
	# (ocultación >= 0.99) era invisible: en la mesa y la zona oscura
	# el Banco "veía a través" al pasar por delante, porque el
	# raycast de oclusión no lo salvaba — el mueble del escondite no
	# tiene cuerpo de colisión y el rayo pasa por encima de la mesa.
	# Lo que el Banco sí puede hacer es BUSCAR: al perder el rastro
	# pasa a SEARCH y puede inspeccionar el escondite (búsqueda
	# física, no visión a través del escondite).
	if _player.get("is_hiding"):
		return {"visible": false, "exposure": 0.0}
	var concealment := 0.0
	if _player.has_method("effective_concealment"):
		concealment = float(_player.effective_concealment())
	elif _player.get("is_crouching"):
		concealment = 0.3
	var view := view_distance * view_multiplier * room_view_multiplier
	return Perception.check(
		get_world_3d().direct_space_state,
		global_position + Vector3.UP * 1.6,
		-global_transform.basis.z,
		_player, view, view_angle_degrees, [get_rid()], concealment)


func _can_see_player() -> bool:
	return bool(_sense_player().get("visible", false))


# --- Comportamientos por estado (implementaciones mínimas funcionales) ------

func _patrol() -> void:
	# Protocol Loop fase 3: vigilar la salida de la ventana favorita
	# es una variación temporal de patrulla, con su propio enfriamiento.
	if _has_intercept_target and _intercept_cooldown <= 0.0:
		if _move_to(_intercept_position, patrol_speed * patrol_speed_multiplier * room_speed_multiplier):
			_intercept_cooldown = 20.0
		return
	# Threat Director: vigilar la siguiente estación probable tiene
	# prioridad temporal; al llegar, enfriamiento de 20 s y se reanuda
	# la patrulla normal (variación, nunca bloqueo permanente).
	if _has_guard_target and _guard_cooldown <= 0.0:
		if _move_to(_guard_position, patrol_speed * patrol_speed_multiplier * room_speed_multiplier):
			_guard_cooldown = 20.0
		return
	if patrol_points.is_empty():
		return
	var target_node := patrol_points[_patrol_index]
	if target_node == null:
		return
	if _move_to(target_node.global_position, patrol_speed * patrol_speed_multiplier * room_speed_multiplier):
		_patrol_index = (_patrol_index + 1) % patrol_points.size()


## Fase de presión del Bloque 001 (Etapa 2, diseño del mapa
## §4.9): SEARCH sostenido sobre un sector. Mientras dura, la
## búsqueda NO expira por temporizador — la presión escala, sin
## temporizador de muerte en ninguna dirección.
var _sustained_search := false


## Entra en SEARCH sostenido sobre `pos` — una posición de
## SECTOR que el Banco conoce (p. ej. el portal de salida), nunca
## la posición del jugador: la regla madre no se toca. Si está
## en plena persecución no se le corta la caza: el sostenido se
## aplica cuando la búsqueda se reanude.
func begin_sustained_search(pos: Vector3) -> void:
	_sustained_search = true
	last_known_position = pos
	_search_target = pos
	_has_search_target = true
	if current_state != State.CHASE:
		_set_state(State.SEARCH)


func is_sustained_search() -> bool:
	return _sustained_search


func end_sustained_search() -> void:
	_sustained_search = false


func _search(delta: float) -> void:
	if not _sustained_search \
			and _state_time >= search_duration + search_duration_bonus:
		suspicion = 0.0
		_set_state(State.PATROL)
		return
	if not _has_search_target:
		# Threat Director: la primera búsqueda tras perder el rastro
		# inspecciona el escondite favorito aprendido, si lo hay.
		if _has_inspect_target and not _inspect_done:
			_search_target = _inspect_position
			_inspect_done = true
		else:
			var offset := Vector3(randf_range(-6.0, 6.0), 0.0, randf_range(-6.0, 6.0))
			_search_target = last_known_position + offset
		_has_search_target = true
	elif _move_to(_search_target, search_speed * room_speed_multiplier):
		var offset2 := Vector3(randf_range(-6.0, 6.0), 0.0, randf_range(-6.0, 6.0))
		_search_target = last_known_position + offset2


func _chase(delta: float) -> void:
	# Recuperación tras un ataque (paquete de escape): el Banco
	# sigue tras la última posición conocida pero REDUCIDO
	# (RECOVERY_SPEED_MULT) y sin poder atacar de nuevo. Es la
	# ventana que el golpe le regala al jugador.
	if _recovery_left > 0.0:
		_recovery_left = maxf(_recovery_left - delta, 0.0)
		_move_to(get_chase_target(),
			chase_speed * RECOVERY_SPEED_MULT * room_speed_multiplier)
		return
	# Ataque en curso: la embestida avanza a su velocidad hacia
	# la última posición conocida (ruta de navegación, sin
	# atravesar la arquitectura); el toque espera plantado su
	# ventana corta. El impacto se resuelve durante la ventana.
	if _attack_left > 0.0:
		_attack_left = maxf(_attack_left - delta, 0.0)
		if _attack_is_lunge:
			var lunge_speed := maxf(chase_speed, LUNGE_BASE_FLOOR) \
				* LUNGE_SPEED_MULT
			_move_to(get_chase_target(), lunge_speed)
		else:
			_move_to(global_position, 0.0)
		_resolve_attack_hit()
		if _attack_left <= 0.0 and not _attack_hit_done:
			_begin_recovery(false)
		return
	# ¿Toca atacar? Solo sobre el jugador REALMENTE localizado:
	# nada de ataques a ciegas tras un escondite ni con el rastro
	# frío (la embestida exige haberlo visto hace ≤ LUNGE_SIGHT_FRESH).
	if _player != null and not bool(_player.get("is_hiding")):
		var dist := global_position.distance_to(_player.global_position)
		if dist <= ATTACK_QUICK_RANGE:
			_start_attack(false)
			return
		if dist <= LUNGE_RANGE and _time_since_seen <= LUNGE_SIGHT_FRESH:
			_start_attack(true)
			return
	# ¿Hay una ventana entre el Banco y su objetivo? Si la
	# última posición conocida está al otro lado y el Banco
	# está junto a la ventana, la cruza con su vault de 1,7 s
	# en vez de rodear (dictado 2026-12-21, §1.3).
	if _try_begin_window_vault():
		return
	# Persigue hacia la ÚLTIMA posición conocida/ vista, no hacia una
	# posición mágica: si pierde el rastro, _perception_tick lo pasa a SEARCH.
	# Con intercepción aprendida (fase 3), el objetivo puede ser la
	# salida de la ventana favorita cuando el jugador está cerca de ella.
	var target := get_chase_target()
	var arrived := _move_to(target, chase_speed * room_speed_multiplier)
	# «Llegado» a efectos del empuje incluye estar a la distancia
	# mínima que la navmesh permite del objetivo: si la última
	# posición conocida cae dentro del margen de un obstáculo
	# (un pilar, p. ej.), is_navigation_finished() no llega a
	# ser verdad nunca y el Banco se quedaría empujando la pared
	# (medido en el 001: se clavaba a 1,12 m del objetivo con
	# target_desired_distance 0,8).
	if not arrived and _time_since_seen > 0.4 \
			and nav_agent.distance_to_target() <= 1.4:
		arrived = true
	# Seguir la inercia del rastro (ajuste T5, 2026-12-20): si ya
	# llegó a la última posición conocida y aún no vuelve a ver al
	# jugador, NO se queda quieto — avanza en la dirección del
	# último movimiento visto, como haría un perseguidor que rodea
	# el obstáculo que le rompió la vista. Medido antes del arreglo:
	# un pilar bastaba para matar toda persecución a los ~5 s
	# (el Banco llegaba, se detenía y esperaba a ciegas el
	# lose_sight). La predicción es limitada y sale solo de lo
	# percibido: 7 m desde la última posición conocida.
	# La intercepción NO se empuja: llegar a ella y esperar ES su
	# diseño (emboscada).
	if arrived and target.is_equal_approx(last_known_position) \
			and _time_since_seen > 0.4 and _last_seen_dir != Vector3.ZERO:
		if _push_target == Vector3.ZERO \
				or global_position.distance_to(_push_target) < 1.5:
			_push_target = last_known_position + _last_seen_dir * 7.0
		_move_to(_push_target, chase_speed * room_speed_multiplier)


## Arranca un ataque: toque (corto, plantado) o embestida
## (con su velocidad y su ventana). El impacto NO se resuelve
## al arrancar: se resuelve durante la ventana, contra la
## posición real del jugador en ese momento — por eso la
## embestida comprometida se puede esquivar.
func _start_attack(lunge: bool) -> void:
	_attack_is_lunge = lunge
	_attack_hit_done = false
	_attack_left = LUNGE_TIME if lunge else ATTACK_QUICK_TIME
	Telemetry.record("bank_attack", {"lunge": lunge})


## Resuelve el impacto del ataque en curso: conecta si el
## jugador está dentro del alcance de impacto y no escondido.
## Al conectar: baja un estado (player.apply_hit), telemetría
## «player_hit» y recuperación de acierto; si el golpe captura
## (jugador en Crítico), se emite la captura de siempre.
func _resolve_attack_hit() -> void:
	if _attack_hit_done or _player == null:
		return
	if bool(_player.get("is_hiding")):
		return
	if global_position.distance_to(_player.global_position) > ATTACK_HIT_REACH:
		return
	_attack_hit_done = true
	_attack_left = 0.0
	var captured := false
	if _player.has_method("apply_hit"):
		captured = bool(_player.apply_hit())
	Telemetry.record("player_hit", {"captured": captured})
	_begin_recovery(true)
	if captured:
		player_caught.emit()


## Entra en recuperación: 2,7 s si el ataque acertó, 1,5 s si
## falló (constantes DbD). Durante la recuperación _chase se
## mueve reducido y no puede volver a atacar.
func _begin_recovery(hit: bool) -> void:
	_recovery_left = RECOVERY_HIT_TIME if hit else RECOVERY_MISS_TIME


## TODO (Fase 3): activar bloqueos, sensores y unidades de seguridad reales
## vía el Level Manager / grupo "security_systems". Por ahora solo emite la
## petición y vuelve a SEARCH tras unos segundos.
func _activate_security_protocols() -> void:
	security_protocol_requested.emit()
	if _state_time > 4.0:
		_set_state(State.SEARCH)


# --- Navegación ---------------------------------------------------------------

## Mueve el cuerpo hacia `target` usando el NavigationAgent3D.
## Devuelve true cuando ya se alcanzó el destino (o no hay ruta).
func _move_to(target: Vector3, speed: float) -> bool:
	if not _nav_synced:
		# Sin la primera sincronización del mapa no hay ruta válida que
		# consultar; el Banco espera en su sitio este frame.
		velocity = Vector3.ZERO
		return false
	nav_agent.target_position = target
	if nav_agent.is_navigation_finished():
		velocity = Vector3.ZERO
		return true
	var next_position := nav_agent.get_next_path_position()
	var direction := next_position - global_position
	direction.y = 0.0
	if direction.length() < 0.05:
		return false
	direction = direction.normalized()
	# Orientación hacia el movimiento.
	var target_basis := Basis.looking_at(direction, Vector3.UP)
	global_transform.basis = global_transform.basis.slerp(target_basis, 0.15)
	if nav_agent.avoidance_enabled:
		nav_agent.velocity = direction * speed
	else:
		velocity = direction * speed
		velocity.y = 0.0
		move_and_slide()
	return false


func _on_velocity_computed(safe_velocity: Vector3) -> void:
	velocity = safe_velocity
	move_and_slide()


func _set_state(new_state: State) -> void:
	if new_state == current_state:
		return
	current_state = new_state
	_state_time = 0.0
	if new_state != State.CHASE:
		# Fuera de persecución no queda ataque ni recuperación
		# pendientes: cada persecución empieza limpia.
		_attack_left = 0.0
		_recovery_left = 0.0
	state_changed.emit(new_state)
