class_name ChaseRooms
extends RefCounted
## Habitaciones diferenciadas por estilo de persecución — Protocol
## Loop fase 4 (GDD §3I): «cada habitación favorece posibilidades de
## persecución distintas — unas favorecen los loops, otras el sigilo,
## otras la improvisación. El jugador no aprende un truco: aprende a
## dominar la arquitectura de cada instalación».
##
## Cada zona A–G de THE UNDERGROUND (las mismas del Sound Manager,
## §3F) tiene un estilo dominante y modificadores REALES que el nivel
## aplica al jugador y al Banco Central según la sala en la que está
## cada uno (nunca conocimiento mágico: son propiedades del espacio):
##
## - LOOPING (B Server Room, D Network Room, G Central Hall): salas
##   con obstáculos para rodear (racks, pilares, la maquinaria central
##   de G). La resistencia del jugador se regenera ×1.5 — hay espacio
##   para dosificar el esfuerzo — y en B/D el Banco gira más lento
##   entre racks (velocidad ×0.90).
## - STEALTH (C West Hall, E East Hall): pasillos oscuros con los
##   armarios y las nuevas zonas oscuras. El jugador gana +0.18 de
##   ocultación ambiental (si no corre) y la visión del Banco cae
##   ×0.85: aquí se rompe la línea de visión y se desaparece.
## - ENVIRONMENTAL (A Entry, F Core Terminal): el entorno manda —
##   el agua de A frena al Banco (×0.85) y delata los pasos (§3F), y
##   la maquinaria de F tapa sonidos (§3F), da +0.10 de ocultación
##   y recorta la visión del Banco (×0.90). Improvisar con la sala.
##
## Lógica pura y estática: el nivel la consulta con la zona que ya
## calcula el Sound Manager y aplica los valores; las pruebas
## headless la verifican sin escena.

const STYLE_LOOPING := "looping"
const STYLE_STEALTH := "stealth"
const STYLE_ENVIRONMENTAL := "environmental"

const STYLE_LABELS := {
	STYLE_LOOPING: "LOOPING — rodear obstáculos y dosificar la resistencia",
	STYLE_STEALTH: "SIGILO — romper la visión y desaparecer",
	STYLE_ENVIRONMENTAL: "ENTORNO — usar la sala (agua, maquinaria) a tu favor",
}

## Perfil por zona: estilo dominante + modificadores.
## - concealment_bonus: ocultación ambiental del jugador (sin correr).
## - stamina_regen_mult: multiplicador de regeneración de resistencia.
## - bank_speed_mult / bank_view_mult: velocidad y visión del Banco
##   Central MIENTRAS está en esa sala (la sala lo condiciona a él
##   igual que al jugador).
const PROFILES := {
	"A": {"style": STYLE_ENVIRONMENTAL, "concealment_bonus": 0.05,
		"stamina_regen_mult": 0.85, "bank_speed_mult": 0.85, "bank_view_mult": 0.95},
	"B": {"style": STYLE_LOOPING, "concealment_bonus": 0.05,
		"stamina_regen_mult": 1.5, "bank_speed_mult": 0.90, "bank_view_mult": 0.95},
	"C": {"style": STYLE_STEALTH, "concealment_bonus": 0.18,
		"stamina_regen_mult": 1.1, "bank_speed_mult": 0.95, "bank_view_mult": 0.85},
	"D": {"style": STYLE_LOOPING, "concealment_bonus": 0.05,
		"stamina_regen_mult": 1.5, "bank_speed_mult": 0.90, "bank_view_mult": 0.95},
	"E": {"style": STYLE_STEALTH, "concealment_bonus": 0.18,
		"stamina_regen_mult": 1.1, "bank_speed_mult": 0.95, "bank_view_mult": 0.85},
	"F": {"style": STYLE_ENVIRONMENTAL, "concealment_bonus": 0.10,
		"stamina_regen_mult": 1.0, "bank_speed_mult": 0.92, "bank_view_mult": 0.90},
	"G": {"style": STYLE_LOOPING, "concealment_bonus": 0.0,
		"stamina_regen_mult": 1.5, "bank_speed_mult": 1.0, "bank_view_mult": 1.05},
}

const DEFAULT_PROFILE := {"style": STYLE_LOOPING, "concealment_bonus": 0.0,
	"stamina_regen_mult": 1.0, "bank_speed_mult": 1.0, "bank_view_mult": 1.0}


static func profile_for_zone(zone_id: String) -> Dictionary:
	return PROFILES.get(zone_id, DEFAULT_PROFILE)


static func style_for_zone(zone_id: String) -> String:
	return String(profile_for_zone(zone_id)["style"])


static func style_label(zone_id: String) -> String:
	return STYLE_LABELS.get(style_for_zone(zone_id), "")


## Estilos distintos presentes en el nivel (para pruebas y balance).
static func distinct_styles() -> Array:
	var out: Array = []
	for zid in PROFILES:
		var s := style_for_zone(zid)
		if not out.has(s):
			out.append(s)
	return out
