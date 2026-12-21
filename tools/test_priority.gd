extends Node
## PRUEBA DE PRIORIDAD EN EJECUCIÓN — Fase 1.5, Tarea 4, decisión
## A+ de Sr. Stone (2026-12-18, paso c). La huella dorada lee el
## código fuente; esta prueba demuestra la prioridad REAL de la
## tecla E ejecutando _try_interact() en los bloques cuyos
## controles propios van EN MITAD de la cadena (tras las
## estaciones del Arsenal, antes de las puertas de persecución):
##   A) con el jugador dentro del radio de una estación del
##      Arsenal Y de su control propio a la vez (el control se
##      acerca a la estación solo en esta prueba), se usa la
##      ESTACIÓN y el control propio NO se acciona;
##   B) con solo el control propio en radio, se usa el control.
## Debe pasar con el código original (antes de migrar) y seguir
## pasando tras migrar cada bloque con el gancho mid.
##
## Ampliación 2026-12-18 (aprobación del lote 007–012 y orden
## del lote final, punto 2): casos para 007, 008, 009, 010, 011
## y 012. En 008 el elemento mid es la GHOST en el suelo; en
## 009 la GHOST va ANTES que los controles de la cámara (orden
## interno); en 011 y 012 la PEACEMAKER va en after_pickups
## (entre los pickups del Arsenal y las estaciones): gana el
## pickup si ambos están en radio, gana la PEACEMAKER sobre la
## estación, y sola se recoge. Cada escenario usa una instancia
## nueva del nivel y aísla a los demás interactuables
## (se apartan a y=+80) para que solo compitan los dos
## candidatos del caso. La prueba se validó primero contra el
## código ORIGINAL (worktree en el tag v0.30) y después en la
## rama de migración.
##
## Ampliación lote final (2026-12-18): caso para el 013 —
## PEACEMAKER en after_pickups (mismo patrón que 011/012) y
## controles de deshielo en mid; para que el deshielo actúe,
## los casos del control avanzan la oleada a sector congelado.
##
## Ampliación lote final (2026-12-18): caso para el 016 —
## PEACEMAKER en after_pickups (mismo patrón que 011/012/013)
## y controles de caldera en mid; para que la ventilación
## actúe, los casos del control fijan el calor del
## ProofOfWorkSystem en 50 antes de pulsar E.
##
## Ampliación lote final (2026-12-18): caso para el 017 —
## PEACEMAKER en after_pickups (mismo patrón que
## 011/012/013/016) y controles de espejo en mid; el control
## de anulación (mirror_west) actúa de inmediato (sin
## enfriamiento inicial), así que basta pulsar E.
##
## Ampliación lote final (2026-12-18): caso para el 015 —
## PEACEMAKER en after_pickups (mismo patrón que
## 011/012/013/016/017) y controles del gran libro en mid;
## el control de entrada falsa (false_west) actúa de
## inmediato: escribe la entrada falsa en el libro
## (false_entries_used pasa a 1).
##
## Ampliación lote final (2026-12-18): caso para el 014 —
## PEACEMAKER en after_pickups (mismo patrón que
## 011/012/013/015/016/017); el 014 no tiene control propio
## en mid (su sistema, el núcleo de dos etapas, no usa la
## tecla E fuera de los nodos), así que solo se comprueba
## la posición de la PEACEMAKER en la cadena.
##
## Ampliación lote final (2026-12-18): caso para el 018 —
## PEACEMAKER y GHOST EN LÍNEA en after_pickups, en ese
## orden (primero la PEACEMAKER y después la GHOST, ambas
## entre los pickups del Arsenal y las estaciones), y los
## controles de la cámara de decisiones (DecisionChamber-
## System) en mid (tras las estaciones, antes de las
## puertas de persecución). El control de cegado
## (blind_west) actúa de inmediato: channels_blinded del
## sistema pasa a 1 al usarlo. Se comprueba también el
## orden interno PEACEMAKER → GHOST con ambas en radio.

