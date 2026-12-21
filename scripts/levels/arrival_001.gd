extends Node3D
## TRAMO DE LLEGADA AL BLOQUE 001 — el exterior del Banco, el
## portón del perímetro y el Salón Redondo (documento de diseño:
## MAPA-TRAMO-LLEGADA-001-2026-12-20.md).
##
## NO es un nivel: no hay killer, ni computadoras, ni enemigos.
## Es el momento de llegada que precede al Bloque 001 (decisión de
## Sr. Stone, 2026-12-20): la secuencia EXTERIOR/PORTÓN → SALÓN
## REDONDO → PUERTA AL BLOQUE 001, con Miss Bunny en la entrada
## de todo y el agua en el camino, nunca dentro del Banco.
##
## Este guion solo mueve las dos puertas del tramo (las verjas del
## portón y la puerta del Banco) cuando un cuerpo del jugador se
## acerca, hace girar despacio el globo del Salón y ejecuta la
## conexión final: al cruzar el umbral del vestíbulo, la partida
## pasa al Bloque 001 (LA BÓVEDA DE LOS DEUDORES), cuya Recepción
## (Zona H) es la antesala interior de esta misma puerta.

## La conexión del tramo: la puerta norte del Salón Redondo.
const NEXT_SCENE := "res://scenes/levels/level_01.tscn"

## Apertura 0..1 de cada puerta (la leen las pruebas).
var gate_open_amount := 0.0
var door_open_amount := 0.0
## El cuerpo del jugador cruzó el umbral final del vestíbulo.
var advance_requested := false
## Solo pruebas: con esto activo, cruzar el umbral marca la
## bandera pero NO cambia la escena.
var debug_hold_scene := false

var _gate_target := 0.0
var _door_target := 0.0
var _gate_l: Node3D
var _gate_r: Node3D
var _door_l: Node3D
var _door_r: Node3D
var _globe: Node3D

## Giro de cada verja sobre su poste al abrir (~100°, hacia dentro).
const GATE_OPEN_ANGLE := 1.75
## Apertura de cada hoja de la puerta del Banco (~106°).
const DOOR_OPEN_ANGLE := 1.85


func _ready() -> void:
	_gate_l = get_node("Porton/GateLeafL")
	_gate_r = get_node("Porton/GateLeafR")
	_door_l = get_node("PuertaBanco/DoorPivotL")
	_door_r = get_node("PuertaBanco/DoorPivotR")
	_globe = get_node("SalonRedondo/Globe")
	(get_node("Porton/GateTrigger") as Area3D).body_entered.connect(
		_on_gate_body)
	(get_node("PuertaBanco/DoorTrigger") as Area3D).body_entered.connect(
		_on_door_body)
	(get_node("PuertaBanco/AdvanceTrigger") as Area3D).body_entered.connect(
		_on_advance_body)


func _physics_process(delta: float) -> void:
	gate_open_amount = move_toward(gate_open_amount, _gate_target, delta / 1.6)
	_gate_l.rotation.y = GATE_OPEN_ANGLE * gate_open_amount
	_gate_r.rotation.y = -GATE_OPEN_ANGLE * gate_open_amount
	door_open_amount = move_toward(door_open_amount, _door_target, delta / 1.4)
	_door_l.rotation.y = DOOR_OPEN_ANGLE * door_open_amount
	_door_r.rotation.y = -DOOR_OPEN_ANGLE * door_open_amount
	# El globo del Salón gira despacio, como un monumento vivo.
	_globe.rotation.y += delta * 0.05


func _on_gate_body(_body: Node3D) -> void:
	_gate_target = 1.0


func _on_door_body(_body: Node3D) -> void:
	_door_target = 1.0


func _on_advance_body(body: Node3D) -> void:
	advance_requested = true
	if debug_hold_scene:
		return
	if body.is_in_group("player"):
		get_tree().change_scene_to_file(NEXT_SCENE)
