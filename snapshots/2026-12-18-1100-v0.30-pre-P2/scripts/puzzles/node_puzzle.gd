class_name NodePuzzle
extends RefCounted
## Rompecabezas criptográficos jugables de los nodos (GDD §3C).
##
## Lógica pura y determinista por semilla: genera el desafío de cada nodo,
## valida las respuestas del jugador y reporta el progreso (0.0-1.0).
## La presentación (panel y botones) vive en level_01.gd; este script no
## conoce la escena, para poder probarlo headless.
##
## Tres tipos en THE UNDERGROUND:
## - "hash" (NodeB): Proof of Work. De 4 nonces candidatos, solo uno produce
##   un SHA-256 (de "BP:<nonce>") que empieza por el prefijo objetivo "00".
##   Elegir mal cuesta tiempo de sobrecarga (lo aplica el nivel).
## - "block_sequence" (NodeD): ordenar 4 bloques por altura ascendente
##   (la cadena solo crece en orden). Un clic correcto avanza; uno malo
##   deshace el último bloque colocado.
## - "key_chain" (NodeF): reconstruir el fragmento de clave siguiendo la
##   cadena de punteros: cada pieza muestra "va tras <id>" y hay que
##   pulsarlas en el orden de la cadena, empezando por la génesis.

const HASH_PREFIX := "00"
const HASH_SALT := "BP:"
## Nonce Challenge (Bloque 004): prefijo de un solo cero — la mineria
## es iterativa y el primer nonce valido llega en pocas decenas de
## intentos con los incrementos dados.
const NONCE_PREFIX := "0"

var puzzle_type: String = ""
## Opciones presentadas al jugador (orden de pantalla, ya mezcladas).
var options: Array = []
var correct_index: int = -1  # solo "hash"
var _expected: Array = []    # secuencia correcta de ids (block/key)
var _placed: Array = []      # ids ya colocados en orden
## Estado del Nonce Challenge: nonce actual, inicial y el primer
## nonce valido (objetivo determinista de la semilla).
var nonce_start: int = 0
var nonce_current: int = 0
var nonce_target: int = 0
var nonce_attempts: int = 0


static func sha256_hex(text: String) -> String:
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(text.to_utf8_buffer())
	return ctx.finish().hex_encode()


## Crea el rompecabezas del tipo pedido con semilla determinista.
static func create(type: String, seed_value: int) -> NodePuzzle:
	var p := NodePuzzle.new()
	p.puzzle_type = type
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	match type:
		"hash":
			p._make_hash(rng)
		"block_sequence":
			p._make_blocks(rng)
		"key_chain":
			p._make_chain(rng)
		"transaction_routing":
			p._make_routing(rng)
		"nonce":
			p._make_nonce(rng)
		_:
			p._make_hash(rng)
			p.puzzle_type = "hash"
	return p


func _make_hash(rng: RandomNumberGenerator) -> void:
	# Buscar un nonce válido (PoW real, prefijo "00": ~1 de cada 256).
	var start := rng.randi_range(0, 100000)
	var nonce := start
	while not sha256_hex(HASH_SALT + str(nonce)).begins_with(HASH_PREFIX):
		nonce += 1
	var candidates: Array[int] = [nonce]
	while candidates.size() < 4:
		var d := rng.randi_range(0, 200000)
		if d in candidates:
			continue
		if sha256_hex(HASH_SALT + str(d)).begins_with(HASH_PREFIX):
			continue
		candidates.append(d)
	_shuffle(rng, candidates)
	options.clear()
	for c in candidates:
		options.append({"nonce": c, "hash": sha256_hex(HASH_SALT + str(c))})
	correct_index = candidates.find(nonce)


func _make_blocks(rng: RandomNumberGenerator) -> void:
	var base := 840 + rng.randi_range(0, 40) * 7
	var heights: Array[int] = []
	for i in 4:
		heights.append(base + i)
	_expected = heights.duplicate()
	var shown: Array = heights.duplicate()
	_shuffle(rng, shown)
	options.clear()
	for h in shown:
		options.append({"id": h, "label": "BLOQUE #%d" % h})


func _make_chain(rng: RandomNumberGenerator) -> void:
	# Piezas de un fragmento de clave: el orden real es la cadena; cada
	# pieza declara tras cuál va ("tras GENESIS" la primera).
	var pieces: Array[String] = ["9C", "41", "E7", "02"]
	_expected.clear()
	for piece in pieces:
		_expected.append(piece)
	var shown: Array = pieces.duplicate()
	_shuffle(rng, shown)
	options.clear()
	for piece in shown:
		var idx := pieces.find(piece)
		var prev := "GENESIS" if idx == 0 else pieces[idx - 1]
		options.append({"id": piece, "label": "%s  ·  va tras %s" % [piece, prev]})


func _make_routing(rng: RandomNumberGenerator) -> void:
	# Transaction Routing (Bloque 003): 4 saltos forman la ruta
	# ORIGEN -> A -> B -> C -> SALIDA; cada opcion declara su origen
	# y su destino, y hay que pulsarlas siguiendo la cadena.
	var hops: Array[String] = ["R1", "R2", "R3", "R4"]
	var nodes: Array[String] = ["ORIGEN", "NODO-A", "NODO-B", "NODO-C", "SALIDA"]
	_expected.clear()
	for h in hops:
		_expected.append(h)
	var shown: Array = hops.duplicate()
	_shuffle(rng, shown)
	options.clear()
	for h in shown:
		var idx := hops.find(h)
		options.append({"id": h, "label": "%s  ·  %s -> %s" % [h, nodes[idx], nodes[idx + 1]]})


