class_name HarvestLordSystem
extends RefCounted
## Sistema de THE HARVEST LORD — Bloque 015 THE LEDGER (GDD §3K y §5).
##
## Logica pura y determinista (sin escena, probada headless). El
## senor de los alimentos y las medicinas no caza con los pies:
## caza con EL GRAN LIBRO — el registro de raciones y remedios
## del mundo, donde cada persona tiene una entrada y la entrada
## decide su mesa y su farmacia.
##
## - EL LIBRO (entradas con retardo): cada nodo completado,
##   escondite usado y explosion escribe una entrada con la
##   posicion DEL EVENTO (nunca la actual del jugador). El Lord
##   solo puede leer una entrada READ_DELAY segundos despues de
##   escrita — sabe donde ESTUVISTE con precision; jamas donde
##   estas — y las entradas ENVEJECEN: pasados ENTRY_TTL
##   segundos el libro ya no le sirve y la entrada se descarta.
## - PATRONES DE CAMPANA (el Threat Director hecho jefe): el
##   nivel registra tus habitos (escondites, EMP, loops de
##   puertas/ventanas). Con HABIT_THRESHOLD repeticiones de un
##   habito dominante despliega UNA contramedida (nunca todas,
##   regla de oro del §3I): escondites -> pre-inspecciona tu
##   escondite favorito; loops -> se pre-posiciona en tu punto
##   de loop; EMP -> su escolta protegida lo acelera (x1.25).
##   Si juegas contra tu propio estilo, no hay habito dominante
##   y no hay contramedida.
## - SIN LECTURA, A LEER: cuando no tiene entradas legibles, el
##   Lord vuelve a la terminal del libro a CONSULTARLO
##   (should_read): mientras lee esta quieto y vulnerable.
## - SENUELOS Y BORRADO: las estaciones de entrada falsa
##   escriben entradas inventadas que el Lord prioriza sobre
##   las reales; las terminales del libro BORRAN entradas.
## - LA CAIDA: quemar el LIBRO MAESTRO (control dentro del
##   archivo del este) le borra al instante todo el
##   conocimiento — entradas y patrones — y lo atrae al
##   archivo. Con los 5 nodos completados y el libro quemado,
##   SELLAR el archivo con el Lord dentro lo incapacita de
##   forma permanente: WHO KNOWS WHO pierde el pilar de la
##   cosecha y la memoria del Threat Director ENTRE niveles
##   queda destruida (premio sistemico del §3K). Sin su caida
##   la salida no se abre tras reconstruir el codigo.

const NODES_TOTAL := 5
const READ_DELAY := 6.0
const ENTRY_TTL := 50.0
const HABIT_THRESHOLD := 3
## El archivo del gran libro: la camara sellable del este (sala D).
const ARCHIVE_RECT := Rect2(10.5, -28.5, 18.0, 12.0)
## La terminal del libro en el salon: donde el Lord lee.
const BOOK_POSITION := Vector3(0, 0, -2)

var nodes_completed := 0
var board_armed := false
var master_book_burned := false
var defeated := false
var false_entries_used := 0
var erasures_used := 0
var entries_written := 0

var _entries: Array = []  # {kind, pos, age, is_false}
var _habits: Dictionary = {}  # kind -> count
var _habit_positions: Dictionary = {}  # kind -> ultima posicion


## Escribe una entrada en el libro: la posicion de un evento
## pasado. `age0` permite entradas ya legibles (la del libro
## maestro quemado: el Lord reacciona al instante).
func register_entry(kind: String, pos: Vector3, is_false := false, age0 := 0.0) -> void:
	if defeated:
		return
	_entries.append({"kind": kind, "pos": pos, "age": age0, "is_false": is_false})
	entries_written += 1
	if is_false:
		false_entries_used += 1


## Un nodo completado es la entrada mas fiable del libro: la
## posicion DEL NODO, y con los 5 el archivo queda listo.
func register_node_completed(node_id: String, node_pos: Vector3) -> void:
	nodes_completed += 1
	register_entry("node_" + node_id, node_pos)
	if nodes_completed >= NODES_TOTAL:
		board_armed = true


## Habito del jugador (escondite, EMP o loop): alimenta el
## patron dominante del que saldra la contramedida.
func register_habit(kind: String, pos: Vector3) -> void:
	if defeated:
		return
	_habits[kind] = int(_habits.get(kind, 0)) + 1
	_habit_positions[kind] = pos


func habit_count(kind: String) -> int:
	return int(_habits.get(kind, 0))


## El habito dominante con contramedida desplegada, o "" si
## ningun habito llega al umbral (jugar contra tu estilo lo
## deja sin contramedida). Nunca mas de una a la vez.
func countermeasure() -> String:
	var best := ""
	var best_count := HABIT_THRESHOLD - 1
	for kind in _habits:
		if int(_habits[kind]) > best_count:
			best_count = int(_habits[kind])
			best = String(kind)
	return best


