extends Node
class_name TestAssert
## Aserciones para la suite de pruebas (Fase 1.5, Tarea 2).
## Cada comprobación imprime "PASS <nombre>" o "FAIL <nombre>" y
## lleva la cuenta; finish() imprime el resumen y termina el
## proceso con código 1 si hubo algún fallo, 0 si todo pasó.
## Así, un valor incorrecto hace fallar la suite automáticamente
## (antes las pruebas solo imprimían líneas TEST y siempre
## terminaban con exit 0).

var passed_count: int = 0
var failed_count: int = 0


func check(cond: bool, nombre: String) -> bool:
	if cond:
		passed_count += 1
		print("PASS ", nombre)
	else:
		failed_count += 1
		print("FAIL ", nombre)
	return cond


func ok(cond: bool, nombre: String) -> bool:
	return check(cond, nombre)


func check_eq(actual: Variant, esperado: Variant, nombre: String) -> bool:
	var ok: bool = actual == esperado
	if ok:
		passed_count += 1
		print("PASS ", nombre)
	else:
		failed_count += 1
		print("FAIL ", nombre, " (esperado=", esperado, ", actual=", actual, ")")
	return ok


func finish() -> void:
	print("RESUMEN: ", passed_count, " pasaron, ", failed_count, " fallaron")
	get_tree().quit(1 if failed_count > 0 else 0)
