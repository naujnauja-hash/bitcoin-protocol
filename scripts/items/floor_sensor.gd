class_name FloorSensor
extends Node3D
## Zona de sensor de suelo (Etapa 2 del Bloque 001, §4.5 del
## diseño del mapa; «NUESTROS NÚMEROS» #26 y #29).
##
## El sensor NO ve ni revela a nadie: cuando un cuerpo lo cruza
## SIN agacharse, registra un PASO — un dato de hábito que el
## Threat Director suma (register_sensor_step) y la telemetría
## guarda. Quien investiga sigue siendo el Banco, por sus reglas
## y con posiciones de eventos, nunca con la posición del jugador.
## Regla madre intacta: ningún canal nuevo conoce la posición
## del jugador por magia; el sensor solo sabe que ALGUIEN cruzó
## SU zona, que es exactamente lo que un sensor de suelo sabe.
##
## Reglas aprobadas (§4.5):
##  - Agachado NO se dispara (cruzar agachado es la respuesta).
##  - Junto a cada zona hay una CONSOLA: agachado y quieto junto
##    a ella, 4 s sostenidos desactivan el sensor para el resto
##    del bloque (moverse o levantarse reinicia el avance).
##  - Sensor dormido (#26): tras 60 s quieto en el mismo
##    escondite o zona dentro del radio de despertar, el sensor
##    DESPIERTA y registra el paso igualmente — quedarse parado
##    también es una decisión con precio. Despertar no caza a
##    nadie: registra el mismo paso, por el mismo canal.
##
## Construcción modular (orden de producción del Bloque 001):
## todos los valores viven AQUÍ; el nivel solo coloca las zonas
## y las consolas, y el Director solo recibe el conteo de pasos.

## Segundos agachado junto a la consola para desactivar (#29).
const DISABLE_TIME := 4.0
## Segundos que dura el parpadeo del golpe EMP en el piloto
## (capa visible, DECISION-EMP-ANIMACION-RADIO-2026-12-21).
const HIT_FLASH_TIME := 0.6
## Quietud que despierta a un sensor cercano (#26).
const STILL_WAKE_TIME := 60.0
## Radio en el que la quietud prolongada despierta al sensor.
const WAKE_RADIUS := 4.0
## Distancia máxima a la consola para poder desactivar.
const CONSOLE_RANGE := 1.6

## Las 5 zonas del Bloque 001 (§4.5): id, centro (x, z) y radio.
## Umbral de la puerta sellable F<->J · aproximación a la esclusa
## de K · las dos bocas de conducto de L (bombas->C y técnico->J)
## · el cruce del canal de I (el vano E<->I se camina en z=24).
const ZONES_001: Array[Dictionary] = [
	{"id": "fj_umbral", "center": Vector3(0, 0, -27.0), "radius": 2.0,
		"console": Vector3(2.8, 0, -25.2)},
	{"id": "k_esclusa", "center": Vector3(36, 0, 0), "radius": 2.5,
		"console": Vector3(33.2, 0, 3.2)},
	{"id": "l_boca_bombas", "center": Vector3(-30, 0, 13), "radius": 1.5,
		"console": Vector3(-30, 0, 10.2)},
	{"id": "l_boca_tecnico", "center": Vector3(-34, 0, -30.5), "radius": 1.5,
		"console": Vector3(-31.2, 0, -30.5)},
	{"id": "i_canal", "center": Vector3(20, 0, 24), "radius": 2.0,
		"console": Vector3(22.8, 0, 26.5)},
]

enum SensorState { ARMED, DISABLED }

var state: int = SensorState.ARMED
## Identificador de la zona (lo asigna el nivel desde ZONES_001).
var sensor_id := ""
## Radio de la zona de suelo (m).
var zone_radius := 2.0
## Posición de la consola de desactivación de esta zona.
var console_position := Vector3.ZERO
## Progreso de desactivación en curso (segundos agachado).
var disable_progress := 0.0
## Quietud acumulada dentro del radio de despertar (segundos).
var still_time := 0.0
## Pasos registrados por esta zona.
var steps_registered := 0
## Segundos de apagado por EMP que quedan (0 = sensor activo).
var emp_disabled_remaining := 0.0
## Segundos de parpadeo del golpe EMP que quedan (0 = sin golpe).
var emp_hit_flash_remaining := 0.0

