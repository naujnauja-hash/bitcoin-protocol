class_name BoardroomControl
extends Node3D
## Control del piso de juntas — Bloque 012 THE BOARDROOM.
##
## Estacion interactuable: el nivel la pulsa con E y aplica su
## efecto sobre el ArmsBrokerSystem (logica pura en
## scripts/levels/arms_broker_system.gd). Este nodo solo
## describe que control es; no conoce al Broker ni a la sala.
##
## - kind "shred": trituradora de expedientes — destruye 30
##   puntos del dossier del Broker (con enfriamiento global).
## - kind "summon": convocatoria — le vende al Broker una
##   reunion urgente en su posicion; la de la sala de panico
##   (control_id "summon_panic") lo atrae dentro de ella.
## - kind "panic_seal": el control de sellado de la sala de
##   panico — la caida ambiental del Broker.

@export var control_id := ""
@export var control_kind := "shred"
@export var display_name := "TRITURADORA DE EXPEDIENTES"


func _ready() -> void:
	add_to_group("boardroom_controls")
	if control_id == "":
		control_id = name
