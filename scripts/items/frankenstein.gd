extends Node3D
## FRANKENSTEIN (GDD §3J) — la única arma fabricable del juego.
##
## No se encuentra terminada: el jugador recoge sus 5 componentes
## (bobina de cobre, placa electrónica, estructura de madera, cables y
## conectores, piezas industriales), la ensambla en una estación de
## taller y la alimenta con SCRAP FUEL producido desde basura en las
## estaciones de procesamiento (2 restos -> 1 de combustible).
##
## BITCOIN CHARGE SYSTEM: mantener la acción weapon_charge carga el
## arma en CHARGE_TIME segundos (₿ con anillo: charge_fraction). Al
## cargar, el BLOCKCHAIN TARGETING conecta automáticamente a los
## secuaces electrónicos hostiles más cercanos (hasta MAX_TARGETS,
## dentro de TARGET_RANGE) como nodos de una cadena, en orden de
## cercanía. Al soltar con la carga completa, BLOCKCHAIN DISCHARGE
## gasta 1 SCRAP FUEL por objetivo y los incapacita. Soltar antes
## cancela la carga perdiendo la mitad de la energía acumulada.
## Interrumpir (interrupt_charge, p. ej. al esconderse) hace lo mismo.
##
## Mientras carga, el jugador es vulnerable: camina a media velocidad
## y hace ruido (lo aplica player_controller leyendo is_charging y lo
## emite el nivel por el Sound Manager). NUNCA afecta al Banco Central:
## no está en "electronic_enemies" y se excluye por grupo de forma
## defensiva, igual que el EMP y el Flipper.

signal assembled
signal charge_started
signal discharged(targets: Array)
signal charge_cancelled(remaining: float)
signal fuel_changed(fuel: int, scrap: int)

const COMPONENTS := ["copper_coil", "circuit_board", "wooden_frame", "cables", "industrial_parts"]
const COMPONENT_NAMES := {
	"copper_coil": "Bobina de cobre",
	"circuit_board": "Placa electrónica",
	"wooden_frame": "Estructura de madera",
	"cables": "Cables y conectores",
	"industrial_parts": "Piezas industriales",
}
const CHARGE_TIME := 3.0
const MAX_TARGETS := 3
const TARGET_RANGE := 16.0
const SCRAP_PER_FUEL := 2

var components: Dictionary = {}
var is_assembled := false
var upgrade_level := 0
var scrap_carried := 0
var scrap_fuel := 0
var is_charging := false
var charge_fraction := 0.0
var chain: Array = []  ## Nodos Node3D conectados, en orden de cadena.

var _target_timer := 0.0


func _ready() -> void:
	for c in COMPONENTS:
		components[c] = false


# --- Componentes, taller y combustible ---------------------------------------

func collect_component(component_id: String) -> bool:
	if not components.has(component_id) or bool(components[component_id]):
		return false
	components[component_id] = true
	# Piezas industriales extra (tras ensamblar) = mejora progresiva.
	if component_id == "industrial_parts" and is_assembled:
		upgrade_level = mini(upgrade_level + 1, 2)
	return true


func components_collected() -> int:
	var n := 0
	for c in COMPONENTS:
		if bool(components[c]):
			n += 1
	return n


func has_all_components() -> bool:
	return components_collected() == COMPONENTS.size()


func assemble() -> bool:
	if is_assembled or not has_all_components():
		return false
	is_assembled = true
	assembled.emit()
	return true


func add_scrap(amount: int) -> void:
	scrap_carried = maxi(scrap_carried + amount, 0)
	fuel_changed.emit(scrap_fuel, scrap_carried)


## Estación de procesamiento: convierte la basura en SCRAP FUEL.
## Devuelve el combustible producido en esta pasada.
func process_scrap() -> int:
	var made := scrap_carried / SCRAP_PER_FUEL
	if made <= 0:
		return 0
	scrap_carried -= made * SCRAP_PER_FUEL
	scrap_fuel += made
	fuel_changed.emit(scrap_fuel, scrap_carried)
	return made


func fuel_cost_for(target_count: int) -> int:
	return target_count  # 1 de combustible por nodo de la cadena.


# --- Bitcoin Charge System ------------------------------------------------------

func start_charge() -> bool:
	if not is_assembled or is_charging:
		return false
	if scrap_fuel <= 0:
		return false
	is_charging = true
	charge_fraction = 0.0
	chain.clear()
	_target_timer = 0.0
	_sync_visual()
	charge_started.emit()
	return true


## Interrupción (voluntaria o por daño): se pierde la mitad de la
## energía acumulada y hay que empezar la carga desde ese resto.
func interrupt_charge() -> float:
	if not is_charging:
		return charge_fraction
	is_charging = false
	charge_fraction *= 0.5
	chain.clear()
	_sync_visual()
	charge_cancelled.emit(charge_fraction)
	return charge_fraction


## Al soltar: con carga completa y cadena válida -> descarga. Si no,
## es una interrupción. Devuelve los objetivos incapacitados.
func release_charge() -> Array:
	if not is_charging:
		return []
	if charge_fraction < 0.99:
		interrupt_charge()
		return []
	_refresh_chain()
	var targets := chain.duplicate()
	var cost := fuel_cost_for(targets.size())
	if targets.is_empty() or scrap_fuel < cost:
		interrupt_charge()
		return []
	scrap_fuel -= cost
	for t in targets:
		if is_instance_valid(t) and t.has_method("incapacitate"):
			t.incapacitate()
		elif is_instance_valid(t) and t.has_method("disable_for"):
			t.disable_for(999.0)
	is_charging = false
	charge_fraction = 0.0
	chain.clear()
	_sync_visual()
	fuel_changed.emit(scrap_fuel, scrap_carried)
	discharged.emit(targets)
	return targets


func _physics_process(delta: float) -> void:
	if not is_charging:
		return
	charge_fraction = minf(charge_fraction + delta / CHARGE_TIME, 1.0)
	_target_timer -= delta
	if _target_timer <= 0.0:
		_target_timer = 0.2
		_refresh_chain()


## BLOCKCHAIN TARGETING: conecta los hostiles electrónicos más
## cercanos como nodos, hasta MAX_TARGETS (la mejora +1 objetivo por
## nivel de mejora, tope 4 en esta implementación del slice).
func _refresh_chain() -> void:
	chain.clear()
	var candidates: Array = []
	for t in get_tree().get_nodes_in_group("electronic_enemies"):
		if not (t is Node3D) or t.is_in_group("central_bank"):
			continue
		if bool(t.get("disabled")) or bool(t.get("destroyed")) or bool(t.get("flipped")):
			continue
		if bool(t.get("incapacitated")):
			continue
		var d := global_position.distance_to(t.global_position)
		if d <= TARGET_RANGE:
			candidates.append([d, t])
	candidates.sort_custom(func(a: Array, b: Array) -> bool: return float(a[0]) < float(b[0]))
	var limit := mini(MAX_TARGETS + (1 if upgrade_level >= 2 else 0), 4)
	for i in mini(limit, candidates.size()):
		chain.append(candidates[i][1])


func chain_ids() -> Array:
	var ids: Array = []
	for t in chain:
		if is_instance_valid(t):
			ids.append(String(t.name))
	return ids


func _sync_visual() -> void:
	var player := get_parent()
	if player:
		player.set("is_charging_weapon", is_charging)
		var visual = player.get_node_or_null("Visual")
		if visual and visual.has_method("set_charging"):
			visual.set_charging(is_charging)
