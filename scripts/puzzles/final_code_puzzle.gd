class_name FinalCodePuzzle
extends RefCounted
## Reconstrucción manual del código final de escape (GDD §3H).
##
## Lógica pura y determinista por semilla: el nivel entrega los fragmentos
## de los 3 nodos (NodeB=7F, NodeD=A3, NodeF=9C) en pantalla mezclados y el
## jugador debe pulsarlos en el orden canónico de la cadena 7F → A3 → 9C.
## Completar los nodos NO abre la puerta: solo esta reconstrucción lo hace.
##
## Un error deshace el último fragmento colocado (misma regla que los
## rompecabezas de nodo) y suma un intento fallido; el nivel convierte ese
## error en ruido que el Banco Central puede oír. La presentación vive en
## level_01.gd; este script no conoce la escena, para probarlo headless.

const EXPECTED: Array[String] = ["7F", "A3", "9C"]

## Fragmentos de ESTE rompecabezas, en orden canónico. Por defecto
## los del Bloque 001; cada bloque posterior declara los suyos con
## create_with_fragments() (Bloque 002: 4D → B7 → 1E).
var fragments: Array = EXPECTED.duplicate()

## Opciones presentadas al jugador (orden de pantalla, ya mezcladas).
var options: Array = []
var failed_attempts: int = 0
var _placed: Array = []


static func create(seed_value: int) -> FinalCodePuzzle:
	return create_with_fragments(seed_value, EXPECTED.duplicate())


static func create_with_fragments(seed_value: int, frags: Array) -> FinalCodePuzzle:
	var p := FinalCodePuzzle.new()
	p.fragments = frags.duplicate()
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
	return "Ordena los fragmentos en el orden de la cadena:\nprimero el del nodo B, despues el del nodo D\ny por ultimo el del nodo F.\nUn error deshace el ultimo fragmento y hace ruido."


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
