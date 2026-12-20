class_name DuctLink
extends Node3D
## Conducto de tránsito (Etapa 2 del Bloque 001, §4.2 del diseño
## del mapa; GDD §3G y §3I).
##
## Los conductos son la cobertura TOTAL que cambia de zona: el
## Banco Central NO cabe en ellos (GDD §3I) y ningún dron puede
## ver dentro — quien transita va con ocultación 1,0, inmóvil y
## en silencio, como en un escondite, pero MOVIÉNDOSE de una
## boca a la otra. Su precio, tal como dicta el diseño: el
## tránsito es LENTO (gateo) y las bocas son los puntos más
## registrados del mapa — cada boca lleva su zona de sensor de
## suelo (§4.5, ya construida: FloorSensor), así que entrar o
## salir DE PIE deja el paso registrado; entrar agachado es la
## respuesta, como en todo el sistema de sensores.
##
## Reglas aprobadas (§4.2 y diseño de sonido §L):
##  - Solo se entra AGACHADO: la boca mide 1,4 m × 1,1 m y el
##    cuerpo de pie (1,8 m) no cabe — la geometría de la Etapa 1
##    ya lo detiene en la cara del muro; aquí la regla es del
##    sistema: sin agacharse no hay entrada.
##  - El tránsito dura lo que tarda el gateo entre bocas a
##    CRAWL_SPEED — no es un teletransporte instantáneo: el
##    tiempo dentro es tiempo expuesto a nada y a nadie, pero
##    también tiempo perdido, y salir es un evento con sitio.
##  - Dentro: ocultación total (1,0), sin ruido propio del
##    cuerpo; el sonido del tránsito se oye EN LAS DOS BOCAS
##    sin posición clara entre ellas (diseño de sonido §L) —
##    por eso la entrada y la salida emiten su ruido EN LA
##    BOCA, nunca en la posición intermedia del jugador.
##  - El Banco no entra, no ve dentro y no captura dentro:
##    quien transita está físicamente en el vano del muro,
##    donde su cuerpo no cabe ni su navmesh llega.
##
## Construcción modular (orden de producción del Bloque 001):
## todos los valores viven AQUÍ; el nivel solo coloca los dos
## enlaces y mueve su ciclo (entrada por la cadena de
## interacción, avance por el tick de sistemas).

## Radio de entrada junto a una boca (m) — el de la casa para
## interacciones cortas (racks, terminales del Ledger).
const ENTRY_RANGE := 2.2
## Velocidad de gateo dentro del conducto (m/s): el tránsito
## es lento a propósito — más lento que el agachado (1,6 m/s).
const CRAWL_SPEED := 1.0
## Ocultación dentro del conducto: total (§4.2, GDD §3G).
const CONCEALMENT := 1.0

## Los 2 enlaces del Bloque 001 (§4.2): id y las dos bocas.
## - bombas_c: la sala de bombas de L (boca oeste, sobre la
##   zona de sensor l_boca_bombas) ↔ el salón C del núcleo,
##   por la abertura baja del muro oeste (z = 13).
## - tecnico_j: el cuarto técnico de L ↔ el Archivo J, por la
##   abertura baja del muro sur del Archivo (x = −34, sobre la
##   zona de sensor l_boca_tecnico del lado del Archivo).
const LINKS_001: Array[Dictionary] = [
	{"id": "bombas_c",
		"mouth_a": Vector3(-30, 0, 13), "mouth_b": Vector3(-26, 0, 13)},
	{"id": "tecnico_j",
		"mouth_a": Vector3(-34, 0, -26.5), "mouth_b": Vector3(-34, 0, -30.5)},
]

enum DuctState { IDLE, TRANSIT }

var state: int = DuctState.IDLE
## Identificador del enlace (lo asigna el nivel desde LINKS_001).
var link_id := ""
## Boca A y boca B del enlace (posiciones del mundo).
var mouth_a := Vector3.ZERO
var mouth_b := Vector3.ZERO
## Segundos que dura el tránsito en curso (distancia / gateo).
var transit_duration := 0.0
## Progreso del tránsito en curso (segundos).
var transit_progress := 0.0
## Boca de entrada y boca de salida del tránsito en curso.
var entry_mouth := Vector3.ZERO
var exit_mouth := Vector3.ZERO
## Tránsitos completados por este enlace.
var transits_completed := 0

signal transit_started(link: DuctLink)
signal transit_completed(link: DuctLink)


func _ready() -> void:
	add_to_group("duct_links")
	# Sin marcador propio: las bocas ya tienen su marco visual
	# en la escena (constructor del nivel, Etapa 1) y el aspecto
	# final es la Etapa 5. El sistema es puro tránsito.


## Distancia entre las dos bocas (m).
func span() -> float:
	return mouth_a.distance_to(mouth_b)


## Segundos de gateo entre las dos bocas a CRAWL_SPEED.
func full_transit_time() -> float:
	return span() / CRAWL_SPEED


## Punto intermedio del conducto: dentro del vano del muro,
## donde el cuerpo del Banco no cabe. Es la posición del
## jugador mientras transita.
func midpoint() -> Vector3:
	return (mouth_a + mouth_b) * 0.5


## ¿Está `body_pos` junto a alguna de las dos bocas?
func is_at_mouth(body_pos: Vector3) -> bool:
	return body_pos.distance_to(mouth_a) <= ENTRY_RANGE \
		or body_pos.distance_to(mouth_b) <= ENTRY_RANGE


## La boca más cercana a `body_pos` (la de entrada si está en
## rango) y su opuesta (la de salida).
func entry_mouth_for(body_pos: Vector3) -> Vector3:
	if body_pos.distance_to(mouth_a) <= body_pos.distance_to(mouth_b):
		return mouth_a
	return mouth_b


func exit_mouth_for(body_pos: Vector3) -> Vector3:
	if entry_mouth_for(body_pos) == mouth_a:
		return mouth_b
	return mouth_a


## ¿Puede un cuerpo entrar ahora? Exige enlace libre, estar
## junto a una boca y estar AGACHADO (de pie no cabe).
func can_enter(body_pos: Vector3, crouching: bool) -> bool:
	return state == DuctState.IDLE and crouching \
		and is_at_mouth(body_pos)


## Comienza el tránsito desde la boca cercana a `body_pos`.
## Devuelve si empezó (la señal lleva el enlace; el nivel pone
## al jugador en el punto intermedio y lo marca en tránsito).
func start_transit(body_pos: Vector3, crouching: bool) -> bool:
	if not can_enter(body_pos, crouching):
		return false
	entry_mouth = entry_mouth_for(body_pos)
	exit_mouth = exit_mouth_for(body_pos)
	transit_duration = full_transit_time()
	transit_progress = 0.0
	state = DuctState.TRANSIT
	transit_started.emit(self)
	return true


## Avanza el gateo. Devuelve si el tránsito se COMPLETÓ en
## esta llamada (el nivel saca al jugador por la boca de
## salida, agachado, en la otra zona).
func transit_tick(delta: float) -> bool:
	if state != DuctState.TRANSIT:
		return false
	transit_progress += delta
	if transit_progress < transit_duration:
		return false
	state = DuctState.IDLE
	transit_progress = 0.0
	transits_completed += 1
	transit_completed.emit(self)
	return true


## Fracción del tránsito recorrido (0..1), para HUD/pruebas.
func transit_fraction() -> float:
	if state != DuctState.TRANSIT or transit_duration <= 0.0:
		return 0.0
	return clampf(transit_progress / transit_duration, 0.0, 1.0)
