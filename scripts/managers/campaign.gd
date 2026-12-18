class_name Campaign
extends RefCounted
## Marco de campaña (GDD §5, §6 y §3K): los 21 bloques en 5 actos y
## 7 capítulos, con sus killers, la progresión del jugador y la
## persistencia entre sesiones.
##
## Lógica pura y sin escena (como NodePuzzle/FinalCodePuzzle): los
## datos de la campaña viven aquí como única fuente — títulos, actos,
## capítulos, rompecabezas dominante, killer de cierre, número de
## nodos y nivel del Threat Director por bloque — y el estado de la
## partida (bloques completados, killers caídos, pilares perdidos por
## WHO KNOWS WHO, último uso del Flipper y fragmentos de Satoshi) se
## guarda/carga en JSON. La presentación (el menú CAMPAIGN CHAIN de
## la §6 y el HUD) consume `chain_entries()` y `block_info()`.
##
## Reglas que este marco hace cumplir:
## - Desbloqueo secuencial: el bloque N se abre al completar el N-1.
## - Cada killer caído le quita a WHO KNOWS WHO su pilar para el
##   resto de la campaña (§3K); el Banco Central nunca cae: no es un
##   killer ni aparece en la tabla de killers.
## - Flipper: 1 uso cada dos niveles, a través de los bloques (§3E).
## - Satoshi Protocol: un fragmento por acto completado (§9C).
## - El nivel del Threat Director es el acto (I=1 … V=5), que es la
##   escala de topes adaptation_caps del propio Director (§5).

const TOTAL_BLOCKS := 21
const SAVE_VERSION := 1

## Actos: índice (1-5) -> datos. Rangos según GDD §5 (4-4-5-5-3).
const ACTS := {
	1: {"roman": "I", "title": "THE UNDERGROUND", "first": 1, "last": 4,
		"goal": "Aprender a sobrevivir."},
	2: {"roman": "II", "title": "THE NETWORK", "first": 5, "last": 8,
		"goal": "Aprender a administrar recursos."},
	3: {"roman": "III", "title": "MONETARY CONTROL", "first": 9, "last": 13,
		"goal": "Sobrevivir a la adaptación."},
	4: {"roman": "IV", "title": "THE CORE", "first": 14, "last": 18,
		"goal": "Intervenir la infraestructura principal."},
	5: {"roman": "V", "title": "GENESIS", "first": 19, "last": 21,
		"goal": "Completar la misión."},
}

## Killers (§3K): id -> datos. `pillar` es lo que WHO KNOWS WHO
## pierde cuando el killer cae; `group` es su brazo de poder.
const KILLERS := {
	"bank_boss": {"name": "THE BANK BOSS", "block": 3, "group": "THE FAMILY",
		"domain": "la banca", "pillar": "banca"},
	"broadcaster": {"name": "THE BROADCASTER", "block": 6, "group": "THE FAMILY",
		"domain": "los medios y las comunicaciones", "pillar": "senal"},
	"oil_king": {"name": "THE OIL KING", "block": 9, "group": "THE FAMILY",
		"domain": "la energía", "pillar": "energia"},
	"arms_broker": {"name": "THE ARMS BROKER", "block": 12, "group": "THE FAMILY",
		"domain": "las armas", "pillar": "armas"},
	"harvest_lord": {"name": "THE HARVEST LORD", "block": 15, "group": "THE FAMILY",
		"domain": "los alimentos y las medicinas", "pillar": "cosecha"},
	"technocrat": {"name": "THE TECHNOCRAT", "block": 18, "group": "PODER VISIBLE",
		"domain": "el poder no electo que redacta y ejecuta", "pillar": "operador"},
	"president": {"name": "THE PRESIDENT", "block": 18, "group": "PODER VISIBLE",
		"domain": "el magnate hecho presidente que firma", "pillar": "firmante"},
	"who_knows_who": {"name": "WHO KNOWS WHO", "block": 21, "group": "EL DUENO",
		"domain": "el dueño del mundo", "pillar": "conocimiento"},
}

