class_name WiretapSystem
extends RefCounted
## Sistema de la capa digital — Bloque 007 THE WIRETAP (GDD §5).
##
## Logica pura y determinista (sin escena, probada headless). El
## centro de escucha y vigilancia pone en juego pleno la capa
## digital del Banco Central: CAMARAS que barren sus salas,
## SENSORES DE SUELO que oyen los pasos rapidos y ESTACIONES DE
## SENAL FALSA con las que el jugador alimenta a esa misma capa
## con mentiras. Ninguna pieza conoce la posicion del jugador
## magicamente: una camara solo reporta la ULTIMA POSICION QUE
## VIO (dentro de su radio y su zona de cobertura, con el
## jugador sin ocultacion total y la camara activa), un sensor
## solo registra el punto donde sono, y una senal falsa
## DESVIA la investigacion del Banco a un punto inventado.
##
## Piezas:
## - Camaras (4): cada una con posicion, rectangulo de cobertura
##   (su zona), radio y ciclo de barrido (fase que avanza con
##   tick; el ojo visual del nivel la sigue). La deteccion
##   acumula alerta 0..1 a ALERT_RATE por segundo, reducida por
##   la ocultacion parcial del jugador; fuera de vista la alerta
##   decae. Al llegar a 1.0 la camara REPORTA la posicion vista:
##   ese reporte es el objetivo de investigacion del Banco.
## - Sensores de suelo (3): se disparan si el jugador CORRE
##   dentro de su radio; caminar o ir agachado no los dispara.
##   Cada disparo deja su posicion como pista (con ruido) y
##   entra en enfriamiento de 3 s.
## - Senales falsas (3 estaciones): cada estacion alimenta UNA
##   camara con una senal falsa: la camara queda CIEGA 20 s y
##   la capa reporta una POSICION FALSA, que pasa a ser el
##   objetivo de investigacion del Banco mientras dura.
## - EMP: un pulso cercano (radio EMP_CAMERA_RADIUS) apaga las
##   camaras alcanzadas 12 s (como los drones, §3E).
## - Feed loop: al completar los 4 nodos, la capa digital se
##   satura y se invierte contra si misma: las camaras dejan de
##   reportar durante el tramo final (feed_loop = true) y las
##   alertas se congelan a la baja. Los sensores siguen vivos:
##   correr sobre ellos todavia delata el punto del sensor.
## - Sin killer en este bloque (el killer del capitulo es el
##   del Bloque 009): escapar solo exige el codigo final.

const CAMERAS := {
	"cam_west": {"position": Vector3(-20.0, 0, -23.5), "radius": 13.0,
		"rect": Rect2(-28.5, -28.5, 18.0, 12.0), "zone": "B",
		"node": "CameraWest", "sweep_period": 8.0},
	"cam_east": {"position": Vector3(20.0, 0, -23.5), "radius": 13.0,
		"rect": Rect2(10.5, -28.5, 18.0, 12.0), "zone": "D",
		"node": "CameraEast", "sweep_period": 9.0},
	"cam_core": {"position": Vector3(0.0, 0, -23.5), "radius": 13.0,
		"rect": Rect2(-10.5, -28.5, 21.0, 12.0), "zone": "F",
		"node": "CameraCore", "sweep_period": 7.0},
	"cam_hall": {"position": Vector3(0.0, 0, -4.0), "radius": 14.0,
		"rect": Rect2(-10.5, -16.5, 21.0, 33.0), "zone": "G",
		"node": "CameraHall", "sweep_period": 10.0},
}
const SENSORS := {
	"sensor_west": {"position": Vector3(-12.0, 0, -16.0), "radius": 4.0},
	"sensor_east": {"position": Vector3(12.0, 0, -16.0), "radius": 4.0},
	"sensor_south": {"position": Vector3(0.0, 0, 10.0), "radius": 4.5},
}
## Estacion de senal falsa -> camara que alimenta y posicion
## falsa que la capa reporta mientras la camara esta ciega.
const FALSE_FEEDS := {
	"feed_west": {"camera": "cam_west", "false_position": Vector3(24.0, 0, 10.0)},
	"feed_east": {"camera": "cam_east", "false_position": Vector3(-24.0, 0, 10.0)},
	"feed_hall": {"camera": "cam_hall", "false_position": Vector3(0.0, 0, -24.0)},
}
const FALSE_FEED_DURATION := 20.0
const EMP_DISABLE_DURATION := 12.0
const EMP_CAMERA_RADIUS := 10.0
const ALERT_RATE := 0.5
const ALERT_DECAY := 0.3
const SENSOR_COOLDOWN := 3.0
const NODES_TOTAL := 4

