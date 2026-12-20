extends Node
## Sound Manager — el sonido como mecánica completa (GDD §3F) y las
## zonas A–G diferenciadas de THE UNDERGROUND (Bloque 001).
##
## Cada evento de ruido lleva: posición de origen, intensidad, radio
## máximo de detección, tipo y duración (ver PROFILES). La detección NO
## es solo distancia en línea recta: la propagación se simplifica por
## zonas — mismo sector = sin atenuación, sector vecino = ×0.65,
## sector lejano = ×0.35 (paredes y compartimentos) — y cada zona
## modifica el sonido:
##
## - A · ENTRY (corredor inundado): chapotear — caminar y correr hacen
##   MÁS ruido (+0.15 de intensidad).
## - B · SERVER ROOM, D · NETWORK ROOM, F · CORE TERMINAL: el zumbido
##   de la maquinaria TAPA los sonidos suaves del jugador (cobertura
##   0.25 / 0.25 / 0.35 sobre pasos y hackeo, nunca sobre explosiones).
## - C · WEST HALL y E · EAST HALL: sectores silenciosos, sin cobertura.
## - G · CENTRAL HALL: eco — el radio de cualquier ruido crece ×1.25.
##
## El jugador puede usarlo estratégicamente: moverse donde la maquinaria
## lo tapa, o provocar un ruido en otra zona para que el Banco Central
## investigue una posición falsa (los oyentes solo reciben la posición
## del EVENTO, nunca la del jugador si no coincide).
##
## Los oyentes son el Banco Central (receive_sound_event: la
## propagación ya la calculó este manager, sin chequeo mágico) y los
## drones Scout (hear_sound: investigan ruidos fuertes). Además el
## manager reproduce un tono procedural por tipo de evento
## (AudioStreamWAV generado en código: sin assets externos) y guarda el
## historial de eventos para el HUD, las pruebas y el balance.

signal noise_emitted(event: Dictionary)

