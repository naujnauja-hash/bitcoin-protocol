class_name FloodgateControl
extends Node3D
## Control de compuerta/drenaje de THE FLOODGATES (Bloque 002).
##
## Estación interactuable: el nivel la pulsa con E y aplica su efecto
## sobre el FloodgateSystem (lógica pura en
## scripts/levels/floodgate_system.gd). Este nodo solo describe qué
## control es; no conoce el agua ni a los enemigos.
##
## - kind "gate": control_id es el id de la compuerta (gate_west /
##   gate_east) que se abre o se cierra.
## - kind "drain": la bomba de drenaje central (control_id "drain").

@export var control_id := ""
@export var control_kind := "gate"
@export var display_name := "COMPUERTA"


func _ready() -> void:
	add_to_group("floodgate_controls")
	if control_id == "":
		control_id = name
