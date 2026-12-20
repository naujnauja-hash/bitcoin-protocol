extends Node
## Prueba headless v0.2: instancia el nivel, deja correr la física y verifica:
## patrulla del Banco Central, 3 nodos, el bloque SIN drones
## desplegados (decisión de Sr. Stone, 2026-12-20: los drones
## son el poder de The Watcher y el 001 no despliega ninguno),
## hackeo completable, EMP que gasta carga y desactiva un dron
## en radio, y puerta presente. Las secciones de sistema que
## necesitan un dron por blanco (EMP, Flipper, sonido,
## arsenal) trabajan sobre drones de apoyo que ESTA prueba
## construye en el acto — mismo patrón de fixture que
## test_guardian_rotation —: los sistemas se siguen
## verificando; el despliegue del nivel, ya no.

var _level: Node
var _player: Node3D
var _bank: Node3D
var _t := 0.0
var _bank_start := Vector3.ZERO
var _reported := false
var _assert: TestAssert
var _tp_stage := 0
var _tp_t := 0.0
var _tp_start_pos := Vector3.ZERO

const ScoutScript := preload("res://scripts/drones/scout_drone.gd")


## Dron de apoyo de la suite: un Scout construido por la propia
## prueba (cuerpo del sistema + esfera r=0,45, sin ruta) para
## ejercer los sistemas que lo tienen por blanco. NO es
## despliegue del nivel: el 001 no despliega drones.
func _make_scout_fixture(fixture_name: String, pos: Vector3) -> CharacterBody3D:
	var drone := ScoutScript.new() as CharacterBody3D
	drone.name = fixture_name
	var cs := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = 0.45
	cs.shape = sphere
	drone.add_child(cs)
	var no_points: Array[Node3D] = []
	drone.set("patrol_points", no_points)
	_level.add_child(drone)
	if not drone.is_in_group("electronic_enemies"):
		drone.add_to_group("electronic_enemies")
	drone.global_position = pos
	return drone


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var ps: PackedScene = load("res://scenes/levels/level_01.tscn")
	_level = ps.instantiate()
	add_child(_level)
	_player = get_tree().get_first_node_in_group("player")
	_bank = get_tree().get_first_node_in_group("central_bank")
	_bank_start = _bank.global_position
	print("TEST start bank=", _bank_start, " player=", _player.global_position)


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 6.0 and not _reported:
		_reported = true
		var moved := _bank.global_position.distance_to(_bank_start)
		print("TEST t=6 bank=", _bank.global_position, " moved=", moved,
			" state=", _bank.get("current_state"),
			" player=", _player.global_position)
		var nodes := get_tree().get_nodes_in_group("bitcoin_nodes")
		var drones := get_tree().get_nodes_in_group("electronic_enemies")
		print("TEST nodes=", nodes.size(), " drones=", drones.size())
		# Cinco computadoras (decisión de Sr. Stone, 2026-12-20):
		# el 001 tiene 5 nodos — B/D/F del núcleo y J/I de la
		# cáscara (Archivo y Cisterna).
		_assert.check_eq(nodes.size(), 5, "001 nodos")
		# El bloque NO despliega drones: son el poder de The
		# Watcher (decisión de Sr. Stone, 2026-12-20,
		# DECISION-DRONES-DEL-WATCHER-2026-12-20.md) y el
		# Banquero no los tiene entre sus poderes.
		_assert.check_eq(drones.size(), 0, "001 sin drones desplegados")
		# Las secciones de sistema de abajo (EMP, Flipper,
		# sonido, arsenal) necesitan drones como blanco: la
		# prueba construye dos de apoyo y trabaja sobre ellos.
		_make_scout_fixture("FixtureScoutA", Vector3(0, 2.3, 20))
		_make_scout_fixture("FixtureScoutB", Vector3(4, 2.3, 20))
		drones = get_tree().get_nodes_in_group("electronic_enemies")
		# Hackeo: iniciar y completar el primer nodo.
		if nodes.size() > 0:
			var n = nodes[0]
			n.start_hacking()
			n.set_progress(0.5)
			n.complete_hacking()
			print("TEST node_completed=", n.is_completed(),
				" fragments=", _level.get("fragments_collected"))
			_assert.check(n.is_completed(), "001 nodo completado")
		# EMP: teletransportar un dron junto al jugador y pulsar.
		if drones.size() > 0 and _player:
			var d = drones[0]
			d.global_position = _player.global_position + Vector3(2, 1, 0)
			var emp = _player.get_node_or_null("EMPDevice")
			var ok: bool = emp.activate_emp()
			print("TEST emp_ok=", ok, " charges_left=", emp.get("charges"),
				" drone_disabled=", d.get("disabled"))
			_assert.check(ok, "001 EMP ok")
			_assert.check(bool(d.get("disabled")), "001 dron desactivado por EMP")
		print("TEST exit_portal=", _level.get_node_or_null("ExitPortal") != null)
		_assert.check(_level.get_node_or_null("ExitPortal") != null, "001 portal de salida existe")
		_test_flipper(drones)
		_test_sound_manager(drones)
		_test_threat_director()
		_test_hiding()
		_test_puzzle_integration(nodes)
		_test_puzzles()
		_test_final_code(nodes)
		_test_protocol_loop()
		_test_protocol_loop_phase3()
		_test_chase_rooms()
		_test_arsenal(drones)
		_test_campaign()
		_test_floodgates()
		_test_final_code_custom()
		_test_bank_boss()
		_test_routing_puzzle()
		_test_nonce_and_ascent()
		_test_network_system()
		_test_broadcaster_system()
		_test_wiretap_system()
		_test_uplink_system()
		_test_oil_king_system()
		_test_settlement_vault_system()
		_test_trading_floor_system()
		_test_arms_broker_system()
		_test_freeze_system()
		_test_proof_of_work_system()
		_test_mirror_vault_system()
		_test_decision_chamber_system()
		_tp_begin()
	if _tp_stage > 0:
		_tp_process(delta)


func _tp_begin() -> void:
	# Prototipo de tercera persona: estructura (rig + brazo + modelo),
	# caminar con la cámara, y cámara cerrada al esconderse. El Banco se
	# congela en esta fase para que la medición sea determinista.
	_bank.set_physics_process(false)
	for d in get_tree().get_nodes_in_group("electronic_enemies"):
		(d as Node).set_physics_process(false)
	var spring_arm = _player.get_node_or_null("CameraRig/SpringArm3D")
	var visual = _player.get_node_or_null("Visual")
	var meshes := 0
	if visual:
		meshes = visual.find_children("*", "MeshInstance3D", true, false).size()
	print("TEST tp_rig=", _player.get_node_or_null("CameraRig") != null,
		" spring=", spring_arm != null, " visual=", visual != null,
		" meshes=", meshes,
		" spring_len=", spring_arm.get("spring_length") if spring_arm else -1.0)
	_assert.check(spring_arm != null, "001 rig tercera persona")
	_assert.check(visual != null, "001 visual del jugador")
	_player.global_position = Vector3(0, 0.95, 29)
	_tp_start_pos = _player.global_position
	Input.action_press("move_forward")
	_tp_stage = 1
	_tp_t = 0.0


func _tp_process(delta: float) -> void:
	_tp_t += delta
	match _tp_stage:
		1:
			if _tp_t >= 0.7:
				Input.action_release("move_forward")
				var visual = _player.get_node_or_null("Visual")
				var moved := Vector2(
					_player.global_position.x - _tp_start_pos.x,
					_player.global_position.z - _tp_start_pos.z).length()
				print("TEST tp_walk_moved=", snappedf(moved, 0.01),
					" phase=", snappedf(float(visual.get("phase")), 0.01) if visual else -1.0,
					" facing=", snappedf(float(_player.get("_facing")), 0.01))
				var locker = null
				for s in get_tree().get_nodes_in_group("hiding_spots"):
					if String(s.get("spot_type")) == "locker":
						locker = s
						break
				_player.global_position = locker.global_position + Vector3(0, 0.95, 1.0)
				_level._try_interact()
				_tp_stage = 2
				_tp_t = 0.0
		2:
			if _tp_t >= 1.4:
				var spring_arm = _player.get_node_or_null("CameraRig/SpringArm3D")
				var visual = _player.get_node_or_null("Visual")
				print("TEST tp_hiding_close=", _player.get("camera_close_active"),
					" spring_len=", snappedf(float(spring_arm.get("spring_length")), 0.01) if spring_arm else -1.0,
					" visual_visible=", visual.visible if visual else false)
				_level._try_interact()  # salir del escondite
				_tp_stage = 3
				_tp_t = 0.0
		3:
			if _tp_t >= 1.2:
				print("TEST tp_after_exit_close=", _player.get("camera_close_active"),
					" hiding=", _player.get("is_hiding"))
				_assert.check(not bool(_player.get("is_hiding")), "001 fuera del escondite al final")
				_assert.finish()


func _test_protocol_loop() -> void:
	# Protocol Loop (GDD §3I) fases 1+2: puertas de persecución (cierre,
	# bloqueo electrónico, forzado por el Banco con retardo), ventanas
	# saltables con coste y resistencia anti-loop.
	var doors := get_tree().get_nodes_in_group("chase_doors")
	var wins := get_tree().get_nodes_in_group("vault_windows")
	print("TEST loop_doors=", doors.size(), " windows=", wins.size())
	if doors.is_empty() or wins.is_empty():
		return
	var door = doors[0]
	print("TEST loop_door_starts_open=", not bool(door.get("is_closed")))
	# Cierre y reapertura por interacción del nivel.
	_player.global_position = door.global_position + Vector3(0, 0.95, 2.4)
	_level._try_interact()
	print("TEST loop_door_closed_by_player=", door.get("is_closed"))
	_level._try_interact()
	print("TEST loop_door_reopened=", not bool(door.get("is_closed")))
	# Bloqueo electrónico: cerrada y bloqueada, el jugador no la abre.
	door.set_closed(true)
	door.lock_for(5.0)
	print("TEST loop_door_locked_toggle=", door.toggle(),
		" still_closed=", door.get("is_closed"), " locked=", door.is_locked())
	door.set("lock_remaining", 0.0)
	# El Banco la fuerza tras su retardo (nunca bloqueo permanente).
	door.set("bank_force_delay", 0.5)
	door.set("_bank_timer", 0.4)
	_bank.global_position = door.global_position + Vector3(0, 0, 1.5)
	door._physics_process(0.2)
	print("TEST loop_door_forced_open=", not bool(door.get("is_closed")))
	door.set("bank_force_delay", 3.0)
	# Ventana: cruzar por el nivel deja al jugador al otro lado (z
	# pasa de sur a norte de la columnata) y cobra resistencia.
	_player.set("stamina", 100.0)
	_player.set("is_exhausted", false)
	var win = wins[0]
	_player.global_position = Vector3(win.global_position.x, 0.95, win.global_position.z + 2.2)
	_level._try_interact()
	print("TEST loop_vault_crossed=", _player.global_position.z < win.global_position.z - 2.0,
		" player_z=", snappedf(_player.global_position.z, 0.01),
		" stamina_after=", snappedf(float(_player.get("stamina")), 0.01))
	# Resistencia: un pago que vacía la reserva agota; no se puede
	# correr agotado y la recuperación exige el umbral mínimo.
	_player.set("stamina", 10.0)
	_player.spend_stamina(15.0)
	print("TEST loop_stamina_spent=", snappedf(float(_player.get("stamina")), 0.01),
		" exhausted=", _player.get("is_exhausted"))
	_player.set("stamina", 100.0)
	_player.set("is_exhausted", false)


