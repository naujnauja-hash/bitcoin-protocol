class_name WiretapControl
extends Node3D
## Estacion de senal falsa — Bloque 007 THE WIRETAP.
##
## Estacion interactuable: el nivel la pulsa con E y aplica su
## efecto sobre el WiretapSystem (logica pura en
## scripts/levels/wiretap_system.gd): alimenta la camara
## indicada en camera_id con una senal falsa que la ciega y
## desvia la investigacion del Banco a una posicion inventada.
## Este nodo solo describe que estacion es; no conoce camaras.

@export var control_id := ""
@export var control_kind := "feed"
@export var camera_id := ""
@export var display_name := "SENAL FALSA"


func _ready() -> void:
	add_to_group("wiretap_controls")
	if control_id == "":
		control_id = name
