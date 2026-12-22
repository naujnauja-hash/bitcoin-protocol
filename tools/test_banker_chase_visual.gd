extends Node
## PRUEBA DEL BANKER SOBRE LA ENTIDAD QUE PERSIGUE — FOCO
## ESTÉTICO 100 % (órdenes de Sr. Stone, 2026-12-21 18:19 y
## 19:09 AST: «el killer del Bloque 1 ES el Banker» y foco
## 100 % estético, partida 1 de la cola).
##
## Contra el nivel 001 real verifica:
##   1. la entidad CentralBank lleva el cuerpo BankerVisual
##      construido (glb + esqueleto base de 53 huesos);
##   2. la cápsula negra con el ojo rojo NO existe: ninguna
##      MeshInstance3D hija directa de la entidad;
##   3. su colisión y su navegación no cambian (la cápsula
##      FÍSICA de 0,4 x 2,3 sigue ahí, invisible);
##   4. en persecución real (jugador avistado por el canal
##      declarado player_spotted) el cuerpo pasa a Walk, la
##      entidad se desplaza y el frente anatómico lidera el
##      desplazamiento (nada de «moonwalk»);
##   5. la escena suelta central_bank.tscn, instanciada sola,
##      también nace con el Banker y sin cápsula visible.

var _assert: TestAssert


func _frente_anatomico(body: BankerVisual) -> Vector3:
	var skel := body.skeleton_node()
	if skel == null:
		return Vector3.ZERO
	var foot := Vector3.ZERO
	var toe := Vector3.ZERO
	for lado in ["L", "R"]:
		foot += (skel.global_transform
			* skel.get_bone_global_pose(skel.find_bone("DEF-foot." + lado))).origin
		toe += (skel.global_transform
			* skel.get_bone_global_pose(skel.find_bone("DEF-toe." + lado))).origin
	var d := toe - foot
	d.y = 0.0
	if d.length() < 0.001:
		return Vector3.ZERO
	return d.normalized()


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame

	var bank = get_tree().get_first_node_in_group("central_bank")
	_assert.check(bank != null, "banker-persecucion: hay entidad de persecución en el 001")
	if bank == null:
		_assert.finish()
		return
	var body := (bank as Node).call("chase_visual") as BankerVisual
	_assert.check(body != null, "banker-persecucion: la entidad lleva el cuerpo del Banker")
	if body != null:
		_assert.check(body.body_built(),
			"banker-persecucion: el cuerpo se construyó (glb + esqueleto)")
		var skel := body.skeleton_node()
		_assert.check(skel != null and skel.get_bone_count() == 53,
			"banker-persecucion: esqueleto base de 53 huesos")
		_assert.check(body.visible, "banker-persecucion: el cuerpo es visible")
	_assert.check(not bool((bank as Node).call("has_legacy_capsule")),
		"banker-persecucion: la cápsula negra desapareció de la entidad")
	var col_ok := false
	for child in (bank as Node).get_children():
		if child is CollisionShape3D:
			var shape := (child as CollisionShape3D).shape as CapsuleShape3D
			if shape != null and is_equal_approx(shape.radius, 0.4) \
					and is_equal_approx(shape.height, 2.3):
				col_ok = true
	_assert.check(col_ok,
		"banker-persecucion: la colisión física (cápsula 0,4 x 2,3) no cambió")
	_assert.check((bank as Node).get_node_or_null("NavigationAgent3D") != null,
		"banker-persecucion: la navegación sigue presente")

	# --- Persecución real: el cuerpo anda y lidera con el frente.
	var player := get_tree().get_first_node_in_group("player") as Node3D
	_assert.check(player != null, "banker-persecucion: hay jugador")
	var inicio: Vector3 = (bank as Node3D).global_position
	player.global_position = inicio + Vector3(0.0, 0.5, -12.0)
	(bank as Node).call("player_spotted", player.global_position)
	var vio_walk := false
	var muestras := 0
	var min_punto := 1.0
	var prev_pos := inicio
	var prev_vel := Vector3.ZERO
	var hay_prev := false
	for i in 60 * 6:
		await get_tree().physics_frame
		if body != null and body.current_state() == "Walk":
			vio_walk = true
		if body != null:
			var pos: Vector3 = (bank as Node3D).global_position
			if hay_prev:
				var vel := pos - prev_pos
				vel.y = 0.0
				if vel.length() > 0.005 and prev_vel.length() > 0.005 \
						and vel.normalized().dot(prev_vel.normalized()) > 0.9:
					var frente := _frente_anatomico(body)
					if frente != Vector3.ZERO:
						muestras += 1
						min_punto = minf(min_punto,
							frente.dot(vel.normalized()))
				prev_vel = vel
			prev_pos = pos
			hay_prev = true
	var recorrido: Vector3 = (bank as Node3D).global_position - inicio
	recorrido.y = 0.0
	_assert.check(recorrido.length() > 1.0,
		"banker-persecucion: la entidad se desplaza en persecución")
	_assert.check(vio_walk,
		"banker-persecucion: el cuerpo del Banker anda (Walk) en persecución")
	_assert.check(muestras >= 3 and min_punto > 0.5,
		"banker-persecucion: el frente anatómico lidera la marcha (sin moonwalk)")

	# --- La escena suelta también nace vestida.
	var solo_ps: PackedScene = load("res://scenes/enemies/central_bank.tscn")
	var solo: Node = solo_ps.instantiate()
	add_child(solo)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var solo_body := solo.call("chase_visual") as BankerVisual
	_assert.check(solo_body != null and solo_body.body_built(),
		"banker-persecucion: central_bank.tscn sola también trae al Banker")
	_assert.check(not bool(solo.call("has_legacy_capsule")),
		"banker-persecucion: central_bank.tscn sola no trae cápsula negra")

	_assert.finish()
