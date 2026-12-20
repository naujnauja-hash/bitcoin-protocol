extends CharacterBody3D
## Dron Scout (GDD §3E): patrulla, detecta por visión real (distancia +
## línea de vista) y transmite la posición del jugador al Banco Central.
## El EMP lo desactiva temporalmente vía disable_for() (grupo
## "electronic_enemies"). Nunca conoce la posición del jugador sin verlo.
##
## Fase 1.5, Tarea 6: cuerpo físico CharacterBody3D flotante
## (MOTION_MODE_FLOATING), capa 4 (drones, valor 8), máscara 3
## (mundo_estatico + jugador), esfera r=0.45 creada por los builders.
## El desplazamiento usa velocity + move_and_slide(): una pared alta
## ya detiene/desliza al dron en vez de ser atravesada. Sin
## NavigationAgent3D (ver PROPUESTA-CUERPOS-TAREA6.md §2.2).

@export var patrol_points: Array[Node3D] = []
## Espera al llegar a cada punto de patrulla (s). 0 = sin espera
## (el comportamiento de siempre: Scouts, Hunters y Guardianes de
## nodo no esperan). El Guardian de la esclusa del Bloque 001 lo
## pone a GuardianDrone.COVERAGE_WAIT_SECONDS desde el nivel:
## su cobertura es ROTATIVA (diseño del mapa §4.6) — 20 s en la
## tesorería y 20 s en la esclusa, nunca atrincherado.
@export var patrol_wait_time := 0.0:
	set(value):
		patrol_wait_time = value
		# Reajustar el valor con una espera en curso la acorta
		# hasta el nuevo valor (nunca la alarga): la espera
		# restante no puede quedar por encima del valor vigente.
		if _patrol_waiting:
			_patrol_wait_left = minf(_patrol_wait_left, value)
## Índices de la ruta donde SÍ se espera (si la lista no está
## vacía): los demás puntos son pasos de tránsito que se cruzan
## sin esperar — p. ej. el carril que rodea un obstáculo entre
## dos puestos de cobertura. Vacía = se espera en todos.
@export var patrol_wait_indices: Array[int] = []
@export var patrol_speed := 2.2
@export var chase_speed := 3.4
@export var view_distance := 11.0
@export var hover_height := 2.3

var disabled := false
## Multiplicador de visión del Threat Director activo (neutro 1.0).
var director_view_multiplier := 1.0

## Flipper (GDD §3E): si flipped, este dron es aliado del jugador hasta
## que lo destruyan (sin temporizador). destroyed es su estado final.
var flipped := false
var destroyed := false
var ally_health := 3
var _jam_cooldown := 0.0
var _bank_damage_accum := 0.0

## Investigación por sonido (Sound Manager, GDD §3F): último ruido
## fuerte oído y tiempo que seguirá investigándolo.
var _noise_target := Vector3.ZERO
var _noise_timer := 0.0

var _player: Node3D
var _bank: Node3D
var _patrol_index := 0
## Espera rotativa en curso en el punto de patrulla actual.
var _patrol_waiting := false
var _patrol_wait_left := 0.0
var _disable_timer := 0.0
var _detect_timer := 0.0
var _alert_cooldown := 0.0
var detection := 0.0
var _bob := 0.0
var _eye_light: OmniLight3D
var _eye_mesh: MeshInstance3D


func _ready() -> void:
	motion_mode = CharacterBody3D.MOTION_MODE_FLOATING
	collision_layer = 8  # capa 4: drones
	collision_mask = 3  # mundo_estatico(1) + jugador(2)
	add_to_group("electronic_enemies")
	_player = get_tree().get_first_node_in_group("player") as Node3D
	_bank = get_tree().get_first_node_in_group("central_bank") as Node3D
	_eye_light = get_node_or_null("EyeLight") as OmniLight3D
	_eye_mesh = get_node_or_null("Eye") as MeshInstance3D


## Tarea 6: al caer (incapacitado o destruido) el cuerpo deja de
## bloquear: forma desactivada y capa a 0 en el mismo método que
## marca el estado.
func _disable_body_collision() -> void:
	collision_layer = 0
	collision_mask = 0
	velocity = Vector3.ZERO
	for child in get_children():
		if child is CollisionShape3D:
			(child as CollisionShape3D).disabled = true


## Tarea 6: desplazamiento flotante con colisión. Conserva la
## precisión de llegada anterior (paso = min(velocidad*delta,
## distancia restante)) pero la aplica como velocity +
## move_and_slide(), así el motor resuelve choques y deslizamientos.
func _fly_toward(dest: Vector3, speed: float, delta: float) -> void:
	var dir := dest - global_position
	if dir.length() <= 0.05 or delta <= 0.0:
		velocity = Vector3.ZERO
		return
	velocity = dir.normalized() * (minf(speed * delta, dir.length()) / delta)
	move_and_slide()
	var flat := Vector3(dir.x, 0, dir.z)
	if flat.length() > 0.1:
		look_at(global_position + flat, Vector3.UP)


