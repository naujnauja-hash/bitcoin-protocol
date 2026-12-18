class_name AscentSystem
extends RefCounted
## Sistema de THE ASCENT — Bloque 004 (GDD §5, Acto I).
##
## Logica pura y determinista (sin escena, probada headless). La
## novedad del bloque es la VERTICALIDAD: pozos de ascensores con
## rampas interiores, conductos y una pasarela superior que sirve
## de ruta de loop — el Banco Central patrulla la planta y no sube
## por los pozos, asi que la altura es territorio del jugador, con
## un precio: arriba espera el primer dron HUNTER del juego.
##
## Piezas:
## - Bandas de altura: PLANTA (suelo), CONDUCTO (rampas de los
##   pozos, en transito) y PASARELA (la planta alta). El nivel las
##   usa para el HUD y para registrar el uso de cada pozo.
## - Uso de pozos: cada subida por un pozo se registra por lado
##   (oeste/este); es el patron vertical que el Threat Director
##   podra aprender en bloques posteriores.
## - El Hunter: dormido en su bahia mientras el jugador trabaja la
##   planta; se ACTIVA cuando caen 2 de los 3 nodos — «al final
##   aparece el primer dron Hunter» (GDD §5) — y desde entonces
##   caza en todo el bloque, pasarela incluida.

const HUNTER_NODE_THRESHOLD := 2
const MID_Y := 1.8
const UPPER_Y := 3.5
const SHAFTS := ["west", "east"]

var nodes_completed := 0
var hunter_active := false
var hunter_activated_at_nodes := -1
var shaft_uses := {"west": 0, "east": 0}
var _last_band := "planta"
var _in_shaft := ""


static func altitude_band(pos: Vector3) -> String:
	if pos.y >= UPPER_Y:
		return "pasarela"
	if pos.y >= MID_Y:
		return "conducto"
	return "planta"


static func altitude_label(pos: Vector3) -> String:
	match altitude_band(pos):
		"pasarela":
			return "PASARELA SUPERIOR"
		"conducto":
			return "CONDUCTO VERTICAL"
	return "PLANTA BAJA"


## Pozo por posicion horizontal: el oeste es x < -10.5 y el este
## x > 10.5 (la misma division por tercios que los pasillos).
static func shaft_at(pos: Vector3) -> String:
	if pos.x < -10.5:
		return "west"
	if pos.x > 10.5:
		return "east"
	return ""


## Registra la banda actual del jugador y detecta las subidas:
## entrar en la banda de conducto desde la planta cuenta como uso
## del pozo de ese lado. Devuelve el pozo usado o "".
func track_altitude(pos: Vector3) -> String:
	var band := altitude_band(pos)
	var used := ""
	if band == "conducto" and _last_band == "planta":
		_in_shaft = shaft_at(pos)
		if _in_shaft != "":
			shaft_uses[_in_shaft] = int(shaft_uses.get(_in_shaft, 0)) + 1
			used = _in_shaft
	elif band == "planta":
		_in_shaft = ""
	_last_band = band
	return used


func set_nodes_completed(n: int) -> void:
	nodes_completed = n


func hunter_should_activate() -> bool:
	return not hunter_active and nodes_completed >= HUNTER_NODE_THRESHOLD


## Activa el Hunter: devuelve true solo la primera vez.
func activate_hunter() -> bool:
	if hunter_active:
		return false
	hunter_active = true
	hunter_activated_at_nodes = nodes_completed
	return true


func summary() -> String:
	return "POZOS O:%d E:%d · HUNTER %s" % [
		int(shaft_uses.get("west", 0)), int(shaft_uses.get("east", 0)),
		"ACTIVO" if hunter_active else "dormido"]
