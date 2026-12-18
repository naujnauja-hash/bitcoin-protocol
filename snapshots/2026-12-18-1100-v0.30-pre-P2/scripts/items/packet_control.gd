class_name PacketControl
extends Node3D
## Control del salon de paquetes — Bloque 006 THE PACKET HALL.
##
## Estacion interactuable: el nivel la pulsa con E y aplica su
## efecto sobre el BroadcasterSystem (logica pura en
## scripts/levels/broadcaster_system.gd). Este nodo solo describe
## que control es; no conoce al jefe ni a la esclusa.
##
## - kind "decoy": planta una senal falsa en su posicion; el de
##   la esclusa (control_id "decoy_airlock") atrae al jefe junto
##   a la esclusa de mantenimiento del este.
## - kind "gate": alterna la compuerta indicada en gate_id
##   ("gate_west" / "gate_east") — redirigir la senal es
##   redirigir las rutas, y tambien es cosa del jugador.
## - kind "lock": el cierre de la esclusa de mantenimiento.

@export var control_id := ""
@export var control_kind := "decoy"
@export var gate_id := ""
@export var display_name := "SENAL FALSA"


func _ready() -> void:
	add_to_group("packet_controls")
	if control_id == "":
		control_id = name
