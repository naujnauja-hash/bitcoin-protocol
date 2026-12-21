extends Node
## PRUEBA DE PARIDAD DE LOS TRES CONTROLES — Etapa 3 (EL JUGADOR)
## del Bloque 001, cierre de la etapa: ninguna acción del juego
## existe en un esquema que falte en otro (orden de Sr. Stone,
## 2026-12-19: teclado y ratón, PlayStation y Xbox con paridad
## total; MAPA-CONTROLES-PS5-XBOX.md y DISENO-RUEDA-ARSENAL).
##
## Verifica contra el InputMap real del proyecto (project.godot):
##   1. cada acción jugable tiene evento de teclado Y de mando
##      (botón o eje), salvo look_* (solo mando: el ratón es la
##      cámara de teclado) y el ratón mismo;
##   2. los botones concretos del mando: interactuar □/X (2),
##      agacharse ○/B (1), EMP △/Y (3), Flipper △/Y (3), correr
##      L3 (7), pausa Options/Menu (6);
##   3. la rueda del arsenal: «inventory» responde a Tab, al
##      panel/View (4) Y a L1/LB (9) — el gesto del diseño de la
##      rueda (mantener L1/LB abre; soltar confirma);
##   4. los gatillos analógicos: cargar LA HALVIN-GUN con el
##      eje 4 (L2/LT) y disparar GHOST/PEACEMAKER con el eje 5
##      (R2/RT);
##   5. los sticks: movimiento en los ejes 0/1 y cámara en 2/3;
##   6. un evento sintético de L1 pulsado y soltado se reconoce
##      como «inventory» pulsada y soltada (el ciclo exacto que
##      BaseLevel usa para abrir y confirmar la rueda).
##   7. el brinco del jugador (decisión de Sr. Stone, 2026-12-20):
##      «jump» con Espacio en teclado y el botón estándar de
##      brinco de cada mando, ✕/A (botón 0); un evento sintético
##      de Espacio y otro de botón 0 se reconocen como «jump»
##      pulsada;
##   8. la separación brinco/interactuar (decisión de Sr. Stone,
##      2026-12-20): «interact» deja el botón 0 y pasa al botón 2
##      (□ en PlayStation, X en Xbox) — el teclado no cambia (E);
##      un evento sintético de botón 2 se reconoce como
##      «interact» pulsada y uno de botón 0 ya NO se reconoce
##      como «interact»;
##   9. el EMP a su botón propio (decisión de Sr. Stone,
##      2026-12-20): tras la separación del punto 8, «emp» quedó
##      compartiendo el botón 2 (□/X) con «interact»; Sr. Stone
##      ordenó moverlo al botón 3 (△ en PlayStation, Y en
##      Xbox) — el teclado no cambia (F). Un evento sintético
##      de botón 3 se reconoce como «emp» pulsada y uno de
##      botón 2 ya NO se reconoce como «emp». Ojo: el botón 3
##      ya era el de «flipper» (△/Y), así que «emp» y
##      «flipper» quedan compartiendo △/Y — registrado en
##      MAPA-CONTROLES-PS5-XBOX.md, pendiente de decisión.
##  10. apuntar con L2 y disparar con R2 (decisión de
##      Sr. Stone, 2026-12-21): la acción nueva «weapon_aim»
##      vive en el eje 4 (L2/LT) y en el clic derecho; el eje 4
##      se comparte con «weapon_charge» (la mano decide, como
##      △/Y con EMP/Flipper); «weapon_fire» gana el clic
##      izquierdo sin perder la V ni el eje 5 (R2/RT), y el
##      eje 5 no es «weapon_aim».
##  11. el agacharse ALTERNADO (dictado de Sr. Stone,
##      2026-12-21): Ctrl en teclado y ○/B (botón 1) en los
##      mandos alimentan la misma acción «crouch», y el
##      controlador la trata como alternar, no como mantener:
##      pulsar agacha, soltar no levanta, pulsar otra vez
##      levanta (REGLAS-TRAVESIA-Y-AGACHARSE-2026-12-21 §3).

var _assert: TestAssert


