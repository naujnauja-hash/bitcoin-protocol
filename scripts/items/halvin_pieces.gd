class_name HalvinPieces
extends Node3D
## Las 5 piezas de LA HALVIN-GUN y sus escondites del Bloque 001
## — Etapa 4 (PROPUESTA-ESCONDITES-5-PIEZAS-BLOQUE-001-2026-12-20,
## APROBADA por Sr. Stone; lógica del estudio ESTUDIO-LOGICA-
## ESCONDITES-PIEZAS-2026-12-20).
##
## La cacería completa vive en el Bloque 001 (decisión de
## Sr. Stone que sustituye la colocación de campaña anterior):
## cinco piezas, cinco zonas, cinco decisiones DISTINTAS —
## gratis la lección, rodeo la segunda, ruido la tercera,
## paciencia la cuarta, riesgo la quinta. La dificultad sube
## por COSTE, nunca oscureciendo la señal (nada de pixel
## hunting): la señal es una sola y se aprende una vez.
##
## LA SEÑAL: un destello cálido breve (el naranja Bitcoin, el
## único color cálido del mundo físico) visible SOLO de cerca
## (< GLINT_RANGE). Sin faros lejanos y sin marcadores en
## pantalla para lo no visto.
##
## EL REGISTRO (híbrido, como el de las pistas): cada pieza
## vive en uno de tres estados — SIN VER / VISTA (con su zona)
## / RECOGIDA — y el registro solo sabe lo que el jugador ha
## visto. «Vista» se decide por un canal justo y declarado:
## distancia <= SEEN_RANGE con LÍNEA DE VISIÓN real (un rayo
## del ojo del jugador al centro de la pieza, bloqueado por el
## mundo estático) — el mismo principio de percepción sin magia
## de todo el juego: nadie registra lo que no ha podido ver.
##
## La recogida concede el componente a través del cuerpo de
## siempre (Frankenstein.collect_component, vía la señal
## piece_collected que el nivel escucha): este sistema es el
## registro y la colocación; el inventario sigue siendo el de
## Frankenstein y la pieza «halvin» del ArsenalSystem se sigue
## concediendo al ENSAMBLAR en el taller.
##
## Construcción modular (orden de producción del Bloque 001):
## TODOS los valores viven AQUÍ, en una sola tabla
## (PLACEMENTS_001): mover una pieza es cambiar una línea.

signal piece_seen(piece_id: String)
signal piece_collected(piece_id: String)

## La señal solo existe de cerca: destello y registro «vista»
## comparten este radio (m). Más lejos, la pieza es mundo.
const GLINT_RANGE := 8.0
const SEEN_RANGE := 8.0
## Recoger es un gesto deliberado y cercano (m): más corto que
## el radio común de recogibles — la pieza no se recoge «de
## paso» al cruzar la sala, hay que llegar a su mueble.
const PICKUP_RANGE := 1.3
## Cadencia de la comprobación de visión (s): cuatro veces por
## segundo basta para registrar lo visto al pasar, sin pagar un
## rayo por frame y pieza.
const SEEN_PERIOD := 0.25
## Altura del ojo del jugador para el rayo de visión (m).
const EYE_HEIGHT := 1.6
## El destello: un pulso cálido por periodo, breve (la norma
## del estudio: destello intermitente, nunca faro permanente).
const GLINT_PERIOD := 1.6
const GLINT_PEAK := 2.6

enum PieceState { UNSEEN, SEEN, COLLECTED }