## Flipper: el jugador domina este dron. Pasa a ser aliado hasta que lo
## destruyan: deja de pertenecer a "electronic_enemies" (el EMP del
## jugador ya no lo apaga) y su ojo cambia al naranja Bitcoin.
## Devuelve false si ya no puede ser dominado.
func flip_to_ally() -> bool:
	if flipped or destroyed:
		return false
	flipped = true
	disabled = false
	detection = 0.0
	ally_health = 3
	remove_from_group("electronic_enemies")
	add_to_group("ally_drones")
	_set_eye(Color(1.0, 0.55, 0.1), Color(1.0, 0.5, 0.15))
	return true


## Daño al dron aliado (intercepciones contra drones hostiles o el
## Banco Central alcanzándolo). A 0 de salud queda destruido: cae,
## se apaga y ya no puede volver a dominarse ni a patrullar.
func damage_ally(amount: int) -> void:
	if not flipped or destroyed:
		return
	ally_health -= amount
	if ally_health <= 0:
		destroyed = true
		flipped = false
		detection = 0.0
		_disable_body_collision()
		remove_from_group("ally_drones")
		if _eye_light:
			_eye_light.visible = false
		_set_eye(Color(0.05, 0.05, 0.05), Color(0, 0, 0))


func _set_eye(albedo: Color, light_color: Color) -> void:
	if _eye_mesh:
		var mat := StandardMaterial3D.new()
		mat.albedo_color = albedo * 0.3
		mat.emission_enabled = true
		mat.emission = albedo
		mat.emission_energy_multiplier = 4.0
		_eye_mesh.material_override = mat
	if _eye_light:
		_eye_light.light_color = light_color
		_eye_light.visible = true


## Intercepción aliada: si un dron hostil activo está a menos de 5.5 m,
## lo desactiva 6 s a costa de 1 punto de salud propio. Lo llama el
## bucle físico con enfriamiento y también las pruebas headless.
func ally_try_jam() -> bool:
	if not flipped or destroyed:
		return false
	for other in get_tree().get_nodes_in_group("electronic_enemies"):
		if other == self or not (other is Node3D):
			continue
		if bool(other.get("disabled")) or bool(other.get("destroyed")):
			continue
		if global_position.distance_to(other.global_position) <= 5.5:
			if other.has_method("disable_for"):
				other.disable_for(6.0)
			damage_ally(1)
			_jam_cooldown = 3.0
			return true
	return false


## Arsenal (GDD §3J): incapacitado por FRANKENSTEIN o un arma de fuego.
## Es un secuace, no el Banco Central: puede quedar fuera de combate de
## forma permanente dentro del nivel. Cae, se apaga y sale del grupo
## electrónico (ni EMP ni Flipper lo tocan ya).
var incapacitated := false


func incapacitate() -> void:
	if incapacitated or destroyed:
		return
	incapacitated = true
	disabled = true
	detection = 0.0
	_disable_body_collision()
	remove_from_group("electronic_enemies")
	if _eye_light:
		_eye_light.visible = false
	_set_eye(Color(0.05, 0.05, 0.05), Color(0, 0, 0))


## EMP: apaga el dron durante `seconds` (cae y queda oscuro).
## Un dron aliado o destruido no responde al EMP del jugador.
func disable_for(seconds: float) -> void:
	if flipped or destroyed:
		return
	disabled = true
	detection = 0.0
	_disable_timer = maxf(seconds, 0.5)
	if _eye_light:
		_eye_light.visible = false


## El Sound Manager le entrega un ruido ya propagado por zonas: si le
## llega con fuerza, va a investigar la posición DEL EVENTO (nunca la
## del jugador si no coincide) y su sospecha sube un escalón.
func hear_sound(sound_position: Vector3, intensity: float) -> void:
	if disabled or flipped or destroyed:
		return
	if intensity >= 0.45:
		_noise_target = sound_position
		_noise_timer = 4.0
		detection = maxf(detection, 0.3)


func get_noise_target() -> Vector3:
	return _noise_target


## Espera rotativa (patrulla con espera): ¿está quieto en su
## puesto cumpliendo la espera de cobertura?
func is_patrol_waiting() -> bool:
	return _patrol_waiting


## Segundos que le quedan de espera en el puesto actual.
func patrol_wait_remaining() -> float:
	return _patrol_wait_left


## Índice del punto de patrulla vigente (el puesto donde espera
## o hacia el que vuela).
func current_patrol_index() -> int:
	return _patrol_index


func _cancel_patrol_wait() -> void:
	_patrol_waiting = false
	_patrol_wait_left = 0.0


