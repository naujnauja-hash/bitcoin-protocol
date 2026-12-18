class_name OilControl
extends Node3D
## Control de la camara de compensacion — Bloque 009 MONETARY CONTROL.
##
## Estacion interactuable: el nivel la pulsa con E y aplica su
## efecto sobre el OilKingSystem (logica pura en
## scripts/levels/oil_king_system.gd). Este nodo solo describe
## que control es; no conoce al Rey ni a la reserva.
##
## - kind "decoy": planta un pico de consumo falso en su
##   posicion; el de la reserva (control_id "decoy_reserve")
##   atrae al Rey dentro de su camara del este.
## - kind "settlement": la consola de liquidacion — dispara el
##   propio corte del Rey cuando esta dentro de la reserva y
##   los 4 nodos estan completados.

@export var control_id := ""
@export var control_kind := "decoy"
@export var display_name := "PICO DE CONSUMO FALSO"


func _ready() -> void:
	add_to_group("oil_controls")
	if control_id == "":
		control_id = name
