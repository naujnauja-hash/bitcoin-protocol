extends CharacterBody3D
## Controlador del jugador — PROTOTIPO de tercera persona (2026-12-17).
##
## Sr. Stone aprobó probar la tercera persona y juzgarla en el showcase
## antes de oficializarla en el GDD (que todavía dice primera persona).
## Cámara sobre el hombro con SpringArm3D (el brazo se acorta al chocar
## con paredes), movimiento relativo a la cámara y modelo visible del
## infiltrado que gira hacia donde camina. Al esconderse, la cámara se
## cierra del todo (brazo a 0 = casi primera persona) para conservar el
## miedo de cerca, y el modelo se oculta mientras la cámara está pegada.
##
## Lo que NO cambia respecto a la primera persona: velocidades, ruido por
## estado (§3F), escondites (§3G) y la física del cuerpo. La percepción
## enemiga usa posición y estados, nunca la rotación del jugador; por eso
## el cuerpo físico ya no gira con el ratón: giran la cámara y el modelo.

## Velocidades del jugador — TABLA APROBADA «NUESTROS NÚMEROS»
## (ESTUDIO-DBD-NUMEROS-Y-SISTEMAS-2026-12-19 §7, filas 1–2;
## reconciliación del Paso 1 del PLAN-CIERRE-BRECHAS-NIVEL-ELITE:
## el código vuelve a la tabla — caminar 2,6 / correr 4,0 /
## agachado 1,1 m/s; herido −10 % y crítico −25 % dan 3,6 / 3,0
## corriendo vía health_speed_mult()).
@export var walk_speed := 2.6
@export var run_speed := 4.0
@export var crouch_speed := 1.1
@export var mouse_sensitivity := 0.002
## Sensibilidad de la cámara con el stick derecho del mando (rad/s a
## deflexión completa). Independiente de la del ratón.
@export var gamepad_sensitivity := 2.2
## Distancia normal de la cámara sobre el hombro.
@export var camera_distance := 3.4
## Al esconderse el brazo baja a esta distancia (0 = primera persona).
@export var camera_hiding_distance := 0.0
## Al apuntar con una pistola (decisión de Sr. Stone, 2026-12-21;
## DECISION-APUNTAR-L2-DISPARAR-R2-2026-12-21.md) el brazo se
## cierra sobre el hombro a esta distancia: más cerca que la
## normal (3,4), sin llegar al cierre del escondite.
@export var camera_aim_distance := 1.8

@onready var rig: Node3D = $CameraRig
@onready var spring: SpringArm3D = $CameraRig/SpringArm3D
@onready var camera: Camera3D = $CameraRig/SpringArm3D/Camera3D
@onready var visual: Node3D = $Visual

var is_crouching := false
## Agacharse ALTERNADO (dictado de Sr. Stone, 2026-12-21;
## REGLAS-TRAVESIA-Y-AGACHARSE-2026-12-21 §3): el botón de
## agacharse ya no se mantiene — una pulsación agacha y el
## jugador SE QUEDA agachado al soltar; otra pulsación lo
## levanta. `_crouch_latched` es el estado alternado y
## `is_crouching` lo refleja cada frame, así que todo lo que
## lee el estado (velocidad, ruido, ocultación, conductos,
## sensores, nivel del vault) funciona como siempre.
var _crouch_latched := false
var is_running := false
## Resistencia — Protocol Loop (GDD §3I, fase 2, anti-loop infinito):
## correr la consume; al llegar a 0 el jugador queda AGOTADO y no puede
## volver a correr hasta recuperar un mínimo (35). Caminar, agacharse
## y estar quieto la regeneran. Saltar una ventana cuesta un pago fijo
## (ver spend_stamina, lo cobra el nivel al cruzar).
var stamina := STAMINA_MAX
var is_exhausted := false

