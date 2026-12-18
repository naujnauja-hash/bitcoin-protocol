class_name BoilerControl
extends Node3D
## Control de caldera — Bloque 016 PROOF OF WORK.
##
## Estacion interactuable: el nivel la pulsa con E y aplica su
## efecto sobre el ProofOfWorkSystem (logica pura en
## scripts/levels/proof_of_work_system.gd). Este nodo solo
## describe que control es; no conoce el calor de las calderas.
##
## - kind "vent": ventilacion manual — baja el calor de las
##   calderas al instante, con enfriamiento global de 15 s
##   en el sistema.

@export var control_id := ""
@export var control_kind := "vent"
@export var display_name := "CONTROL DE CALDERA"
@export var target_node := ""


func _ready() -> void:
	add_to_group("boiler_controls")
	if control_id == "":
		control_id = name
