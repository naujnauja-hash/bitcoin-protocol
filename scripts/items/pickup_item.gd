extends Node3D
## Objeto recogible del Arsenal (GDD §3J): componente de FRANKENSTEIN
## o pila de basura para SCRAP FUEL. El nivel lo recoge con E en su
## radio (ver level_01._try_interact) y lo aplica al inventario del
## jugador. collected es definitivo: no reaparece en la misma partida.

@export var item_id := ""
@export var item_kind := "component"  ## "component" | "scrap" | "shells"
@export var display_name := ""
@export var scrap_amount := 1
## Cartuchos de PEACEMAKER cuando item_kind == "shells" (los
## gabinetes de cadena del Bloque 001, decisión 2026-12-20).
@export var shells_amount := 0

var collected := false


func collect() -> bool:
	if collected:
		return false
	collected = true
	visible = false
	return true
