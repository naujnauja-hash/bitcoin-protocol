class_name HarvestLord
extends CharacterBody3D
## THE HARVEST LORD — cuerpo fisico del killer del Bloque 015 (GDD §3K).
##
## No es el Banco Central: no usa su FSM y no captura al jugador.
## Se mueve hacia el objetivo que le fija el nivel desde el
## HarvestLordSystem (la entrada legible mas reciente del libro o un
## senuelo de entrada falsa) o patrulla el archivo del gran libro.
## El EMP no lo incapacita ni lo aturde: es una persona, no un
## dron. Sellado en su archivo con el libro maestro ardiendo queda
## incapacitado de forma permanente.
##
## IDENTIDAD VIGENTE (Sr. Stone, 2026-12-19): el jefe de los
## bloques 013–015 es THE MASON, de LOS 7 (el 33rd Degree Mason).
## El nombre de este archivo es el identificador viejo del
## prototipo; el renombrado completo del codigo es la sesion
## INC-1, posterior a la Tarea 6 (correspondencia completa en el
## registro del README).
##
## Fase 1.5, Tarea 6: pasa de Node3D movido por codigo a
## CharacterBody3D + NavigationAgent3D (capa 3, mascara 3, capsula
## r=0.4 h=2.0 segun PROPUESTA-CUERPOS-TAREA6.md §2.1). El
## desplazamiento va por la ruta de navegacion con velocity +
## move_and_slide(), con la misma guarda de primera sincronizacion
## de los cuerpos ya migrados; los umbrales de llegada (objetivo
## 0.15 / patrulla 1.2) y la velocidad (3.8 x speed_mult) se
## conservan, evaluados sobre la distancia plana al destino final.
## El estado `reading` (consultando el libro) lo deja quieto,
## como hasta ahora.

var target_position := Vector3.ZERO
var has_target := false
var target_source := "none"
var speed := 3.8
var speed_mult := 1.0
var defeated := false
var reading := false  # consultando el libro: quieto y vulnerable (§3K)
var patrol_points: Array = []
var _patrol_idx := 0
var _wait := 0.0

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D

var _nav_synced := false


func _ready() -> void:
	NavigationServer3D.map_changed.connect(_on_nav_map_changed)
	_nav_sync_fallback()


func _nav_sync_fallback() -> void:
	for i in 3:
		await get_tree().physics_frame
	_nav_synced = true


func _on_nav_map_changed(_map: RID) -> void:
	if nav_agent and _map == nav_agent.get_navigation_map():
		_nav_synced = true


func _physics_process(delta: float) -> void:
	if defeated or reading:
		velocity = Vector3.ZERO
		return
	var dest := Vector3.ZERO
	var moving := false
	if has_target:
		dest = target_position
		moving = true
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
	var flat_dest := Vector3(dest.x, global_position.y, dest.z)
	if global_position.distance_to(flat_dest) < 0.15:
		velocity = Vector3.ZERO
		if has_target:
			has_target = false
		return
	if not _nav_synced or nav_agent == null:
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
	velocity = direction * (speed * speed_mult)
	velocity.y = 0.0
	move_and_slide()


func set_target(pos: Vector3, source: String) -> void:
	target_position = pos
	target_source = source
	has_target = true


func clear_target() -> void:
	has_target = false
	target_source = "none"


func mark_defeated() -> void:
	defeated = true
	has_target = false
	velocity = Vector3.ZERO
	_disable_body_collision()


## Tarea 6: un cuerpo caido no bloquea puertas ni rutas del jugador:
## capa a 0 y forma desactivada en el mismo metodo que marca el estado.
func _disable_body_collision() -> void:
	collision_layer = 0
	collision_mask = 0
	for child in get_children():
		var cs := child as CollisionShape3D
		if cs:
			cs.disabled = true