var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	_run_block(2, "floodgate_controls", "gate_west", "_flood")
	_run_block(3, "archive_controls", "decoy_west", "_boss_sys")
	_run_block(6, "packet_controls", "gate_west_ctl", "_caster_sys")
	_run_007()
	_run_008()
	_run_009()
	_run_010()
	_run_weapon_block(11)
	_run_weapon_block(12)
	_run_013()
	_run_016()
	_run_017()
	_run_015()
	_run_014()
	_run_018()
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
	_assert.check(msg.begins_with("Faltan componentes para LA HALVIN-GUN"),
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


# --- Ayudantes para los casos 007–012 ---------------------------

func _spawn(block: int) -> Node:
	var ps: PackedScene = load("res://scenes/levels/level_%02d.tscn" % block)
	var level: Node = ps.instantiate()
	add_child(level)
	_freeze(level)
	return level


func _despawn(level: Node) -> void:
	remove_child(level)
	level.free()


func _player() -> Node3D:
	return get_tree().get_first_node_in_group("player") as Node3D


func _workshop_station() -> Node3D:
	for s in get_tree().get_nodes_in_group("workshop_stations"):
		if String(s.get("station_kind")) == "workshop":
			return s
	return null


func _in_group(group: String, control_id: String = "") -> Node3D:
	for c in get_tree().get_nodes_in_group(group):
		if control_id == "" or String(c.get("control_id")) == control_id:
			return c
	return null


func _first_pickup() -> Node3D:
	for p in get_tree().get_nodes_in_group("pickups"):
		if not bool(p.get("collected")):
			return p
	return null


## Aparta (y=+80) a todo interactuable de los grupos dados que
## no esté en `keep`, para que el escenario solo tenga en radio
## a los candidatos del caso.
func _isolate(keep: Array, groups: Array) -> void:
	for g in groups:
		for n in get_tree().get_nodes_in_group(String(g)):
			if n is Node3D and not keep.has(n):
				(n as Node3D).global_position += Vector3(0, 80, 0)


func _place_player(at: Vector3) -> void:
	_player().global_position = at + Vector3(0, 0.95, 0)


func _msg(level: Node) -> String:
	var msg_node = level.get_node_or_null("HUD/MessageLabel")
	if msg_node != null:
		return String(msg_node.get("text"))
	return ""


func _station_won(level: Node, tag: String, what: String) -> void:
	_assert.check(_msg(level).begins_with("Faltan componentes para LA HALVIN-GUN"),
		tag + " prioridad: con estación y " + what + " en radio se usa la estación")


# --- 007: controles de señal falsa (mid) ------------------------

func _run_007() -> void:
	var tag := "007"
	# A) Estación + control de señal falsa: gana la estación.
	var level := _spawn(7)
	var station := _workshop_station()
	var ctl := _in_group("wiretap_controls", "feed_west")
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control localizados"):
		_despawn(level)
		return
	_isolate([station, ctl], ["pickups", "workshop_stations", "wiretap_controls"])
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "control de señal falsa")
	_assert.check_eq(int(level.get("_wire_sys").get("false_feeds_used")), 0,
		tag + " prioridad: la señal falsa NO se usó con la estación en radio")
	_despawn(level)
	# B) Solo el control: se usa.
	level = _spawn(7)
	ctl = _in_group("wiretap_controls", "feed_west")
	_isolate([ctl], ["pickups", "workshop_stations", "wiretap_controls"])
	_place_player(ctl.global_position)
	level.call("_try_interact")
	_assert.check_eq(int(level.get("_wire_sys").get("false_feeds_used")), 1,
		tag + " prioridad: con solo el control en radio se usa el control")
	_despawn(level)


# --- 008: la GHOST en el suelo (mid) ----------------------------

func _run_008() -> void:
	var tag := "008"
	# A) Estación + GHOST: gana la estación, la GHOST no se recoge.
	var level := _spawn(8)
	var station := _workshop_station()
	var ghost := _in_group("ghost_pickup")
	if not _assert.check(station != null and ghost != null,
			tag + " prioridad: estación y GHOST localizadas"):
		_despawn(level)
		return
	_isolate([station, ghost], ["pickups", "workshop_stations", "ghost_pickup"])
	ghost.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "GHOST")
	_assert.check(not bool(ghost.get("collected")),
		tag + " prioridad: la GHOST NO se recogió con la estación en radio")
	_despawn(level)
	# B) Solo la GHOST: se recoge.
	level = _spawn(8)
	ghost = _in_group("ghost_pickup")
	_isolate([ghost], ["pickups", "workshop_stations", "ghost_pickup"])
	_place_player(ghost.global_position)
	level.call("_try_interact")
	_assert.check(bool(ghost.get("collected")),
		tag + " prioridad: con solo la GHOST en radio se recoge")
	_despawn(level)


# --- 009: GHOST antes que los controles de la cámara (mid) ------

