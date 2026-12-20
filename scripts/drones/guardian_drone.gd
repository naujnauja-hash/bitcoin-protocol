extends "res://scripts/drones/scout_drone.gd"
## Dron Guardian (GDD §3E): el protector. Hereda la vision
## real, la investigacion por sonido y el EMP del Scout, y
## anade lo suyo: esta ANCLADO a un nodo Bitcoin — su patrulla
## es una orbita corta alrededor de su nodo (marcadores del
## constructor) — y mientras esta en su puesto su ESCUDO
## cubre el nodo: el nivel (SettlementVaultSystem) no deja
## hackear un nodo con su Guardian en "station". El escudo
## cae si el Guardian queda desactivado (EMP), incapacitado
## (arsenal), dominado (Flipper) o atraido por un senuelo de
## boveda (el nivel lo mueve a la posicion del senuelo).
## Nunca conoce la posicion del jugador sin verla: detecta
## como un Scout, solo que mas cerca de su nodo y con la
## deteccion mas rapida del catalogo de drones.

## Cobertura rotativa del Guardian de la esclusa (Bloque 001,
## diseño del mapa §4.6): 20 s en la tesorería y 20 s en la
## esclusa — rota entre los dos puestos de su ruta corta, nunca
## atrincherado (regla anti-atrincheramiento del diseño). El
## nivel 001 aplica este valor como `patrol_wait_time` de su
## Guardian de la Zona K al registrar sus sistemas; los
## Guardianes de nodo de otros bloques no lo usan (su puesto es
## la órbita de su nodo, como hasta ahora).
const COVERAGE_WAIT_SECONDS := 20.0

@export var guard_node_id := ""


func _ready() -> void:
	super._ready()
	_set_eye(Color(0.85, 0.65, 0.1), Color(1.0, 0.8, 0.25))


## Estado para el SettlementVaultSystem: "down" si ya no
## puede guardar (incapacitado, destruido o dominado),
## "disabled" si el EMP lo apago temporalmente y "station"
## en su puesto.
func guard_state() -> String:
	if incapacitated or destroyed or flipped:
		return "down"
	if disabled:
		return "disabled"
	return "station"


## Senuelo de boveda: el Guardian abandona su orbita y va a
## auditar la posicion falsa; su patrulla queda sustituida
## por ese punto hasta que el nivel restaure su orbita.
func lure_to(pos: Vector3) -> void:
	_noise_target = pos
	_noise_timer = 999.0


func clear_lure() -> void:
	_noise_timer = 0.0
