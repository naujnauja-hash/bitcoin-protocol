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

## LA BALA DORADA (decisión de Sr. Stone, 2026-12-20,
## DECISION-DISPAROS-MUNDO-001): munición ESPECIAL separada de
## la PEACEMAKER — un hallazgo único del Bloque 001. No es una
## pieza más del arsenal ni ocupa la recámara: es UNA bala que
## se guarda aparte, se carga en la mano desde la rueda (regla
## de la mano: el cambio se hace en la rueda) y se gasta al
## dispararla. Es la única munición que toca al Banco: lo ciega
## 7 s (solo la vista; el oído queda intacto).
const GOLDEN_PIECE := "bala_dorada"
## Segundos de ceguera visual del Banco al impactar la dorada.
const GOLDEN_BLIND_SECONDS := 7.0

var _owned := {
	"halvin": false,
	"ghost": false,
	"peacemaker": false,
	"emp": false,
	"flipper": false,
}
## Pieza seleccionada en la rueda; "" = ninguna todavía.
var selected := ""
## Balas doradas en el bolsillo (en el 001: 0 o 1, es única).
var _golden_count := 0
## ¿Está la dorada cargada en la mano? (en la PEACEMAKER).
var _golden_loaded := false


## Carga el equipo inicial del Bloque 001: PEACEMAKER (2/0),
## EMP y FLIPPER propios; GHOST y HALVIN bloqueadas en su hueco.
func apply_starting_loadout_001() -> void:
	_owned["peacemaker"] = true
	_owned["emp"] = true
	_owned["flipper"] = true
	_owned["ghost"] = false
	_owned["halvin"] = false
	selected = "peacemaker"
	_golden_count = 0
	_golden_loaded = false


func has_piece(piece: String) -> bool:
	if piece == GOLDEN_PIECE:
		return _golden_count > 0
	return bool(_owned.get(piece, false))


## La bala dorada entra en el bolsillo (hallazgo recogido).
func grant_golden_bullet() -> void:
	_golden_count += 1


func golden_count() -> int:
	return _golden_count


func has_golden_bullet() -> bool:
	return _golden_count > 0


func is_golden_loaded() -> bool:
	return _golden_loaded and _golden_count > 0


## La dorada se gasta (el nivel la dispara): sale del bolsillo
## y de la mano en el mismo gesto. False si no quedaba ninguna.
func consume_golden_bullet() -> bool:
	if _golden_count <= 0:
		return false
	_golden_count -= 1
	_golden_loaded = false
	return true


## Marca una pieza como conseguida (GHOST encontrada, HALVIN
## ensamblada). Devuelve false si la pieza no existe.
func grant(piece: String) -> bool:
	if not _owned.has(piece):
		return false
	_owned[piece] = true
	return true


## Seleccionar en la rueda solo funciona con piezas que se
## tienen: lo que falta se ve apagado y no se puede elegir.
## LA BALA DORADA sigue la regla de la mano: elegirla en la
## rueda la CARGA en la PEACEMAKER (lo que queda en la mano es
## la pistola, con la dorada dentro); elegir cualquier otra
## pieza — incluida la propia PEACEMAKER — la descarga.
func select_piece(piece: String) -> bool:
	if not has_piece(piece):
		return false
	if piece == GOLDEN_PIECE:
		if not bool(_owned.get("peacemaker", false)):
			return false
		_golden_loaded = true
		selected = "peacemaker"
		return true
	_golden_loaded = false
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
	# La bala dorada SOLO aparece en la rueda cuando se tiene:
	# sin ella, la rueda es la de siempre (cinco huecos).
	if _golden_count > 0:
		out.append({
			"piece": GOLDEN_PIECE,
			"owned": true,
			"selected": _golden_loaded,
			"ammo": _golden_count,
			"reserve": -1,
			"charges": -1,
			"state": "CARGADA" if _golden_loaded else "LISTA",
		})
	return out
