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


## Carga el estado persistido de la campaña (sin guardado = partida
## virgen, con solo el bloque 001 desbloqueado).
static func load_campaign() -> Campaign:
	var c := Campaign.new()
	c.load_from(SAVE_PATH)
	return c


static func has_save() -> bool:
	return FileAccess.file_exists(SAVE_PATH)
