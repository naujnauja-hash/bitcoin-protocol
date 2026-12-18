class_name DecisionControl
extends Node3D
## Control de la camara de decisiones — Bloque 018 THE DECISION CHAMBER.
##
## Estacion interactuable: el nivel la pulsa con E y aplica
## su efecto sobre el DecisionChamberSystem (logica pura en
## scripts/levels/decision_chamber_system.gd). Este nodo solo
## describe que control es; no conoce el estado de la camara.
##
## - kind "blind": terminal de gestion del Tecnocrata —
##   ciega un canal (+8 s de retardo a la reescritura).
## - kind "chair": la silla/mesa de operador del Tecnocrata —
##   con el descendido en persona, activarla registra su caida.
## - kind "interrupt": control de interrupcion de la firma
##   del Presidente — anula la medida si esta firmando.

@export var control_id := ""
@export var control_kind := "blind"
@export var display_name := "TERMINAL DE GESTION"
@export var target_node := ""


func _ready() -> void:
	add_to_group("decision_controls")
	if control_id == "":
		control_id = name
