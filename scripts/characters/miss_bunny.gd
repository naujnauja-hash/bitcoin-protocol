class_name MissBunny
extends Node3D
## MISS BUNNY — la anfitriona del umbral (Paso 4, construcción
## ordenada por Sr. Stone el 2026-12-20). Presencia EN PERSONA
## en la puerta de cada bloque: en el 001 recibe al jugador en
## la Zona H, tras su telón rojo, con el guion cerrado de
## GUION-RECEPCION-MISS-BUNNY-BLOQUE-001-2026-12-19.md — las
## líneas de abajo son ESE texto, verbatim, sin líneas nuevas:
## entre el coqueteo tenebroso deja los dos datos reales del
## bloque (el dinero se escucha en la pierna; el corredor de
## entrada chapotea). Ella no es jefa ni enemiga de combate: no
## tiene salud ni recibe daño de ninguna vía.
##
## Su poder (MISS-BUNNY-OJO-VORTICE-2026-12-20, dictado por
## Sr. Stone): si le disparan, en su ojo se forma un pequeño
## agujero negro que TRAGA la bala — la bala deja de existir y
## ella no recibe daño. Si le disparan MÁS DE UNA VEZ, traga
## las balas y suelta su línea con risa morbosa, verbatim en
## VORTEX_LINE. El efecto se limita a proyectiles, como fue
## dictado; ninguna otra vía la toca.

signal line_spoken(text: String, whisper: bool)
signal reception_completed
signal projectile_swallowed(count: int)

## Su línea del vórtice, verbatim (directiva 2026-12-20).
const VORTEX_LINE := "Te sorprendería todo lo que puede entrar en estos agujeros"
## La escena se activa al cruzar el borde de su espacio (~3 m,
## guion §5 fase 1) y se cierra por la despedida si el jugador
## sale del espacio (guion §3.3: nunca un muro invisible).
const TRIGGER_RADIUS := 3.0
const EXIT_RADIUS := 7.0
## Alcance y cono para que un disparo «vaya hacia ella»: el
## alcance es el de la PEACEMAKER (FoundWeapon.SPECS) y el cono
## es generoso — en tercera persona la cámara es la mira.
const SHOT_RANGE := 12.0
const SHOT_CONE_DOT := 0.60
const VORTEX_DURATION := 1.15

## Variante corta de repetición (guion §8): el nivel la activa
## cuando el jugador ya vivió la recepción completa.
var play_short := false
## Multiplicador de tiempo de la escena (las pruebas lo suben
## para no pagar el minuto entero; en juego vale 1).
var time_scale := 1.0
## Balas tragadas por el vórtice en esta aparición.
var shots_swallowed := 0
## La recepción quedó registrada como cumplida (guion §5).
var reception_done := false

enum _Estado { ESPERA, RECEPCION, CUMPLIDA }

var _visual: MissBunnyVisual
var _estado := _Estado.ESPERA
var _beats: Array = []
var _beat_idx := -1
var _beat_left := 0.0
var _paso := 0.0 ## Desplazamiento actual hacia el jugador (su paso de bienvenida)
var _paso_meta := 0.0
var _inclinacion := 0.0
var _inclinacion_meta := 0.0
var _vortex_left := 0.0
var _despedida_lanzada := false
var _player: Node3D

## Las líneas de la recepción COMPLETA, verbatim del guion §6
## (solo el texto hablado: las acotaciones del guion no van a
## pantalla, como manda su §10.3). Campos: t = texto,
## w = susurro, d = segundos en pantalla, g = gesto
## («paso» entra en su espacio; «susurro» se pega a su oído;
## «despedida» retrocede al telón).
const BEATS_COMPLETA := [
	{"t": "Mira quién decidió venir…", "w": false, "d": 4.0, "g": "paso"},
	{"t": "Te esperábamos sin prisa. Aquí nadie llega por accidente… y nadie llega sin que yo lo sepa.", "w": false, "d": 6.5, "g": ""},
	{"t": "Qué cosa tan bonita traes cosida… y tan prohibida. Me encantan los que entran debiendo.", "w": false, "d": 6.5, "g": ""},
	{"t": "Escúchame bien, porque esto te lo digo una sola vez… y te lo digo de cerca.", "w": false, "d": 5.5, "g": ""},
	{"t": "En este piso, el dinero se escucha. Si pisas una bolsa de monedas… esa bolsa se te ata a la pierna, y tu pierna nos canta a todos dónde estás.", "w": true, "d": 9.0, "g": "susurro"},
	{"t": "Caminarías tan bonito con ese ruido… Pero no vine a verte caer tan pronto. Mira el suelo antes de pisar. Hazlo por mí.", "w": false, "d": 7.5, "g": ""},
	{"t": "Ya puedes pasar. Detrás de mí está tu camino… y está mojado.", "w": false, "d": 5.5, "g": ""},
	{"t": "Ese corredor chapotea, mi vida. Si lo cruzas corriendo… todos vamos a oír cómo llegas. Y a algunos aquí les gusta salir a recibir.", "w": true, "d": 9.0, "g": "susurro"},
	{"t": "Ve. Haz tu ruido… o no lo hagas.", "w": false, "d": 4.5, "g": "despedida"},
	{"t": "Yo voy a estar aquí cuando salgas. Si sales.", "w": false, "d": 5.5, "g": "despedida"},
]
## La versión corta de repetición, verbatim del guion §8.
const BEATS_CORTA := [
	{"t": "Otra vez tú…", "w": false, "d": 3.5, "g": "paso"},
	{"t": "Ya sabes: el dinero canta en la pierna, y el agua cuenta cómo entras. No me hagas venir a recogerte.", "w": false, "d": 7.0, "g": "despedida"},
]


