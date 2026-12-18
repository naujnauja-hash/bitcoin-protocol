class_name BankBossSystem
extends RefCounted
## Sistema de THE BANK BOSS — Bloque 003 THE PAPER ARCHIVES (GDD §3K).
##
## Logica pura y determinista (sin escena, probada headless). El
## patriarca de la casa de la banca caza por RASTRO FISICO, nunca
## por magia: el papel removido, las huellas en el polvo y los
## estantes tocados le cuentan por donde paso el jugador — con
## retardo, porque el rastro es pasado, no presente.
##
## Piezas:
## - Trazas: cada registro guarda pasillo y posicion. El jefe lee la
##   traza mas reciente (o un senuelo, que es una traza falsa que el
##   jugador planta en otro pasillo: los senuelos aparecen en este
##   bloque, GDD §5).
## - Tormenta de papel: con 3+ trazas en el mismo pasillo el jefe
##   levanta una tormenta que ciega la vision de todos (factor de
##   vision 0.45) y hace ruido durante 6 s.
## - Barricadas: tras una tormenta, el jefe levanta una barricada de
##   registros compactados en la ruta del pasillo de la traza
##   (rutas "west"/"east" de la columnata); el jugador puede
##   despejarla con las manos (interaccion del nivel).
## - Indice de la deuda: al completar los 3 nodos, el Transaction
##   Routing reordena el indice y su mapa mental se desordena con
##   el: busca mas lento (velocidad x0.7) y duda (su objetivo de
##   traza llega con mas retardo).
## - La boveda: la incapacitacion final es ambiental — sellarlo
##   dentro de la boveda de registros ignifuga con la seguridad del
##   propio archivo. Solo se puede sellar si el indice esta
##   reordenado y el jefe esta DENTRO de la boveda. Al caer, WHO
##   KNOWS WHO pierde el pilar de la banca (Campaign lo registra).

const AISLES := ["west", "central", "east"]
const VAULT_RECT := Rect2(17.0, -28.5, 11.5, 12.0)
const STORM_DURATION := 6.0
const STORM_VISION_FACTOR := 0.45
const TRACES_FOR_STORM := 3

var traces: Array = []  # {aisle, position}
var traces_by_aisle := {"west": 0, "central": 0, "east": 0}
var shelves_touched := 0
var decoy_position := Vector3.ZERO
var decoy_aisle := ""
var decoy_active := false
var storm_active := false
var storm_remaining := 0.0
var storms_triggered := 0
var _storm_cooldown := 0.0
var barricades := {"barricade_west": false, "barricade_east": false}
var nodes_completed := 0
var debt_reordered := false
var defeated := false


static func aisle_at(pos: Vector3) -> String:
	if pos.x < -10.5:
		return "west"
	if pos.x > 10.5:
		return "east"
	return "central"


static func is_in_vault(pos: Vector3) -> bool:
	return VAULT_RECT.has_point(Vector2(pos.x, pos.z))


## Centro de la boveda: el destino del senuelo de boveda.
static func vault_center() -> Vector3:
	return Vector3(22.5, 0, -22.5)


func register_trace(aisle: String, pos: Vector3) -> void:
	if not AISLES.has(aisle):
		aisle = aisle_at(pos)
	traces.append({"aisle": aisle, "position": pos})
	traces_by_aisle[aisle] = int(traces_by_aisle.get(aisle, 0)) + 1


func register_shelf_touch(aisle: String, pos: Vector3) -> void:
	shelves_touched += 1
	register_trace(aisle, pos)


func latest_trace() -> Dictionary:
	if traces.is_empty():
		return {}
	return traces[traces.size() - 1]


func place_decoy(pos: Vector3) -> void:
	decoy_position = pos
	decoy_aisle = aisle_at(pos)
	decoy_active = true


func clear_decoy() -> void:
	decoy_active = false


## Objetivo del jefe: el senuelo manda sobre las trazas (es su
## propio idioma: papel falso); sin senuelo, la traza mas reciente;
## sin nada, no hay objetivo (patrulla su archivo).
func boss_target() -> Dictionary:
	if defeated:
		return {"has_target": false, "position": Vector3.ZERO, "source": "none"}
	if decoy_active:
		return {"has_target": true, "position": decoy_position, "source": "decoy"}
	var t := latest_trace()
	if t.is_empty():
		return {"has_target": false, "position": Vector3.ZERO, "source": "none"}
	return {"has_target": true, "position": t["position"], "source": "trace"}


func should_trigger_storm() -> bool:
	if storm_active or _storm_cooldown > 0.0 or defeated:
		return false
	for a in AISLES:
		if int(traces_by_aisle.get(a, 0)) >= TRACES_FOR_STORM:
			return true
	return false


func trigger_storm() -> bool:
	if not should_trigger_storm():
		return false
	storm_active = true
	storm_remaining = STORM_DURATION
	storms_triggered += 1
	# La tormenta consume las trazas del pasillo dominante: el papel
	# removido ya no cuenta dos veces.
	var dom := dominant_aisle()
	traces_by_aisle[dom] = 0
	return true


func dominant_aisle() -> String:
	var best := "central"
	var best_n := -1
	for a in AISLES:
		if int(traces_by_aisle.get(a, 0)) > best_n:
			best_n = int(traces_by_aisle.get(a, 0))
			best = a
	return best


func tick(delta: float) -> void:
	if _storm_cooldown > 0.0:
		_storm_cooldown = maxf(_storm_cooldown - delta, 0.0)
	if storm_active:
		storm_remaining = maxf(storm_remaining - delta, 0.0)
		if storm_remaining <= 0.0:
			storm_active = false
			_storm_cooldown = 10.0


## Factor de vision mientras dura la tormenta (ciega a ambos).
func vision_factor() -> float:
	return STORM_VISION_FACTOR if storm_active else 1.0


func raise_barricade(route_id: String) -> bool:
	if not barricades.has(route_id) or bool(barricades[route_id]):
		return false
	barricades[route_id] = true
	return true


func clear_barricade(route_id: String) -> bool:
	if not barricades.has(route_id) or not bool(barricades[route_id]):
		return false
	barricades[route_id] = false
	return true


func is_barricade_closed(route_id: String) -> bool:
	return bool(barricades.get(route_id, false))


func set_nodes_completed(n: int) -> void:
	nodes_completed = n
	if n >= 3:
		debt_reordered = true


## Con el indice desordenado el jefe busca mas lento y duda.
func boss_speed_mult() -> float:
	return 0.7 if debt_reordered else 1.0


func can_seal(boss_pos: Vector3) -> bool:
	return debt_reordered and not defeated and is_in_vault(boss_pos)


## Sellado ambiental en la boveda: devuelve el pilar perdido por
## WHO KNOWS WHO ("banca") o "" si no se pudo sellar.
func seal_vault(boss_pos: Vector3) -> String:
	if not can_seal(boss_pos):
		return ""
	defeated = true
	decoy_active = false
	return "banca"


func summary() -> String:
	return "TRAZAS %d · TORMENTAS %d · INDICE %s · BOSS %s" % [
		traces.size(), storms_triggered,
		"REORDENADO" if debt_reordered else "intacto",
		"SELLADO EN LA BOVEDA" if defeated else "activo"]
