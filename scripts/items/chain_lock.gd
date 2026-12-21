class_name ChainLock
extends Node3D
## Gabinete cerrado con una CADENA que actúa de cerradura —
## decisión de Sr. Stone, 2026-12-20 (DECISION-DISPAROS-MUNDO-001).
##
## La cadena es blanco válido de la PEACEMAKER (grupo
## «shootable_world», el mismo criterio de rango y selección de
## FoundWeapon): un disparo la rompe y el gabinete queda abierto
## de forma PERMANENTE, con su contenido disponible para el flujo
## común de recogida del nivel. Sin disparo no hay apertura: ni
## la interacción ni el EMP abren una cerradura mecánica.
##
## Construcción modular: los valores viven AQUÍ (la tabla
## LOCKS_001 coloca los dos gabinetes del bloque); el nivel solo
## los instancia, escucha la señal `broken` y entrega el
## contenido. El mueble es el marcador funcional mínimo — el
## aspecto final es la Etapa 5 — con colisión de mundo estático,
## como el resto de muebles del nivel.

signal broken(lock: ChainLock)

## Los dos gabinetes encadenados del Bloque 001 (decisión
## 2026-12-20): el de suministros del Taller (C), pegado al
## norte del banco de trabajo formando un solo bloque de
## mueble con él — nunca en el corredor del arco C<->L, que es
## ruta de paso verificada (test_zone_l) — y el archivador de
## la sala del Ledger (J). Cada
## uno guarda 2 cartuchos de PEACEMAKER: entre los dos, los 4
## cartuchos extra que el diseño de la Etapa 4 prevé como
## máximo para el bloque (≤4). `facing` es la rotación Y del
## mueble: su frente (puerta y cadena) mira a la sala.
const LOCKS_001: Array[Dictionary] = [
	{"id": "gabinete_taller_c",
		"center": Vector3(-24.8, 0, -7.0), "facing": PI / 2.0,
		"shells": 2, "label": "el gabinete de suministros del Taller"},
	{"id": "archivador_archivo_j",
		"center": Vector3(-6, 0, -44.5), "facing": 0.0,
		"shells": 2, "label": "el archivador encadenado del Archivo"},
]

## Id del gabinete (lo asigna el nivel desde LOCKS_001).
var lock_id := ""
## Cartuchos de PEACEMAKER que guarda dentro.
var shells_inside := 2
## Rota = fuera de los blancos y abierta para siempre. Es la
## propiedad que FoundWeapon consulta para no gastar disparos
## en lo ya roto (destroyed = baja, como en las cámaras).
var destroyed := false

var _door_pivot: Node3D = null
var _chain_links: Array[MeshInstance3D] = []
var _content: Node3D = null


func _ready() -> void:
	add_to_group("shootable_world")
	_build_cabinet()
	_build_content()


## Un disparo la alcanza (FoundWeapon → apply_shot): la cadena
## cae al suelo, la puerta se abre y el contenido queda
## disponible. Devuelve si este disparo la rompió (false si ya
## estaba rota: no hay nada más que romper).
func apply_shot() -> bool:
	if destroyed:
		return false
	destroyed = true
	# La cadena rota cae delante del gabinete.
	for i in _chain_links.size():
		var link := _chain_links[i]
		link.position = Vector3(
			-0.3 + 0.15 * float(i), 0.06,
			0.55 + 0.05 * float(i % 2))
		link.rotation = Vector3(0.3 * float(i), 0.7 * float(i), 0.0)
	# La puerta se abre sobre su bisagra y no se vuelve a cerrar.
	if _door_pivot != null:
		_door_pivot.rotation.y = -1.85
	broken.emit(self)
	return true


## ¿Está la cadena rota (el gabinete abierto)?
func is_broken() -> bool:
	return destroyed


## El recogible del contenido (cartuchos): nace oculto dentro
## del gabinete y el nivel lo pone en su flujo de recogida al
## romperse la cadena. Antes de eso no existe para el jugador.
func content_pickup() -> Node3D:
	return _content


## Muestra el contenido donde el jugador puede recogerlo: sobre
## el suelo del gabinete abierto, a la vista.
func reveal_content() -> void:
	if _content != null:
		_content.visible = true