func _ready() -> void:
	_visual = MissBunnyVisual.new()
	_visual.name = "Visual"
	add_child(_visual)


## Su frente (el maniquí mira a +Z en local): la dirección a la
## que ella mira en el mundo, en horizontal.
func facing_dir() -> Vector3:
	var f := global_transform.basis.z
	f.y = 0.0
	return f.normalized()


## ¿El disparo de este jugador va hacia ella? Lo consume el
## nivel ANTES del disparo normal: alcance de la PEACEMAKER y
## cono contra la mira real (la cámara en tercera persona; sin
## cámara, la orientación del cuerpo).
func is_shot_at_by(player: Node3D) -> bool:
	if player == null:
		return false
	var origen := player.global_position + Vector3(0, 1.45, 0)
	var mira := -player.global_transform.basis.z
	var cam := player.find_child("Camera3D", true, false) as Camera3D
	if cam:
		origen = cam.global_position
		mira = -cam.global_transform.basis.z
	var hasta := (global_position + Vector3(0, 1.32, 0)) - origen
	if hasta.length() > SHOT_RANGE:
		return false
	return mira.normalized().dot(hasta.normalized()) >= SHOT_CONE_DOT


## EL OJO-VÓRTICE: se traga el proyectil. Ella no recibe daño:
## no existe vía de daño que registrar — la bala deja de
## existir dentro del agujero. Desde el segundo disparo,
## además, suelta su línea.
func swallow_projectile(_from_pos: Vector3) -> void:
	shots_swallowed += 1
	_vortex_left = VORTEX_DURATION
	if _visual:
		_visual.vortex_set_visible(true)
	Telemetry.record("miss_bunny_vortex", {"disparos_tragados": shots_swallowed})
	projectile_swallowed.emit(shots_swallowed)
	if shots_swallowed >= 2:
		line_spoken.emit(VORTEX_LINE, false)


func _physics_process(_delta: float) -> void:
	if _player == null or not is_instance_valid(_player):
		_player = get_tree().get_first_node_in_group("player") as Node3D
	if _player == null:
		return
	var dist := global_position.distance_to(_player.global_position)
	if _estado == _Estado.ESPERA and dist <= TRIGGER_RADIUS:
		_begin_reception()
	elif _estado == _Estado.RECEPCION and dist > EXIT_RADIUS and not _despedida_lanzada:
		# Salir de su espacio cierra la escena por la despedida
		# (guion §3.3), nunca por un corte brusco: se salta a
		# su última línea y la escena se completa tras ella.
		_despedida_lanzada = true
		_beat_idx = _beats.size() - 2
		_avanzar_beat()


func _process(delta: float) -> void:
	# El paso y la inclinación se acercan a su meta: ella se
	# mueve poco y despacio (guion §4.1).
	var k := 1.0 - exp(-3.2 * delta)
	_paso = lerpf(_paso, _paso_meta, k)
	_inclinacion = lerpf(_inclinacion, _inclinacion_meta, k)
	if _visual:
		# Su frente local es +Z: el paso acerca su cuerpo al
		# jugador sin mover su punto (el marcador manda) y sin
		# arrastrar el telón.
		_visual.set_step(_paso)
		_visual.set_lean(_inclinacion)
	if _vortex_left > 0.0:
		_vortex_left -= delta
		if _visual:
			_visual.vortex_spin(delta)
			var s := clampf(_vortex_left / VORTEX_DURATION, 0.0, 1.0)
			_visual.set_vortex_scale(0.35 + 0.65 * sin(s * PI))
		if _vortex_left <= 0.0 and _visual:
			_visual.vortex_set_visible(false)
	if _estado == _Estado.RECEPCION:
		_beat_left -= delta * time_scale
		if _beat_left <= 0.0:
			_avanzar_beat()


func _begin_reception() -> void:
	_beats = BEATS_CORTA if play_short else BEATS_COMPLETA
	_estado = _Estado.RECEPCION
	_beat_idx = -1
	_avanzar_beat()


func _avanzar_beat() -> void:
	_beat_idx += 1
	if _beat_idx >= _beats.size():
		_completar()
		return
	var beat: Dictionary = _beats[_beat_idx]
	if _visual:
		_visual.set_talking(true)
	match String(beat["g"]):
		"paso":
			_paso_meta = 0.55
			_inclinacion_meta = 0.0
		"susurro":
			_paso_meta = 0.85
			_inclinacion_meta = 0.085
		"despedida":
			_paso_meta = 0.0
			_inclinacion_meta = 0.0
		_:
			_inclinacion_meta = 0.0
	line_spoken.emit(String(beat["t"]), bool(beat["w"]))
	_beat_left = float(beat["d"])


func _completar() -> void:
	_estado = _Estado.CUMPLIDA
	reception_done = true
	_paso_meta = 0.0
	_inclinacion_meta = 0.0
	if _visual:
		_visual.set_talking(false)
	Telemetry.record("miss_bunny_reception", {"variante": "corta" if play_short else "completa"})
	reception_completed.emit()
