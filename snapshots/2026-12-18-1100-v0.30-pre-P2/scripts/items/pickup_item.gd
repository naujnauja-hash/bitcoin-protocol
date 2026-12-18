extends Node3D
## Objeto recogible del Arsenal (GDD §3J): componente de FRANKENSTEIN
## o pila de basura para SCRAP FUEL. El nivel lo recoge con E en su
## radio (ver level_01._try_interact) y lo aplica al inventario del
## jugador. collected es definitivo: no reaparece en la misma partida.

@export var item_id := ""
@export var item_kind := "component"  ## "component" | "scrap"
@export var display_name := ""
@export var scrap_amount := 1

var collected := false


func collect() -> bool:
	if collected:
		return false
	collected = true
	visible = false
	return true
