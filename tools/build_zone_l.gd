extends Node
## CONSTRUCTOR DE LA ZONA L — Etapa 1 del Bloque 001 (LA BÓVEDA
## DE LOS DEUDORES), quinta y ÚLTIMA zona de la cáscara según
## DISENO-MAPA-BLOQUE-001-2026-12-19.md §3.3/§3.5/§4.2/§4.4:
## EL ANILLO DE MANTENIMIENTO. Con L la cáscara queda cerrada
## y el mapa del Bloque 001 completo (~10.012 m²).
##
## Mismo camino que las Zonas H, I, J y K: genera la escena
## FUENTE con bloques Cyclops 1.0.2 y la guarda en
## scenes/levels/zone_l_cyclops.tscn. La escena que el nivel
## instancia es la CONVERTIDA a malla estándar por
## tools/convert_zone_l.gd (zone_l.tscn).
##
##   godot --headless --path . res://tools/build_zone_l.tscn
##
## Geometría (coordenadas del mundo, las del diseño): L ocupa
## x en [-52, -28.5], z en [-28.5, 16.5] (23,5 x 45 m,
## ~1.058 m2): la banda oeste completa, espejo de la K. Es la
## RUTA CIEGA del diseño: CERO cámaras a propósito — su hueco
## deliberado es total; sus riesgos son las zonas de sensor de
## piso y la patrulla, no las cámaras. Dentro, las tres piezas
## del diseño, separadas por tabiques con puerta de 4 m en
## x en [-42, -38] (el eje de la zona, como los tabiques de K):
## - EL CUARTO TÉCNICO (norte, z en [-28.5, -8.5]): el armario
##   (-48, -24); la boca de conducto al Archivo se abre en el
##   muro sur de J (constructor de la Zona J, esta sesión).
## - LA ESPINA DE CONDUCTOS (centro, z en [-8.5, 8.5]): la zona
##   oscura de la espina; la ventana C<->L cae dentro de la
##   espina (muro oeste del núcleo, constructor del nivel).
##   Penumbra de servicio: luces tenues (el parpadeo es
##   Etapa 5).
## - LA SALA DE BOMBAS (sur, z en [9.5, 16.5]): la boca de
##   conducto a C se abre en el muro oeste del núcleo
##   (constructor del nivel); el punto de patrulla del Banco.
## El tabique sur lleva LA COMPUERTA de la espina (mamparo,
## §4.4: el Banco tarda 6,0 s en forzarla): el constructor del
## nivel coloca el nodo de puerta en su vano; aquí solo va el
## hueco con su dintel.
## Las fronteras con J (z=-28.5) y con H (z=+16.5) NO se
## duplican: son los muros propios de esas zonas (el sur de J
## y el norte de H), cuyos sellos — SelloPasoJL y el tramo
## macizo MuroNorteL — retira/segmenta esta misma sesión en
## sus constructores. La frontera este es el muro oeste del
## núcleo, que build_level.gd segmenta para la puerta de
## servicio B<->L, el arco C<->L, la ventana C<->L, la
## sellable C<->L y la boca de conducto de bombas (DISENO
## §3.5). El suelo llega hasta x=-52.5, x=-28, z=-29 y z=17.5:
## cubre la franja bajo el muro exterior, bajo el muro del
## núcleo, bajo el muro sur de J y bajo el muro norte de H —
## la lección de las zonas hermanas: ningún vano sin suelo
## bajo el dintel.
##
## DESVIACIONES REGISTRADAS (esta sesión):
## - El tabique sur NO va espejo de K (z en [7.5, 8.5]): la
##   puerta sellable C<->L del diseño (§3.5) está en z=+8, y
##   su vano (z en [6, 10]) desembocaría contra la cara este
##   del tabique — la primera caminata de la prueba lo cazó:
##   el cuerpo quedaba detenido a 0,3 m de la puerta, dentro
##   del propio vano. El tabique se corre 1 m al sur
##   (z en [8.5, 9.5]): la sellable desemboca en la espina,
##   1 m al norte del mamparo, y la sala de bombas conserva
##   sus dos piezas (la boca en z=13 y el punto de patrulla).
## - La zona oscura de diseño §4.2 (-40, -8) cae EXACTAMENTE
##   sobre el eje de la puerta del tabique norte (x en
##   [-42, -38], z en [-8.5, -7.5]): un escondite en el umbral
##   de la puerta no se sostiene. Se coloca en (-40, -5),
##   sobre el mismo eje de la espina y ya dentro de ella
##   (build_level.gd; misma clase de corrección que el punto
##   de patrulla de J en su sesión).
## - El punto de patrulla de diseño §4.6 (-40, +8) cae en la
##   desembocadura de la sellable C<->L, junto al mamparo. Se
##   registra en (-40, +10.5), dentro de la sala de bombas
##   (build_level.gd).
## - Las dos BOCAS DE CONDUCTO (§4.2: bombas -> C y técnico
##   -> J) se construyen como aberturas bajas reales (1,4 m
##   de ancho x 1,1 m de alto) en los muros que las reciben —
##   el cuerpo de pie (1,8 m) NO cabe: son geometría final
##   para el tránsito agachado/arrastre, que NO existe aún en
##   la casa (sin tipo de escondite «conducto» ni mecánica de
##   gateo en level_01). El tránsito por conductos entra como
##   sistema con la Etapa 2, junto a las zonas de sensor de
##   las bocas (§4.5), igual que la extracción de K nació
##   cerrada.

