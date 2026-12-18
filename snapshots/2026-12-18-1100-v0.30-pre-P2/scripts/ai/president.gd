class_name President
extends Node3D
## THE PRESIDENT — cuerpo fisico del segundo killer del
## Bloque 018 (GDD §3K, poder visible): un magnate ficticio
## hecho presidente — personaje inventado, de aspecto
## levemente evocador (traje impecable, corbata larga, pelo
## barrido) sin ser ninguna persona real. El firmante: no
## opera la maquina, la autoriza con su firma.
##
## No es el Banco Central: no usa su FSM y no captura al
## jugador. Entra en la camara SOLO tras la caida del
## Tecnocrata (el nivel lo hace visible/activo entonces).
## Se mueve entre su mesa de firma y la camara; cuando el
## DecisionChamberSystem entra en fase de firma, se queda
## QUIETO firmando en su mesa (signing). Nunca conoce la
## posicion actual del jugador: su aparato le reporta con el
## retardo de lo ceremonial, y eso vive en el sistema puro.
## El EMP no lo incapacita: es una persona, no un dron.
## Su caida no es por este cuerpo: cae cuando el jugador
## promulga su propia decision (el codigo final reconstruido).

var target_position := Vector3.ZERO
var has_target := false
var target_source := "none"
var speed := 2.6
var defeated := false
var entered := false
var signing := false
var desk_position := Vector3.ZERO
var patrol_points: Array = []
var _patrol_idx := 0
var _wait := 0.0


func _physics_process(delta: float) -> void:
	if defeated or not entered:
		return
	if signing:
		# Firmando: quieto en su mesa, con la pluma en la mano.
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
			if _wait > 2.0:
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


func enter_chamber() -> void:
	entered = true
	visible = true


func go_to_desk() -> void:
	set_target(desk_position, "signing_desk")


func set_target(pos: Vector3, source: String) -> void:
	target_position = pos
	target_source = source
	has_target = true


func clear_target() -> void:
	has_target = false
	target_source = "none"


func mark_defeated() -> void:
	defeated = true
	signing = false
	has_target = false
