extends Node
## CONSTRUCTOR DE LA ZONA J — Etapa 1 del Bloque 001 (LA BÓVEDA DE
## LOS DEUDORES), tercera zona de la cáscara según
## DISENO-MAPA-BLOQUE-001-2026-12-19.md §3.3/§3.4/§3.5/§4.2/§4.8.
##
## Mismo camino que las Zonas H e I: genera la escena FUENTE con
## bloques Cyclops 1.0.2 y la guarda en
## scenes/levels/zone_j_cyclops.tscn. La escena que el nivel
## instancia es la CONVERTIDA a malla estándar por
## tools/convert_zone_j.gd (zone_j.tscn).
##
##   godot --headless --path . res://tools/build_zone_j.tscn
##
## Geometría (coordenadas del mundo, las del diseño): J ocupa
## x en [-52, 52], z en [-48, -28.5] (104 x 19,5 m, ~2.028 m2): la
## banda norte completa, tras la cámara de los nodos. Dentro:
## - 3 filas de estanterías (z centradas en -34, -39 y -44, de
##   3 m de alto y 1,2 m de grosor) que forman los 3 callejones
##   del Archivo y son sus obstáculos de loop (DISENO §4.4); sus
##   huecos escalonados son los pasos entre callejones y dejan
##   libres los dos armarios (en los huecos de la fila norte) y
##   las patas de la ruta del Scout 3 (x = ±38).
## - La sala del Ledger: la bahía central de la franja norte
##   (x en [-12, 12]), abierta al callejón por el hueco central
##   de la fila 3, con el despacho al fondo.
## - El DESPACHO DEL BANQUERO (DISENO §2.3/§4.8): ~8 x 6 m en el
##   centro-norte (x en [-4, 4], z en [-48, -42]). Su muro sur
##   lleva el vano de la puerta de bóveda (la articulada la
##   pone BankerPresentation en runtime, con su bloqueo: el
##   despacho sigue inaccesible para el jugador). El espacio
##   existe; su interior se trabaja con THE BANKER en la
##   Etapa 2.
## Las aperturas de esta sesión:
## - B<->J y D<->J (arcos x = -20 y x = +20) y F<->J (puerta
##   sellable x = 0) se abren segmentando el muro norte del
##   núcleo en tools/build_level.gd — los únicos cambios sobre
##   el núcleo, como manda §3.5.
## - J<->L (paso NO, x~-40) y J<->K (paso NE, x~+40) quedan
##   segmentados en el muro sur propio de J, con su dintel.
##   Nacieron SELLADOS por un bloque con nombre
##   (SelloPasoJL/SelloPasoJK) mientras L y K no existían — la
##   doctrina de la Zona I: ningún vano a una zona sin construir
##   queda abierto al vacío. La sesión de la Zona K retiró
##   SelloPasoJK y el paso J<->K queda abierto y caminable; la
##   sesión de la Zona L retiró SelloPasoJL y el paso J<->L
##   queda abierto y caminable, y abrió la boca de conducto del
##   cuarto técnico en el tramo centro-oeste del mismo muro. El
##   suelo de J llega hasta z=-28 para que los pasos no tengan
##   hueco bajo el dintel.

const OUT_PATH := "res://scenes/levels/zone_j_cyclops.tscn"

