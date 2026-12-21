extends Node3D
## Dispositivo EMP (GDD §3E y §16).
##
## Defensa principal del jugador: desactiva temporalmente los drones y
## dispositivos electrónicos dentro de su radio — los sensores de suelo
## incluidos (§3E: el EMP afecta a drones Y sensores). NUNCA funciona
## contra el Banco Central (no está en ninguno de los grupos blanco).
##
## Valores de diseño iniciales (a ajustar en balance): 2 cargas, 12 s de
## desactivación, radio 8 m. Las cargas no se recuperan instantáneamente.
##
## Regla del playtest 2026-12-20: sin ningún blanco en rango la
## carga NO se gasta — antes el pulso se consumía contra el aire,
## sin efecto y sin aviso (en el 001, sin drones, era siempre).

signal emp_used(charges_left: int)
signal emp_failed_no_charges
signal emp_failed_no_targets

@export var emp_radius := 8.0
@export var disable_duration := 12.0
@export var charges := 2


## Los blancos válidos dentro del radio: el grupo
## "electronic_enemies" (drones) y el grupo "floor_sensors"
## (sensores de suelo). Ambos responden a disable_for().
func targets_in_range() -> Array:
	var found: Array = []
	for group in ["electronic_enemies", "floor_sensors"]:
		for target in get_tree().get_nodes_in_group(group):
			if target is Node3D and target.has_method("disable_for"):
				if global_position.distance_to(
						target.global_position) <= emp_radius:
					found.append(target)
	return found


## Pulsa el EMP: todo blanco en rango recibe
## disable_for(disable_duration). Devuelve true si se gastó
## la carga; sin blancos en rango, no se gasta y devuelve
## false (señal emp_failed_no_targets).
func activate_emp() -> bool:
	if charges <= 0:
		emp_failed_no_charges.emit()
		return false
	var targets := targets_in_range()
	if targets.is_empty():
		emp_failed_no_targets.emit()
		return false
	charges -= 1
	emp_used.emit(charges)
	for target in targets:
		target.disable_for(disable_duration)
	return true


## Recarga de cargas (la decide el Level Manager / inventario, no es
## instantánea en partida: ver reglas de balance en el GDD).
func add_charges(amount: int) -> void:
	charges = maxi(charges + amount, 0)
