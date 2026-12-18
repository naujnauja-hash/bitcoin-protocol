class_name Technocrat
extends Node3D
## THE TECHNOCRAT — cuerpo fisico del primer killer del
## Bloque 018 (GDD §3K, poder visible): gris, preciso, sin
## carisma a proposito — el anti-Presidente. El poder no
## electo que redacta, calcula y ejecuta.
##
## No es el Banco Central: no usa su FSM y no captura al
## jugador. NUNCA persigue como bruto ni conoce la posicion
## actual del jugador: patrulla su zona de gestion o se mueve
## al objetivo que le fija el nivel desde el
## DecisionChamberSystem (una posicion PASADA ya tramitada,
## con el retardo de todo tramite). Su pelea es con los
## sistemas (la reescritura vive en el sistema puro).
##
## Cuando sus 3 canales quedan cegados DESCIENDE en persona
## (descended): se mueve a su mesa central de operador y
## queda expuesto alli (at_desk) — entonces el control de su
## silla registra su caida sistemica. El EMP no lo incapacita:
## es una persona, no un dron.

var target_position := Vector3.ZERO
var has_target := false
var target_source := "none"
var speed := 3.0
var defeated := false
var descended := false
var at_desk := false
var desk_position := Vector3.ZERO
var patrol_points: Array = []
var _patrol_idx := 0
var _wait := 0.0


func _physics_process(delta: float) -> void:
	if defeated:
		return
	var dest := Vector3.ZERO
	var moving := false
	if descended:
		# Descendido: va a su mesa central y queda expuesto.
		dest = desk_position
		moving = true
		if global_position.distance_to(Vector3(dest.x, global_position.y, dest.z)) < 0.6:
			at_desk = true
			moving = false
	elif has_target:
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
	var step: float = minf(speed * delta, dist)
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


func descend_to_desk(pos: Vector3) -> void:
	descended = true
	desk_position = pos
	has_target = false


func mark_defeated() -> void:
	defeated = true
	has_target = false
