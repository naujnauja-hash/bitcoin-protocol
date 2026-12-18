class_name BroadcasterSystem
extends RefCounted
## Sistema de THE BROADCASTER — Bloque 006 THE PACKET HALL (GDD §3K).
##
## Logica pura y determinista (sin escena, probada headless). El
## patriarca de la casa de la senal NO persigue por detras: CORTA
## EL CAMINO. Cuando empieza una persecucion corre a los puntos
## de intercepcion (las salidas probables) y redirige las
## compuertas del salon para embudar al jugador. Detecta por los
## SENSORES DE FLUJO del salon: los hackeos son paquetes, y un
## patron descuidado (hackear siempre en el mismo orden canonico)
## se puede rastrear — si el jugador repite orden, el jefe
## intercepta mejor (velocidad x1.15). Nunca conoce la posicion
## actual del jugador: trabaja con la ultima posicion que el
## salon le conto (el inicio de la persecucion) y con sus puntos.
##
## Piezas:
## - Intercepcion: al empezar una persecucion, elige el punto de
##   intercepcion mas cercano a la ultima posicion conocida; si
##   el jugador repitio una ruta de loop (ventana/puerta >=2), el
##   jefe se pre-posiciona en ESA ruta. Los senuelos son senales
##   falsas — su propio idioma — y le venden una ruta falsa: el
##   objetivo de senuelo manda sobre la intercepcion.
## - Compuertas: dos compuertas del salon (oeste/este, vanos
##   x = -12/+12 de la columnata). El jefe puede REDIRIGIRLAS en
##   persecucion: cierra la del lado del jugador y abre la otra
##   (enfriamiento 12 s). El jugador tambien puede accionarlas
##   desde sus controles — es la mitad de su caida.
## - Visor sensorial: un EMP cercano (<= 6 m) lo ATURDE 4 s
##   (nunca lo incapacita): es su punto ciego breve.
## - Trafico inundado: al completar los 4 nodos, el salon se
##   inunda de trafico y sus sistemas fallan: la intercepcion
##   devuelve un punto degradado (el centro, inutil) y la
##   redireccion de compuertas deja de responderle.
## - La caida es su propia trampa devuelta: con el trafico
##   inundado, atraerlo a la ESCLUSA DE MANTENIMIENTO del este
##   (con el senuelo de esclusa) y CERRARLA con su control. Al
##   caer, WHO KNOWS WHO pierde el pilar de la senal (Campaign
##   lo registra): las alertas ya no se propagan entre sectores.

const INTERCEPT_POINTS := {
	"exit_east": Vector3(24.0, 0, -23.0),
	"window_west": Vector3(-20.0, 0, -14.0),
	"window_east": Vector3(20.0, 0, -14.0),
	"door_west": Vector3(-4.0, 0, -14.0),
	"door_east": Vector3(4.0, 0, -14.0),
	"hall_south": Vector3(0.0, 0, 12.0),
}
## Punto degradado: adonde va su intercepcion cuando el trafico
## inundado satura sus sensores (el centro del salon, inutil).
const DEGRADED_POINT := Vector3(0.0, 0, -4.0)
const AIRLOCK_RECT := Rect2(17.0, -28.5, 11.5, 12.0)
const CANONICAL_ORDER: Array[String] = ["NodeB", "NodeD", "NodeF", "NodeH"]
const STUN_DURATION := 4.0
const STUN_RADIUS := 6.0
const GATE_COOLDOWN := 12.0
const NODES_TOTAL := 4

var hack_order: Array = []
var route_uses := {}  # route_id -> count (ventanas/puertas de loop)
var decoy_active := false
var decoy_point := ""
var intercept_active := false
var intercept_point := ""
var gates := {"gate_west": false, "gate_east": false}  # true = cerrada
var nodes_completed := 0
var traffic_flooded := false
var stunned_remaining := 0.0
var defeated := false
var _gate_cooldown := 0.0
var interceptions := 0
var redirects := 0


static func is_in_airlock(pos: Vector3) -> bool:
	return AIRLOCK_RECT.has_point(Vector2(pos.x, pos.z))


static func airlock_center() -> Vector3:
	return Vector3(22.5, 0, -22.5)


static func nearest_intercept_id(pos: Vector3) -> String:
	var best := ""
	var best_dist := INF
	for pid in INTERCEPT_POINTS:
		var d: float = pos.distance_to(INTERCEPT_POINTS[pid])
		if d < best_dist:
			best_dist = d
			best = pid
	return best


## Los hackeos son paquetes: el salon registra el orden. Si el
## jugador sigue el orden canonico, su patron es rastreable.
func register_hack(node_id: String) -> void:
	hack_order.append(node_id)


func pattern_traceable() -> bool:
	if hack_order.size() < 2:
		return false
	for i in hack_order.size():
		if String(hack_order[i]) != CANONICAL_ORDER[i]:
			return false
	return true


## Con patron rastreable intercepta mejor; aturdido no se mueve.
func boss_speed_mult() -> float:
	if defeated:
		return 0.0
	if stunned_remaining > 0.0:
		return 0.0
	return 1.15 if pattern_traceable() else 1.0


func register_route_use(route_id: String) -> void:
	route_uses[route_id] = int(route_uses.get(route_id, 0)) + 1


## La ruta de loop mas repetida (>= 2 usos), o "" si ninguna.
func favorite_route() -> String:
	var best := ""
	var best_n := 1
	for r in route_uses:
		if int(route_uses[r]) > best_n:
			best_n = int(route_uses[r])
			best = r
	return best


