extends Node
## PRUEBA DE PRIORIDAD EN EJECUCIÓN — Fase 1.5, Tarea 4, decisión
## A+ de Sr. Stone (2026-12-18, paso c). La huella dorada lee el
## código fuente; esta prueba demuestra la prioridad REAL de la
## tecla E ejecutando _try_interact() en los bloques 002, 003 y
## 006, cuyos controles propios van EN MITAD de la cadena (tras las
## estaciones del Arsenal, antes de las puertas de persecución):
##   A) con el jugador dentro del radio de una estación del
##      Arsenal Y de su control propio a la vez (el control se
##      acerca a la estación solo en esta prueba), se usa la
##      ESTACIÓN y el control propio NO se acciona;
##   B) con solo el control propio en radio, se usa el control.
## Debe pasar con el código original (antes de migrar) y seguir
## pasando tras migrar cada bloque con el gancho mid.

var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	_run_block(2, "floodgate_controls", "gate_west", "_flood")
	_run_block(3, "archive_controls", "decoy_west", "_boss_sys")
	_run_block(6, "packet_controls", "gate_west_ctl", "_caster_sys")
	_assert.finish()


func _freeze(root: Node) -> void:
	root.set_process(false)
	root.set_physics_process(false)
	for c in root.find_children("*", "", true, false):
		c.set_process(false)
		c.set_physics_process(false)


func _control_state(block: int, level: Node) -> bool:
	match block:
		2:
			return bool(level.get("_flood").call("is_gate_open", "gate_west"))
		3:
			return bool(level.get("_boss_sys").get("decoy_active"))
		6:
			return bool(level.get("_caster_sys").call("is_gate_closed", "gate_west"))
	return false


func _run_block(block: int, group: String, control_id: String, _sys: String) -> void:
	var tag := "%03d" % block
	var ps: PackedScene = load("res://scenes/levels/level_%02d.tscn" % block)
	var level: Node = ps.instantiate()
	add_child(level)
	_freeze(level)
	var player := get_tree().get_first_node_in_group("player") as Node3D
	var station: Node3D = null
	for s in get_tree().get_nodes_in_group("workshop_stations"):
		if String(s.get("station_kind")) == "workshop":
			station = s
	var ctl: Node3D = null
	for c in get_tree().get_nodes_in_group(group):
		if String(c.get("control_id")) == control_id:
			ctl = c
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control localizados"):
		remove_child(level)
		level.free()
		return
	var ctl_home := ctl.global_position
	var state0 := _control_state(block, level)
	# A) Ambos en radio: el control se coloca junto a la estación.
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	player.global_position = station.global_position + Vector3(0, 0.95, 0)
	level.call("_try_interact")
	var msg := ""
	var msg_node = level.get_node_or_null("HUD/MessageLabel")
	if msg_node != null:
		msg = String(msg_node.get("text"))
	_assert.check(msg.begins_with("Faltan componentes para FRANKENSTEIN"),
		tag + " prioridad: con estación y control en radio se usa la estación")
	_assert.check_eq(_control_state(block, level), state0,
		tag + " prioridad: el control propio NO se accionó con la estación en radio")
	# B) Solo el control en radio: se usa el control.
	ctl.global_position = ctl_home
	player.global_position = ctl_home + Vector3(0, 0.95, 0)
	level.call("_try_interact")
	_assert.check(_control_state(block, level) != state0,
		tag + " prioridad: con solo el control en radio se usa el control")
	remove_child(level)
	level.free()
