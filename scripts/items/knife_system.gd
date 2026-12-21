class_name TrapKnifeSystem
extends Node3D
## El cuchillo de las trampas de monedas — DECISIÓN de Sr. Stone
## (2026-12-20 19:50 AST, DECISION-CUCHILLO-TRAMPAS-2026-12-20):
## el cuchillo para cortar las bolsas NO se lleva encima. Cuando
## un jugador cae en una trampa, el cuchillo APARECE en el punto
## MÁS LEJANO de los 4 del mapa — medido por distancia de RUTA
## sobre la malla de navegación, no en línea recta — y cortar
## EXIGE tenerlo: el atrapado llega cojeando hasta él, o un
## compañero lo trae.
##
## Reglas del dictado, tal cual:
## - Una sola instancia en el mundo: si otra trampa se dispara
##   con el cuchillo fuera (en el mundo o en una mano), no se
##   mueve ni se duplica.
## - Tras cortar, el cuchillo se retira del mundo (vuelve al
##   sistema; no es arma de inventario ni se puede guardar).
## - Si aparece y nadie cae en otra trampa, queda donde está
##   hasta el próximo evento.
## - Telemetría: knife_spawn (punto elegido y las distancias a
##   los 4), knife_pickup, knife_cut.
##
## La señal es la gramática de hallazgos del proyecto: destello
## cálido breve (el naranja Bitcoin) visible SOLO de cerca
## (< GLINT_RANGE), y recogida deliberada a <= PICKUP_RANGE con
## [E] — el mismo gesto que las piezas de LA HALVIN-GUN. La
## recogida se resuelve en el ciclo de este sistema y NO entra
## en la cadena de interacción del nivel: el orden validado de
## _try_interact (el que mide la huella dorada) no se altera, y
## los 4 puntos no se solapan con ningún escondite de pieza.
##
## Construcción modular: TODOS los valores viven AQUÍ — la
## tabla de los 4 puntos incluida; mover un punto es cambiar
## una línea.

signal knife_spawned(point_id: String)
signal knife_picked(body: Node3D)
signal knife_consumed()

## Recoger es un gesto deliberado y cercano (m): el mismo
## radio que las piezas de la Halvin-Gun.
const PICKUP_RANGE := 1.3
## La señal solo existe de cerca (m): el mismo radio que la
## gramática de hallazgos.
const GLINT_RANGE := 8.0
## El destello: un pulso cálido por periodo, breve — la norma
## de la gramática (intermitente, nunca faro permanente).
const GLINT_PERIOD := 1.6
const GLINT_PEAK := 2.6
## El naranja Bitcoin de la señal: el único color cálido del
## mundo físico, el mismo de las piezas y de la extracción.
const GLINT_COLOR := Color(1.0, 0.55, 0.1)
## Altura de la hoja sobre su objeto (m): el cuchillo se posa
## encima de la caja/carro/escritorio de su punto.
const BLADE_HEIGHT := 0.62

## LOS 4 PUNTOS (la tabla única de colocación): un extremo por
## zona de la coraza, cada uno sobre un objeto con sentido de
## mundo. Verificados contra la malla de navegación real del
## nivel construido (punto sobre la malla, zona alcanzable).
const SPAWN_POINTS_001: Array[Dictionary] = [
	# H — El Muelle de Recepción: la caja de herramientas junto
	# al mostrador de recepción, al oeste de donde Miss Bunny
	# recibe (0, +30,5); el spawn del jugador queda en (0, +44).
	{"id": "H", "zone": "H — El Muelle de Recepción",
		"prop": "caja de herramientas del muelle",
		"pos": Vector3(-10, 0, 34), "rot_y": 0.4},
	# J — El Archivo de la Deuda: el escritorio de seguridad
	# del fondo oeste de la banda norte, lejos del despacho
	# sellado del Banker (0, −46) y del Nodo J (18, −37).
	{"id": "J", "zone": "J — El Archivo de la Deuda",
		"prop": "escritorio de seguridad del Archivo",
		"pos": Vector3(-38, 0, -40), "rot_y": -0.3},
	# K — La Tesorería y la Esclusa: el carro de mantenimiento
	# de la mitad norte de la banda este; la esclusa queda en
	# (+51,5, 0) y el terminal del Ledger en (+44, −26).
	{"id": "K", "zone": "K — La Tesorería y la Esclusa",
		"prop": "carro de mantenimiento de la Tesorería",
		"pos": Vector3(42, 0, -14), "rot_y": 1.2},
	# L — El Anillo de Mantenimiento: el carro de mantenimiento
	# de la mitad sur de la banda oeste; la espina de casilleros
	# de los conductos queda en (−50,6, 0,5), sin solapar.
	{"id": "L", "zone": "L — El Anillo de Mantenimiento",
		"prop": "carro de mantenimiento del Anillo",
		"pos": Vector3(-44, 0, 14), "rot_y": -1.1},
]

