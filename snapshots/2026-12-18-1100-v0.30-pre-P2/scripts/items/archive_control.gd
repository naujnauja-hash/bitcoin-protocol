class_name ArchiveControl
extends Node3D
## Control del archivo de papel — Bloque 003 THE PAPER ARCHIVES.
##
## Estacion interactuable: el nivel la pulsa con E y aplica su efecto
## sobre el BankBossSystem (logica pura en
## scripts/levels/bank_boss_system.gd). Este nodo solo describe que
## control es; no conoce al jefe ni a la boveda.
##
## - kind "decoy": planta un senuelo (traza falsa) en su posicion;
##   el de la boveda (control_id "decoy_vault") atrae al jefe dentro.
## - kind "seal": el sello de seguridad de la boveda de registros.

@export var control_id := ""
@export var control_kind := "decoy"
@export var display_name := "SENUELO"


func _ready() -> void:
	add_to_group("archive_controls")
	if control_id == "":
		control_id = name
