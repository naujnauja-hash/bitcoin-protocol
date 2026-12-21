class_name GameFlow
extends RefCounted
## Flujo de juego — Fase 1.5, Tarea 7. Datos que viajan entre
## escenas del flujo principal (menú → bloque → transición →
## siguiente bloque) sin autoloads: variables estáticas que viven
## lo que vive la partida y que BaseLevel rellena al escapar de un
## bloque y la pantalla de transición consume al cargar.
##
## Las rutas de escena y de guardado son la ÚNICA fuente para el
## menú, la transición y el menú de pausa: SAVE_PATH es la misma
## ruta que BaseLevel.CAMPAIGN_SAVE_PATH (el guardado de Campaign
## que los niveles ya escriben al completar un bloque).

const MENU_SCENE := "res://scenes/main/main.tscn"
const TRANSITION_SCENE := "res://scenes/main/transition.tscn"
const SAVE_PATH := "user://bitcoin_protocol_campaign.json"
## El tramo de llegada al Bloque 001 (calle → Miss Bunny →
## portón → Salón Redondo → puerta del Banco): la APERTURA del
## bloque, no un nivel — sin killer ni cuota (decisión de
## Sr. Stone, 2026-12-20; su escena ya trae NEXT_SCENE al 001).
const ARRIVAL_001_SCENE := "res://scenes/levels/arrival_001.tscn"

## Resultado del último escape registrado (de Campaign.complete_block).
static var completed_block := 0
static var next_block := 0
static var act_completed := 0
static var satoshi_fragments := 0
static var campaign_complete := false


## Lo llama BaseLevel justo después de guardar la compleción.
static func register_escape(block: int, result: Dictionary) -> void:
	completed_block = block
	next_block = int(result.get("next_block", 0))
	act_completed = int(result.get("act_completed", 0))
	satoshi_fragments = int(result.get("satoshi_fragments", 0))
	campaign_complete = bool(result.get("campaign_complete", false))


static func reset() -> void:
	completed_block = 0
	next_block = 0
	act_completed = 0
	satoshi_fragments = 0
	campaign_complete = false


## Escena jugable de un bloque ("" en los bloques aún sin construir,
## hoy 019–021: el menú los muestra como «próximamente»).
static func scene_for_block(n: int) -> String:
	var info := Campaign.block_info(n)
	if info.is_empty():
		return ""
	return String(info.get("scene", ""))


## Escena de ENTRADA a un bloque desde el menú: entrar al 001 es
## cruzar su tramo de llegada (la apertura del bloque, que al
## cruzar la puerta del Banco carga el propio 001); cualquier
## otro bloque se entra directo a su escena, y un bloque sin
## escena construida devuelve "" igual que scene_for_block.
static func entry_scene_for_block(n: int) -> String:
	if n == 1:
		return ARRIVAL_001_SCENE
	return scene_for_block(n)


## Carga el estado persistido de la campaña (sin guardado = partida
## virgen, con solo el bloque 001 desbloqueado).
static func load_campaign() -> Campaign:
	var c := Campaign.new()
	c.load_from(SAVE_PATH)
	return c


static func has_save() -> bool:
	return FileAccess.file_exists(SAVE_PATH)
