class_name BankBoss
extends CharacterBody3D
## THE BANK BOSS — cuerpo fisico del killer del Bloque 003 (GDD §3K).
##
## No es el Banco Central: no usa su FSM, no captura al jugador y
## NUNCA conoce su posicion magicamente. Se mueve hacia el objetivo
## que le fija el nivel desde el BankBossSystem (una traza pasada o
## un senuelo) o patrulla los pasillos del archivo entre sus puntos.
## Su velocidad la modula el sistema (x0.7 con el indice de la deuda
## reordenado). Sellado en la boveda queda incapacitado de forma
## permanente: deja de moverse y de patrullar.
##
## Fase 1.5, Tarea 6: pasa de Node3D movido por codigo a
## CharacterBody3D + NavigationAgent3D (capa 3, mascara 3, capsula
## ancha r=0.55 h=2.0 segun PROPUESTA-CUERPOS-TAREA6.md §2.1: su
## malla es ancha y una capsula de 0.4 lo dejaria atravesar esquinas
## con los hombros visuales fuera). El desplazamiento va por la
## ruta de navegacion con velocity + move_and_slide(), con la
## misma guarda de primera sincronizacion del Banco y del Auditor;
## los umbrales de llegada (objetivo 0.15 / patrulla 1.2) y la
## velocidad (3.2 x speed_mult) se conservan, evaluados sobre la
## distancia plana al destino final.

var target_position := Vector3.ZERO
var has_target := false
var target_source := "none"
var speed := 3.2
var speed_mult := 1.0
var defeated := false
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
	if defeated:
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