enum KnifeState { ABSENT, IN_WORLD, HELD }

var _state: int = KnifeState.ABSENT
var _point_index := -1
var _holder: Node3D = null
var _player: Node3D = null
var _time := 0.0
var _blade: Node3D = null
var _blade_mat: StandardMaterial3D = null


func _ready() -> void:
	add_to_group("trap_knife_system")
	_build_points()
	_build_blade()


## Los objetos de los 4 puntos: marcadores funcionales mínimos
## (una caja de herramientas sobria, metal frío, como la bolsa
## de las trampas) — el vestido diferenciado por zona es la
## Etapa 5. Sin colisión propia que aprender: son mueble bajo
## junto a la pared, fuera de las rutas de persecución.
func _build_points() -> void:
	for data in SPAWN_POINTS_001:
		var prop := Node3D.new()
		prop.name = "KnifePoint_" + String(data["id"])
		prop.position = data["pos"]
		prop.rotation.y = float(data["rot_y"])
		var box := MeshInstance3D.new()
		var mesh := BoxMesh.new()
		mesh.size = Vector3(0.9, 0.5, 0.5)
		box.mesh = mesh
		box.position.y = 0.25
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color(0.36, 0.38, 0.4)
		mat.metallic = 0.7
		mat.roughness = 0.5
		box.material_override = mat
		prop.add_child(box)
		var lid := MeshInstance3D.new()
		var lid_mesh := BoxMesh.new()
		lid_mesh.size = Vector3(0.94, 0.07, 0.54)
		lid.mesh = lid_mesh
		lid.position.y = 0.53
		var lid_mat := StandardMaterial3D.new()
		lid_mat.albedo_color = Color(0.3, 0.31, 0.33)
		lid_mat.metallic = 0.7
		lid_mat.roughness = 0.45
		lid.material_override = lid_mat
		prop.add_child(lid)
		add_child(prop)


## La hoja: una lámina clara con mango oscuro, posada sobre el
## objeto de su punto. Nace invisible (el cuchillo no existe
## hasta que una trampa lo llama) y su material lleva la
## emisión de la señal, a cero hasta que el ciclo la pulsa.
func _build_blade() -> void:
	_blade = Node3D.new()
	_blade.name = "TrapKnife"
	_blade.visible = false
	var steel := MeshInstance3D.new()
	var steel_mesh := BoxMesh.new()
	steel_mesh.size = Vector3(0.035, 0.015, 0.3)
	steel.mesh = steel_mesh
	steel.position = Vector3(0, 0, -0.06)
	_blade_mat = StandardMaterial3D.new()
	_blade_mat.albedo_color = Color(0.85, 0.86, 0.88)
	_blade_mat.metallic = 0.9
	_blade_mat.roughness = 0.25
	_blade_mat.emission_enabled = true
	_blade_mat.emission = GLINT_COLOR
	_blade_mat.emission_energy_multiplier = 0.0
	steel.material_override = _blade_mat
	_blade.add_child(steel)
	var grip := MeshInstance3D.new()
	var grip_mesh := BoxMesh.new()
	grip_mesh.size = Vector3(0.045, 0.03, 0.12)
	grip.mesh = grip_mesh
	grip.position = Vector3(0, 0, 0.14)
	var grip_mat := StandardMaterial3D.new()
	grip_mat.albedo_color = Color(0.12, 0.09, 0.07)
	grip_mat.roughness = 0.8
	grip.material_override = grip_mat
	_blade.add_child(grip)
	add_child(_blade)


## El nivel entrega al jugador: la señal y la recogida se
## deciden contra su posición, como en los demás sistemas.
func setup(player: Node3D) -> void:
	_player = player


