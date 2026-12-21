class_name StateFeedback
extends Node
## RETROALIMENTACIÓN DE ESTADOS — Paso 2, punto 3 del plan de
## cierre de brechas (la capa de retroalimentación): los estados
## del jugador y del killer se comunican con IMAGEN Y SONIDO,
## no con etiquetas.
##
## Hasta este punto el estado de salud del jugador solo existía
## como penalización de velocidad invisible y el estado del
## Banco Central solo como la etiqueta de texto del HUD
## («BANCO CENTRAL: PERSECUCION»). El diseño de HUD y avisos
## (§2.1 y §1.2) manda lo contrario: el estado se lee primero
## en la imagen y en el oído; el texto queda como apoyo. Este
## nodo es ese canal, con la misma disciplina que ProximityPulse:
##
## - SALUD (diseño §2.1): viñeta fría en los bordes. Sano = sin
##   marca (la ausencia ES el estado); Herido = viñeta tenue
##   que RESPIRA (pulso lento, el de la respiración); Crítico =
##   viñeta más cerrada que LATE deprisa. Sin barra, sin número:
##   el estado se lee en el ritmo, como un pulso.
## - AMENAZA (estado del Banco): marco cálido en los bordes
##   cuya intensidad sigue al régimen del Banco (vigilancia =
##   nada; sospecha y búsqueda = presencia creciente; persecución
##   = marco fuerte que pulsa; contención = el máximo). Dice
##   CUÁNTO peligro, nunca DÓNDE está el Banco: es un rectángulo
##   de pantalla plano, sin dirección, como la señal madre.
## - SONIDO: señales cortas SOLO en las transiciones — un golpe
##   grave al bajar un estado de salud, un tono suave al
##   recuperarlo, una subida tensa al entrar en persecución y
##   una liberación al salir de ella. Suenan en la terminal del
##   jugador (AudioStreamPlayer plano): ningún enemigo puede
##   oírlas; no pasan por el SoundManager del mundo.
##
## Construcción modular (orden de producción del Bloque 001):
## TODOS los valores viven SOLO aquí (health_params /
## threat_params); BaseLevel se limita a entregar, en cada
## actualización de estado, la salud del jugador y el índice
## de estado del Banco que ya calcula. El material visual es
## un gradiente radial generado en código y el sonoro son
## tonos procedurales, como el resto del audio vigente hasta
## el Paso 3 del plan, que sustituirá el material sin tocar
## este modelo.

signal cue_fired(cue: String)

## Parámetros de la viñeta de salud por estado (los índices
## son los de PlayerController.HealthState: 0 SALUDABLE,
## 1 HERIDO, 2 CRITICO). period = segundos del ciclo de
## pulso (0 = sin pulso); depth = cuánto oscila la viñeta
## dentro de su ciclo (fracción de su alfa base).
static func health_params(state: int) -> Dictionary:
	match state:
		1:
			return {"active": true, "alpha": 0.30,
				"period": 3.2, "depth": 0.25,
				"color": Color(0.45, 0.65, 0.95)}
		2:
			return {"active": true, "alpha": 0.52,
				"period": 1.1, "depth": 0.35,
				"color": Color(0.55, 0.72, 1.0)}
	return {"active": false, "alpha": 0.0, "period": 0.0,
		"depth": 0.0, "color": Color(0.45, 0.65, 0.95)}


## Parámetros del marco de amenaza por estado del Banco
## (los índices son los de la FSM de CentralBank, en el
## orden que el HUD ya nombra: 0 VIGILANCIA, 1 SOSPECHA,
## 2 BUSQUEDA, 3 PERSECUCION, 4 CONTENCION).
static func threat_params(state: int) -> Dictionary:
	match clampi(state, 0, 4):
		1:
			return {"active": true, "alpha": 0.14,
				"period": 0.0, "depth": 0.0}
		2:
			return {"active": true, "alpha": 0.24,
				"period": 2.0, "depth": 0.15}
		3:
			return {"active": true, "alpha": 0.42,
				"period": 0.8, "depth": 0.30}
		4:
			return {"active": true, "alpha": 0.55,
				"period": 0.6, "depth": 0.35}
	return {"active": false, "alpha": 0.0, "period": 0.0,
		"depth": 0.0}


## Color del marco de amenaza (un solo lugar).
const THREAT_COLOR := Color(0.92, 0.16, 0.10)

var _health_state := 0
var _threat_state := 0
var _time := 0.0
var _layer: CanvasLayer = null
var _health_rect: TextureRect = null
var _threat_rect: TextureRect = null
var _player: AudioStreamPlayer = null
var _streams: Dictionary = {}

## Señales sonoras disparadas (telemetría y pruebas) y la
## última emitida: el canal de sonido se verifica por aquí.
var cue_count := 0
var last_cue := ""


func _ready() -> void:
	_layer = CanvasLayer.new()
	_layer.name = "StateFeedbackLayer"
	# Detrás del CanvasLayer del HUD (capa 0): la viñeta es
	# imagen de fondo de pantalla; las etiquetas quedan encima
	# como apoyo, nunca tapadas por el marco.
	_layer.layer = -1
	add_child(_layer)
	_health_rect = _make_vignette("HealthVignette",
		health_params(1)["color"])
	_threat_rect = _make_vignette("ThreatVignette", THREAT_COLOR)
	_layer.add_child(_health_rect)
	_layer.add_child(_threat_rect)
	_player = AudioStreamPlayer.new()
	_player.name = "CuePlayer"
	add_child(_player)
	_apply()


