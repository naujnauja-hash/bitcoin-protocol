class_name Telemetry
extends RefCounted
## TELEMETRÍA DEL BLOQUE — Etapa 2 · Sesión 1 (T2 de la guía,
## REESCRITA desde la especificación escrita de INTEGRACION-JARVIS.md
## por la DECISION-CODIGO-GUIA-2026-12-19: código propio; el ZIP de
## la guía no se abre ni se ejecuta).
##
## El registro de eventos de la partida: qué pasó, cuándo (segundos
## desde el inicio del nivel) y dónde importa. Es la memoria que
## alimenta dos cosas:
## - Al THREAT DIRECTOR: el Director ya aprende por sus register_*
##   (escondites, ventanas, puertas); la telemetría le da el CONTEXTO
##   completo de la partida — persecuciones, capturas, ritmo — por
##   las consultas count()/chase_stats() cuando ajuste (T5 de la
##   guía: el informe manda en el ajuste de la persecución).
## - A la EVALUACIÓN con Sr. Stone: el informe (report()) dice la
##   primera persecución, cuántas hubo y cuánto duraron, capturas,
##   nodos, y ALERTAS DE RITMO con los umbrales del plan adoptado
##   (persecución sana: media entre 8 y 45 s; atrapado ≤3 por
##   bloque; primera persecución que no tarde eternamente).
##
## Eventos que registra el nivel (BaseLevel): level_start, vault,
## door, hide_enter, node_done, node_fail, level_done. Del Banco,
## vía attach_bank(): chase_start, chase_end (con duración),
## spotted (primera vez y cada persecución), caught. Todo lo demás
## que el juego quiera contar entra por record() sin tocar este
## archivo.

## Umbrales de ritmo (PLAN-BLOQUE-1-HOY §5, adoptado): la
## persecución sana dura de media entre 8 y 45 s; ser atrapado más
## de 3 veces en un bloque huele a injusticia o a falta de
## herramientas; si en 180 s no hubo ni una persecución, el bloque
## puede estar vacío de tensión.
const CHASE_HEALTHY_MIN := 8.0
const CHASE_HEALTHY_MAX := 45.0
const CAPTURE_ALERT := 3
const FIRST_CHASE_ALERT_SEC := 180.0

const SAVE_PATH := "user://telemetry_last.json"

static var _events: Array = []
static var _t0_msec: int = 0
static var _bank: Node = null
static var _chase_start_sec: float = -1.0
static var _first_chase_sec: float = -1.0
static var _chase_durations: Array = []
static var _captures: int = 0


static func reset() -> void:
	_events.clear()
	_chase_durations.clear()
	_chase_start_sec = -1.0
	_first_chase_sec = -1.0
	_captures = 0
	_t0_msec = Time.get_ticks_msec()
	if _bank != null and is_instance_valid(_bank):
		if _bank.has_signal("state_changed") and _bank.state_changed.is_connected(_on_bank_state_changed):
			_bank.state_changed.disconnect(_on_bank_state_changed)
		if _bank.has_signal("player_caught") and _bank.player_caught.is_connected(_on_bank_caught):
			_bank.player_caught.disconnect(_on_bank_caught)
	_bank = null


static func _now() -> float:
	if _t0_msec <= 0:
		_t0_msec = Time.get_ticks_msec()
	return float(Time.get_ticks_msec() - _t0_msec) / 1000.0


static func record(event_type: String, data: Dictionary = {}) -> void:
	var ev := {"t": _now(), "type": event_type}
	for k in data:
		ev[k] = data[k]
	_events.append(ev)


static func events() -> Array:
	return _events.duplicate()


static func count(event_type: String) -> int:
	var n := 0
	for ev in _events:
		if String(ev.get("type", "")) == event_type:
			n += 1
	return n


