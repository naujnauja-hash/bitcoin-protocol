class_name CoreSystem
extends RefCounted
## Sistema de THE CORE — Bloque 014 (GDD §5).
##
## Logica pura y determinista (sin escena, probada headless).
## El nucleo de la instalacion se defiende con NODOS DE DOS
## ETAPAS: cada uno de los 5 nodos (B, D, F, H y el NUCLEO
## PRIMO K) exige resolver DOS rompecabezas en secuencia —
## la etapa 1 abre la carcasa logica del nodo y la etapa 2
## lo completa y entrega su fragmento. Entre etapas el nodo
## vuelve a IDLE conservando su progreso (0.5).
##
## SOBRECARGA DEL NUCLEO (surge): completar la etapa 1 de un
## nodo dispara una sobrecarga de SURGE_SECONDS segundos —
## el nivel emite el ruido `core_surge` en la posicion del
## nodo (el Banco Central investiga el EVENTO, nunca al
## jugador) y mientras la sobrecarga dura, hackear cualquier
## nodo hace MAS ruido (surge_noise_bonus que el nivel suma
## a sus eventos de hackeo). La sobrecarga decae con tick().
##
## Sin killer: nada de sellado de salida; escapar solo
## exige reconstruir el codigo final de 5 fragmentos.

const NODES: Array[String] = ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]
const STAGES_PER_NODE := 2
const SURGE_SECONDS := 12.0
const NODES_TOTAL := 5

var _stages: Dictionary = {}  # node_id -> etapas completadas (0..2)
var nodes_completed := 0
var stages_completed := 0
var surges_started := 0
var _surge_left := 0.0
var _surge_pending := ""


func stage_of(node_id: String) -> int:
	return int(_stages.get(node_id, 0))


func is_complete(node_id: String) -> bool:
	return stage_of(node_id) >= STAGES_PER_NODE


func all_complete() -> bool:
	return nodes_completed >= NODES_TOTAL


## Fraccion de progreso de un nodo (0, 0.5 o 1) para la UI.
func progress_of(node_id: String) -> float:
	return float(stage_of(node_id)) / float(STAGES_PER_NODE)


## Registra una etapa resuelta de un nodo. Devuelve
## {stage, complete, surge}: complete=true solo en la
## etapa final; surge=true cuando la etapa 1 dispara la
## sobrecarga del nucleo.
func register_stage(node_id: String) -> Dictionary:
	if is_complete(node_id):
		return {"stage": stage_of(node_id), "complete": true, "surge": false}
	var s := stage_of(node_id) + 1
	_stages[node_id] = s
	stages_completed += 1
	var complete := s >= STAGES_PER_NODE
	if complete:
		nodes_completed += 1
		return {"stage": s, "complete": true, "surge": false}
	_surge_left = SURGE_SECONDS
	_surge_pending = node_id
	surges_started += 1
	return {"stage": s, "complete": false, "surge": true}


func surge_active() -> bool:
	return _surge_left > 0.0


func surge_left() -> float:
	return _surge_left


## Evento de sobrecarga consumible para el nivel (una vez).
func consume_surge_event() -> String:
	var s := _surge_pending
	_surge_pending = ""
	return s


func tick(delta: float) -> void:
	if _surge_left > 0.0:
		_surge_left = maxf(_surge_left - delta, 0.0)


func summary() -> String:
	if all_complete():
		return "NUCLEO ABIERTO · SOBRECARGAS %d" % surges_started
	if surge_active():
		return "SOBRECARGA ACTIVA %ds · ETAPAS %d/%d" % [
			int(ceil(_surge_left)), stages_completed, NODES_TOTAL * STAGES_PER_NODE]
	return "ETAPAS %d/%d · SOBRECARGAS %d" % [
		stages_completed, NODES_TOTAL * STAGES_PER_NODE, surges_started]
