class_name HalvinPiece
extends Node3D
## El cuerpo de UNA pieza de LA HALVIN-GUN en su escondite —
## Etapa 4 del Bloque 001 (PROPUESTA-ESCONDITES-5-PIEZAS aprobada
## por Sr. Stone, 2026-12-20; estudio ESTUDIO-LOGICA-ESCONDITES).
##
## Cada cuerpo es el mueble del escondite (banco, armario
## eléctrico, caja de control, fila de casilleros, caja de
## maquinaria embargada) con la pieza encima o en su frente. El
## mueble es el marcador funcional mínimo — el aspecto final es
## la Etapa 5 — y lleva colisión para que el escondite sea un
## sitio del mundo, no un fantasma atravesable.
##
## La interfaz es la de los recogibles del Arsenal
## (pickup_item.gd): item_id / item_kind / display_name /
## collected / collect(). El cuerpo entra en el grupo «pickups»
## para que el flujo común del nivel lo encuentre; el registro
## de estados (sin ver / vista / recogida) y LA SEÑAL viven en
## el sistema HalvinPieces, que es quien crea estos cuerpos.
##
## LA SEÑAL (una sola, la enseña la pieza 1): un destello cálido
## breve — el naranja Bitcoin, el único color cálido del mundo
## físico — que SOLO aparece de cerca (< 8 m). Sin faros lejanos
## ni marcadores en pantalla: el material de la pieza nace con
## la emisión a cero y el sistema la pulsa por distancia.

## El naranja Bitcoin de la señal: el mismo de la luz de la
## salida y de la extracción (1.0, 0.55, 0.1) — un solo color
## cálido reservado en todo el juego.
const GLINT_COLOR := Color(1.0, 0.55, 0.1)

## Interfaz de recogible del Arsenal (espejo de pickup_item.gd).
var item_id := ""
var item_kind := "component"
var display_name := ""
var collected := false

## Id de la pieza (el del componente en Frankenstein.COMPONENTS).
var piece_id := ""
## Etiqueta de zona para el registro («vista en…»).
var zone_label := ""
## Tipo de mueble del escondite: bench | cabinet | control |
## lockers | crate. Lo fija el sistema antes de entrar en escena.
var prop_kind := "crate"

var _piece_mat: StandardMaterial3D = null
## La malla de la pieza misma (lo único que desaparece al
## recogerla; el mueble y su colisión permanecen en el mundo).
var _piece_mesh: MeshInstance3D = null
## Posición local de la pieza sobre su mueble: el punto que el
## sistema mira para decidir «vista» (fuera del volumen del
## mueble, para que el rayo no lo corte el propio escondite).
var _piece_offset := Vector3(0, 0.6, 0)


func _ready() -> void:
	add_to_group("pickups")
	_build_prop()


## Recogida definitiva, como todo recogible del Arsenal: no
## reaparece en la misma partida.
##
## Arreglo del playtest 2026-12-20: al recoger desaparece
## SOLO la pieza. Antes se ocultaba el cuerpo entero y con él
## el mueble completo del escondite (el banco, el armario, la
## fila de casilleros…) y su colisión — el jugador recogía un
## objeto y veía desaparecer media sala. El mueble es un sitio
## del mundo: permanece, con su colisión.
func collect() -> bool:
	if collected:
		return false
	collected = true
	if _piece_mesh != null:
		_piece_mesh.visible = false
	return true


## ¿Sigue visible la pieza sobre el mueble? (Para las pruebas
## y el sistema: tras recogerla, no; el mueble, sí.)
func piece_visible() -> bool:
	return _piece_mesh != null and _piece_mesh.visible


## El punto que el sistema mira para decidir «vista»: el centro
## de la pieza, sobre el mueble — nunca el origen en el suelo.
func sight_point() -> Vector3:
	return global_position + _piece_offset


## Intensidad del destello (0 = señal apagada). La decide el
## sistema por distancia; el cuerpo solo la aplica.
func set_glint(energy: float) -> void:
	if _piece_mat != null:
		_piece_mat.emission_energy_multiplier = energy


## La intensidad actual del destello (para las pruebas).
func glint_energy() -> float:
	if _piece_mat == null:
		return 0.0
	return _piece_mat.emission_energy_multiplier


