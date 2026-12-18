class_name HidingSpot
extends Node3D
## Escondite (GDD §3G): armario, bajo mesa o zona oscura.
##
## Cada tipo ofrece una ocultación distinta (concealment 0..1):
## - locker (armario): ocultación total (1.0) — nadie puede verte dentro,
##   pero es un punto fijo que el Threat Director registra como hábito.
## - desk (bajo mesa): acceso rápido, ocultación parcial (0.55): reduce
##   la distancia efectiva a la que Banco Central y drones pueden verte.
## - dark_zone (zona oscura): ocultación media (0.7), sin punto de entrada
##   fijo más allá de estar dentro de su radio.
##
## La percepción enemiga lee `concealment` a través del jugador
## (player.hiding_concealment) — nunca al revés: el escondite no conoce
## la posición de nadie, solo describe su protección.

@export var spot_id := ""
@export var spot_type := "locker"
## Posición a la que se mueve el jugador al esconderse (offset local).
@export var hide_offset := Vector3.ZERO
## Posición a la que sale el jugador al abandonar el escondite.
@export var exit_offset := Vector3(0, 0, 1.6)


static func concealment_for(type: String) -> float:
	match type:
		"locker":
			return 1.0
		"desk":
			return 0.55
		"dark_zone":
			return 0.7
	return 0.0


static func display_name_for(type: String) -> String:
	match type:
		"locker":
			return "Armario"
		"desk":
			return "Bajo la mesa"
		"dark_zone":
			return "Zona oscura"
	return "Escondite"


func _ready() -> void:
	add_to_group("hiding_spots")
	if spot_id == "":
		spot_id = name


func concealment() -> float:
	return concealment_for(spot_type)


func display_name() -> String:
	return display_name_for(spot_type)


func hide_position() -> Vector3:
	return global_position + hide_offset


func exit_position() -> Vector3:
	return global_position + exit_offset
