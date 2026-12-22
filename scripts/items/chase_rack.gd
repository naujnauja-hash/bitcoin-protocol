class_name ChaseRack
extends Node3D
## Rack derribable (Etapa 2 del Bloque 001, T3 de la cola de la
## guía adoptada; diseño del mapa §4.3 — el «pallet» de este
## universo: el mobiliario del propio archivo).
##
## Mecánica aprobada (2026-12-19): una estantería que el jugador
## derriba UNA sola vez para cortar una persecución. Al caer hace
## ruido real (el evento llega al Banco como evento, nunca como
## posición exacta del jugador), el Banco pierde ~3 s rompiéndolo
## y, si está pegado al rack en el momento de la caída, queda
## aturdido 1,5 s. Escrito desde la especificación escrita del
## diseño (§4.3 y «NUESTROS NÚMEROS»), no desde código ajeno.
##
## Reglas de colocación (§4.3, cerradas): rodeo del Banco ≥15 m,
## >20 m entre racks, ningún rack a menos de 8 m de un escondite,
## y cada rack donde gastarlo sea una decisión difícil.
##
## Construcción modular (orden de producción del Bloque 001):
## todos los valores viven AQUÍ; el nivel solo coloca los racks,
## les enlaza su prop de escena si existe y mueve su ciclo.

## Segundos que el Banco pierde rompiendo el rack caído (§4.3).
const BREAK_TIME := 3.0
## Aturdimiento si el Banco está pegado al caer (§4.3).
const STUN_TIME := 1.5
## Distancia al Banco para considerarlo «pegado» al caer.
const STUN_RANGE := 2.5
## Distancia al Banco para que empiece a romper el rack caído.
const BREAK_RANGE := 2.0
## Distancia máxima del jugador para poder derribarlo.
const USE_RANGE := 2.2
## Intensidad del ruido de la caída (evento, no posición).
const NOISE_INTENSITY := 0.8
## Tamaño de la barrera que el rack caído cruza en el paso (m).
const BARRIER_SIZE := Vector3(3.0, 1.1, 0.5)

## Los racks del Bloque 001: id y posición. R1–R4 son los del
## diseño (§4.3) — R2/R3/R4 ya tienen prop en la escena (zonas
## J/K/H) y R1 va en G con el visual propio del sistema.
## R5 y R6 llegan con el mínimo M4 del estudio de cobertura
## (ESTUDIO-COBERTURA-ESCONDITES-COD-DBD-2026-12-20.md): la
## Cisterna no tenía NINGÚN cortador de persecución y el anillo
## quedaba corto de consumibles. Sin prop de escena (como R1):
## el sistema crea su cuerpo mínimo.
## - R5 (I): en el canal entre la pasarela y la isla de bombas
##   este; al caer, el Banco rodea por el norte de la pasarela o
##   el sur de la isla (~15–20 m) o paga la rotura. A 8,2 m de
##   la zona oscura de la pasarela (regla: ningún rack a menos
##   de 8 m de un escondite) y a 50 m del rack más cercano.
## - R6 (L): junto al paso J<->L, en el cuarto técnico; al caer
##   corta la entrada al anillo desde el Archivo y el rodeo del
##   Banco es el anillo entero. El estudio ofrecía «L o G sur»:
##   en G sur ningún emplazamiento cumple a la vez las tres
##   reglas (paso real, >20 m entre racks, >= 8 m de escondites),
##   así que va la opción de L, que las cumple todas (41,8 m al
##   rack más cercano; 8,2 m al armario del cuarto técnico).
const RACKS_001: Array[Dictionary] = [
	{"id": "R1", "center": Vector3(-4, 0, -13)},
	{"id": "R2", "center": Vector3(0, 0, -38)},
	{"id": "R3", "center": Vector3(40, 0, -12)},
	{"id": "R4", "center": Vector3(-14, 0, 30)},
	{"id": "R5", "center": Vector3(38, 0, 38)},
	{"id": "R6", "center": Vector3(-40, 0, -26)},
]

enum RackState { STANDING, FALLEN, BROKEN }

var state: int = RackState.STANDING
## Identificador del rack (lo asigna el nivel desde RACKS_001).
var rack_id := ""
## Prop de escena enlazado (el rack «de verdad» de las zonas);
## al caer, el prop se tumba con el sistema. Puede ser null: en
## ese caso el sistema crea su propio cuerpo mínimo en _ready.
var linked_prop: Node3D = null
## Avance de ruptura del Banco sobre el rack caído (segundos).
var break_progress := 0.0

var _barrier: StaticBody3D = null
var _own_visual: MeshInstance3D = null
## Cuerpo del rack de pie sin prop de escena (regla «nada
## traspasa nada», 2026-12-21): el visual propio es una
## estantería sólida de 2,6 × 2,6 × 0,5 y el jugador/Banco no
## pueden atravesarla mientras está de pie. Al caer se apaga
## (la barrera caída toma el relevo) y al romperse el paso
## queda libre del todo, como manda la mecánica.
var _standing_body: StaticBody3D = null

signal dropped(rack: ChaseRack)
signal made_noise(pos: Vector3, intensity: float)
signal broken_down(rack: ChaseRack)


