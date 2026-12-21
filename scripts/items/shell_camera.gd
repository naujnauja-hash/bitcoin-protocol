class_name ShellCamera
extends Node3D
## Cámara de vigilancia de la cáscara (Etapa 2 del Bloque 001,
## §4.5 del diseño del mapa).
##
## La cámara es un secuaz que no se mueve: vigila un recurso
## (un callejón del Archivo, la tesorería, la aproximación a la
## esclusa, el muelle, la sala de bombas), tiene un ángulo muerto
## conocido — su hueco deliberado — y su información llega SIN
## precisión mágica: cuando su alerta se completa, el Banco va a
## investigar LA POSICIÓN DE LA CÁMARA (un evento en un sitio),
## jamás la posición del jugador. Este sistema nunca entrega la
## posición de nadie que no sea la suya propia.
##
## Reglas aprobadas (§4.5):
##  - Solo en la cáscara: 6 cámaras (J×2, K×2, H×1, I×1). El
##    núcleo no lleva ninguna (tutorial limpio) y L lleva CERO
##    a propósito (la ruta ciega: su precio es ser registrado
##    por sensores y oído, no visto).
##  - Cono visible con barrido: ciclo de 45 s (seno, de un
##    extremo del arco al otro pasando por el centro); el
##    jugador siempre puede leer qué está mirado.
##  - La alerta exige 1,5 s de EXPOSICIÓN CONTINUA dentro del
##    cono: salir del cono (o quedar en ocultación total)
##    reinicia la exposición a cero. La ocultación graduada
##    (0,7 zona oscura · 0,55 mesa) alarga la exposición
##    necesaria, como en la capa del 007: gobierna cámaras,
##    no la visión directa (regla v3, §4.2).
##  - El EMP las apaga 12 s si caen dentro de su radio de 8 m
##    (el pulso del jugador): apagada no ve ni acumula, y su
##    exposición se pierde.
##
## REGLA DE ACTIVACIÓN POR KILLER (Sr. Stone, 2026-12-20,
## DECISIONES-CIERRE-REGLAS-JUGABILIDAD-2026-12-20.md, regla 3
## corregida): las cámaras solo son FUNCIONALES — detectan y
## alertan — en los tramos de THE WATCHER (004–006) y de THE
## TECHNOCRAT (010–012), los únicos con «omnipresencia» de
## cámaras. Con cualquier otro killer — incluido THE BANKER en
## el Bloque 001 — las cámaras son SOLO VISUALES: quedan en el
## nivel como aspecto del edificio, pero no detectan, no
## acumulan sospecha, no alertan y no emiten telemetría. El
## sistema de detección se conserva intacto en código para los
## tramos donde la regla lo hace vivir.
##
## Construcción modular (orden de producción del Bloque 001):
## todos los valores viven AQUÍ; el nivel solo coloca las seis
## cámaras, mueve su ciclo y entrega cada alerta al Banco como
## investigación de la posición de la cámara.

## Ciclo completo de barrido (s), §4.5.
const SWEEP_CYCLE := 45.0
## Amplitud del barrido a cada lado del eje de vigilancia (rad).
const SWEEP_AMPLITUDE := 0.52  # ≈30°
## Semiangulo del cono de visión (rad): cono total ≈48°.
const CONE_HALF_ANGLE := 0.42  # ≈24°
## Alcance del cono (m, distancia plana desde el montaje).
const RANGE := 15.0
## Exposición continua que exige la alerta (s), §4.5.
const EXPOSURE_TO_ALERT := 1.5
## Segundos apagada por un EMP cercano, §4.5.
const EMP_DISABLE_TIME := 12.0
## Radio del EMP que alcanza a la cámara (m), §4.5.
const EMP_RADIUS := 8.0

## EL INTERRUPTOR DE LA REGLA (un solo lugar): los únicos
## killers con cámaras funcionales. Cualquier otro killer —
## «banker» incluido — deja las cámaras en modo solo visual.
const FUNCTIONAL_KILLERS: Array[String] = ["watcher", "technocrat"]


## ¿Las cámaras detectan y alertan en el tramo de `killer_id`?
static func cameras_functional_for(killer_id: String) -> bool:
	return FUNCTIONAL_KILLERS.has(killer_id)