func _test_protocol_loop_phase3() -> void:
	# Protocol Loop fase 3 (GDD §3I): el Director aprende ventana
	# repetida -> intercepción, puerta repetida -> bloqueo electrónico
	# (aplicado por el nivel) y escondite tras persecución -> inspección.
	var director = _level.get_node_or_null("ThreatDirector")
	if director == null:
		print("TEST loop3_director_missing=true")
		return
	director.reset_stats()
	director.set("current_level", 3)  # tope 3 para ver las tres a la vez
	print("TEST loop3_positions_windows=", director.get("window_positions").size(),
		" doors=", director.get("door_positions").size())
	director.register_vault("ventana_oeste_z16")
	director.register_vault("ventana_oeste_z16")
	for i in 3:
		director.register_door_use("puerta_oeste_z16")
	var m: Dictionary = director.evaluate_adaptations()
	print("TEST loop3_active=", director.active_list())
	print("TEST loop3_intercept=", m.get("has_intercept"), " window=", m.get("intercept_window_id"),
		" pos=", m.get("intercept_position"))
	print("TEST loop3_lock=", m.get("has_lock"), " door=", m.get("lock_door_id"))
	# El Banco recibe la intercepción (Tarea 3, Fase 1.5): decide
	# SOLO con last_known_position. Jugador cerca de la ventana pero
	# NO percibido (última conocida lejos) -> NO intercepta.
	_bank.apply_director_modifiers(m)
	_player.global_position = Vector3(-20, 0.95, -14)
	_bank.set("last_known_position", Vector3(0, 0.95, 29))
	print("TEST loop3_bank_no_intercept_sin_percepcion=",
		_bank.get_chase_target().distance_to(_bank.get("last_known_position")) < 0.01)
	_assert.check(_bank.get_chase_target().distance_to(_bank.get("last_known_position")) < 0.01,
		"001 Banco no intercepta sin percepción")
	# Percibido cerca de la ventana aprendida -> SÍ intercepta: su
	# objetivo de persecución es la salida registrada por el nivel.
	_bank.set("last_known_position", Vector3(-20, 0.95, -14))
	print("TEST loop3_bank_intercept=", _bank.has_intercept_target(),
		" chase_target=", _bank.get_chase_target(),
		" is_intercept=", _bank.get_chase_target().distance_to(Vector3(m.get("intercept_position"))) < 0.01)
	_assert.check(_bank.get_chase_target().distance_to(Vector3(m.get("intercept_position"))) < 0.01,
		"001 Banco intercepta con percepción cerca de ventana")
	_player.global_position = Vector3(0, 0.95, 29)
	_bank.set("last_known_position", Vector3(0, 0.95, 29))
	print("TEST loop3_chase_far_target_is_last_known=",
		_bank.get_chase_target().distance_to(_bank.get("last_known_position")) < 0.01)
	# El nivel aplica el bloqueo: la puerta aprendida queda bloqueada.
	var door = null
	for d in get_tree().get_nodes_in_group("chase_doors"):
		if String(d.get("door_id")) == "puerta_oeste_z16":
			door = d
	door.set_closed(true)
	door.set("lock_remaining", 0.0)
	_level._apply_director()
	print("TEST loop3_door_locked_by_level=", door.is_locked(),
		" remaining=", snappedf(float(door.get("lock_remaining")), 0.01))
	door.set("lock_remaining", 0.0)
	door.set_closed(false)
	# Escondite tras persecución: patrón propio, con inspección.
	director.reset_stats()
	director.set("current_level", 3)
	director.register_hiding("armario_oeste_c", 5.0)
	director.register_hide_after_chase("armario_oeste_c")
	director.register_hide_after_chase("armario_oeste_c")
	var pm: Dictionary = director.evaluate_adaptations()
	print("TEST loop3_postchase_active=", director.active_list(),
		" inspect=", pm.get("has_inspect"), " spot=", pm.get("inspect_spot_id"))
	# Tope intacto: en nivel 1 sigue habiendo como máximo 1 adaptación.
	director.reset_stats()
	director.set("current_level", 1)
	director.register_vault("ventana_oeste_z16")
	director.register_vault("ventana_oeste_z16")
	for i in 3:
		director.register_door_use("puerta_oeste_z16")
	director.evaluate_adaptations()
	print("TEST loop3_cap_level1=", director.active_list().size())
	director.reset_stats()
	director.set("current_level", 1)
	_bank.apply_director_modifiers(director.evaluate_adaptations())


func _test_arsenal(drones: Array) -> void:
	# Arsenal (GDD §3J): componentes -> taller -> basura -> procesador
	# -> SCRAP FUEL -> carga de 3 s -> cadena -> descarga que
	# incapacita sin tocar al Banco Central; interrupción a mitad de
	# carga; y las armas de hallazgo (GHOST/PEACEMAKER) como sistema.
	var frank = _player.get_node_or_null("Frankenstein")
	print("TEST arsenal_frank=", frank != null,
		" pickups=", get_tree().get_nodes_in_group("pickups").size(),
		" stations=", get_tree().get_nodes_in_group("workshop_stations").size())
	if frank == null:
		return
	# Recoger los 5 componentes y las 3 pilas de basura por el nivel.
	for p in get_tree().get_nodes_in_group("pickups"):
		_player.global_position = p.global_position + Vector3(0, 0.95, 0.5)
		_level._try_interact()
	print("TEST arsenal_components=", frank.components_collected(),
		" scrap=", frank.get("scrap_carried"),
		" all=", frank.has_all_components())
	_assert.check(frank.has_all_components(), "001 Frankenstein componentes completos")
	# Taller (oeste): ensamblar. Procesador (este): 6 restos -> 3 fuel.
	for s in get_tree().get_nodes_in_group("workshop_stations"):
		_player.global_position = s.global_position + Vector3(0, 0.95, 0.5)
		_level._try_interact()
	print("TEST arsenal_assembled=", frank.get("is_assembled"),
		" fuel=", frank.get("scrap_fuel"), " scrap_left=", frank.get("scrap_carried"))
	_assert.check(bool(frank.get("is_assembled")), "001 Frankenstein ensamblado")
	# Carga completa con un dron en rango: cadena de 1 y descarga.
	# (La prueba de Flipper destruyó drones[0]: se revive aquí como
	# blanco de prácticas, solo dentro de la suite.)
	var d0 = drones[0]
	d0.set("destroyed", false)
	d0.set("disabled", false)
	if not d0.is_in_group("electronic_enemies"):
		d0.add_to_group("electronic_enemies")
	d0.global_position = _player.global_position + Vector3(3, 1, 0)
	var fuel_before: int = frank.get("scrap_fuel")
	print("TEST arsenal_charge_start=", frank.start_charge(),
		" player_vulnerable=", _player.get("is_charging_weapon"))
	frank._physics_process(3.0)
	print("TEST arsenal_charge_full=", snappedf(float(frank.get("charge_fraction")), 0.01),
		" chain=", frank.chain_ids())
	var hit: Array = frank.release_charge()
	print("TEST arsenal_discharge_targets=", hit.size(),
		" drone_incapacitated=", d0.get("incapacitated"),
		" fuel_spent=", fuel_before - int(frank.get("scrap_fuel")),
		" bank_in_cb_group=", _bank.is_in_group("central_bank"))
	_assert.check(bool(d0.get("incapacitated")), "001 descarga Frankenstein incapacita dron")
	# Interrupción a mitad de carga: se pierde la mitad de la energía.
	frank.start_charge()
	frank._physics_process(1.5)
	var kept: float = frank.interrupt_charge()
	print("TEST arsenal_interrupt_kept=", snappedf(kept, 0.01),
		" charging=", frank.get("is_charging"))
	frank.set("charge_fraction", 0.0)
	# Armas de hallazgo: GHOST dispara e incapacita; PEACEMAKER, 2 tiros.
	var fw = Node3D.new()
	fw.set_script(load("res://scripts/items/found_weapon.gd"))
	_level.add_child(fw)
	fw.global_position = _player.global_position
	var d1 = drones[1]
	d1.set("disabled", false)
	d1.global_position = _player.global_position + Vector3(-3, 1, 0)
	fw.setup("ghost", 6)
	var ghost_hit = fw.fire()
	print("TEST arsenal_ghost_hit=", ghost_hit == d1,
		" incapacitated=", d1.get("incapacitated"),
		" ammo=", fw.get("ammo_in_chamber"), " noise=", fw.noise_profile())
	fw.setup("peacemaker", 2)
	print("TEST arsenal_peacemaker_capacity=", fw.get("ammo_in_chamber"),
		" noise=", fw.noise_profile(),
		" director_weapon_uses=", _level.get_node_or_null("ThreatDirector").get("weapon_uses"))
	fw.queue_free()


