extends Node
## Prueba de flujo de la Tarea 7 — arranque. La escena de la
## prueba solo instala el conductor (FlowDriver) como hijo directo
## de la raíz: así sobrevive a todos los cambios de escena del
## flujo (menú → nivel → transición → nivel → menú), igual que un
## jugador recorriéndolos. El conductor hace el resto.


const DriverScript := preload("res://tools/test_flow_driver.gd")


func _ready() -> void:
	var driver: Node = DriverScript.new()
	driver.name = "FlowDriver"
	get_tree().root.add_child.call_deferred(driver)
