extends Node
## CONSTRUCTOR DE LA ZONA H — Etapa 1 del Bloque 001 (LA BÓVEDA DE
## LOS DEUDORES), primera zona de la cáscara según
## DISENO-MAPA-BLOQUE-001-2026-12-19.md §3.3/§3.4/§4.7.
##
## Genera la escena FUENTE con bloques Cyclops 1.0.2 (el mismo camino
## de datos del editor, verificado en EVALUACION-CYCLOPS-2026-12-19.md:
## ConvexVolume.init_block -> to_convex_block_data -> CyclopsBlock) y
## la guarda en scenes/levels/zone_h_cyclops.tscn. La escena que el
## nivel instancia es la CONVERTIDA a malla estándar por
## tools/convert_zone_h.gd (zone_h.tscn): el nivel terminado no
## depende del addon en tiempo de ejecución.
##
##   godot --headless --path . res://tools/build_zone_h.tscn
##
## Geometría (coordenadas del mundo, las del diseño): H ocupa
## x en [-52, 6], z en [16.5, 48] (58 x 31,5 m, ~1.827 m2). Muros de
## 12 m y 1 m de grosor con la convención del núcleo (el suelo llega
## hasta la cara interior del muro; el muro se centra 0,5 m más allá).
## Las fronteras con L (norte) y con I (este) nacen SÓLIDAS: sus
## vanos enumerados (L<->H en x=-40; H<->I en z=20 y z=42) se abren
## en la sesión que construya cada zona vecina, para que el nivel
## nunca tenga un hueco al vacío. Las aperturas de H hacia el NÚCLEO
## (A<->H y C<->H) viven en tools/build_level.gd, que es quien
## segmenta los muros del núcleo.

const OUT_PATH := "res://scenes/levels/zone_h_cyclops.tscn"

# Vestido de la Zona H (Etapa 5, entrada vestida 2026-12-20): los
# materiales planos originales (roughness 0.85) se sustituyen por los
# PBR procedurales de assets/materials/muelle/ (los de la calibración
# aprobada), compartidos como recursos: un solo lugar para el acabado
# de la zona. La geometría no cambia; solo el material de cada bloque.
const MAT_SUELO := "res://assets/materials/muelle/mat_suelo_humedo.tres"
const MAT_HORMIGON := "res://assets/materials/muelle/mat_hormigon_frio.tres"
const MAT_CAJA := "res://assets/materials/muelle/mat_caja_industrial.tres"

var _mat_floor: Material
var _mat_concrete: Material
var _mat_pillar: Material


func _block(parent: Node3D, bname: String, bounds: AABB, mat: Material) -> void:
	var block: CyclopsBlock = CyclopsBlock.new()
	block.name = bname
	parent.add_child(block)
	block.owner = parent
	block.collision_layer = 1  # mundo_estatico, como el cuerpo World del núcleo
	block.collision_mask = 0
	var vol: ConvexVolume = ConvexVolume.new()
	vol.init_block(bounds, Transform2D.IDENTITY, 0)
	vol.translate(-bounds.position)
	block.materials.append(mat)
	block.block_data = vol.to_convex_block_data()
	block.global_transform = Transform3D(Basis(), bounds.position)


