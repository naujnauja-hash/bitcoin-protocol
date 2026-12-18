class_name TradingControl
extends Node3D
## Consola del piso de operaciones — Bloque 011 THE TRADING FLOOR.
##
## Estacion interactuable: el nivel la pulsa con E y aplica su
## efecto sobre el TradingFloorSystem (logica pura en
## scripts/levels/trading_floor_system.gd). Este nodo solo
## describe que consola es; no conoce el ciclo de caos.
##
## - kind "distraction": dispara una campana falsa en el sector
##   de `target_node` (8 s): el Banco Central investiga ese
##   punto y el caos de ese sector tapa al jugador mientras dura.

@export var control_id := ""
@export var control_kind := "distraction"
@export var display_name := "CONSOLA DE DISTRACCION"
@export var target_node := ""


func _ready() -> void:
	add_to_group("trading_controls")
	if control_id == "":
		control_id = name