## Perfiles de ruido del GDD §3F: intensidad 0..1, radio en metros y
## duración orientativa del evento en segundos.
const PROFILES := {
	"crouch": {"intensity": 0.1, "radius": 4.0, "duration": 0.3},
	"walk": {"intensity": 0.3, "radius": 9.0, "duration": 0.4},
	"run": {"intensity": 0.8, "radius": 20.0, "duration": 0.6},
	"hack": {"intensity": 0.35, "radius": 10.0, "duration": 1.0},
	"emp": {"intensity": 0.5, "radius": 14.0, "duration": 0.8},
	"flipper": {"intensity": 0.45, "radius": 12.0, "duration": 0.8},
	"puzzle_error": {"intensity": 0.6, "radius": 14.0, "duration": 0.7},
	"final_error": {"intensity": 0.7, "radius": 16.0, "duration": 0.7},
	"node_complete": {"intensity": 0.4, "radius": 12.0, "duration": 0.9},
	"door": {"intensity": 0.4, "radius": 10.0, "duration": 0.8},
	"vault": {"intensity": 0.5, "radius": 12.0, "duration": 0.6},
	"explosion": {"intensity": 1.0, "radius": 40.0, "duration": 2.5},
	"alarm": {"intensity": 0.9, "radius": 35.0, "duration": 3.0},
	"frankenstein_charge": {"intensity": 0.55, "radius": 16.0, "duration": 3.0},
	"frankenstein_discharge": {"intensity": 0.85, "radius": 28.0, "duration": 1.2},
	"peacemaker": {"intensity": 1.0, "radius": 40.0, "duration": 1.0},
	"ghost": {"intensity": 0.35, "radius": 10.0, "duration": 0.5},
	"pickup": {"intensity": 0.25, "radius": 8.0, "duration": 0.4},
	"craft": {"intensity": 0.45, "radius": 12.0, "duration": 1.0},
	"floodgate": {"intensity": 0.75, "radius": 22.0, "duration": 1.4},
	"drain": {"intensity": 0.85, "radius": 26.0, "duration": 1.8},
	"paper_storm": {"intensity": 0.8, "radius": 24.0, "duration": 2.0},
	"decoy": {"intensity": 0.7, "radius": 18.0, "duration": 1.0},
	"vault_seal": {"intensity": 0.9, "radius": 30.0, "duration": 2.0},
	"barricade": {"intensity": 0.6, "radius": 14.0, "duration": 1.0},
	"hunter_active": {"intensity": 0.85, "radius": 26.0, "duration": 1.6},
	"hunter_flush": {"intensity": 0.7, "radius": 16.0, "duration": 0.9},
	"network_link": {"intensity": 0.5, "radius": 14.0, "duration": 1.0},
	"network_denied": {"intensity": 0.45, "radius": 10.0, "duration": 0.6},
	"uplink_open": {"intensity": 0.8, "radius": 24.0, "duration": 1.4},
	"false_signal": {"intensity": 0.7, "radius": 18.0, "duration": 1.0},
	"gate_redirect": {"intensity": 0.65, "radius": 16.0, "duration": 1.1},
	"airlock_lock": {"intensity": 0.9, "radius": 30.0, "duration": 2.0},
	"visor_stun": {"intensity": 0.6, "radius": 14.0, "duration": 0.8},
	"camera_alert": {"intensity": 0.85, "radius": 26.0, "duration": 1.2},
	"sensor_ping": {"intensity": 0.7, "radius": 18.0, "duration": 0.8},
	"false_feed": {"intensity": 0.6, "radius": 14.0, "duration": 1.0},
	"camera_off": {"intensity": 0.5, "radius": 12.0, "duration": 0.7},
	"auditor_report": {"intensity": 0.85, "radius": 26.0, "duration": 1.2},
	"uplink_window": {"intensity": 0.7, "radius": 20.0, "duration": 1.2},
	"auditor_down": {"intensity": 0.5, "radius": 12.0, "duration": 0.8},
	"ghost_pickup": {"intensity": 0.3, "radius": 8.0, "duration": 0.5},
	"sector_cut": {"intensity": 0.75, "radius": 22.0, "duration": 1.4},
	"consumption_spike": {"intensity": 0.7, "radius": 18.0, "duration": 1.0},
	"settlement_seal": {"intensity": 0.95, "radius": 30.0, "duration": 2.0},
	"king_audit": {"intensity": 0.8, "radius": 24.0, "duration": 1.2},
	"guardian_shield": {"intensity": 0.55, "radius": 14.0, "duration": 0.8},
	"guardian_lure": {"intensity": 0.7, "radius": 18.0, "duration": 1.0},
	"guardian_down": {"intensity": 0.6, "radius": 16.0, "duration": 0.9},
	"trading_bell": {"intensity": 0.9, "radius": 32.0, "duration": 1.6},
	"trading_alarm": {"intensity": 0.8, "radius": 26.0, "duration": 1.2},
	"peacemaker_pickup": {"intensity": 0.3, "radius": 8.0, "duration": 0.5},
	"dossier_feed": {"intensity": 0.6, "radius": 16.0, "duration": 0.9},
	"shredder": {"intensity": 0.55, "radius": 14.0, "duration": 1.1},
	"summon_call": {"intensity": 0.7, "radius": 20.0, "duration": 1.0},
	"panic_seal": {"intensity": 0.95, "radius": 30.0, "duration": 2.0},
	"freeze_wave": {"intensity": 0.85, "radius": 26.0, "duration": 1.6},
	"thaw_vent": {"intensity": 0.7, "radius": 18.0, "duration": 1.0},
	"freeze_denied": {"intensity": 0.5, "radius": 12.0, "duration": 0.6},
	"core_surge": {"intensity": 0.9, "radius": 26.0, "duration": 1.4},
	"core_stage": {"intensity": 0.55, "radius": 16.0, "duration": 0.8},
	"ledger_entry": {"intensity": 0.5, "radius": 14.0, "duration": 0.7},
	"false_entry": {"intensity": 0.6, "radius": 16.0, "duration": 0.9},
	"book_burn": {"intensity": 0.9, "radius": 28.0, "duration": 1.8},
	"archive_seal": {"intensity": 0.95, "radius": 30.0, "duration": 2.0},
	"lord_read": {"intensity": 0.35, "radius": 10.0, "duration": 0.6},
	"boiler_roar": {"intensity": 0.9, "radius": 30.0, "duration": 2.0},
	"heat_vent": {"intensity": 0.7, "radius": 18.0, "duration": 1.0},
	"overheat_vent": {"intensity": 1.0, "radius": 36.0, "duration": 2.2},
	"pow_denied": {"intensity": 0.5, "radius": 12.0, "duration": 0.6},
	"mirror_override": {"intensity": 0.8, "radius": 24.0, "duration": 1.2},
	"mirror_core": {"intensity": 0.6, "radius": 16.0, "duration": 0.9},
	"mirror_denied": {"intensity": 0.5, "radius": 12.0, "duration": 0.6},
	"decision_rewrite": {"intensity": 0.75, "radius": 22.0, "duration": 1.2},
	"channel_blind": {"intensity": 0.55, "radius": 14.0, "duration": 0.9},
	"technocrat_fall": {"intensity": 0.9, "radius": 28.0, "duration": 1.8},
	"signature_pen": {"intensity": 0.3, "radius": 8.0, "duration": 0.5},
	"measure_sealed": {"intensity": 0.9, "radius": 28.0, "duration": 1.6},
	"president_fall": {"intensity": 0.95, "radius": 32.0, "duration": 2.0},
	"decision_denied": {"intensity": 0.5, "radius": 12.0, "duration": 0.6},
	"sentence_steps": {"intensity": 0.65, "radius": 18.0, "duration": 0.8},
}

