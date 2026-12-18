class_name FreezeControl
extends Node3D
## Control de deshielo — Bloque 013 THE FREEZE.
##
## Estacion interactuable: el nivel la pulsa con E y aplica su
## efecto sobre el FreezeSystem (logica pura en
## scripts/levels/freeze_system.gd). Este nodo solo describe
## que control es; no conoce la oleada de bloqueo.
##
## - kind "thaw": ventilacion de deshielo — descongela el
##   sector congelado al instante y avanza la oleada, con
##   enfriamiento global de 20 s en el sistema.

@export var control_id := ""
@export var control_kind := "thaw"
@export var display_name := "CONTROL DE DESHIELO"
@export var target_node := ""


func _ready() -> void:
	add_to_group("freeze_controls")
	if control_id == "":
		control_id = name
