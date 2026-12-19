extends Node
## CONSTRUCTOR DE LA ZONA I — Etapa 1 del Bloque 001 (LA BÓVEDA DE
## LOS DEUDORES), segunda zona de la cáscara según
## DISENO-MAPA-BLOQUE-001-2026-12-19.md §3.3/§3.4/§4.2/§4.6.
##
## Mismo camino que la Zona H: genera la escena FUENTE con bloques
## Cyclops 1.0.2 y la guarda en scenes/levels/zone_i_cyclops.tscn.
## La escena que el nivel instancia es la CONVERTIDA a malla
## estándar por tools/convert_zone_i.gd (zone_i.tscn).
##
##   godot --headless --path . res://tools/build_zone_i.tscn
##
## Geometría (coordenadas del mundo, las del diseño): I ocupa
## x en [6, 52], z en [16.5, 48] (46 x 31,5 m, ~1.449 m2): la banda
## sur, mitad este. Subdivisiones del diseño: el vaso de la cisterna
## (la losa abierta), el cuarto de bombas (esquina noroeste, con el
## armario de DISENO §4.2 en (+12, 19)) y la pasarela elevada sobre
## el vaso (su zona oscura queda debajo, en (+30, 36)).
## Las aperturas de esta sesión:
## - H<->I: las dos puertas del diseño (galería z~20 y muelle z~42)
##   se abren segmentando el MuroEsteI de la Zona H (ver
##   tools/build_zone_h.gd, cambiado en esta misma sesión).
## - E<->I: el vano abierto x=+20 del muro sur del núcleo se abre
##   segmentando ese muro en tools/build_level.gd.
## - K<->I: el paso SE (x~+40) queda segmentado en el muro norte
##   propio de I, con su dintel, pero SELLADO por la compuerta
##   (DISENO §4.4) mientras K no exista — la doctrina de la sesión
##   de H: ningún vano a una zona sin construir queda abierto al
##   vacío. La sesión de K retira el bloque CompuertaKI y camina el
##   paso. El suelo de I llega hasta z=16 para que, al abrirse, el
##   paso no tenga hueco bajo el dintel.

const OUT_PATH := "res://scenes/levels/zone_i_cyclops.tscn"

var _mat_floor: StandardMaterial3D
var _mat_concrete: StandardMaterial3D
var _mat_pillar: StandardMaterial3D


