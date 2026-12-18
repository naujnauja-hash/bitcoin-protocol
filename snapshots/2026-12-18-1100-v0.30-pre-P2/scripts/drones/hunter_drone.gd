extends "res://scripts/drones/scout_drone.gd"
## Dron Hunter (GDD §3E): el cazador. Hereda la patrulla, la
## vision real y la investigacion por sonido del Scout, y anade lo
## suyo: es mas rapido en persecucion, vuela bajo para entrar en
## espacios pequenos y puede OBLIGAR AL JUGADOR A ABANDONAR UN
## ESCONDITE: si lo encuentra escondido a corta distancia, carga su
## pulso de expulsion (FLUSH_TIME) y emite `flush_player` — el
## nivel saca al jugador del escondite con su propio flujo (nunca
## conoce la posicion sin verla: el flush exige proximidad real y
## que el jugador este efectivamente escondido).
##
## En el Bloque 004 nace DORMIDO en su bahia (active = false): no
## se mueve, no detecta y su ojo esta apagado. El nivel lo activa
## con activate_hunter() cuando caen 2 nodos (AscentSystem).

signal flush_player

var active := false
var flush_progress := 0.0

const FLUSH_RANGE := 4.5
const FLUSH_TIME := 1.2


func _ready() -> void:
	super._ready()
	_set_eye(Color(0.06, 0.02, 0.08), Color(0.5, 0.1, 0.6))
	if _eye_light:
		_eye_light.visible = false  # dormido: sin luz hasta activarse


## Despertar del Hunter: ojo violeta encendido y caza activa.
func activate_hunter() -> void:
	if active:
		return
	active = true
	_set_eye(Color(0.45, 0.1, 0.7), Color(0.6, 0.2, 0.9))


func _physics_process(delta: float) -> void:
	if not active:
		return
	super._physics_process(delta)
	update_flush(delta)


## Pulso de expulsion: acumula mientras el jugador siga escondido
## y cerca; al completarse emite la senal y devuelve true. Lo llama
## el bucle fisico y tambien las pruebas headless.
func update_flush(delta: float) -> bool:
	if not active or _player == null:
		flush_progress = 0.0
		return false
	var hiding := bool(_player.get("is_hiding"))
	var dist := global_position.distance_to(_player.global_position)
	if hiding and dist <= FLUSH_RANGE and not destroyed and not incapacitated:
		flush_progress += delta
		if flush_progress >= FLUSH_TIME:
			flush_progress = 0.0
			flush_player.emit()
			return true
	else:
		flush_progress = maxf(flush_progress - delta * 2.0, 0.0)
	return false