func _run_009() -> void:
	var tag := "009"
	var groups := ["pickups", "workshop_stations", "ghost_pickup", "oil_controls"]
	# A) Estación + control de la cámara: gana la estación.
	var level := _spawn(9)
	var station := _workshop_station()
	var ctl := _in_group("oil_controls", "decoy_west")
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control localizados"):
		_despawn(level)
		return
	_isolate([station, ctl], groups)
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "control de la cámara")
	_assert.check_eq(int(level.get("_oil_sys").get("spikes_planted")), 0,
		tag + " prioridad: el pico falso NO se plantó con la estación en radio")
	_despawn(level)
	# B) Orden interno: GHOST + control a la vez, sin estación:
	# se recoge la GHOST y el control NO se acciona. La escena
	# del 009 NO trae GhostPickup (la GHOST se trae del 008 y
	# el nivel no coloca otra), así que la prueba inyecta uno
	# y lo asigna a _ghost_pickup — la variable que la cadena
	# consulta — igual en el código original y en el migrado.
	level = _spawn(9)
	var ghost := Node3D.new()
	ghost.set_script(load("res://scripts/items/ghost_pickup.gd"))
	level.add_child(ghost)
	ghost.global_position = Vector3(-24, 0, 4)
	level.set("_ghost_pickup", ghost)
	ctl = _in_group("oil_controls", "decoy_west")
	if not _assert.check(ghost != null and ctl != null,
			tag + " prioridad: GHOST y control localizados"):
		_despawn(level)
		return
	_isolate([ghost, ctl], groups)
	ctl.global_position = ghost.global_position + Vector3(1, 0, 0)
	_place_player(ghost.global_position)
	level.call("_try_interact")
	_assert.check(bool(ghost.get("collected")),
		tag + " prioridad: GHOST y control en radio: se recoge la GHOST")
	_assert.check_eq(int(level.get("_oil_sys").get("spikes_planted")), 0,
		tag + " prioridad: el control NO se accionó tras recoger la GHOST")
	_despawn(level)
	# C) Solo el control: se usa.
	level = _spawn(9)
	ctl = _in_group("oil_controls", "decoy_west")
	_isolate([ctl], groups)
	_place_player(ctl.global_position)
	level.call("_try_interact")
	_assert.check_eq(int(level.get("_oil_sys").get("spikes_planted")), 1,
		tag + " prioridad: con solo el control en radio se usa el control")
	_despawn(level)


# --- 010: señuelos de bóveda (mid) -------------------------------

func _run_010() -> void:
	var tag := "010"
	# A) Estación + señuelo de bóveda: gana la estación.
	var level := _spawn(10)
	var station := _workshop_station()
	var ctl := _in_group("vault_controls", "lure_b")
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control localizados"):
		_despawn(level)
		return
	_isolate([station, ctl], ["pickups", "workshop_stations", "vault_controls"])
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "señuelo de bóveda")
	_assert.check_eq(int(level.get("_vault_sys").get("lures_used")), 0,
		tag + " prioridad: el señuelo NO se usó con la estación en radio")
	_despawn(level)
	# B) Solo el señuelo: se usa.
	level = _spawn(10)
	ctl = _in_group("vault_controls", "lure_b")
	_isolate([ctl], ["pickups", "workshop_stations", "vault_controls"])
	_place_player(ctl.global_position)
	level.call("_try_interact")
	_assert.check_eq(int(level.get("_vault_sys").get("lures_used")), 1,
		tag + " prioridad: con solo el control en radio se usa el control")
	_despawn(level)


# --- 013: la PEACEMAKER (after_pickups) + deshielo (mid) -------
## En el 013 la PEACEMAKER va entre los pickups del Arsenal y
## las estaciones (como en 011/012) y los controles de deshielo
## van en mid (tras las estaciones). El control de deshielo solo
## actua con un sector CONGELADO, asi que los casos D/E avanzan
## la oleada del FreezeSystem a ese estado con tick(5.0) antes
## de pulsar E (aviso de 4 s -> sector B congelado).