const STAMINA_MAX := 100.0
## Resistencia según la tabla aprobada (§7 fila 6): 10 s de
## esprint continuo (drenaje 10/s) y recarga completa en 8 s
## caminando (12,5/s); agachado se recupera antes (20/s).
const STAMINA_RUN_DRAIN := 10.0 ## por segundo corriendo
const STAMINA_REGEN := 12.5 ## por segundo sin correr
const STAMINA_REGEN_CROUCH := 20.0 ## agachado se recupera antes
const STAMINA_RECOVER_MIN := 35.0 ## umbral para salir del agotamiento
## Escondite (GDD §3G): mientras is_hiding, el jugador no se mueve ni hace
## ruido y su visibilidad la fija el escondite (hiding_concealment 0..1;
## 1.0 = invisible para visión enemiga). Lo gestiona el nivel.
var is_hiding := false
var hiding_concealment := 0.0
var current_hiding_spot: Node3D = null
## Habitaciones diferenciadas (Protocol Loop fase 4, GDD §3I): los
## fija el nivel según la sala actual (ver ChaseRooms). La ocultación
## ambiental solo ayuda si NO se corre (correr te delata en cualquier
## sala); la regeneración de resistencia depende de la sala.
var room_concealment_bonus := 0.0
var room_stamina_regen_mult := 1.0
## Agua de THE FLOODGATES (Bloque 002): los fija el nivel según la
## cuenca del jugador (FloodgateSystem). Sin agua quedan neutros y
## el Bloque 001 no cambia: velocidad ×1 y sin chapoteo extra.
var water_speed_mult := 1.0
var water_noise_bonus := 0.0
## Arsenal (GDD §3J): mientras carga FRANKENSTEIN el jugador es
## vulnerable — se mueve a media velocidad y hace ruido de carga.
## Lo fija frankenstein.gd vía _sync_visual.
var is_charging_weapon := false
## Apuntar con las pistolas (decisión de Sr. Stone, 2026-12-21;
## DECISION-APUNTAR-L2-DISPARAR-R2-2026-12-21.md): L2/LT o el
## clic derecho MANTENIDOS apuntan SOLO si la mano lleva una
## pistola (PEACEMAKER/GHOST) — la regla de la mano. El nivel
## fija aim_pistol_in_hand según su sistema de arsenal (como
## is_charging_weapon, el controlador no conoce el inventario);
## is_aiming es el estado vivo que de ahí sale: cámara cerrada
## sobre el hombro, velocidad topada a caminar y retícula en
## pantalla (la enseña el HUD del nivel). Sin pistola en mano,
## el gesto no hace nada. Apuntar NO es requisito para
## disparar: el disparo de siempre funciona igual sin apuntar
## (interpretación de trabajo registrada en la decisión).
var aim_pistol_in_hand := false
var is_aiming := false
## Bolsa de monedas de THE BANKER atada a la pierna (Etapa 2 del
## Bloque 001): velocidad −40 % y ruido continuo al moverse hasta
## cortarla con una hoja. Lo fija CoinBagTrap; el controlador solo
## traduce el estado a velocidad y ruido (valores en la trampa).
var coin_bag_attached := false
## Estados de salud (PAQUETE DE ESCAPE 2026-12-20; estudio DbD §7
## filas 11-12, aprobadas): Saludable → Herido → Crítico → Captura;
## un golpe del Banco/killer baja UN estado. La penalización de
## velocidad por estado es la del estudio (fila 2): Herido −10 %,
## Crítico −25 %, aplicada como multiplicador sobre la velocidad
## del momento (la base de este cuerpo ya es la de la tabla,
## 2,6/4,0/1,1, desde la reconciliación del Paso 1).
enum HealthState { SALUDABLE, HERIDO, CRITICO }
var health_state: HealthState = HealthState.SALUDABLE
## Impulso al recibir un golpe (constantes universales DbD
## 2026-12-20; estudio §7 fila 8): +50 % de velocidad durante
## 1,8 s. El golpe le DA distancia al jugador — es la ventana de
## escape que faltaba («si me ve, me atrapa de una», reporte de
## Sr. Stone 2026-12-20). Multiplicador temporal POR ENCIMA del
## resto de factores, incluida la penalización por estado.
var _hit_burst_left := 0.0
const HIT_BURST_MULT := 1.5
const HIT_BURST_DURATION := 1.8
const INJURED_SPEED_MULT := 0.9
const CRITICAL_SPEED_MULT := 0.75
## Brinco del jugador (decisión de Sr. Stone, 2026-12-20;
## DECISION-SALTO-DEL-JUGADOR-2026-12-20.md): brinco libre desde
## parado, caminando o corriendo; NO agachado ni escondido (el
## escondite y el conducto salen antes en _physics_process).
## JUMP_VELOCITY da un ápex de ~1,18 m con la gravedad del
## proyecto (9,8 m/s²): supera obstáculos bajos (~1 m). A esta
## escala no hay daño por caída (no existe daño por caída).
const JUMP_VELOCITY := 4.8
## Ruido leve al caer (misma decisión): el aterrizaje levanta el
## nivel de ruido continuo a nivel de paso (0,3) durante una
## ventana corta; el puente del nivel (emit_player_noise) lo
## convierte en evento por el canal justo de siempre — el mundo
## reacciona a lo que oye, como con el resto de acciones.
const LAND_NOISE_LEVEL := 0.3
const LAND_NOISE_DURATION := 0.4
var _land_noise_left := 0.0
var _was_on_floor := true


