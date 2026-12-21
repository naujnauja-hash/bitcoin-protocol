extends Node
## PRUEBA DE AVISOS SEGÚN EL DISPOSITIVO — Paso 2 del plan de
## cierre de brechas, punto 2: los textos de ayuda muestran
## los botones del dispositivo en uso (diseño de avisos §3).
##
## Verifica:
##   1. la familia por nombre de mando (DualSense/Sony ->
##      PlayStation; Xbox/XInput y desconocido -> Xbox);
##   2. los glifos derivados del InputMap real: con los
##      bindings vigentes (decisiones de Sr. Stone del
##      2026-12-20) interactuar es □/X (botón 2), el EMP y el
##      Flipper son △/Y (botón 3), cargar es L2/LT y disparar
##      R2/RT; en teclado, las teclas históricas E/R/F/V/Q;
##   3. la reescritura de prompts: en teclado el texto sale
##      byte a byte idéntico (la huella dorada no se mueve);
##      en PlayStation/Xbox solo cambia el glifo, nunca el
##      texto, y no quedan tokens de teclado;
##   4. la memoria de dispositivo: tecla/clic -> teclado,
##      botón/gatillo -> la familia del mando, movimiento de
##      stick NO cambia la familia (diseño §3.2 pieza 2);
##   5. en el Bloque 001 real: el prompt del HUD sale con el
##      glifo de la familia vigente y vuelve a [E] en teclado;
##   6. los tokens de menús ([ESC] pausa, [ENTER] aceptar) y
##      la pista del menú de pausa siguen a la familia;
##   7. los mensajes de ayuda/contexto pasan por el mismo
##      embudo (LevelHud.show_message) y se reescriben;
##   8. la línea de estado ya no lleva formato de
##      depuración: la resistencia se lee en bloques de
##      terminal, sin porcentajes ni etiqueta «[LOOPING]»;
##   9. el aviso de disparo: sin prompt contextual y con
##      arma y munición, el 001 enseña [V]/[R2]/[RT] según
##      la familia, y la rueda del arsenal enseña el mismo
##      gesto al destacar un arma de fuego (y no al
##      destacar una herramienta).

var _assert: TestAssert


func _key_event() -> InputEventKey:
	var ev := InputEventKey.new()
	ev.physical_keycode = KEY_E
	ev.pressed = true
	return ev


func _joy_button_event(button: int) -> InputEventJoypadButton:
	var ev := InputEventJoypadButton.new()
	ev.button_index = button
	ev.pressed = true
	ev.device = -1
	return ev


