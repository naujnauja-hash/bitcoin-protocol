extends Node
## PRUEBA DEL PUNTO DE EXTRACCIÓN Y LA FASE DE PRESIÓN — Etapa 2
## del Bloque 001 (diseño del mapa §4.9 y §5.6).
##
## Verifica, contra las reglas aprobadas:
##   1. los valores de diseño viven en un solo lugar
##      (ExtractionGate): punto (+50, 0), sector de salida
##      (27,2, 0), puerta sellada F<->J y puesto de la esclusa;
##   2. el sistema solo: bind con la geometría del builder,
##      activación única, la puerta que sube al abrirse y el
##      sello de UNA puerta (cerrada y bloqueada, una sola vez);
##   3. el Banco: el SEARCH sostenido sobre un sector NO expira
##      por temporizador (sin sostenido, la misma búsqueda sí
##      expira a PATROL) y su objetivo es el sector dado, no
##      ninguna posición del jugador;
##   4. el nivel real 001: no se completa en el portal ni en la
##      extracción inactiva; el último nodo enciende el SEARCH
##      sostenido; el inicio de la reconstrucción sella SOLO la
##      F<->J (la E<->K y la C<->L quedan libres: los accesos
##      de la esclusa no se tocan) y fija al Guardian en la
##      esclusa; la salida abierta activa la extracción, su
##      puerta sube, y SOLO la zona de extracción completa el
##      bloque; el 002 no tiene extracción.

var _assert: TestAssert

const GateScript := preload("res://scripts/items/extraction_gate.gd")