## Verdadero mientras dura el ruido leve del aterrizaje.
func landing_noise_active() -> bool:
	return _land_noise_left > 0.0


func set_coin_bag_attached(attached: bool) -> void:
	coin_bag_attached = attached


## Recibe un golpe del Banco/killer (lo llama quien golpea:
## CentralBank). Devuelve true si este golpe CAPTURA — el jugador
## ya estaba en Crítico y no le quedan estados —; el llamante
## emite entonces su captura de siempre. Si no captura: baja un
## estado y arranca el impulso de escape (1,8 s a +50 %).
func apply_hit() -> bool:
	match health_state:
		HealthState.SALUDABLE:
			health_state = HealthState.HERIDO
		HealthState.HERIDO:
			health_state = HealthState.CRITICO
		HealthState.CRITICO:
			return true
	_hit_burst_left = HIT_BURST_DURATION
	return false


## Verdadero mientras dura el impulso tras un golpe.
func hit_burst_active() -> bool:
	return _hit_burst_left > 0.0


## Multiplicador de velocidad del estado de salud (1,0 sano).
func health_speed_mult() -> float:
	match health_state:
		HealthState.HERIDO:
			return INJURED_SPEED_MULT
		HealthState.CRITICO:
			return CRITICAL_SPEED_MULT
	return 1.0
## Conducto (Etapa 2 del Bloque 001, §4.2): mientras in_duct, el
## jugador gatea dentro del vano — inmóvil para la física, en
## silencio y con ocultación total (DuctLink.CONCEALMENT); el
## nivel lo mueve de boca a boca al completar el tránsito. El
## Banco Central no cabe en el conducto: no hay captura dentro.
var in_duct := false


func enter_duct() -> void:
	in_duct = true
	velocity = Vector3.ZERO
	current_noise_level = 0.0
	_was_on_floor = true
	_land_noise_left = 0.0


func exit_duct() -> void:
	in_duct = false