## Bloques: número -> datos del GDD §5. `puzzle` es el rompecabezas
## dominante; `killers` los ids que cierran el bloque (018 lleva dos);
## `unlock` la herramienta que se encuentra en el bloque, si la hay;
## `scene` la escena jugable construida (001 y 002 por ahora).
const BLOCKS := {
	1: {"title": "THE UNDERGROUND", "puzzle": "hash", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_01.tscn",
		"novelty": "Tutorial de sigilo, hackeo y EMP; solo drones Scout."},
	2: {"title": "THE FLOODGATES", "puzzle": "block_sequence", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_02.tscn",
		"novelty": "La maquinaria tapa los pasos; chapotear delata."},
	3: {"title": "THE PAPER ARCHIVES", "puzzle": "transaction_routing",
		"killers": ["bank_boss"], "unlock": "", "scene": "res://scenes/levels/level_03.tscn",
		"novelty": "Primera búsqueda prolongada; aparecen los señuelos."},
	4: {"title": "THE ASCENT", "puzzle": "nonce", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_04.tscn",
		"novelty": "Verticalidad; al final aparece el primer dron Hunter."},
	5: {"title": "THE NETWORK", "puzzle": "hash", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_05.tscn",
		"novelty": "4 nodos por nivel y drones Hunter como estándar."},
	6: {"title": "THE PACKET HALL", "puzzle": "transaction_routing",
		"killers": ["broadcaster"], "unlock": "", "scene": "res://scenes/levels/level_06.tscn",
		"novelty": "Densidad de drones: cada EMP es una decisión."},
	7: {"title": "THE WIRETAP", "puzzle": "block_sequence", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_07.tscn",
		"novelty": "La capa digital del Banco entra en juego pleno."},
	8: {"title": "THE UPLINK", "puzzle": "nonce", "killers": [],
		"unlock": "ghost", "scene": "res://scenes/levels/level_08.tscn",
		"novelty": "Primeros secuaces (Auditores); se encuentra la GHOST."},
	9: {"title": "MONETARY CONTROL", "puzzle": "combined",
		"killers": ["oil_king"], "unlock": "", "scene": "res://scenes/levels/level_09.tscn",
		"novelty": "Bloqueos dinámicos de zonas; el Director se expresa completo."},
	10: {"title": "THE SETTLEMENT VAULT", "puzzle": "key_chain", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_10.tscn",
		"novelty": "Drones Guardian en los nodos; primeros componentes de FRANKENSTEIN."},
	11: {"title": "THE TRADING FLOOR", "puzzle": "block_sequence", "killers": [],
		"unlock": "peacemaker", "scene": "res://scenes/levels/level_11.tscn",
		"novelty": "Caos sonoro; se encuentra la PEACEMAKER."},
	12: {"title": "THE BOARDROOM", "puzzle": "transaction_routing",
		"killers": ["arms_broker"], "unlock": "", "scene": "res://scenes/levels/level_12.tscn",
		"novelty": "Secuaces en parejas y control ambiental de luces."},
	13: {"title": "THE FREEZE", "puzzle": "nonce", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_13.tscn",
		"novelty": "Oleadas de bloqueo por sectores; taller completo."},
	14: {"title": "THE CORE", "puzzle": "combined", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_14.tscn",
		"novelty": "Todos los tipos de dron a la vez; nodos de dos etapas."},
	15: {"title": "THE LEDGER", "puzzle": "key_chain",
		"killers": ["harvest_lord"], "unlock": "", "scene": "res://scenes/levels/level_15.tscn",
		"novelty": "Guardianes en pareja sobre los nodos clave."},
	16: {"title": "PROOF OF WORK", "puzzle": "hash", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_16.tscn",
		"novelty": "Ruido extremo constante; temporizadores al límite."},
	17: {"title": "THE MIRROR VAULT", "puzzle": "combined", "killers": [],
		"unlock": "", "scene": "res://scenes/levels/level_17.tscn",
		"novelty": "La capa digital se vuelve contra los drones; mejoras de FRANKENSTEIN."},
	18: {"title": "THE DECISION CHAMBER", "puzzle": "key_chain",
		"killers": ["technocrat", "president"], "unlock": "", "scene": "res://scenes/levels/level_18.tscn",
		"novelty": "Capítulo doble del poder visible: uno redacta y el otro firma."},
	19: {"title": "GENESIS", "puzzle": "combined", "killers": [],
		"unlock": "", "scene": "",
		"novelty": "Todas las mecánicas combinadas; el Banco usa todo lo aprendido."},
	20: {"title": "BLOCK ZERO", "puzzle": "full_chain", "killers": [],
		"unlock": "", "scene": "",
		"novelty": "Los cinco tipos de rompecabezas encadenados; Director al máximo."},
	21: {"title": "THE LAST PROTOCOL", "puzzle": "final_code",
		"killers": ["who_knows_who"], "unlock": "", "scene": "",
		"novelty": "La reconstrucción del código final en su forma definitiva."},
}