func _run_013() -> void:
	var tag := "013"
	var groups := ["pickups", "workshop_stations", "peacemaker_pickup", "freeze_controls"]
	# A) Pickup del Arsenal + PEACEMAKER: gana el pickup.
	var level := _spawn(13)
	var pickup := _first_pickup()
	var pm := _in_group("peacemaker_pickup")
	if not _assert.check(pickup != null and pm != null,
			tag + " prioridad: pickup y PEACEMAKER localizados"):
		_despawn(level)
		return
	_isolate([pickup, pm], groups)
	pm.global_position = pickup.global_position + Vector3(1, 0, 0)
	_place_player(pickup.global_position)
	level.call("_try_interact")
	_assert.check(bool(pickup.get("collected")),
		tag + " prioridad: con pickup y PEACEMAKER en radio se recoge el pickup")
	_assert.check(not bool(pm.get("collected")),
		tag + " prioridad: la PEACEMAKER NO se recogió con el pickup en radio")
	_despawn(level)
	# B) PEACEMAKER + estación: gana la PEACEMAKER.
	level = _spawn(13)
	var station := _workshop_station()
	pm = _in_group("peacemaker_pickup")
	if not _assert.check(station != null and pm != null,
			tag + " prioridad: estación y PEACEMAKER localizadas"):
		_despawn(level)
		return
	_isolate([station, pm], groups)
	pm.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con PEACEMAKER y estación en radio se recoge la PEACEMAKER")
	_assert.check(_msg(level).begins_with("PEACEMAKER RECOGIDA"),
		tag + " prioridad: la estación NO se usó con la PEACEMAKER en radio")
	_despawn(level)
	# C) Solo la PEACEMAKER: se recoge.
	level = _spawn(13)
	pm = _in_group("peacemaker_pickup")
	_isolate([pm], groups)
	_place_player(pm.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con solo la PEACEMAKER en radio se recoge")
	_despawn(level)
	# D) Estación + control de deshielo (sector congelado): gana la estación.
	level = _spawn(13)
	station = _workshop_station()
	var ctl := _in_group("freeze_controls", "thaw_west")
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control de deshielo localizados"):
		_despawn(level)
		return
	_isolate([station, ctl], groups)
	level.get("_freeze_sys").call("tick", 5.0)
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "control de deshielo")
	_assert.check_eq(int(level.get("_freeze_sys").get("thaws_used")), 0,
		tag + " prioridad: el deshielo NO se usó con la estación en radio")
	_despawn(level)
	# E) Solo el control de deshielo (sector congelado): se usa.
	level = _spawn(13)
	ctl = _in_group("freeze_controls", "thaw_west")
	_isolate([ctl], groups)
	level.get("_freeze_sys").call("tick", 5.0)
	_place_player(ctl.global_position)
	level.call("_try_interact")
	_assert.check_eq(int(level.get("_freeze_sys").get("thaws_used")), 1,
		tag + " prioridad: con solo el control de deshielo en radio se usa el control")
	_despawn(level)


# --- 016: la PEACEMAKER (after_pickups) + caldera (mid) -------
## En el 016 la PEACEMAKER va entre los pickups del Arsenal y
## las estaciones (como en 011/012/013) y los controles de
## caldera van en mid (tras las estaciones). El control solo
## ventila con calor acumulado, asi que los casos D/E fijan
## el calor del ProofOfWorkSystem en 50 antes de pulsar E
## (ventilacion valida: -35 de calor, vents_used +1).

func _run_016() -> void:
	var tag := "016"
	var groups := ["pickups", "workshop_stations", "peacemaker_pickup", "boiler_controls"]
	# A) Pickup del Arsenal + PEACEMAKER: gana el pickup.
	var level := _spawn(16)
	var pickup := _first_pickup()
	var pm := _in_group("peacemaker_pickup")
	if not _assert.check(pickup != null and pm != null,
			tag + " prioridad: pickup y PEACEMAKER localizados"):
		_despawn(level)
		return
	_isolate([pickup, pm], groups)
	pm.global_position = pickup.global_position + Vector3(1, 0, 0)
	_place_player(pickup.global_position)
	level.call("_try_interact")
	_assert.check(bool(pickup.get("collected")),
		tag + " prioridad: con pickup y PEACEMAKER en radio se recoge el pickup")
	_assert.check(not bool(pm.get("collected")),
		tag + " prioridad: la PEACEMAKER NO se recogió con el pickup en radio")
	_despawn(level)
	# B) PEACEMAKER + estación: gana la PEACEMAKER.
	level = _spawn(16)
	var station := _workshop_station()
	pm = _in_group("peacemaker_pickup")
	if not _assert.check(station != null and pm != null,
			tag + " prioridad: estación y PEACEMAKER localizadas"):
		_despawn(level)
		return
	_isolate([station, pm], groups)
	pm.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con PEACEMAKER y estación en radio se recoge la PEACEMAKER")
	_assert.check(_msg(level).begins_with("PEACEMAKER RECOGIDA"),
		tag + " prioridad: la estación NO se usó con la PEACEMAKER en radio")
	_despawn(level)
	# C) Solo la PEACEMAKER: se recoge.
	level = _spawn(16)
	pm = _in_group("peacemaker_pickup")
	_isolate([pm], groups)
	_place_player(pm.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con solo la PEACEMAKER en radio se recoge")
	_despawn(level)
	# D) Estación + control de caldera (con calor): gana la estación.
	level = _spawn(16)
	station = _workshop_station()
	var ctl := _in_group("boiler_controls", "vent_west")
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control de caldera localizados"):
		_despawn(level)
		return
	_isolate([station, ctl], groups)
	level.get("_pow_sys").set("heat", 50.0)
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "control de caldera")
	_assert.check_eq(int(level.get("_pow_sys").get("vents_used")), 0,
		tag + " prioridad: la ventilación NO se usó con la estación en radio")
	_despawn(level)
	# E) Solo el control de caldera (con calor): se usa.
	level = _spawn(16)
	ctl = _in_group("boiler_controls", "vent_west")
	_isolate([ctl], groups)
	level.get("_pow_sys").set("heat", 50.0)
	_place_player(ctl.global_position)
	level.call("_try_interact")
	_assert.check_eq(int(level.get("_pow_sys").get("vents_used")), 1,
		tag + " prioridad: con solo el control de caldera en radio se usa el control")
	_despawn(level)


