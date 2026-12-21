extends Node3D
## Modelo proxy visible del infiltrado (prototipo de tercera persona).
##
## No hay un modelo con huesos en el proyecto: el cuerpo es un maniquí de
## primitivas definido en player.tscn (cajas y esferas con materiales
## oscuros, como el resto de mallas del proyecto) y este script lo anima
## por código leyendo el estado del controlador padre: quieto
## (respiración), caminar, correr, agacharse/sigilo y postura de carga
## (set_charging, lista para la Frankenstein del Arsenal, GDD §3J).
## El parche ₿ de la mochila es un Label3D naranja sin sombrear: se lee
## como emisión a distancia, con materiales simples.
##
## Este nodo es SOLO visual: no tiene colisión ni participa en ningún
## sistema de juego (percepción, ruido y captura usan la posición del
## cuerpo físico, como siempre).

var phase := 0.0 ## Fase del ciclo de marcha (la leen las pruebas).
var _amp := 0.0 ## Amplitud suavizada del ciclo (0 = quieto).
var _crouch_blend := 0.0
var _charge_blend := 0.0
var _charging := false
var _breath := 0.0

@onready var _body: Node3D = $Body
@onready var _torso: Node3D = $Body/Torso
@onready var _arm_l: Node3D = $Body/Torso/ArmL
@onready var _arm_r: Node3D = $Body/Torso/ArmR
@onready var _leg_l: Node3D = $Body/LegL
@onready var _leg_r: Node3D = $Body/LegR


## API para el Arsenal (GDD §3J): postura de cargar la Frankenstein.
## Hoy ninguna mecánica la activa todavía; queda lista y probada.
func set_charging(value: bool) -> void:
	_charging = value


func is_charging() -> bool:
	return _charging


func _process(delta: float) -> void:
	var p := get_parent()
	if p == null:
		return
	var vel: Vector3 = p.get("velocity")
	var h_speed := Vector2(vel.x, vel.z).length()
	var crouching: bool = bool(p.get("is_crouching"))
	var hiding: bool = bool(p.get("is_hiding"))
	var run_speed: float = float(p.get("run_speed"))

	# Amplitud del ciclo según la velocidad horizontal real.
	var target_amp := 0.0
	if h_speed > 0.15 and not hiding:
		target_amp = clampf(0.35 + 0.65 * (h_speed / maxf(run_speed, 0.01)), 0.0, 1.0)
	_amp = lerpf(_amp, target_amp, 1.0 - exp(-10.0 * delta))
	phase += h_speed * delta * 2.3

	_crouch_blend = lerpf(_crouch_blend, 1.0 if (crouching or hiding) else 0.0,
		1.0 - exp(-8.0 * delta))
	_charge_blend = lerpf(_charge_blend, 1.0 if _charging else 0.0,
		1.0 - exp(-6.0 * delta))
	_breath += delta

	var swing := sin(phase)
	var swing_op := sin(phase + PI)
	var c := _crouch_blend
	var ch := _charge_blend

	# Piernas: ciclo de marcha + postura agachada (una adelante, otra atrás).
	_leg_l.rotation.x = swing * 0.62 * _amp + 0.75 * c
	_leg_r.rotation.x = swing_op * 0.62 * _amp - 0.45 * c
	# Compensación del descenso (arreglo del playtest 2026-12-20):
	# el cuerpo baja 0,33 m al agacharse, pero las piernas son
	# cajas rígidas de una pieza que al plegarse apenas levantan
	# el pie — medido sobre el jugador real, los pies quedaban
	# 0,19–0,37 m BAJO el suelo. Acortar el alcance vertical de
	# la pierna en la misma proporción que el descenso (escala Y
	# 1 − 0,42·c) mantiene el pie plantado sobre el suelo en vez
	# de hundido, sin tocar la silueta de pie (c = 0 → escala 1).
	var leg_sy := 1.0 - 0.42 * c
	_leg_l.scale.y = leg_sy
	_leg_r.scale.y = leg_sy
	# Brazos: balanceo contrario a la pierna; al cargar, ambos al frente.
	_arm_l.rotation.x = lerpf(swing_op * 0.48 * _amp + 0.25 * c, 1.12, ch)
	_arm_r.rotation.x = lerpf(swing * 0.48 * _amp + 0.25 * c, 1.12, ch)
	_arm_l.rotation.z = lerpf(0.06, 0.18, ch)
	_arm_r.rotation.z = lerpf(-0.06, -0.18, ch)
	# Cuerpo: rebote del paso, respiración en reposo y descenso al agacharse.
	var bob := absf(sin(phase)) * 0.045 * _amp
	var breath_y := sin(_breath * 1.7) * 0.006 * (1.0 - _amp)
	_body.position.y = bob + breath_y - 0.33 * c
	_body.rotation.z = swing * 0.03 * _amp
	# Torso: inclinación de sigilo al agacharse.
	_torso.rotation.x = -0.26 * c + 0.12 * ch