## Las 6 cámaras del Bloque 001 (§4.5): id, montaje (x, y, z),
## punto vigilado (el eje del barrido) y su hueco deliberado.
## J-1/J-2 dejan fuera el callejón central (la zona oscura);
## K-2 deja fuera el rincón de la consola de la esclusa (la
## mesa-escondite); H-1 deja fuera TODA la recepción (el punto
## de MISS BUNNY es zona sin cámaras); I-1 deja fuera el paso
## bajo la pasarela (la zona oscura).
const CAMERAS_001: Array[Dictionary] = [
	{"id": "j_oeste", "mount": Vector3(-40, 3.0, -47),
		"watch": Vector3(-40, 0, -36), "gap": "callejón central de J"},
	{"id": "j_este", "mount": Vector3(40, 3.0, -47),
		"watch": Vector3(40, 0, -36), "gap": "callejón central de J"},
	{"id": "k_tesoreria", "mount": Vector3(51, 3.0, -26),
		"watch": Vector3(40, 0, -20),
		"gap": "tras el marco del portal y la puerta de servicio"},
	{"id": "k_esclusa", "mount": Vector3(51, 3.0, 6),
		"watch": Vector3(38, 0, 0),
		"gap": "el rincón de la consola de la esclusa"},
	{"id": "h_muelle", "mount": Vector3(-20, 3.0, 18),
		"watch": Vector3(-20, 0, 38),
		"gap": "toda la recepción de MISS BUNNY"},
	{"id": "i_bombas", "mount": Vector3(28, 3.0, 18),
		"watch": Vector3(28, 0, 36),
		"gap": "bajo la pasarela de I"},
]

## ¿Es esta cámara funcional? Lo fija el nivel al colocarla,
## según el killer del bloque (cameras_functional_for). Por
## defecto SÍ: el sistema nace intacto y cada nivel apaga la
## función donde la regla manda (p. ej. el 001, con el Banker).
## En modo solo visual (functional = false) la cámara sigue
## barriendo como decoración, pero can_see/observe/apply_emp
## son inertes: nunca ve, nunca acumula, nunca alerta y el
## EMP no tiene nada que apagar en un objeto de utilería.
var functional := true
## Destruida por un disparo (decisión de Sr. Stone, 2026-12-20,
## DECISION-DISPAROS-MUNDO-001): estado PERMANENTE en la partida.
## Una cámara destruida no ve, no acumula, no alerta y no se la
## puede apagar con EMP (ya no hay nada que apagar) — en los
## tramos donde las cámaras detectan (Watcher/Technocrat) es
## una baja real del sistema de vigilancia; en el 001, donde son
## visuales, es el estado del mundo: lo roto, roto queda.
var destroyed := false
## Identificador de la cámara (lo asigna el nivel).
var camera_id := ""
## Punto vigilado: el eje central del barrido.
var watch_point := Vector3.ZERO
## Tiempo de barrido acumulado (s): la fase sale de aquí.
var sweep_time := 0.0
## Exposición continua acumulada del cuerpo ahora en el cono (s).
var exposure := 0.0
## Segundos que le quedan apagada por EMP.
var disabled_left := 0.0
## Alertas completadas por esta cámara.
var alerts_fired := 0
## Posición del último reporte: SIEMPRE la de la propia cámara.
var last_report_position := Vector3.ZERO

signal alert_reported(camera: ShellCamera)

var _eye: MeshInstance3D = null


func _ready() -> void:
	add_to_group("shell_cameras")
	# Blanco válido del disparo (FoundWeapon): el grupo de cosas
	# del mundo que responden a una bala — cámaras y cadenas.
	add_to_group("shootable_world")
	# Marcador funcional mínimo (el aspecto final es la Etapa
	# 5): caja de montaje en alto y un ojo cuyo color dice el
	# estado — verde fósforo en vivo, rojo cuando la exposición
	# sube, gris apagada por EMP. El cono visible en el polvo
	# y el vapor es acabado de la Etapa 5; la lectura funcional
	# (qué vigila cada cámara) ya la dan el ojo y el barrido.
	var housing := MeshInstance3D.new()
	var housing_mesh := BoxMesh.new()
	housing_mesh.size = Vector3(0.5, 0.3, 0.7)
	housing.mesh = housing_mesh
	var housing_mat := StandardMaterial3D.new()
	housing_mat.albedo_color = Color(0.16, 0.17, 0.19)
	housing_mat.metallic = 0.7
	housing_mat.roughness = 0.4
	housing.material_override = housing_mat
	add_child(housing)
	_eye = MeshInstance3D.new()
	var eye_mesh := SphereMesh.new()
	eye_mesh.radius = 0.09
	eye_mesh.height = 0.18
	_eye.mesh = eye_mesh
	_eye.position = Vector3(0, -0.05, 0.35)
	_eye.name = "Eye"
	add_child(_eye)
	_update_eye()


## Eje central del barrido como dirección plana (XZ).
func base_forward() -> Vector2:
	var f := Vector2(watch_point.x - global_position.x,
		watch_point.z - global_position.z)
	return f.normalized() if f.length() > 0.001 else Vector2(0, 1)