## Donde se pre-posiciona la contramedida: el escondite
## favorito o el punto de loop repetido. El EMP no tiene
## posicion: su contramedida es la velocidad de la escolta.
func countermeasure_position() -> Vector3:
	var c := countermeasure()
	if c == "hiding" or c == "loop":
		return _habit_positions.get(c, Vector3.ZERO)
	return Vector3.ZERO


## Escolta protegida contra el EMP: el Lord se mueve mas
## rapido mientras esa contramedida esta desplegada.
func lord_speed_mult() -> float:
	return 1.25 if countermeasure() == "emp" else 1.0


## Entradas que el Lord ya puede leer (retardo cumplido).
func readable_entries() -> Array:
	var out: Array = []
	for e in _entries:
		if float(e["age"]) >= READ_DELAY:
			out.append(e)
	return out


func pending_count() -> int:
	return _entries.size() - readable_entries().size()


## Objetivo del Lord: la entrada FALSA legible mas reciente
## manda (los senuelos le venden un pasado inventado); despues,
## la entrada real legible mas reciente. Sin entradas legibles
## no hay objetivo: nunca conoce la posicion actual.
func lord_target() -> Dictionary:
	if defeated:
		return {"has_target": false, "position": Vector3.ZERO, "source": "none"}
	var readable := readable_entries()
	for i in range(readable.size() - 1, -1, -1):
		if bool(readable[i]["is_false"]):
			return {"has_target": true, "position": readable[i]["pos"], "source": "false_entry"}
	for i in range(readable.size() - 1, -1, -1):
		return {"has_target": true, "position": readable[i]["pos"], "source": String(readable[i]["kind"])}
	# Sin objetivo por entradas: la contramedida de patron lo
	# pre-posiciona (escondite favorito o punto de loop).
	var c := countermeasure()
	if c == "hiding" or c == "loop":
		return {"has_target": true, "position": countermeasure_position(), "source": "counter_" + c}
	return {"has_target": false, "position": Vector3.ZERO, "source": "none"}


## Sin objetivo, el Lord debe volver al libro a consultarlo:
## mientras lee esta quieto (vulnerable, §3K).
func should_read() -> bool:
	if defeated:
		return false
	return not bool(lord_target()["has_target"])


## Terminal del libro: borra todas las entradas escritas.
## Devuelve cuantas habia. Los patrones NO se borran asi:
## eso solo lo hace quemar el libro maestro.
func erase_entries() -> int:
	var n := _entries.size()
	_entries.clear()
	if n > 0:
		erasures_used += 1
	return n


## Quemar el LIBRO MAESTRO: le borra al instante todo el
## conocimiento (entradas y patrones) y escribe la unica
## entrada que el Lord lee al momento — la del propio libro
## ardiendo, que lo atrae al archivo.
func burn_master_book(pos: Vector3) -> bool:
	if defeated or master_book_burned:
		return false
	master_book_burned = true
	_entries.clear()
	_habits.clear()
	_habit_positions.clear()
	register_entry("master_book", pos, false, READ_DELAY)
	return true


static func is_in_archive(pos: Vector3) -> bool:
	return ARCHIVE_RECT.has_point(Vector2(pos.x, pos.z))


static func archive_center() -> Vector3:
	return Vector3(19.5, 0, -22.5)


## El sellado del archivo exige los 5 nodos, el libro maestro
## quemado y el Lord dentro del archivo.
func can_seal(lord_pos: Vector3) -> bool:
	return board_armed and master_book_burned and not defeated and is_in_archive(lord_pos)


## Sella el archivo con el Lord dentro: incapacitado
## permanente. Devuelve el pilar perdido ("cosecha") o "".
func seal(lord_pos: Vector3) -> String:
	if not can_seal(lord_pos):
		return ""
	defeated = true
	_entries.clear()
	return "cosecha"


func tick(delta: float) -> void:
	var kept: Array = []
	for e in _entries:
		e["age"] = float(e["age"]) + delta
		if float(e["age"]) <= ENTRY_TTL:
			kept.append(e)
	_entries = kept


func summary() -> String:
	if defeated:
		return "HARVEST LORD SELLADO EN EL ARCHIVO · PILAR COSECHA PERDIDO"
	if master_book_burned:
		return "LIBRO MAESTRO QUEMADO · ARCHIVO %s · NODOS %d/5" % [
			"LISTO" if board_armed else "pendiente", nodes_completed]
	var c := countermeasure()
	return "ENTRADAS %d (%d legibles) · CONTRAMEDIDA %s · NODOS %d/5" % [
		_entries.size(), readable_entries().size(),
		c if c != "" else "ninguna", nodes_completed]
