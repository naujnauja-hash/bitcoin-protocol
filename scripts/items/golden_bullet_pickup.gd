class_name GoldenBulletPickup
extends Node3D
## LA BALA DORADA en su escondite — hallazgo ÚNICO del Bloque
## 001 (decisión de Sr. Stone, 2026-12-20,
## DECISION-DISPAROS-MUNDO-001).
##
## Una sola bala, guardada como munición especial separada al
## recogerla (ArsenalSystem): cargada desde la rueda, ciega al
## Banco 7 s — solo la vista — si el disparo lo alcanza. Aquí
## vive solo su CUERPO en el mundo: una caja fuerte menor en el
## fondo de la Tesorería, con la bala expuesta encima.
##
## EL ESCONDITE (coste alto, lógica de escondites del proyecto):
## la Tesorería (Zona K) es el dominio del Banquero — su pierna
## de patrulla recorre la sala por la línea z = −18 y la cámara
## k_tesoreria vigila la aproximación — y la caja está en su
## fondo este, el punto más alejado de la entrada del bloque.
## Llegar cuesta exposición; demorarse a recogerla, más.
##
## LA SEÑAL es la única del proyecto (la misma de las piezas de
## LA HALVIN-GUN): un destello cálido breve — el naranja Bitcoin
## — que SOLO aparece de cerca (< 8 m) y con línea de vista
## real. Sin faros lejanos ni marcadores en pantalla.
##
## La interfaz es la de los recogibles del Arsenal (item_id /
## item_kind / display_name / collected / collect()); el nivel
## la recoge por su propio gancho y entrega la bala al arsenal.

## Posición del escondite en el Bloque 001: fondo este de la
## Tesorería (K), contra el muro, sobre la pierna de patrulla.
const POSITION_001 := Vector3(50.5, 0, -18)
## La señal solo existe de cerca (m): la gramática única.
const GLINT_RANGE := 8.0
## El naranja Bitcoin de la señal: el único color cálido del
## mundo físico (el mismo de HalvinPiece.GLINT_COLOR).
const GLINT_COLOR := Color(1.0, 0.55, 0.1)
## Periodo del pulso de la señal (s) y su pico de emisión.
const GLINT_PERIOD := 2.4
const GLINT_PEAK := 1.6
## Altura del ojo del jugador para el rayo de línea de vista.
const EYE_HEIGHT := 1.6

## Interfaz de recogible del Arsenal (espejo de pickup_item.gd).
var item_id := "bala_dorada"
var item_kind := "golden_bullet"
var display_name := "LA BALA DORADA"
var collected := false

var _bullet_mat: StandardMaterial3D = null
var _safe_body: StaticBody3D = null
var _time := 0.0


func _ready() -> void:
	_build_safe()


## Recogida definitiva, como todo recogible del Arsenal: no
## reaparece en la misma partida.
func collect() -> bool:
	if collected:
		return false
	collected = true
	visible = false
	return true


## El punto que se mira para la señal: la bala sobre la caja —
## nunca el origen en el suelo.
func sight_point() -> Vector3:
	return global_position + Vector3(0, 0.92, 0)


## Intensidad actual del destello (para las pruebas).
func glint_energy() -> float:
	if _bullet_mat == null:
		return 0.0
	return _bullet_mat.emission_energy_multiplier


## Ciclo del cuerpo (lo mueve el nivel): el pulso de la señal
## por distancia y línea de vista, con la cadencia de la casa.
func tick(delta: float, player: Node3D) -> void:
	_time += delta
	if collected or player == null or _bullet_mat == null:
		return
	var ppos := player.global_position
	if ppos.distance_to(global_position) > GLINT_RANGE:
		_bullet_mat.emission_energy_multiplier = 0.0
		return
	if not _has_line_of_sight(player):
		_bullet_mat.emission_energy_multiplier = 0.0
		return
	var phase := fmod(_time, GLINT_PERIOD) / GLINT_PERIOD
	_bullet_mat.emission_energy_multiplier = pow(
		maxf(0.0, sin(phase * TAU)), 3.0) * GLINT_PEAK


## Línea de visión real: un rayo del ojo del jugador a la bala
## contra el mundo estático (capa 1), excluyendo al jugador y
## a la propia caja fuerte — sin magia.
func _has_line_of_sight(player: Node3D) -> bool:
	var space := get_world_3d().direct_space_state
	if space == null:
		return false
	var from := player.global_position + Vector3(0, EYE_HEIGHT, 0)
	var query := PhysicsRayQueryParameters3D.create(
		from, sight_point(), 1)
	var excluded: Array[RID] = []
	if player is CollisionObject3D:
		excluded.append((player as CollisionObject3D).get_rid())
	if _safe_body != null:
		excluded.append(_safe_body.get_rid())
	query.exclude = excluded
	var hit := space.intersect_ray(query)
	return hit.is_empty()


# --- La caja fuerte menor (funcional; el vestido es la 5) -----

func _build_safe() -> void:
	var steel := StandardMaterial3D.new()
	steel.albedo_color = Color(0.13, 0.13, 0.15)
	steel.metallic = 0.8
	steel.roughness = 0.35
	_safe_body = StaticBody3D.new()
	_safe_body.collision_layer = 1  # mundo_estatico, como el nivel
	_safe_body.collision_mask = 0
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(0.8, 0.8, 0.8)
	shape.shape = box
	shape.position = Vector3(0, 0.4, 0)
	_safe_body.add_child(shape)
	var shell := MeshInstance3D.new()
	var shell_mesh := BoxMesh.new()
	shell_mesh.size = Vector3(0.8, 0.8, 0.8)
	shell.mesh = shell_mesh
	shell.material_override = steel
	shell.position = Vector3(0, 0.4, 0)
	_safe_body.add_child(shell)
	add_child(_safe_body)
	# La bala expuesta sobre la caja: oro FRÍO (el metal noble),
	# con la emisión cálida de la señal dormida hasta que el
	# sistema la pulse de cerca.
	_bullet_mat = StandardMaterial3D.new()
	_bullet_mat.albedo_color = Color(0.72, 0.55, 0.2)
	_bullet_mat.metallic = 0.95
	_bullet_mat.roughness = 0.25
	_bullet_mat.emission_enabled = true
	_bullet_mat.emission = GLINT_COLOR
	_bullet_mat.emission_energy_multiplier = 0.0
	var bullet := MeshInstance3D.new()
	var bm := CylinderMesh.new()
	bm.top_radius = 0.035
	bm.bottom_radius = 0.05
	bm.height = 0.16
	bullet.mesh = bm
	bullet.material_override = _bullet_mat
	bullet.position = Vector3(0, 0.88, 0)
	add_child(bullet)
