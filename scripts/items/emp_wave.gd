class_name EmpWave
extends Node3D
## Onda visual del pulso EMP (DECISION-EMP-ANIMACION-RADIO-2026-12-21,
## dictada por Sr. Stone: «que sea visible el radio que cubre, como
## si fuese un golpe magnético»).
##
## Al activarse el EMP nace esta onda en la posición del jugador:
## una cáscara esférica translúcida y su cúpula baja sobre el suelo
## que crecen desde cero hasta el RADIO REAL del pulso y se disipan.
## El radio no es decorativo: lo fija quien la crea con
## begin(emp_radius) — el mismo número que usa el efecto en
## emp_device.gd, su única fuente de verdad — de modo que lo que
## se ve cubierto es exactamente lo que el pulso alcanza.
##
## Se lee en tercera persona sin tapar la acción: materiales sin
## sombrear, alpha bajo, expansión rápida (~0,55 s) y disipación
## corta; nada de la onda bloquea la vista ni la física (no lleva
## cuerpos ni áreas: es solo la capa visible).

## Segundos que tarda la onda en llegar a su radio completo.
const EXPAND_TIME := 0.55
## Segundos de disipación tras llegar al radio completo.
const FADE_TIME := 0.3
## Color eléctrico del pulso (cian frío; el rojo queda reservado
## a señal de amenaza y el naranja Bitcoin a su mundo físico).
const PULSE_COLOR := Color(0.45, 0.85, 1.0)
## Alpha máximo de la cáscara esférica.
const SHELL_ALPHA := 0.16
## Alpha máximo de la cúpula sobre el suelo.
const GROUND_ALPHA := 0.12

## Radio al que crece la onda (lo fija begin()).
var target_radius := 0.0

var _elapsed := 0.0
var _current_radius := 0.0
var _shell: MeshInstance3D = null
var _ground_pivot: Node3D = null
var _shell_mat: StandardMaterial3D = null
var _ground_mat: StandardMaterial3D = null


func _pulse_material(alpha: float) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.albedo_color = Color(PULSE_COLOR, alpha)
	mat.emission_enabled = true
	mat.emission = PULSE_COLOR
	mat.emission_energy_multiplier = 1.6
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	return mat


func _ready() -> void:
	add_to_group("emp_waves")
	_shell_mat = _pulse_material(SHELL_ALPHA)
	_shell = MeshInstance3D.new()
	_shell.name = "PulseShell"
	var sphere := SphereMesh.new()
	sphere.radius = 1.0
	sphere.height = 2.0
	sphere.radial_segments = 48
	sphere.rings = 24
	_shell.mesh = sphere
	_shell.material_override = _shell_mat
	add_child(_shell)
	# La cúpula sobre el suelo: una esfera aplastada (altura fija
	# de 0,1 m) cuyo borde marca en el suelo el círculo cubierto;
	# el pivote escala en horizontal y la malla conserva su
	# aplastamiento, así el borde no crece en altura con el radio.
	_ground_mat = _pulse_material(GROUND_ALPHA)
	_ground_pivot = Node3D.new()
	_ground_pivot.name = "GroundPivot"
	_ground_pivot.position.y = 0.05
	add_child(_ground_pivot)
	var ground := MeshInstance3D.new()
	ground.name = "GroundShell"
	var dome := SphereMesh.new()
	dome.radius = 1.0
	dome.height = 2.0
	dome.radial_segments = 48
	dome.rings = 12
	ground.mesh = dome
	ground.scale = Vector3(1.0, 0.05, 1.0)
	ground.material_override = _ground_mat
	_ground_pivot.add_child(ground)
	_apply_radius(0.05)


## Arranca la onda con su radio real. La llama emp_device.gd con
## su emp_radius — el mismo número que decide qué se desactiva.
func begin(radius: float) -> void:
	target_radius = radius
	_elapsed = 0.0
	_apply_radius(0.05)


## Radio que la onda cubre en este instante (para pruebas).
func current_radius() -> float:
	return _current_radius


func _apply_radius(r: float) -> void:
	_current_radius = r
	if _shell != null:
		_shell.scale = Vector3.ONE * r
	if _ground_pivot != null:
		_ground_pivot.scale = Vector3(r, 1.0, r)


func _process(delta: float) -> void:
	if target_radius <= 0.0:
		return
	_elapsed += delta
	var t := clampf(_elapsed / EXPAND_TIME, 0.0, 1.0)
	# Salida rápida y llegada suave: el golpe se siente al nacer
	# y se asienta al alcanzar el borde de su radio.
	var eased := 1.0 - pow(1.0 - t, 3.0)
	_apply_radius(maxf(target_radius * eased, 0.05))
	if _elapsed > EXPAND_TIME:
		var fade := clampf((_elapsed - EXPAND_TIME) / FADE_TIME,
			0.0, 1.0)
		_shell_mat.albedo_color.a = SHELL_ALPHA * (1.0 - fade)
		_ground_mat.albedo_color.a = GROUND_ALPHA * (1.0 - fade)
		_shell_mat.emission_energy_multiplier = 1.6 * (1.0 - fade)
		_ground_mat.emission_energy_multiplier = 1.6 * (1.0 - fade)
	if _elapsed >= EXPAND_TIME + FADE_TIME:
		queue_free()
