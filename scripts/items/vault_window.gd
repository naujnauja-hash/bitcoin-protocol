class_name VaultWindow
extends Node3D
## Ventana saltable — Protocol Loop (GDD §3I, fase 1).
##
## Barrera baja (1,05 m) en un paso de la columnata. El jugador la
## salta con E (vía el nivel) pagando resistencia (fase 2): aparece al
## otro lado. El Banco Central NO puede saltarla: su cuerpo choca con
## la barrera y debe rodear por otro paso — esa es la ventaja del
## loop, y por eso saltarla cuesta energía y hace ruido (§3F).
##
## La barrera es física para todos; el salto del jugador es un cruce
## deliberado por interacción, no un agujero en la colisión.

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
	if cross_axis == "x":
		var side_x := signf(from_pos.x - global_position.x)
		if side_x == 0.0:
			side_x = 1.0
		return Vector3(
			global_position.x - side_x * cross_distance,
			from_pos.y,
			clampf(from_pos.z, global_position.z - half_width, global_position.z + half_width))
	var side := signf(from_pos.z - global_position.z)
	if side == 0.0:
		side = 1.0
	return Vector3(
		clampf(from_pos.x, global_position.x - half_width, global_position.x + half_width),
		from_pos.y,
		global_position.z - side * cross_distance)
