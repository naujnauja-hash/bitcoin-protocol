class_name ProximitySignal
extends RefCounted
## SEÑAL DE PROXIMIDAD DE VIGILANCIA — Etapa 2 del Bloque 001
## (T4 de la guía adoptada; «NUESTROS NÚMEROS» #21 y #22;
## diseño de sonido §1 y diseño de HUD §2.6).
##
## Es la reconversión cypher del radio de terror: la terminal del
## jugador se degrada cuando una amenaza emisora se acerca. Da
## DISTANCIA SIN DIRECCIÓN — dice cuánto, nunca dónde — y por eso
## su cálculo usa SOLO distancias: no consulta línea de vista,
## no mira ángulos y no revela de qué lado viene la amenaza. La
## dirección se averigua mirando el mundo, no esta señal.
##
## Tampoco es un canal inverso: la señal es la terminal del
## jugador degradándose; el emisor no recibe NADA por ella. La
## regla madre queda intacta — nadie aprende aquí la posición
## de nadie; el jugador solo aprende que ALGO emisor está a
## cierta distancia de ÉL, que es lo que su propio equipo sabe.
##
## Regímenes aprobados (#21/#22 y diseño de sonido §1.4):
## - ESTÁNDAR (Banco Central y killers de clase estándar):
##   anillos 32 / 16 / 8 m (geometría en Perception, un solo
##   lugar).
## - REDUCIDA (clase con poder de zona/a distancia): 24 / 12 / 6.
## - SIGILO: 0 m — no emite anillo alguno; su peaje (105 % de
##   velocidad y sonido propio a ≈20 m) vive en su propio
##   sistema, no aquí.
## - SCOUT: solo el anillo interior y débil, a 12 m — su peligro
##   no es él, es lo que cuenta; un presagio de 32 m lo
##   convertiría en un radar andante para el jugador.
##
## Construcción modular (orden de producción del Bloque 001):
## los valores viven AQUÍ (y la geometría estándar, en
## Perception); el nivel solo reúne emisores y presenta la
## lectura visual mínima del HUD §2.6.

enum Ring { NONE, OUTER, MID, INNER }
enum Regime { STANDARD, REDUCED, STEALTH, SCOUT }

## Techo y anillos de la clase reducida (#22).
const REDUCED_OUTER := 24.0
const REDUCED_MID := 12.0
const REDUCED_INNER := 6.0
## Único anillo del Scout: interior y débil (diseño §1.4).
const SCOUT_RING := 12.0

## Anillo vigente tras la última actualización.
var ring: int = Ring.NONE
## Distancia al emisor más cercano que alimenta la señal.
var nearest_distance := INF

signal ring_changed(new_ring: int, distance: float)


## Anillo que corresponde a una distancia para un régimen.
## Función pura: sin estado, sin línea de vista, sin dirección.
static func ring_for(distance: float, regime: int) -> int:
	match regime:
		Regime.STANDARD:
			if distance <= Perception.RING_INNER:
				return Ring.INNER
			if distance <= Perception.RING_MID:
				return Ring.MID
			if distance <= Perception.RING_OUTER:
				return Ring.OUTER
		Regime.REDUCED:
			if distance <= REDUCED_INNER:
				return Ring.INNER
			if distance <= REDUCED_MID:
				return Ring.MID
			if distance <= REDUCED_OUTER:
				return Ring.OUTER
		Regime.SCOUT:
			if distance <= SCOUT_RING:
				return Ring.INNER
		Regime.STEALTH:
			return Ring.NONE
	return Ring.NONE


## Nombre de la lectura del anillo (HUD §2.6): la interferencia
## de la terminal, sin color de alarma y sin dirección.
static func ring_label(value: int) -> String:
	match value:
		Ring.OUTER:
			return "INTERFERENCIA LEVE"
		Ring.MID:
			return "PULSO DE RED"
		Ring.INNER:
			return "INTERFERENCIA FUERTE"
	return ""


## Actualiza la señal con los emisores vivos del nivel.
## `emitters`: Array de Dictionary {"pos": Vector3,
## "regime": int}. Gana el anillo MÁS FUERTE (el emisor más
## cercano en su régimen); la distancia guardada es la de ese
## emisor. Devuelve el anillo vigente y emite ring_changed
## solo cuando el anillo cambia.
func update(player_pos: Vector3, emitters: Array) -> int:
	var best := Ring.NONE
	var best_dist := INF
	for e in emitters:
		var pos: Vector3 = e.get("pos", Vector3.ZERO)
		var d := player_pos.distance_to(pos)
		var r := ring_for(d, int(e.get("regime", Regime.STANDARD)))
		if r > best or (r == best and r != Ring.NONE and d < best_dist):
			best = r
			best_dist = d
	ring = best
	nearest_distance = best_dist if best != Ring.NONE else INF
	if best != _last_emitted:
		_last_emitted = best
		ring_changed.emit(best, nearest_distance)
	return best


var _last_emitted: int = Ring.NONE