## Punto de intercepcion asociado a una ruta de loop repetida:
## la ventana/puerta aprendida es adonde correra la proxima vez.
static func intercept_for_route(route_id: String) -> String:
	if route_id.begins_with("window_west") or route_id.begins_with("ventana_oeste"):
		return "window_west"
	if route_id.begins_with("window_east") or route_id.begins_with("ventana_este"):
		return "window_east"
	if route_id.begins_with("door_west") or route_id.begins_with("puerta_oeste"):
		return "door_west"
	if route_id.begins_with("door_east") or route_id.begins_with("puerta_este"):
		return "door_east"
	return ""


## Planta una senal falsa: el jefe correra a interceptar el
## punto mas cercano a la senal (para el senuelo de esclusa, el
## punto exit_east esta junto a la esclusa del este).
func place_false_signal(pos: Vector3) -> String:
	decoy_point = nearest_intercept_id(pos)
	decoy_active = true
	return decoy_point


func clear_decoy() -> void:
	decoy_active = false
	decoy_point = ""


## Empieza una persecucion: el jefe elige adonde cortar el paso
## a partir de la ultima posicion conocida del jugador (la que
## el salon le conto al empezar la caza, nunca la actual).
## Devuelve el id del punto elegido.
func begin_intercept(last_known: Vector3) -> String:
	if defeated:
		return ""
	interceptions += 1
	intercept_active = true
	if traffic_flooded:
		# El trafico satura sus sensores: intercepta al centro.
		intercept_point = ""
		return "degraded"
	var fav := favorite_route()
	if fav != "":
		var fp := intercept_for_route(fav)
		if fp != "":
			intercept_point = fp
			return intercept_point
	intercept_point = nearest_intercept_id(last_known)
	return intercept_point


func end_intercept() -> void:
	intercept_active = false
	intercept_point = ""


## Objetivo del jefe: el senuelo manda (senales falsas, su
## idioma); despues la intercepcion activa; sin nada, patrulla.
func boss_target() -> Dictionary:
	if defeated:
		return {"has_target": false, "position": Vector3.ZERO, "source": "none"}
	if decoy_active and decoy_point != "":
		return {"has_target": true, "position": INTERCEPT_POINTS[decoy_point],
			"source": "decoy"}
	if intercept_active:
		if intercept_point == "":
			return {"has_target": true, "position": DEGRADED_POINT,
				"source": "degraded"}
		return {"has_target": true, "position": INTERCEPT_POINTS[intercept_point],
			"source": "intercept"}
	return {"has_target": false, "position": Vector3.ZERO, "source": "none"}


## Redireccion de compuertas DEL JEFE: cierra la del lado del
## jugador y abre la otra. Con el trafico inundado ya no le
## responden; en enfriamiento tampoco.
func redirect_gates(player_pos: Vector3) -> bool:
	if defeated or traffic_flooded or _gate_cooldown > 0.0:
		return false
	var close_id := "gate_west" if player_pos.x < 0.0 else "gate_east"
	var open_id := "gate_east" if close_id == "gate_west" else "gate_west"
	gates[close_id] = true
	gates[open_id] = false
	_gate_cooldown = GATE_COOLDOWN
	redirects += 1
	return true


## Accion del jugador sobre una compuerta (su control): alterna
## su estado. Es la herramienta de su caida.
func toggle_gate(gate_id: String) -> bool:
	if not gates.has(gate_id):
		return false
	gates[gate_id] = not bool(gates[gate_id])
	return true


func is_gate_closed(gate_id: String) -> bool:
	return bool(gates.get(gate_id, false))


## Un EMP cercano aturde su visor sensorial 4 s. Nunca lo
## incapacita: es un punto ciego breve, no una caida.
func try_stun(emp_pos: Vector3, boss_pos: Vector3) -> bool:
	if defeated or stunned_remaining > 0.0:
		return false
	if emp_pos.distance_to(boss_pos) > STUN_RADIUS:
		return false
	stunned_remaining = STUN_DURATION
	return true


func is_stunned() -> bool:
	return stunned_remaining > 0.0


func set_nodes_completed(n: int) -> void:
	nodes_completed = n
	if n >= NODES_TOTAL:
		traffic_flooded = true


func tick(delta: float) -> void:
	if stunned_remaining > 0.0:
		stunned_remaining = maxf(stunned_remaining - delta, 0.0)
	if _gate_cooldown > 0.0:
		_gate_cooldown = maxf(_gate_cooldown - delta, 0.0)


func can_lock(boss_pos: Vector3) -> bool:
	return traffic_flooded and not defeated and is_in_airlock(boss_pos)


## Cierre de la esclusa: devuelve el pilar perdido por WHO
## KNOWS WHO ("senal") o "" si no se pudo cerrar.
func lock_airlock(boss_pos: Vector3) -> String:
	if not can_lock(boss_pos):
		return ""
	defeated = true
	decoy_active = false
	intercept_active = false
	return "senal"


func summary() -> String:
	return "FLUJO %d HACKS · PATRON %s · INTERCEPCIONES %d · TRAFICO %s · BOSS %s" % [
		hack_order.size(),
		"RASTREABLE" if pattern_traceable() else "roto",
		interceptions,
		"INUNDADO" if traffic_flooded else "normal",
		"EN LA ESCLUSA" if defeated else ("aturdido" if is_stunned() else "activo")]