func _ready() -> void:
	_mat_floor = load(MAT_SUELO)
	_mat_concrete = load(MAT_HORMIGON)
	_mat_pillar = load(MAT_CAJA)

	var root := Node3D.new()
	root.name = "ZoneH"
	add_child(root)

	# Suelos (techo del bloque en y=0, como los suelos del núcleo).
	_block(root, "SueloOeste", AABB(Vector3(-52, -1, 16), Vector3(48, 1, 32)), _mat_floor)
	_block(root, "SueloEste", AABB(Vector3(4, -1, 16), Vector3(1.5, 1, 32)), _mat_floor)
	# El suelo sur arranca en z=32 (no 33): bajo la desembocadura
	# A<->H no puede quedar hueco — el suelo del corredor llega a
	# z=32 y el muro segmentado ocupa z en [32,33]; esta franja
	# cubre el paso y queda oculta bajo los tramos del muro.
	_block(root, "SueloSur", AABB(Vector3(-4, -1, 32), Vector3(8, 1, 16)), _mat_floor)

	# Muros perimetrales (12 m, grosor 1).
	_block(root, "MuroSur", AABB(Vector3(-52.5, 0, 48), Vector3(59, 12, 1)), _mat_concrete)
	_block(root, "MuroOeste", AABB(Vector3(-53, 0, 16), Vector3(1, 12, 33)), _mat_concrete)
	# Frontera con L: nacio solida en la sesion de H; la sesion de
	# la Zona L la segmenta con el paso L<->H del diseno (DISENO
	# §3.5: paso SO en x~-40, vano de 4 m x 3,2 m con dintel).
	_block(root, "MuroNorteLOeste", AABB(Vector3(-52, 0, 16), Vector3(10, 12, 1)), _mat_concrete)
	_block(root, "DintelNorteL", AABB(Vector3(-42, 3.2, 16), Vector3(4, 8.8, 1)), _mat_concrete)
	_block(root, "MuroNorteLEste", AABB(Vector3(-38, 0, 16), Vector3(10, 12, 1)), _mat_concrete)
	# Frontera con I: nacio solida en la sesion de H; la sesion de la
	# Zona I la segmenta con las dos puertas del diseno (DISENO §3.5:
	# galeria z~20 y muelle z~42, vanos de 4 m x 3,2 m con dintel).
	_block(root, "MuroEsteINorte", AABB(Vector3(5.5, 0, 16), Vector3(1, 12, 2)), _mat_concrete)
	_block(root, "DintelEsteIGaleria", AABB(Vector3(5.5, 3.2, 18), Vector3(1, 8.8, 4)), _mat_concrete)
	_block(root, "MuroEsteICentro", AABB(Vector3(5.5, 0, 22), Vector3(1, 12, 18)), _mat_concrete)
	_block(root, "DintelEsteIMuelle", AABB(Vector3(5.5, 3.2, 40), Vector3(1, 8.8, 4)), _mat_concrete)
	_block(root, "MuroEsteISur", AABB(Vector3(5.5, 0, 44), Vector3(1, 12, 5)), _mat_concrete)

	# Tabique del muelle (z=37): separa el muelle (sur) de la
	# recepción y la galería (norte). Huecos: la puerta de
	# persecución de la galería (x en [-30,-24]; el nodo de la puerta
	# lo coloca build_level.gd) y la boca central del muelle
	# (x en [-5,5,5]: el spawn ve a MISS BUNNY a traves de ella).
	_block(root, "TabiqueMuelleOeste", AABB(Vector3(-52, 0, 36.5), Vector3(22, 12, 1)), _mat_concrete)
	_block(root, "TabiqueMuelleCentro", AABB(Vector3(-24, 0, 36.5), Vector3(19, 12, 1)), _mat_concrete)

	# Tabique de la galería suroeste (x=-16): separa la galería de
	# la recepción; el hueco z en [26,31] es el paso del rack R4
	# (su bloque físico lo coloca build_level.gd).
	_block(root, "TabiqueGaleriaNorte", AABB(Vector3(-16.5, 0, 17), Vector3(1, 12, 9)), _mat_concrete)
	_block(root, "TabiqueGaleriaSur", AABB(Vector3(-16.5, 0, 31), Vector3(1, 12, 6)), _mat_concrete)

	# Vigas de techo, en el lenguaje del salón (luces del muelle y
	# de la recepción cuelgan de ellas; las pone build_level.gd).
	_block(root, "VigaMuelle", AABB(Vector3(-52, 11.5, 41), Vector3(58, 1.5, 3)), _mat_concrete)
	_block(root, "VigaRecepcion", AABB(Vector3(-12, 11.5, 20), Vector3(3, 1.5, 16)), _mat_concrete)

	# Pila de cajas del muelle: el obstáculo de loop de H (DISENO
	# §4.4), al oeste del spawn y lejos de las taquillas (-30, 44).
	_block(root, "CajaMuelle1", AABB(Vector3(-40, 0, 41.5), Vector3(3, 1.6, 3)), _mat_pillar)
	_block(root, "CajaMuelle2", AABB(Vector3(-36.8, 0, 42), Vector3(2.2, 1.1, 2.2)), _mat_pillar)
	_block(root, "CajaMuelle3", AABB(Vector3(-39, 1.6, 42), Vector3(2, 1, 2)), _mat_pillar)

	var ps := PackedScene.new()
	var err := ps.pack(root)
	if err == OK:
		err = ResourceSaver.save(ps, OUT_PATH)
	print("ZONE_H BUILD err=", err, " bloques=", root.get_child_count(), " -> ", OUT_PATH)
	get_tree().quit(0 if err == OK else 1)