func _test_campaign() -> void:
	# Marco de campaña (GDD §5, §6, §3K): datos de los 21 bloques,
	# progresión secuencial, killers y pilares, Flipper entre bloques,
	# fragmentos de Satoshi, la cadena del menú y persistencia.
	print("TEST camp_blocks=", Campaign.TOTAL_BLOCKS,
		" killer_blocks=", Campaign.killer_blocks(),
		" titles=", Campaign.block_info(1)["title"], "/",
		Campaign.block_info(9)["title"], "/", Campaign.block_info(21)["title"])
	_assert.check_eq(Campaign.TOTAL_BLOCKS, 21, "001 campaña 21 bloques")
	var act_sizes := []
	for act in [1, 2, 3, 4, 5]:
		act_sizes.append(int(Campaign.ACTS[act]["last"]) - int(Campaign.ACTS[act]["first"]) + 1)
	print("TEST camp_act_sizes=", act_sizes,
		" ch18=", Campaign.chapter_for_block(18), " ch21=", Campaign.chapter_for_block(21),
		" nodes1=", Campaign.node_count_for_block(1),
		" nodes5=", Campaign.node_count_for_block(5),
		" nodes14=", Campaign.node_count_for_block(14),
		" tier1=", Campaign.tier_for_block(1), " tier21=", Campaign.tier_for_block(21),
		" killers18=", Campaign.block_info(18)["killers"].size())
	var c := Campaign.new()
	print("TEST camp_start_current=", c.current_block(),
		" unlocked1=", c.is_unlocked(1), " unlocked2=", c.is_unlocked(2),
		" locked_complete=", c.complete_block(5)["newly_completed"])
	var r1: Dictionary = c.complete_block(1)
	print("TEST camp_complete1=", r1["newly_completed"], " next=", r1["next_block"],
		" unlocked2=", c.is_unlocked(2))
	c.complete_block(2)
	c.complete_block(3)
	var r4: Dictionary = c.complete_block(4)
	print("TEST camp_act1_done=", r4["act_completed"], " satoshi=", r4["satoshi_fragments"])
	# Killers: el BANK BOSS cae y WHO KNOWS WHO pierde la banca;
	# el 018 exige a sus dos figuras.
	print("TEST camp_pillar_bank=", c.defeat_killer("bank_boss"),
		" again='", c.defeat_killer("bank_boss"), "'",
		" lost=", c.pillars_lost(), " remaining=", c.pillars_remaining())
	c.defeat_killer("technocrat")
	print("TEST camp_018_half=", c.block_killers_defeated(18))
	c.defeat_killer("president")
	print("TEST camp_018_done=", c.block_killers_defeated(18),
		" lost=", c.pillars_lost())
	# Flipper entre bloques: usado en el 1, vuelve en el 3.
	var f := Campaign.new()
	print("TEST camp_flipper_fresh=", f.flipper_available(1))
	f.record_flipper_use(1)
	print("TEST camp_flipper_b2=", f.flipper_available(2),
		" b3=", f.flipper_available(3), " next=", f.flipper_next_available_block())
	# Cadena del menú (§6): 21 entradas, el 001 en curso, sellos de jefe.
	var chain: Array = f.chain_entries()
	print("TEST camp_chain=", chain.size(),
		" first=", chain[0]["state"], " second=", chain[1]["state"],
		" sealed3=", chain[2]["killer_sealed"], " sealed21=", chain[20]["killer_sealed"])
	# Persistencia: ida y vuelta por JSON en memoria y en archivo.
	var p := Campaign.new()
	p.complete_block(1)
	p.complete_block(2)
	p.defeat_killer("bank_boss")
	p.record_flipper_use(2)
	var q := Campaign.new()
	q.deserialize(p.serialize())
	print("TEST camp_roundtrip=", q.completed_count(), " current=", q.current_block(),
		" killer=", q.is_killer_defeated("bank_boss"),
		" flipper_next=", q.flipper_next_available_block())
	var path := "user://campaign_test.json"
	print("TEST camp_save=", p.save_to(path), " load=", q.load_from(path),
		" loaded_current=", q.current_block())
	DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	# Campaña completa: 21/21, 5 fragmentos y sin bloque en curso.
	var full := Campaign.new()
	for n in range(1, 22):
		full.complete_block(n)
	print("TEST camp_full=", full.campaign_complete, " current=", full.current_block(),
		" satoshi=", full.satoshi_fragments(), " count=", full.completed_count())
	_assert.check(bool(full.campaign_complete), "001 campaña completa 21/21")
	# Integración con el nivel: el Bloque 001 trae su Campaign cargada
	# y el Director queda en el nivel del Acto I.
	var lc = _level.get("_campaign")
	print("TEST camp_level=", lc != null,
		" director_tier=", _level.get_node_or_null("ThreatDirector").get("current_level"),
		" level_current=", lc.current_block() if lc else -1)


func _test_floodgates() -> void:
	# THE FLOODGATES (Bloque 002): lógica pura del agua — estado
	# inicial, sectores, asentamiento por compuertas, drenaje como
	# única salida de agua, acceso al nodo del este y modificadores.
	var fg := FloodgateSystem.new()
	print("TEST flood_initial=", fg.levels, " total=", fg.total_water(),
		" east_accessible=", fg.node_accessible("east"),
		" west_accessible=", fg.node_accessible("west"))
	print("TEST flood_sectors=", FloodgateSystem.sector_at(Vector3(-20, 0, 0)),
		FloodgateSystem.sector_at(Vector3(0, 0, 29)),
		FloodgateSystem.sector_at(Vector3(20, 0, -23)))
	# Sin compuertas abiertas, drenar solo baja el centro: el este
	# sigue inundado (el agua no se mueve sin compuertas).
	fg.drain()
	fg.drain()
	print("TEST flood_closed_drain=", fg.levels, " east=", fg.water_level("east"))
	# Solución de referencia: abrir ambas compuertas y drenar 4
	# veces deja el este en 1 y el nodo alcanzable.
	var sol := FloodgateSystem.new()
	sol.toggle_gate("gate_west")
	sol.toggle_gate("gate_east")
	for i in 4:
		sol.drain()
	print("TEST flood_solution=", sol.levels, " drained=", sol.total_drained,
		" east_accessible=", sol.node_accessible("east"),
		" total=", sol.total_water())
	# Conservación: abrir/cerrar compuertas nunca crea ni destruye
	# agua; solo el drenaje la reduce (1 por uso efectivo).
	var cons := FloodgateSystem.new()
	var t0: int = cons.total_water()
	cons.toggle_gate("gate_east")
	cons.toggle_gate("gate_east")
	cons.toggle_gate("gate_west")
	print("TEST flood_conservation=", cons.total_water() == t0,
		" after_drain=", cons.drain() and cons.total_water() == t0 - 1)
	# Modificadores: más agua = jugador más lento y más ruidoso, el
	# Banco también se frena, y una compuerta abierta da cobertura.
	var deep := FloodgateSystem.new()
	print("TEST flood_mods_east=", deep.player_speed_mult("east"),
		" noise=", deep.player_noise_bonus("east"),
		" bank=", deep.bank_speed_mult("east"),
		" cover_closed=", deep.machinery_cover("east"))
	deep.toggle_gate("gate_east")
	print("TEST flood_cover_open=", deep.machinery_cover("east"),
		" dry_speed=", FloodgateSystem.new().player_speed_mult("west"))


func _test_final_code_custom() -> void:
	# Código final por bloque: el Bloque 002 reconstruye 4D-B7-1E con
	# las mismas reglas (error deshace el último, orden canónico).
	var fp := FinalCodePuzzle.create_with_fragments(31337, ["4D", "B7", "1E"])
	print("TEST final2_options=", fp.options.size(), " full=", fp.full_code_str())
	var last: Dictionary = {}
	for frag in ["4D", "B7", "1E"]:
		for i in fp.options.size():
			if String(fp.options[i]["id"]) == frag:
				last = fp.choose(i)
	print("TEST final2_solved=", last.get("solved"), " code=", fp.code_so_far())
	var fp2 := FinalCodePuzzle.create_with_fragments(31337, ["4D", "B7", "1E"])
	var wrong := -1
	for i in fp2.options.size():
		if String(fp2.options[i]["id"]) != "4D":
			wrong = i
			break
	print("TEST final2_wrong_ok=", fp2.choose(wrong)["ok"], " failed=", fp2.failed_attempts)


func _test_bank_boss() -> void:
	# THE BANK BOSS (Bloque 003, GDD §3K): trazas con retardo (nunca
	# la posicion magica), senuelo prioritario, tormenta con 3 trazas
	# en un pasillo, barricadas, indice reordenado (x0.7) y sellado
	# ambiental en la boveda con su pilar.
	var bs := BankBossSystem.new()
	print("TEST boss_aisles=", BankBossSystem.aisle_at(Vector3(-20, 0, 0)),
		BankBossSystem.aisle_at(Vector3(0, 0, 0)),
		BankBossSystem.aisle_at(Vector3(20, 0, -22)),
		" vault_center_in=", BankBossSystem.is_in_vault(BankBossSystem.vault_center()),
		" spawn_in_vault=", BankBossSystem.is_in_vault(Vector3(0, 0, 29)))
	print("TEST boss_no_target=", bs.boss_target()["has_target"])
	bs.register_trace("west", Vector3(-20, 0, -8))
	bs.register_shelf_touch("west", Vector3(-19, 0, -8))
	print("TEST boss_trace_target=", bs.boss_target()["source"],
		" pos=", bs.boss_target()["position"], " shelves=", bs.shelves_touched)
	bs.place_decoy(BankBossSystem.vault_center())
	print("TEST boss_decoy_wins=", bs.boss_target()["source"],
		" in_vault=", BankBossSystem.is_in_vault(bs.boss_target()["position"]))
	bs.clear_decoy()
	bs.register_trace("west", Vector3(-18, 0, -8))
	print("TEST boss_storm_should=", bs.should_trigger_storm(),
		" triggered=", bs.trigger_storm(), " vision=", bs.vision_factor(),
		" barricade=", bs.raise_barricade("barricade_west"),
		" closed=", bs.is_barricade_closed("barricade_west"),
		" cleared=", bs.clear_barricade("barricade_west"))
	bs.tick(99.0)
	print("TEST boss_storm_expired=", not bs.storm_active)
	# Sin indice no hay sello ni con el jefe dentro de la boveda.
	print("TEST boss_seal_no_index='", bs.seal_vault(BankBossSystem.vault_center()), "'")
	bs.set_nodes_completed(3)
	print("TEST boss_seal_outside='", bs.seal_vault(Vector3(0, 0, 0)), "'",
		" speed_mult=", bs.boss_speed_mult(),
		" seal='", bs.seal_vault(BankBossSystem.vault_center()), "'",
		" defeated=", bs.defeated, " again='", bs.seal_vault(BankBossSystem.vault_center()), "'")


func _test_routing_puzzle() -> void:
	# Transaction Routing (Bloque 003): seguir ORIGEN->A->B->C->SALIDA
	# resolviendo por la cadena de saltos R1..R4; un error deshace.
	var rp := NodePuzzle.create("transaction_routing", 903)
	print("TEST routing_type=", rp.puzzle_type, " options=", rp.options.size(),
		" title_has=", rp.title().contains("ROUTING"))
	var wrong := -1
	for i in rp.options.size():
		if String(rp.options[i]["id"]) != "R1":
			wrong = i
			break
	print("TEST routing_wrong_ok=", rp.choose(wrong)["ok"])
	var last2: Dictionary = {}
	for hop in ["R1", "R2", "R3", "R4"]:
		for i in rp.options.size():
			if String(rp.options[i]["id"]) == hop:
				last2 = rp.choose(i)
	print("TEST routing_solved=", last2.get("solved"), " progress=", rp.progress())