var _alert := {}  # cam_id -> 0..1
var _blind := {}  # cam_id -> segundos de ceguera por senal falsa
var _disabled := {}  # cam_id -> segundos apagada por EMP
var _sweep := {}  # cam_id -> fase de barrido 0..1
var _sensor_cd := {}  # sensor_id -> enfriamiento restante
var reports := 0
var last_report_position := Vector3.ZERO
var has_report := false
var sensor_trips := 0
var last_sensor_position := Vector3.ZERO
var has_sensor_trip := false
var false_feeds_used := 0
var _false_active := ""  # estacion cuya senal falsa manda ahora
var nodes_completed := 0
var feed_loop := false


func _init() -> void:
	for cam_id in CAMERAS:
		_alert[cam_id] = 0.0
		_blind[cam_id] = 0.0
		_disabled[cam_id] = 0.0
		_sweep[cam_id] = 0.0
	for sid in SENSORS:
		_sensor_cd[sid] = 0.0


static func camera_ids() -> Array:
	var out: Array = CAMERAS.keys()
	out.sort()
	return out


static func camera_position(cam_id: String) -> Vector3:
	if not CAMERAS.has(cam_id):
		return Vector3.ZERO
	return CAMERAS[cam_id]["position"]


## Angulo de barrido actual de una camara (radianes): el ojo
## visual del nivel lo sigue; la deteccion usa radio+zona.
func sweep_angle(cam_id: String) -> float:
	if not CAMERAS.has(cam_id):
		return 0.0
	return float(_sweep.get(cam_id, 0.0)) * TAU


func is_camera_blind(cam_id: String) -> bool:
	return float(_blind.get(cam_id, 0.0)) > 0.0


func is_camera_disabled(cam_id: String) -> bool:
	return float(_disabled.get(cam_id, 0.0)) > 0.0


## Una camara esta activa si no esta ciega (senal falsa), ni
## apagada (EMP) y el feed loop no ha cortado los reportes.
func is_camera_active(cam_id: String) -> bool:
	return CAMERAS.has(cam_id) and not is_camera_blind(cam_id) \
		and not is_camera_disabled(cam_id) and not feed_loop


func camera_alert(cam_id: String) -> float:
	return float(_alert.get(cam_id, 0.0))


## ¿Puede esta camara ver al jugador ahora? Radio + zona de
## cobertura + sin ocultacion total + camara activa. La
## ocultacion parcial no ciega: reduce la velocidad de alerta.
func camera_can_see(cam_id: String, player_pos: Vector3, concealment: float) -> bool:
	if not is_camera_active(cam_id):
		return false
	if concealment >= 0.99:
		return false
	var c: Dictionary = CAMERAS[cam_id]
	var rect: Rect2 = c["rect"]
	if not rect.has_point(Vector2(player_pos.x, player_pos.z)):
		return false
	return player_pos.distance_to(c["position"]) <= float(c["radius"])


## Observacion de una camara durante `delta`: si ve al jugador,
## la alerta sube (menos con ocultacion parcial); si no, decae.
## Al llegar a 1.0 REPORTA la posicion vista — la ultima que la
## camara vio, nunca una posicion que no haya visto — y la
## alerta vuelve a 0. Devuelve {seen, alert, reported}.
func observe_camera(cam_id: String, player_pos: Vector3, concealment: float, delta: float) -> Dictionary:
	var seen := camera_can_see(cam_id, player_pos, concealment)
	var alert := camera_alert(cam_id)
	if seen:
		alert = minf(alert + ALERT_RATE * (1.0 - clampf(concealment, 0.0, 0.85)) * delta, 1.0)
	else:
		alert = maxf(alert - ALERT_DECAY * delta, 0.0)
	var reported := false
	if seen and alert >= 1.0:
		reported = true
		reports += 1
		has_report = true
		last_report_position = player_pos
		alert = 0.0
	_alert[cam_id] = alert
	return {"seen": seen, "alert": alert, "reported": reported}