## Salto de ventana ANIMADO (dictado de Sr. Stone, 2026-12-20:
## al pasar por una ventana el personaje «desaparece y aparece
## en el otro lado — eso no está bien; debe hacer el MOVIMIENTO
## como en Dead by Daylight»). El teletransporte murió: el
## nivel valida el destino (VaultWindow.validated_cross_position
## — esa validación es la puerta de entrada y manda aunque algo
## se cierre a mitad de salto) y llama a begin_vault; el
## controlador conduce el cuerpo por una trayectoria continua
## a través del vano — sube, pasa por la abertura y aterriza —
## y durante el salto el jugador está COMPROMETIDO: no puede
## cancelar, disparar, agacharse ni interactuar (este branch
## sale antes de leer el input, y el nivel traga los gestos de
## juego en su _input mientras is_vaulting).
## Duraciones del estudio DbD (ESTUDIO-DBD-NUMEROS-Y-SISTEMAS
## §«NUESTROS NÚMEROS» fila 9): rápido 0,5 s llegando en
## carrera, medio 0,9 s llegando andando, lento 1,5 s llegando
## agachado; rápido y medio hacen ruido y el lento es
## silencioso (el evento de ruido lo emite el nivel al empezar
## salvo en el lento; el aterrizaje abre la ventana de ruido
## leve del brinco, salvo en el lento).
const VAULT_FAST_DURATION := 0.5
const VAULT_MEDIUM_DURATION := 0.9
const VAULT_SLOW_DURATION := 1.5
## Altura del arco: la barrera mide 1,05 m y la base de la
## cápsula queda 0,9 m bajo el origen; el pico (+1,1 m sobre
## la línea de cruce) deja la base por encima de la barrera
## al pasar por el plano del vano — la trayectoria pasa POR
## la abertura, no a través del marco.
const VAULT_ARC_HEIGHT := 1.1
var is_vaulting := false
## Duración del salto en curso (la fija begin_vault según el
## nivel de llegada; la lee la prueba del salto animado).
var vault_duration := 0.0
var _vault_from := Vector3.ZERO
var _vault_to := Vector3.ZERO
var _vault_elapsed := 0.0
var _vault_tier := ""
var _vault_noise := 0.0


## Tipo de salto según el nivel de llegada (estudio DbD):
## agachado → lento, corriendo → rápido, el resto → medio.
func vault_tier() -> String:
	if is_crouching:
		return "slow"
	if is_running:
		return "fast"
	return "medium"


## Inicia el salto hacia un destino YA VALIDADO por el nivel.
## Devuelve el tipo ("fast"/"medium"/"slow") para que el nivel
## decida el ruido; si ya hay un salto en curso no hace nada y
## devuelve "".
func begin_vault(target: Vector3) -> String:
	if is_vaulting:
		return ""
	_vault_tier = vault_tier()
	match _vault_tier:
		"fast":
			vault_duration = VAULT_FAST_DURATION
			_vault_noise = 0.8
		"slow":
			vault_duration = VAULT_SLOW_DURATION
			_vault_noise = 0.0
		_:
			vault_duration = VAULT_MEDIUM_DURATION
			_vault_noise = 0.3
	_vault_from = global_position
	_vault_to = target
	_vault_elapsed = 0.0
	is_vaulting = true
	velocity = Vector3.ZERO
	return _vault_tier


## Progreso del salto en curso (0..1; 0 si no hay salto):
## lo lee el cuerpo visible para repartir el gesto en sus
## tres fases (apoyo → paso por el vano → salida), como el
## vault de Dead by Daylight (dictado 2026-12-21;
## REGLAS-TRAVESIA-Y-AGACHARSE-2026-12-21 §2).
func vault_progress() -> float:
	if not is_vaulting or vault_duration <= 0.0:
		return 0.0
	return clampf(_vault_elapsed / vault_duration, 0.0, 1.0)


## Avance del salto: trayectoria continua desde el origen al
## destino validado, con el arco que libra la barrera. El
## movimiento lo conduce el sistema, no el input; la posición
## se asigna por frame (como el nivel coloca al jugador en el
## conducto) y la velocidad instantánea se publica para que
## el cuerpo visible se mueva con su animación de salto.
func _advance_vault(delta: float) -> void:
	_vault_elapsed += delta
	var t := clampf(_vault_elapsed / vault_duration, 0.0, 1.0)
	var prev := global_position
	var pos := _vault_from.lerp(_vault_to, t)
	pos.y = lerpf(_vault_from.y, _vault_to.y, t) \
		+ sin(PI * t) * VAULT_ARC_HEIGHT
	global_position = pos
	if delta > 0.0:
		velocity = (pos - prev) / delta
	current_noise_level = _vault_noise
	# El modelo mira hacia donde cruza.
	var flat := Vector2(_vault_to.x - _vault_from.x,
		_vault_to.z - _vault_from.z)
	if flat.length() > 0.01:
		var target_facing := atan2(-flat.x, -flat.y)
		_facing = lerp_angle(_facing, target_facing,
			1.0 - exp(-14.0 * delta))
		visual.rotation.y = _facing
	if t >= 1.0:
		is_vaulting = false
		global_position = _vault_to
		velocity = Vector3.ZERO
		current_noise_level = 0.0
		_was_on_floor = true
		# Aterrizaje: la ventana de ruido leve del brinco
		# (LAND_NOISE), salvo en el salto lento, que el
		# estudio DbD define silencioso de principio a fin.
		if _vault_tier != "slow":
			_land_noise_left = LAND_NOISE_DURATION
