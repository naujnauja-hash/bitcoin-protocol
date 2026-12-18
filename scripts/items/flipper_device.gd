extends Node3D
## Dispositivo Flipper (GDD §3E): domina un dron enemigo y lo vuelve
## aliado del jugador hasta que lo destruyan. Sin temporizador.
##
## LÍMITE DURO DE CAMPAÑA: 1 uso cada dos niveles. Si se usa en el nivel
## N, no vuelve a estar disponible hasta el nivel N+2 (usado en 1 →
## disponible de nuevo en 3). La carga no se recupera dentro del nivel
## ni en el siguiente. Nunca funciona contra el Banco Central (no está
## en el grupo "electronic_enemies" y además se excluye por grupo
## "central_bank" de forma defensiva).
##
## El Threat Director registra cada uso como un hábito más (lo hace el
## nivel al recibir la señal flipper_used).

signal flipper_used(drone: Node3D)
signal flipper_failed(reason: String)

@export var flip_range := 6.0
## Nivel de campaña en curso (lo fija el Level Manager al cargar).
@export var current_level := 1

var _last_used_level := -100
var _ally: Node3D = null


## ¿Se puede usar el Flipper en el nivel actual?
func can_use() -> bool:
	return current_level >= _last_used_level + 2


## Nivel en el que volverá a estar disponible (si ahora no lo está).
func next_available_level() -> int:
	return _last_used_level + 2


## Dron aliado actual (null si no hay ninguno o ya fue destruido).
func current_ally() -> Node3D:
	if _ally != null and is_instance_valid(_ally) and not bool(_ally.get("destroyed")):
		return _ally
	return null


## Avanza la campaña a un nivel: actualiza la disponibilidad según la
## regla de 1 uso cada dos niveles.
func advance_to_level(level_number: int) -> void:
	current_level = level_number


## Restaura el último nivel de uso desde el estado de campaña
## persistido (Campaign, GDD §5): la regla de 1 uso cada dos niveles
## sobrevive a reinicios y a cambios de bloque. En Campaign, 0
## significa «nunca usado»: se traduce al centinela interno (-100).
func restore_last_used_level(level_number: int) -> void:
	_last_used_level = level_number if level_number > 0 else -100


## Intenta dominar el dron enemigo válido más cercano dentro del radio.
## Devuelve el dron dominado, o null si no se pudo (sin disponibilidad,
## sin objetivo en rango, o el objetivo rechazó la dominación).
func activate_flipper() -> Node3D:
	if not can_use():
		flipper_failed.emit("cooldown")
		return null
	var best: Node3D = null
	var best_dist := flip_range
	for target in get_tree().get_nodes_in_group("electronic_enemies"):
		if not (target is Node3D):
			continue
		if target.is_in_group("central_bank"):
			continue
		if bool(target.get("flipped")) or bool(target.get("destroyed")):
			continue
		if not target.has_method("flip_to_ally"):
			continue
		var d := global_position.distance_to(target.global_position)
		if d <= best_dist:
			best = target
			best_dist = d
	if best == null:
		flipper_failed.emit("no_target")
		return null
	if not bool(best.call("flip_to_ally")):
		flipper_failed.emit("rejected")
		return null
	_last_used_level = current_level
	_ally = best
	flipper_used.emit(best)
	return best
