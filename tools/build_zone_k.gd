extends Node
## CONSTRUCTOR DE LA ZONA K — Etapa 1 del Bloque 001 (LA BÓVEDA DE
## LOS DEUDORES), cuarta zona de la cáscara según
## DISENO-MAPA-BLOQUE-001-2026-12-19.md §3.3/§3.4/§3.5/§4.9.
##
## Mismo camino que las Zonas H, I y J: genera la escena FUENTE con
## bloques Cyclops 1.0.2 y la guarda en
## scenes/levels/zone_k_cyclops.tscn. La escena que el nivel
## instancia es la CONVERTIDA a malla estándar por
## tools/convert_zone_k.gd (zone_k.tscn).
##
##   godot --headless --path . res://tools/build_zone_k.tscn
##
## Geometría (coordenadas del mundo, las del diseño): K ocupa
## x en [28.5, 52], z en [-28.5, 16.5] (23,5 x 45 m, ~1.058 m2):
## la banda este completa. Dentro, las tres salas del diseño:
## - LA TESORERÍA (norte, z en [-28.5, -8.5]): la sala vigilada
##   del dinero; en ella van el armario (+48, -24), el rack R3
##   (+40, -12), el punto de patrulla del Banco (+40, -18) y la
##   ruta norte del Guardian — esas piezas las coloca
##   tools/build_level.gd, como en las zonas anteriores.
## - LA ESCLUSA (centro, z en [-8.5, 7.5]): la cámara de
##   extracción que recibe el portal del núcleo (z=0) y guarda el
##   punto de extracción del muro este (+50, 0), que construye
##   build_level.gd con el mismo lenguaje que el portal. Su
##   tabique norte arranca en x=33: el hueco oeste es la caída de
##   la ventana saltable E<->K (z=-8) — quien salta la ventana
##   aterriza DENTRO de la esclusa, no dentro del tabique.
## - LA ANTESALA DE SERVICIO (sur, z en [7.5, 16.5]): recibe la
##   puerta sellable E<->K (z=+12) y el paso K<->I (x~+40).
## Los tabiques internos llevan su puerta de 4 m en x en [38, 42]
## — el eje del Guardian (tesorería +40,-22 <-> esclusa +40,-2,
## DISENO §4.6) y la ruta recta de la zona.
## Las fronteras con J (z=-28.5) y con I (z=+16.5) NO se duplican:
## son los muros propios de esas zonas (el sur de J y el norte de
## I), cuyos sellos — SelloPasoJK y CompuertaKI — retira esta
## misma sesión en sus constructores. La frontera oeste es el
## muro este del núcleo, que build_level.gd segmenta para el arco
## D<->K, la ventana E<->K y la sellable E<->K (DISENO §3.5).
## El suelo llega hasta x=28, z=-29 y z=17.5: cubre la franja
## bajo el muro del núcleo, bajo el muro sur de J y bajo el muro
## norte de I — la lección de las Zonas H e I: ningún vano sin
## suelo bajo el dintel.

const OUT_PATH := "res://scenes/levels/zone_k_cyclops.tscn"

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
	root.name = "ZoneK"
	add_child(root)

	# Suelo de la banda este (techo del bloque en y=0, como los
	# suelos del núcleo y de la cáscara; se mete 0,5-1 m bajo los
	# muros vecinos para que ningún vano quede sin suelo).
	_block(root, "SueloTesoreria", AABB(Vector3(28, -1, -29), Vector3(24.5, 1, 46.5)), _mat_floor)

	# Muro exterior este (12 m, grosor 1): el fondo de la banda.
	# El punto de extracción (+50, 0) es una puerta construida
	# sobre su cara interior por build_level.gd — el muro queda
	# macizo detrás: nadie sale del mapa por la esclusa sin la
	# activación del código (la lógica es de la fase de presión,
	# Etapa 2; el espacio y la puerta existen desde esta etapa).
	_block(root, "MuroEste", AABB(Vector3(52, 0, -28.5), Vector3(1, 12, 45)), _mat_concrete)

	# Tabique tesorería <-> esclusa (z en [-8.5, -7.5]): puerta de
	# 4 m en x en [38, 42] con su dintel, y el hueco oeste
	# (x en [28.5, 33]) de la caída de la ventana E<->K.
	_block(root, "TabiqueEsclusaOeste", AABB(Vector3(33, 0, -8.5), Vector3(5, 12, 1)), _mat_concrete)
	_block(root, "DintelEsclusa", AABB(Vector3(38, 3.2, -8.5), Vector3(4, 8.8, 1)), _mat_concrete)
	_block(root, "TabiqueEsclusaEste", AABB(Vector3(42, 0, -8.5), Vector3(10, 12, 1)), _mat_concrete)

	# Tabique esclusa <-> antesala (z en [7.5, 8.5]): puerta de
	# 4 m en x en [38, 42] con su dintel — el segundo acceso de la
	# esclusa que manda DISENO §4.9 (portal + antesala, siempre).
	_block(root, "TabiqueAntesalaOeste", AABB(Vector3(28.5, 0, 7.5), Vector3(9.5, 12, 1)), _mat_concrete)
	_block(root, "DintelAntesala", AABB(Vector3(38, 3.2, 7.5), Vector3(4, 8.8, 1)), _mat_concrete)
	_block(root, "TabiqueAntesalaEste", AABB(Vector3(42, 0, 7.5), Vector3(10, 12, 1)), _mat_concrete)

	# Viga de techo de la banda, en el lenguaje del salón (las
	# luces frías de la tesorería cuelgan de ella; las pone
	# build_level.gd).
	_block(root, "VigaTesoreria", AABB(Vector3(39, 11.5, -28.5), Vector3(3, 1.5, 45)), _mat_concrete)

	var ps := PackedScene.new()
	var err := ps.pack(root)
	if err == OK:
		err = ResourceSaver.save(ps, OUT_PATH)
	print("ZONE_K BUILD err=", err, " bloques=", root.get_child_count(), " -> ", OUT_PATH)
	get_tree().quit(0 if err == OK else 1)