var _was_inside := false
var _pilot_mat: StandardMaterial3D = null

signal step_registered(sensor: FloorSensor)
signal woke(sensor: FloorSensor)
signal disabled(sensor: FloorSensor)


func _ready() -> void:
	add_to_group("floor_sensors")
	# Marcador funcional mínimo (el aspecto final es la Etapa 5):
	# una placa baja en el suelo con su piloto rojo — el rojo solo
	# señala amenaza en puntos pequeños (diseño §4.10) — y la
	# consola como bloque bajo junto a la zona.
	var plate := MeshInstance3D.new()
	var plate_mesh := BoxMesh.new()
	plate_mesh.size = Vector3(zone_radius * 1.4, 0.04, zone_radius * 1.4)
	plate.mesh = plate_mesh
	plate.position.y = 0.02
	var plate_mat := StandardMaterial3D.new()
	plate_mat.albedo_color = Color(0.16, 0.16, 0.18)
	plate_mat.metallic = 0.6
	plate_mat.roughness = 0.5
	plate.material_override = plate_mat
	add_child(plate)
	var pilot := MeshInstance3D.new()
	var pilot_mesh := SphereMesh.new()
	pilot_mesh.radius = 0.05
	pilot_mesh.height = 0.1
	pilot.mesh = pilot_mesh
	pilot.position = Vector3(zone_radius * 0.6, 0.09, 0)
	var pilot_mat := StandardMaterial3D.new()
	pilot_mat.albedo_color = Color(0.7, 0.13, 0.17)
	pilot_mat.emission_enabled = true
	pilot_mat.emission = Color(0.7, 0.13, 0.17)
	pilot_mat.emission_energy_multiplier = 1.5
	pilot.material_override = pilot_mat
	_pilot_mat = pilot_mat
	pilot.name = "Pilot"
	add_child(pilot)
	var console_box := MeshInstance3D.new()
	var console_mesh := BoxMesh.new()
	console_mesh.size = Vector3(0.5, 0.9, 0.3)
	console_box.mesh = console_mesh
	console_box.position = console_position - global_position \
		+ Vector3(0, 0.45, 0)
	var console_mat := StandardMaterial3D.new()
	console_mat.albedo_color = Color(0.22, 0.23, 0.26)
	console_mat.metallic = 0.7
	console_mat.roughness = 0.4
	console_box.material_override = console_mat
	add_child(console_box)


## ¿Está `body_pos` dentro de la zona de suelo? Distancia
## horizontal contra el radio; la altura no cuenta.
func is_inside(body_pos: Vector3) -> bool:
	var flat := Vector2(body_pos.x - global_position.x,
		body_pos.z - global_position.z)
	return flat.length() <= zone_radius


## ¿Está `body_pos` junto a la consola de esta zona?
func is_at_console(body_pos: Vector3) -> bool:
	return body_pos.distance_to(console_position) <= CONSOLE_RANGE


## Desactivación temporal por EMP (GDD §3E: el EMP afecta a
## drones Y sensores; esta ruta no existía — arreglo del
## playtest 2026-12-20). A diferencia de la consola, que
## desactiva para el resto del bloque, el EMP apaga el sensor
## solo durante su duración diseñada (12 s): no registra
## pasos ni acumula despertar mientras dura, y su piloto se
## atenúa para que el efecto se vea en el mundo.
func disable_for(seconds: float) -> void:
	emp_disabled_remaining = maxf(emp_disabled_remaining, seconds)


## ¿Está el sensor apagado por un EMP en curso?
func is_emp_disabled() -> bool:
	return emp_disabled_remaining > 0.0


