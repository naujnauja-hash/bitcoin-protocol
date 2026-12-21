class_name CoinBagTrap
extends Node3D
## Trampa de bolsa de monedas de THE BANKER (Etapa 2 del Bloque 001).
##
## Habilidad DEFINITIVA de THE BANKER aprobada por Sr. Stone
## (2026-12-19, 11:26 AST): la bolsa se ata a la pierna de quien la
## pisa — velocidad −40 % y ruido continuo — hasta cortarla con una
## hoja (3,5 s solo / 1,5 s con compañero). La hoja es EL CUCHILLO
## del sistema TrapKnifeSystem (DECISIÓN de Sr. Stone 2026-12-20:
## no se lleva encima; al caer alguien en una trampa aparece en
## el punto más lejano del mapa, y sin él no se corta). Cifras de la tabla
## «NUESTROS NÚMEROS» #27–#28 y del diseño del mapa del Bloque 001
## (§4.8): radio de disparo 0,9 m, tintineo audible a 3 m, campo de
## 8 bolsas en posiciones fijas. En el 001 la bolsa NO aplica el
## −15 % de reparación: eso llega solo donde el Banker golpea (003).
##
## Regla madre: la bolsa no revela la posición de nadie. Hace
## AUDIBLE a quien la lleva (el jugador gana el estado
## `coin_bag_attached`, que el controlador traduce en ruido al
## moverse) y quien investiga es el Banco o el dron que oye el
## evento por sus reglas normales. La trampa no conoce al jugador:
## recibe posiciones y decide por distancia, como los escondites.
##
## Construcción modular (orden de producción del Bloque 001): todos
## los valores viven AQUÍ, en un solo lugar; el nivel solo coloca
## las bolsas del campo y el controlador solo lee dos estados.

## Radio de disparo al caminar o correr encima (m). Se evita
## rodeándola; agacharse NO la evita (eso es para sensores de suelo).
const TRIGGER_RADIUS := 0.9
## Multiplicador de velocidad con la bolsa atada (−40 %).
const SPEED_MULT := 0.6
## Segundos de corte con hoja: solo / con compañero que ayuda.
const CUT_TIME_SOLO := 3.5
const CUT_TIME_COOP := 1.5
## El tintineo se oye a esta distancia (m) antes de pisarla.
const JINGLE_RADIUS := 3.0
## Nivel de ruido que impone llevar la bolsa al moverse (0..1):
## ruido continuo que alimenta la detección por el canal de sonido.
const ATTACHED_NOISE := 0.7

## El campo de 8 bolsas del Bloque 001 (diseño del mapa §4.8,
## citado sin moverlo por la propuesta de manifestación §3.2):
## G didáctica, los dos vanos «gratis» de la columnata, las dos
## retaguardias de nodo, la aproximación a la esclusa, el paso
## ciego L<->J y el atajo K<->I. Coordenadas (x, z) sobre el suelo.
const FIELD_POSITIONS_001: Array[Vector3] = [
	Vector3(5, 0, -6),
	Vector3(-12, 0, -16),
	Vector3(12, 0, -16),
	Vector3(-20, 0, -27.5),
	Vector3(20, 0, -27.5),
	Vector3(33, 0, 0),
	Vector3(-38, 0, -30),
	Vector3(44, 0, 20),
]

func _ready() -> void:
	add_to_group("coin_bag_traps")
	# Marcador funcional mínimo (el aspecto final es la Etapa 5):
	# una bolsa baja y ancha que capta la luz — metal frío, nunca
	# emisivo — para que el campo sea legible y rodeable en juego.
	var mesh := SphereMesh.new()
	mesh.radius = 0.28
	mesh.height = 0.36
	mesh.radial_segments = 12
	mesh.rings = 6
	var visual := MeshInstance3D.new()
	visual.mesh = mesh
	visual.position.y = 0.18
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.62, 0.58, 0.45)
	mat.metallic = 0.85
	mat.roughness = 0.45
	visual.material_override = mat
	add_child(visual)


enum TrapState { ARMED, ATTACHED, SPENT }

var state: int = TrapState.ARMED
## Cuerpo al que la bolsa está atada (el jugador), o null.
var attached_body: Node3D = null
## Progreso del corte en curso (segundos acumulados quieto).
var cut_progress := 0.0

signal triggered(body: Node3D)
signal cut_free(body: Node3D)


## ¿Un cuerpo en `body_pos` pisa la bolsa? Distancia horizontal
## contra el radio de disparo; la altura no cuenta (los drones
## vuelan a 2,3 m y nunca la pisan: no llaman a esto).
func is_triggered_by(body_pos: Vector3) -> bool:
	if state != TrapState.ARMED:
		return false
	var flat := Vector2(body_pos.x - global_position.x,
		body_pos.z - global_position.z)
	return flat.length() <= TRIGGER_RADIUS


## ¿Se oye el tintineo desde `listener_pos`? Solo armada.
func is_jingle_audible_from(listener_pos: Vector3) -> bool:
	if state != TrapState.ARMED:
		return false
	return global_position.distance_to(listener_pos) <= JINGLE_RADIUS


## Ata la bolsa al cuerpo: aplica el estado al jugador (velocidad
## y ruido los traduce su controlador) y la trampa queda gastada
## en el suelo — no puede dispararse dos veces.
func attach_to(body: Node3D) -> bool:
	if state != TrapState.ARMED or body == null:
		return false
	if not is_triggered_by(body.global_position):
		return false
	state = TrapState.ATTACHED
	attached_body = body
	cut_progress = 0.0
	if body.has_method("set_coin_bag_attached"):
		body.call("set_coin_bag_attached", true)
	triggered.emit(body)
	return true


## Tiempo de corte según ayuda: con compañero, CUT_TIME_COOP.
func cut_time(helped: bool) -> float:
	return CUT_TIME_COOP if helped else CUT_TIME_SOLO


## Avanza el corte `delta` segundos (el llamador solo lo invoca
## con el portador quieto y expuesto, cortando). Al completar, la
## bolsa se suelta y la trampa queda SPENT. Devuelve si se liberó.
##
## DECISIÓN de Sr. Stone (2026-12-20): cortar EXIGE la hoja — el
## cuchillo del sistema TrapKnifeSystem, que aparece en el punto
## más lejano del mapa al caer alguien en una trampa. Sin hoja
## (`has_blade` en falso) no hay corte NI progreso: las manos no
## cortan la cuerda del Banker. La trampa no conoce al cuchillo;
## el nivel le dice si quien corta lo lleva (`is_held_by`).
func cut_tick(delta: float, helped: bool = false,
		has_blade: bool = false) -> bool:
	if state != TrapState.ATTACHED:
		return false
	if not has_blade:
		cut_progress = 0.0
		return false
	cut_progress += delta
	if cut_progress < cut_time(helped):
		return false
	_release()
	return true


## Interrumpir el corte (moverse, ser empujado) pierde el progreso:
## cortar exige quedarse quieto los segundos enteros.
func interrupt_cut() -> void:
	cut_progress = 0.0


func _release() -> void:
	var body := attached_body
	if body != null and is_instance_valid(body) \
			and body.has_method("set_coin_bag_attached"):
		body.call("set_coin_bag_attached", false)
	attached_body = null
	cut_progress = 0.0
	state = TrapState.SPENT
	if body != null:
		cut_free.emit(body)


## ¿Sigue atada a este cuerpo?
func is_attached_to(body: Node3D) -> bool:
	return state == TrapState.ATTACHED and attached_body == body
