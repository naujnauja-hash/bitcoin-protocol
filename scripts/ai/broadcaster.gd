class_name Broadcaster
extends Node3D
## THE BROADCASTER — cuerpo fisico del killer del Bloque 006 (GDD §3K).
##
## No es el Banco Central: no usa su FSM y no captura al jugador.
## Se mueve hacia el objetivo que le fija el nivel desde el
## BroadcasterSystem (un punto de intercepcion o una senal falsa)
## o patrulla el salon de paquetes. Su visor sensorial puede
## quedar ATURDIDO por un EMP cercano (no se mueve mientras dura;
## nunca queda incapacitado por ello). Encerrado en la esclusa de
## mantenimiento queda incapacitado de forma permanente.

var target_position := Vector3.ZERO
var has_target := false
var target_source := "none"
var speed := 4.0
var speed_mult := 1.0
var stunned := false
var defeated := false
var patrol_points: Array = []
var _patrol_idx := 0
var _wait := 0.0


func _physics_process(delta: float) -> void:
	if defeated or stunned:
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


func set_stunned(value: bool) -> void:
	stunned = value


func mark_defeated() -> void:
	defeated = true
	has_target = false