## Tipos "suaves" que la maquinaria de una zona puede tapar.
const MASKABLE := ["crouch", "walk", "run", "hack"]

## Zonas A–G de THE UNDERGROUND (rectángulos en el plano XZ, coinciden
## con la geometría construida en tools/build_level.gd) + las zonas de
## la cáscara según se construyen (H: Etapa 1, DISENO-MAPA §3.4). El
## orden importa: zone_at devuelve la PRIMERA zona que contiene el
## punto, y el corredor A debe ganar a H en su rectángulo.
const ZONES := {
	"A": {"name": "ENTRY", "rect": Rect2(-4.5, 16.5, 9.0, 16.0), "cover": 0.0, "echo": 1.0, "splash": true},
	"B": {"name": "SERVER ROOM", "rect": Rect2(-28.5, -28.5, 18.0, 12.0), "cover": 0.25, "echo": 1.0, "splash": false},
	"C": {"name": "WEST HALL", "rect": Rect2(-28.5, -16.5, 18.0, 33.0), "cover": 0.0, "echo": 1.0, "splash": false},
	"D": {"name": "NETWORK ROOM", "rect": Rect2(10.5, -28.5, 18.0, 12.0), "cover": 0.25, "echo": 1.0, "splash": false},
	"E": {"name": "EAST HALL", "rect": Rect2(10.5, -16.5, 18.0, 33.0), "cover": 0.0, "echo": 1.0, "splash": false},
	"F": {"name": "CORE TERMINAL", "rect": Rect2(-10.5, -28.5, 21.0, 12.0), "cover": 0.35, "echo": 1.0, "splash": false},
	"G": {"name": "CENTRAL HALL", "rect": Rect2(-10.5, -16.5, 21.0, 33.0), "cover": 0.0, "echo": 1.25, "splash": false},
	# H (Etapa 1): el ruido industrial del muelle tapa a ráfagas; en
	# esta etapa se representa como cobertura constante 0,15.
	"H": {"name": "EL MUELLE DE RECEPCIÓN", "rect": Rect2(-52.0, 16.5, 58.0, 31.5), "cover": 0.15, "echo": 1.0, "splash": false},
	# I (Etapa 1): chapoteo en todo el vaso (splash) y las bombas que
	# tapan a ritmo fijo representadas como cobertura constante 0,20.
	"I": {"name": "LA CISTERNA", "rect": Rect2(6.0, 16.5, 46.0, 31.5), "cover": 0.2, "echo": 1.0, "splash": true},
	# J (Etapa 1): papel y polvo — silenciosa, sin cobertura: dentro
	# de los callejones cualquier sonido propio se recorta nítido
	# (DISENO-SONIDO §5, zona J); lo que protege de lejos es la
	# atenuación entre zonas, no una cobertura inventada.
	"J": {"name": "EL ARCHIVO DE LA DEUDA", "rect": Rect2(-52.0, -48.0, 104.0, 19.5), "cover": 0.0, "echo": 1.0, "splash": false},
	# K (Etapa 1): la zona más «banco moderno» del piso — la
	# tesorería no tapa pasos y su climatización solo arropa el
	# movimiento agachado junto a las consolas (DISENO-SONIDO §5,
	# zona K): sin cobertura constante, como J; en K, si te oyen,
	# te oyeron a ti.
	"K": {"name": "LA TESORERÍA Y LA ESCLUSA", "rect": Rect2(28.5, -28.5, 23.5, 45.0), "cover": 0.0, "echo": 1.0, "splash": false},
	# L (Etapa 1): el anillo cierra la cáscara. Penumbra de
	# servicio: maquinaria pequeña y bombas viejas intermitentes
	# (DISENO-SONIDO §5, zona L) sin cobertura constante en el
	# diseño — como J y K, sin cifra inventada. Lo propio de L
	# no es tapar: es que la espina CONDUCE el sonido de punta a
	# punta (enmascara la posición, delata el tránsito), y eso
	# es propagación entre sectores, no cobertura.
	"L": {"name": "EL ANILLO DE MANTENIMIENTO", "rect": Rect2(-52.0, -28.5, 23.5, 45.0), "cover": 0.0, "echo": 1.0, "splash": false},
}