# --- Estado de la partida -----------------------------------------------------

var completed_blocks: Dictionary = {}  # numero -> true
var defeated_killers: Dictionary = {}  # id -> true
var flipper_last_used_block := 0  # 0 = nunca usado
var campaign_complete := false


# --- Consultas estáticas sobre los datos --------------------------------------

static func is_valid_block(n: int) -> bool:
	return BLOCKS.has(n)


static func block_info(n: int) -> Dictionary:
	if not BLOCKS.has(n):
		return {}
	var b: Dictionary = BLOCKS[n]
	var act := act_for_block(n)
	var a: Dictionary = ACTS[act]
	return {
		"number": n,
		"label": "%03d" % n,
		"title": b["title"],
		"act": act,
		"act_roman": a["roman"],
		"act_title": a["title"],
		"chapter": chapter_for_block(n),
		"puzzle": b["puzzle"],
		"killers": (b["killers"] as Array).duplicate(),
		"is_killer_block": not (b["killers"] as Array).is_empty(),
		"unlock": b["unlock"],
		"scene": b["scene"],
		"novelty": b["novelty"],
		"node_count": node_count_for_block(n),
		"director_tier": tier_for_block(n),
	}


static func act_for_block(n: int) -> int:
	for act in ACTS:
		var a: Dictionary = ACTS[act]
		if n >= int(a["first"]) and n <= int(a["last"]):
			return int(act)
	return 1


## Capítulos de 3 bloques (§5): 001-003 = 1, …, 019-021 = 7.
static func chapter_for_block(n: int) -> int:
	return clampi((n - 1) / 3 + 1, 1, 7)


static func killer_info(killer_id: String) -> Dictionary:
	if not KILLERS.has(killer_id):
		return {}
	var k: Dictionary = KILLERS[killer_id]
	return {"id": killer_id, "name": k["name"], "block": k["block"],
		"group": k["group"], "domain": k["domain"], "pillar": k["pillar"]}


static func killer_blocks() -> Array:
	var out: Array = []
	for n in BLOCKS:
		if not (BLOCKS[n]["killers"] as Array).is_empty():
			out.append(int(n))
	out.sort()
	return out


## Nodos por bloque (§3B: entre 3 y 5 según dificultad; el 005 fija 4).
static func node_count_for_block(n: int) -> int:
	match act_for_block(n):
		1:
			return 3
		2, 3:
			return 4
		_:
			return 5


## Nivel del Threat Director por bloque = acto (escala 1-5 del Director).
static func tier_for_block(n: int) -> int:
	return act_for_block(n)


# --- Progresión ---------------------------------------------------------------

func is_completed(n: int) -> bool:
	return bool(completed_blocks.get(n, false))


func is_unlocked(n: int) -> bool:
	if not is_valid_block(n):
		return false
	if n == 1:
		return true
	return is_completed(n - 1)


## Bloque en curso: el primer bloque no completado (el que el menú
## enciende en naranja). 0 si la campaña está completa.
func current_block() -> int:
	for n in range(1, TOTAL_BLOCKS + 1):
		if not is_completed(n):
			return n
	return 0


func completed_count() -> int:
	return completed_blocks.size()


## Marca un bloque como completado. Devuelve un resumen con lo que
## la compleción desbloquea: siguiente bloque, acto cerrado (con su
## fragmento de Satoshi, §9C) y fin de campaña.
func complete_block(n: int) -> Dictionary:
	var result := {"newly_completed": false, "next_block": 0,
		"act_completed": 0, "satoshi_fragments": satoshi_fragments(),
		"campaign_complete": campaign_complete}
	if not is_valid_block(n) or is_completed(n) or not is_unlocked(n):
		return result
	completed_blocks[n] = true
	result["newly_completed"] = true
	var a: Dictionary = ACTS[act_for_block(n)]
	if n == int(a["last"]):
		result["act_completed"] = act_for_block(n)
	result["satoshi_fragments"] = satoshi_fragments()
	if n == TOTAL_BLOCKS:
		campaign_complete = true
	result["campaign_complete"] = campaign_complete
	var nxt := current_block()
	result["next_block"] = nxt
	return result