func _frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Los valores de diseño, en un solo lugar --------------
	_assert.check(GateScript.DESIGN_POSITION.is_equal_approx(Vector3(50, 0, 0)),
		"extracción: el punto del diseño está en el muro exterior este (+50, 0)")
	_assert.check(GateScript.EXIT_SECTOR_POSITION.is_equal_approx(Vector3(27.2, 0, 0)),
		"extracción: el sector de la salida vigilado es el portal (27,2, 0)")
	_assert.check(GateScript.SEALED_DOOR_ID == "puerta_sellable_f_j",
		"extracción: la puerta que el Director sella es la F<->J de la cáscara")
	_assert.check(GateScript.AIRLOCK_POST.is_equal_approx(Vector3(40, 2.3, -2)),
		"extracción: el puesto donde el Guardian se fija es la esclusa (40, -2)")

	# --- 2. El sistema solo ---------------------------------------
	var gate_node := Node3D.new()
	var panel := Node3D.new()
	panel.name = "ExtractionPanel"
	panel.position = Vector3(0, 2.4, 0)
	gate_node.add_child(panel)
	var door_body := Node3D.new()
	door_body.name = "ExtractionDoorBody"
	gate_node.add_child(door_body)
	var shape := CollisionShape3D.new()
	shape.name = "ExtractionDoorShape"
	shape.position = Vector3(0, 2.4, 0)
	door_body.add_child(shape)
	var glow := Node3D.new()
	glow.name = "ExtractionGlow"
	glow.visible = false
	gate_node.add_child(glow)
	var light := OmniLight3D.new()
	light.name = "ExtractionLight"
	gate_node.add_child(light)
	add_child(gate_node)
	var gate: Node = GateScript.new()
	add_child(gate)
	_assert.check(bool(gate.call("bind_gate", gate_node)),
		"extracción: el sistema se enlaza con la geometría del builder")
	_assert.check(not bool(gate.get("is_active")),
		"extracción: nace INACTIVA (entrar antes en la esclusa es inútil)")
	_assert.check(bool(gate.call("activate")),
		"extracción: la primera activación cuenta")
	_assert.check(not bool(gate.call("activate")),
		"extracción: la segunda activación no cuenta (una sola vez)")
	_assert.check(glow.visible,
		"extracción: al activarse, el resplandor se enciende")
	gate.call("tick", 1.0)
	_assert.check(is_equal_approx(panel.position.y, 4.0),
		"extracción: su puerta sube a 1,6 m/s (y=%.2f)" % panel.position.y)
	gate.call("tick", 10.0)
	_assert.check(is_equal_approx(panel.position.y, GateScript.DOOR_OPEN_HEIGHT),
		"extracción: la puerta se abre del todo (y=%.2f)" % panel.position.y)
	_assert.check(is_equal_approx(shape.position.y, panel.position.y),
		"extracción: la forma de la puerta sigue al panel")
	var door := ChaseDoor.new()
	door.door_id = "puerta_sellable_f_j"
	add_child(door)
	_assert.check(bool(gate.call("seal_door", door)),
		"extracción: la escalada sella su puerta")
	_assert.check(door.is_closed and door.is_locked(),
		"extracción: la puerta sellada queda cerrada y bloqueada para el jugador")
	_assert.check(String(gate.get("sealed_door_id")) == "puerta_sellable_f_j",
		"extracción: el sello queda registrado por id")
	_assert.check(not bool(gate.call("seal_door", door)),
		"extracción: la escalada es UNA sola (no sella dos veces)")
	remove_child(door)
	door.free()
	remove_child(gate)
	gate.free()
	remove_child(gate_node)
	gate_node.free()

	# --- 3. El Banco: SEARCH sostenido sin temporizador ----------
	var bank_packed: PackedScene = load("res://scenes/enemies/central_bank.tscn")
	var bank: Node = bank_packed.instantiate()
	add_child(bank)
	await _frames(3)
	bank.call("begin_sustained_search", Vector3(27.2, 0, 0))
	_assert.check(bool(bank.call("is_sustained_search")),
		"banco: el SEARCH sostenido queda armado")
	_assert.check(int(bank.get("current_state")) == 2,
		"banco: entra en SEARCH (estado 2)")
	_assert.check((bank.get("last_known_position") as Vector3)
		.is_equal_approx(Vector3(27.2, 0, 0)),
		"banco: su objetivo es el SECTOR dado (el portal), no el jugador")
	bank.set("_state_time", 100.0)
	bank.call("_search", 0.016)
	_assert.check(int(bank.get("current_state")) == 2,
		"banco: con sostenido, la búsqueda NO expira por temporizador")
	bank.call("end_sustained_search")
	bank.set("_state_time", 100.0)
	bank.call("_search", 0.016)
	_assert.check(int(bank.get("current_state")) == 0,
		"banco: sin sostenido, la misma búsqueda SÍ expira a PATROL")
	remove_child(bank)
	bank.free()

	# --- 4. El nivel real 001 --------------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await _frames(2)
	var player: Node = level.get("_player")
	var lvl_bank: Node = level.get("_bank")
	var gate1: Node = level.get("_extraction")
	_assert.check(gate1 != null,
		"001: el nivel coloca su sistema de extracción")
	_assert.check(bool(level.call("_uses_extraction_gate")),
		"001: el bloque se cierra en la extracción, no en el portal")
	_assert.check(not bool(gate1.get("is_active")),
		"001: la extracción nace inactiva")
	level.call("_on_extraction_body_entered", player)
	_assert.check(not bool(level.get("_finished")),
		"001: la extracción INACTIVA no completa nada (visitar la esclusa es legal e inútil)")
	level.call("_on_exit_body_entered", player)
	_assert.check(not bool(level.get("_finished")),
		"001: el portal tampoco completa (da a la esclusa)")
	# Momento 1: el último nodo enciende la fase de presión.
	var searches_before := Telemetry.count("pressure_search")
	level.call("_on_code_ready_level")
	_assert.check(bool(gate1.get("pressure_started")),
		"001: con el código listo, la fase de presión arranca")
	_assert.check(bool(lvl_bank.call("is_sustained_search")),
		"001: el Banco queda en SEARCH sostenido")
	_assert.check((lvl_bank.get("last_known_position") as Vector3)
		.is_equal_approx(GateScript.EXIT_SECTOR_POSITION),
		"001: el Banco vigila el sector de la SALIDA, no al jugador")
	_assert.check(Telemetry.count("pressure_search") == searches_before + 1,
		"001: la telemetría anota el arranque de la presión")
	level.call("_on_code_ready_level")
	_assert.check(Telemetry.count("pressure_search") == searches_before + 1,
		"001: el momento 1 no se repite")
	# Momento 2: la reconstrucción dispara UNA escalada.
	var door_fj: Node = level.get_node_or_null("SealableDoorFJ")
	var door_ek: Node = level.get_node_or_null("SealableDoorEK")
	var door_cl: Node = level.get_node_or_null("SealableDoorCL")
	_assert.check(door_fj != null and door_ek != null and door_cl != null,
		"001: las tres puertas sellables de la cáscara existen")
	level.call("_on_final_reconstruction_started_level")
	_assert.check(bool(gate1.get("escalation_done")),
		"001: la escalada de contención se ejecutó")
	_assert.check(bool(door_fj.get("is_closed")) and bool(door_fj.call("is_locked")),
		"001: la F<->J queda sellada")
	_assert.check(not bool(door_ek.get("is_closed")) and not bool(door_ek.call("is_locked")),
		"001: la E<->K NO se sella (es acceso de la esclusa)")
	_assert.check(not bool(door_cl.get("is_closed")) and not bool(door_cl.call("is_locked")),
		"001: la C<->L tampoco se sella (la escalada es una sola puerta)")
	_assert.check(level.get_node_or_null("DroneGuardianK") == null,
		"001: la esclusa queda SIN Guardian — los drones son de The Watcher (decisión 2026-12-20)")
	# La salida abierta activa la extracción y su puerta sube.
	level.call("_open_exit")
	_assert.check(bool(level.get("_exit_open")),
		"001: el código reconstruido abre la salida")
	_assert.check(bool(gate1.get("is_active")),
		"001: la extracción queda ACTIVA con la salida abierta")
	var epanel: Node = level.get_node_or_null("ExtractionPoint/ExtractionPanel")
	var y_before := (epanel as Node3D).position.y
	for i in 30:
		(level as BaseLevel).call("_tick_level_systems", 0.1)
		await get_tree().physics_frame
	_assert.check((epanel as Node3D).position.y > y_before,
		"001: la puerta de extracción sube al activarse (y %.2f -> %.2f)"
		% [y_before, (epanel as Node3D).position.y])
	level.call("_on_exit_body_entered", player)
	_assert.check(not bool(level.get("_finished")),
		"001: ni con la salida abierta el portal completa: hay que cruzar la esclusa")
	# CAMBIO DE ESPECIFICACIÓN (Etapa 4, propuesta de escondites
	# APROBADA por Sr. Stone, 2026-12-20): con piezas de LA
	# HALVIN-GUN sin recoger, la primera llegada al punto de
	# extracción ya NO completa — la esclusa avisa y retiene la
	# salida; la confirmación deliberada (aquí, la reentrada
	# tras el aviso) es la que completa. El detalle del aviso y
	# del registro vive en test_halvin_pieces.
	level.call("_on_extraction_body_entered", player)
	_assert.check(not bool(level.get("_finished")),
		"001: con piezas sin recoger, la extracción avisa y retiene la salida")
	_assert.check(bool(level.get("_departure_warned")),
		"001: el aviso de piezas queda armado tras la primera llegada")
	level.call("_on_extraction_body_entered", player)
	_assert.check(bool(level.get("_finished")),
		"001: confirmada la salida, SOLO la zona de extracción completa el bloque")
	_assert.check(Telemetry.count("level_done") >= 1,
		"001: la telemetría registra el cierre en la extracción")
	remove_child(level)
	level.free()

	# --- El 002 no tiene extracción --------------------------------
	var packed2: PackedScene = load("res://scenes/levels/level_02.tscn")
	var level2: Node = packed2.instantiate()
	add_child(level2)
	await _frames(2)
	_assert.check(not bool(level2.call("_uses_extraction_gate")),
		"002: el bloque se sigue cerrando en su portal (sin extracción)")
	_assert.check(level2.get_node_or_null("ExtractionPoint") == null,
		"002: no hay punto de extracción en el nivel")
	remove_child(level2)
	level2.free()
	_assert.finish()