func _test_chase_rooms() -> void:
	# Protocol Loop fase 4 (GDD §3I): habitaciones diferenciadas —
	# perfiles por zona, tres estilos, modificadores reales aplicados
	# por el nivel al jugador y al Banco, y geometría nueva (zonas
	# oscuras en C/E y maquinaria de loop en G).
	var CR = load("res://scripts/levels/chase_rooms.gd")
	var styles := {}
	for zid in ["A", "B", "C", "D", "E", "F", "G"]:
		styles[zid] = CR.style_for_zone(zid)
	print("TEST rooms_styles=", styles, " distinct=", CR.distinct_styles().size())
	var stealth: Dictionary = CR.profile_for_zone("C")
	var loop_g: Dictionary = CR.profile_for_zone("G")
	var env_a: Dictionary = CR.profile_for_zone("A")
	print("TEST rooms_stealth_bonus=", stealth["concealment_bonus"],
		" loop_regen=", loop_g["stamina_regen_mult"],
		" env_bank_speed=", env_a["bank_speed_mult"],
		" stealth_gt_loop_bonus=", float(stealth["concealment_bonus"]) > float(loop_g["concealment_bonus"]),
		" a_slows_bank=", float(env_a["bank_speed_mult"]) < float(loop_g["bank_speed_mult"]))
	# Aplicación por el nivel: jugador en C (sigilo), Banco en A (entorno).
	_player.global_position = Vector3(-24, 0.95, 8)
	_bank.global_position = Vector3(0, 0.05, 29)
	_level._apply_chase_rooms()
	print("TEST rooms_player_bonus=", _player.get("room_concealment_bonus"),
		" regen=", _player.get("room_stamina_regen_mult"),
		" bank_speed=", _bank.get("room_speed_multiplier"),
		" bank_view=", _bank.get("room_view_multiplier"),
		" bank_zone=", _level.get("_bank_zone"))
	# Ocultación efectiva: agachado en sala de sigilo suma el bono;
	# corriendo lo pierde.
	_player.set("is_crouching", true)
	_player.set("is_running", false)
	print("TEST rooms_conceal_crouch=", snappedf(_player.effective_concealment(), 0.01))
	_player.set("is_running", true)
	print("TEST rooms_conceal_running=", snappedf(_player.effective_concealment(), 0.01))
	_player.set("is_crouching", false)
	_player.set("is_running", false)
	# Jugador en G: regeneración de looping.
	_player.global_position = Vector3(0, 0.95, 0)
	_level._apply_chase_rooms()
	print("TEST rooms_player_g_regen=", _player.get("room_stamina_regen_mult"))
	# Geometría fase 4: zonas oscuras y maquinaria de loop presentes.
	var dark := 0
	for s in get_tree().get_nodes_in_group("hiding_spots"):
		if String(s.get("spot_type")) == "dark_zone":
			dark += 1
	print("TEST rooms_dark_zones=", dark,
		" loop_machinery=", _level.get_node_or_null("LoopMachineryG") != null,
		" spots_total=", get_tree().get_nodes_in_group("hiding_spots").size())
	# Restaurar modificadores neutros del Banco para el resto de la suite.
	_bank.global_position = Vector3(0, 0.05, -22)
	_level._apply_chase_rooms()


func _test_flipper(drones: Array) -> void:
	# Flipper (GDD §3E): dominar el dron cercano, límite de campaña y aliado.
	var flipper = _player.get_node_or_null("FlipperDevice")
	if flipper == null or drones.size() < 2:
		print("TEST flipper_missing=", flipper == null, " drones=", drones.size())
		return
	print("TEST flipper_can_use_before=", flipper.can_use())
	var ally = drones[0]
	var hostile = drones[1]
	ally.global_position = _player.global_position + Vector3(2, 1, 0)
	var got = flipper.activate_flipper()
	print("TEST flipper_got_ally=", got == ally, " flipped=", ally.get("flipped"),
		" in_enemies=", ally.is_in_group("electronic_enemies"),
		" in_allies=", ally.is_in_group("ally_drones"))
	print("TEST flipper_can_use_after=", flipper.can_use(),
		" next_level=", flipper.next_available_level())
	# EMP del jugador ya no apaga al aliado.
	ally.disable_for(12.0)
	print("TEST flipper_ally_emp_immune=", not bool(ally.get("disabled")))
	# Intercepción: el aliado desactiva al hostil cercano y pierde 1 HP.
	hostile.global_position = ally.global_position + Vector3(2, 0, 0)
	hostile.set("disabled", false)
	var jammed: bool = ally.ally_try_jam()
	print("TEST flipper_jam=", jammed, " hostile_disabled=", hostile.get("disabled"),
		" ally_health=", ally.get("ally_health"))
	# Registro en el Threat Director vía el nivel.
	_level._try_flipper()  # sin disponibilidad: no debe registrar ni dominar
	var director = _level.get_node_or_null("ThreatDirector")
	print("TEST flipper_director_uses=", director.get("flipper_uses") if director else -1)
	if director and director.has_method("register_flipper_use"):
		director.register_flipper_use(String(ally.name))
		print("TEST flipper_director_after=", director.get("flipper_uses"),
			" last=", director.get("flipper_last_drone"))
	# Destrucción: a 0 HP el aliado queda destruido y fuera del grupo aliado.
	ally.damage_ally(99)
	print("TEST flipper_destroyed=", ally.get("destroyed"),
		" in_allies=", ally.is_in_group("ally_drones"),
		" current_ally=", flipper.current_ally())
	_assert.check(bool(ally.get("destroyed")), "001 aliado Flipper destruido")
	# Regla de campaña: nivel 2 sigue bloqueado, nivel 3 lo libera.
	flipper.advance_to_level(2)
	print("TEST flipper_level2_can_use=", flipper.can_use())
	flipper.advance_to_level(3)
	print("TEST flipper_level3_can_use=", flipper.can_use())
	flipper.advance_to_level(1)


func _test_sound_manager(drones: Array) -> void:
	# Sound Manager (GDD §3F) + zonas A–G: zonas por posición, perfiles,
	# propagación por sectores, cobertura de maquinaria y entrega real.
	var sm = _level.get_node_or_null("SoundManager")
	if sm == null:
		print("TEST sound_missing=true")
		return
	var SM = load("res://scripts/audio/sound_manager.gd")
	print("TEST sound_zones=",
		SM.zone_at(Vector3(0, 0, 29)), SM.zone_at(Vector3(-20, 0, -23.5)),
		SM.zone_at(Vector3(-24, 0, 8)), SM.zone_at(Vector3(20, 0, -23.5)),
		SM.zone_at(Vector3(24, 0, 8)), SM.zone_at(Vector3(0, 0, -25)),
		SM.zone_at(Vector3(0, 0, 0)),
		" label=", SM.zone_label(Vector3(-20, 0, -23.5)))
	# Propagación: misma zona > zona vecina > zona lejana (a igual tipo).
	var same: float = SM.effective_intensity("run", Vector3(0, 0, 0), Vector3(3, 0, 0))
	var adj: float = SM.effective_intensity("run", Vector3(0, 0, 0), Vector3(14, 0, 0))
	var far: float = SM.effective_intensity("run", Vector3(0, 0, 0), Vector3(-20, 0, -23))
	print("TEST sound_prop_same=", snappedf(same, 0.01),
		" adj=", snappedf(adj, 0.01), " far=", snappedf(far, 0.01),
		" ordered=", same > adj and adj > far)
	# Cobertura: caminar dentro de la sala F (maquinaria) se oye menos
	# que caminar a la misma distancia en el salón G (sin cobertura).
	var masked: float = SM.effective_intensity("walk", Vector3(0, 0, -25), Vector3(3, 0, -25))
	var clear: float = SM.effective_intensity("walk", Vector3(0, 0, 0), Vector3(3, 0, 0))
	print("TEST sound_masked=", snappedf(masked, 0.01),
		" clear=", snappedf(clear, 0.01), " masking_works=", masked < clear)
	# Chapoteo en A: correr en el corredor inundado supera al de G.
	var splash: float = SM.effective_intensity("run", Vector3(0, 0, 29), Vector3(0, 0, 26))
	var dry: float = SM.effective_intensity("run", Vector3(0, 0, 3), Vector3(0, 0, 0))
	print("TEST sound_splash=", snappedf(splash, 0.01),
		" dry=", snappedf(dry, 0.01), " splash_works=", splash > dry)
	# Fuera de radio no llega nada; la explosión llega mucho más lejos.
	print("TEST sound_walk_out_of_range=",
		SM.effective_intensity("walk", Vector3(0, 0, 0), Vector3(0, 0, 15)),
		" explosion_far=", snappedf(SM.effective_intensity(
			"explosion", Vector3(-20, 0, -23.5), Vector3(20, 0, 10)), 0.01))
	# Entrega real: explosión en NodeB — el Banco investiga el EVENTO y
	# queda registrado en el historial con su zona y sus oyentes.
	_bank.set("current_state", 0)
	_bank.set("suspicion", 0.0)
	var before: int = sm.get("history").size()
	var ev: Dictionary = sm.emit_noise("explosion", Vector3(-20, 0, -23.5))
	print("TEST sound_event_zone=", ev["zone"], " type=", ev["type"],
		" heard_by=", ev["heard_by"],
		" history_grew=", sm.get("history").size() == before + 1,
		" bank_state=", _bank.get("current_state"),
		" bank_last_known=", _bank.get("last_known_position"))
	# Dron: oye un ruido fuerte y guarda su origen para investigarlo.
	if drones.size() > 1:
		var d = drones[1]
		d.set("disabled", false)
		d.hear_sound(Vector3(5, 2.3, 5), 0.8)
		print("TEST sound_drone_target=", d.get_noise_target(),
			" timer_set=", float(d.get("_noise_timer")) > 0.0)
	# Pasos del jugador vía el puente del manager.
	print("TEST sound_steps_walk=", sm.emit_player_noise(0.3, Vector3(0, 0, 0), false),
		" run=", sm.emit_player_noise(0.8, Vector3(0, 0, 0), false),
		" crouch=", sm.emit_player_noise(0.1, Vector3(0, 0, 0), true),
		" silent='", sm.emit_player_noise(0.0, Vector3(0, 0, 0), false), "'",
		" total=", sm.get("total_noises"))


