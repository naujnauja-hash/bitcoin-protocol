extends Node
## PRUEBA DEL BRINCO DEL JUGADOR — Etapa 3 (EL JUGADOR),
## decisión de Sr. Stone del 2026-12-20
## (DECISION-SALTO-DEL-JUGADOR-2026-12-20.md): el personaje
## brinca, con paridad en los tres controles (la paridad la
## verifica test_controls_parity; aquí va la física).
##
## Verifica contra el jugador real (scenes/player/player.tscn)
## sobre un suelo plano:
##   1. desde el suelo, «jump» lo despega: deja el suelo, sube
##      a un ápex útil (~1 m: entre 0,8 y 1,5 m sobre el reposo)
##      y vuelve a caer y aterrizar;
##   2. al aterrizar se abre la ventana de ruido leve
##      (landing_noise_active y nivel >= LAND_NOISE_LEVEL);
##   3. agachado NO brinca: con «crouch» y «jump» a la vez se
##      queda en el suelo;
##   4. escondido NO brinca: dentro de un escondite, «jump»
##      no lo mueve ni lo saca del escondite.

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


## Pulsa «jump» un solo frame físico (el borde que el
## controlador consume con is_action_just_pressed).
func _tap_jump() -> void:
	Input.action_press("jump")
	await get_tree().physics_frame
	Input.action_release("jump")


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	_make_floor()
	_player = (load("res://scenes/player/player.tscn")
		as PackedScene).instantiate()
	_player.position = Vector3(0.0, 1.2, 0.0)
	add_child(_player)
	# Que se asiente en el suelo (y expire el ruido de esa
	# primera caída de asentamiento).
	await _step_frames(30)
	_assert.check(_player.is_on_floor(),
		"brinco: el jugador se asienta en el suelo")
	var rest_y := _player.global_position.y

	# --- 1. El brinco completo: despega, ápex útil, aterriza --
	await _tap_jump()
	var left_floor := false
	var landed := false
	var max_y := rest_y
	var frames := 0
	while frames < 120 and not landed:
		await get_tree().physics_frame
		frames += 1
		max_y = maxf(max_y, _player.global_position.y)
		if not _player.is_on_floor():
			left_floor = true
		elif left_floor:
			landed = true
	_assert.check(left_floor, "brinco: «jump» lo despega del suelo")
	var apex := max_y - rest_y
	_assert.check(apex >= 0.8 and apex <= 1.5,
		"brinco: el ápex es útil (~1 m; medido %.2f m)" % apex)
	_assert.check(landed, "brinco: vuelve a caer y aterriza")

	# --- 2. Ruido leve al aterrizar ----------------------------
	_assert.check(bool(_player.call("landing_noise_active")),
		"brinco: al aterrizar se abre la ventana de ruido leve")
	_assert.check(float(_player.get("current_noise_level"))
			>= 0.3 - 0.001,
		"brinco: el ruido de aterrizaje llega a nivel de paso (0,3)")

	# --- 3. Agachado no brinca ---------------------------------
	await _step_frames(30) # que expire el ruido del aterrizaje
	Input.action_press("crouch")
	await _step_frames(3)
	_assert.check(bool(_player.get("is_crouching")),
		"brinco: el jugador está agachado para la prueba")
	await _tap_jump()
	var crouch_max_y := _player.global_position.y
	for i in 20:
		await get_tree().physics_frame
		crouch_max_y = maxf(crouch_max_y, _player.global_position.y)
	_assert.check(_player.is_on_floor()
			and crouch_max_y - rest_y < 0.05,
		"brinco: agachado NO brinca (se queda en el suelo)")
	Input.action_release("crouch")
	await _step_frames(3)

	# --- 4. Escondido no brinca --------------------------------
	_player.call("enter_hiding", _player, 1.0)
	await _tap_jump()
	await _step_frames(10)
	_assert.check(bool(_player.get("is_hiding"))
			and absf(_player.global_position.y - rest_y) < 0.05,
		"brinco: escondido NO brinca (ni se mueve ni sale)")
	_player.call("exit_hiding")

	_assert.finish()
