class_name FloodgateSystem
extends RefCounted
## Sistema de compuertas de THE FLOODGATES (Bloque 002, GDD §5):
## «La maquinaria tapa los pasos; chapotear delata».
##
## Lógica pura y determinista (sin escena, probada headless): la
## instalación del Bloque 002 se divide en tres cuencas — oeste,
## central y este — con niveles de agua 0..3 (0 seco, 1 somero,
## 2 profundo, 3 inundado). Dos compuertas (oeste y este) conectan
## las cuencas vecinas y un drenaje central saca agua del sistema.
##
## Reglas:
## - Al abrir o cerrar una compuerta, el agua se ASIENTA: fluye de la
##   cuenca alta a la baja por cada compuerta abierta hasta que las
##   cuencas conectadas difieren como máximo en 1 (el agua total se
##   conserva; solo el drenaje la reduce).
## - El drenaje quita 1 unidad de la cuenca central y vuelve a
##   asentar: es ruidoso y es la única forma de bajar el total.
## - Un nodo en una cuenca INUNDADA (nivel 3) no se puede hackear:
##   hay que drenarla a 1 o menos... en la práctica a <=2 para
##   alcanzarlo y a <=1 para trabajar seco; la regla de acceso es
##   nivel <= 2 para nodos laterales y el nodo del este exige <=1
##   (ver node_accessible: cada nodo declara su máximo).
## - El agua condiciona a TODOS (nunca es magia): el jugador se
##   mueve más lento y chapotea más cuanto más profunda es su
##   cuenca; el Banco Central también se frena en el agua; y una
##   compuerta abierta da cobertura de maquinaria (0.2) a las
##   cuencas que toca — moverse junto a la maquinaria tapa los pasos.
##
## Estado inicial: oeste 2, central 2, este 3 (el nodo del este,
## NodeF, nace inundado e inaccesible). Solución de referencia:
## abrir ambas compuertas y drenar 4 veces deja el este en 1.

const SECTORS := ["west", "central", "east"]
const MAX_LEVEL := 3
## Nivel máximo de agua en el que un nodo sigue siendo alcanzable.
const NODE_MAX_WATER := 2
## El nodo del este (NodeF) exige la cuenca casi seca.
const EAST_NODE_MAX_WATER := 1

var levels := {"west": 2, "central": 2, "east": 3}
var gates := {"gate_west": false, "gate_east": false}  # false = cerrada
var total_drained := 0
var gate_toggles := 0


## Cuenca de una posición del nivel 002: los tercios del plano por X
## (oeste x < -10.5, este x > 10.5, central en medio), coherentes
## con las zonas B/C, F/G y D/E del Sound Manager.
static func sector_at(pos: Vector3) -> String:
	if pos.x < -10.5:
		return "west"
	if pos.x > 10.5:
		return "east"
	return "central"


func water_level(sector: String) -> int:
	return int(levels.get(sector, 0))


func total_water() -> int:
	var t := 0
	for s in SECTORS:
		t += int(levels[s])
	return t


func is_gate_open(gate_id: String) -> bool:
	return bool(gates.get(gate_id, false))


## Pareja de cuencas que conecta cada compuerta.
static func gate_sectors(gate_id: String) -> Array:
	match gate_id:
		"gate_west":
			return ["west", "central"]
		"gate_east":
			return ["central", "east"]
	return []


## Abre o cierra una compuerta y asienta el agua. Devuelve el nuevo
## estado de la compuerta (true = abierta).
func toggle_gate(gate_id: String) -> bool:
	if not gates.has(gate_id):
		return false
	gates[gate_id] = not bool(gates[gate_id])
	gate_toggles += 1
	_settle()
	return bool(gates[gate_id])


## Drenaje central: saca 1 unidad de la cuenca central (si tiene) y
## asienta. Devuelve true si realmente salió agua.
func drain() -> bool:
	if int(levels["central"]) <= 0:
		# Sin agua en el centro, el drenaje igualmente puede tirar de
		# las cuencas conectadas al asentar tras un intento: no sale
		# agua, pero el asentamiento ocurre (puede bajar el este).
		_settle()
		return false
	levels["central"] = int(levels["central"]) - 1
	total_drained += 1
	_settle()
	return true


## Asentamiento: por cada compuerta abierta, el agua fluye de la
## cuenca alta a la baja hasta que la diferencia sea <= 1. Se repite
## en orden fijo (oeste, este) hasta que nada cambie: determinista.
func _settle() -> void:
	var changed := true
	var guard := 0
	while changed and guard < 24:
		changed = false
		guard += 1
		for gate_id in ["gate_west", "gate_east"]:
			if not bool(gates[gate_id]):
				continue
			var pair := gate_sectors(gate_id)
			var a := String(pair[0])
			var b := String(pair[1])
			while int(levels[a]) - int(levels[b]) >= 2:
				levels[a] = int(levels[a]) - 1
				levels[b] = int(levels[b]) + 1
				changed = true
			while int(levels[b]) - int(levels[a]) >= 2:
				levels[b] = int(levels[b]) - 1
				levels[a] = int(levels[a]) + 1
				changed = true


## ¿Se puede hackear un nodo en esta cuenca? El del este exige la
## cuenca casi seca (EAST_NODE_MAX_WATER); los demás, no inundados.
func node_accessible(sector: String) -> bool:
	var max_ok := EAST_NODE_MAX_WATER if sector == "east" else NODE_MAX_WATER
	return water_level(sector) <= max_ok


## --- Efectos del agua sobre los cuerpos (GDD §3F y §5) ----------------------

static func _by_level(table: Array, level: int) -> float:
	return float(table[clampi(level, 0, MAX_LEVEL)])


## Velocidad del jugador según la profundidad de SU cuenca.
func player_speed_mult(sector: String) -> float:
	return _by_level([1.0, 0.9, 0.75, 0.6], water_level(sector))


## Chapoteo extra del jugador: el agua delata (novedad del bloque).
func player_noise_bonus(sector: String) -> float:
	return _by_level([0.0, 0.1, 0.2, 0.3], water_level(sector))


## El Banco Central también se frena en el agua (menos que el
## jugador: es más pesado y su amenaza no desaparece).
func bank_speed_mult(sector: String) -> float:
	return _by_level([1.0, 0.95, 0.85, 0.75], water_level(sector))


## Cobertura de maquinaria: una compuerta ABIERTA junto a tu cuenca
## tapa los sonidos suaves (la maquinaria tapa los pasos).
func machinery_cover(sector: String) -> float:
	for gate_id in gates:
		if bool(gates[gate_id]) and sector in gate_sectors(gate_id):
			return 0.2
	return 0.0


## Resumen legible para el HUD: "OESTE 2 · CENTRAL 2 · ESTE 3".
func summary() -> String:
	return "OESTE %d · CENTRAL %d · ESTE %d" % [
		water_level("west"), water_level("central"), water_level("east")]


## ¿Está resuelto el drenaje del este? (condición de acceso a NodeF)
func east_drained() -> bool:
	return node_accessible("east")
