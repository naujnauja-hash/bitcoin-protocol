class_name MirrorControl
extends Node3D
## Control de espejo — Bloque 017 THE MIRROR VAULT.
##
## Estacion interactuable: el nivel la pulsa con E y aplica
## su efecto sobre el MirrorVaultSystem (logica pura en
## scripts/levels/mirror_vault_system.gd). Este nodo solo
## describe que control es; no conoce el estado de la boveda.
##
## - kind "override": anulacion espejo — vuelve la capa
##   digital contra los drones 15 s (enfriamiento global 30 s).
## - kind "core": el NUCLEO ESPEJO — mejora permanente de
##   FRANKENSTEIN (cadena de 4 objetivos), accesible con
##   3 nodos completados.

@export var control_id := ""
@export var control_kind := "override"
@export var display_name := "CONTROL DE ESPEJO"
@export var target_node := ""


func _ready() -> void:
	add_to_group("mirror_controls")
	if control_id == "":
		control_id = name