func _make_nonce(rng: RandomNumberGenerator) -> void:
	# Nonce Challenge (Bloque 004, GDD §3C): mineria iterativa real.
	# El jugador suma incrementos al nonce y observa el SHA-256 de
	# cada intento; gana el primer nonce cuyo hash empieza por "0".
	# El objetivo (primer valido tras el inicio) es determinista por
	# semilla; cualquier nonce posterior que cumpla tambien resuelve.
	nonce_start = rng.randi_range(0, 100000)
	nonce_current = nonce_start
	nonce_target = nonce_start
	while not sha256_hex(HASH_SALT + str(nonce_target)).begins_with(NONCE_PREFIX):
		nonce_target += 1
	nonce_attempts = 0
	options.clear()
	for d in [1, 4, 16, 64]:
		options.append({"id": "+%d" % d, "delta": d,
			"label": "+%d  →  probar nonce %d" % [d, nonce_start + d]})


## Hash del nonce actualmente en pantalla (Nonce Challenge).
func current_hash() -> String:
	return sha256_hex(HASH_SALT + str(nonce_current))


## Título corto para el panel.
func title() -> String:
	match puzzle_type:
		"hash":
			return "HASH PUZZLE — PROOF OF WORK"
		"block_sequence":
			return "BLOCK SEQUENCE — ORDENA LA CADENA"
		"key_chain":
			return "PRIVATE KEY FRAGMENT — RECONSTRUYE LA CADENA"
		"transaction_routing":
			return "TRANSACTION ROUTING — ENRUTA LA CADENA"
		"nonce":
			return "NONCE CHALLENGE — MINA EL BLOQUE"
	return puzzle_type.to_upper()


## Instrucción para el jugador.
func instructions() -> String:
	match puzzle_type:
		"hash":
			return "Solo un nonce produce un hash que empieza por %s.\nUn error resta 5 s de sobrecarga y hace ruido." % HASH_PREFIX
		"block_sequence":
			return "Pulsa los bloques de menor a mayor altura.\nUn error deshace el último bloque colocado."
		"key_chain":
			return "Pulsa cada pieza tras la que le corresponde,\nempezando por la que va tras GENESIS."
		"transaction_routing":
			return "Pulsa los saltos siguiendo la ruta: empieza en ORIGEN\ny encadena cada destino con el origen del siguiente.\nUn error deshace el ultimo salto colocado."
		"nonce":
			return "Mina: suma incrementos al nonce hasta que su hash\nempiece por %s. Cada intento hace ruido de hackeo." % NONCE_PREFIX
	return ""


static func _shuffle(rng: RandomNumberGenerator, arr: Array) -> void:
	for i in range(arr.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var tmp = arr[i]
		arr[i] = arr[j]
		arr[j] = tmp


## Procesa la elección `option_index` (posición en `options`).
## Devuelve {"ok": bool, "solved": bool, "progress": float}.
func choose(option_index: int) -> Dictionary:
	if option_index < 0 or option_index >= options.size():
		return {"ok": false, "solved": false, "progress": progress()}
	match puzzle_type:
		"hash":
			var ok := option_index == correct_index
			return {"ok": ok, "solved": ok, "progress": 1.0 if ok else 0.0}
		"nonce":
			var opt: Dictionary = options[option_index]
			nonce_current += int(opt["delta"])
			nonce_attempts += 1
			var solved := current_hash().begins_with(NONCE_PREFIX)
			return {"ok": true, "solved": solved, "progress": progress()}
		"block_sequence", "key_chain", "transaction_routing":
			var opt: Dictionary = options[option_index]
			var id = opt["id"]
			if id in _placed:
				return {"ok": false, "solved": false, "progress": progress()}
			var expected_next = _expected[_placed.size()]
			if id == expected_next:
				_placed.append(id)
				return {"ok": true, "solved": _placed.size() == _expected.size(),
					"progress": progress()}
			if not _placed.is_empty():
				_placed.pop_back()
			return {"ok": false, "solved": false, "progress": progress()}
	return {"ok": false, "solved": false, "progress": progress()}


func progress() -> float:
	match puzzle_type:
		"block_sequence", "key_chain", "transaction_routing":
			return float(_placed.size()) / float(maxi(_expected.size(), 1))
		"nonce":
			if current_hash().begins_with(NONCE_PREFIX) and nonce_current > nonce_start:
				return 1.0
			var span := maxi(nonce_target - nonce_start, 1)
			return clampf(float(nonce_current - nonce_start) / float(span), 0.0, 0.97)
	return 0.0


func placed_count() -> int:
	return _placed.size()


func is_placed(option_index: int) -> bool:
	if option_index < 0 or option_index >= options.size():
		return false
	if puzzle_type == "hash":
		return false  # el hash no coloca piezas: acierta o falla
	var opt: Dictionary = options[option_index]
	return opt["id"] in _placed
