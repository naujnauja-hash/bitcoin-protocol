extends Node3D
## Dispositivo EMP (GDD §3E y §16).
##
## Defensa principal del jugador: desactiva temporalmente los drones y
## dispositivos electrónicos dentro de su radio — los sensores de suelo
## incluidos (§3E: el EMP afecta a drones Y sensores). NUNCA funciona
## contra el Banco Central (no está en ninguno de los grupos blanco).
##
## Valores de diseño iniciales (a ajustar en balance): 2 cargas, 12 s de
## desactivación, radio 8 m. Las cargas no se recuperan instantáneamente.
##
## Regla del playtest 2026-12-20: sin ningún blanco en rango la
## carga NO se gasta — antes el pulso se consumía contra el aire,
## sin efecto y sin aviso (en el 001, sin drones, era siempre).
##
## Capa visible (DECISION-EMP-ANIMACION-RADIO-2026-12-21, dictada
## por Sr. Stone): al activarse, el pulso se VE en tres capas —
## el aparato en mano reproduce su activación (destello y gesto
## breve), cada blanco muestra el golpe (chispas genéricas y su
## gancho play_emp_hit_visual() si lo tiene) y nace una onda que
## crece hasta emp_radius, el radio real: la onda lee ESTE número,
## su única fuente de verdad. Nada de esta capa cambia las reglas
## de arriba: ni cargas, ni duración, ni blancos.

signal emp_used(charges_left: int)
signal emp_failed_no_charges
signal emp_failed_no_targets

@export var emp_radius := 8.0
@export var disable_duration := 12.0
@export var charges := 2

## Segundos que dura el destello de activación del aparato.
const FLASH_TIME := 0.45
## Altura sobre el origen a la que nace el centro de la onda
## (a la altura del cuerpo, para que se lea en tercera persona).
const WAVE_HEIGHT := 1.0
## Color eléctrico del pulso (el mismo de emp_wave.gd).
const PULSE_COLOR := Color(0.45, 0.85, 1.0)

## La onda visual del último pulso (visible para pruebas).
var last_wave: EmpWave = null

var _flash_remaining := 0.0
var _device_mesh: MeshInstance3D = null
var _device_base_pos := Vector3.ZERO
var _tip_mat: StandardMaterial3D = null
var _flash_light: OmniLight3D = null


func _ready() -> void:
	# El aparato en mano: marcador funcional mínimo (el aspecto
	# final es la Etapa 5) — un cuerpo pequeño junto al jugador,
	# a la altura de la mano, con su punta emisiva y una luz breve
	# que solo se encienden al dispararse el pulso.
	var body := MeshInstance3D.new()
	body.name = "EmpDeviceBody"
	var box := BoxMesh.new()
	box.size = Vector3(0.09, 0.22, 0.16)
	body.mesh = box
	body.position = Vector3(0.3, 1.02, -0.32)
	var body_mat := StandardMaterial3D.new()
	body_mat.albedo_color = Color(0.13, 0.14, 0.16)
	body_mat.metallic = 0.7
	body_mat.roughness = 0.35
	body.material_override = body_mat
	add_child(body)
	_device_mesh = body
	_device_base_pos = body.position
	var tip := MeshInstance3D.new()
	tip.name = "EmpDeviceTip"
	var tip_box := BoxMesh.new()
	tip_box.size = Vector3(0.05, 0.05, 0.05)
	tip.mesh = tip_box
	tip.position = Vector3(0, 0.135, 0)
	_tip_mat = StandardMaterial3D.new()
	_tip_mat.albedo_color = PULSE_COLOR
	_tip_mat.emission_enabled = true
	_tip_mat.emission = PULSE_COLOR
	_tip_mat.emission_energy_multiplier = 0.6
	tip.material_override = _tip_mat
	body.add_child(tip)
	_flash_light = OmniLight3D.new()
	_flash_light.name = "EmpFlashLight"
	_flash_light.light_color = PULSE_COLOR
	_flash_light.omni_range = 3.0
	_flash_light.light_energy = 0.0
	_flash_light.position = _device_base_pos
	add_child(_flash_light)


func _process(delta: float) -> void:
	if _flash_remaining <= 0.0:
		return
	_flash_remaining = maxf(_flash_remaining - delta, 0.0)
	_apply_flash_visual()


## ¿Está el aparato mostrando su activación ahora mismo?
func is_showing_activation() -> bool:
	return _flash_remaining > 0.0