## Verdadero mientras la cámara está en modo cerrado (escondido o el
## brazo colapsó contra una pared): el modelo no se renderiza.
var camera_close_active := false

var _yaw := 0.0
var _pitch := 0.14
var _facing := 0.0 ## Yaw hacia el que mira el modelo (suavizado).
var _rig_height := 0.72

const RIG_HEIGHT_STAND := 0.72
const RIG_HEIGHT_CROUCH := 0.38
const PITCH_MIN := -1.0
const PITCH_MAX := 0.55
const VISUAL_HIDE_DISTANCE := 0.7


func enter_hiding(spot: Node3D, concealment: float) -> void:
	is_hiding = true
	hiding_concealment = concealment
	current_hiding_spot = spot
	velocity = Vector3.ZERO
	current_noise_level = 0.0
	_was_on_floor = true
	_land_noise_left = 0.0


func exit_hiding() -> void:
	is_hiding = false
	hiding_concealment = 0.0
	current_hiding_spot = null

# Nivel de ruido actual del jugador (0.0 = silencio, 1.0 = máximo).
# Lo leen el Sound Manager y la IA enemiga; ver GDD §3F.
var current_noise_level := 0.0


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	# El brazo de la cámara no debe chocar con el propio cuerpo del jugador.
	spring.add_excluded_object(get_rid())
	spring.spring_length = camera_distance
	_apply_camera_angles()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_yaw -= event.relative.x * mouse_sensitivity
		_pitch = clampf(_pitch - event.relative.y * mouse_sensitivity, PITCH_MIN, PITCH_MAX)
		_apply_camera_angles()


## Cámara con el stick derecho del mando (PS5/Xbox, acciones look_*):
## mismo sentido que el ratón — derecha gira a la derecha y abajo baja
## la vista — aplicado por tiempo, no por evento. Corre también
## mientras el jugador está escondido, igual que el ratón, porque la
## cámara queda libre dentro del escondite. El ratón no cambia.
func _process(delta: float) -> void:
	var look := Input.get_vector("look_left", "look_right", "look_up", "look_down")
	if look == Vector2.ZERO:
		return
	_yaw -= look.x * gamepad_sensitivity * delta
	_pitch = clampf(_pitch - look.y * gamepad_sensitivity * delta, PITCH_MIN, PITCH_MAX)
	_apply_camera_angles()


func _apply_camera_angles() -> void:
	rig.rotation.y = _yaw
	spring.rotation.x = _pitch


## Coloca la cámara de golpe (herramientas de captura y pruebas).
func set_camera_look(yaw: float, pitch: float) -> void:
	_yaw = yaw
	_pitch = clampf(pitch, PITCH_MIN, PITCH_MAX)
	_apply_camera_angles()


func get_camera() -> Camera3D:
	return camera