## LOS CINCO ESCONDITES (la tabla única de colocación).
## id = el componente de Frankenstein.COMPONENTS; pos = el
## suelo del mueble; prop = el mueble que HalvinPiece construye.
const PLACEMENTS_001: Array[Dictionary] = [
	# 1 · LA LECCIÓN (gratis): sobre el banco del taller de la
	# Zona C, iluminado, en la ruta natural de entrada — enseña
	# el destello y el registro. El taller está en (-26, 0, -8);
	# el banco va 1,2 m al este, fuera de su radio de estación.
	{"id": "wooden_frame", "name": "Estructura de madera",
		"zone": "C — West Hall (el taller)", "zone_short": "C",
		"pos": Vector3(-24.8, 0, -8), "prop": "bench"},
	# 2 · EL RODEO (fácil): el armario eléctrico del fondo de la
	# Zona D — se ve desde la puerta entre los racks, se llega
	# rodeando; las bobinas viven con la distribución eléctrica.
	{"id": "copper_coil", "name": "Bobina de cobre",
		"zone": "D — Network Room", "zone_short": "D",
		"pos": Vector3(24.5, 0, -27.4), "prop": "cabinet"},
	# 3 · EL RUIDO (media): la caja de control del cuarto de
	# bombas de la Cisterna, tras vadear el vaso — la placa ES
	# el control de las bombas; llegar cuesta chapoteo.
	{"id": "circuit_board", "name": "Placa electrónica",
		"zone": "I — La Cisterna (cuarto de bombas)",
		"zone_short": "I",
		"pos": Vector3(12, 0, 20.5), "prop": "control"},
	# 4 · LA PACIENCIA (media-alta): la fila de casilleros de la
	# espina de conductos de L — sin cámaras, pero con sensores
	# de suelo y la patrulla; un casillero entreabierto con su
	# orden de trabajo es la única pista además del destello.
	{"id": "cables", "name": "Cables y conectores",
		"zone": "L — Anillo de Mantenimiento (la espina)",
		"zone_short": "L",
		"pos": Vector3(-50.6, 0, 0.5), "prop": "lockers"},
	# 5 · EL RIESGO (alta, el examen): la sala del Ledger del
	# Archivo, al borde del despacho sellado del Banker — la
	# maquinaria embargada como garantía de deudas; se ve desde
	# temprano al cruzar hacia F, tomarla exige conocer la
	# patrulla. Es el corazón del dominio del Banquero. La caja
	# va en la esquina SE del despacho (x=6.4): pegada a su
	# borde, fuera del eje de su puerta de bóveda.
	{"id": "industrial_parts", "name": "Piezas industriales",
		"zone": "J — El Archivo de la Deuda (sala del Ledger)",
		"zone_short": "J",
		"pos": Vector3(6.4, 0, -40.8), "prop": "crate"},
]

var _bodies: Dictionary = {}   # id -> HalvinPiece
var _states: Dictionary = {}   # id -> PieceState
var _player: Node3D = null
var _seen_timer := 0.0
var _time := 0.0


func _ready() -> void:
	add_to_group("halvin_pieces")
	for data in PLACEMENTS_001:
		var body := HalvinPiece.new()
		body.piece_id = String(data["id"])
		body.item_id = String(data["id"])
		body.display_name = String(data["name"])
		body.zone_label = String(data["zone"])
		body.prop_kind = String(data["prop"])
		body.name = "HalvinPiece_" + String(data["id"])
		body.position = data["pos"]
		add_child(body)
		_bodies[String(data["id"])] = body
		_states[String(data["id"])] = PieceState.UNSEEN


## El nivel entrega al jugador: la señal y el registro se
## deciden contra su posición y su ojo, nadie más.
func setup(player: Node3D) -> void:
	_player = player


## Ciclo del sistema (lo mueve el nivel): el pulso del destello
## por distancia y la comprobación de visión a su cadencia.
func tick(delta: float) -> void:
	_time += delta
	if _player == null:
		return
	var ppos := _player.global_position
	# El destello: solo de cerca, un pulso breve por periodo.
	var phase := fmod(_time, GLINT_PERIOD) / GLINT_PERIOD
	var pulse := pow(maxf(0.0, sin(phase * TAU)), 3.0) * GLINT_PEAK
	for id in _bodies:
		var body := _bodies[id] as HalvinPiece
		if _states[id] == PieceState.COLLECTED:
			continue
		var d := ppos.distance_to(body.global_position)
		body.set_glint(pulse if d <= GLINT_RANGE else 0.0)
	# La visión: a su cadencia, no por frame.
	_seen_timer -= delta
	if _seen_timer > 0.0:
		return
	_seen_timer = SEEN_PERIOD
	for id in _bodies:
		if _states[id] != PieceState.UNSEEN:
			continue
		var body := _bodies[id] as HalvinPiece
		if ppos.distance_to(body.global_position) > SEEN_RANGE:
			continue
		if _has_line_of_sight(body):
			_states[id] = PieceState.SEEN
			piece_seen.emit(id)


## Línea de visión real: un rayo del ojo del jugador al centro
## de la pieza contra el mundo estático (capa 1). Si algo del
## mundo lo corta, la pieza no se ha visto — sin magia.
func _has_line_of_sight(body: HalvinPiece) -> bool:
	var space := get_world_3d().direct_space_state
	if space == null or _player == null:
		return false
	var from := _player.global_position + Vector3(0, EYE_HEIGHT, 0)
	var query := PhysicsRayQueryParameters3D.create(
		from, body.sight_point(), 1)
	if _player is CollisionObject3D:
		query.exclude = [(_player as CollisionObject3D).get_rid()]
	var hit := space.intersect_ray(query)
	return hit.is_empty()


# --- Registro --------------------------------------------------

func state_of(piece_id: String) -> int:
	return int(_states.get(piece_id, PieceState.UNSEEN))