# --- 017: la PEACEMAKER (after_pickups) + espejo (mid) -------
## En el 017 la PEACEMAKER va entre los pickups del Arsenal y
## las estaciones (como en 011/012/013/016) y los controles de
## espejo van en mid (tras las estaciones). El control de
## anulación (mirror_west, kind override) actúa de inmediato:
## overrides_used pasa a 1 al usarlo.

func _run_017() -> void:
	var tag := "017"
	var groups := ["pickups", "workshop_stations", "peacemaker_pickup", "mirror_controls"]
	# A) Pickup del Arsenal + PEACEMAKER: gana el pickup.
	var level := _spawn(17)
	var pickup := _first_pickup()
	var pm := _in_group("peacemaker_pickup")
	if not _assert.check(pickup != null and pm != null,
			tag + " prioridad: pickup y PEACEMAKER localizados"):
		_despawn(level)
		return
	_isolate([pickup, pm], groups)
	pm.global_position = pickup.global_position + Vector3(1, 0, 0)
	_place_player(pickup.global_position)
	level.call("_try_interact")
	_assert.check(bool(pickup.get("collected")),
		tag + " prioridad: con pickup y PEACEMAKER en radio se recoge el pickup")
	_assert.check(not bool(pm.get("collected")),
		tag + " prioridad: la PEACEMAKER NO se recogió con el pickup en radio")
	_despawn(level)
	# B) PEACEMAKER + estación: gana la PEACEMAKER.
	level = _spawn(17)
	var station := _workshop_station()
	pm = _in_group("peacemaker_pickup")
	if not _assert.check(station != null and pm != null,
			tag + " prioridad: estación y PEACEMAKER localizadas"):
		_despawn(level)
		return
	_isolate([station, pm], groups)
	pm.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con PEACEMAKER y estación en radio se recoge la PEACEMAKER")
	_assert.check(_msg(level).begins_with("PEACEMAKER RECOGIDA"),
		tag + " prioridad: la estación NO se usó con la PEACEMAKER en radio")
	_despawn(level)
	# C) Solo la PEACEMAKER: se recoge.
	level = _spawn(17)
	pm = _in_group("peacemaker_pickup")
	_isolate([pm], groups)
	_place_player(pm.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con solo la PEACEMAKER en radio se recoge")
	_despawn(level)
	# D) Estación + control de espejo: gana la estación.
	level = _spawn(17)
	station = _workshop_station()
	var ctl := _in_group("mirror_controls", "mirror_west")
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control de espejo localizados"):
		_despawn(level)
		return
	_isolate([station, ctl], groups)
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "control de espejo")
	_assert.check_eq(int(level.get("_mirror_sys").get("overrides_used")), 0,
		tag + " prioridad: la anulación NO se usó con la estación en radio")
	_despawn(level)
	# E) Solo el control de espejo: se usa.
	level = _spawn(17)
	ctl = _in_group("mirror_controls", "mirror_west")
	_isolate([ctl], groups)
	_place_player(ctl.global_position)
	level.call("_try_interact")
	_assert.check_eq(int(level.get("_mirror_sys").get("overrides_used")), 1,
		tag + " prioridad: con solo el control de espejo en radio se usa el control")
	_despawn(level)


# --- 015: la PEACEMAKER (after_pickups) + libro (mid) -------
## En el 015 la PEACEMAKER va entre los pickups del Arsenal y
## las estaciones (como en 011/012/013/016/017) y los controles
## del gran libro van en mid (tras las estaciones). El control
## de entrada falsa (false_west) actúa de inmediato: escribe
## una entrada falsa en el libro (false_entries_used +1).