# --- El mueble del escondite (funcional; el vestido es la 5) --

func _mat(color: Color, metallic := 0.0, roughness := 0.8) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.metallic = metallic
	m.roughness = roughness
	return m


func _solid_box(size: Vector3, pos: Vector3, mat: Material) -> void:
	var body := StaticBody3D.new()
	body.collision_layer = 1  # mundo_estatico, como el resto del nivel
	body.collision_mask = 0
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	body.add_child(shape)
	var mesh := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mesh.mesh = bm
	mesh.material_override = mat
	body.add_child(mesh)
	body.position = pos
	add_child(body)


func _visual_box(size: Vector3, pos: Vector3, mat: Material,
		rot_y := 0.0) -> MeshInstance3D:
	var mesh := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mesh.mesh = bm
	mesh.material_override = mat
	mesh.position = pos
	mesh.rotation.y = rot_y
	add_child(mesh)
	return mesh


func _build_prop() -> void:
	var metal := _mat(Color(0.32, 0.33, 0.36), 0.6, 0.5)
	var dark := _mat(Color(0.16, 0.16, 0.18), 0.2, 0.85)
	var wood := _mat(Color(0.35, 0.24, 0.14), 0.0, 0.9)
	var piece_pos := Vector3(0, 0.6, 0)
	match prop_kind:
		"bench":
			# El banco del taller de la Zona C: bloque de trabajo
			# con la Estructura encima, a la vista de la ruta.
			_solid_box(Vector3(1.7, 0.9, 0.8), Vector3(0, 0.45, 0), wood)
			piece_pos = Vector3(0, 1.02, 0)
		"cabinet":
			# El armario eléctrico del fondo de la Zona D.
			_solid_box(Vector3(1.1, 1.9, 0.5), Vector3(0, 0.95, 0), metal)
			piece_pos = Vector3(0, 1.1, 0.3)
		"control":
			# La caja de control sellada del cuarto de bombas (I).
			_solid_box(Vector3(0.9, 1.5, 0.45), Vector3(0, 0.75, 0), metal)
			piece_pos = Vector3(0, 1.0, 0.27)
		"lockers":
			# La fila de casilleros técnicos de la espina (L): el
			# del centro va entreabierto, con su orden de trabajo
			# colgando — la anomalía ES la pista (sin destello
			# lejano que la delate).
			for dz in [-1.3, 0.0, 1.3]:
				_solid_box(Vector3(0.5, 2.0, 1.1),
					Vector3(-0.8, 1.0, dz), metal)
			# La puerta entreabierta del casillero central y la
			# orden de trabajo (una tarjeta clara sobre la puerta).
			_visual_box(Vector3(0.04, 1.8, 0.95),
				Vector3(-0.28, 0.95, 0.35), dark, 0.55)
			_visual_box(Vector3(0.02, 0.24, 0.17),
				Vector3(-0.13, 1.35, 0.52),
				_mat(Color(0.75, 0.72, 0.62), 0.0, 0.9), 0.55)
			piece_pos = Vector3(0.05, 1.0, 0)
		_:  # "crate"
			# La caja de maquinaria embargada de la sala del
			# Ledger (J): colateral incautado del Archivo.
			_solid_box(Vector3(1.2, 1.0, 1.2), Vector3(0, 0.5, 0), dark)
			piece_pos = Vector3(0, 1.12, 0)
	# La pieza misma: metal frío que SOLO se enciende con el
	# destello cálido de la señal cuando el sistema lo manda.
	_piece_mat = StandardMaterial3D.new()
	_piece_mat.albedo_color = Color(0.28, 0.27, 0.3)
	_piece_mat.metallic = 0.7
	_piece_mat.roughness = 0.4
	_piece_mat.emission_enabled = true
	_piece_mat.emission = GLINT_COLOR
	_piece_mat.emission_energy_multiplier = 0.0
	var piece := MeshInstance3D.new()
	var pm := BoxMesh.new()
	pm.size = Vector3(0.34, 0.22, 0.34)
	piece.mesh = pm
	piece.material_override = _piece_mat
	piece.position = piece_pos
	_piece_offset = piece_pos
	_piece_mesh = piece
	add_child(piece)