func _test_threat_director() -> void:
	# Threat Director activo (GDD §5): hábitos -> adaptaciones con tope,
	# modificadores aplicados al Banco y expiración por recuperación.
	var director = _level.get_node_or_null("ThreatDirector")
	if director == null:
		print("TEST director_missing=true")
		return
	director.reset_stats()
	director.set("current_level", 3)  # tope 3 para ver varias a la vez
	# Posiciones ya registradas por el nivel en _ready.
	print("TEST director_spots=", director.get("spot_positions").size(),
		" nodes=", director.get("node_positions").size())
	for i in 3:
		director.register_hiding("armario_oeste_c", 5.0)
	director.register_running(65.0)
	director.register_emp_use()
	director.register_emp_use()
	director.register_puzzle_completed("NodeB", 8.0)
	var m: Dictionary = director.evaluate_adaptations()
	var act: Array = director.active_list()
	print("TEST director_active=", act, " count=", act.size())
	print("TEST director_hearing_mult=", m.get("hearing_mult"),
		" drone_view_mult=", m.get("drone_view_mult"),
		" has_inspect=", m.get("has_inspect"), " inspect_spot=", m.get("inspect_spot_id"),
		" has_guard=", m.get("has_guard"), " guard_node=", m.get("guard_node_id"))
	# Aplicación al Banco Central: oye más lejos y su primera búsqueda
	# tras perder el rastro inspecciona el escondite favorito.
	_bank.apply_director_modifiers(m)
	print("TEST director_bank_hearing=", _bank.get("hearing_multiplier"),
		" bank_has_inspect=", _bank.has_inspect_target())
	_bank.set("last_known_position", Vector3(0, 0, 0))
	_bank.player_lost()
	_bank._search(0.016)
	print("TEST director_search_target_is_inspect=",
		_bank.get_search_target().distance_to(Vector3(m.get("inspect_position"))) < 0.01,
		" target=", _bank.get_search_target())
	# Guardia de estación: con solo un nodo hackeado, la única
	# adaptación es vigilar el siguiente probable (NodeB -> NodeD).
	director.reset_stats()
	director.register_puzzle_completed("NodeB", 8.0)
	var gm: Dictionary = director.evaluate_adaptations()
	print("TEST director_guard_only=", director.active_list(),
		" has_guard=", gm.get("has_guard"), " guard_node=", gm.get("guard_node_id"))
	# Tope por nivel: en el nivel 1 solo puede haber 1 adaptación activa.
	director.reset_stats()
	director.set("current_level", 1)
	for i in 3:
		director.register_hiding("armario_oeste_c", 5.0)
	director.register_running(65.0)
	director.register_emp_use()
	director.register_emp_use()
	director.evaluate_adaptations()
	print("TEST director_cap_level1=", director.active_list().size())
	_assert.check_eq(director.active_list().size(), 1, "001 Director tope nivel 1")
	# Recuperación: sin refuerzo, las adaptaciones expiran.
	director.tick(999.0)
	print("TEST director_after_recovery=", director.active_list().size())
	director.set("current_level", 1)
	director.reset_stats()


func _test_hiding() -> void:
	var spots := get_tree().get_nodes_in_group("hiding_spots")
	print("TEST hiding_spots=", spots.size())
	if spots.is_empty():
		return
	var locker = null
	for s in spots:
		if String(s.get("spot_type")) == "locker":
			locker = s
			break
	# Entrar: teletransportar junto al armario y pulsar E vía el nivel.
	_player.global_position = locker.global_position + Vector3(0, 0.95, 1.0)
	_level._try_interact()
	print("TEST hiding_entered=", _player.get("is_hiding"),
		" concealment=", _player.get("hiding_concealment"))
	_assert.check(bool(_player.get("is_hiding")), "001 escondite entrado")
	# Ocultación total: el Banco no puede verlo ni teniéndolo delante.
	_bank.global_position = _player.global_position + Vector3(0, 0, -3.0)
	print("TEST hiding_bank_can_see=", _bank._can_see_player())
	# Salir: E de nuevo, queda fuera y el Threat Director lo registra.
	_level._try_interact()
	var director = _level.get_node_or_null("ThreatDirector")
	print("TEST hiding_exited=", not bool(_player.get("is_hiding")),
		" director_hiding_total=", director.get("hiding_total") if director else -1,
		" director_by_spot=", director.get("hiding_by_spot") if director else {})


func _test_puzzle_integration(nodes: Array) -> void:
	# Nodo libre (el primero ya se completó arriba): teletransportar al
	# jugador, abrir el rompecabezas desde el nivel y resolverlo por la UI.
	var target = null
	for n in nodes:
		if not n.is_completed():
			target = n
			break
	if target == null:
		print("TEST puzzle_integration=no_free_node")
		return
	_player.global_position = target.global_position + Vector3(0, 0.95, 1.5)
	_level._try_interact()
	var pz = _level.get("_puzzle")
	print("TEST puzzle_open=", pz != null, " type=", pz.puzzle_type if pz else "none",
		" panel=", _level.get("_puzzle_panel").visible)
	if pz == null:
		return
	match pz.puzzle_type:
		"hash":
			_level._on_puzzle_option(pz.correct_index)
		"block_sequence":
			var order: Array = []
			for i in pz.options.size():
				order.append([int(pz.options[i]["id"]), i])
			order.sort()
			for pair in order:
				_level._on_puzzle_option(int(pair[1]))
		"key_chain":
			for piece in ["9C", "41", "E7", "02"]:
				for i in pz.options.size():
					if String(pz.options[i]["id"]) == piece:
						_level._on_puzzle_option(i)
	print("TEST puzzle_integration_completed=", target.is_completed(),
		" fragments=", _level.get("fragments_collected"))


func _test_final_code(nodes: Array) -> void:
	# Unidad: lógica pura del código final (orden, error que deshace, ruido contable).
	var fp := FinalCodePuzzle.create(90210)
	print("TEST final_options=", fp.options.size(), " full=", FinalCodePuzzle.full_code())
	var wrong_first := -1
	for i in fp.options.size():
		if String(fp.options[i]["id"]) != "7F":
			wrong_first = i
			break
	var r_wrong: Dictionary = fp.choose(wrong_first)
	print("TEST final_wrong_ok=", r_wrong["ok"], " failed=", fp.failed_attempts)
	var last: Dictionary = {}
	for frag in ["7F", "A3", "9C"]:
		for i in fp.options.size():
			if String(fp.options[i]["id"]) == frag:
				last = fp.choose(i)
	print("TEST final_unit_solved=", last.get("solved"), " code=", fp.code_so_far())
	# Integración: completar los nodos restantes NO abre la puerta; hay que
	# reconstruir el código en la puerta para abrirla.
	for n in nodes:
		if not n.is_completed():
			n.start_hacking()
			n.complete_hacking()
	print("TEST final_fragments=", _level.get("fragments_collected"),
		" code_ready=", _level.get("_code_ready"),
		" exit_open_before=", _level.get("_exit_open"))
	var portal = _level.get_node_or_null("ExitPortal")
	_player.global_position = portal.global_position + Vector3(-2.5, 0.95, 0)
	_level._try_interact()
	var fz = _level.get("_final_puzzle")
	print("TEST final_panel_open=", fz != null,
		" panel=", _level.get("_final_panel").visible if fz else false)
	if fz == null:
		return
	# El código final del 001 es de CINCO fragmentos (decisión
	# de las cinco computadoras, 2026-12-20): la maestra
	# 7F-A3-9C-E1-4B en el orden canónico de la cadena.
	for frag in ["7F", "A3", "9C", "E1", "4B"]:
		for i in fz.options.size():
			if String(fz.options[i]["id"]) == frag:
				_level._on_final_option(i)
	print("TEST final_exit_open_after=", _level.get("_exit_open"))
	_assert.check(bool(_level.get("_exit_open")), "001 salida abierta tras código final")


func _test_puzzles() -> void:
	# Hash: exactamente una opción válida y choose() la resuelve.
	var hp := NodePuzzle.create("hash", 1207)
	var valid := 0
	for i in hp.options.size():
		if String(hp.options[i]["hash"]).begins_with(NodePuzzle.HASH_PREFIX):
			valid += 1
	print("TEST puzzle_hash_options=", hp.options.size(), " valid=", valid,
		" correct=", hp.correct_index)
	_assert.check_eq(valid, 1, "001 hash una sola opción válida")
	var wrong := (hp.correct_index + 1) % hp.options.size()
	print("TEST puzzle_hash_wrong_ok=", hp.choose(wrong)["ok"],
		" solved=", hp.choose(hp.correct_index)["solved"])
	# Secuencia de bloques: resolver pulsando en orden ascendente.
	var bp := NodePuzzle.create("block_sequence", 3401)
	var order: Array = []
	for i in bp.options.size():
		order.append([int(bp.options[i]["id"]), i])
	order.sort()
	var last: Dictionary = {}
	for pair in order:
		last = bp.choose(int(pair[1]))
	print("TEST puzzle_blocks_solved=", last.get("solved"), " progress=", bp.progress())
	_assert.check(bool(last.get("solved")), "001 block_sequence resuelto")
	# Cadena de clave: GENESIS -> 9C -> 41 -> E7 -> 02.
	var kp := NodePuzzle.create("key_chain", 517)
	var chain := ["9C", "41", "E7", "02"]
	last = {}
	for piece in chain:
		for i in kp.options.size():
			if String(kp.options[i]["id"]) == piece:
				last = kp.choose(i)
	print("TEST puzzle_chain_solved=", last.get("solved"), " progress=", kp.progress())
	_assert.check(bool(last.get("solved")), "001 key_chain resuelto")


func _test_nonce_and_ascent() -> void:
	# Nonce Challenge (Bloque 004): mineria iterativa — el objetivo
	# es el primer nonce valido tras el inicio y +1 repetido siempre
	# lo alcanza; el hash resuelto empieza por "0".
	var np := NodePuzzle.create("nonce", 4001)
	print("TEST nonce_type=", np.puzzle_type, " options=", np.options.size(),
		" target_gt_start=", np.nonce_target > np.nonce_start,
		" target_valid=", NodePuzzle.sha256_hex("BP:" + str(np.nonce_target)).begins_with("0"),
		" title_has=", np.title().contains("NONCE"))
	var idx1 := 0
	for i in np.options.size():
		if int(np.options[i]["delta"]) == 1:
			idx1 = i
	var last: Dictionary = {}
	var guard := 0
	while not bool(last.get("solved", false)) and guard < 600:
		last = np.choose(idx1)
		guard += 1
	print("TEST nonce_solved=", last.get("solved"), " attempts=", np.nonce_attempts,
		" nonce=", np.nonce_current, " hash0=", np.current_hash().begins_with("0"),
		" progress=", np.progress())
	# AscentSystem: bandas, pozos y activacion del Hunter con 2 nodos.
	var asc := AscentSystem.new()
	print("TEST ascent_bands=", AscentSystem.altitude_band(Vector3(0, 0.9, 0)),
		"/", AscentSystem.altitude_band(Vector3(0, 2.5, 0)),
		"/", AscentSystem.altitude_band(Vector3(0, 4.9, 0)),
		" shaft_w=", AscentSystem.shaft_at(Vector3(-20, 0, 0)),
		" shaft_e=", AscentSystem.shaft_at(Vector3(20, 0, 0)))
	asc.track_altitude(Vector3(-20, 0.9, -11))
	var used := asc.track_altitude(Vector3(-20.5, 2.6, -15))
	print("TEST ascent_shaft_used=", used, " uses=", asc.shaft_uses.get("west"),
		" hunter_before=", asc.hunter_should_activate())
	asc.set_nodes_completed(1)
	var early: bool = asc.hunter_should_activate()
	asc.set_nodes_completed(2)
	print("TEST ascent_hunter_at_1=", early,
		" at_2=", asc.hunter_should_activate(),
		" activate=", asc.activate_hunter(),
		" again=", asc.activate_hunter(),
		" summary=", asc.summary())