var _mat_floor: StandardMaterial3D
var _mat_concrete: StandardMaterial3D
var _mat_pillar: StandardMaterial3D
var _mat_metal: StandardMaterial3D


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
	_mat_metal = _mat(Color(0.07, 0.07, 0.09))

	var root := Node3D.new()
	root.name = "ZoneJ"
	add_child(root)

	# Suelo del Archivo (techo del bloque en y=0, como los suelos
	# del núcleo; llega a z=-28, bajo el muro norte del núcleo,
	# para cubrir la franja bajo los tres vanos nuevos — la
	# lección de las Zonas H e I: ningún vano sin suelo bajo el
	# dintel; la franja queda oculta bajo los tramos del muro).
	_block(root, "SueloArchivo", AABB(Vector3(-52, -1, -48), Vector3(104, 1, 20)), _mat_floor)

	# Muros perimetrales (12 m, grosor 1).
	_block(root, "MuroNorte", AABB(Vector3(-53, 0, -49), Vector3(106, 12, 1)), _mat_concrete)
	_block(root, "MuroOeste", AABB(Vector3(-53, 0, -48), Vector3(1, 12, 19.5)), _mat_concrete)
	_block(root, "MuroEste", AABB(Vector3(52, 0, -48), Vector3(1, 12, 19.5)), _mat_concrete)

	# Muro sur propio (|x| > 28,5; el tramo central es el muro
	# norte del núcleo, que build_level.gd segmenta para los
	# arcos y la puerta sellable): pasos J<->L (x en [-42, -38])
	# y J<->K (x en [38, 42]) segmentados con su dintel. El de K
	# quedó abierto en la sesión de la Zona K (su sello se
	# retiró); el de L se abre en la sesión de la Zona L: el
	# SelloPasoJL se retira y el paso J<->L queda abierto y
	# caminable. En el tramo centro-oeste se abre además la BOCA
	# DE CONDUCTO del cuarto técnico de L (DISENO §4.2): abertura
	# baja de 1,4 m x 1,1 m en x en [-34.7, -33.3] — el cuerpo de
	# pie no cabe; su tránsito entra como sistema en la Etapa 2.
	_block(root, "MuroSurJOeste", AABB(Vector3(-52, 0, -29), Vector3(10, 12, 1)), _mat_concrete)
	_block(root, "DintelPasoJL", AABB(Vector3(-42, 3.2, -29), Vector3(4, 8.8, 1)), _mat_concrete)
	_block(root, "MuroSurJCentroOesteA", AABB(Vector3(-38, 0, -29), Vector3(3.3, 12, 1)), _mat_concrete)
	_block(root, "SobreBocaTecnico", AABB(Vector3(-34.7, 1.1, -29), Vector3(1.4, 10.9, 1)), _mat_concrete)
	_block(root, "MuroSurJCentroOesteB", AABB(Vector3(-33.3, 0, -29), Vector3(4.8, 12, 1)), _mat_concrete)
	_block(root, "MuroSurJCentroEste", AABB(Vector3(28.5, 0, -29), Vector3(9.5, 12, 1)), _mat_concrete)
	_block(root, "DintelPasoJK", AABB(Vector3(38, 3.2, -29), Vector3(4, 8.8, 1)), _mat_concrete)
	_block(root, "MuroSurJEste", AABB(Vector3(42, 0, -29), Vector3(10, 12, 1)), _mat_concrete)

	# Las 3 filas de estanterías del Archivo (DISENO §3.4/§4.4):
	# 3 m de alto, 1,2 m de grosor, con huecos escalonados.
	# Fila 1 (z en [-34.6, -33.4]): huecos en x en [-18, -10] y
	# [22, 30].
	_block(root, "Fila1Oeste", AABB(Vector3(-46, 0, -34.6), Vector3(28, 3, 1.2)), _mat_pillar)
	_block(root, "Fila1Centro", AABB(Vector3(-10, 0, -34.6), Vector3(32, 3, 1.2)), _mat_pillar)
	_block(root, "Fila1Este", AABB(Vector3(30, 0, -34.6), Vector3(16, 3, 1.2)), _mat_pillar)
	# Fila 2 (z en [-39.6, -38.4]): huecos en x en [-41, -35] y
	# [35, 41] (las patas de la ruta del Scout 3), [-18, -10] y
	# [14, 22].
	_block(root, "Fila2Oeste", AABB(Vector3(-46, 0, -39.6), Vector3(5, 3, 1.2)), _mat_pillar)
	_block(root, "Fila2OesteCentro", AABB(Vector3(-35, 0, -39.6), Vector3(17, 3, 1.2)), _mat_pillar)
	_block(root, "Fila2Centro", AABB(Vector3(-10, 0, -39.6), Vector3(24, 3, 1.2)), _mat_pillar)
	_block(root, "Fila2EsteCentro", AABB(Vector3(22, 0, -39.6), Vector3(13, 3, 1.2)), _mat_pillar)
	_block(root, "Fila2Este", AABB(Vector3(41, 0, -39.6), Vector3(5, 3, 1.2)), _mat_pillar)
	# Fila 3 (z en [-44.6, -43.4]): huecos en x en [-41, -32] y
	# [28, 41] (los armarios del archivo y las patas del Scout 3)
	# y el hueco central [-12, 12]: la entrada de la sala del
	# Ledger, de frente a la puerta de bóveda del despacho.
	_block(root, "Fila3Oeste", AABB(Vector3(-46, 0, -44.6), Vector3(5, 3, 1.2)), _mat_pillar)
	_block(root, "Fila3OesteCentro", AABB(Vector3(-32, 0, -44.6), Vector3(20, 3, 1.2)), _mat_pillar)
	_block(root, "Fila3EsteCentro", AABB(Vector3(12, 0, -44.6), Vector3(16, 3, 1.2)), _mat_pillar)
	_block(root, "Fila3Este", AABB(Vector3(41, 0, -44.6), Vector3(5, 3, 1.2)), _mat_pillar)

	# Filas transversales del callejón central (mínimos M6/M7
	# del estudio de cobertura, 2026-12-20): el callejón entre
	# las filas 1 y 2 corría ~92 m sin romper la línea de visión
	# — el tramo recto más largo del mapa, el doble del techo
	# sano (~40 m). Dos estanterías perpendiculares lo parten en
	# tramos de 30,4 / 31,8 / 27,4 m, y de paso acortan su loop
	# a vueltas de decisión. Cada una se planta sobre un hueco
	# alineado de las filas (oeste: el de x en [-18, -10] de las
	# filas 1 y 2; este: el de x en [14, 22] de la fila 2) y deja
	# DOS pasos a sus lados dentro del propio hueco, como los
	# gyms de DbD: recurso sin fortín. SALVEDAD frente al
	# estudio: pedía UNA fila; una sola dejaba tramos de ~45 m,
	# todavía sobre el mínimo M6 — van dos y los tramos quedan
	# todos <= 35 m.
	_block(root, "FilaTransversalOeste", AABB(Vector3(-15.6, 0, -38.4), Vector3(1.2, 3, 3.8)), _mat_pillar)
	_block(root, "FilaTransversalEste", AABB(Vector3(17.4, 0, -38.4), Vector3(1.2, 3, 3.8)), _mat_pillar)

	# El despacho del Banquero (DISENO §2.3/§4.8): ~8 x 6 m en
	# el centro-norte; el muro norte de la zona es su fondo. Su
	# puerta de bóveda queda como VANO REAL (x en [-1.5, 1.5],
	# 3,4 m de alto) desde la construcción de su aparición
	# (OPCIÓN A aprobada, 2026-12-20): el panel articulado con
	# sus dos estados (sellada / abierta) lo pone en runtime
	# BankerPresentation, con un bloqueo invisible que mantiene
	# el despacho inaccesible para el jugador — el interior se
	# trabaja con THE BANKER en la Etapa 2, como quedó escrito.
	_block(root, "OficinaOeste", AABB(Vector3(-5, 0, -48), Vector3(1, 12, 6)), _mat_concrete)
	_block(root, "OficinaEste", AABB(Vector3(4, 0, -48), Vector3(1, 12, 6)), _mat_concrete)
	_block(root, "OficinaSurOeste", AABB(Vector3(-4, 0, -43), Vector3(2.5, 12, 1)), _mat_concrete)
	_block(root, "OficinaSurEste", AABB(Vector3(1.5, 0, -43), Vector3(2.5, 12, 1)), _mat_concrete)
	_block(root, "DintelDespacho", AABB(Vector3(-1.5, 3.4, -43), Vector3(3, 8.6, 1)), _mat_concrete)

	# Viga de techo del Archivo, en el lenguaje del salón (las
	# luces de la zona cuelgan de ella; las pone build_level.gd).
	_block(root, "VigaArchivo", AABB(Vector3(-52, 11.5, -39.5), Vector3(104, 1.5, 3)), _mat_concrete)

	var ps := PackedScene.new()
	var err := ps.pack(root)
	if err == OK:
		err = ResourceSaver.save(ps, OUT_PATH)
	print("ZONE_J BUILD err=", err, " bloques=", root.get_child_count(), " -> ", OUT_PATH)
	get_tree().quit(0 if err == OK else 1)
