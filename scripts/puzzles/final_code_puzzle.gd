class_name FinalCodePuzzle
extends RefCounted
## Reconstrucción manual del código final de escape (GDD §3H).
##
## Lógica pura y determinista por semilla: el nivel entrega los fragmentos
## de sus nodos en pantalla mezclados y el jugador debe pulsarlos en el
## orden canónico de la cadena. Por defecto son los 3 nodos históricos
## (NodeB=7F, NodeD=A3, NodeF=9C → 7F → A3 → 9C); cada bloque declara
## los suyos con create_with_fragments() — el Bloque 001, desde la
## decisión de las cinco computadoras (2026-12-20), trae CINCO
## (B → D → F → J → I: 7F → A3 → 9C → E1 → 4B).
## Completar los nodos NO abre la puerta: solo esta reconstrucción lo hace.
##
## Un error deshace el último fragmento colocado (misma regla que los
## rompecabezas de nodo) y suma un intento fallido; el nivel convierte ese
## error en ruido que el Banco Central puede oír. La presentación vive en
## level_01.gd; este script no conoce la escena, para probarlo headless.

const EXPECTED: Array[String] = ["7F", "A3", "9C"]

## Fragmentos de ESTE rompecabezas, en orden canónico. Por defecto
## los históricos de tres; cada bloque declara los suyos con
## create_with_fragments() (Bloque 002: 4D → B7 → 1E).
var fragments: Array = EXPECTED.duplicate()

## Nombres cortos de los nodos que entregan cada fragmento, en el
## mismo orden canónico que `fragments` (p. ej. ["B", "D", "F"]).
## Las instrucciones al jugador se derivan de ESTA lista: un bloque
## de cinco fragmentos nombra sus cinco nodos, no los tres viejos.
## Vacía = sin nombres conocidos; las instrucciones caen a la forma
## genérica, sin nombrar nodos.
var node_names: Array = []

## Opciones presentadas al jugador (orden de pantalla, ya mezcladas).
var options: Array = []
var failed_attempts: int = 0
var _placed: Array = []


static func create(seed_value: int) -> FinalCodePuzzle:
	return create_with_fragments(seed_value, EXPECTED.duplicate(),
		["B", "D", "F"])


static func create_with_fragments(seed_value: int, frags: Array, nodes: Array = []) -> FinalCodePuzzle:
	var p := FinalCodePuzzle.new()
	p.fragments = frags.duplicate()
	p.node_names = nodes.duplicate()
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var shown: Array = p.fragments.duplicate()
	# Mezcla Fisher-Yates determinista; si sale el orden ya resuelto, rota.
	for i in range(shown.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var tmp = shown[i]
		shown[i] = shown[j]
		shown[j] = tmp
	if shown == p.fragments:
		shown.reverse()
	p.options.clear()
	for frag in shown:
		p.options.append({"id": frag, "label": "FRAGMENTO %s" % frag})
	return p


func title() -> String:
	return "CODIGO FINAL — RECONSTRUYE LA SECUENCIA"


func instructions() -> String:
	# El texto se deriva del conjunto real de fragmentos/nodos de
	# ESTE rompecabezas: con los nombres de los nodos se nombran
	# todos, en orden; sin nombres, forma genérica sin nombrar
	# ninguno (nunca los tres históricos para un bloque de cinco).
	if node_names.size() == fragments.size() and fragments.size() >= 2:
		var parts: PackedStringArray = []
		for i in range(fragments.size() - 1):
			if i == 0:
				parts.append("primero el del nodo %s" % node_names[i])
			else:
				parts.append("despues el del nodo %s" % node_names[i])
		return "Ordena los fragmentos en el orden de la cadena:\n%s\ny por ultimo el del nodo %s.\nUn error deshace el ultimo fragmento y hace ruido." % [
			", ".join(parts), node_names[fragments.size() - 1]]
	return "Ordena los fragmentos en el orden de la cadena.\nUn error deshace el ultimo fragmento y hace ruido."


## Procesa la elección `option_index` (posición en `options`).
## Devuelve {"ok": bool, "solved": bool, "progress": float}.
func choose(option_index: int) -> Dictionary:
	if option_index < 0 or option_index >= options.size():
		return {"ok": false, "solved": false, "progress": progress()}
	var opt: Dictionary = options[option_index]
	var id = opt["id"]
	if id in _placed:
		return {"ok": false, "solved": false, "progress": progress()}
	var expected_next = fragments[_placed.size()]
	if id == expected_next:
		_placed.append(id)
		return {"ok": true, "solved": _placed.size() == fragments.size(),
			"progress": progress()}
	failed_attempts += 1
	if not _placed.is_empty():
		_placed.pop_back()
	return {"ok": false, "solved": false, "progress": progress()}


func progress() -> float:
	return float(_placed.size()) / float(maxi(fragments.size(), 1))


func placed_count() -> int:
	return _placed.size()


func is_placed(option_index: int) -> bool:
	if option_index < 0 or option_index >= options.size():
		return false
	var opt: Dictionary = options[option_index]
	return opt["id"] in _placed


## Código reconstruido hasta ahora, p. ej. "7F-A3-" o "7F-A3-9C".
func code_so_far() -> String:
	if _placed.is_empty():
		return "--"
	var out := ""
	for i in _placed.size():
		if i > 0:
			out += "-"
		out += String(_placed[i])
	return out


static func full_code() -> String:
	return "7F-A3-9C"


## Código completo de ESTE rompecabezas (p. ej. "4D-B7-1E").
func full_code_str() -> String:
	var out := ""
	for i in fragments.size():
		if i > 0:
			out += "-"
		out += String(fragments[i])
	return out