func _ready() -> void:
	add_to_group("chase_racks")
	# La barrera física existe desde el principio pero SOLO
	# bloquea cuando el rack ha caído: de pie, el rack es
	# mobiliario al borde del paso; caído, cruza el paso entero.
	_barrier = StaticBody3D.new()
	_barrier.name = "FallenBarrier"
	_barrier.collision_layer = 1
	_barrier.collision_mask = 0
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = BARRIER_SIZE
	shape.shape = box
	shape.position.y = BARRIER_SIZE.y * 0.5
	_barrier.add_child(shape)
	var mesh := MeshInstance3D.new()
	var mesh_box := BoxMesh.new()
	mesh_box.size = BARRIER_SIZE
	mesh.mesh = mesh_box
	mesh.position.y = BARRIER_SIZE.y * 0.5
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.23, 0.24, 0.27)
	mat.metallic = 0.7
	mat.roughness = 0.45
	mesh.material_override = mat
	_barrier.add_child(mesh)
	_barrier.visible = false
	shape.disabled = true
	add_child(_barrier)
	if linked_prop == null:
		# Sin prop de escena (R1): cuerpo mínimo propio, una
		# estantería de pie junto al paso. El aspecto final es
		# la Etapa 5; esto solo marca el rack y su volumen.
		_own_visual = MeshInstance3D.new()
		var own_box := BoxMesh.new()
		own_box.size = Vector3(2.6, 2.6, 0.5)
		_own_visual.mesh = own_box
		_own_visual.position.y = 1.3
		var own_mat := StandardMaterial3D.new()
		own_mat.albedo_color = Color(0.25, 0.26, 0.3)
		own_mat.metallic = 0.7
		own_mat.roughness = 0.4
		_own_visual.material_override = own_mat
		add_child(_own_visual)
		_standing_body = StaticBody3D.new()
		_standing_body.name = "StandingBody"
		_standing_body.collision_layer = 1  # mundo_estatico
		_standing_body.collision_mask = 0
		var standing_cs := CollisionShape3D.new()
		var standing_box := BoxShape3D.new()
		standing_box.size = Vector3(2.6, 2.6, 0.5)
		standing_cs.shape = standing_box
		standing_cs.position.y = 1.3
		_standing_body.add_child(standing_cs)
		add_child(_standing_body)


## ¿Puede el jugador derribar este rack desde `player_pos`?
## Solo de pie y a distancia de uso.
func can_use(player_pos: Vector3) -> bool:
	return state == RackState.STANDING \
		and global_position.distance_to(player_pos) <= USE_RANGE


## Derriba el rack. Un solo uso: si no está de pie o el jugador
## está lejos, no pasa nada y devuelve false. Al caer: la
## barrera física cruza el paso, el prop enlazado se tumba,
## suena el ruido real y, si el Banco está pegado, se aturde.
## `bank` puede ser null (sin Banco no hay aturdimiento).
func try_drop(player_pos: Vector3, bank: Node3D) -> bool:
	if not can_use(player_pos):
		return false
	state = RackState.FALLEN
	break_progress = 0.0
	if _standing_body != null:
		var standing_cs := _standing_body.get_child(0) as CollisionShape3D
		if standing_cs != null:
			standing_cs.disabled = true
	_barrier.visible = true
	var shape := _barrier.get_child(0) as CollisionShape3D
	shape.disabled = false
	if linked_prop != null:
		# El prop se tumba sobre el paso (rotación de caída
		# alrededor de su base, ajuste de altura de greybox).
		linked_prop.rotation_degrees.z = 78.0
		linked_prop.position.y = 0.4
	elif _own_visual != null:
		_own_visual.rotation_degrees.z = 78.0
		_own_visual.position.y = 0.4
	made_noise.emit(global_position, NOISE_INTENSITY)
	if bank != null and bank.has_method("apply_stun") \
			and global_position.distance_to(bank.global_position) \
				<= STUN_RANGE:
		bank.apply_stun(STUN_TIME)
	dropped.emit(self)
	return true


## Ciclo del rack caído: si el Banco está junto a la barrera,
## la está rompiendo — se le retiene (apply_obstacle_hold) y
## el avance suma; a los BREAK_TIME segundos el rack queda
## roto y el paso libre. Si el Banco se aleja, el avance se
## conserva pero no suma (el daño al rack no se deshace).
## Devuelve si el rack se rompió en esta llamada.
func break_tick(delta: float, bank: Node3D) -> bool:
	if state != RackState.FALLEN or bank == null:
		return false
	if global_position.distance_to(bank.global_position) > BREAK_RANGE:
		return false
	if bank.has_method("apply_obstacle_hold"):
		bank.apply_obstacle_hold(delta + 0.05)
	break_progress += delta
	if break_progress < BREAK_TIME:
		return false
	state = RackState.BROKEN
	_barrier.visible = false
	var shape := _barrier.get_child(0) as CollisionShape3D
	shape.disabled = true
	broken_down.emit(self)
	return true


## Texto de ayuda cuando el jugador está en distancia de uso.
func get_prompt() -> String:
	if state == RackState.STANDING:
		return "[E] Derribar el rack"
	return ""