## Tono procedural por tipo: [frecuencia Hz, duración s, volumen 0..1].
const TONES := {
	"crouch": [0.0, 0.0, 0.0],
	"walk": [0.0, 0.0, 0.0],
	"run": [0.0, 0.0, 0.0],
	"hack": [1250.0, 0.07, 0.25],
	"emp": [880.0, 0.22, 0.5],
	"flipper": [1560.0, 0.12, 0.4],
	"puzzle_error": [165.0, 0.18, 0.5],
	"final_error": [140.0, 0.22, 0.55],
	"node_complete": [990.0, 0.16, 0.45],
	"door": [220.0, 0.3, 0.4],
	"vault": [330.0, 0.15, 0.35],
	"explosion": [72.0, 0.7, 0.9],
	"alarm": [520.0, 0.4, 0.5],
	"frankenstein_charge": [196.0, 0.5, 0.4],
	"frankenstein_discharge": [98.0, 0.6, 0.8],
	"peacemaker": [82.0, 0.5, 0.9],
	"ghost": [740.0, 0.09, 0.3],
	"pickup": [1180.0, 0.08, 0.3],
	"craft": [440.0, 0.25, 0.4],
	"floodgate": [130.0, 0.5, 0.6],
	"drain": [90.0, 0.7, 0.7],
	"paper_storm": [392.0, 0.6, 0.6],
	"decoy": [587.0, 0.3, 0.5],
	"vault_seal": [110.0, 0.8, 0.8],
	"barricade": [180.0, 0.4, 0.5],
	"hunter_active": [523.0, 0.5, 0.6],
	"hunter_flush": [196.0, 0.35, 0.55],
	"network_link": [1046.0, 0.12, 0.4],
	"network_denied": [196.0, 0.2, 0.45],
	"uplink_open": [1318.0, 0.3, 0.5],
	"false_signal": [784.0, 0.3, 0.5],
	"gate_redirect": [147.0, 0.5, 0.6],
	"airlock_lock": [98.0, 0.8, 0.8],
	"visor_stun": [220.0, 0.3, 0.5],
	"camera_alert": [660.0, 0.35, 0.55],
	"sensor_ping": [1560.0, 0.1, 0.45],
	"false_feed": [880.0, 0.25, 0.45],
	"camera_off": [330.0, 0.2, 0.4],
	"sector_cut": [110.0, 0.6, 0.7],
	"consumption_spike": [587.0, 0.3, 0.5],
	"settlement_seal": [98.0, 0.8, 0.9],
	"king_audit": [147.0, 0.5, 0.6],
	"guardian_shield": [392.0, 0.25, 0.45],
	"guardian_lure": [587.0, 0.3, 0.5],
	"guardian_down": [196.0, 0.4, 0.55],
	"trading_bell": [1046.0, 0.5, 0.6],
	"trading_alarm": [660.0, 0.45, 0.55],
	"peacemaker_pickup": [392.0, 0.12, 0.35],
	"dossier_feed": [523.0, 0.3, 0.5],
	"shredder": [147.0, 0.6, 0.55],
	"summon_call": [784.0, 0.35, 0.5],
	"panic_seal": [98.0, 0.8, 0.9],
	"freeze_wave": [196.0, 0.6, 0.6],
	"thaw_vent": [587.0, 0.3, 0.5],
	"freeze_denied": [220.0, 0.2, 0.45],
	"core_surge": [110.0, 0.7, 0.9],
	"core_stage": [330.0, 0.35, 0.5],
	"ledger_entry": [262.0, 0.25, 0.4],
	"false_entry": [523.0, 0.3, 0.5],
	"book_burn": [82.0, 0.8, 1.1],
	"archive_seal": [98.0, 0.8, 0.9],
	"lord_read": [196.0, 0.15, 0.35],
	"boiler_roar": [82.0, 0.8, 0.9],
	"heat_vent": [587.0, 0.3, 0.5],
	"overheat_vent": [65.0, 0.9, 1.0],
	"pow_denied": [220.0, 0.2, 0.45],
	"mirror_override": [392.0, 0.5, 0.8],
	"mirror_core": [784.0, 0.35, 0.6],
	"mirror_denied": [220.0, 0.2, 0.45],
	"decision_rewrite": [147.0, 0.6, 0.7],
	"channel_blind": [523.0, 0.3, 0.5],
	"technocrat_fall": [98.0, 0.8, 0.9],
	"signature_pen": [1318.0, 0.08, 0.25],
	"measure_sealed": [110.0, 0.7, 0.85],
	"president_fall": [82.0, 0.9, 1.0],
	"decision_denied": [220.0, 0.2, 0.45],
	"sentence_steps": [65.0, 0.4, 0.7],
}

