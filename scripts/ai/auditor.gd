class_name Auditor
extends CharacterBody3D
## AUDITOR — primer secuaz humano del Banco Central (Bloque 008
## THE UPLINK, GDD §3K y §5): una de las clases de elite en que
## quedaron los ejecutores retirados como jefes. No es el Banco
## Central: no usa su FSM, no captura al jugador y NUNCA conoce
## su posicion magicamente.
##
## Se mueve como el BANK BOSS (objetivo fijado desde fuera o
## patrulla entre puntos), pero ademas VIGILA: si el jugador
## entra en su radio de vision sin ocultacion total, su
## deteccion sube (mas despacio con ocultacion parcial y mas
## rapido bajo el haz de subida) y al llenarse REPORTA la
## ultima posicion vista (senal report_player): el Banco
## investiga ese punto, nunca una posicion magica. Tras
## reportar, su reporte entra en enfriamiento.
##
## Es un secuaz (§3J): esta en el grupo "electronic_enemies"
## por su equipo de vigilancia, asi que el EMP lo aturde
## (disable_for: su equipo se reinicia y no ve ni se mueve),
## FRANKENSTEIN puede incapacitarlo y la GHOST tambien
## (incapacitate: fuera de combate permanente en el nivel).
## El Flipper NO lo domina: no tiene flip_to_ally, y dominar
## maquinas menores no incluye personas (§3E).

signal report_player(seen_position: Vector3)

const VIEW_RADIUS := 11.0
const DETECT_RATE := 0.6
const DETECT_DECAY := 0.35
const REPORT_COOLDOWN := 8.0

var target_position := Vector3.ZERO
var has_target := false
var target_source := "none"
var speed := 3.0
var patrol_points: Array = []
var detection := 0.0
var last_seen_position := Vector3.ZERO
var disabled := false
var incapacitated := false
var destroyed := false
var flipped := false
var _patrol_idx := 0
var _wait := 0.0
var _disable_left := 0.0
var _report_cd := 0.0
var _inspect_left := 0.0

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D

## El mapa de navegación aún no hizo su primera sincronización: consultar
## rutas antes de eso produce el error de NavigationServer «before first
## map synchronization» (Fase 1.5, Tarea 5). Misma guarda que el Banco
## Central (Tarea 6: el Auditor pasa a cuerpo físico con navegación).
var _nav_synced := false


func _ready() -> void:
	add_to_group("electronic_enemies")
	add_to_group("auditors")
	NavigationServer3D.map_changed.connect(_on_nav_map_changed)
	_nav_sync_fallback()


## Respaldo de la espera: tras tres frames físicos el mapa ya es válido
## aunque la señal se hubiera perdido (mismo patrón que el Banco).
func _nav_sync_fallback() -> void:
	for i in 3:
		await get_tree().physics_frame
	_nav_synced = true


func _on_nav_map_changed(_map: RID) -> void:
	if nav_agent and _map == nav_agent.get_navigation_map():
		_nav_synced = true


