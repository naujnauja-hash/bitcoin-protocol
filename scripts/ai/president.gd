class_name President
extends CharacterBody3D
## THE PRESIDENT — cuerpo fisico del segundo killer del
## Bloque 018 (GDD §3K, poder visible): un magnate ficticio
## hecho presidente — personaje inventado, de aspecto
## levemente evocador (traje impecable, corbata larga, pelo
## barrido) sin ser ninguna persona real. El firmante: no
## opera la maquina, la autoriza con su firma.
##
## No es el Banco Central: no usa su FSM y no captura al
## jugador. Entra en la camara SOLO tras la caida del
## Tecnocrata (el nivel lo hace visible/activo entonces).
## Se mueve entre su mesa de firma y la camara; cuando el
## DecisionChamberSystem entra en fase de firma, se queda
## QUIETO firmando en su mesa (signing). Nunca conoce la
## posicion actual del jugador: su aparato le reporta con el
## retardo de lo ceremonial, y eso vive en el sistema puro.
## El EMP no lo incapacita: es una persona, no un dron.
## Su caida no es por este cuerpo: cae cuando el jugador
## promulga su propia decision (el codigo final reconstruido).
##
## IDENTIDAD VIGENTE (Sr. Stone, 2026-12-19): el capitulo de
## los bloques 016–018 es THE FAMILY, de LOS 7. Este cuerpo y
## el del Tecnocrata son los dos cuerpos del capitulo doble
## del 018 heredados del prototipo; el renombrado completo del
## codigo es la sesion INC-1, posterior a la Tarea 6
## (correspondencia completa en el registro del README).
##
## Fase 1.5, Tarea 6: pasa de Node3D movido por codigo a
## CharacterBody3D + NavigationAgent3D (capa 3, mascara 3, capsula
## r=0.4 h=2.0 segun PROPUESTA-CUERPOS-TAREA6.md §2.1). El
## desplazamiento va por la ruta de navegacion con velocity +
## move_and_slide(), con la misma guarda de primera sincronizacion
## de los cuerpos ya migrados; los umbrales de llegada (objetivo
## 0.15 / patrulla 1.2, con espera de patrulla de 2.0 s) y la
## velocidad (2.6) se conservan, evaluados sobre la distancia
## plana al destino final. Sin entrar en la camara (entered) o
## firmando (signing) queda quieto, como hasta ahora.

var target_position := Vector3.ZERO
var has_target := false
var target_source := "none"
var speed := 2.6
var defeated := false
var entered := false
var signing := false
var desk_position := Vector3.ZERO
var patrol_points: Array = []
var _patrol_idx := 0
var _wait := 0.0

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D

var _nav_synced := false


func _ready() -> void:
	NavigationServer3D.map_changed.connect(_on_nav_map_changed)
	_nav_sync_fallback()


func _nav_sync_fallback() -> void:
	for i in 3:
		await get_tree().physics_frame
	_nav_synced = true


func _on_nav_map_changed(_map: RID) -> void:
	if nav_agent and _map == nav_agent.get_navigation_map():
		_nav_synced = true


func _physics_process(delta: float) -> void:
	if defeated or not entered:
		velocity = Vector3.ZERO
		return
	if signing:
		# Firmando: quieto en su mesa, con la pluma en la mano.
		velocity = Vector3.ZERO
		return
	var dest := Vector3.ZERO
	var moving := false
	if has_target:
		dest = target_position
		moving = true
	elif not patrol_points.is_empty():
		dest = patrol_points[_patrol_idx]
		moving = true
		if global_position.distance_to(Vector3(dest.x, global_position.y, dest.z)) < 1.2:
			_wait += delta
			if _wait > 2.0:
				_wait = 0.0
				_patrol_idx = (_patrol_idx + 1) % patrol_points.size()
			moving = false
	if not moving:
		velocity = Vector3.ZERO
		return
	var flat_dest := Vector3(dest.x, global_position.y, dest.z)
	if global_position.distance_to(flat_dest) < 0.15:
		velocity = Vector3.ZERO
		if has_target:
			has_target = false
		return
	if not _nav_synced or nav_agent == null:
		velocity = Vector3.ZERO
		return
	nav_agent.target_position = dest
	if nav_agent.is_navigation_finished():
		velocity = Vector3.ZERO
		return
	var next_position := nav_agent.get_next_path_position()
	var direction := next_position - global_position
	direction.y = 0.0
	if direction.length() < 0.05:
		velocity = Vector3.ZERO
		return
	direction = direction.normalized()
	var target_basis := Basis.looking_at(direction, Vector3.UP)
	global_transform.basis = global_transform.basis.slerp(target_basis, 0.15)
	velocity = direction * speed
	velocity.y = 0.0
	move_and_slide()


func enter_chamber() -> void:
	entered = true
	visible = true


func go_to_desk() -> void:
	set_target(desk_position, "signing_desk")


func set_target(pos: Vector3, source: String) -> void:
	target_position = pos
	target_source = source
	has_target = true


func clear_target() -> void:
	has_target = false
	target_source = "none"


func mark_defeated() -> void:
	defeated = true
	signing = false
	has_target = false
	velocity = Vector3.ZERO
	_disable_body_collision()


## Tarea 6: un cuerpo caido no bloquea puertas ni rutas del jugador:
## capa a 0 y forma desactivada en el mismo metodo que marca el estado.
func _disable_body_collision() -> void:
	collision_layer = 0
	collision_mask = 0
	for child in get_children():
		var cs := child as CollisionShape3D
		if cs:
			cs.disabled = true