func _run_015() -> void:
	var tag := "015"
	var groups := ["pickups", "workshop_stations", "peacemaker_pickup", "ledger_controls"]
	# A) Pickup del Arsenal + PEACEMAKER: gana el pickup.
	var level := _spawn(15)
	var pickup := _first_pickup()
	var pm := _in_group("peacemaker_pickup")
	if not _assert.check(pickup != null and pm != null,
			tag + " prioridad: pickup y PEACEMAKER localizados"):
		_despawn(level)
		return
	_isolate([pickup, pm], groups)
	pm.global_position = pickup.global_position + Vector3(1, 0, 0)
	_place_player(pickup.global_position)
	level.call("_try_interact")
	_assert.check(bool(pickup.get("collected")),
		tag + " prioridad: con pickup y PEACEMAKER en radio se recoge el pickup")
	_assert.check(not bool(pm.get("collected")),
		tag + " prioridad: la PEACEMAKER NO se recogió con el pickup en radio")
	_despawn(level)
	# B) PEACEMAKER + estación: gana la PEACEMAKER.
	level = _spawn(15)
	var station := _workshop_station()
	pm = _in_group("peacemaker_pickup")
	if not _assert.check(station != null and pm != null,
			tag + " prioridad: estación y PEACEMAKER localizadas"):
		_despawn(level)
		return
	_isolate([station, pm], groups)
	pm.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con PEACEMAKER y estación en radio se recoge la PEACEMAKER")
	_assert.check(_msg(level).begins_with("PEACEMAKER RECOGIDA"),
		tag + " prioridad: la estación NO se usó con la PEACEMAKER en radio")
	_despawn(level)
	# C) Solo la PEACEMAKER: se recoge.
	level = _spawn(15)
	pm = _in_group("peacemaker_pickup")
	_isolate([pm], groups)
	_place_player(pm.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con solo la PEACEMAKER en radio se recoge")
	_despawn(level)
	# D) Estación + control del libro: gana la estación.
	level = _spawn(15)
	station = _workshop_station()
	var ctl := _in_group("ledger_controls", "false_west")
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control del libro localizados"):
		_despawn(level)
		return
	_isolate([station, ctl], groups)
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "control del libro")
	_assert.check_eq(int(level.get("_harvest_sys").get("false_entries_used")), 0,
		tag + " prioridad: la entrada falsa NO se escribió con la estación en radio")
	_despawn(level)
	# E) Solo el control del libro: se usa.
	level = _spawn(15)
	ctl = _in_group("ledger_controls", "false_west")
	_isolate([ctl], groups)
	_place_player(ctl.global_position)
	level.call("_try_interact")
	_assert.check_eq(int(level.get("_harvest_sys").get("false_entries_used")), 1,
		tag + " prioridad: con solo el control del libro en radio se usa el control")
	_despawn(level)


# --- 011 y 012: la PEACEMAKER (after_pickups) + control mid -----

func _run_weapon_block(block: int) -> void:
	var tag := "%03d" % block
	var mid_group := "trading_controls" if block == 11 else "boardroom_controls"
	var mid_id := "bell_b" if block == 11 else "summon_panic"
	var sys_var := "_trade_sys" if block == 11 else "_broker_sys"
	var used_prop := "distractions_used" if block == 11 else "summons_used"
	var groups := ["pickups", "workshop_stations", "peacemaker_pickup", mid_group]
	# A) Pickup del Arsenal + PEACEMAKER: gana el pickup.
	var level := _spawn(block)
	var pickup := _first_pickup()
	var pm := _in_group("peacemaker_pickup")
	if not _assert.check(pickup != null and pm != null,
			tag + " prioridad: pickup y PEACEMAKER localizados"):
		_despawn(level)
		return
	_isolate([pickup, pm], groups)
	pm.global_position = pickup.global_position + Vector3(1, 0, 0)
	_place_player(pickup.global_position)
	level.call("_try_interact")
	_assert.check(bool(pickup.get("collected")),
		tag + " prioridad: con pickup y PEACEMAKER en radio se recoge el pickup")
	_assert.check(not bool(pm.get("collected")),
		tag + " prioridad: la PEACEMAKER NO se recogió con el pickup en radio")
	_despawn(level)
	# B) PEACEMAKER + estación: gana la PEACEMAKER.
	level = _spawn(block)
	var station := _workshop_station()
	pm = _in_group("peacemaker_pickup")
	if not _assert.check(station != null and pm != null,
			tag + " prioridad: estación y PEACEMAKER localizadas"):
		_despawn(level)
		return
	_isolate([station, pm], groups)
	pm.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con PEACEMAKER y estación en radio se recoge la PEACEMAKER")
	_assert.check(_msg(level).begins_with("PEACEMAKER RECOGIDA"),
		tag + " prioridad: la estación NO se usó con la PEACEMAKER en radio")
	_despawn(level)
	# C) Solo la PEACEMAKER: se recoge.
	level = _spawn(block)
	pm = _in_group("peacemaker_pickup")
	_isolate([pm], groups)
	_place_player(pm.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con solo la PEACEMAKER en radio se recoge")
	_despawn(level)
	# D) Estación + control propio (mid): gana la estación.
	level = _spawn(block)
	station = _workshop_station()
	var ctl := _in_group(mid_group, mid_id)
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control mid localizados"):
		_despawn(level)
		return
	_isolate([station, ctl], groups)
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "control propio")
	_assert.check_eq(int(level.get(sys_var).get(used_prop)), 0,
		tag + " prioridad: el control propio NO se accionó con la estación en radio")
	_despawn(level)
	# E) Solo el control propio (mid): se usa.
	level = _spawn(block)
	ctl = _in_group(mid_group, mid_id)
	_isolate([ctl], groups)
	_place_player(ctl.global_position)
	level.call("_try_interact")
	_assert.check_eq(int(level.get(sys_var).get(used_prop)), 1,
		tag + " prioridad: con solo el control propio en radio se usa el control")
	_despawn(level)