## Engancha el Banco: sus cambios de estado se convierten en
## chase_start / chase_end con duración, y su captura en caught.
## El enum del Banco: PATROL 0, INVESTIGATE 1, SEARCH 2, CHASE 3,
## CONTAINMENT 4 (scripts/ai/central_bank.gd).
static func attach_bank(bank: Node) -> void:
	if bank == null:
		return
	if _bank != null and is_instance_valid(_bank) and _bank != bank:
		reset()
	_bank = bank
	if bank.has_signal("state_changed") and not bank.state_changed.is_connected(_on_bank_state_changed):
		bank.state_changed.connect(_on_bank_state_changed)
	if bank.has_signal("player_caught") and not bank.player_caught.is_connected(_on_bank_caught):
		bank.player_caught.connect(_on_bank_caught)


static func _on_bank_state_changed(new_state: int) -> void:
	if new_state == 3:  # CHASE
		_chase_start_sec = _now()
		if _first_chase_sec < 0.0:
			_first_chase_sec = _chase_start_sec
		record("chase_start")
	elif _chase_start_sec >= 0.0:
		var dur := _now() - _chase_start_sec
		_chase_durations.append(dur)
		record("chase_end", {"duration": dur})
		_chase_start_sec = -1.0


static func _on_bank_caught() -> void:
	_captures += 1
	record("caught")


static func chase_stats() -> Dictionary:
	var total := 0.0
	for d in _chase_durations:
		total += float(d)
	var avg := 0.0
	if not _chase_durations.is_empty():
		avg = total / float(_chase_durations.size())
	return {
		"count": _chase_durations.size(),
		"total": total,
		"avg": avg,
		"first_at": _first_chase_sec,
		"captures": _captures,
		"duration": _now(),
	}


static func alerts() -> Array:
	var out: Array = []
	var st := chase_stats()
	if float(st["duration"]) >= FIRST_CHASE_ALERT_SEC and int(st["count"]) == 0 and _chase_start_sec < 0.0:
		out.append("Sin persecución en %.0f s: el bloque puede sentirse vacío de tensión." % float(st["duration"]))
	if int(st["count"]) >= 2:
		if float(st["avg"]) > CHASE_HEALTHY_MAX:
			out.append("Persecución media de %.1f s (> %.0f): demasiado larga; el jugador no encuentra cómo romperla." % [float(st["avg"]), CHASE_HEALTHY_MAX])
		elif float(st["avg"]) < CHASE_HEALTHY_MIN:
			out.append("Persecución media de %.1f s (< %.0f): demasiado corta; el Banco no presiona." % [float(st["avg"]), CHASE_HEALTHY_MIN])
	if _captures > CAPTURE_ALERT:
		out.append("Atrapado %d veces (> %d): revisar justicia y herramientas de huida." % [_captures, CAPTURE_ALERT])
	return out


static func report() -> String:
	var st := chase_stats()
	var lines: Array = []
	lines.append("— TELEMETRÍA DEL BLOQUE —")
	lines.append("Duración de la partida: %.1f s" % float(st["duration"]))
	if float(st["first_at"]) >= 0.0:
		lines.append("Primera persecución: a los %.1f s" % float(st["first_at"]))
	else:
		lines.append("Primera persecución: ninguna")
	lines.append("Persecuciones: %d (total %.1f s, media %.1f s)" % [int(st["count"]), float(st["total"]), float(st["avg"])])
	lines.append("Capturas: %d" % int(st["captures"]))
	lines.append("Nodos completados: %d · fallados: %d" % [count("node_done"), count("node_fail")])
	lines.append("Escondites usados: %d · puertas: %d · ventanas: %d" % [count("hide_enter"), count("door"), count("vault")])
	var al := alerts()
	if al.is_empty():
		lines.append("Alertas de ritmo: ninguna")
	else:
		lines.append("Alertas de ritmo:")
		for a in al:
			lines.append("  - " + String(a))
	return "\n".join(lines)


static func save() -> String:
	var payload := {
		"summary": chase_stats(),
		"alerts": alerts(),
		"events": _events,
	}
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f == null:
		return ""
	f.store_string(JSON.stringify(payload, "\t"))
	f.close()
	return SAVE_PATH