func _test_network_system() -> void:
	# NetworkSystem (Bloque 005): malla de 4 nodos — la entrada B
	# siempre alcanzable; D/F exigen un vecino completado; el
	# nucleo H exige D y F; enlaces e integridad; rastro y alerta.
	var ns := NetworkSystem.new()
	print("TEST net_start_reachable=", ns.reachable_nodes(),
		" can_D=", ns.can_hack("NodeD"), " can_F=", ns.can_hack("NodeF"),
		" can_H=", ns.can_hack("NodeH"), " links=", ns.links_lit(), "/", ns.total_links())
	var denied: Dictionary = ns.complete_node("NodeD")
	print("TEST net_denied_D=", denied["accepted"], " count=", ns.completed_count())
	var rb: Dictionary = ns.complete_node("NodeB")
	print("TEST net_B=", rb["accepted"], " reachable=", ns.reachable_nodes(),
		" can_H_after_B=", ns.can_hack("NodeH"), " alerted=", ns.hunters_alerted())
	var rd: Dictionary = ns.complete_node("NodeD")
	print("TEST net_D=", rd["accepted"], " links=", rd["links_lit"],
		" trace=", rd["trace"], " alerted=", ns.hunters_alerted(),
		" can_H_after_D=", ns.can_hack("NodeH"))
	var rf: Dictionary = ns.complete_node("NodeF")
	print("TEST net_F=", rf["accepted"], " links=", rf["links_lit"],
		" integrity=", snappedf(rf["integrity"], 0.01),
		" core_unlocked=", rf["core_unlocked"])
	var rh: Dictionary = ns.complete_node("NodeH")
	print("TEST net_H=", rh["accepted"], " complete=", ns.is_complete(),
		" links=", ns.links_lit(), " summary=", ns.summary())
	print("TEST net_neighbors_H=", NetworkSystem.neighbors("NodeH"),
		" neighbors_B=", NetworkSystem.neighbors("NodeB"))


func _test_broadcaster_system() -> void:
	# BroadcasterSystem (Bloque 006): THE BROADCASTER corta el
	# camino — intercepcion al punto mas cercano a la ultima
	# posicion conocida, ruta de loop repetida que lo
	# pre-posiciona, compuertas que redirige, visor aturdido por
	# EMP cercano, patron de flujo rastreable, trafico inundado
	# que degrada su intercepcion y esclusa que solo cierra con
	# el trafico inundado y el jefe dentro (pilar "senal").
	var cs := BroadcasterSystem.new()
	print("TEST caster_no_target=", cs.boss_target()["has_target"],
		" airlock_center_in=", BroadcasterSystem.is_in_airlock(BroadcasterSystem.airlock_center()),
		" spawn_in_airlock=", BroadcasterSystem.is_in_airlock(Vector3(0, 0, 29)))
	var near_point: String = cs.begin_intercept(Vector3(24, 0, -23))
	print("TEST caster_intercept=", near_point,
		" source=", cs.boss_target()["source"])
	cs.end_intercept()
	cs.register_route_use("ventana_oeste_z16")
	cs.register_route_use("ventana_oeste_z16")
	var learned: String = cs.begin_intercept(Vector3(24, 0, 10))
	print("TEST caster_learned=", learned, " favorite=", cs.favorite_route())
	cs.end_intercept()
	print("TEST caster_redirect=", cs.redirect_gates(Vector3(20, 0, 0)),
		" east_closed=", cs.is_gate_closed("gate_east"),
		" west_closed=", cs.is_gate_closed("gate_west"),
		" redirect_cooldown=", cs.redirect_gates(Vector3(-20, 0, 0)))
	cs.tick(99.0)
	print("TEST caster_stun_far=", cs.try_stun(Vector3(20, 0, 0), Vector3(0, 0, 0)),
		" stun_near=", cs.try_stun(Vector3(2, 0, 0), Vector3(0, 0, 0)),
		" stunned=", cs.is_stunned(), " speed=", cs.boss_speed_mult())
	cs.tick(99.0)
	for n in ["NodeB", "NodeD", "NodeF"]:
		cs.register_hack(n)
	print("TEST caster_pattern=", cs.pattern_traceable(),
		" speed=", cs.boss_speed_mult(),
		" lock_no_traffic='", cs.lock_airlock(BroadcasterSystem.airlock_center()), "'")
	cs.register_hack("NodeX")
	print("TEST caster_pattern_broken=", not cs.pattern_traceable())
	cs.set_nodes_completed(4)
	var degraded: String = cs.begin_intercept(Vector3(24, 0, -23))
	print("TEST caster_flooded=", cs.traffic_flooded,
		" degraded=", degraded,
		" redirect_fails=", not cs.redirect_gates(Vector3(20, 0, 0)),
		" lock_outside='", cs.lock_airlock(Vector3(0, 0, 0)), "'",
		" lock='", cs.lock_airlock(BroadcasterSystem.airlock_center()), "'",
		" defeated=", cs.defeated,
		" again='", cs.lock_airlock(BroadcasterSystem.airlock_center()), "'")
	cs.place_false_signal(Vector3(-24, 0, 4))
	print("TEST caster_decoy_after_defeat=", cs.boss_target()["has_target"])


func _test_wiretap_system() -> void:
	# WiretapSystem (Bloque 007): la capa digital del Banco —
	# camaras que detectan por radio+zona y reportan solo la
	# posicion vista, ocultacion total que ciega, senal falsa
	# que ciega una camara y desvia la investigacion a un punto
	# inventado, sensor que solo dispara corriendo, EMP que
	# apaga camaras en radio y feed en loop con 4 nodos.
	var ws := WiretapSystem.new()
	print("TEST wire_cameras=", WiretapSystem.CAMERAS.size(),
		" sensors=", WiretapSystem.SENSORS.size(),
		" feeds=", WiretapSystem.FALSE_FEEDS.size(),
		" no_target=", not ws.bank_investigation_target()["has_target"],
		" all_active=", ws.is_camera_active("cam_west") and ws.is_camera_active("cam_hall"))
	# Fuera de zona/radio la camara no ve; dentro, la alerta sube.
	var outside: Dictionary = ws.observe_camera("cam_west", Vector3(24, 0, 8), 0.0, 1.0)
	var inside_pos := Vector3(-20, 0, -21)
	var first: Dictionary = ws.observe_camera("cam_west", inside_pos, 0.0, 1.0)
	print("TEST wire_outside_seen=", outside["seen"],
		" inside_seen=", first["seen"], " alert=", snappedf(float(first["alert"]), 0.01),
		" reported_yet=", first["reported"])
	var rep: Dictionary = ws.observe_camera("cam_west", inside_pos, 0.0, 1.0)
	print("TEST wire_reported=", rep["reported"], " reports=", ws.reports,
		" report_pos_ok=", ws.last_report_position.distance_to(inside_pos) < 0.01,
		" target=", ws.bank_investigation_target()["source"])
	# Ocultacion total (escondite): la camara no ve ni de cerca.
	var hid: Dictionary = ws.observe_camera("cam_east", Vector3(20, 0, -21), 1.0, 2.0)
	print("TEST wire_hidden_seen=", hid["seen"], " alert=", hid["alert"])
	# Ocultacion parcial: ve, pero la alerta sube mas despacio.
	var slow: Dictionary = ws.observe_camera("cam_east", Vector3(20, 0, -21), 0.55, 1.0)
	print("TEST wire_partial_seen=", slow["seen"],
		" alert_lt_full=", float(slow["alert"]) < 0.5)
	# Sensor: correr dispara; agachado y caminando, no.
	var spos: Vector3 = WiretapSystem.SENSORS["sensor_east"]["position"]
	print("TEST wire_sensor_run=", ws.check_sensor("sensor_east", spos, true, false),
		" trips=", ws.sensor_trips)
	ws.tick(99.0)
	print("TEST wire_sensor_crouch=", ws.check_sensor("sensor_east", spos, false, true),
		" walk=", ws.check_sensor("sensor_east", spos, false, false),
		" far=", ws.check_sensor("sensor_east", spos + Vector3(20, 0, 0), true, false))
	# Senal falsa: ciega cam_west y desvia la investigacion.
	var fed: String = ws.apply_false_feed("feed_west")
	var tgt: Dictionary = ws.bank_investigation_target()
	print("TEST wire_feed_cam=", fed, " blind=", ws.is_camera_blind("cam_west"),
		" active=", ws.is_camera_active("cam_west"),
		" again='", ws.apply_false_feed("feed_west"), "'",
		" target_source=", tgt["source"],
		" target_false=", tgt["position"].distance_to(Vector3(24, 0, 10)) < 0.01)
	# EMP: apaga las camaras en radio (cam_core si, cam_east no).
	var off: Array = ws.apply_emp(Vector3(0, 0, -21))
	print("TEST wire_emp_off=", off, " core_disabled=", ws.is_camera_disabled("cam_core"),
		" east_untouched=", not ws.is_camera_disabled("cam_east"))
	ws.tick(99.0)
	print("TEST wire_after_tick_active=", ws.is_camera_active("cam_west"),
		" core_active=", ws.is_camera_active("cam_core"),
		" target_back=", ws.bank_investigation_target()["source"])
	# Feed en loop con los 4 nodos: las camaras dejan de reportar.
	ws.set_nodes_completed(3)
	var before_loop: bool = ws.feed_loop
	ws.set_nodes_completed(4)
	var loop_seen: Dictionary = ws.observe_camera("cam_hall", Vector3(0, 0, 0), 0.0, 3.0)
	print("TEST wire_loop_before=", before_loop, " loop=", ws.feed_loop,
		" loop_seen=", loop_seen["seen"], " loop_reported=", loop_seen["reported"],
		" summary_has=", ws.summary().contains("FEED EN LOOP"))


