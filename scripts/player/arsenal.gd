extends RefCounted
class_name ArsenalSystem
## ETAPA 3 · EL JUGADOR — sistema unificado del arsenal.
##
## Todos los valores del arsenal viven AQUÍ, en un solo lugar
## (principio modular de la orden de producción del Bloque 001,
## 2026-12-19): qué piezas existen, en qué orden aparecen en la
## rueda radial (DISENO-RUEDA-ARSENAL-2026-12-19), cuál es el
## equipo INICIAL del Bloque 001 y cuánta munición/carga trae
## cada pieza al empezar.
##
## Este sistema NO dispara ni hace ruido: es el inventario.
## Los cuerpos que ejecutan siguen siendo los de siempre
## (FoundWeapon para PEACEMAKER/GHOST, Frankenstein para
## LA HALVIN-GUN, EMPDevice y FlipperDevice); el nivel les
## pregunta a ellos y vuelca su estado vivo en el snapshot
## de la rueda con `wheel_snapshot(estado_vivo)`.
##
## Equipo inicial del Bloque 001 (decisión de Sr. Stone,
## 2026-12-19): PEACEMAKER es equipo INICIAL con 2 cartuchos
## (los 2 del cañón, SIN reserva — la reserva se encuentra en
## el mapa, Etapa 4), EMP con sus 2 cargas y FLIPPER listo.
## GHOST todavía NO se tiene (se encuentra, Bloque 008 en la
## campaña) y LA HALVIN-GUN nace sin construir (se ensambla
## con sus componentes en el taller del propio bloque).

## Orden fijo de la rueda radial: el del diseño aprobado.
const WHEEL_ORDER: Array[String] = [
	"halvin", "ghost", "peacemaker", "emp", "flipper"]

## PEACEMAKER inicial del Bloque 001: 2 en el cañón, 0 de reserva.
const PEACEMAKER_START_CHAMBER := 2
const PEACEMAKER_START_RESERVE := 0
## Capacidades (espejo de FoundWeapon.SPECS, aquí como dato del
## inventario para que la rueda pueda pintar huecos sin el cuerpo).
const PEACEMAKER_CAPACITY := 2
const GHOST_CAPACITY := 6
## EMP inicial: las 2 cargas de siempre (GDD §3E).
const EMP_START_CHARGES := 2

var _owned := {
	"halvin": false,
	"ghost": false,
	"peacemaker": false,
	"emp": false,
	"flipper": false,
}
## Pieza seleccionada en la rueda; "" = ninguna todavía.
var selected := ""


## Carga el equipo inicial del Bloque 001: PEACEMAKER (2/0),
## EMP y FLIPPER propios; GHOST y HALVIN bloqueadas en su hueco.
func apply_starting_loadout_001() -> void:
	_owned["peacemaker"] = true
	_owned["emp"] = true
	_owned["flipper"] = true
	_owned["ghost"] = false
	_owned["halvin"] = false
	selected = "peacemaker"


func has_piece(piece: String) -> bool:
	return bool(_owned.get(piece, false))


## Marca una pieza como conseguida (GHOST encontrada, HALVIN
## ensamblada). Devuelve false si la pieza no existe.
func grant(piece: String) -> bool:
	if not _owned.has(piece):
		return false
	_owned[piece] = true
	return true


## Seleccionar en la rueda solo funciona con piezas que se
## tienen: lo que falta se ve apagado y no se puede elegir.
func select_piece(piece: String) -> bool:
	if not has_piece(piece):
		return false
	selected = piece
	return true


## Foto del arsenal para la rueda radial: una entrada por pieza,
## en el orden fijo, con su tenencia y el estado vivo que el
## nivel vuelque (munición, cargas, combustible, cadencia).
## Sin estado vivo, los conteos salen en -1 (sin dato), nunca
## inventados.
func wheel_snapshot(live: Dictionary = {}) -> Array:
	var out: Array = []
	for piece in WHEEL_ORDER:
		var st: Dictionary = live.get(piece, {})
		out.append({
			"piece": piece,
			"owned": has_piece(piece),
			"selected": selected == piece,
			"ammo": int(st.get("ammo", -1)),
			"reserve": int(st.get("reserve", -1)),
			"charges": int(st.get("charges", -1)),
			"state": String(st.get("state", "")),
		})
	return out