const HISTORY_MAX := 64
## Intensidad efectiva mínima para que un oyente reaccione.
const HEAR_THRESHOLD := 0.3

var history: Array = []
var noises_by_type: Dictionary = {}
var total_noises := 0

var _players: Array[AudioStreamPlayer3D] = []


# --- Zonas (lógica pura, probada headless) -----------------------------------

static func zone_at(pos: Vector3) -> String:
	for zid in ZONES:
		var rect: Rect2 = ZONES[zid]["rect"]
		if rect.has_point(Vector2(pos.x, pos.z)):
			return zid
	return "G"


static func zone_name(zone_id: String) -> String:
	if ZONES.has(zone_id):
		return String(ZONES[zone_id]["name"])
	return "?"


static func zone_label(pos: Vector3) -> String:
	var zid := zone_at(pos)
	return "%s · %s" % [zid, zone_name(zid)]


## Dos zonas son vecinas si sus rectángulos se tocan o casi (≤1 m).
static func zones_adjacent(a: String, b: String) -> bool:
	if a == b:
		return true
	if not ZONES.has(a) or not ZONES.has(b):
		return false
	var ra: Rect2 = ZONES[a]["rect"]
	var rb: Rect2 = ZONES[b]["rect"]
	var dx := maxf(maxf(rb.position.x - ra.end.x, ra.position.x - rb.end.x), 0.0)
	var dz := maxf(maxf(rb.position.y - ra.end.y, ra.position.y - rb.end.y), 0.0)
	return Vector2(dx, dz).length() <= 1.0


## Factor de propagación entre dos posiciones según sus zonas:
## misma zona 1.0, vecinas 0.65, lejanas 0.35 (paredes, GDD §3F).
static func propagation_factor(from_pos: Vector3, to_pos: Vector3) -> float:
	var za := zone_at(from_pos)
	var zb := zone_at(to_pos)
	if za == zb:
		return 1.0
	return 0.65 if zones_adjacent(za, zb) else 0.35


## Intensidad base de un tipo en una posición de origen: aplica el
## chapoteo de la zona A y la cobertura de maquinaria (solo sonidos
## suaves) y devuelve [intensidad, radio] con el eco de la zona.
static func source_profile(noise_type: String, from_pos: Vector3) -> Array:
	var p: Dictionary = PROFILES.get(noise_type, PROFILES["walk"])
	var intensity := float(p["intensity"])
	var radius := float(p["radius"])
	var zid := zone_at(from_pos)
	var z: Dictionary = ZONES[zid]
	if bool(z["splash"]) and (noise_type == "walk" or noise_type == "run"):
		intensity = minf(intensity + 0.15, 1.0)
	if noise_type in MASKABLE:
		intensity *= 1.0 - float(z["cover"])
	radius *= float(z["echo"])
	return [intensity, radius]


## Intensidad con la que un oyente en `to_pos` percibe un ruido de
## `noise_type` emitido en `from_pos`: 0 si está fuera del radio; si no,
## intensidad de origen × propagación por zonas × caída con la distancia.
static func effective_intensity(noise_type: String, from_pos: Vector3, to_pos: Vector3) -> float:
	var sp := source_profile(noise_type, from_pos)
	var intensity := float(sp[0])
	var radius := float(sp[1])
	var dist := from_pos.distance_to(to_pos)
	if dist > radius:
		return 0.0
	var falloff := 1.0 - 0.4 * (dist / radius)
	return intensity * propagation_factor(from_pos, to_pos) * falloff


