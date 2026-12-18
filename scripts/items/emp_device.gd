extends Node3D
## Dispositivo EMP (GDD §3E y §16).
##
## Defensa principal del jugador: desactiva temporalmente los drones y
## dispositivos electrónicos dentro de su radio. NUNCA funciona contra el
## Banco Central (no está en el grupo "electronic_enemies").
##
## Valores de diseño iniciales (a ajustar en balance): 2 cargas, 12 s de
## desactivación, radio 8 m. Las cargas no se recuperan instantáneamente.

signal emp_used(charges_left: int)
signal emp_failed_no_charges

@export var emp_radius := 8.0
@export var disable_duration := 12.0
@export var charges := 2


## Pulsa el EMP: todo nodo del grupo "electronic_enemies" dentro del radio
## recibe disable_for(disable_duration). Devuelve true si se gastó la carga.
func activate_emp() -> bool:
	if charges <= 0:
		emp_failed_no_charges.emit()
		return false
	charges -= 1
	emp_used.emit(charges)
	var targets := get_tree().get_nodes_in_group("electronic_enemies")
	for target in targets:
		if target is Node3D:
			var distance := global_position.distance_to(target.global_position)
			if distance <= emp_radius and target.has_method("disable_for"):
				target.disable_for(disable_duration)
	return true


## Recarga de cargas (la decide el Level Manager / inventario, no es
## instantánea en partida: ver reglas de balance en el GDD).
func add_charges(amount: int) -> void:
	charges = maxi(charges + amount, 0)
