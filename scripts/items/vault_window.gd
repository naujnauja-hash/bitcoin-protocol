class_name VaultWindow
extends Node3D
## Ventana saltable — Protocol Loop (GDD §3I, fase 1).
##
## Barrera baja (1,05 m) en un paso de la columnata. El jugador la
## salta con E (vía el nivel) pagando resistencia (fase 2): el
## nivel valida el aterrizaje (validated_cross_position) y el
## controlador lo cruza con el SALTO ANIMADO (begin_vault:
## trayectoria continua a través del vano, como en Dead by
## Daylight — dictado de Sr. Stone 2026-12-20; nada de
## desaparecer y aparecer al otro lado).
##
## El Banco Central TAMBIÉN la cruza (dictado de Sr. Stone
## 2026-12-21; REGLAS-TRAVESIA-Y-AGACHARSE-2026-12-21 §1.3):
## en persecución, si su objetivo está al otro lado y él está
## junto a la ventana, ejecuta su propio vault por el vano a
## 1,7 s (CentralBank._try_begin_window_vault), sin atacar
## durante el cruce. Esto sustituye la regla anterior («el
## Banco no puede saltarla: debe rodear»): la ventaja del loop
## pasa a ser el TIEMPO (el jugador cruza en 0,5–1,5 s; el
## killer, en 1,7 s) y el coste de resistencia del jugador.
##
## La barrera es física para todos; ambos cruces son
## deliberados y conducidos por trayectoria, no agujeros en
## la colisión.

@export var window_id := ""
## Distancia al otro lado a la que aparece el jugador al saltar.
@export var cross_distance := 3.4
## Coste de resistencia del salto (GDD §3I: anti-loop infinito).
@export var stamina_cost := 15.0
## Semiancho útil del vano: la coordenada del jugador a lo largo
## del muro se limita a este rango.
@export var half_width := 2.2
## Eje de cruce: "z" = la ventana corre a lo largo de X y se
## cruza en Z (las dos de la columnata, el comportamiento de
## siempre); "x" = la ventana corre a lo largo de Z y se cruza
## en X (la E<->K de la cáscara, en el muro este).
@export var cross_axis := "z"


func _ready() -> void:
	add_to_group("vault_windows")
	if window_id == "":
		window_id = name


## Posición de aterrizaje al cruzar desde `from_pos`: el lado opuesto
## de la barrera, misma altura, la coordenada a lo largo del muro
## limitada al vano de la ventana.
func cross_position(from_pos: Vector3) -> Vector3:
	return _cross_at(from_pos, cross_distance)


func _cross_at(from_pos: Vector3, dist: float) -> Vector3:
	if cross_axis == "x":
		var side_x := signf(from_pos.x - global_position.x)
		if side_x == 0.0:
			side_x = 1.0
		return Vector3(
			global_position.x - side_x * dist,
			from_pos.y,
			clampf(from_pos.z, global_position.z - half_width, global_position.z + half_width))
	var side := signf(from_pos.z - global_position.z)
	if side == 0.0:
		side = 1.0
	return Vector3(
		clampf(from_pos.x, global_position.x - half_width, global_position.x + half_width),
		from_pos.y,
		global_position.z - side * dist)


## Distancias de aterrizaje alternativas, de la nominal a la
## más cercana a la ventana que aún cruza la barrera con
## margen: la escalera de reserva de validated_cross_position.
const LANDING_LADDER := [3.0, 2.6, 2.2, 1.8]

var _probe_shape: CapsuleShape3D = null


## Posición de aterrizaje VALIDADA (arreglo del playtest
## 2026-12-20): el destino nominal si está libre; si un sólido
## lo ocupa, el punto libre más cercano sobre la misma línea
## de cruce; si ningún punto sirve, Vector3.INF y el nivel
## cancela el salto con aviso. El jugador nunca se materializa
## dentro de la geometría — la despenetración lo expulsaba a
## cualquier lado, también detrás de otro muro (una de las
## vías del «traspasa paredes»).
func validated_cross_position(from_pos: Vector3) -> Vector3:
	if not is_inside_tree():
		return cross_position(from_pos)
	var space := get_world_3d().direct_space_state
	if space == null:
		return cross_position(from_pos)
	var nominal := cross_position(from_pos)
	if not _landing_occupied(space, nominal):
		return nominal
	for dist in LANDING_LADDER:
		if dist >= cross_distance:
			continue
		var candidate := _cross_at(from_pos, dist)
		if not _landing_occupied(space, candidate):
			return candidate
	return Vector3.INF


## ¿Ocuparía el cuerpo del jugador (su cápsula: r = 0,35,
## h = 1,8, centrada en su origen) un sólido del mundo
## estático (capa 1) si apareciera en `origin_pos`? La sonda
## se levanta 0,06 m: la cápsula en reposo ya penetra el suelo
## unos 0,03 m por el margen físico, y sin ese levante todo
## aterrizaje contaría como ocupado.
func _landing_occupied(space: PhysicsDirectSpaceState3D,
		origin_pos: Vector3) -> bool:
	if _probe_shape == null:
		_probe_shape = CapsuleShape3D.new()
		_probe_shape.radius = 0.35
		_probe_shape.height = 1.8
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = _probe_shape
	query.transform = Transform3D(Basis(),
		origin_pos + Vector3(0, 0.06, 0))
	query.collision_mask = 1 # mundo_estatico
	return not space.intersect_shape(query, 1).is_empty()