# --- 014: la PEACEMAKER (after_pickups), sin control mid ---
## En el 014 la PEACEMAKER va entre los pickups del Arsenal y
## las estaciones (como en 011/012/013/015/016/017) y no hay
## control propio en mid: su sistema (CoreSystem) no usa la
## tecla E fuera de los nodos.

func _run_014() -> void:
	var tag := "014"
	var groups := ["pickups", "workshop_stations", "peacemaker_pickup"]
	# A) Pickup del Arsenal + PEACEMAKER: gana el pickup.
	var level := _spawn(14)
	var pickup := _first_pickup()
	var pm := _in_group("peacemaker_pickup")
	if not _assert.check(pickup != null and pm != null,
			tag + " prioridad: pickup y PEACEMAKER localizados"):
		_despawn(level)
		return
	_isolate([pickup, pm], groups)
	pm.global_position = pickup.global_position + Vector3(1, 0, 0)
	_place_player(pickup.global_position)
	level.call("_try_interact")
	_assert.check(bool(pickup.get("collected")),
		tag + " prioridad: con pickup y PEACEMAKER en radio se recoge el pickup")
	_assert.check(not bool(pm.get("collected")),
		tag + " prioridad: la PEACEMAKER NO se recogió con el pickup en radio")
	_despawn(level)
	# B) PEACEMAKER + estación: gana la PEACEMAKER.
	level = _spawn(14)
	var station := _workshop_station()
	pm = _in_group("peacemaker_pickup")
	if not _assert.check(station != null and pm != null,
			tag + " prioridad: estación y PEACEMAKER localizadas"):
		_despawn(level)
		return
	_isolate([station, pm], groups)
	pm.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con PEACEMAKER y estación en radio se recoge la PEACEMAKER")
	_assert.check(_msg(level).begins_with("PEACEMAKER RECOGIDA"),
		tag + " prioridad: la estación NO se usó con la PEACEMAKER en radio")
	_despawn(level)
	# C) Solo la PEACEMAKER: se recoge.
	level = _spawn(14)
	pm = _in_group("peacemaker_pickup")
	_isolate([pm], groups)
	_place_player(pm.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con solo la PEACEMAKER en radio se recoge")
	_despawn(level)


# --- 018: PEACEMAKER y GHOST (after_pickups) + camara (mid) ---
## En el 018 la PEACEMAKER y la GHOST van EN LINEA entre los
## pickups del Arsenal y las estaciones, en ese orden (la
## PEACEMAKER primero), y los controles de la camara de
## decisiones van en mid (tras las estaciones). El control
## de cegado (blind_west) actua de inmediato: channels_blinded
## del DecisionChamberSystem pasa a 1 al usarlo.

func _run_018() -> void:
	var tag := "018"
	var groups := ["pickups", "workshop_stations", "peacemaker_pickup", "ghost_pickup", "decision_controls"]
	# A) Pickup del Arsenal + PEACEMAKER: gana el pickup.
	var level := _spawn(18)
	var pickup := _first_pickup()
	var pm := _in_group("peacemaker_pickup")
	if not _assert.check(pickup != null and pm != null,
			tag + " prioridad: pickup y PEACEMAKER localizados"):
		_despawn(level)
		return
	_isolate([pickup, pm], groups)
	pm.global_position = pickup.global_position + Vector3(1, 0, 0)
	_place_player(pickup.global_position)
	level.call("_try_interact")
	_assert.check(bool(pickup.get("collected")),
		tag + " prioridad: con pickup y PEACEMAKER en radio se recoge el pickup")
	_assert.check(not bool(pm.get("collected")),
		tag + " prioridad: la PEACEMAKER NO se recogió con el pickup en radio")
	_despawn(level)
	# B) PEACEMAKER + estación: gana la PEACEMAKER.
	level = _spawn(18)
	var station := _workshop_station()
	pm = _in_group("peacemaker_pickup")
	if not _assert.check(station != null and pm != null,
			tag + " prioridad: estación y PEACEMAKER localizadas"):
		_despawn(level)
		return
	_isolate([station, pm], groups)
	pm.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con PEACEMAKER y estación en radio se recoge la PEACEMAKER")
	_assert.check(_msg(level).begins_with("PEACEMAKER RECOGIDA"),
		tag + " prioridad: la estación NO se usó con la PEACEMAKER en radio")
	_despawn(level)
	# C) Solo la PEACEMAKER: se recoge.
	level = _spawn(18)
	pm = _in_group("peacemaker_pickup")
	_isolate([pm], groups)
	_place_player(pm.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: con solo la PEACEMAKER en radio se recoge")
	_despawn(level)
	# D) Pickup del Arsenal + GHOST: gana el pickup.
	level = _spawn(18)
	pickup = _first_pickup()
	var gh := _in_group("ghost_pickup")
	if not _assert.check(pickup != null and gh != null,
			tag + " prioridad: pickup y GHOST localizados"):
		_despawn(level)
		return
	_isolate([pickup, gh], groups)
	gh.global_position = pickup.global_position + Vector3(1, 0, 0)
	_place_player(pickup.global_position)
	level.call("_try_interact")
	_assert.check(bool(pickup.get("collected")),
		tag + " prioridad: con pickup y GHOST en radio se recoge el pickup")
	_assert.check(not bool(gh.get("collected")),
		tag + " prioridad: la GHOST NO se recogió con el pickup en radio")
	_despawn(level)
	# E) GHOST + estación: gana la GHOST.
	level = _spawn(18)
	station = _workshop_station()
	gh = _in_group("ghost_pickup")
	if not _assert.check(station != null and gh != null,
			tag + " prioridad: estación y GHOST localizadas"):
		_despawn(level)
		return
	_isolate([station, gh], groups)
	gh.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_assert.check(bool(gh.get("collected")),
		tag + " prioridad: con GHOST y estación en radio se recoge la GHOST")
	_assert.check(_msg(level).begins_with("GHOST RECOGIDA"),
		tag + " prioridad: la estación NO se usó con la GHOST en radio")
	_despawn(level)
	# F) Solo la GHOST: se recoge.
	level = _spawn(18)
	gh = _in_group("ghost_pickup")
	_isolate([gh], groups)
	_place_player(gh.global_position)
	level.call("_try_interact")
	_assert.check(bool(gh.get("collected")),
		tag + " prioridad: con solo la GHOST en radio se recoge")
	_despawn(level)
	# G) Orden interno: PEACEMAKER + GHOST a la vez, sin
	# pickup ni estación: se recoge la PEACEMAKER y la
	# GHOST NO se recoge.
	level = _spawn(18)
	pm = _in_group("peacemaker_pickup")
	gh = _in_group("ghost_pickup")
	if not _assert.check(pm != null and gh != null,
			tag + " prioridad: PEACEMAKER y GHOST localizadas"):
		_despawn(level)
		return
	_isolate([pm, gh], groups)
	gh.global_position = pm.global_position + Vector3(1, 0, 0)
	_place_player(pm.global_position)
	level.call("_try_interact")
	_assert.check(bool(pm.get("collected")),
		tag + " prioridad: PEACEMAKER y GHOST en radio: se recoge la PEACEMAKER")
	_assert.check(not bool(gh.get("collected")),
		tag + " prioridad: la GHOST NO se recogió tras recoger la PEACEMAKER")
	_despawn(level)
	# H) Estación + control de la camara (mid): gana la estación.
	level = _spawn(18)
	station = _workshop_station()
	var ctl := _in_group("decision_controls", "blind_west")
	if not _assert.check(station != null and ctl != null,
			tag + " prioridad: estación y control de la camara localizados"):
		_despawn(level)
		return
	_isolate([station, ctl], groups)
	ctl.global_position = station.global_position + Vector3(1, 0, 0)
	_place_player(station.global_position)
	level.call("_try_interact")
	_station_won(level, tag, "control de la camara")
	_assert.check_eq(int(level.get("_dc_sys").get("channels_blinded")), 0,
		tag + " prioridad: el canal NO se cegó con la estación en radio")
	_despawn(level)
	# I) Solo el control de la camara: se usa (canal cegado).
	level = _spawn(18)
	ctl = _in_group("decision_controls", "blind_west")
	_isolate([ctl], groups)
	_place_player(ctl.global_position)
	level.call("_try_interact")
	_assert.check_eq(int(level.get("_dc_sys").get("channels_blinded")), 1,
		tag + " prioridad: con solo el control de la camara en radio se usa el control")
	_despawn(level)
