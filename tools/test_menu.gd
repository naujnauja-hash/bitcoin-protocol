extends Node
## Prueba del menú principal nuevo (2026-12-20). Como la de
## flujo: la escena solo instala el conductor como hijo de la
## raíz, para que sobreviva al cambio de escena menú → bloque
## 001 con el que se verifica que CAMPAÑA inicia partida.


const DriverScript := preload("res://tools/test_menu_driver.gd")


func _ready() -> void:
	var driver: Node = DriverScript.new()
	driver.name = "MenuDriver"
	get_tree().root.add_child.call_deferred(driver)
