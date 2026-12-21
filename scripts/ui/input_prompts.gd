class_name InputPrompts
extends RefCounted
## AVISOS SEGÚN EL DISPOSITIVO — Paso 2 del plan de cierre de
## brechas (la capa de retroalimentación), punto 2: los textos
## de ayuda en pantalla muestran los botones del dispositivo
## que el jugador está usando (orden de Sr. Stone, 2026-12-19:
## paridad total de los tres controles, también en los avisos;
## diseño en DISENO-HUD-Y-AVISOS-2026-12-19.md §3).
##
## Cómo funciona (diseño §3.2):
## - Memoria del último dispositivo: cualquier tecla, clic,
##   botón o gatillo fija la familia vigente (teclado /
##   PlayStation / Xbox). El movimiento de los sticks NO la
##   cambia (diseño §3.2, pieza 2: mover un stick sin contexto
##   no roba la familia; la excepción del stick derecho
##   sostenido 1 s queda sin implementar, anotada).
## - Una sola fuente de glifos: la etiqueta de cada acción se
##   DERIVA del InputMap real del proyecto (project.godot):
##   en teclado, la tecla física; en mando, el botón/eje con
##   el nombre de su familia. Si un binding cambia (como el
##   EMP a △/Y del 2026-12-20), el aviso cambia solo: aquí no
##   hay ninguna tabla de acciones copiada a mano. Solo viven
##   aquí los NOMBRES de botones por familia (el vocabulario
##   de cada mando), que es presentación, no binding.
## - El cambio en caliente nunca cambia la acción, solo su
##   glifo; nunca se mezclan familias en un mismo aviso.
##
## Alcance (cierre de la capa de avisos, Paso 2): TODOS los
## avisos en pantalla pasan por aquí — el prompt contextual
## del HUD de nivel (LevelHud.set_prompt es el embudo de
## los «[E] …» / «[R] …» de BaseLevel y de los
## _extra_prompts de cada bloque), los mensajes de
## ayuda/contexto (LevelHud.show_message) y la pista del
## menú de pausa («[ESC] REANUDAR»); el menú principal
## nuevo es interfaz de botones sin textos de teclas y
## solo alimenta la misma memoria de dispositivo. El
## token «[ENTER]» queda como vocabulario de menús
## (aceptar = ui_accept) aunque hoy ningún texto lo use.
## Con la familia en teclado el texto sale BYTE A BYTE
## idéntico al histórico, así que la huella dorada no se
## mueve por esta vía.

## Familias de dispositivo.
const KIND_KEYBOARD := "keyboard"
const KIND_PLAYSTATION := "playstation"
const KIND_XBOX := "xbox"

## Familia vigente (memoria del último dispositivo). Empieza
## en teclado: es el histórico del proyecto y el de la huella.
static var _current_kind: String = KIND_KEYBOARD

## Tokens históricos de teclado -> acción del InputMap. Es el
## ÚNICO conocimiento de «qué tecla nombra cada aviso» que
## vive aquí, y solo traduce el token ya escrito en los
## textos vigentes a su acción; el glifo sale del InputMap.
const _TOKEN_ACTIONS := {
	"[E]": "interact",
	"[R]": "flipper",
	"[F]": "emp",
	"[V]": "weapon_fire",
	"[Q]": "weapon_charge",
	"[ESC]": "pause",
}

## Tokens con glifo FIJO por familia: no nombran una acción
## del InputMap del proyecto, así que su glifo es vocabulario
## de presentación (como los nombres de botón de abajo).
## «[ENTER]» es el gesto de aceptar de los menús: en Godot es
## ui_accept, cuyo botón de mando es el 0 (✕ en PlayStation,
## A en Xbox) y cuya tecla es Enter; se nombra aquí una sola
## vez para que el pie del menú principal salga por familia.
const _FIXED_TOKENS := {
	"[ENTER]": {
		KIND_KEYBOARD: "ENTER",
		KIND_PLAYSTATION: "✕",
		KIND_XBOX: "A",
	},
}

## Nombres de tecla largos que en pantalla se leen cortos
## (la tabla de glifos del diseño §3.3 nombra «Esc», no
## «ESCAPE»). Presentación pura: no cambia ningún binding.
const _KEY_DISPLAY := {
	"ESCAPE": "ESC",
}

## Nombres de los botones del ratón para la familia teclado:
## una acción sin tecla pero con clic (p. ej. «weapon_aim»,
## clic derecho, decisión de Sr. Stone 2026-12-21) se nombra
## por su botón en vez de caer al nombre interno de la acción.
const _MOUSE_DISPLAY := {
	1: "Clic izquierdo",
	2: "Clic derecho",
	3: "Clic central",
}

## Nombres de botón por familia (vocabulario de presentación;
## índices = JoyButton de Godot). Solo se nombran los botones
## que el mapa de controles usa; el resto cae a «Botón N».
const _BUTTON_NAMES := {
	KIND_PLAYSTATION: {
		0: "✕", 1: "○", 2: "□", 3: "△",
		4: "Share", 5: "PS", 6: "Options",
		7: "L3", 8: "R3", 9: "L1", 10: "R1",
		11: "D-Pad ↑", 12: "D-Pad ↓", 13: "D-Pad ←", 14: "D-Pad →",
	},
	KIND_XBOX: {
		0: "A", 1: "B", 2: "X", 3: "Y",
		4: "View", 5: "Xbox", 6: "Menu",
		7: "LS", 8: "RS", 9: "LB", 10: "RB",
		11: "D-Pad ↑", 12: "D-Pad ↓", 13: "D-Pad ←", 14: "D-Pad →",
	},
}