# --- Emisión de eventos --------------------------------------------------------

## Emite un evento de ruido completo: lo registra, lo reproduce y lo
## entrega a los oyentes (Banco Central y drones) con la intensidad
## efectiva que a cada uno le llega. Devuelve el evento.
func emit_noise(noise_type: String, from_pos: Vector3) -> Dictionary:
	var p: Dictionary = PROFILES.get(noise_type, PROFILES["walk"])
	var sp := source_profile(noise_type, from_pos)
	var event := {
		"type": noise_type,
		"position": from_pos,
		"zone": zone_at(from_pos),
		"intensity": float(sp[0]),
		"radius": float(sp[1]),
		"duration": float(p["duration"]),
		"msec": Time.get_ticks_msec(),
		"heard_by": [],
	}
	total_noises += 1
	noises_by_type[noise_type] = int(noises_by_type.get(noise_type, 0)) + 1
	history.append(event)
	if history.size() > HISTORY_MAX:
		history.pop_front()
	_deliver(event)
	_play_tone(noise_type, from_pos)
	noise_emitted.emit(event)
	return event


## Puente de pasos del jugador: traduce su nivel de ruido continuo
## (player.current_noise_level) al tipo discreto que corresponde.
## Devuelve "" si está en silencio (sin evento).
func emit_player_noise(noise_level: float, from_pos: Vector3, crouching: bool) -> String:
	if noise_level <= 0.05:
		return ""
	var noise_type := "walk"
	if crouching:
		noise_type = "crouch"
	elif noise_level >= 0.6:
		noise_type = "run"
	emit_noise(noise_type, from_pos)
	return noise_type


func _deliver(event: Dictionary) -> void:
	var from_pos: Vector3 = event["position"]
	var noise_type := String(event["type"])
	var heard: Array = event["heard_by"]
	var bank := get_tree().get_first_node_in_group("central_bank") as Node3D
	if bank:
		var eff := effective_intensity(noise_type, from_pos, bank.global_position)
		if eff >= HEAR_THRESHOLD:
			heard.append(String(bank.name))
			if bank.has_method("receive_sound_event"):
				bank.receive_sound_event(from_pos, eff, noise_type)
			elif bank.has_method("receive_sound"):
				bank.receive_sound(from_pos, eff)
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		if not (d is Node3D) or not d.has_method("hear_sound"):
			continue
		var eff_d := effective_intensity(noise_type, from_pos, d.global_position)
		if eff_d >= 0.45:
			heard.append(String(d.name))
			d.hear_sound(from_pos, eff_d)
	event["heard_by"] = heard


func last_event() -> Dictionary:
	if history.is_empty():
		return {}
	return history[history.size() - 1]


# --- Audio procedural (sin assets) --------------------------------------------

func _play_tone(noise_type: String, at_pos: Vector3) -> void:
	var t: Array = TONES.get(noise_type, [0.0, 0.0, 0.0])
	var freq := float(t[0])
	var dur := float(t[1])
	var vol := float(t[2])
	if freq <= 0.0 or dur <= 0.0 or vol <= 0.0:
		return
	var player := _free_player()
	player.global_position = at_pos
	player.stream = _tone_stream(freq, dur, vol, noise_type == "explosion")
	player.play()


func _free_player() -> AudioStreamPlayer3D:
	for pl in _players:
		if not pl.playing:
			return pl
	var pl := AudioStreamPlayer3D.new()
	pl.max_distance = 45.0
	pl.unit_size = 2.0
	add_child(pl)
	_players.append(pl)
	return pl


## Genera una onda senoidal con caída exponencial (ruido grave con
## armónico para la explosión). 16 bits, 22050 Hz.
func _tone_stream(freq: float, dur: float, vol: float, heavy: bool) -> AudioStreamWAV:
	var rate := 22050
	var frames := int(rate * dur)
	var data := PackedByteArray()
	data.resize(frames * 2)
	for i in frames:
		var tt := float(i) / rate
		var env := exp(-3.0 * tt / dur)
		var s := sin(TAU * freq * tt)
		if heavy:
			s = s * 0.7 + sin(TAU * freq * 2.7 * tt) * 0.3
		var v := int(clampf(s * env * vol, -1.0, 1.0) * 32767.0)
		data.encode_s16(i * 2, v)
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = rate
	stream.data = data
	return stream