## Desplazamiento angular actual del barrido (rad): seno del
## ciclo de 45 s; en t=0 la cámara mira a su eje.
func sweep_offset() -> float:
	return SWEEP_AMPLITUDE * sin(TAU * sweep_time / SWEEP_CYCLE)


## Dirección plana a la que mira la cámara ahora mismo.
func current_forward() -> Vector2:
	return base_forward().rotated(sweep_offset())


## ¿Está la cámara viva? (no apagada por EMP ni destruida).
func is_active() -> bool:
	return disabled_left <= 0.0 and not destroyed


## Un disparo de la PEACEMAKER la alcanza (FoundWeapon llama a
## apply_shot en los blancos del mundo): la cámara queda
## destruida de forma permanente — ojo apagado, carcasa caída —
## y su exposición se pierde. Devuelve si este disparo la mató
## (false si ya estaba destruida: no hay nada más que romper).
func apply_shot() -> bool:
	if destroyed:
		return false
	destroyed = true
	exposure = 0.0
	disabled_left = 0.0
	# La carcasa cae: el cuerpo entero se inclina y el ojo
	# queda muerto (sin emisión) en _update_eye.
	rotation.x = 0.55
	_update_eye()
	return true


## ¿Puede ver a `body_pos` AHORA? Cono actual + alcance +
## sin ocultación total. La ocultación parcial no ciega:
## alarga la exposición (ver observe).
func can_see(body_pos: Vector3, concealment: float) -> bool:
	if destroyed:
		return false
	if not functional:
		return false
	if not is_active():
		return false
	if concealment >= 0.99:
		return false
	var flat := Vector2(body_pos.x - global_position.x,
		body_pos.z - global_position.z)
	if flat.length() > RANGE or flat.length() < 0.001:
		return false
	var ang := absf(current_forward().angle_to(flat.normalized()))
	return ang <= CONE_HALF_ANGLE


## Avanza el ciclo: barrido y temporizador de apagado por EMP.
func tick(delta: float) -> void:
	sweep_time += delta
	if disabled_left > 0.0:
		disabled_left = maxf(disabled_left - delta, 0.0)
	_update_eye()


## Observa un cuerpo durante `delta`. Si está en el cono, la
## exposición CONTINUA suma (más despacio con ocultación
## parcial); si no, vuelve a cero — 1,5 s seguidos o nada.
## Al completarse, la alerta reporta LA POSICIÓN DE LA CÁMARA
## y la exposición se reinicia. Devuelve si alertó ahora.
func observe(delta: float, body_pos: Vector3,
		concealment: float) -> bool:
	if destroyed:
		exposure = 0.0
		return false
	if not functional:
		exposure = 0.0
		return false
	if not can_see(body_pos, concealment):
		exposure = 0.0
		return false
	var rate := 1.0 - clampf(concealment, 0.0, 0.85)
	exposure += delta * rate
	if exposure < EXPOSURE_TO_ALERT:
		return false
	exposure = 0.0
	alerts_fired += 1
	last_report_position = global_position
	alert_reported.emit(self)
	return true


## Un pulso EMP en `emp_pos`: si la cámara cae dentro de su
## radio de 8 m, queda apagada 12 s y pierde la exposición.
## Devuelve si este pulso la apagó.
func apply_emp(emp_pos: Vector3) -> bool:
	if destroyed:
		return false
	if not functional:
		return false
	var flat := Vector2(emp_pos.x - global_position.x,
		emp_pos.z - global_position.z)
	if flat.length() > EMP_RADIUS:
		return false
	disabled_left = EMP_DISABLE_TIME
	exposure = 0.0
	_update_eye()
	return true


func _update_eye() -> void:
	if _eye == null:
		return
	if destroyed:
		# Ojo muerto: negro y sin emisión — se lee roto a simple
		# vista, en cualquier tramo y con cualquier killer.
		var dead := StandardMaterial3D.new()
		dead.albedo_color = Color(0.02, 0.02, 0.02)
		dead.metallic = 0.3
		dead.roughness = 0.9
		_eye.material_override = dead
		return
	var col := Color(0.2, 1.0, 0.4)
	if not functional:
		# Solo visual: ojo tenue y fijo — lente de decoración,
		# sin estados (nunca se enrojece: no hay exposición).
		col = Color(0.30, 0.34, 0.40)
	elif not is_active():
		col = Color(0.35, 0.38, 0.42)
	elif exposure > 0.5:
		col = Color(1.0, 0.15, 0.1)
	var mat := StandardMaterial3D.new()
	mat.albedo_color = col * 0.3
	mat.emission_enabled = true
	mat.emission = col
	mat.emission_energy_multiplier = 2.0
	_eye.material_override = mat