func _mat(color: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = 0.85
	return m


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
	# La misma paleta del constructor del núcleo (build_level.gd).
	_mat_floor = _mat(Color(0.10, 0.10, 0.12))
	_mat_concrete = _mat(Color(0.16, 0.16, 0.18))
	_mat_pillar = _mat(Color(0.13, 0.13, 0.15))

	var root := Node3D.new()
	root.name = "ZoneI"
	add_child(root)

	# Suelo del vaso (techo del bloque en y=0, como los suelos del
	# núcleo; arranca en z=16 para cubrir el paso K<->I y en x=5.5
	# para cubrir la franja bajo las puertas H<->I: el suelo de H
	# llega a x=5.5 y sin esta franja quedaba una ranura de 0,5 m
	# bajo ambos vanos — la lección de la Zona H: ningún vano sin
	# suelo bajo el dintel; la franja queda oculta bajo el muro).
	_block(root, "SueloVaso", AABB(Vector3(5.5, -1, 16), Vector3(46.5, 1, 32)), _mat_floor)

	# Muros perimetrales (12 m, grosor 1).
	_block(root, "MuroSur", AABB(Vector3(5.5, 0, 48), Vector3(47, 12, 1)), _mat_concrete)
	_block(root, "MuroEste", AABB(Vector3(52, 0, 16), Vector3(1, 12, 33)), _mat_concrete)
	# Frontera norte con K (x en [28.5, 52]; el tramo x en [6, 28.5]
	# es el muro sur del núcleo, que build_level.gd segmenta para el
	# vano E<->I): paso K<->I en x en [38, 42] con su dintel.
	_block(root, "MuroNorteKOeste", AABB(Vector3(28.5, 0, 16), Vector3(9.5, 12, 1)), _mat_concrete)
	_block(root, "MuroNorteKEste", AABB(Vector3(42, 0, 16), Vector3(10, 12, 1)), _mat_concrete)
	_block(root, "DintelNorteK", AABB(Vector3(38, 3.2, 16), Vector3(4, 8.8, 1)), _mat_concrete)
	# La compuerta de I (DISENO §4.4): sella el paso K<->I mientras
	# K no existe. La sesión de K retira SOLO este bloque.
	_block(root, "CompuertaKI", AABB(Vector3(38, 0, 16), Vector3(4, 3.2, 1)), _mat_concrete)

	# Cuarto de bombas (esquina noroeste): tabique sur en z=23.5 con
	# puerta en x en [13, 15] y tabique este en x=17.5. Dentro va el
	# armario (+12, 19) de DISENO §4.2 (lo coloca build_level.gd).
	_block(root, "TabiqueBombasSurOeste", AABB(Vector3(6, 0, 23.5), Vector3(7, 12, 1)), _mat_concrete)
	_block(root, "TabiqueBombasSurEste", AABB(Vector3(15, 0, 23.5), Vector3(3, 12, 1)), _mat_concrete)
	_block(root, "TabiqueBombasEste", AABB(Vector3(17.5, 0, 16), Vector3(1, 12, 8)), _mat_concrete)

	# Pasarela elevada sobre el vaso: losa a y en [2.7, 3.0] sobre
	# cuatro pilares; bajo ella (y=0) queda la zona oscura (+30, 36).
	# El hueco libre de 2,7 m deja pasar al jugador (1,8 m) y a la
	# navmesh del Banco (agent_height 2.0).
	_block(root, "LosaPasarela", AABB(Vector3(24, 2.7, 32), Vector3(12, 0.3, 8)), _mat_pillar)
	_block(root, "PilarPasarelaNO", AABB(Vector3(24.5, 0, 32.5), Vector3(0.6, 2.7, 0.6)), _mat_pillar)
	_block(root, "PilarPasarelaNE", AABB(Vector3(35, 0, 32.5), Vector3(0.6, 2.7, 0.6)), _mat_pillar)
	_block(root, "PilarPasarelaSO", AABB(Vector3(24.5, 0, 39), Vector3(0.6, 2.7, 0.6)), _mat_pillar)
	_block(root, "PilarPasarelaSE", AABB(Vector3(35, 0, 39), Vector3(0.6, 2.7, 0.6)), _mat_pillar)

	# Islas de bombas: los dos obstáculos de loop del vaso (DISENO
	# §4.4), base y cuerpo de bomba.
	# La isla 1 va al oeste del eje del vano E<->I (x=+20): sobre el
	# eje bloqueaba el paso directo del vano al vaso (lo detectó la
	# prueba de caminabilidad de esta sesión).
	_block(root, "IslaBomba1", AABB(Vector3(14, 0, 34), Vector3(3, 1.4, 3)), _mat_pillar)
	_block(root, "Bomba1", AABB(Vector3(14.5, 1.4, 34.5), Vector3(2, 0.5, 2)), _mat_concrete)
	_block(root, "IslaBomba2", AABB(Vector3(40, 0, 40), Vector3(3, 1.4, 3)), _mat_pillar)
	_block(root, "Bomba2", AABB(Vector3(40.5, 1.4, 40.5), Vector3(2, 0.5, 2)), _mat_concrete)

	# Viga de techo del vaso, en el lenguaje del salón (las luces de
	# la cisterna cuelgan de ella; las pone build_level.gd).
	_block(root, "VigaCisterna", AABB(Vector3(6, 11.5, 30), Vector3(46, 1.5, 3)), _mat_concrete)

	var ps := PackedScene.new()
	var err := ps.pack(root)
	if err == OK:
		err = ResourceSaver.save(ps, OUT_PATH)
	print("ZONE_I BUILD err=", err, " bloques=", root.get_child_count(), " -> ", OUT_PATH)
	get_tree().quit(0 if err == OK else 1)