func _has_key(action: String) -> bool:
	for ev in InputMap.action_get_events(action):
		if ev is InputEventKey:
			return true
	return false


func _has_joy_button(action: String, button: int) -> bool:
	for ev in InputMap.action_get_events(action):
		if ev is InputEventJoypadButton and (ev as InputEventJoypadButton).button_index == button:
			return true
	return false


func _has_joy_axis(action: String, axis: int) -> bool:
	for ev in InputMap.action_get_events(action):
		if ev is InputEventJoypadMotion and (ev as InputEventJoypadMotion).axis == axis:
			return true
	return false


func _has_joy(action: String) -> bool:
	for ev in InputMap.action_get_events(action):
		if ev is InputEventJoypadButton or ev is InputEventJoypadMotion:
			return true
	return false


func _has_mouse_button(action: String, button: int) -> bool:
	for ev in InputMap.action_get_events(action):
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).button_index == button:
			return true
	return false


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Paridad general: teclado + mando en cada acción -------
	var dual := [
		"move_left", "move_right", "move_forward", "move_back",
		"run", "crouch", "jump", "interact", "emp", "flipper",
		"weapon_charge", "weapon_fire", "inventory", "pause",
	]
	for action in dual:
		_assert.check(InputMap.has_action(action), "controles: existe la acción %s" % action)
		_assert.check(_has_key(action), "controles: %s tiene teclado" % action)
		_assert.check(_has_joy(action), "controles: %s tiene mando" % action)

	# --- 2. Botones concretos del mando ---------------------------
	_assert.check(_has_joy_button("interact", JOY_BUTTON_X), "controles: interactuar = botón 2 (□/X, separado del brinco por decisión de Sr. Stone 2026-12-20)")
	_assert.check(_has_joy_button("jump", JOY_BUTTON_A), "controles: brincar = botón 0 (✕/A, el estándar de brinco)")
	_assert.check(_has_joy_button("crouch", JOY_BUTTON_B), "controles: agacharse = botón 1 (○/B)")
	_assert.check(_has_joy_button("emp", JOY_BUTTON_Y), "controles: EMP = botón 3 (△/Y, botón propio por decisión de Sr. Stone 2026-12-20)")
	_assert.check(_has_joy_button("flipper", JOY_BUTTON_Y), "controles: Flipper = botón 3 (△/Y)")
	_assert.check(_has_joy_button("run", JOY_BUTTON_LEFT_STICK), "controles: correr = botón 7 (L3)")
	_assert.check(_has_joy_button("pause", JOY_BUTTON_START), "controles: pausa = botón 6 (Options/Menu)")

	# --- 3. La rueda: Tab + panel/View + L1/LB ----------------------
	_assert.check(_has_joy_button("inventory", JOY_BUTTON_BACK), "controles: rueda/inventario = botón 4 (panel/View)")
	_assert.check(_has_joy_button("inventory", JOY_BUTTON_LEFT_SHOULDER), "controles: rueda = botón 9 (L1/LB, gesto del diseño de la rueda)")

	# --- 4. Gatillos analógicos ------------------------------------
	_assert.check(_has_joy_axis("weapon_charge", JOY_AXIS_TRIGGER_LEFT), "controles: cargar Halvin = eje 4 (L2/LT)")
	_assert.check(_has_joy_axis("weapon_fire", JOY_AXIS_TRIGGER_RIGHT), "controles: disparar = eje 5 (R2/RT)")

	# --- 5. Sticks ---------------------------------------------------
	_assert.check(_has_joy_axis("move_left", JOY_AXIS_LEFT_X) and _has_joy_axis("move_forward", JOY_AXIS_LEFT_Y), "controles: movimiento = stick izquierdo (ejes 0/1)")
	_assert.check(_has_joy_axis("look_left", JOY_AXIS_RIGHT_X) and _has_joy_axis("look_up", JOY_AXIS_RIGHT_Y), "controles: cámara = stick derecho (ejes 2/3)")

	# --- 6. Ciclo sintético L1: pulsar abre, soltar confirma --------
	var press := InputEventJoypadButton.new()
	press.button_index = JOY_BUTTON_LEFT_SHOULDER
	press.pressed = true
	_assert.check(press.is_action_pressed("inventory"), "controles: pulsar L1 se reconoce como «inventory» pulsada (abre la rueda)")
	var release := InputEventJoypadButton.new()
	release.button_index = JOY_BUTTON_LEFT_SHOULDER
	release.pressed = false
	_assert.check(release.is_action_released("inventory"), "controles: soltar L1 se reconoce como «inventory» soltada (confirma la rueda)")

	# --- 7. Brinco: Espacio y botón 0 reconocidos como «jump» -----
	var space := InputEventKey.new()
	space.physical_keycode = KEY_SPACE
	space.pressed = true
	_assert.check(space.is_action_pressed("jump"), "controles: Espacio se reconoce como «jump» pulsada")
	var cross := InputEventJoypadButton.new()
	cross.button_index = JOY_BUTTON_A
	cross.pressed = true
	_assert.check(cross.is_action_pressed("jump"), "controles: botón 0 (✕/A) se reconoce como «jump» pulsada")

	# --- 8. Separación: botón 2 = «interact», botón 0 ya no ------
	var square := InputEventJoypadButton.new()
	square.button_index = JOY_BUTTON_X
	square.pressed = true
	_assert.check(square.is_action_pressed("interact"), "controles: botón 2 (□/X) se reconoce como «interact» pulsada")
	_assert.check(not cross.is_action_pressed("interact"), "controles: botón 0 (✕/A) ya NO se reconoce como «interact» (es solo del brinco)")

	# --- 9. EMP en su botón: botón 3 = «emp», botón 2 ya no -------
	var triangle := InputEventJoypadButton.new()
	triangle.button_index = JOY_BUTTON_Y
	triangle.pressed = true
	_assert.check(triangle.is_action_pressed("emp"), "controles: botón 3 (△/Y) se reconoce como «emp» pulsada")
	_assert.check(not square.is_action_pressed("emp"), "controles: botón 2 (□/X) ya NO se reconoce como «emp» (es solo de interactuar)")

	# --- 10. Apuntar L2 / disparar R2 (decisión de Sr. Stone,
	# 2026-12-21; DECISION-APUNTAR-L2-DISPARAR-R2-2026-12-21.md):
	# la acción nueva «weapon_aim» (mantener) vive en el eje 4
	# (L2/LT) y en el clic derecho del ratón — sin tecla, porque
	# en teclado el verbo es del ratón, como la cámara. El eje 4
	# se COMPARTE con «weapon_charge» (cargar LA HALVIN-GUN):
	# la REGLA DE LA MANO decide en el nivel (pistola en mano =
	# apuntar; otra pieza = cargar), el mismo patrón que EMP y
	# Flipper en △/Y. Disparar gana el clic izquierdo como
	# alternativa sin perder la V ni el eje 5.
	_assert.check(InputMap.has_action("weapon_aim"), "controles: existe la acción weapon_aim (apuntar)")
	_assert.check(_has_joy_axis("weapon_aim", JOY_AXIS_TRIGGER_LEFT), "controles: apuntar = eje 4 (L2/LT)")
	_assert.check(_has_mouse_button("weapon_aim", MOUSE_BUTTON_RIGHT), "controles: apuntar = clic derecho del ratón")
	_assert.check(_has_mouse_button("weapon_fire", MOUSE_BUTTON_LEFT), "controles: disparar = clic izquierdo del ratón (alternativa nueva)")
	_assert.check(_has_key("weapon_fire"), "controles: disparar conserva su tecla (V)")
	var l2 := InputEventJoypadMotion.new()
	l2.axis = JOY_AXIS_TRIGGER_LEFT
	l2.axis_value = 1.0
	_assert.check(l2.is_action_pressed("weapon_aim"), "controles: apretar L2/LT se reconoce como «weapon_aim» pulsada")
	_assert.check(l2.is_action_pressed("weapon_charge"), "controles: el mismo L2/LT sigue siendo «weapon_charge» (compartido: la mano decide)")
	var r2 := InputEventJoypadMotion.new()
	r2.axis = JOY_AXIS_TRIGGER_RIGHT
	r2.axis_value = 1.0
	_assert.check(r2.is_action_pressed("weapon_fire"), "controles: apretar R2/RT se reconoce como «weapon_fire» pulsada")
	_assert.check(not r2.is_action_pressed("weapon_aim"), "controles: R2/RT NO se reconoce como «weapon_aim» (apuntar es solo L2/LT)")
	var rclick := InputEventMouseButton.new()
	rclick.button_index = MOUSE_BUTTON_RIGHT
	rclick.pressed = true
	_assert.check(rclick.is_action_pressed("weapon_aim"), "controles: clic derecho se reconoce como «weapon_aim» pulsada")
	var lclick := InputEventMouseButton.new()
	lclick.button_index = MOUSE_BUTTON_LEFT
	lclick.pressed = true
	_assert.check(lclick.is_action_pressed("weapon_fire"), "controles: clic izquierdo se reconoce como «weapon_fire» pulsada")
	var vkey := InputEventKey.new()
	vkey.physical_keycode = KEY_V
	vkey.pressed = true
	_assert.check(vkey.is_action_pressed("weapon_fire"), "controles: la V sigue reconociéndose como «weapon_fire» pulsada")

	# --- 11. Agacharse ALTERNADO (dictado de Sr. Stone, --------
	# 2026-12-21): el botón de agacharse deja de ser «mantener»
	# y pasa a alternar — una pulsación agacha y el jugador se
	# queda agachado al soltar; la siguiente pulsación levanta.
	# La tecla y el botón no cambian (Ctrl / ○/B, botón 1): lo
	# que cambia es el gesto, y es el mismo en los tres esquemas
	# porque los tres alimentan la única acción «crouch».
	_assert.check(_has_keycode("crouch", KEY_CTRL), "controles: agacharse = Ctrl en teclado")
	await _test_crouch_toggle()

	_assert.finish()