## Vigila las trampas del campo: al dispararse una, el cuchillo
## aparece (si no está fuera); al cortarse una bolsa, el
## cuchillo que lo hizo se retira del mundo.
func watch_traps(traps: Array) -> void:
	for trap in traps:
		if trap == null:
			continue
		if not trap.triggered.is_connected(_on_trap_triggered):
			trap.triggered.connect(_on_trap_triggered)
		if not trap.cut_free.is_connected(_on_trap_cut_free):
			trap.cut_free.connect(_on_trap_cut_free)


# --- La aparición ------------------------------------------------

## Una trampa se disparó sobre `body`: si el cuchillo no está
## fuera, aparece en el punto más lejano POR RUTA desde el
## cuerpo. Si ya está fuera (en el mundo o en una mano), no se
## mueve ni se duplica — una sola instancia, por dictado.
func _on_trap_triggered(body: Node3D) -> void:
	if body == null:
		return
	spawn_for(body.global_position)


## Lo mismo, por posición (la API que el nivel y las pruebas
## comparten). Devuelve el id del punto elegido, o "" si el
## cuchillo ya estaba fuera y no apareció.
func spawn_for(from_pos: Vector3) -> String:
	if _state != KnifeState.ABSENT:
		return ""
	var choice := choose_farthest_point(from_pos)
	_point_index = int(choice["index"])
	_state = KnifeState.IN_WORLD
	var data: Dictionary = SPAWN_POINTS_001[_point_index]
	_blade.position = Vector3(data["pos"]) \
		+ Vector3(0, BLADE_HEIGHT, 0)
	_blade.rotation.y = float(data["rot_y"])
	_blade.visible = true
	Telemetry.record("knife_spawn", {
		"point": String(data["id"]),
		"zone": String(data["zone"]),
		"distances": choice["distances"],
		"from": [snappedf(from_pos.x, 0.1), snappedf(from_pos.z, 0.1)],
	})
	knife_spawned.emit(String(data["id"]))
	return String(data["id"])


## El punto más lejano de los 4 desde `from_pos`, por distancia
## de RUTA. Devuelve el índice, el id y el diccionario de las 4
## distancias medidas (la telemetría del dictado).
func choose_farthest_point(from_pos: Vector3) -> Dictionary:
	var distances := {}
	var best_index := 0
	var best_dist := -1.0
	for i in SPAWN_POINTS_001.size():
		var data: Dictionary = SPAWN_POINTS_001[i]
		var d := path_distance(from_pos, Vector3(data["pos"]))
		distances[String(data["id"])] = snappedf(d, 0.1) if d != INF else -1.0
		if d > best_dist:
			best_dist = d
			best_index = i
	if best_dist == INF:
		# Ningún punto tiene ruta (la malla no cubre el origen o
		# aún no sincronizó): la euclidiana decide, para que el
		# cuchillo nunca deje de aparecer. No es el caso en el
		# 001, cuyas cuatro zonas están conectadas.
		best_dist = -1.0
		for i in SPAWN_POINTS_001.size():
			var data: Dictionary = SPAWN_POINTS_001[i]
			var d := from_pos.distance_to(Vector3(data["pos"]))
			distances[String(data["id"])] = snappedf(d, 0.1)
			if d > best_dist:
				best_dist = d
				best_index = i
	return {"index": best_index,
		"id": String(SPAWN_POINTS_001[best_index]["id"]),
		"distances": distances}


## Distancia de RUTA entre dos posiciones: la longitud de la
## polilínea que devuelve el servidor de navegación con su
## funnel estándar — la distancia caminable mínima sobre la
## malla. Sin ruta (path vacío) devuelve INF: un punto
## inalcanzable no puede ganar. Si NINGÚN punto tuviera ruta
## (no es el caso en el 001: las cuatro zonas están
## conectadas), se cae a la euclidiana para que el cuchillo
## nunca deje de aparecer.
func path_distance(from_pos: Vector3, to_pos: Vector3) -> float:
	var map := get_world_3d().get_navigation_map() \
		if is_inside_tree() else RID()
	if map.is_valid():
		var path := NavigationServer3D.map_get_path(
			map, from_pos, to_pos, true)
		if path.size() >= 2:
			var total := 0.0
			for i in range(1, path.size()):
				total += path[i].distance_to(path[i - 1])
			return total
		if path.size() == 1:
			return 0.0
	return INF


# --- La recogida y el consumo -------------------------------------

