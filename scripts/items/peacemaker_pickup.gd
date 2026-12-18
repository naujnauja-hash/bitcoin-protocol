class_name PeacemakerPickup
extends Node3D
## La PEACEMAKER en el suelo — Bloque 011 THE TRADING FLOOR (GDD §3J).
##
## La escopeta de doble canon se ENCUENTRA en este bloque (no se
## fabrica): el nivel la recoge con E en su radio y entrega el arma
## al jugador (el nodo PeacemakerWeapon con found_weapon.gd y su
## municion de reserva). collected es definitivo: no reaparece en
## la misma partida. Su ruido es EXTREMADAMENTE alto: dispararla
## avisa a todo el piso.

var collected := false


func _ready() -> void:
	add_to_group("peacemaker_pickup")


func collect() -> bool:
	if collected:
		return false
	collected = true
	visible = false
	return true