func _make_vignette(rect_name: String, color: Color) -> TextureRect:
	var gradient := Gradient.new()
	gradient.set_color(0, Color(color.r, color.g, color.b, 0.0))
	gradient.set_color(1, Color(color.r, color.g, color.b, 1.0))
	gradient.offsets = PackedFloat32Array([0.55, 1.0])
	var texture := GradientTexture2D.new()
	texture.gradient = gradient
	texture.fill = GradientTexture2D.FILL_RADIAL
	texture.fill_from = Vector2(0.5, 0.5)
	texture.fill_to = Vector2(1.0, 0.5)
	texture.width = 256
	texture.height = 256
	var rect := TextureRect.new()
	rect.name = rect_name
	rect.texture = texture
	rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.modulate = Color(1, 1, 1, 0.0)
	return rect


## El nivel entrega la salud vigente del jugador (índice de
## HealthState). Solo las TRANSICIONES suenan: bajar un
## estado = golpe grave; recuperarlo = tono suave; repetir
## el mismo estado no emite nada.
func set_health(state: int) -> void:
	var new_state := clampi(state, 0, 2)
	if new_state == _health_state:
		return
	var previous := _health_state
	_health_state = new_state
	if new_state > previous:
		_fire_cue("health_down")
	elif new_state < previous and new_state >= 0:
		_fire_cue("health_recover")
	_apply()


## El nivel entrega el estado vigente del Banco (índice de
## su FSM). Suenan la ENTRADA en persecución/contención
## (subida tensa) y la SALIDA de ese régimen (liberación);
## los cambios dentro del régimen tranquilo no emiten nada.
func set_threat(state: int) -> void:
	var new_state := clampi(state, 0, 4)
	if new_state == _threat_state:
		return
	var previous := _threat_state
	_threat_state = new_state
	if new_state >= 3 and previous < 3:
		_fire_cue("chase_start")
	elif new_state < 3 and previous >= 3:
		_fire_cue("chase_release")
	_apply()


func health_state() -> int:
	return _health_state


func threat_state() -> int:
	return _threat_state


## Alfa vigente de cada viñeta, con su pulso ya aplicado:
## alfa base × (1 − depth/2 + depth × onda), donde la onda
## recorre 0..1 con el periodo del estado. Sin estado activo
## el alfa es 0: la ausencia de marca es el estado sano /
## la vigilancia tranquila.
func health_alpha_now() -> float:
	return _alpha_now(health_params(_health_state))


func threat_alpha_now() -> float:
	return _alpha_now(threat_params(_threat_state))


func _alpha_now(params: Dictionary) -> float:
	if not bool(params.get("active", false)):
		return 0.0
	var base := float(params.get("alpha", 0.0))
	var period := float(params.get("period", 0.0))
	var depth := float(params.get("depth", 0.0))
	if period <= 0.0 or depth <= 0.0:
		return base
	var wave := 0.5 + 0.5 * sin(TAU * _time / period)
	return base * (1.0 - depth * 0.5 + depth * wave)


func health_rect() -> TextureRect:
	return _health_rect


func threat_rect() -> TextureRect:
	return _threat_rect


func _process(delta: float) -> void:
	_time += delta
	_apply()


func _apply() -> void:
	if _health_rect:
		_health_rect.modulate.a = health_alpha_now()
	if _threat_rect:
		_threat_rect.modulate.a = threat_alpha_now()


func _fire_cue(cue: String) -> void:
	cue_count += 1
	last_cue = cue
	if _player == null:
		_player = AudioStreamPlayer.new()
		_player.name = "CuePlayer"
		add_child(_player)
	_player.stream = _stream_for(cue)
	_player.volume_db = -8.0
	_player.play()
	cue_fired.emit(cue)


## El material de cada señal: tonos procedurales generados
## en código (16 bits a 22050 Hz), una vez por señal y en
## caché — golpe grave descendente al perder salud, tono
## suave ascendente al recuperarla, subida tensa al entrar
## la persecución y descenso de liberación al salir.
func _stream_for(cue: String) -> AudioStreamWAV:
	if _streams.has(cue):
		return _streams[cue]
	var rate := 22050
	var dur := 0.5
	var f0 := 70.0
	var f1 := 45.0
	match cue:
		"health_down":
			f0 = 90.0
			f1 = 48.0
			dur = 0.45
		"health_recover":
			f0 = 180.0
			f1 = 260.0
			dur = 0.35
		"chase_start":
			f0 = 140.0
			f1 = 320.0
			dur = 0.5
		"chase_release":
			f0 = 300.0
			f1 = 150.0
			dur = 0.5
	var frames := int(rate * dur)
	var data := PackedByteArray()
	data.resize(frames * 2)
	for i in frames:
		var t := float(i) / rate
		var frac := float(i) / float(maxi(frames, 1))
		var freq := lerpf(f0, f1, frac)
		var s := sin(TAU * freq * t) * exp(-6.0 * t) * 0.85
		var v := int(clampf(s, -1.0, 1.0) * 32767.0)
		data.encode_s16(i * 2, v)
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = rate
	stream.data = data
	_streams[cue] = stream
	return stream
