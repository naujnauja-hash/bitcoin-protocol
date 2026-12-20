extends Node
## PRUEBA DE LA RUEDA RADIAL DEL ARSENAL — Etapa 3 (EL JUGADOR)
## del Bloque 001, diseño DISENO-RUEDA-ARSENAL-2026-12-19.
##
## Verifica:
##   1. el componente solo: abre con la foto del 001 (5 huecos,
##      PEACEMAKER seleccionada, GHOST/HALVIN bloqueadas), frena
##      el tiempo en solitario y al cerrar lo restaura;
##   2. el apuntado por sectores: arriba = HALVIN, y en sentido
##      horario GHOST, PEACEMAKER, EMP, FLIPPER; la zona muerta
##      conserva la pieza destacada;
##   3. confirmar una pieza NO propia no selecciona nada;
##      confirmar una propia emite wheel_confirmed con ella;
##   4. el nivel real 001: su foto trae el estado vivo (2/0 de la
##      PEACEMAKER, 2 cargas del EMP, FLIPPER listo) y aplicar la
##      confirmación de la rueda sobre EMP deja EMP seleccionada
##      en su ArsenalSystem, sin tocar la huella (la rueda no se
##      abre en la ruta de la huella).

var _assert: TestAssert

const WheelScript := preload("res://scripts/ui/arsenal_wheel.gd")
const ArsenalScript := preload("res://scripts/player/arsenal.gd")

var _confirmed: Array = []


func _frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. El componente solo ------------------------------------
	var ars: RefCounted = ArsenalScript.new()
	ars.apply_starting_loadout_001()
	var snap: Array = ars.wheel_snapshot({
		"peacemaker": {"ammo": 2, "reserve": 0},
		"emp": {"charges": 2},
		"flipper": {"state": "LISTO"},
	})
	var wheel: CanvasLayer = WheelScript.new()
	wheel.wheel_confirmed.connect(func(p: String) -> void: _confirmed.append(p))
	add_child(wheel)
	await _frames(2)
	wheel.open_wheel(snap)
	_assert.check(wheel.is_open, "rueda: abrir la deja abierta y visible")
	_assert.check(wheel.visible, "rueda: abierta es visible")
	_assert.check_eq(wheel.highlighted, "peacemaker",
		"rueda: al abrir destaca la pieza seleccionada (PEACEMAKER)")
	_assert.check(absf(Engine.time_scale - WheelScript.SOLO_TIME_SCALE) < 0.001,
		"rueda: en solitario el tiempo se frena al abrir (0,05)")
	_assert.check_eq(WheelScript.state_text(snap[2]), "2/0",
		"rueda: la PEACEMAKER se lee 2/0 de un vistazo")
	_assert.check_eq(WheelScript.state_text(snap[3]), "2 CARGAS",
		"rueda: el EMP muestra sus cargas")
	_assert.check_eq(WheelScript.state_text(snap[0]), "BLOQUEADO",
		"rueda: HALVIN sin construir se lee BLOQUEADO")

	# --- 2. Apuntado por sectores ---------------------------------
	_assert.check_eq(wheel.highlight_from_vector(Vector2(0, -1)), "halvin",
		"rueda: arriba apunta a HALVIN")
	_assert.check_eq(wheel.highlight_from_vector(Vector2(1, 0)), "ghost",
		"rueda: la derecha apunta a GHOST (sentido horario desde arriba)")
	_assert.check_eq(wheel.highlight_from_vector(Vector2(1, 1)), "peacemaker",
		"rueda: abajo a la derecha apunta a PEACEMAKER")
	_assert.check_eq(wheel.highlight_from_vector(Vector2(0, 1)), "emp",
		"rueda: abajo apunta a EMP")
	_assert.check_eq(wheel.highlight_from_vector(Vector2(-1, 0)), "flipper",
		"rueda: la izquierda apunta a FLIPPER")
	_assert.check_eq(wheel.highlight_from_vector(Vector2(0.05, 0.05)), "flipper",
		"rueda: la zona muerta conserva la pieza destacada")

	# --- 3. Confirmación: lo no propio no pasa, lo propio sí ------
	wheel.highlight_from_vector(Vector2(0, -1))
	var denied: String = wheel.close_wheel(true)
	_assert.check_eq(denied, "", "rueda: confirmar HALVIN bloqueada no confirma nada")
	_assert.check(_confirmed.is_empty(), "rueda: sin señal de confirmación para lo bloqueado")
	_assert.check(absf(Engine.time_scale - 1.0) < 0.001,
		"rueda: al cerrar el tiempo vuelve a 1,0")
	_assert.check(not wheel.is_open and not wheel.visible, "rueda: cerrada no se ve")
	wheel.open_wheel(snap)
	wheel.highlight_from_vector(Vector2(0, 1))
	var ok: String = wheel.close_wheel(true)
	_assert.check_eq(ok, "emp", "rueda: confirmar EMP (propia) la devuelve")
	_assert.check_eq(_confirmed, ["emp"], "rueda: wheel_confirmed emite la pieza elegida")
	remove_child(wheel)
	wheel.free()

	# --- 4. El nivel real 001 --------------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await _frames(2)
	var lvl_snap: Array = level.call("_arsenal_snapshot")
	_assert.check_eq(lvl_snap.size(), 5, "001 rueda: la foto del nivel trae las 5 piezas")
	_assert.check_eq(int(lvl_snap[2]["ammo"]), 2,
		"001 rueda: la foto vuelca los 2 cartuchos vivos")
	_assert.check_eq(int(lvl_snap[2]["reserve"]), 0,
		"001 rueda: la foto vuelca la reserva viva (0)")
	_assert.check_eq(int(lvl_snap[3]["charges"]), 2,
		"001 rueda: la foto vuelca las 2 cargas vivas del EMP")
	_assert.check_eq(String(lvl_snap[4]["state"]), "LISTO",
		"001 rueda: la foto vuelca el FLIPPER listo")
	_assert.check(not bool(lvl_snap[1]["owned"]),
		"001 rueda: GHOST sale bloqueada en la foto del nivel")
	var lvl_wheel: CanvasLayer = level.get("_arsenal_wheel")
	_assert.check(lvl_wheel != null, "001 rueda: el nivel crea su rueda del arsenal")
	level.call("_on_wheel_piece_selected", "emp")
	var lvl_arsenal: RefCounted = level.get("_arsenal")
	_assert.check_eq(lvl_arsenal.selected, "emp",
		"001 rueda: la confirmación deja EMP seleccionada en el sistema")
	level.call("_on_wheel_piece_selected", "ghost")
	_assert.check_eq(lvl_arsenal.selected, "emp",
		"001 rueda: GHOST bloqueada no se puede seleccionar ni por la rueda")
	remove_child(level)
	level.free()
	_assert.check(absf(Engine.time_scale - 1.0) < 0.001,
		"rueda: el tiempo queda restaurado al terminar la prueba")
	_assert.finish()
