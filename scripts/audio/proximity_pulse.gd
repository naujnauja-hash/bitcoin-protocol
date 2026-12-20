class_name ProximityPulse
extends Node
## PULSO DE PROXIMIDAD — Paso 2 del plan de cierre de brechas
## (la capa de retroalimentación): la cercanía del perseguidor
## se OYE antes de leerse.
##
## Hasta este paso la señal de proximidad (ProximitySignal,
## T4 de la guía) solo existía como texto en el HUD. El Paso 2
## manda que el canal principal sea el oído: un latido grave
## de doble golpe («lub-dub») cuyo ritmo y volumen siguen al
## anillo vigente — exterior lento y lejano, interior rápido y
## presente — y que el texto quede como apoyo. Este nodo es
## ese canal: recibe el anillo, no calcula nada de percepción.
##
## Reglas que conserva de la señal madre:
## - Distancia SIN dirección: el pulso es un AudioStreamPlayer
##   plano (no 3D, sin paneo): dice cuánto, nunca dónde.
## - No es un canal inverso: suena en la terminal/cuerpo del
##   jugador; el emisor no recibe nada por él y ningún enemigo
##   puede oírlo (no pasa por el SoundManager del mundo).
## - Sin anillo no hay pulso: el silencio también informa.
##
## Construcción modular (orden de producción del Bloque 001):
## los valores del pulso viven SOLO aquí (pulse_params); el
## nivel se limita a entregar el anillo que ya calcula. El
## material sonoro es procedural (onda grave generada en
## código, sin assets), como el resto del audio vigente hasta
## el Paso 3 del plan, que sustituirá el material sin tocar
## este modelo.

signal pulse_fired(ring: int)

## Parámetros del latido por anillo (valores del Paso 2,
## ajustables SOLO aquí): a anillo más fuerte, latido más
## rápido, más alto y algo más agudo dentro de lo grave.
static func pulse_params(ring: int) -> Dictionary:
	match ring:
		ProximitySignal.Ring.OUTER:
			return {"active": true, "interval": 1.6,
				"gain_db": -18.0, "freq": 52.0}
		ProximitySignal.Ring.MID:
			return {"active": true, "interval": 1.0,
				"gain_db": -10.0, "freq": 58.0}
		ProximitySignal.Ring.INNER:
			return {"active": true, "interval": 0.55,
				"gain_db": -3.0, "freq": 66.0}
	return {"active": false, "interval": 0.0,
		"gain_db": 0.0, "freq": 0.0}


var _ring: int = ProximitySignal.Ring.NONE
var _timer := 0.0
var _player: AudioStreamPlayer = null
var _streams: Dictionary = {}

## Latidos disparados desde que el nodo vive (telemetría y
## pruebas: el conteo por tiempo ES la lectura del ritmo).
var pulse_count := 0


func _ready() -> void:
	_player = AudioStreamPlayer.new()
	_player.name = "PulsePlayer"
	add_child(_player)


## El nivel entrega el anillo vigente tras cada actualización
## de la señal. Al entrar en un anillo nuevo el reloj se
## reinicia: el primer latido llega al cumplirse el primer
## intervalo del anillo nuevo, sin arrastrar el ritmo viejo.
func set_ring(ring: int) -> void:
	if ring == _ring:
		return
	_ring = ring
	_timer = 0.0


func current_ring() -> int:
	return _ring


func is_active() -> bool:
	return bool(pulse_params(_ring).get("active", false))


func current_interval() -> float:
	return float(pulse_params(_ring).get("interval", 0.0))


func current_gain_db() -> float:
	return float(pulse_params(_ring).get("gain_db", 0.0))


func _process(delta: float) -> void:
	if not is_active():
		return
	_timer += delta
	var interval := current_interval()
	if interval > 0.0 and _timer >= interval:
		_timer = fmod(_timer, interval)
		_fire()


func _fire() -> void:
	pulse_count += 1
	if _player == null:
		_player = AudioStreamPlayer.new()
		_player.name = "PulsePlayer"
		add_child(_player)
	_player.stream = _stream_for(_ring)
	_player.volume_db = current_gain_db()
	_player.play()
	pulse_fired.emit(_ring)


## El latido de un anillo: doble golpe grave (fuerte + eco
## corto) generado en código, 16 bits a 22050 Hz, como los
## tonos del SoundManager. Se genera una vez por anillo y se
## guarda en caché.
func _stream_for(ring: int) -> AudioStreamWAV:
	if _streams.has(ring):
		return _streams[ring]
	var freq := float(pulse_params(ring).get("freq", 55.0))
	var rate := 22050
	var dur := 0.42
	var frames := int(rate * dur)
	var data := PackedByteArray()
	data.resize(frames * 2)
	for i in frames:
		var t := float(i) / rate
		var s := 0.0
		# Primer golpe en t=0 y segundo, más débil, a los 0,19 s.
		s += sin(TAU * freq * t) * exp(-22.0 * t) * 0.9
		if t >= 0.19:
			var t2 := t - 0.19
			s += sin(TAU * freq * t2) * exp(-22.0 * t2) * 0.55
		var v := int(clampf(s, -1.0, 1.0) * 32767.0)
		data.encode_s16(i * 2, v)
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = rate
	stream.data = data
	_streams[ring] = stream
	return stream