## Nombres de gatillo por familia (ejes 4/5 de Godot).
const _TRIGGER_NAMES := {
	KIND_PLAYSTATION: {4: "L2", 5: "R2"},
	KIND_XBOX: {4: "LT", 5: "RT"},
}


## Familia de un mando por su nombre reportado por el sistema.
## Un nombre desconocido cae a Xbox: es el vocabulario genérico
## de PC (XInput) y el que Godot asume por defecto.
static func kind_for_joy_name(joy_name: String) -> String:
	var n := joy_name.to_lower()
	# Xbox primero: «Xbox Wireless Controller» también lleva
	# «wireless controller», que en solitario es como se
	# anuncia un DualShock en varias plataformas.
	if n.contains("xbox") or n.contains("microsoft") \
			or n.contains("xinput"):
		return KIND_XBOX
	if n.contains("dual") or n.contains("sony") \
			or n.contains("playstation") or n.contains("ps4") \
			or n.contains("ps5") or n.contains("wireless controller"):
		return KIND_PLAYSTATION
	return KIND_XBOX


## Familia del mando conectado `device` (-1 = cualquiera: se
## lee el primero conectado).
static func kind_for_device(device: int) -> String:
	if device >= 0:
		return kind_for_joy_name(Input.get_joy_name(device))
	for pad in Input.get_connected_joypads():
		return kind_for_joy_name(Input.get_joy_name(int(pad)))
	return KIND_XBOX


static func current_kind() -> String:
	return _current_kind


## Fija la familia a mano (pruebas y arranque).
static func set_kind(kind: String) -> void:
	_current_kind = kind


static func reset() -> void:
	_current_kind = KIND_KEYBOARD


## Registra un evento de entrada en la memoria de dispositivo
## (diseño §3.2 pieza 2): tecla, clic, botón o gatillo cambian
## la familia; el movimiento de sticks, no.
static func note_event(event: InputEvent) -> void:
	if event is InputEventKey or event is InputEventMouseButton:
		_current_kind = KIND_KEYBOARD
	elif event is InputEventJoypadButton:
		_current_kind = kind_for_device(
			(event as InputEventJoypadButton).device)
	elif event is InputEventJoypadMotion:
		var motion := event as InputEventJoypadMotion
		if (motion.axis == JOY_AXIS_TRIGGER_LEFT
				or motion.axis == JOY_AXIS_TRIGGER_RIGHT) \
				and absf(motion.axis_value) > 0.5:
			_current_kind = kind_for_device(motion.device)


## Etiqueta de teclado de una acción: su tecla física según el
## InputMap («E», «R», «F»…; nombres largos en mayúsculas).
## Sin tecla, cae al botón del ratón si la acción tiene uno
## («weapon_aim» = clic derecho); sin ninguno de los dos, al
## nombre interno de la acción, como hasta ahora.
static func keyboard_label(action: String) -> String:
	for ev in InputMap.action_get_events(action):
		if ev is InputEventKey:
			var key := (ev as InputEventKey).physical_keycode
			if key == 0:
				key = (ev as InputEventKey).keycode
			var text := OS.get_keycode_string(key)
			var shown := text.to_upper() if text.length() > 1 \
				else text
			return String(_KEY_DISPLAY.get(shown, shown))
	for ev in InputMap.action_get_events(action):
		if ev is InputEventMouseButton:
			var idx := (ev as InputEventMouseButton).button_index
			if _MOUSE_DISPLAY.has(idx):
				return String(_MOUSE_DISPLAY[idx])
	return action


## Glifo de una acción para la familia dada, derivado del
## InputMap: primer botón de mando de la acción con el nombre
## de la familia; si la acción es de gatillo (sin botón), el
## nombre del gatillo; si no hay evento de mando, la tecla.
static func label_for_action(action: String, kind: String) -> String:
	if kind == KIND_KEYBOARD:
		return keyboard_label(action)
	var names: Dictionary = _BUTTON_NAMES.get(kind, {})
	for ev in InputMap.action_get_events(action):
		if ev is InputEventJoypadButton:
			var idx := (ev as InputEventJoypadButton).button_index
			return String(names.get(idx, "Botón %d" % idx))
	var triggers: Dictionary = _TRIGGER_NAMES.get(kind, {})
	for ev in InputMap.action_get_events(action):
		if ev is InputEventJoypadMotion:
			var axis := (ev as InputEventJoypadMotion).axis
			if triggers.has(axis):
				return String(triggers[axis])
	return keyboard_label(action)


## Reescribe los tokens de teclado de un prompt a la familia
## vigente (o a la dada). En teclado devuelve el texto intacto.
static func rewrite_prompt(text: String, kind: String = "") -> String:
	var k := kind if kind != "" else _current_kind
	if k == KIND_KEYBOARD or text == "":
		return text
	var out := text
	for token in _FIXED_TOKENS:
		if out.contains(token):
			var per_kind: Dictionary = _FIXED_TOKENS[token]
			out = out.replace(token, "[%s]" % String(
				per_kind.get(k, per_kind[KIND_KEYBOARD])))
	for token in _TOKEN_ACTIONS:
		if out.contains(token):
			var label := label_for_action(
				String(_TOKEN_ACTIONS[token]), k)
			out = out.replace(token, "[%s]" % label)
	return out
