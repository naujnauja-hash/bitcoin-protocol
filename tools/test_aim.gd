extends Node
## PRUEBA DE APUNTAR CON LAS PISTOLAS — decisión de Sr. Stone
## del 2026-12-21 (DECISION-APUNTAR-L2-DISPARAR-R2-2026-12-21.md):
## mantener «weapon_aim» (L2/LT o clic derecho) apunta SOLO
## con una pistola en la mano. La regla de la mano la alimenta
## el nivel fijando aim_pistol_in_hand en el controlador (en el
## Bloque 001 lo hace BaseLevel desde el ArsenalSystem); aquí
## se fija a mano, como el nivel hace cada tick.
##
## Verifica contra el jugador real (scenes/player/player.tscn)
## sobre un suelo plano:
##   1. sin pistola en mano, mantener «weapon_aim» no activa
##      nada: is_aiming queda falso y la cámara no se cierra;
##   2. con pistola en mano, mantener «weapon_aim» entra en
##      apuntar: is_aiming verdadero y el brazo de la cámara
##      se cierra hacia camera_aim_distance;
##   3. apuntando, ni con «run» pulsado se pasa de caminar:
##      la velocidad horizontal queda en walk_speed, el ruido
##      es el de caminar y get_current_speed() dice lo mismo;
##   4. al soltar «weapon_aim» se sale de apuntar, la cámara
##      vuelve hacia camera_distance y correr vuelve a dar
##      run_speed;
##   5. la retícula del HUD (LevelHud.set_aim_reticle) nace
##      oculta y se enciende y se apaga.

var _assert: TestAssert
var _player: CharacterBody3D


func _make_floor() -> void:
	var body := StaticBody3D.new()
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(30.0, 1.0, 30.0)
	shape.shape = box
	body.position = Vector3(0.0, -0.5, 0.0)
	body.add_child(shape)
	add_child(body)


func _step_frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


func _spring() -> SpringArm3D:
	return _player.get_node("CameraRig/SpringArm3D") as SpringArm3D


func _horizontal_speed() -> float:
	var v := _player.velocity
	return Vector2(v.x, v.z).length()


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 5. La retícula del HUD --------------------------------
	var hud_layer := CanvasLayer.new()
	add_child(hud_layer)
	for label_name in ["ObjectiveLabel", "StatusLabel",
			"PromptLabel", "HackLabel", "MessageLabel", "BigLabel"]:
		var l := Label.new()
		l.name = label_name
		hud_layer.add_child(l)
	var hud := LevelHud.new()
	add_child(hud)
	hud.setup(hud_layer)
	var reticle := hud_layer.get_node_or_null("AimReticleLabel") as Label
	_assert.check(reticle != null,
		"apuntar: el HUD crea la retícula de puntería")
	if reticle:
		_assert.check(not reticle.visible,
			"apuntar: la retícula nace oculta")
		hud.set_aim_reticle(true)
		_assert.check(reticle.visible,
			"apuntar: set_aim_reticle(true) enseña la retícula")
		hud.set_aim_reticle(false)
		_assert.check(not reticle.visible,
			"apuntar: set_aim_reticle(false) oculta la retícula")

	# --- El jugador sobre suelo plano ---------------------------
	_make_floor()
	_player = (load("res://scenes/player/player.tscn")
		as PackedScene).instantiate()
	_player.position = Vector3(0.0, 1.2, 0.0)
	add_child(_player)
	await _step_frames(30)
	_assert.check(_player.is_on_floor(),
		"apuntar: el jugador se asienta en el suelo")
	var cam_dist := float(_player.get("camera_distance"))
	var aim_dist := float(_player.get("camera_aim_distance"))
	_assert.check(aim_dist > 0.0 and aim_dist < cam_dist,
		"apuntar: la distancia de apuntar cierra sobre la normal")

	# --- 1. Sin pistola en mano: el gesto no hace nada --------
	_player.set("aim_pistol_in_hand", false)
	Input.action_press("weapon_aim")
	await _step_frames(10)
	_assert.check(not bool(_player.get("is_aiming")),
		"apuntar: sin pistola en mano, «weapon_aim» no activa el apuntar")
	_assert.check(absf(_spring().spring_length - cam_dist) < 0.05,
		"apuntar: sin pistola, la cámara no se cierra")
	Input.action_release("weapon_aim")
	await _step_frames(2)

	# --- 2. Con pistola: entra en apuntar y la cámara cierra --
	_player.set("aim_pistol_in_hand", true)
	Input.action_press("weapon_aim")
	await _step_frames(3)
	_assert.check(bool(_player.get("is_aiming")),
		"apuntar: con pistola en mano, «weapon_aim» mantenido apunta")
	await _step_frames(45)
	_assert.check(_spring().spring_length < aim_dist + 0.5,
		"apuntar: el brazo se cierra hacia la distancia de apuntar (%.2f m)"
		% _spring().spring_length)

	# --- 3. Apuntando no se corre: tope a caminar --------------
	Input.action_press("move_forward")
	Input.action_press("run")
	await _step_frames(20)
	_assert.check(not bool(_player.get("is_running")),
		"apuntar: con «run» pulsado, apuntando no se corre")
	var spd := _horizontal_speed()
	_assert.check(spd > 2.3 and spd < 3.0,
		"apuntar: la velocidad apuntando es la de caminar (%.2f m/s)" % spd)
	_assert.check(absf(float(_player.get("current_noise_level")) - 0.3) < 0.01,
		"apuntar: el ruido apuntando es el de caminar (0,3), no el de correr")
	_assert.check(float(_player.call("get_current_speed"))
		<= float(_player.get("walk_speed")) + 0.01,
		"apuntar: get_current_speed() también queda topado a caminar")

	# --- 4. Al soltar: sale de apuntar y correr vuelve ---------
	Input.action_release("weapon_aim")
	await _step_frames(3)
	_assert.check(not bool(_player.get("is_aiming")),
		"apuntar: al soltar «weapon_aim» se sale de apuntar")
	await _step_frames(20)
	var spd2 := _horizontal_speed()
	_assert.check(spd2 > 3.7,
		"apuntar: sin apuntar, correr vuelve a dar su velocidad (%.2f m/s)" % spd2)
	await _step_frames(45)
	_assert.check(_spring().spring_length > cam_dist - 0.4,
		"apuntar: la cámara vuelve hacia su distancia normal (%.2f m)"
		% _spring().spring_length)
	Input.action_release("move_forward")
	Input.action_release("run")
	_player.set("aim_pistol_in_hand", false)

	_assert.finish()
