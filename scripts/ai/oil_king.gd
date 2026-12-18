class_name OilKing
extends Node3D
## THE OIL KING — cuerpo fisico del killer del Bloque 009 (GDD §3K).
##
## No es el Banco Central: no usa su FSM y no captura al jugador.
## Se mueve hacia el objetivo que le fija el nivel desde el
## OilKingSystem (la auditoria del ultimo nodo completado o un
## pico de consumo falso) o patrulla la camara de compensacion.
## El EMP no lo incapacita ni lo aturde: es una persona, no un
## dron. Sellado en su reserva por su propio corte queda
## incapacitado de forma permanente.

var target_position := Vector3.ZERO
var has_target := false
var target_source := "none"
var speed := 3.8
var speed_mult := 1.0
var defeated := false
var patrol_points: Array = []
var _patrol_idx := 0
var _wait := 0.0


func _physics_process(delta: float) -> void:
	if defeated:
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
		return
	var to := Vector3(dest.x, global_position.y, dest.z)
	var dir := to - global_position
	var dist := dir.length()
	if dist < 0.15:
		if has_target:
			has_target = false
		return
	dir = dir / dist
	var step: float = minf(speed * speed_mult * delta, dist)
	global_position += dir * step
	if dist > 0.01:
		look_at(global_position - dir, Vector3.UP)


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