func name_of(piece_id: String) -> String:
	var body := _bodies.get(piece_id) as HalvinPiece
	return body.display_name if body != null else piece_id


func zone_of(piece_id: String) -> String:
	var body := _bodies.get(piece_id) as HalvinPiece
	return body.zone_label if body != null else ""


func body_of(piece_id: String) -> HalvinPiece:
	return _bodies.get(piece_id) as HalvinPiece


func collected_count() -> int:
	var n := 0
	for id in _states:
		if _states[id] == PieceState.COLLECTED:
			n += 1
	return n


func total_count() -> int:
	return PLACEMENTS_001.size()


func all_collected() -> bool:
	return collected_count() == total_count()


## La pieza recogible ahora: la no recogida más cercana dentro
## del radio deliberado de recogida ("" si ninguna).
func nearest_collectable(player_pos: Vector3) -> String:
	var best := ""
	var best_dist := PICKUP_RANGE
	for id in _bodies:
		if _states[id] == PieceState.COLLECTED:
			continue
		var body := _bodies[id] as HalvinPiece
		var d := player_pos.distance_to(body.global_position)
		if d <= best_dist:
			best = id
			best_dist = d
	return best


## Recoger una pieza: desaparece solo la pieza (el mueble del
## escondite y su colisión permanecen en el mundo — arreglo
## del playtest 2026-12-20) y el registro la marca RECOGIDA.
## La concesión del componente la hace el nivel al escuchar
## la señal.
func collect(piece_id: String) -> bool:
	var body := _bodies.get(piece_id) as HalvinPiece
	if body == null or _states.get(piece_id, PieceState.COLLECTED) \
			== PieceState.COLLECTED:
		return false
	if not body.collect():
		return false
	_states[piece_id] = PieceState.COLLECTED
	piece_collected.emit(piece_id)
	return true


## Lo que falta, como el registro lo sabe: las piezas VISTAS
## con su zona, y el CONTEO de las no localizadas — de lo no
## visto el registro no conoce la zona y no la inventa.
func missing_report() -> Dictionary:
	var seen: Array = []
	var unseen := 0
	for data in PLACEMENTS_001:
		var id := String(data["id"])
		match int(_states.get(id, PieceState.UNSEEN)):
			PieceState.SEEN:
				seen.append({"id": id, "name": String(data["name"]),
					"zone": String(data["zone"])})
			PieceState.UNSEEN:
				unseen += 1
	return {"seen": seen, "unseen_count": unseen}


## El texto del aviso de la esclusa (lo muestra el nivel antes
## de sellar la salida): qué queda, dónde se vio lo visto, y
## cuánto falta por localizar — nunca el mapa de lo no visto.
func warning_text() -> String:
	var rep := missing_report()
	var parts: Array[String] = []
	for entry in rep["seen"]:
		parts.append("%s (vista en %s)" % [String(entry["name"]),
			String(entry["zone"])])
	var txt := "LA ESCLUSA PUEDE SELLARSE SIN TODAS LAS PIEZAS DE LA HALVIN-GUN."
	if not parts.is_empty():
		txt += " Sin recoger: " + "; ".join(parts) + "."
	var unseen := int(rep["unseen_count"])
	if unseen > 0:
		txt += " Y %d pieza(s) más sin localizar." % unseen
	txt += " Vuelve por ellas, o confirma la salida: pulsa [E] junto al punto de extracción (o entra de nuevo en la zona) para salir igualmente."
	return txt


## Las zonas de lo visto y no recogido, en corto (para la
## rueda del arsenal): «D · J». Vacío si nada se ha visto.
func seen_zones_text() -> String:
	var zones: Array[String] = []
	for data in PLACEMENTS_001:
		if _states.get(String(data["id"]), PieceState.UNSEEN) \
				== PieceState.SEEN:
			zones.append(String(data["zone_short"]))
	return " · ".join(zones)


## El registro completo, línea por pieza, en el orden de la
## cacería: RECOGIDA / VISTA con su zona / SIN LOCALIZAR.
func registry_lines() -> Array[String]:
	var lines: Array[String] = []
	for data in PLACEMENTS_001:
		var id := String(data["id"])
		match int(_states.get(id, PieceState.UNSEEN)):
			PieceState.COLLECTED:
				lines.append("RECOGIDA — %s (%s)" % [
					String(data["name"]), String(data["zone"])])
			PieceState.SEEN:
				lines.append("VISTA — %s (%s)" % [
					String(data["name"]), String(data["zone"])])
			_:
				lines.append("SIN LOCALIZAR — %s" % String(data["name"]))
	return lines