## Reacción visible al golpe del EMP (gancho genérico de la
## DECISION-EMP-ANIMACION-RADIO-2026-12-21: lo llama el
## dispositivo EMP sobre cada blanco que desactiva; los drones
## lo implementarán igual cuando entren en el tramo del
## Watcher). El piloto parpadea con destellos rápidos durante
## HIT_FLASH_TIME y después queda atenuado mientras dure el
## apagado — el paso a desactivado se ve, no solo se sabe.
## Las chispas en la posición las pone el propio EMP (genéricas
## para todo blanco); esto es la reacción propia del sensor.
func play_emp_hit_visual() -> void:
	emp_hit_flash_remaining = HIT_FLASH_TIME


## ¿Está el sensor mostrando el golpe del EMP ahora mismo?
func is_showing_emp_hit() -> bool:
	return emp_hit_flash_remaining > 0.0


func _process(delta: float) -> void:
	if emp_disabled_remaining > 0.0:
		emp_disabled_remaining = maxf(
			emp_disabled_remaining - delta, 0.0)
	if emp_hit_flash_remaining > 0.0:
		emp_hit_flash_remaining = maxf(
			emp_hit_flash_remaining - delta, 0.0)
	if _pilot_mat != null:
		if emp_hit_flash_remaining > 0.0:
			# Parpadeo del golpe: destellos rápidos encendido/
			# apagado mientras dura la reacción.
			var phase := int(emp_hit_flash_remaining * 20.0) % 2
			_pilot_mat.emission_energy_multiplier = \
				2.6 if phase == 0 else 0.05
		else:
			_pilot_mat.emission_energy_multiplier = \
				0.15 if is_emp_disabled() else 1.5


## Comprueba un cuerpo que cruza la zona. Dispara UNA vez por
## entrada (al salir y volver a entrar puede disparar otra) y
## solo si el sensor está armado y el cuerpo NO va agachado.
## Devuelve si registró el paso en esta llamada.
func step_check(body_pos: Vector3, crouching: bool) -> bool:
	var inside := is_inside(body_pos)
	var entered := inside and not _was_inside
	_was_inside = inside
	if state != SensorState.ARMED or is_emp_disabled() \
			or crouching or not entered:
		return false
	_register_step()
	return true


## Avanza la quietud de un cuerpo cercano. Si el cuerpo lleva
## STILL_WAKE_TIME segundos quieto dentro del radio de despertar
## (en un escondite o en la zona misma), el sensor despierta y
## registra el paso por el mismo canal — sin revelar nada más.
## `moving` reinicia la cuenta. Devuelve si despertó ahora.
func still_tick(delta: float, body_pos: Vector3, moving: bool) -> bool:
	if state != SensorState.ARMED:
		return false
	if is_emp_disabled():
		# Apagado por EMP: tampoco acumula quietud de despertar.
		still_time = 0.0
		return false
	if moving or global_position.distance_to(body_pos) > WAKE_RADIUS:
		still_time = 0.0
		return false
	still_time += delta
	if still_time < STILL_WAKE_TIME:
		return false
	still_time = 0.0
	_register_step()
	woke.emit(self)
	return true


## Avanza la desactivación desde la consola: exige estar junto a
## ella, agachado y quieto durante DISABLE_TIME segundos. Al
## completar, el sensor queda DISABLED para el resto del bloque.
## Devuelve si se desactivó en esta llamada.
func disable_tick(delta: float, body_pos: Vector3, crouching: bool,
		moving: bool) -> bool:
	if state != SensorState.ARMED:
		return false
	if not crouching or moving or not is_at_console(body_pos):
		disable_progress = 0.0
		return false
	disable_progress += delta
	if disable_progress < DISABLE_TIME:
		return false
	state = SensorState.DISABLED
	disable_progress = 0.0
	disabled.emit(self)
	return true


## Interrumpir la desactivación (moverse, levantarse, alejarse)
## pierde el progreso: exige los 4 s enteros en postura.
func interrupt_disable() -> void:
	disable_progress = 0.0


func _register_step() -> void:
	steps_registered += 1
	step_registered.emit(self)