func _has_keycode(action: String, keycode: int) -> bool:
	for ev in InputMap.action_get_events(action):
		if ev is InputEventKey and (ev as InputEventKey).physical_keycode == keycode:
			return true
	return false


## El alternado, contra el controlador real sobre un suelo:
## pulsar → agachado; soltar → SIGUE agachado; pulsar otra
## vez → levantado; soltar → sigue levantado.
func _test_crouch_toggle() -> void:
	var floor_body := StaticBody3D.new()
	var floor_shape := CollisionShape3D.new()
	var floor_box := BoxShape3D.new()
	floor_box.size = Vector3(40.0, 1.0, 40.0)
	floor_shape.shape = floor_box
	floor_body.position = Vector3(0.0, -0.5, 0.0)
	floor_body.add_child(floor_shape)
	add_child(floor_body)
	var player := (load("res://scenes/player/player.tscn")
		as PackedScene).instantiate() as CharacterBody3D
	player.position = Vector3(0.0, 1.2, 0.0)
	add_child(player)
	for i in 30:
		await get_tree().physics_frame
	_assert.check(player.is_on_floor(),
		"alternado: el jugador se asienta en el suelo")
	_assert.check(not bool(player.get("is_crouching")),
		"alternado: nace de pie")
	Input.action_press("crouch")
	for i in 3:
		await get_tree().physics_frame
	_assert.check(bool(player.get("is_crouching")),
		"alternado: una pulsación agacha")
	Input.action_release("crouch")
	for i in 5:
		await get_tree().physics_frame
	_assert.check(bool(player.get("is_crouching")),
		"alternado: al soltar el botón, SE QUEDA agachado")
	Input.action_press("crouch")
	for i in 3:
		await get_tree().physics_frame
	_assert.check(not bool(player.get("is_crouching")),
		"alternado: la segunda pulsación levanta")
	Input.action_release("crouch")
	for i in 5:
		await get_tree().physics_frame
	_assert.check(not bool(player.get("is_crouching")),
		"alternado: levantado, se queda levantado")
	player.queue_free()
	floor_body.queue_free()
	for i in 2:
		await get_tree().physics_frame
