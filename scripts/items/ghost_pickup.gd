class_name GhostPickup
extends Node3D
## La GHOST en el suelo — Bloque 008 THE UPLINK (GDD §3J).
##
## La pistola con silenciador se ENCUENTRA en este bloque (no
## se fabrica): el nivel la recoge con E en su radio y entrega
## el arma al jugador (el nodo GhostWeapon con found_weapon.gd
## y su municion de reserva). collected es definitivo: no
## reaparece en la misma partida.

var collected := false


func _ready() -> void:
	add_to_group("ghost_pickup")


func collect() -> bool:
	if collected:
		return false
	collected = true
	visible = false
	return true
