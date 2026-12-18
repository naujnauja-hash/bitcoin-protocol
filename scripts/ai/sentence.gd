class_name Sentence
extends Node3D
## THE SENTENCE (clase) — secuaz de elite del Banco en el
## Bloque 018 (GDD §3K, clases retiradas): la guardia personal
## del Banco, el perseguidor fisico pesado de la camara. NO es
## un killer: no cierra capitulo, no tiene caida de campana y
## no aparece en la tabla de killers de Campaign.
##
## Adaptado del cuerpo del Banco Central (central_bank.gd) y
## del Auditor (auditor.gd): patrulla pesado, vigila por vision
## real por radio y ocultacion (total = invisible) y persigue
## la ULTIMA POSICION VISTA — nunca conoce magicamente la
## posicion actual. Si alcanza al jugador en persecucion
## CAPTURA como el Banco (senal player_caught: el nivel
## reinicia). Se le oye venir: el nivel emite su paso pesado
## por el Sound Manager mientras se mueve (is_moving).
## El EMP aturde su equipo (disable_for, esta en el grupo
## electronico por su armadura asistida) pero no lo incapacita
## de forma permanente como jefe — es un secuaz: el arsenal
## puede incapacitarlo en el nivel (incapacitate).

signal player_caught

const VIEW_RADIUS := 13.0
const CATCH_DISTANCE := 1.7
const CHASE_SPEED := 4.2
const PATROL_SPEED := 2.2

var patrol_points: Array = []
var speed := PATROL_SPEED
var disabled := false
var incapacitated := false
var destroyed := false
var flipped := false
var is_moving := false
var last_known_position := Vector3.ZERO
var has_last_known := false
var _patrol_idx := 0
var _wait := 0.0
var _disable_left := 0.0
var _lose_timer := 0.0


func _ready() -> void:
	add_to_group("electronic_enemies")


func _physics_process(delta: float) -> void:
	is_moving = false
	if incapacitated:
		return
	if _disable_left > 0.0:
		_disable_left -= delta
		if _disable_left <= 0.0:
			disabled = false
		return
	var player := get_tree().get_first_node_in_group("player") as Node3D
	var sees := false
	var concealment := 0.0
	if player != null:
		if player.has_method("effective_concealment"):
			concealment = float(player.effective_concealment())
		elif bool(player.get("is_hiding")):
			concealment = 1.0
		if concealment < 0.99 and global_position.distance_to(player.global_position) <= VIEW_RADIUS * (1.0 - concealment * 0.5):
			sees = true
			last_known_position = player.global_position
			has_last_known = true
			_lose_timer = 0.0
	if not sees and has_last_known:
		_lose_timer += delta
		if _lose_timer > 3.0:
			has_last_known = false
	# Captura como el Banco: solo en persecucion real, a
	# distancia de alcance y sin ocultacion total.
	if sees and player != null and global_position.distance_to(player.global_position) <= CATCH_DISTANCE:
		player_caught.emit()
		return
	var dest := Vector3.ZERO
	var moving := false
	var spd := PATROL_SPEED
	if has_last_known:
		dest = last_known_position
		moving = true
		spd = CHASE_SPEED
		if global_position.distance_to(Vector3(dest.x, global_position.y, dest.z)) < 0.8:
			has_last_known = false
			moving = false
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
		return
	dir = dir / dist
	var step: float = minf(spd * delta, dist)
	global_position += dir * step
	is_moving = true
	if dist > 0.01:
		look_at(global_position - dir, Vector3.UP)


## EMP (§3E): su armadura asistida se reinicia durante
## `seconds` — no se mueve ni ve. No lo incapacita.
func disable_for(seconds: float) -> void:
	if incapacitated:
		return
	disabled = true
	_disable_left = maxf(seconds, 0.5)


## Arsenal (§3J): incapacitado por FRANKENSTEIN o las armas
## encontradas. Un secuaz, no el Banco Central: queda fuera
## de combate en el nivel y sale del grupo electronico.
func incapacitate() -> void:
	if incapacitated:
		return
	incapacitated = true
	disabled = true
	has_last_known = false
	remove_from_group("electronic_enemies")
	var eye := get_node_or_null("Eye") as MeshInstance3D
	if eye:
		eye.visible = false
