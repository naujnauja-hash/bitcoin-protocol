class_name LedgerControl
extends Node3D
## Control del gran libro — Bloque 015 THE LEDGER.
##
## Estacion interactuable: el nivel la pulsa con E y aplica su
## efecto sobre el HarvestLordSystem (logica pura en
## scripts/levels/harvest_lord_system.gd). Este nodo solo
## describe que control es; no conoce al Lord ni al archivo.
##
## - kind "false_entry": estacion de entrada falsa — escribe
##   en el libro una entrada inventada en su posicion, que el
##   Lord prioriza sobre las reales.
## - kind "erase": terminal del libro — borra las entradas
##   escritas (los patrones solo caen con el libro maestro).
## - kind "burn_book": el LIBRO MAESTRO, dentro del archivo
##   del este — quemarlo borra todo el conocimiento del Lord
##   y lo atrae al archivo.
## - kind "archive_seal": el control de sellado del archivo,
##   fuera de la camara — la caida ambiental del Lord.

@export var control_id := ""
@export var control_kind := "false_entry"
@export var display_name := "ENTRADA FALSA"


func _ready() -> void:
	add_to_group("ledger_controls")
	if control_id == "":
		control_id = name