func _joy_motion_event(axis: int, value: float) -> InputEventJoypadMotion:
	var ev := InputEventJoypadMotion.new()
	ev.axis = axis
	ev.axis_value = value
	ev.device = -1
	return ev


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	const PS := InputPrompts.KIND_PLAYSTATION
	const XB := InputPrompts.KIND_XBOX
	const KB := InputPrompts.KIND_KEYBOARD

	# --- 1. Familia por nombre de mando -------------------------
	_assert.check_eq(InputPrompts.kind_for_joy_name(
		"Sony DualSense Wireless Controller"), PS,
		"avisos: DualSense -> PlayStation")
	_assert.check_eq(InputPrompts.kind_for_joy_name(
		"DualShock 4"), PS, "avisos: DualShock -> PlayStation")
	_assert.check_eq(InputPrompts.kind_for_joy_name(
		"Xbox Wireless Controller"), XB, "avisos: Xbox -> Xbox")
	_assert.check_eq(InputPrompts.kind_for_joy_name(
		"XInput Gamepad"), XB, "avisos: XInput -> Xbox")
	_assert.check_eq(InputPrompts.kind_for_joy_name(
		"Mando generico"), XB,
		"avisos: nombre desconocido -> Xbox (genérico PC)")

	# --- 2. Glifos derivados del InputMap -----------------------
	_assert.check_eq(InputPrompts.label_for_action("interact", KB),
		"E", "avisos: interactuar en teclado = E")
	_assert.check_eq(InputPrompts.label_for_action("interact", PS),
		"□", "avisos: interactuar en PlayStation = □ (botón 2)")
	_assert.check_eq(InputPrompts.label_for_action("interact", XB),
		"X", "avisos: interactuar en Xbox = X (botón 2)")
	_assert.check_eq(InputPrompts.label_for_action("emp", PS),
		"△", "avisos: EMP en PlayStation = △ (botón 3)")
	_assert.check_eq(InputPrompts.label_for_action("emp", XB),
		"Y", "avisos: EMP en Xbox = Y (botón 3)")
	_assert.check_eq(InputPrompts.label_for_action("flipper", KB),
		"R", "avisos: Flipper en teclado = R")
	_assert.check_eq(InputPrompts.label_for_action("flipper", PS),
		"△", "avisos: Flipper en PlayStation = △ (botón 3)")
	_assert.check_eq(InputPrompts.label_for_action("weapon_charge", PS),
		"L2", "avisos: cargar en PlayStation = L2 (gatillo)")
	_assert.check_eq(InputPrompts.label_for_action("weapon_charge", XB),
		"LT", "avisos: cargar en Xbox = LT (gatillo)")
	_assert.check_eq(InputPrompts.label_for_action("weapon_fire", PS),
		"R2", "avisos: disparar en PlayStation = R2 (gatillo)")
	_assert.check_eq(InputPrompts.label_for_action("weapon_fire", XB),
		"RT", "avisos: disparar en Xbox = RT (gatillo)")
	_assert.check_eq(InputPrompts.label_for_action("weapon_fire", KB),
		"V", "avisos: disparar en teclado = V (sin cambio)")
	# Apuntar (decisión de Sr. Stone, 2026-12-21): el mismo
	# gatillo izquierdo que la carga, nombrado por familia; en
	# teclado la acción no tiene tecla — su glifo es el botón
	# del ratón (clic derecho), no el nombre interno.
	_assert.check_eq(InputPrompts.label_for_action("weapon_aim", PS),
		"L2", "avisos: apuntar en PlayStation = L2 (gatillo)")
	_assert.check_eq(InputPrompts.label_for_action("weapon_aim", XB),
		"LT", "avisos: apuntar en Xbox = LT (gatillo)")
	_assert.check_eq(InputPrompts.label_for_action("weapon_aim", KB),
		"Clic derecho", "avisos: apuntar en teclado = clic derecho (ratón)")
	_assert.check_eq(InputPrompts.label_for_action("jump", PS),
		"✕", "avisos: brincar en PlayStation = ✕ (botón 0)")
	_assert.check_eq(InputPrompts.label_for_action("jump", XB),
		"A", "avisos: brincar en Xbox = A (botón 0)")

	# --- 3. Reescritura de prompts ------------------------------
	var base := "[E] Hackear nodo NodeB"
	_assert.check_eq(InputPrompts.rewrite_prompt(base, KB), base,
		"avisos: en teclado el prompt sale idéntico")
	_assert.check_eq(InputPrompts.rewrite_prompt(base, PS),
		"[□] Hackear nodo NodeB",
		"avisos: el mismo prompt en PlayStation solo cambia el glifo")
	_assert.check_eq(InputPrompts.rewrite_prompt(base, XB),
		"[X] Hackear nodo NodeB",
		"avisos: el mismo prompt en Xbox solo cambia el glifo")
	_assert.check_eq(InputPrompts.rewrite_prompt(
		"[R] Flipper: dominar ScoutDrone", PS),
		"[△] Flipper: dominar ScoutDrone",
		"avisos: el prompt del Flipper se reescribe a △")
	_assert.check_eq(InputPrompts.rewrite_prompt(
		"[R] Flipper: dominar ScoutDrone", XB),
		"[Y] Flipper: dominar ScoutDrone",
		"avisos: el prompt del Flipper se reescribe a Y")
	_assert.check_eq(InputPrompts.rewrite_prompt(
		"Puerta bloqueada electrónicamente (8 s)", PS),
		"Puerta bloqueada electrónicamente (8 s)",
		"avisos: un texto sin token no se toca")
	_assert.check_eq(InputPrompts.rewrite_prompt("", PS), "",
		"avisos: el prompt vacío sigue vacío")

	# --- 4. Memoria de dispositivo ------------------------------
	InputPrompts.reset()
	_assert.check_eq(InputPrompts.current_kind(), KB,
		"avisos: la memoria arranca en teclado")
	InputPrompts.note_event(_joy_button_event(JOY_BUTTON_X))
	# Sin mando conectado, device -1 cae al genérico Xbox.
	_assert.check_eq(InputPrompts.current_kind(), XB,
		"avisos: un botón de mando fija la familia del mando")
	InputPrompts.note_event(_joy_motion_event(JOY_AXIS_LEFT_X, 0.9))
	_assert.check_eq(InputPrompts.current_kind(), XB,
		"avisos: mover el stick no roba la familia")
	InputPrompts.note_event(_key_event())
	_assert.check_eq(InputPrompts.current_kind(), KB,
		"avisos: una tecla devuelve la familia a teclado")
	InputPrompts.note_event(_joy_motion_event(
		JOY_AXIS_TRIGGER_RIGHT, 0.8))
	_assert.check_eq(InputPrompts.current_kind(), XB,
		"avisos: un gatillo sí fija la familia del mando")
	InputPrompts.reset()

	# --- 6. Tokens de menús y pista de pausa --------------------
	_assert.check_eq(InputPrompts.label_for_action("pause", KB),
		"ESC", "avisos: pausa en teclado = ESC")
	_assert.check_eq(InputPrompts.label_for_action("pause", PS),
		"Options", "avisos: pausa en PlayStation = Options")
	_assert.check_eq(InputPrompts.label_for_action("pause", XB),
		"Menu", "avisos: pausa en Xbox = Menu")
	_assert.check_eq(InputPrompts.rewrite_prompt(
		"[ESC] REANUDAR", KB), "[ESC] REANUDAR",
		"avisos: la pista de pausa sale idéntica en teclado")
	_assert.check_eq(InputPrompts.rewrite_prompt(
		"[ESC] REANUDAR", PS), "[Options] REANUDAR",
		"avisos: la pista de pausa en PlayStation")
	_assert.check_eq(InputPrompts.rewrite_prompt(
		"[ESC] REANUDAR", XB), "[Menu] REANUDAR",
		"avisos: la pista de pausa en Xbox")
	var footer := "[ENTER] SELECT          [ESC] BACK"
	_assert.check_eq(InputPrompts.rewrite_prompt(footer, KB),
		footer,
		"avisos: el vocabulario de menús sale idéntico en teclado")
	_assert.check_eq(InputPrompts.rewrite_prompt(footer, PS),
		"[✕] SELECT          [Options] BACK",
		"avisos: el vocabulario de menús en PlayStation")
	_assert.check_eq(InputPrompts.rewrite_prompt(footer, XB),
		"[A] SELECT          [Menu] BACK",
		"avisos: el vocabulario de menús en Xbox")
	# La pista del menú de pausa nace en la familia vigente y
	# se redibuja al cambiar.
	InputPrompts.set_kind(PS)
	var pm := PauseMenu.new()
	add_child(pm)
	_assert.check_eq(String(pm.get("_hint").get("text")),
		"[Options] REANUDAR",
		"avisos: la pista de pausa nace en la familia vigente")
	InputPrompts.reset()
	pm.call("_refresh_hint")
	_assert.check_eq(String(pm.get("_hint").get("text")),
		"[ESC] REANUDAR",
		"avisos: la pista de pausa se redibuja al cambiar")
	pm.queue_free()

	# --- 5. El 001 real: el HUD obedece a la familia ------------
	var packed := load("res://scenes/levels/level_01.tscn") \
		as PackedScene
	_assert.check(packed != null, "avisos: el Bloque 001 carga")
	if packed:
		var level := packed.instantiate()
		add_child(level)
		await get_tree().process_frame
		await get_tree().physics_frame
		var hud := level.get_node_or_null("HUD") as CanvasLayer
		_assert.check(hud != null, "avisos: el 001 tiene HUD")
		var prompt_label := hud.get_node_or_null("PromptLabel") \
			as Label if hud else null
		_assert.check(prompt_label != null,
			"avisos: el 001 tiene PromptLabel")
		if prompt_label:
			# El embudo del HUD reescribe según la familia.
			var hud_comp = level.get("_hud")
			InputPrompts.set_kind(PS)
			hud_comp.set_prompt("[E] Hackear nodo NodeB")
			_assert.check_eq(prompt_label.text,
				"[□] Hackear nodo NodeB",
				"avisos: el HUD del 001 muestra □ en PlayStation")
			InputPrompts.set_kind(XB)
			hud_comp.set_prompt("[R] Flipper: dominar dron")
			_assert.check_eq(prompt_label.text,
				"[Y] Flipper: dominar dron",
				"avisos: el HUD del 001 muestra Y en Xbox")
			InputPrompts.reset()
			hud_comp.set_prompt("[E] Hackear nodo NodeB")
			_assert.check_eq(prompt_label.text,
				"[E] Hackear nodo NodeB",
				"avisos: el HUD del 001 vuelve a [E] en teclado")

		# --- 7. Mensajes de ayuda por el embudo -------------
		var message_label := hud.get_node_or_null(
			"MessageLabel") as Label if hud else null
		_assert.check(message_label != null,
			"avisos: el 001 tiene MessageLabel")
		if message_label:
			var hud_comp2 = level.get("_hud")
			InputPrompts.set_kind(PS)
			hud_comp2.show_message(
				"Escondido. Pulsa [E] para salir.", 30.0)
			_assert.check_eq(message_label.text,
				"Escondido. Pulsa [□] para salir.",
				"avisos: el mensaje de ayuda sale con □ en PlayStation")
			InputPrompts.set_kind(XB)
			hud_comp2.show_message(
				"Mantén [Q] para cargarla.", 30.0)
			_assert.check_eq(message_label.text,
				"Mantén [LT] para cargarla.",
				"avisos: el mensaje de carga sale con LT en Xbox")
			InputPrompts.reset()
			hud_comp2.show_message(
				"Escondido. Pulsa [E] para salir.", 30.0)
			_assert.check_eq(message_label.text,
				"Escondido. Pulsa [E] para salir.",
				"avisos: el mensaje vuelve a [E] en teclado")

		# --- 8. Estados sin formato de depuración -----------
		var status_label := hud.get_node_or_null(
			"StatusLabel") as Label if hud else null
		_assert.check(status_label != null,
			"avisos: el 001 tiene StatusLabel")
		if status_label:
			level.call("_update_status")
			_assert.check(status_label.text.contains(
				"RESISTENCIA ▮▮▮▮▮"),
				"avisos: la resistencia se lee en bloques, no en porcentaje")
			_assert.check(not status_label.text.contains("%"),
				"avisos: la línea de estado no lleva porcentajes")
			_assert.check(not status_label.text.contains(
				"[LOOPING]"),
				"avisos: la línea de estado no lleva la etiqueta de estilo")

		# --- 9. Aviso de disparo según el dispositivo ------
		if prompt_label:
			InputPrompts.reset()
			level.call("_update_prompt")
			_assert.check_eq(prompt_label.text,
				"[V] Disparar: PEACEMAKER",
				"avisos: sin prompt contextual, el 001 enseña a disparar con V")
			InputPrompts.set_kind(PS)
			level.call("_update_prompt")
			_assert.check_eq(prompt_label.text,
				"[R2] Disparar: PEACEMAKER",
				"avisos: el aviso de disparo sale con R2 en PlayStation")
			InputPrompts.set_kind(XB)
			level.call("_update_prompt")
			_assert.check_eq(prompt_label.text,
				"[RT] Disparar: PEACEMAKER",
				"avisos: el aviso de disparo sale con RT en Xbox")
			InputPrompts.reset()
		level.queue_free()
		await get_tree().process_frame

	# --- 10. La rueda enseña el disparo de la pieza --------
	var wheel := ArsenalWheel.new()
	add_child(wheel)
	var snap: Array = [
		{"piece": "peacemaker", "owned": true, "selected": true,
			"ammo": 2, "reserve": 0, "charges": -1, "state": ""},
		{"piece": "emp", "owned": true, "selected": false,
			"ammo": -1, "reserve": -1, "charges": 2, "state": ""},
	]
	InputPrompts.reset()
	wheel.open_wheel(snap)
	_assert.check_eq(String(wheel.get("_hint_label").get("text")),
		"[V] Disparar",
		"avisos: la rueda enseña [V] con la PEACEMAKER destacada")
	InputPrompts.set_kind(PS)
	wheel.call("_refresh")
	_assert.check_eq(String(wheel.get("_hint_label").get("text")),
		"[R2] Disparar",
		"avisos: la rueda enseña [R2] en PlayStation")
	wheel.highlight_from_vector(Vector2(-0.588, 0.809))
	_assert.check_eq(String(wheel.get("_hint_label").get("text")),
		"",
		"avisos: la rueda no enseña disparo con el EMP destacado")
	wheel.close_wheel(false)
	InputPrompts.reset()
	wheel.queue_free()

	InputPrompts.reset()
	_assert.finish()
