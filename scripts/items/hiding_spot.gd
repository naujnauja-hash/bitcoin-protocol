class_name HidingSpot
extends Node3D
## Escondite (GDD §3G): armario, bajo mesa o zona oscura.
##
## Cada tipo ofrece una ocultación distinta (concealment 0..1):
## - locker (armario): ocultación total (1.0) — nadie puede verte dentro,
##   pero es un punto fijo que el Threat Director registra como hábito.
## - desk (bajo mesa): acceso rápido, ocultación parcial (0.55) frente
##   a cámaras, auditores y demás sensores que leen la ocultación.
## - dark_zone (zona oscura): ocultación media (0.7), sin punto de entrada
##   fijo más allá de estar dentro de su radio.
##
## Regla de visión (corrección 2026-12-19): frente a la VISIÓN directa
## del Banco Central y de los drones, un jugador escondido no es
## visible en NINGÚN escondite — esconderse rompe la detección visual
## (antes la mesa y la zona oscura solo acortaban la distancia de
## visión y el enemigo "veía a través" al pasar por delante). El grado
## de ocultación sigue mandando donde el diseño lo pide: cámaras,
## auditores y la sentencia leen la ocultación efectiva, y encontrar
## al jugador escondido exige búsqueda física (inspección del
## escondite en SEARCH, flush del Hunter), nunca visión.
##
## La percepción enemiga lee `concealment` a través del jugador
## (player.hiding_concealment) — nunca al revés: el escondite no conoce
## la posición de nadie, solo describe su protección.

@export var spot_id := ""
@export var spot_type := "locker"
## Posición a la que se mueve el jugador al esconderse (offset local).
@export var hide_offset := Vector3.ZERO
## Posición a la que sale el jugador al abandonar el escondite.
@export var exit_offset := Vector3(0, 0, 1.6)

## --- Puertas animadas (dictado de Sr. Stone, 2026-12-20) --------
## Los escondites DE PUERTAS (armarios y taquillas del Bloque 001)
## abren y cierran sus hojas cuando el jugador entra y sale, como
## en Dead by Daylight. La propiedad es del escondite y es
## explícita: la declara el constructor del nivel (los «locker»
## del 001) y la escena la guarda. Los escondites sin mueble de
## puertas (bajo mesa, zonas oscuras, sombras de racks) quedan con
## has_doors = false y no cambian en nada.
## La animación es ceremonia visual: el estado del jugador
## (posición y ocultación) se aplica en el mismo frame de siempre
## — ningún tiempo de juego aprobado depende de las hojas.
@export var has_doors := false
## Ángulo total de apertura de cada hoja, en grados.
@export var door_open_angle_deg := 105.0
## Segundos de cada giro (abrir y cerrar tardan lo mismo).
@export var door_swing_time := 0.45
## Pausa con las puertas abiertas antes de cerrar.
@export var door_hold_time := 0.10

## Geometría de las hojas: casa con la caja del armario que
## construye el nivel (1,3 × 2,5 × 0,9, frente en z = +0,45).
## El plano de las hojas va un poco por delante (z = 0,50) para
## no rozar las rendijas de ventilación del frente al girar.
const DOOR_PLANE_Z := 0.50
const DOOR_HALF_WIDTH := 0.65
const DOOR_LEAF_WIDTH := 0.63
const DOOR_LEAF_HEIGHT := 2.34
const DOOR_LEAF_CENTER_Y := 1.22
const DOOR_LEAF_THICKNESS := 0.03

## 0 = cerradas, 1 = abiertas del todo. Lo mueve el tween del
## ciclo y lo leen las pruebas para medir la animación.
var door_open_fraction := 0.0

var _hinge_l: Node3D = null
var _hinge_r: Node3D = null
var _door_tween: Tween = null


static func concealment_for(type: String) -> float:
	match type:
		"locker":
			return 1.0
		"desk":
			return 0.55
		"dark_zone":
			return 0.7
	return 0.0


static func display_name_for(type: String) -> String:
	match type:
		"locker":
			return "Armario"
		"desk":
			return "Bajo la mesa"
		"dark_zone":
			return "Zona oscura"
	return "Escondite"


func _ready() -> void:
	add_to_group("hiding_spots")
	if spot_id == "":
		spot_id = name
	if has_doors:
		_build_doors()