# --- Construcción (funcional; el vestido final es la Etapa 5) --

func _mat(color: Color, metallic := 0.0, roughness := 0.8) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.metallic = metallic
	m.roughness = roughness
	return m


func _build_cabinet() -> void:
	var metal := _mat(Color(0.30, 0.31, 0.34), 0.6, 0.5)
	var dark := _mat(Color(0.14, 0.14, 0.16), 0.3, 0.8)
	# El cuerpo del gabinete, con colisión de mundo estático
	# (capa 1), como los muebles de los escondites.
	var body := StaticBody3D.new()
	body.collision_layer = 1
	body.collision_mask = 0
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(1.1, 1.9, 0.55)
	shape.shape = box
	shape.position = Vector3(0, 0.95, 0)
	body.add_child(shape)
	var shell := MeshInstance3D.new()
	var shell_mesh := BoxMesh.new()
	shell_mesh.size = Vector3(1.1, 1.9, 0.55)
	shell.mesh = shell_mesh
	shell.material_override = metal
	shell.position = Vector3(0, 0.95, 0)
	body.add_child(shell)
	add_child(body)
	# La puerta: un panel sobre una bisagra en el borde izquierdo
	# del frente (+Z local). Cerrada tapa el frente; al romperse
	# la cadena, la bisagra la abre hacia fuera.
	_door_pivot = Node3D.new()
	_door_pivot.position = Vector3(-0.53, 0, 0.29)
	add_child(_door_pivot)
	var door := MeshInstance3D.new()
	var door_mesh := BoxMesh.new()
	door_mesh.size = Vector3(1.02, 1.78, 0.05)
	door.mesh = door_mesh
	door.material_override = dark
	door.position = Vector3(0.51, 0.95, 0)
	_door_pivot.add_child(door)
	# LA CADENA: eslabones cruzando el frente en diagonal, con su
	# candado. Es lo que el jugador VE como cerradura — y lo que
	# el disparo rompe.
	var steel := _mat(Color(0.45, 0.46, 0.5), 0.85, 0.35)
	for i in 6:
		var link := MeshInstance3D.new()
		var link_mesh := BoxMesh.new()
		link_mesh.size = Vector3(0.16, 0.07, 0.05)
		link.mesh = link_mesh
		link.material_override = steel
		var t := float(i) / 5.0
		link.position = Vector3(
			-0.42 + 0.84 * t, 1.45 - 0.8 * t, 0.35)
		link.rotation.z = -0.75
		add_child(link)
		_chain_links.append(link)
	var padlock := MeshInstance3D.new()
	var padlock_mesh := BoxMesh.new()
	padlock_mesh.size = Vector3(0.16, 0.2, 0.09)
	padlock.mesh = padlock_mesh
	# El candado es de latón: oro frío, como los metales nobles
	# del mundo (el único cálido pleno es el naranja Bitcoin).
	padlock.material_override = _mat(Color(0.55, 0.42, 0.18), 0.9, 0.3)
	padlock.position = Vector3(0, 1.05, 0.37)
	add_child(padlock)
	_chain_links.append(padlock)


func _build_content() -> void:
	# Los cartuchos dentro: un recogible del flujo común
	# (pickup_item.gd, kind «shells»), oculto hasta que la
	# cadena se rompa. Lo crea el gabinete; lo entrega el nivel.
	_content = Node3D.new()
	_content.name = "ChainContent_" + lock_id
	_content.set_script(load("res://scripts/items/pickup_item.gd"))
	_content.set("item_id", "cartuchos_" + lock_id)
	_content.set("item_kind", "shells")
	_content.set("display_name", "Cartuchos de PEACEMAKER")
	_content.set("shells_amount", shells_inside)
	_content.position = Vector3(0, 0.25, 0.75)
	_content.visible = false
	add_child(_content)
	# La caja de cartuchos visible al abrirse: latón y plomo.
	var box_mesh := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = Vector3(0.34, 0.14, 0.24)
	box_mesh.mesh = bm
	box_mesh.material_override = _mat(Color(0.4, 0.3, 0.12), 0.7, 0.45)
	_content.add_child(box_mesh)
