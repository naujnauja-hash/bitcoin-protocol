class_name BankBoss
extends Node3D
## THE BANK BOSS — cuerpo fisico del killer del Bloque 003 (GDD §3K).
##
## No es el Banco Central: no usa su FSM, no captura al jugador y
## NUNCA conoce su posicion magicamente. Se mueve hacia el objetivo
## que le fija el nivel desde el BankBossSystem (una traza pasada o
## un senuelo) o patrulla los pasillos del archivo entre sus puntos.
## Su velocidad la modula el sistema (x0.7 con el indice de la deuda
## reordenado). Sellado en la boveda queda incapacitado de forma
## permanente: deja de moverse y de patrullar.

var target_position := Vector3.ZERO
var has_target := false
var target_source := "none"
var speed := 3.2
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