## Recoger el cuchillo: gesto deliberado a <= PICKUP_RANGE.
## El cuchillo sale del mundo y queda en la mano de `body` —
## sin entrar en ningún inventario: solo este sistema sabe
## quién lo lleva, y solo sirve para cortar bolsas.
func try_pickup(body: Node3D) -> bool:
	if _state != KnifeState.IN_WORLD or body == null:
		return false
	if body.global_position.distance_to(_blade.global_position) \
			> PICKUP_RANGE:
		return false
	_state = KnifeState.HELD
	_holder = body
	_blade.visible = false
	var data: Dictionary = SPAWN_POINTS_001[_point_index]
	Telemetry.record("knife_pickup", {
		"point": String(data["id"]), "zone": String(data["zone"])})
	knife_picked.emit(body)
	return true


## Una bolsa se cortó: el cuchillo que lo hizo se retira del
## mundo — vuelve al sistema, no se guarda. (Sin cuchillo no
## hay corte posible, así que al llegar aquí siempre hay un
## portador; si no lo hubiera, no hay nada que retirar.)
func _on_trap_cut_free(_body: Node3D) -> void:
	consume_knife()


func consume_knife() -> void:
	if _state != KnifeState.HELD:
		return
	var data: Dictionary = SPAWN_POINTS_001[_point_index]
	Telemetry.record("knife_cut", {
		"point": String(data["id"]), "zone": String(data["zone"])})
	_state = KnifeState.ABSENT
	_holder = null
	_point_index = -1
	_blade.visible = false
	knife_consumed.emit()


# --- Estado -------------------------------------------------------

func is_in_world() -> bool:
	return _state == KnifeState.IN_WORLD


func is_held() -> bool:
	return _state == KnifeState.HELD


func is_held_by(body: Node3D) -> bool:
	return _state == KnifeState.HELD and _holder == body


func holder() -> Node3D:
	return _holder


## El id del punto donde está el cuchillo ("H"/"J"/"K"/"L"),
## o "" si no está fuera.
func current_point_id() -> String:
	if _point_index < 0:
		return ""
	return String(SPAWN_POINTS_001[_point_index]["id"])


## La zona que el aviso al jugador debe nombrar: si el cuchillo
## ya está en el mundo, la de su punto; si aún no ha aparecido,
## la del punto donde aparecerá desde `from_pos` (la misma
## elección determinista que hará el spawn un instante después,
## con las mismas entradas). "" cuando no hay punto que anunciar
## (el cuchillo está en una mano): el nivel cae a su aviso general.
func announce_zone(from_pos: Vector3) -> String:
	if _state == KnifeState.IN_WORLD and _point_index >= 0:
		return String(SPAWN_POINTS_001[_point_index]["zone"])
	if _state == KnifeState.ABSENT:
		var choice := choose_farthest_point(from_pos)
		return String(SPAWN_POINTS_001[int(choice["index"])]["zone"])
	return ""


## La posición del cuchillo en el mundo (sobre su objeto), o
## el origen si no está fuera.
func knife_position() -> Vector3:
	return _blade.global_position if _blade != null else Vector3.ZERO


## El punto de aparición por su id (la tabla, sin estado).
static func point_position(point_id: String) -> Vector3:
	for data in SPAWN_POINTS_001:
		if String(data["id"]) == point_id:
			return Vector3(data["pos"])
	return Vector3.ZERO


# --- Ciclo --------------------------------------------------------

## Ciclo del sistema (lo mueve el nivel): el pulso del destello
## por distancia y la recogida con [E] a corta distancia.
func tick(delta: float) -> void:
	_time += delta
	if _state != KnifeState.IN_WORLD or _player == null:
		return
	# El destello: solo de cerca, un pulso breve por periodo.
	var d := _player.global_position.distance_to(
		_blade.global_position)
	if d <= GLINT_RANGE:
		var phase := fmod(_time, GLINT_PERIOD) / GLINT_PERIOD
		_blade_mat.emission_energy_multiplier = pow(
			maxf(0.0, sin(phase * TAU)), 3.0) * GLINT_PEAK
	else:
		_blade_mat.emission_energy_multiplier = 0.0
	# La recogida: el gesto deliberado de siempre, [E] a
	# <= PICKUP_RANGE — resuelto aquí para no tocar la cadena
	# de interacción validada del nivel.
	if d <= PICKUP_RANGE \
			and Input.is_action_just_pressed("interact"):
		try_pickup(_player)