const OUT_PATH := "res://scenes/levels/zone_l_cyclops.tscn"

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
	root.name = "ZoneL"
	add_child(root)

	# Suelo de la banda oeste (techo del bloque en y=0, como los
	# suelos del núcleo y de la cáscara; se mete 0,5-1 m bajo los
	# muros vecinos para que ningún vano quede sin suelo).
	_block(root, "SueloAnillo", AABB(Vector3(-52.5, -1, -29), Vector3(24.5, 1, 46.5)), _mat_floor)

	# Muro exterior oeste (12 m, grosor 1): la piel del anillo.
	_block(root, "MuroOeste", AABB(Vector3(-53, 0, -28.5), Vector3(1, 12, 45)), _mat_concrete)

	# Tabique cuarto técnico <-> espina (z en [-8.5, -7.5]):
	# puerta de 4 m en x en [-42, -38] con su dintel.
	_block(root, "TabiqueTecnicoOeste", AABB(Vector3(-52, 0, -8.5), Vector3(10, 12, 1)), _mat_concrete)
	_block(root, "DintelTecnico", AABB(Vector3(-42, 3.2, -8.5), Vector3(4, 8.8, 1)), _mat_concrete)
	_block(root, "TabiqueTecnicoEste", AABB(Vector3(-38, 0, -8.5), Vector3(9.5, 12, 1)), _mat_concrete)

	# Tabique espina <-> sala de bombas (z en [8.5, 9.5] — 1 m
	# al sur del espejo de K, por la sellable C<->L de z=+8:
	# ver DESVIACIONES): el mismo vano de 4 m — ahí el
	# constructor del nivel coloca LA COMPUERTA (mamparo de la
	# espina, forzar 6,0 s).
	_block(root, "TabiqueBombasOeste", AABB(Vector3(-52, 0, 8.5), Vector3(10, 12, 1)), _mat_concrete)
	_block(root, "DintelBombas", AABB(Vector3(-42, 3.2, 8.5), Vector3(4, 8.8, 1)), _mat_concrete)
	_block(root, "TabiqueBombasEste", AABB(Vector3(-38, 0, 8.5), Vector3(9.5, 12, 1)), _mat_concrete)

	# Viga de techo de la banda, en el lenguaje del salón y de
	# la tesorería (las luces tenues del anillo cuelgan de ella;
	# las pone build_level.gd).
	_block(root, "VigaAnillo", AABB(Vector3(-41.5, 11.5, -28.5), Vector3(3, 1.5, 45)), _mat_concrete)

	var ps := PackedScene.new()
	var err := ps.pack(root)
	if err == OK:
		err = ResourceSaver.save(ps, OUT_PATH)
	print("ZONE_L BUILD err=", err, " bloques=", root.get_child_count(), " -> ", OUT_PATH)
	get_tree().quit(0 if err == OK else 1)
