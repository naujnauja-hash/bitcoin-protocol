extends Node
## PRUEBA DE RODEO DEL JEFE DEL BLOQUE 015 — Fase 1.5, Tarea 6.
##
## IDENTIDAD VIGENTE (Sr. Stone, 2026-12-19): el jefe del Bloque
## 015 es THE MASON (encuentros 013–015 de LOS 7). El código aún
## lo nombra HarvestLord (scripts/ai/harvest_lord.gd) hasta la
## sesión de renombrado INC-1; esta prueba verifica su CUERPO,
## que es agnóstico al nombre.
##
## Verifica el cuerpo físico del jefe del 015 (PROPUESTA-
## CUERPOS-TAREA6.md §2.1):
##   1. es CharacterBody3D, capa 3 (valor 4), máscara 3, con
##      CollisionShape3D de cápsula r=0.4 h=2.0 y
##      NavigationAgent3D hijo;
##   2. enviado por su propio sistema (una entrada falsa legible
##      en su libro, el señuelo del juego) a un punto al otro lado
##      del pilar de la columnata norte (x=0, z=-16, caja 2×12×2),
##      RODEA el pilar
##      por la ruta de navegación (su x se desvía >1.5 al cruzar
##      la banda del pilar) y LLEGA al punto (distancia plana
##      < 1.5), sin atravesarlo nunca (distancia exacta del
##      origen a la caja del pilar >= su radio, como en la
##      prueba del Broadcaster);
##   3. al quedar derrotado (mark_defeated), el cuerpo deja de
##      bloquear (capa 0 y forma desactivada).
## Antes de la Tarea 6 este jefe era Node3D movido por código y
## cruzaba el pilar en línea recta sin desviarse.

var _assert: TestAssert


func _shape_of(body: Node) -> CollisionShape3D:
	for child in body.get_children():
		if child is CollisionShape3D:
			return child as CollisionShape3D
	return null


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	var packed: PackedScene = load("res://scenes/levels/level_15.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var boss: Node = level.get_node("HarvestLord")
	_assert.check(boss is CharacterBody3D, "jefe 015 (THE MASON): es CharacterBody3D")
	var body := boss as CharacterBody3D
	_assert.check(body.collision_layer == 4, "jefe 015 (THE MASON): capa 3 enemigos (valor 4)")
	_assert.check(body.collision_mask == 3, "jefe 015 (THE MASON): máscara 3 (mundo+jugador)")
	var cs := _shape_of(body)
	_assert.check(cs != null and cs.shape is CapsuleShape3D
		and absf((cs.shape as CapsuleShape3D).radius - 0.4) < 0.01
		and absf((cs.shape as CapsuleShape3D).height - 2.0) < 0.01,
		"jefe 015 (THE MASON): cápsula r=0.4 h=2.0")
	_assert.check(body.get_node_or_null("NavigationAgent3D") != null,
		"jefe 015 (THE MASON): tiene NavigationAgent3D")

	# El nivel 015 dirige a este jefe CADA frame desde su sistema
	# del libro (sin entradas legibles lo manda a la terminal del
	# libro, en (0,0,-2), a leer — quieto): fijarle la patrulla no
	# basta, como en los demás niveles. La forma que el propio
	# juego tiene de enviarlo a un punto es una ENTRADA FALSA ya
	# legible en su libro (los señuelos del nivel hacen esto
	# mismo): la prueba la usa para mandarlo tras el pilar por el
	# camino real del juego, sin tocar el sistema.
	body.global_position = Vector3(0, 0, -10)
	level.get("_harvest_sys").call("register_entry", "decoy",
		Vector3(0, 0, -22), true, 6.0)
	await get_tree().physics_frame
	var target := Vector3(0, 0, -22)
	var entered_pillar := false
	var max_x_in_band := 0.0
	var reached := false
	for i in range(1200):
		await get_tree().physics_frame
		var p: Vector3 = body.global_position
		# Penetración real: distancia XZ del origen a la caja del
		# pilar (x[-1,1], z[-17,-15]) >= radio de la cápsula (0.4).
		var dx: float = maxf(maxf(-1.0 - p.x, 0.0), p.x - 1.0)
		var dz: float = maxf(maxf(-17.0 - p.z, 0.0), p.z + 15.0)
		if Vector2(dx, dz).length() < 0.39:
			entered_pillar = true
		if p.z < -14.5 and p.z > -17.5:
			max_x_in_band = maxf(max_x_in_band, absf(p.x))
		if Vector2(p.x, p.z).distance_to(Vector2(target.x, target.z)) < 1.5:
			reached = true
			break
	print("TEST jefe015 rodeo max_x_en_banda=", max_x_in_band,
		" pos=", body.global_position)
	_assert.check(not entered_pillar, "jefe 015 (THE MASON): nunca entra en el pilar")
	_assert.check(max_x_in_band > 1.5,
		"jefe 015 (THE MASON): rodea el pilar (max_x=%.2f)" % max_x_in_band)
	_assert.check(reached, "jefe 015 (THE MASON): llega al punto tras el rodeo")

	# --- Estado caído: el cuerpo deja de bloquear --------------------
	body.call("mark_defeated")
	_assert.check(body.collision_layer == 0, "jefe 015 (THE MASON): derrotado sin capa")
	_assert.check(cs != null and cs.disabled, "jefe 015 (THE MASON): derrotado sin forma activa")
	remove_child(level)
	level.free()
	_assert.finish()
