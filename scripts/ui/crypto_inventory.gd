class_name CryptoInventory
extends Node
## Inventario criptográfico del Bloque 001 — presentación EN LA
## INTERFAZ del sistema de pistas HÍBRIDO (decisión de Sr. Stone,
## 2026-12-20 11:16 AST: DECISION-SISTEMA-PISTAS-HIBRIDO-2026-12-20.md).
##
## El mundo proporciona las pistas (cada terminal muestra la suya
## al completarse) y este panel las ORGANIZA: una línea por pista
## recogida, en el orden canónico de la cadena, con su texto del
## mundo (world_text) y su pieza ya interpretada (piece) — la de
## señal se lee «B4» en el mundo y aquí consta como «4B», con la
## regla anotada. Con las cinco, el panel deriva y muestra la
## contraseña maestra; a medias NO la muestra (la Esclusa no se
## descifra a medias: DecryptionSystem.master_code() devuelve "").
##
## Componente propio del 001 (no toca LevelHud ni las escenas):
## crea su etiqueta en el CanvasLayer «HUD» en tiempo de ejecución,
## el mismo criterio que LevelHud usa para la señal de proximidad
## — la huella dorada solo lee las etiquetas originales del HUD,
## así que este panel no la altera. Vive separado de la rueda del
## arsenal (que es del ArsenalSystem y de las armas): esto es el
## registro de pistas, no el inventario de equipo.

var _label: Label
var _system: DecryptionSystem


func setup(hud: CanvasLayer, system: DecryptionSystem) -> void:
	_system = system
	_label = Label.new()
	_label.name = "CryptoInventoryLabel"
	_label.position = Vector2(16, 118)
	_label.add_theme_font_size_override("font_size", 14)
	_label.add_theme_color_override("font_color", Color(0.75, 0.9, 0.8))
	hud.add_child(_label)
	refresh()


## Reconstruye el texto desde el estado del sistema: cabecera con
## el conteo, una línea por pista en orden canónico y, solo con
## las cinco, la contraseña maestra derivada.
func refresh() -> void:
	if _label == null or _system == null:
		return
	var entries := _system.inventory_entries()
	var lines: Array[String] = []
	lines.append("INVENTARIO CRIPTOGRÁFICO — PISTAS %d/%d" % [
		entries.size(), DecryptionSystem.terminal_count()])
	for e in entries:
		lines.append(_entry_line(e))
	var code := _system.master_code()
	if code != "":
		lines.append("CONTRASEÑA MAESTRA: %s" % code)
	_label.text = "\n".join(lines)


func _entry_line(e: Dictionary) -> String:
	var zone := String(e["zone"])
	var kind := String(e["kind"])
	match String(e["clue_kind"]):
		DecryptionSystem.CLUE_ORDER:
			return "%s · %s — ORDEN de la cadena + pieza %s" % [
				zone, kind, String(e["piece"])]
		DecryptionSystem.CLUE_TRANSFORM:
			return "%s · %s — en el mundo: %s → pieza %s (señal invertida)" % [
				zone, kind, String(e["world_text"]), String(e["piece"])]
		_:
			return "%s · %s — pieza %s" % [zone, kind, String(e["piece"])]