func _test_uplink_system() -> void:
	# UplinkSystem (Bloque 008): ventana de subida ciclica que
	# arranca abierta (18 s de cada 40), nucleo que solo
	# responde con la ventana abierta, haz que barre sectores
	# e ilumina el suyo (vision x1.25), auditoria despachada
	# a la posicion del nodo y subida armada con 4 nodos.
	var us := UplinkSystem.new()
	print("TEST up_starts_open=", us.is_window_open(),
		" can_open=", us.can_open_uplink(),
		" left=", snappedf(us.window_time_left(), 0.01),
		" beam=", us.beam_sector(), " beam_zone=", us.beam_zone())
	print("TEST up_beam_mult_in=", us.beam_vision_mult("B"),
		" out=", us.beam_vision_mult("D"))
	us.tick(10.0)
	print("TEST up_beam_after_10s=", us.beam_sector(),
		" mult_f=", us.beam_vision_mult("F"))
	us.tick(9.0)
	print("TEST up_closed=", not us.is_window_open(),
		" can_open=", us.can_open_uplink(),
		" beam='", us.beam_sector(), "'",
		" reopen_in=", snappedf(us.window_time_left(), 0.01))
	us.tick(21.0)
	print("TEST up_reopened=", us.is_window_open(),
		" can_open=", us.can_open_uplink())
	# Auditoria: a la posicion del nodo, expira a los 25 s.
	var npos := Vector3(-20, 0, -23.5)
	us.dispatch_audit(npos)
	print("TEST up_audit=", us.has_audit,
		" pos_ok=", us.audit_position.distance_to(npos) < 0.01,
		" dispatched=", us.audits_dispatched)
	us.tick(26.0)
	print("TEST up_audit_expired=", not us.has_audit)
	us.set_nodes_completed(3)
	var before: bool = us.uplink_armed
	us.set_nodes_completed(4)
	print("TEST up_armed_before=", before, " armed=", us.uplink_armed,
		" summary_has=", us.summary().contains("AUDITORIAS 1"))


func _test_oil_king_system() -> void:
	# OilKingSystem (Bloque 009): calendario de racionamiento
	# fijo y legible (B -> D -> F -> H), sector que se sella y
	# se congela por ranura de 30 s (su nodo no responde),
	# oscuridad que tapa en el sector congelado, sensores de
	# consumo que despachan la auditoria a la posicion DEL
	# NODO, calendario revelado con Hash + Routing, pico falso
	# que manda sobre la auditoria, y la caida: corte de
	# liquidacion solo con 4 nodos y el Rey en la reserva —
	# pilar "energia" y red en modo manual.
	var os := OilKingSystem.new()
	print("TEST oil_slot0=", os.current_sector(),
		" sealing=", os.is_sealing("B"), " frozen=", os.is_frozen("B"),
		" can_hack_b=", os.can_hack("NodeB"),
		" calendar=", OilKingSystem.sector_at_slot(5))
	os.tick(6.0)
	print("TEST oil_frozen_b=", os.is_frozen("B"),
		" can_hack_b=", os.can_hack("NodeB"),
		" can_hack_d=", os.can_hack("NodeD"),
		" dark_b=", os.darkness_concealment("B"),
		" dark_d=", os.darkness_concealment("D"))
	os.tick(24.0)
	print("TEST oil_slot1=", os.current_sector(),
		" next=", os.next_sector(), " frozen_b=", os.is_frozen("B"))
	# Consumo: auditoria a la posicion del nodo; el calendario
	# se revela solo con hash Y routing.
	var npos := Vector3(-20, 0, -23.5)
	os.register_node_completed("NodeB", npos, "hash")
	print("TEST oil_audit=", os.has_audit,
		" pos_ok=", os.audit_position.distance_to(npos) < 0.01,
		" revealed=", os.calendar_revealed)
	os.register_node_completed("NodeD", Vector3(20, 0, -23.5), "transaction_routing")
	print("TEST oil_revealed=", os.calendar_revealed,
		" target_source=", os.king_target()["source"])
	# El pico falso manda sobre la auditoria real.
	var spike := Vector3(14, 0, -19)
	os.place_consumption_spike(spike)
	var t: Dictionary = os.king_target()
	print("TEST oil_spike_source=", t["source"],
		" pos_ok=", Vector3(t["position"]).distance_to(spike) < 0.01,
		" in_reserve=", OilKingSystem.is_in_reserve(spike))
	# Liquidacion: sin 4 nodos no; con 4 nodos pero el Rey
	# fuera de la reserva tampoco; dentro, pilar "energia".
	print("TEST oil_settle_early=", os.settle(spike) == "")
	os.register_node_completed("NodeF", Vector3(0, 0, -23.5), "hash")
	os.register_node_completed("NodeH", Vector3(0, 0, -8), "transaction_routing")
	print("TEST oil_ready=", os.settlement_ready,
		" settle_outside=", os.settle(Vector3(-20, 0, 0)) == "",
		" settle=", os.settle(spike),
		" defeated=", os.defeated, " manual=", os.manual_mode,
		" frozen_none=", not os.is_frozen(os.current_sector()),
		" summary_has=", os.summary().contains("MODO MANUAL"))


func _test_settlement_vault_system() -> void:
	# SettlementVaultSystem (Bloque 010): cada nodo nace
	# cubierto por el escudo de su Guardian en su puesto;
	# el escudo cae con el Guardian desactivado (EMP),
	# caido (permanente) o senuelado 20 s; el senuelo no
	# funciona sobre un Guardian caido; con 4 nodos la
	# boveda queda intervenida.
	var vs := SettlementVaultSystem.new()
	print("TEST vault_all_shielded=", vs.shielded_count(),
		" can_hack_b=", vs.can_hack("NodeB"),
		" guardian_b=", SettlementVaultSystem.guardian_of("NodeB"),
		" node_of_g=", SettlementVaultSystem.node_of_guardian("GuardianH"))
	vs.set_guardian_base("NodeB", "disabled")
	print("TEST vault_emp_opens=", vs.can_hack("NodeB"),
		" state=", vs.guardian_state("NodeB"))
	vs.set_guardian_base("NodeB", "station")
	print("TEST vault_lure=", vs.start_lure("NodeD"),
		" state_d=", vs.guardian_state("NodeD"),
		" can_hack_d=", vs.can_hack("NodeD"),
		" lure_again=", vs.start_lure("NodeD"))
	vs.tick(21.0)
	print("TEST vault_lure_expired=", vs.guardian_state("NodeD"),
		" shielded=", vs.shielded_count())
	vs.set_guardian_base("NodeF", "down")
	print("TEST vault_down_opens=", vs.can_hack("NodeF"),
		" down_count=", vs.guardians_down,
		" lure_on_down=", vs.start_lure("NodeF"))
	for n in ["NodeB", "NodeD", "NodeF", "NodeH"]:
		vs.register_node_completed(n)
	print("TEST vault_open=", vs.vault_open,
		" summary_has=", vs.summary().contains("INTERVENIDA"))


func _test_trading_floor_system() -> void:
	# TradingFloorSystem (Bloque 011): el caos sonoro ciclico
	# suena por sectores (rotacion B->D->F->H) y tapa al
	# jugador en el sector que suena; la distraccion vende una
	# campana falsa que manda sobre el ciclo, con enfriamiento;
	# con 4 nodos el piso queda intervenido.
	var ts := TradingFloorSystem.new()
	print("TEST trade_silent_start=", ts.ringing_sector() == "",
		" masked_none=", ts.is_masked("NodeB"))
	ts.tick(TradingFloorSystem.RING_INTERVAL + 0.1)
	print("TEST trade_first_ring=", ts.ringing_sector(),
		" bell=", ts.consume_bell_event(),
		" bell_again=", ts.consume_bell_event() == "",
		" masked_b=", ts.is_masked("NodeB"),
		" masked_d=", ts.is_masked("NodeD"))
	ts.tick(TradingFloorSystem.RING_DURATION + 0.1)
	print("TEST trade_ring_expired=", ts.ringing_sector() == "")
	print("TEST trade_distraction=", ts.start_distraction("NodeF"),
		" ringing=", ts.ringing_sector(),
		" second=", ts.start_distraction("NodeB"))
	ts.tick(TradingFloorSystem.DISTRACTION_SECONDS + 0.1)
	print("TEST trade_distraction_expired=", ts.ringing_sector() == "",
		" cooldown_blocks=", ts.start_distraction("NodeB"))
	ts.tick(TradingFloorSystem.DISTRACTION_COOLDOWN + 0.1)
	print("TEST trade_distraction_ready=", ts.start_distraction("NodeB"),
		" bells=", ts.bells_rung, " distractions=", ts.distractions_used)
	for n in ["NodeB", "NodeD", "NodeF", "NodeH"]:
		ts.register_node_completed(n)
	print("TEST trade_floor_armed=", ts.floor_armed,
		" summary_has=", ts.summary().contains("INTERVENIDO"))


func _test_arms_broker_system() -> void:
	# ArmsBrokerSystem (Bloque 012): el expediente crece con lo
	# que el nivel registra; BAJO patrulla, MEDIO inspecciona,
	# ALTO despliega al Broker hacia la auditoria o la
	# convocatoria; la trituradora lo borra con enfriamiento;
	# la caida es sellarlo en la sala de panico con los 4 nodos.
	var ab := ArmsBrokerSystem.new()
	print("TEST broker_start=", ab.dossier, " tier=", ab.tier(),
		" inspect=", ab.auditors_can_inspect(),
		" deployed=", ab.broker_deployed(),
		" shred_empty=", ab.shred())
	ab.register_node_completed("NodeB", Vector3(-20, 0, -23.5))
	print("TEST broker_node_b=", ab.dossier,
		" audit_is_node=", ab.audit_position == Vector3(-20, 0, -23.5))
	print("TEST broker_shred=", ab.shred(), " dossier=", ab.dossier,
		" shred_again=", ab.shred())
	ab.tick(ArmsBrokerSystem.SHRED_COOLDOWN + 0.1)
	ab.register_node_completed("NodeD", Vector3(20, 0, -23.5))
	ab.register_node_completed("NodeF", Vector3(0, 0, -23.5))
	print("TEST broker_medium=", ab.dossier, " tier=", ab.tier(),
		" inspect=", ab.auditors_can_inspect(),
		" deployed=", ab.broker_deployed(),
		" target_blocked=", not ab.broker_target()["has_target"])
	ab.register_node_completed("NodeH", Vector3(0, 0, -8))
	ab.register_event("weapon")
	print("TEST broker_high=", ab.dossier, " tier=", ab.tier(),
		" deployed=", ab.broker_deployed(),
		" armed=", ab.board_armed,
		" target_source=", ab.broker_target()["source"])
	ab.summon(ArmsBrokerSystem.panic_room_center())
	print("TEST broker_summon_source=", ab.broker_target()["source"],
		" in_panic=", ArmsBrokerSystem.is_in_panic_room(ArmsBrokerSystem.panic_room_center()),
		" seal_outside=", ab.seal(Vector3(0, 0, 0)))
	print("TEST broker_seal=", ab.seal(ArmsBrokerSystem.panic_room_center()),
		" defeated=", ab.defeated,
		" summary_has=", ab.summary().contains("SELLADO"))


