class_name VaultControl
extends Node3D
## Control de la boveda de liquidacion — Bloque 010
## THE SETTLEMENT VAULT.
##
## Estacion interactuable: el nivel la pulsa con E y aplica
## su efecto sobre el SettlementVaultSystem (logica pura en
## scripts/levels/settlement_vault_system.gd). Este nodo
## solo describe que control es; no conoce al Guardian.
##
## - kind "lure": planta una liquidacion falsa que atrae al
##   Guardian de `target_node` fuera de su puesto 20 s: su
##   nodo queda sin escudo mientras dura el senuelo.

@export var control_id := ""
@export var control_kind := "lure"
@export var display_name := "SENUELO DE BOVEDA"
@export var target_node := ""


func _ready() -> void:
	add_to_group("vault_controls")
	if control_id == "":
		control_id = name