## Sensor de suelo: se dispara solo si el jugador corre dentro
## de su radio (agachado o caminando no lo dispara) y no esta
## en enfriamiento. El disparo registra el punto DEL SENSOR.
func check_sensor(sensor_id: String, player_pos: Vector3, running: bool, crouching: bool) -> bool:
	if not SENSORS.has(sensor_id):
		return false
	if float(_sensor_cd.get(sensor_id, 0.0)) > 0.0:
		return false
	if not running or crouching:
		return false
	var s: Dictionary = SENSORS[sensor_id]
	if player_pos.distance_to(s["position"]) > float(s["radius"]):
		return false
	_sensor_cd[sensor_id] = SENSOR_COOLDOWN
	sensor_trips += 1
	has_sensor_trip = true
	last_sensor_position = s["position"]
	return true


## Estacion de senal falsa: ciega su camara FALSE_FEED_DURATION
## segundos y la capa pasa a reportar la posicion falsa de la
## estacion. Devuelve la camara cegada ("" si la estacion no
## existe o su camara ya esta ciega).
func apply_false_feed(station_id: String) -> String:
	if not FALSE_FEEDS.has(station_id):
		return ""
	var cam_id := String(FALSE_FEEDS[station_id]["camera"])
	if is_camera_blind(cam_id):
		return ""
	_blind[cam_id] = FALSE_FEED_DURATION
	_alert[cam_id] = 0.0
	_false_active = station_id
	false_feeds_used += 1
	return cam_id


func false_feed_remaining(cam_id: String) -> float:
	return float(_blind.get(cam_id, 0.0))


## EMP: apaga EMP_DISABLE_DURATION segundos las camaras dentro
## de EMP_CAMERA_RADIUS del pulso (el Banco Central no es una
## camara: nunca le afecta). Devuelve las camaras apagadas.
func apply_emp(emp_pos: Vector3) -> Array:
	var out: Array = []
	for cam_id in CAMERAS:
		if emp_pos.distance_to(CAMERAS[cam_id]["position"]) <= EMP_CAMERA_RADIUS:
			_disabled[cam_id] = EMP_DISABLE_DURATION
			_alert[cam_id] = 0.0
			out.append(cam_id)
	out.sort()
	return out


## Objetivo de investigacion del Banco, por prioridad: la
## senal falsa activa manda (posicion inventada); despues el
## ultimo reporte REAL de camara; despues el ultimo sensor.
## Sin ninguno de los tres, el Banco no sabe nada.
func bank_investigation_target() -> Dictionary:
	if _false_active != "" and is_camera_blind(String(FALSE_FEEDS[_false_active]["camera"])):
		return {"has_target": true,
			"position": FALSE_FEEDS[_false_active]["false_position"],
			"source": "false_feed"}
	if has_report:
		return {"has_target": true, "position": last_report_position,
			"source": "camera"}
	if has_sensor_trip:
		return {"has_target": true, "position": last_sensor_position,
			"source": "sensor"}
	return {"has_target": false, "position": Vector3.ZERO, "source": "none"}


func set_nodes_completed(n: int) -> void:
	nodes_completed = n
	if n >= NODES_TOTAL:
		feed_loop = true


func tick(delta: float) -> void:
	for cam_id in CAMERAS:
		if float(_blind[cam_id]) > 0.0:
			_blind[cam_id] = maxf(float(_blind[cam_id]) - delta, 0.0)
			if float(_blind[cam_id]) <= 0.0 and _false_active != "" \
					and String(FALSE_FEEDS[_false_active]["camera"]) == cam_id:
				_false_active = ""
		if float(_disabled[cam_id]) > 0.0:
			_disabled[cam_id] = maxf(float(_disabled[cam_id]) - delta, 0.0)
		var period := float(CAMERAS[cam_id]["sweep_period"])
		_sweep[cam_id] = fmod(float(_sweep[cam_id]) + delta / period, 1.0)
	for sid in SENSORS:
		if float(_sensor_cd[sid]) > 0.0:
			_sensor_cd[sid] = maxf(float(_sensor_cd[sid]) - delta, 0.0)


func summary() -> String:
	var active := 0
	for cam_id in CAMERAS:
		if is_camera_active(cam_id):
			active += 1
	return "CAMARAS %d/%d · REPORTES %d · SENSORES %d · FALSAS %d · FEED %s" % [
		active, CAMERAS.size(), reports, sensor_trips, false_feeds_used,
		"EN LOOP" if feed_loop else "vivo"]