func _test_freeze_system() -> void:
	# FreezeSystem (Bloque 013): la oleada de bloqueo recorre
	# los sectores en orden fijo B->D->F->H — aviso de 4 s y
	# 16 s congelado, un solo sector a la vez, 6 s de respiro
	# entre sectores —; el sector congelado deniega su nodo
	# y tapa al jugador (+0.10); el deshielo descongela al
	# instante, avanza la oleada y entra en enfriamiento de
	# 20 s; con los 4 nodos la reserva queda descongelada
	# para siempre y la oleada se detiene.
	var fs := FreezeSystem.new()
	print("TEST freeze_start_frozen='", fs.frozen_sector(), "'",
		" warning=", fs.warning_sector(),
		" can_hack_b=", fs.can_hack("NodeB"),
		" warning_event=", fs.consume_warning_event(),
		" warning_again='", fs.consume_warning_event(), "'")
	fs.tick(FreezeSystem.WARNING_SECONDS + 0.1)
	print("TEST freeze_b_frozen=", fs.frozen_sector(),
		" can_hack_b=", fs.can_hack("NodeB"),
		" can_hack_d=", fs.can_hack("NodeD"),
		" conceal_b=", fs.concealment_bonus("NodeB"),
		" conceal_d=", fs.concealment_bonus("NodeD"),
		" freeze_event=", fs.consume_freeze_event(),
		" freeze_again='", fs.consume_freeze_event(), "'")
	fs.tick(FreezeSystem.FREEZE_SECONDS + 0.1)
	print("TEST freeze_b_expired=", fs.frozen_sector() == "",
		" can_hack_b=", fs.can_hack("NodeB"))
	fs.tick(FreezeSystem.RESPITE_SECONDS + FreezeSystem.WARNING_SECONDS + 0.1)
	print("TEST freeze_rotated_d=", fs.frozen_sector(),
		" warning_event_was=", fs.consume_warning_event())
	# Deshielo: libera D al instante, entra en enfriamiento
	# (segundo deshielo imposible) y a los 20 s se libera.
	print("TEST freeze_thaw=", fs.thaw_vent(),
		" frozen_after='", fs.frozen_sector(), "'",
		" can_hack_d=", fs.can_hack("NodeD"),
		" thaw_again=", fs.thaw_vent(),
		" ready=", fs.thaw_ready())
	fs.tick(FreezeSystem.THAW_COOLDOWN + 0.1)
	print("TEST freeze_thaw_released=", fs.thaw_ready(),
		" thaws=", fs.thaws_used)
	# Reserva descongelada: con los 4 nodos la oleada muere.
	var fs2 := FreezeSystem.new()
	fs2.tick(FreezeSystem.WARNING_SECONDS + 0.1)
	for n in ["NodeB", "NodeD", "NodeF", "NodeH"]:
		fs2.register_node_completed(n)
	fs2.tick(99.0)
	print("TEST freeze_reserve=", fs2.reserve_thawed,
		" frozen_none=", fs2.frozen_sector() == "",
		" warning_none=", fs2.warning_sector() == "",
		" can_hack_all=", fs2.can_hack("NodeB") and fs2.can_hack("NodeH"),
		" thaw_dead=", not fs2.thaw_vent(),
		" summary_has=", fs2.summary().contains("DESCONGELADA"))


func _test_proof_of_work_system() -> void:
	# ProofOfWorkSystem (Bloque 016): rugido rotativo por
	# sectores B->D->F->H->K con cobertura sonora solo en el
	# sector que ruge; calor +25 por nodo y +20 por explosion
	# que decae despacio; a 100, ventilacion de emergencia
	# de 10 s sin nodos y calor a 40; ventilacion manual -35
	# con enfriamiento de 15 s; con los 5 nodos, calderas
	# estabilizadas para siempre.
	var ps := ProofOfWorkSystem.new()
	print("TEST pow_start_roar=", ps.roaring_sector(),
		" cover_b=", ps.noise_cover("NodeB"),
		" cover_d=", ps.noise_cover("NodeD"),
		" roar_event=", ps.consume_roar_event(),
		" roar_again='", ps.consume_roar_event(), "'")
	ps.tick(ProofOfWorkSystem.ROAR_SECONDS + 0.1)
	print("TEST pow_roar_rotated=", ps.roaring_sector(),
		" cover_d=", ps.noise_cover("NodeD"),
		" roar_event=", ps.consume_roar_event())
	ps.register_node_completed("NodeB")
	ps.register_explosion()
	print("TEST pow_heat=", int(round(ps.heat)),
		" vent=", ps.vent_heat(),
		" heat_after_vent=", int(round(ps.heat)),
		" vent_again=", ps.vent_heat(),
		" ready=", ps.vent_ready())
	ps.tick(ProofOfWorkSystem.VENT_COOLDOWN + 0.1)
	print("TEST pow_vent_released=", ps.vent_ready(),
		" vents=", ps.vents_used)
	var ps2 := ProofOfWorkSystem.new()
	ps2.heat = 80.0
	ps2.register_explosion()
	print("TEST pow_overheat=", ps2.is_venting(),
		" can_hack_b=", ps2.can_hack("NodeB"),
		" vent_event=", ps2.consume_vent_event(),
		" vent_again=", ps2.consume_vent_event(),
		" overheats=", ps2.overheats)
	ps2.tick(ProofOfWorkSystem.VENT_SECONDS + 1.0)
	print("TEST pow_vent_done=", not ps2.is_venting(),
		" heat_after=", int(round(ps2.heat)),
		" can_hack_b=", ps2.can_hack("NodeB"))
	var ps3 := ProofOfWorkSystem.new()
	for n in ["NodeB", "NodeD", "NodeF", "NodeH", "NodeK"]:
		ps3.register_node_completed(n)
	ps3.register_explosion()
	ps3.tick(99.0)
	print("TEST pow_stabilized=", ps3.stabilized,
		" heat_zero=", int(round(ps3.heat)),
		" roar_none=", ps3.roaring_sector() == "",
		" cover_none=", not ps3.noise_cover("NodeB"),
		" vent_dead=", not ps3.vent_heat(),
		" summary_has=", ps3.summary().contains("ESTABILIZADAS"))


func _test_mirror_vault_system() -> void:
	# MirrorVaultSystem (Bloque 017): anulacion espejo de 15 s
	# con enfriamiento global de 30 s que la boveda abierta ya
	# no necesita; NUCLEO ESPEJO accesible con 3 nodos que
	# instala la mejora de FRANKENSTEIN (nivel 2) una sola
	# vez; boveda abierta con los 5 nodos.
	var ms := MirrorVaultSystem.new()
	print("TEST mirror_ready=", ms.override_ready(),
		" active=", ms.is_override_active(),
		" upgrade_early=", ms.upgrade_available(),
		" install_early=", ms.install_upgrade())
	print("TEST mirror_activate=", ms.activate_override(),
		" active=", ms.is_override_active(),
		" again=", ms.activate_override(),
		" left=", snappedf(ms.override_time_left(), 0.01))
	ms.tick(MirrorVaultSystem.OVERRIDE_SECONDS + 0.1)
	print("TEST mirror_expired=", not ms.is_override_active(),
		" ready_cooling=", ms.override_ready(),
		" cooldown=", snappedf(ms.cooldown_left(), 0.01))
	ms.tick(MirrorVaultSystem.OVERRIDE_COOLDOWN)
	print("TEST mirror_ready_again=", ms.override_ready(),
		" overrides=", ms.overrides_used)
	for n in ["NodeB", "NodeD", "NodeF"]:
		ms.register_node_completed(n)
	print("TEST mirror_upgrade_available=", ms.upgrade_available(),
		" install=", ms.install_upgrade(),
		" installed=", ms.upgrade_installed,
		" install_again=", ms.install_upgrade(),
		" frank_level=", MirrorVaultSystem.FRANKENSTEIN_UPGRADE_LEVEL)
	ms.register_node_completed("NodeH")
	ms.register_node_completed("NodeK")
	ms.register_node_completed("NodeK")
	print("TEST mirror_open=", ms.mirror_open,
		" nodes=", ms.nodes_completed,
		" activate_open=", ms.activate_override(),
		" summary_has=", ms.summary().contains("BOVEDA ABIERTA"))

func _test_decision_chamber_system() -> void:
	# DecisionChamberSystem (Bloque 018): el Tecnocrata
	# reescribe cada 20 s con retardo de tramite (posiciones
	# pasadas), cada canal cegado suma +8 s y con 3 desciende;
	# su caida (pilar operador) deja entrar al Presidente,
	# cuyo ciclo de firma sella sectores en rotacion y se
	# interrumpe con ruido fuerte cercano; reconstruir el
	# codigo lo derriba (pilar firmante).
	var ds := DecisionChamberSystem.new()
	ds.register_event(Vector3(5, 0, 5))
	var unknown_first: bool = not ds.has_known_position()
	ds.tick(DecisionChamberSystem.DELAY_SECONDS + 0.5)
	print("TEST decision_delay=", unknown_first,
		" known=", ds.has_known_position(),
		" known_is_past=", ds.known_position() == Vector3(5, 0, 5),
		" interval=", ds.effective_rewrite_interval())
	ds.tick(DecisionChamberSystem.REWRITE_INTERVAL)
	var ev: Dictionary = ds.consume_rewrite_event()
	print("TEST decision_rewrite=", String(ev.get("kind", "")),
		" sector=", String(ev.get("sector", "")),
		" deny_blocks=", not ds.can_hack("NodeB"),
		" fall_early=", ds.defeat_technocrat() == "")
	ds.tick(DecisionChamberSystem.NODE_DENY_SECONDS + 0.5)
	ds.blind_channel("a")
	var iv1: float = ds.effective_rewrite_interval()
	ds.blind_channel("b")
	ds.blind_channel("c")
	ds.blind_channel("c")
	print("TEST decision_blind=", iv1,
		" interval3=", ds.effective_rewrite_interval(),
		" channels=", ds.channels_blinded,
		" descended=", ds.technocrat_descended)
	print("TEST decision_fall=", ds.defeat_technocrat(),
		" president_in=", ds.president_entered,
		" code_panel=", ds.can_reconstruct_code())
	ds.tick(DecisionChamberSystem.SIGN_INTERVAL + 0.1)
	var weak: bool = ds.report_noise(0.5, 5.0)
	var far: bool = ds.report_noise(0.9, 20.0)
	var near: bool = ds.report_noise(0.9, 10.0)
	print("TEST decision_sign_interrupt=", ds.is_signing() == false,
		" weak_no=", not weak, " far_no=", not far, " near_yes=", near,
		" interrupted=", ds.signatures_interrupted)
	ds.tick(DecisionChamberSystem.SIGN_INTERVAL + 0.1)
	ds.tick(DecisionChamberSystem.SIGN_SECONDS + 0.1)
	print("TEST decision_measure=", ds.consume_measure_event(),
		" sealed=", ds.sealed_sector(),
		" seal_blocks=", not ds.can_hack("NodeB"),
		" completed=", ds.signatures_completed)
	ds.tick(DecisionChamberSystem.SEAL_SECONDS + 0.5)
	print("TEST decision_seal_expired=", ds.can_hack("NodeB"),
		" president_fall=", ds.defeat_president_by_code(),
		" summary_has=", ds.summary().contains("PODER VISIBLE CAIDO"))
