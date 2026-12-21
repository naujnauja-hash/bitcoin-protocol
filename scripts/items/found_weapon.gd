extends Node3D
## Armas que se encuentran, no se fabrican (GDD §3J): PEACEMAKER y GHOST.
##
## PEACEMAKER: escopeta de doble cañón, 2 disparos antes de recargar,
## impacto a corta distancia y ruido EXTREMADAMENTE alto.
## GHOST: pistola con silenciador, precisa y de ruido bajo (no nulo:
## el Banco Central la oye si está cerca).
##
## En la campaña aparecen más adelante (GHOST en el Bloque 008,
## PEACEMAKER en el 011), así que en THE UNDERGROUND no se colocan:
## este es su sistema completo, probado headless, listo para su bloque.
## El ruido real lo emite el nivel por el Sound Manager con el perfil
## de cada arma (ver PROFILES): disparar devuelve el perfil a usar.
## Ninguna puede eliminar al Banco Central: se excluye por grupo.

signal fired(kind: String, target: Node3D)
signal reloaded(kind: String)

const SPECS := {
	"peacemaker": {"capacity": 2, "range": 12.0, "noise_profile": "peacemaker", "reload_time": 2.5},
	"ghost": {"capacity": 6, "range": 22.0, "noise_profile": "ghost", "reload_time": 1.8},
}

var kind := "ghost"
var ammo_in_chamber := 0
var reserve_ammo := 0
var _reload_left := 0.0


func setup(weapon_kind: String, reserve: int) -> void:
	kind = weapon_kind if SPECS.has(weapon_kind) else "ghost"
	ammo_in_chamber = int(SPECS[kind]["capacity"])
	reserve_ammo = reserve


func spec() -> Dictionary:
	return SPECS[kind]


func noise_profile() -> String:
	return String(SPECS[kind]["noise_profile"])


func is_reloading() -> bool:
	return _reload_left > 0.0


## Grupos de blancos válidos: los secuaces electrónicos de
## siempre y las cosas del MUNDO que responden a una bala
## (cámaras y cadenas — decisión de Sr. Stone, 2026-12-20,
## DECISION-DISPAROS-MUNDO-001). El Banco Central se excluye
## SIEMPRE por grupo, en todos los caminos de disparo: ninguna
## munición normal lo afecta jamás (la única excepción, la bala
## dorada contra su vista, no pasa por esta clase).
const TARGET_GROUPS: Array[String] = ["electronic_enemies", "shootable_world"]


## El blanco válido más cercano en rango: el mismo criterio de
## siempre (distancia al arma, estados de baja excluidos), ahora
## sobre los dos grupos. Sin rayo de línea de tiro: la selección
## histórica del sistema es por distancia y grupo, y se conserva.
func _find_target() -> Node3D:
	var best: Node3D = null
	var best_dist := float(SPECS[kind]["range"])
	for group_name in TARGET_GROUPS:
		for t in get_tree().get_nodes_in_group(group_name):
			if not (t is Node3D) or t.is_in_group("central_bank"):
				continue
			if _is_down(t):
				continue
			var d := global_position.distance_to(t.global_position)
			if d <= best_dist:
				best = t
				best_dist = d
	return best


## ¿Está el blanco ya de baja? Cada clase declara solo las
## banderas que tiene (el dron: disabled/flipped/incapacitated;
## la cámara y la cadena: destroyed) — una bandera ausente vale
## «no», nunca un error: get() devuelve null y bool(null) no
## existe como constructor en GDScript.
func _is_down(t: Node3D) -> bool:
	for prop in ["disabled", "destroyed", "flipped", "incapacitated"]:
		var v = t.get(prop)
		if v != null and bool(v):
			return true
	return false


## Aplica el efecto del impacto según el blanco: incapacitar a
## un secuaz, apagarlo «para siempre» o romper la cosa del mundo
## (cámara destruida, cadena rota) por su propio apply_shot.
func _resolve_hit(target: Node3D) -> void:
	if target.has_method("incapacitate"):
		target.incapacitate()
	elif target.has_method("disable_for"):
		target.disable_for(999.0)
	elif target.has_method("apply_shot"):
		target.apply_shot()


## Dispara al objetivo válido más cercano en rango y línea de grupo
## electrónico (en el slice, los secuaces son los drones). Devuelve el
## objetivo incapacitado o null (sin munición, recargando o sin blanco).
func fire() -> Node3D:
	if is_reloading() or ammo_in_chamber <= 0:
		return null
	var best := _find_target()
	if best == null:
		return null
	ammo_in_chamber -= 1
	_resolve_hit(best)
	fired.emit(kind, best)
	return best


## Disparo con la munición ESPECIAL cargada en la mano (la bala
## dorada): el proyectil especial ES la carga, así que la
## recámara normal ni se gasta ni se exige. Mismo blanco y mismo
## criterio que fire(); sin blanco válido devuelve null y el
## nivel no gasta la bala especial.
func fire_special() -> Node3D:
	if is_reloading():
		return null
	var best := _find_target()
	if best == null:
		return null
	_resolve_hit(best)
	fired.emit(kind, best)
	return best


## Cartuchos que entran en la reserva (los gabinetes del mundo
## los entregan al abrirse): la reserva crece, la recámara no.
func add_reserve(amount: int) -> void:
	if amount > 0:
		reserve_ammo += amount


func start_reload() -> bool:
	if is_reloading() or reserve_ammo <= 0:
		return false
	if ammo_in_chamber >= int(SPECS[kind]["capacity"]):
		return false
	_reload_left = float(SPECS[kind]["reload_time"])
	return true


func _physics_process(delta: float) -> void:
	if _reload_left > 0.0:
		_reload_left -= delta
		if _reload_left <= 0.0:
			var need := int(SPECS[kind]["capacity"]) - ammo_in_chamber
			var take := mini(need, reserve_ammo)
			ammo_in_chamber += take
			reserve_ammo -= take
			reloaded.emit(kind)