func _physics_process(delta: float) -> void:
	if incapacitated:
		return
	if _disable_left > 0.0:
		_disable_left -= delta
		if _disable_left <= 0.0:
			disabled = false
		return
	if _report_cd > 0.0:
		_report_cd -= delta
	var dest := Vector3.ZERO
	var moving := false
	if has_target:
		dest = target_position
		moving = true
		if global_position.distance_to(Vector3(dest.x, global_position.y, dest.z)) < 1.2:
			# Llego al punto de auditoria: inspecciona y suelta.
			_inspect_left += delta
			moving = false
			if _inspect_left > 3.0:
				_inspect_left = 0.0
				clear_target()
	elif not patrol_points.is_empty():
		dest = patrol_points[_patrol_idx]
		moving = true
		if global_position.distance_to(Vector3(dest.x, global_position.y, dest.z)) < 1.2:
			_wait += delta
			if _wait > 1.5:
				_wait = 0.0
				_patrol_idx = (_patrol_idx + 1) % patrol_points.size()
			moving = false
	if not moving:
		velocity = Vector3.ZERO
		return
	# Distancia plana al destino FINAL (los umbrales de llegada de la
	# clase no cambian con el cuerpo físico, Tarea 6): el desplazamiento
	# en sí va por la ruta de navegación con move_and_slide().
	var flat_dest := Vector3(dest.x, global_position.y, dest.z)
	if global_position.distance_to(flat_dest) < 0.15:
		velocity = Vector3.ZERO
		if has_target:
			has_target = false
		return
	if not _nav_synced or nav_agent == null:
		# Sin la primera sincronización del mapa no hay ruta válida que
		# consultar; el Auditor espera en su sitio este frame.
		velocity = Vector3.ZERO
		return
	nav_agent.target_position = dest
	if nav_agent.is_navigation_finished():
		velocity = Vector3.ZERO
		return
	var next_position := nav_agent.get_next_path_position()
	var direction := next_position - global_position
	direction.y = 0.0
	if direction.length() < 0.05:
		velocity = Vector3.ZERO
		return
	direction = direction.normalized()
	var target_basis := Basis.looking_at(direction, Vector3.UP)
	global_transform.basis = global_transform.basis.slerp(target_basis, 0.15)
	velocity = direction * speed
	velocity.y = 0.0
	move_and_slide()


## El nivel le fija el objetivo de auditoria: la posicion de
## un nodo completado (nunca la posicion actual del jugador).
func set_audit_target(pos: Vector3) -> void:
	target_position = pos
	target_source = "audit"
	has_target = true
	_inspect_left = 0.0


func clear_target() -> void:
	has_target = false
	target_source = "none"


## Observacion del jugador durante `delta`: vision por radio
## y ocultacion (total = invisible; parcial = deteccion mas
## lenta), amplificada por el haz de subida (vision_mult).
## Al llenarse la deteccion REPORTA la ultima posicion vista
## y la devuelve en el diccionario; el nivel la entrega al
## Banco Central. Sin reporte devuelve reported=false.
func observe(player_pos: Vector3, concealment: float, delta: float, vision_mult := 1.0) -> Dictionary:
	if incapacitated or disabled:
		return {"seen": false, "reported": false, "detection": detection}
	var seen := false
	if concealment < 0.99:
		seen = global_position.distance_to(player_pos) <= VIEW_RADIUS * vision_mult
	if seen:
		last_seen_position = player_pos
		detection = minf(detection + DETECT_RATE * (1.0 - clampf(concealment, 0.0, 0.85)) * delta, 1.0)
	else:
		detection = maxf(detection - DETECT_DECAY * delta, 0.0)
	var reported := false
	if seen and detection >= 1.0 and _report_cd <= 0.0:
		reported = true
		_report_cd = REPORT_COOLDOWN
		detection = 0.0
		report_player.emit(last_seen_position)
	return {"seen": seen, "reported": reported, "detection": detection}


## EMP (§3E): su equipo de vigilancia se reinicia durante
## `seconds` — no se mueve ni detecta. No es un dron: el EMP
## no lo incapacita ni lo domina.
func disable_for(seconds: float) -> void:
	if incapacitated:
		return
	disabled = true
	detection = 0.0
	_disable_left = maxf(seconds, 0.5)


## Arsenal (§3J): incapacitado por FRANKENSTEIN o la GHOST.
## Un secuaz, no el Banco Central: queda fuera de combate de
## forma permanente en el nivel y sale del grupo electronico.
func incapacitate() -> void:
	if incapacitated:
		return
	incapacitated = true
	disabled = true
	detection = 0.0
	has_target = false
	velocity = Vector3.ZERO
	_disable_body_collision()
	remove_from_group("electronic_enemies")
	var eye := get_node_or_null("Visor") as MeshInstance3D
	if eye:
		eye.visible = false


## Tarea 6: un cuerpo caído no bloquea puertas ni rutas del jugador:
## capa a 0 y forma desactivada en el mismo método que marca el estado.
func _disable_body_collision() -> void:
	collision_layer = 0
	collision_mask = 0
	for child in get_children():
		var cs := child as CollisionShape3D
		if cs:
			cs.disabled = true