## Construye las dos hojas con su bisagra en los bordes del
## hueco frontal del armario. Cada hoja lleva sus rendijas de
## ventilación tenues (la marca visual del armario, que en la
## caja quedan detrás de las hojas cerradas) y su tirador.
func _build_doors() -> void:
	var metal := StandardMaterial3D.new()
	metal.albedo_color = Color(0.09, 0.1, 0.12)
	metal.metallic = 0.6
	metal.roughness = 0.5
	_hinge_l = _build_leaf(-1.0, metal)
	_hinge_r = _build_leaf(1.0, metal)
	_apply_doors()


func _build_leaf(side: float, metal: Material) -> Node3D:
	var hinge := Node3D.new()
	hinge.name = "DoorHingeL" if side < 0.0 else "DoorHingeR"
	hinge.position = Vector3(side * DOOR_HALF_WIDTH, 0, DOOR_PLANE_Z)
	add_child(hinge)
	var leaf := MeshInstance3D.new()
	leaf.name = "DoorLeaf"
	var box := BoxMesh.new()
	box.size = Vector3(DOOR_LEAF_WIDTH, DOOR_LEAF_HEIGHT, DOOR_LEAF_THICKNESS)
	leaf.mesh = box
	leaf.material_override = metal
	# La hoja cuelga de la bisagra hacia el centro del hueco.
	leaf.position = Vector3(-side * DOOR_LEAF_WIDTH * 0.5, DOOR_LEAF_CENTER_Y, 0)
	hinge.add_child(leaf)
	var vent := StandardMaterial3D.new()
	vent.albedo_color = Color(0.02, 0.05, 0.08)
	vent.emission_enabled = true
	vent.emission = Color(0.3, 0.6, 0.9)
	vent.emission_energy_multiplier = 1.0
	for vy in [2.0, 1.85]:
		var strip := MeshInstance3D.new()
		strip.name = "DoorVent"
		var sbox := BoxMesh.new()
		sbox.size = Vector3(0.4, 0.06, 0.012)
		strip.mesh = sbox
		strip.material_override = vent
		strip.position = Vector3(-side * DOOR_LEAF_WIDTH * 0.5, vy,
			DOOR_LEAF_THICKNESS * 0.5 + 0.006)
		hinge.add_child(strip)
	var handle := MeshInstance3D.new()
	handle.name = "DoorHandle"
	var hbox := BoxMesh.new()
	hbox.size = Vector3(0.04, 0.18, 0.03)
	handle.mesh = hbox
	handle.material_override = metal
	handle.position = Vector3(-side * (DOOR_LEAF_WIDTH - 0.07), 1.15,
		DOOR_LEAF_THICKNESS * 0.5 + 0.015)
	hinge.add_child(handle)
	return hinge


func _apply_doors() -> void:
	var a := deg_to_rad(door_open_angle_deg) * door_open_fraction
	if _hinge_l != null:
		_hinge_l.rotation.y = -a
	if _hinge_r != null:
		_hinge_r.rotation.y = a


func _set_door_fraction(f: float) -> void:
	door_open_fraction = clampf(f, 0.0, 1.0)
	_apply_doors()


## Ciclo completo de las puertas: abren (door_swing_time),
## aguantan abiertas (door_hold_time) y cierran (door_swing_time).
## Lo dispara el nivel al entrar y al salir del escondite; no
## bloquea nada: el estado del jugador ya se aplicó.
func play_door_cycle() -> void:
	if not has_doors:
		return
	if _door_tween != null and _door_tween.is_valid():
		_door_tween.kill()
	_door_tween = create_tween()
	_door_tween.tween_method(_set_door_fraction, door_open_fraction, 1.0,
		door_swing_time)
	_door_tween.tween_interval(door_hold_time)
	_door_tween.tween_method(_set_door_fraction, 1.0, 0.0, door_swing_time)


## Ángulo actual de las hojas en grados (0 = cerradas).
func door_angle_deg() -> float:
	return door_open_angle_deg * door_open_fraction


func is_door_animating() -> bool:
	return _door_tween != null and _door_tween.is_running()


func concealment() -> float:
	return concealment_for(spot_type)


func display_name() -> String:
	return display_name_for(spot_type)


func hide_position() -> Vector3:
	return global_position + hide_offset


func exit_position() -> Vector3:
	# Arreglo del playtest 2026-12-20: el offset de salida se
	# rota con la orientación del escondite. Antes se sumaba en
	# ejes globales: en un escondite girado contra un muro, la
	# salida depositaba al jugador dentro del muro o detrás de
	# él, y la despenetración lo expulsaba a cualquier lado —
	# una de las vías del «traspasa paredes».
	return global_position + global_transform.basis * exit_offset