func _physics_process(delta: float) -> void:
	_bob += delta
	_noise_timer = maxf(_noise_timer - delta, 0.0)
	if destroyed or incapacitated:
		global_position.y = move_toward(global_position.y, 0.45, delta * 1.5)
		return
	if flipped:
		_ally_process(delta)
		return
	if disabled:
		_disable_timer -= delta
		global_position.y = move_toward(global_position.y, 0.45, delta * 1.5)
		if _disable_timer <= 0.0:
			disabled = false
			if _eye_light:
				_eye_light.visible = true
		return

	_alert_cooldown = maxf(_alert_cooldown - delta, 0.0)
	var sees := _update_detection(delta)

	var target := Vector3.ZERO
	var speed := patrol_speed
	if sees or detection > 0.4:
		_cancel_patrol_wait()
		# Se acerca al jugador manteniendo ~3 m: presión sin tocarlo.
		if _player:
			var to_p := _player.global_position - global_position
			to_p.y = 0.0
			if to_p.length() > 3.0:
				target = global_position + to_p
			else:
				target = global_position
			speed = chase_speed
	elif _noise_timer > 0.0:
		_cancel_patrol_wait()
		# Investigar el último ruido oído hasta llegar a su origen.
		target = _noise_target
		if Vector2(global_position.x - target.x, global_position.z - target.z).length() < 1.2:
			_noise_timer = 0.0
	elif not patrol_points.is_empty():
		var p := patrol_points[_patrol_index]
		if p:
			target = p.global_position
			var flat_dist := Vector2(global_position.x - target.x,
				global_position.z - target.z).length()
			if _patrol_waiting:
				# Cobertura rotativa: quieto en el puesto hasta que
				# la espera se cumple; solo entonces rota al otro.
				_patrol_wait_left -= delta
				target = global_position
				if _patrol_wait_left <= 0.0:
					_patrol_waiting = false
					_patrol_wait_left = 0.0
					_patrol_index = (_patrol_index + 1) % patrol_points.size()
					target = patrol_points[_patrol_index].global_position
			elif flat_dist < 1.0:
				var waits_here := patrol_wait_time > 0.0 and (
					patrol_wait_indices.is_empty()
					or patrol_wait_indices.has(_patrol_index))
				if waits_here:
					_patrol_waiting = true
					_patrol_wait_left = patrol_wait_time
					target = global_position
				else:
					_patrol_index = (_patrol_index + 1) % patrol_points.size()
					target = patrol_points[_patrol_index].global_position

	if target != Vector3.ZERO:
		var dest := Vector3(target.x, hover_height + sin(_bob * 2.0) * 0.15, target.z)
		_fly_toward(dest, speed, delta)
	else:
		velocity = Vector3.ZERO


## Comportamiento aliado: sigue al jugador manteniendo ~2.4 m, intercepta
## drones hostiles cercanos (ally_try_jam) y el Banco Central puede
## destruirlo si lo alcanza (daño acumulado a menos de 3.2 m).
func _ally_process(delta: float) -> void:
	_jam_cooldown = maxf(_jam_cooldown - delta, 0.0)
	if _player:
		var anchor := _player.global_position + Vector3(1.6, 0, -1.6)
		var dest := Vector3(anchor.x, hover_height + sin(_bob * 2.0) * 0.15, anchor.z)
		var dir := dest - global_position
		if dir.length() > 0.15:
			_fly_toward(dest, chase_speed, delta)
		else:
			velocity = Vector3.ZERO
	if _jam_cooldown <= 0.0:
		ally_try_jam()
	if _bank and global_position.distance_to(_bank.global_position) <= 3.2:
		_bank_damage_accum += delta
		if _bank_damage_accum >= 1.0:
			_bank_damage_accum = 0.0
			damage_ally(1)
	else:
		_bank_damage_accum = 0.0


func _update_detection(delta: float) -> bool:
	if _player == null:
		return false
	_detect_timer -= delta
	if _detect_timer > 0.0:
		return detection > 0.5
	_detect_timer = 0.2
	var seen := false
	# Escondites (GDD §3G; corrección 2026-12-19): mientras el jugador
	# está escondido, el dron NO lo ve — en ningún escondite. Antes
	# solo el armario (ocultación >= 0.99) era invisible; en la mesa
	# o la zona oscura el dron lo detectaba al pasar por delante,
	# porque su raycast de oclusión vuela por encima del mueble (el
	# escondite no tiene cuerpo de colisión que lo bloquee).
	if _player.get("is_hiding"):
		detection = maxf(detection - 0.15, 0.0)
		return false
	var effective_view := view_distance * director_view_multiplier
	var dist := global_position.distance_to(_player.global_position)
	if dist <= effective_view:
		# T1 (Etapa 2): la visión del dron ES Perception.check, el
		# mismo sistema que la del Banco — sin cono (el dron mira en
		# todas direcciones, como hasta ahora) y con las tres
		# muestras del cuerpo; su medidor `detection` sigue siendo
		# su forma de exposición gradual.
		var r := Perception.check(
			get_world_3d().direct_space_state,
			global_position + Vector3(0, 0.1, 0),
			-global_transform.basis.z,
			_player, effective_view, 180.0, [get_rid()])
		seen = bool(r.get("visible", false))
	if seen:
		detection = minf(detection + 0.35, 1.0)
		if detection >= 1.0 and _alert_cooldown <= 0.0 and _bank and _bank.has_method("player_spotted"):
			_bank.player_spotted(_player.global_position)
			_alert_cooldown = 1.5
	else:
		detection = maxf(detection - 0.15, 0.0)
	if _eye_light:
		_eye_light.light_energy = 0.6 + detection * 2.2
	return seen
