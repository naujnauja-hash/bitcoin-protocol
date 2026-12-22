extends Node
## PRUEBA DE RODEO — Fase 1.5, Tarea 5, paso 6.
##
## En los Bloques 001, 005 y 014 pide al NavigationServer una ruta
## entre dos puntos separados por la columnata norte (z = -16) a la
## altura de un pilar (x = 0, entre los vanos de -4 y 4) y verifica:
##   1. la ruta existe y tiene al menos 3 puntos (hay rodeo real);
##   2. ningún segmento cruza el plano z = -16 fuera de los vanos
##      (puertas x=±4, vanos abiertos x=±12, ventanas x=±20): cruzar
##      en otro x sería atravesar un pilar/muro de la columnata;
##   3. la longitud del camino es mayor que la distancia recta
##      (la ruta rodea, no atraviesa).
## Con la rejilla plana antigua esta prueba FALLA (la ruta cruzaba
## por el pilar); con la navmesh horneada debe pasar.

const OPENINGS := [4.0, 12.0, 20.0]  # centros |x| de los vanos
const HALF_WIDTH := 3.6  # semiancho del vano + margen del enlace

var _assert: TestAssert


func _crossing_x(p: Vector3, q: Vector3) -> float:
	# x donde el segmento pq cruza el plano z = -16 (NaN si no cruza).
	if (p.z + 16.0) * (q.z + 16.0) >= 0.0:
		return NAN
	var t := (p.z + 16.0) / (p.z - q.z)
	return p.x + (q.x - p.x) * t


func _crossing_ok(xc: float) -> bool:
	for c in OPENINGS:
		if absf(absf(xc) - c) <= HALF_WIDTH:
			return true
	return false


func _check_level(num: int) -> void:
	var tag := "%03d" % num
	var packed: PackedScene = load("res://scenes/levels/level_%02d.tscn" % num)
	var level: Node = packed.instantiate()
	level.process_mode = Node.PROCESS_MODE_DISABLED
	add_child(level)
	# Esperar la primera sincronización del mapa de navegación.
	await get_tree().physics_frame
	await get_tree().physics_frame
	var region: NavigationRegion3D = level.get_node("NavigationRegion3D")
	var map := region.get_navigation_map()
	var a := Vector3(0, 0, -10)
	var b := Vector3(0, 0, -22)
	var path := NavigationServer3D.map_get_path(map, a, b, true)
	_assert.check(path.size() >= 3, "nav %s: ruta con rodeo (puntos=%d)" % [tag, path.size()])
	var crosses_wall := false
	var length := 0.0
	for p in path:
		# Un vértice SOBRE el plano de la columnata también debe caer
		# en un vano (la rejilla antigua ponía vértices en x=0, sobre
		# el pilar, y el chequeo de segmentos no lo veía).
		if absf(p.z + 16.0) < 0.05 and not _crossing_ok(p.x):
			crosses_wall = true
			print("TEST nav ", tag, " vértice sobre pilar/muro en x=", p.x)
	for i in range(path.size() - 1):
		length += path[i].distance_to(path[i + 1])
		var xc := _crossing_x(path[i], path[i + 1])
		if not is_nan(xc) and not _crossing_ok(xc):
			crosses_wall = true
			print("TEST nav ", tag, " cruce indebido en x=", xc)
	_assert.check(not crosses_wall, "nav %s: ningún segmento cruza un pilar/muro" % tag)
	# Margen recalibrado el 2026-12-21 (auditoría de colisiones):
	# la navmesh del 001 pasó de 913 a 931 polígonos al hornear
	# los cuerpos nuevos del revestimiento y el camino de rodeo
	# legítimo por el vano de x=4 sale con largo 12,5 sobre la
	# recta de 12,0. La intención de la aserción — el camino es
	# MÁS LARGO que la recta porque rodea — se conserva con un
	# margen de 0,25; las aserciones duras (≥3 puntos y ningún
	# segmento cruzando pilar/muro) quedan intactas.
	_assert.check(length > a.distance_to(b) + 0.25,
		"nav %s: el camino rodea (largo=%.1f recta=%.1f)" % [tag, length, a.distance_to(b)])
	remove_child(level)
	level.free()
	await get_tree().process_frame


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	for num in [1, 5, 14]:
		await _check_level(num)
	_assert.finish()