func _physics_process(delta: float) -> void:
	# El impulso tras un golpe corre siempre (también escondido:
	# si el jugador se esconde recién golpeado, el impulso se
	# consume igual — no se guarda para después).
	_hit_burst_left = maxf(_hit_burst_left - delta, 0.0)
	_land_noise_left = maxf(_land_noise_left - delta, 0.0)
	# Apuntar (decisión 2026-12-21): el estado se calcula aquí,
	# antes de las salidas tempranas, para que esconderse, entrar
	# en un conducto o saltar una ventana lo apaguen solos — en
	# esos estados la mano no está en la pistola.
	is_aiming = aim_pistol_in_hand \
		and Input.is_action_pressed("weapon_aim") \
		and not is_hiding and not in_duct and not is_vaulting
	if is_vaulting:
		# Saltando una ventana: el sistema conduce el cuerpo
		# por la trayectoria; el input no se lee (compromiso
		# total hasta aterrizar) y la cámara sigue libre.
		_advance_vault(delta)
		_update_camera(delta)
		return
	if in_duct:
		# Gateando dentro del vano: sin movimiento físico ni
		# ruido; el nivel avanza el tránsito y lo saca por la
		# otra boca. La cámara sigue libre, como escondido.
		velocity = Vector3.ZERO
		current_noise_level = 0.0
		_update_camera(delta)
		return
	if is_hiding:
		# Inmóvil y en silencio dentro del escondite; la cámara sigue libre.
		velocity = Vector3.ZERO
		current_noise_level = 0.0
		_update_camera(delta)
		return
	# Agacharse alternado (ver _crouch_latched): la pulsación
	# cambia el estado; soltar no cambia nada. Esta línea solo
	# corre en el flujo normal — durante el vault, escondido o
	# en un conducto el input no se lee (compromiso de esos
	# estados), y el alternado se aplica al recuperar el control.
	if Input.is_action_just_pressed("crouch"):
		_crouch_latched = not _crouch_latched
	is_crouching = _crouch_latched
	var input_dir := Input.get_vector(
		"move_left", "move_right", "move_forward", "move_back"
	)
	var moving := input_dir != Vector2.ZERO
	_update_stamina(delta, moving)
	is_running = Input.is_action_pressed("run") and not is_crouching \
		and moving and not is_exhausted and stamina > 0.0
	# Apuntando no se corre (decisión 2026-12-21): el paso es el
	# de caminar, también para el ruido y la animación.
	if is_aiming:
		is_running = false

	var speed := walk_speed
	if is_running:
		speed = run_speed
	elif is_crouching:
		speed = crouch_speed
	if is_charging_weapon:
		speed *= 0.5
		is_running = false
	if coin_bag_attached:
		speed *= CoinBagTrap.SPEED_MULT
	speed *= water_speed_mult
	# Estado de salud (penalización) e impulso tras golpe
	# (bonificación temporal por encima de todo lo demás).
	speed *= health_speed_mult()
	if _hit_burst_left > 0.0:
		speed *= HIT_BURST_MULT
	# Tope final del apuntar (decisión 2026-12-21): ni el impulso
	# tras un golpe pasa de caminar mientras la pistola apunta.
	if is_aiming:
		speed = minf(speed, walk_speed)
	# Movimiento relativo a la cámara (solo su yaw, sin inclinación).
	var cam_basis := Basis(Vector3.UP, _yaw)
	var direction := (cam_basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	# Brinco (decisión 2026-12-20): solo desde el suelo y sin
	# estar agachado; escondido o en conducto ya salió arriba,
	# así que aquí nunca se brinca en esos estados.
	if is_on_floor() and not is_crouching \
			and Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY

	if not is_on_floor():
		velocity += get_gravity() * delta

	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	move_and_slide()

	# Aterrizaje: venía en el aire y este frame toca el suelo →
	# se abre la ventana de ruido leve (ver _update_noise_level).
	if not _was_on_floor and is_on_floor():
		_land_noise_left = LAND_NOISE_DURATION
	_was_on_floor = is_on_floor()

	# El modelo gira hacia donde camina; en reposo conserva la orientación.
	if input_dir != Vector2.ZERO:
		var target_facing := atan2(-direction.x, -direction.z)
		_facing = lerp_angle(_facing, target_facing, 1.0 - exp(-11.0 * delta))
	visual.rotation.y = _facing

	_update_noise_level(input_dir)
	_update_camera(delta)


## Cámara: altura según postura, distancia según estado (escondido =
## cerrada) y visibilidad del modelo según la distancia real del brazo.
func _update_camera(delta: float) -> void:
	var target_height := RIG_HEIGHT_CROUCH if is_crouching else RIG_HEIGHT_STAND
	_rig_height = lerpf(_rig_height, target_height, 1.0 - exp(-8.0 * delta))
	rig.position.y = _rig_height

	# Distancia según estado: escondido manda (cierre total);
	# apuntando, el brazo se cierra sobre el hombro.
	var target_dist := camera_distance
	if is_aiming:
		target_dist = camera_aim_distance
	if is_hiding:
		target_dist = camera_hiding_distance
	spring.spring_length = lerpf(spring.spring_length, target_dist,
		1.0 - exp(-7.0 * delta))
	var hit := spring.get_hit_length()
	camera_close_active = is_hiding or hit < VISUAL_HIDE_DISTANCE
	visual.visible = not camera_close_active


## Traduce el estado de movimiento al nivel de ruido del GDD §3F:
## agacharse = muy bajo, caminar = bajo, correr = alto.
func _update_noise_level(input_dir: Vector2) -> void:
	if is_charging_weapon:
		current_noise_level = 0.5
	elif input_dir == Vector2.ZERO:
		current_noise_level = 0.0
	elif is_crouching:
		current_noise_level = 0.1
	elif is_running:
		current_noise_level = 0.8
	else:
		current_noise_level = 0.3
	# Chapoteo (Bloque 002): moverse en el agua delata más.
	if input_dir != Vector2.ZERO and not is_charging_weapon:
		current_noise_level = minf(current_noise_level + water_noise_bonus, 1.0)
	# Bolsa de monedas atada: ruido continuo al moverse — la trampa
	# no revela la posición; hace audible al portador (Etapa 2).
	if input_dir != Vector2.ZERO and coin_bag_attached:
		current_noise_level = maxf(current_noise_level,
			CoinBagTrap.ATTACHED_NOISE)
	# Aterrizaje del brinco: ruido leve durante su ventana, por
	# encima del silencio de estar quieto pero sin tapar un
	# ruido mayor en curso (correr, cargar el arma).
	if _land_noise_left > 0.0:
		current_noise_level = maxf(current_noise_level,
			LAND_NOISE_LEVEL)


## Resistencia (GDD §3I): correr en movimiento drena; cualquier otro
## estado regenera (agachado, más rápido). Al vaciarse, agotamiento
## hasta recuperar STAMINA_RECOVER_MIN — sin atajos.
func _update_stamina(delta: float, moving: bool) -> void:
	var want_run := Input.is_action_pressed("run") and not is_crouching
	if want_run and moving and not is_exhausted:
		stamina = maxf(stamina - STAMINA_RUN_DRAIN * delta, 0.0)
		if stamina <= 0.0:
			is_exhausted = true
	else:
		var regen := STAMINA_REGEN_CROUCH if is_crouching else STAMINA_REGEN
		regen *= room_stamina_regen_mult
		stamina = minf(stamina + regen * delta, STAMINA_MAX)
		if is_exhausted and stamina >= STAMINA_RECOVER_MIN:
			is_exhausted = false


## Pago fijo de resistencia (saltar una ventana, §3I). Devuelve la
## resistencia restante; si el pago vacía la reserva, hay agotamiento.
func spend_stamina(amount: float) -> float:
	stamina = maxf(stamina - amount, 0.0)
	if stamina <= 0.0:
		is_exhausted = true
	return stamina


func stamina_fraction() -> float:
	return stamina / STAMINA_MAX


## Ocultación efectiva frente a la visión enemiga (0..1): dentro de un
## escondite manda el escondite; fuera, agacharse da 0.3 y la sala
## suma su bono ambiental (fase 4) solo si no se corre. Fuera de un
## escondite nunca llega a ocultación total: tope 0.85.
func effective_concealment() -> float:
	if in_duct:
		return DuctLink.CONCEALMENT
	if is_hiding:
		return hiding_concealment
	var base := 0.3 if is_crouching else 0.0
	if not is_running:
		base += room_concealment_bonus
	return minf(base, 0.85)


## Velocidad efectiva actual (la usa el sistema de salud: herido = más lento).
func get_current_speed() -> float:
	var base := walk_speed
	if is_running:
		base = run_speed
	elif is_crouching:
		base = crouch_speed
	if coin_bag_attached:
		base *= CoinBagTrap.SPEED_MULT
	base *= health_speed_mult()
	if _hit_burst_left > 0.0:
		base *= HIT_BURST_MULT
	# El mismo tope del apuntar que aplica _physics_process.
	if is_aiming:
		base = minf(base, walk_speed)
	return base