## Fragmentos de Satoshi (§9C): uno por acto cerrado.
func satoshi_fragments() -> int:
	var count := 0
	for act in ACTS:
		if is_completed(int(ACTS[act]["last"])):
			count += 1
	return count


# --- Killers y pilares (§3K) ---------------------------------------------------

func is_killer_defeated(killer_id: String) -> bool:
	return bool(defeated_killers.get(killer_id, false))


## Registra la caída de un killer: queda incapacitado de forma
## permanente y WHO KNOWS WHO pierde su pilar. Devuelve el pilar
## perdido ("" si el killer no existe o ya había caído).
func defeat_killer(killer_id: String) -> String:
	if not KILLERS.has(killer_id) or is_killer_defeated(killer_id):
		return ""
	defeated_killers[killer_id] = true
	return String(KILLERS[killer_id]["pillar"])


## Pilares que WHO KNOWS WHO ya perdió, en orden de bloque.
func pillars_lost() -> Array:
	var out: Array = []
	for n in range(1, TOTAL_BLOCKS + 1):
		for kid in (BLOCKS[n]["killers"] as Array):
			if is_killer_defeated(String(kid)):
				out.append(String(KILLERS[kid]["pillar"]))
	return out


## Pilares que aún le responden (las 8 figuras de §3K).
func pillars_remaining() -> int:
	return KILLERS.size() - defeated_killers.size()


## ¿Están caídos todos los killers de un bloque? (El 018 exige dos.)
func block_killers_defeated(n: int) -> bool:
	if not is_valid_block(n):
		return false
	for kid in (BLOCKS[n]["killers"] as Array):
		if not is_killer_defeated(String(kid)):
			return false
	return true


# --- Flipper entre bloques (§3E) ----------------------------------------------

func record_flipper_use(block_number: int) -> void:
	flipper_last_used_block = block_number


func flipper_available(block_number: int) -> bool:
	if flipper_last_used_block <= 0:
		return true
	return block_number >= flipper_last_used_block + 2


func flipper_next_available_block() -> int:
	return flipper_last_used_block + 2


# --- La cadena del menú (§6) ----------------------------------------------------

## Una entrada por bloque, en orden, con su estado para el panel
## CAMPAIGN CHAIN: completed / current / locked y la marca de bloque
## sellado con jefe en los bloques de killer.
func chain_entries() -> Array:
	var out: Array = []
	var cur := current_block()
	for n in range(1, TOTAL_BLOCKS + 1):
		var info := block_info(n)
		var state := "locked"
		if is_completed(n):
			state = "completed"
		elif n == cur:
			state = "current"
		out.append({
			"number": n, "label": info["label"], "title": info["title"],
			"act": info["act"], "act_roman": info["act_roman"],
			"state": state, "killer_sealed": info["is_killer_block"],
			"killers": info["killers"],
		})
	return out


# --- Persistencia ---------------------------------------------------------------

func serialize() -> Dictionary:
	var done: Array = []
	for n in completed_blocks:
		done.append(int(n))
	done.sort()
	var fallen: Array = []
	for kid in defeated_killers:
		fallen.append(String(kid))
	fallen.sort()
	return {"version": SAVE_VERSION, "completed": done, "killers": fallen,
		"flipper_last_used_block": flipper_last_used_block,
		"campaign_complete": campaign_complete}


func deserialize(data: Dictionary) -> void:
	completed_blocks.clear()
	defeated_killers.clear()
	flipper_last_used_block = 0
	campaign_complete = false
	for n in (data.get("completed", []) as Array):
		if is_valid_block(int(n)):
			completed_blocks[int(n)] = true
	for kid in (data.get("killers", []) as Array):
		if KILLERS.has(String(kid)):
			defeated_killers[String(kid)] = true
	flipper_last_used_block = int(data.get("flipper_last_used_block", 0))
	campaign_complete = bool(data.get("campaign_complete", false)) \
		or is_completed(TOTAL_BLOCKS)


func save_to(path: String) -> bool:
	var f := FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		return false
	f.store_string(JSON.stringify(serialize()))
	return true


func load_from(path: String) -> bool:
	if not FileAccess.file_exists(path):
		return false
	var f := FileAccess.open(path, FileAccess.READ)
	if f == null:
		return false
	var parsed = JSON.parse_string(f.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		return false
	deserialize(parsed)
	return true