## El destello del aparato: punta emisiva al máximo, luz breve y
## un gesto de retroceso que se asienta en FLASH_TIME segundos.
func _apply_flash_visual() -> void:
	var k := _flash_remaining / FLASH_TIME
	if _tip_mat != null:
		_tip_mat.emission_energy_multiplier = 0.6 + 3.4 * k
	if _flash_light != null:
		_flash_light.light_energy = 2.5 * k
	if _device_mesh != null:
		_device_mesh.scale = Vector3.ONE * (1.0 + 0.3 * k)
		_device_mesh.position = _device_base_pos \
			+ Vector3(0, 0, 0.06 * k)


## Los blancos válidos dentro del radio: el grupo
## "electronic_enemies" (drones) y el grupo "floor_sensors"
## (sensores de suelo). Ambos responden a disable_for().
func targets_in_range() -> Array:
	var found: Array = []
	for group in ["electronic_enemies", "floor_sensors"]:
		for target in get_tree().get_nodes_in_group(group):
			if target is Node3D and target.has_method("disable_for"):
				if global_position.distance_to(
						target.global_position) <= emp_radius:
					found.append(target)
	return found


## Pulsa el EMP: todo blanco en rango recibe
## disable_for(disable_duration). Devuelve true si se gastó
## la carga; sin blancos en rango, no se gasta y devuelve
## false (señal emp_failed_no_targets).
func activate_emp() -> bool:
	if charges <= 0:
		emp_failed_no_charges.emit()
		return false
	var targets := targets_in_range()
	if targets.is_empty():
		emp_failed_no_targets.emit()
		return false
	charges -= 1
	emp_used.emit(charges)
	_play_activation_visuals()
	for target in targets:
		target.disable_for(disable_duration)
		_play_hit_visuals(target)
	return true


## La activación se ve en el aparato y en la onda con el radio
## real — ambas nacen en este mismo instante.
func _play_activation_visuals() -> void:
	_flash_remaining = FLASH_TIME
	_apply_flash_visual()
	_spawn_wave()


## Nace la onda del pulso con emp_radius — el mismo número que
## decide qué se desactiva (fuente única de verdad).
func _spawn_wave() -> void:
	var wave := EmpWave.new()
	wave.name = "EmpWave"
	_visual_host().add_child(wave)
	wave.global_position = global_position \
		+ Vector3(0.0, WAVE_HEIGHT, 0.0)
	wave.begin(emp_radius)
	last_wave = wave


## El golpe se ve en cada blanco: chispas genéricas en su
## posición (valen para cualquier blanco presente o futuro,
## drones incluidos) y su reacción propia si implementa el
## gancho play_emp_hit_visual().
func _play_hit_visuals(target: Node3D) -> void:
	_spawn_hit_sparks(target.global_position + Vector3(0, 0.4, 0))
	if target.has_method("play_emp_hit_visual"):
		target.play_emp_hit_visual()


## Donde viven los efectos del mundo: la escena en curso, para
## que la onda y las chispas queden donde nacieron aunque el
## jugador se mueva; el padre es el recurso si no hay escena.
func _visual_host() -> Node:
	var scene := get_tree().current_scene
	if scene != null:
		return scene
	return get_parent()


## Estallido breve de chispas eléctricas en un punto; se libera
## solo al terminar de emitir.
func _spawn_hit_sparks(pos: Vector3) -> void:
	var sparks := GPUParticles3D.new()
	sparks.name = "EmpHitSparks"
	sparks.amount = 14
	sparks.lifetime = 0.45
	sparks.one_shot = true
	sparks.explosiveness = 0.9
	var proc := ParticleProcessMaterial.new()
	proc.direction = Vector3(0, 1, 0)
	proc.spread = 55.0
	proc.initial_velocity_min = 1.2
	proc.initial_velocity_max = 2.6
	proc.gravity = Vector3(0, -3.5, 0)
	proc.scale_min = 0.6
	proc.scale_max = 1.0
	proc.color = Color(0.6, 0.9, 1.0)
	sparks.process_material = proc
	var dot := SphereMesh.new()
	dot.radius = 0.03
	dot.height = 0.06
	dot.radial_segments = 8
	dot.rings = 4
	var dot_mat := StandardMaterial3D.new()
	dot_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	dot_mat.albedo_color = Color(0.6, 0.9, 1.0)
	dot_mat.emission_enabled = true
	dot_mat.emission = Color(0.6, 0.9, 1.0)
	dot_mat.emission_energy_multiplier = 2.0
	dot.material = dot_mat
	sparks.draw_pass_1 = dot
	_visual_host().add_child(sparks)
	sparks.global_position = pos
	sparks.emitting = true
	sparks.finished.connect(sparks.queue_free)


## Recarga de cargas (la decide el Level Manager / inventario, no es
## instantánea en partida: ver reglas de balance en el GDD).
func add_charges(amount: int) -> void:
	charges = maxi(charges + amount, 0)
