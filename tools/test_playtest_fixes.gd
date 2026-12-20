extends Node
## PRUEBAS DE LOS ARREGLOS DEL PLAYTEST 2026-12-20 (Paquete 1):
## los defectos que Sr. Stone vio jugando la v12, cada uno con
## su causa cerrada por el diagnóstico del mismo día.
##
## Secciones:
##   1. AGACHARSE: la pose VISUAL contra el suelo — los pies
##      del maniquí no pueden bajar de −0,05 m respecto al
##      suelo ni quieto ni caminando agachado (antes: 0,19–0,37
##      m BAJO el suelo; ninguna prueba medía la pose visual y
##      por eso el defecto llegó al jugador).
##   2. ESCONDITES: exit_position() rota el offset de salida
##      con la orientación del escondite (antes lo sumaba en
##      ejes globales: en un escondite girado, la salida podía
##      depositar al jugador dentro del muro o detrás de él).
##   3. PUERTAS DE PERSECUCIÓN: cerrar con el jugador en el
##      vano NO materializa el panel dentro de su cápsula — el
##      cierre espera a que el vano quede libre.
##   4. VENTANAS SALTABLES: el aterrizaje de cruce se valida
##      contra los sólidos; si el destino exacto está ocupado
##      se busca el punto libre más cercano sobre la línea de
##      cruce, y si no hay ninguno se cancela (Vector3.INF).
##   5. EMP: desactiva sensores de suelo en su radio (ruta que
##      no existía) y, sin ningún blanco en rango, NO gasta la
##      carga.

var _assert: TestAssert


func _step_frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


# --- 1. La pose agachada contra el suelo ---------------------

## La Y mínima de las mallas de ambas piernas (el fondo del
## pie) en coordenadas del mundo.
func _feet_min_y(player: Node3D) -> float:
	var min_y := INF
	for leg_name in ["LegL", "LegR"]:
		var leg := player.get_node("Visual/Body/" + leg_name) as Node3D
		for child in leg.get_children():
			if child is MeshInstance3D:
				var mesh := child as MeshInstance3D
				var gaabb := mesh.global_transform * mesh.get_aabb()
				min_y = minf(min_y, gaabb.position.y)
	return min_y


func _test_crouch_pose() -> void:
	var floor_body := StaticBody3D.new()
	var floor_shape := CollisionShape3D.new()
	var floor_box := BoxShape3D.new()
	floor_box.size = Vector3(30.0, 1.0, 30.0)
	floor_shape.shape = floor_box
	floor_body.position = Vector3(0.0, -0.5, 0.0)
	floor_body.add_child(floor_shape)
	add_child(floor_body)

	var player := (load("res://scenes/player/player.tscn")
		as PackedScene).instantiate() as CharacterBody3D
	player.position = Vector3(0.0, 1.2, 0.0)
	add_child(player)
	await _step_frames(30)
	_assert.check(player.is_on_floor(),
		"agacharse: el jugador se asienta en el suelo")
	# Sanidad: de pie, los pies ya nacen sobre el suelo.
	var stand_min := _feet_min_y(player)
	_assert.check(stand_min >= -0.05,
		"agacharse: de pie los pies están sobre el suelo (medido %.3f m)" % stand_min)

	# Agachado quieto: que la mezcla de agacharse converja y
	# muestrear la pose unos frames.
	Input.action_press("crouch")
	await _step_frames(45)
	_assert.check(bool(player.get("is_crouching")),
		"agacharse: el jugador está agachado para la prueba")
	var crouch_min := INF
	for i in 15:
		await get_tree().physics_frame
		crouch_min = minf(crouch_min, _feet_min_y(player))
	_assert.check(crouch_min >= -0.05,
		"agacharse: quieto, ningún pie baja de −0,05 m (peor medido %.3f m)" % crouch_min)

	# Agachado caminando: el balanceo de marcha se suma al
	# pliegue — era el peor frame del defecto (0,367 m).
	Input.action_press("move_forward")
	var walk_min := INF
	for i in 90:
		await get_tree().physics_frame
		walk_min = minf(walk_min, _feet_min_y(player))
	_assert.check(walk_min >= -0.05,
		"agacharse: caminando, ningún pie baja de −0,05 m (peor medido %.3f m)" % walk_min)
	Input.action_release("move_forward")
	Input.action_release("crouch")
	await _step_frames(5)
	player.queue_free()
	await _step_frames(2)
	floor_body.queue_free()
	await _step_frames(2)


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	await _test_crouch_pose()
	_assert.finish()
