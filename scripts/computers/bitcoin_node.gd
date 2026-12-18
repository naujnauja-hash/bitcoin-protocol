extends Node3D
## Estación informática Bitcoin (GDD §3B y §15).
##
## Máquina de estados: IDLE -> HACKING -> COMPLETED, o HACKING -> EXPLODED
## si el temporizador de procesamiento llega a cero. Completar el nodo
## depende del Puzzle Manager: este script controla el tiempo y el estado;
## el rompecabezas llama a complete_hacking() cuando el jugador lo resuelve.
##
## La explosión emite node_exploded: el sistema principal genera el evento de
## ruido extremo, avisa a los drones cercanos y aplica las consecuencias.

signal node_completed(node: Node3D)
signal node_exploded(node: Node3D)
signal hacking_started(node: Node3D)
signal hacking_cancelled(node: Node3D)
signal progress_changed(node: Node3D, progress: float, remaining_time: float)

enum NodeState {
	IDLE,
	HACKING,
	COMPLETED,
	EXPLODED,
}

## Tipo de desafío criptográfico de esta estación (GDD §3C).
@export_enum("hash", "block_sequence", "transaction_routing", "nonce", "private_key_fragment")
var puzzle_type: String = "hash"

## Límite de procesamiento en segundos antes de la sobrecarga/explosión.
@export var time_limit := 30.0

var state: NodeState = NodeState.IDLE
var remaining_time := 0.0
## Progreso del hackeo 0.0-1.0 (lo conserva si el jugador interrumpe).
var progress := 0.0


## Inicia (o reanuda) la conexión. Sin efecto si ya terminó o explotó.
func start_hacking() -> void:
	if state == NodeState.COMPLETED or state == NodeState.EXPLODED:
		return
	if state != NodeState.HACKING:
		state = NodeState.HACKING
		remaining_time = time_limit
		hacking_started.emit(self)


## El jugador se aleja o interrumpe: el nodo vuelve a IDLE conservando el
## progreso, pero el temporizador se reinicia al reconectar (presión).
func cancel_hacking() -> void:
	if state != NodeState.HACKING:
		return
	state = NodeState.IDLE
	hacking_cancelled.emit(self)


## Actualiza el progreso del rompecabezas (0.0-1.0) desde el Puzzle Manager.
func set_progress(value: float) -> void:
	if state != NodeState.HACKING:
		return
	progress = clampf(value, 0.0, 1.0)
	progress_changed.emit(self, progress, remaining_time)


## El rompecabezas se resolvió: el nodo queda registrado como completado.
func complete_hacking() -> void:
	if state != NodeState.HACKING:
		return
	state = NodeState.COMPLETED
	progress = 1.0
	node_completed.emit(self)


## Sobrecarga: el temporizador llegó a cero.
func explode() -> void:
	if state == NodeState.EXPLODED or state == NodeState.COMPLETED:
		return
	state = NodeState.EXPLODED
	node_exploded.emit(self)


func is_completed() -> bool:
	return state == NodeState.COMPLETED


func is_exploded() -> bool:
	return state == NodeState.EXPLODED


func _process(delta: float) -> void:
	if state != NodeState.HACKING:
		return
	remaining_time -= delta
	progress_changed.emit(self, progress, remaining_time)
	if remaining_time <= 0.0:
		explode()
