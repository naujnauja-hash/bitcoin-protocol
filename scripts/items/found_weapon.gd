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


## Dispara al objetivo válido más cercano en rango y línea de grupo
## electrónico (en el slice, los secuaces son los drones). Devuelve el
## objetivo incapacitado o null (sin munición, recargando o sin blanco).
func fire() -> Node3D:
	if is_reloading() or ammo_in_chamber <= 0:
		return null
	var best: Node3D = null
	var best_dist := float(SPECS[kind]["range"])
	for t in get_tree().get_nodes_in_group("electronic_enemies"):
		if not (t is Node3D) or t.is_in_group("central_bank"):
			continue
		if bool(t.get("disabled")) or bool(t.get("destroyed")) or bool(t.get("flipped")) or bool(t.get("incapacitated")):
			continue
		var d := global_position.distance_to(t.global_position)
		if d <= best_dist:
			best = t
			best_dist = d
	if best == null:
		return null
	ammo_in_chamber -= 1
	if best.has_method("incapacitate"):
		best.incapacitate()
	elif best.has_method("disable_for"):
		best.disable_for(999.0)
	fired.emit(kind, best)
	return best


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
