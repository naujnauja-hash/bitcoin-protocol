extends Node
## PRUEBA DE LOS DISPAROS AL MUNDO — Paquete 6 (decisión de
## Sr. Stone, 2026-12-20, DECISION-DISPAROS-MUNDO-001): las tres
## cosas que la PEACEMAKER puede hacer desde el Bloque 001.
##
##   1. CÁMARAS: una cámara FUNCIONAL alcanzada por el disparo
##      queda destruida y deja de detectar (can_see/observe
##      inertes, sin alertas); una cámara VISUAL (las del 001)
##      también se rompe — estado del mundo — y sigue sin
##      detectar; sin blanco válido el cartucho no se gasta.
##   2. LA BALA DORADA: se guarda separada (no toca recámara ni
##      reserva), la rueda la muestra cuando se tiene, cargarla
##      sigue la regla de la mano, ciega al Banco 7 s SOLO la
##      vista (el oído sigue registrando sonidos) y se gasta
##      una sola vez. La munición normal JAMÁS afecta al Banco:
##      con solo el Banco en rango, fire() no dispara.
##   3. CADENAS: un gabinete de cadena solo se abre de un
##      disparo (apply_shot); roto, su contenido (2 cartuchos)
##      queda visible y recogible, y la reserva los recibe.
##   4. El cuerpo de la bala dorada en el mundo: escondite en
##      la Tesorería, señal apagada de lejos, recogida única.
##   5. Integración: el Bloque 001 real trae la bala y los dos
##      gabinetes colocados donde la decisión manda.

var _assert: TestAssert
var _broken_count := 0


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	_test_camera_functional()
	_test_camera_visual()
	_test_golden_and_bank()
	_test_chain_lock()
	_test_golden_pickup()
	_test_level_integration()
	_assert.finish()


func _weapon_at(pos: Vector3) -> Node3D:
	var w := Node3D.new()
	w.set_script(load("res://scripts/items/found_weapon.gd"))
	add_child(w)
	w.global_position = pos
	w.setup("peacemaker", 0)
	return w


func _free_node(n: Node) -> void:
	if is_instance_valid(n):
		n.free()


# --- 1 · La cámara funcional destruida deja de detectar --------

func _test_camera_functional() -> void:
	var cam := ShellCamera.new()
	cam.camera_id = "test_funcional"
	add_child(cam)
	cam.global_position = Vector3(0, 3, 0)
	cam.watch_point = Vector3(0, 0, 10)
	cam.functional = true
	var body := Vector3(0, 0, 5)
	_assert.check(cam.can_see(body, 0.0),
		"1 cámara funcional ve el cuerpo en su cono")
	_assert.check(cam.observe(2.0, body, 0.0),
		"1 cámara funcional alerta tras la exposición")
	_assert.check_eq(cam.alerts_fired, 1, "1 la alerta quedó contada")
	var weapon := _weapon_at(Vector3(0, 1, 2))
	var hit: Node3D = weapon.fire()
	_assert.check(hit == cam, "1 el disparo alcanza la cámara")
	_assert.check_eq(weapon.get("ammo_in_chamber"), 1,
		"1 el disparo gastó su cartucho")
	_assert.check(cam.destroyed, "1 la cámara quedó destruida")
	_assert.check(not cam.is_active(), "1 la cámara destruida no está activa")
	_assert.check(not cam.can_see(body, 0.0),
		"1 la cámara destruida ya no ve")
	_assert.check(not cam.observe(2.0, body, 0.0),
		"1 la cámara destruida no acumula ni alerta")
	_assert.check_eq(cam.alerts_fired, 1, "1 sin alertas nuevas tras romperse")
	_assert.check(not cam.apply_shot(), "1 lo roto no se vuelve a romper")
	_assert.check(not cam.apply_emp(Vector3.ZERO),
		"1 el EMP no apaga lo que ya no existe")
	var again: Node3D = weapon.fire()
	_assert.check(again == null,
		"1 sin blanco válido el disparo no sale")
	_assert.check_eq(weapon.get("ammo_in_chamber"), 1,
		"1 sin blanco válido el cartucho no se gasta")
	_free_node(weapon)
	_free_node(cam)


# --- 1b · La cámara visual del 001 también se rompe ------------

func _test_camera_visual() -> void:
	var cam := ShellCamera.new()
	cam.camera_id = "test_visual"
	add_child(cam)
	cam.global_position = Vector3(0, 3, 0)
	cam.watch_point = Vector3(0, 0, 10)
	cam.functional = false  # como las del 001 con el Banker
	var body := Vector3(0, 0, 5)
	_assert.check(not cam.can_see(body, 0.0),
		"1b la cámara visual nunca detecta")
	_assert.check(not cam.apply_emp(Vector3.ZERO),
		"1b el EMP es inerte en una cámara visual")
	var weapon := _weapon_at(Vector3(0, 1, 2))
	var hit: Node3D = weapon.fire()
	_assert.check(hit == cam and cam.destroyed,
		"1b el disparo sí rompe la cámara visual (estado del mundo)")
	_assert.check(not cam.can_see(body, 0.0),
		"1b rota y visual: sigue sin detectar")
	_free_node(weapon)
	_free_node(cam)


# --- 2 · La bala dorada y el Banco ------------------------------

func _test_golden_and_bank() -> void:
	var arsenal := ArsenalSystem.new()  # RefCounted: no va al árbol
	arsenal.apply_starting_loadout_001()
	_assert.check_eq(arsenal.golden_count(), 0, "2 se empieza sin bala dorada")
	_assert.check(not arsenal.has_piece(ArsenalSystem.GOLDEN_PIECE),
		"2 la rueda no la ofrece sin tenerla")
	arsenal.grant_golden_bullet()
	_assert.check_eq(arsenal.golden_count(), 1, "2 la bala dorada se guarda")
	_assert.check(arsenal.has_piece(ArsenalSystem.GOLDEN_PIECE),
		"2 con la bala, el arsenal la tiene")
	# Separada: con el estado vivo del arma encima de la mesa
	# (recámara 2, reserva 0), la rueda lo respeta tal cual y
	# la dorada lleva SU cuenta aparte (1): no se mezclan.
	var pm_entry: Dictionary = {}
	var gold_entry: Dictionary = {}
	for entry in arsenal.wheel_snapshot(
			{"peacemaker": {"ammo": 2, "reserve": 0}}):
		if String(entry.get("piece", "")) == "peacemaker":
			pm_entry = entry
		if String(entry.get("piece", "")) == ArsenalSystem.GOLDEN_PIECE:
			gold_entry = entry
	_assert.check_eq(int(pm_entry.get("ammo", -1)), 2,
		"2 la recámara normal no se mezcla con la dorada")
	_assert.check_eq(int(pm_entry.get("reserve", -1)), 0,
		"2 la reserva normal no se mezcla con la dorada")
	_assert.check_eq(int(gold_entry.get("ammo", -1)), 1,
		"2 la dorada cuenta la suya: una")
	_assert.check(not gold_entry.is_empty(),
		"2 la rueda muestra la bala dorada cuando se tiene")
	# La mano: cargarla es seleccionarla en la rueda.
	_assert.check(arsenal.select_piece(ArsenalSystem.GOLDEN_PIECE),
		"2 la bala dorada se puede cargar desde la rueda")
	_assert.check(arsenal.is_golden_loaded(), "2 la dorada queda cargada")
	_assert.check_eq(arsenal.selected, "peacemaker",
		"2 en la mano sigue la PEACEMAKER (la dorada es su carga)")
	# El Banco real, congelado, con un jugador de utilería
	# enfrente a 3 m.
	var ps: PackedScene = load("res://scenes/enemies/central_bank.tscn")
	var bank: Node3D = ps.instantiate()
	add_child(bank)
	bank.set_physics_process(false)
	bank.global_position = Vector3.ZERO
	var dummy := Node3D.new()
	add_child(dummy)
	dummy.global_position = Vector3(0, 0, -3)
	bank.set("_player", dummy)
	var seen: Dictionary = bank.call("_sense_player")
	_assert.check(bool(seen.get("visible", false)),
		"2 sin ceguera el Banco ve al jugador enfrente")
	# La munición normal JAMÁS lo afecta: con solo el Banco en
	# rango, el arma no encuentra blanco y no gasta cartucho.
	var weapon := _weapon_at(Vector3(0, 1, -1))
	var no_hit: Node3D = weapon.fire()
	_assert.check(no_hit == null,
		"2 la munición normal no tiene al Banco por blanco")
	_assert.check_eq(weapon.get("ammo_in_chamber"), 2,
		"2 sin blanco no se gastó cartucho")
	_assert.check(not bank.call("is_blind"),
		"2 el Banco sigue viendo tras el intento normal")
	# La dorada: 7 s de ceguera, SOLO la vista.
	bank.call("apply_blind", ArsenalSystem.GOLDEN_BLIND_SECONDS)
	_assert.check(bank.call("is_blind"), "2 la dorada ciega al Banco")
	_assert.check(absf(float(bank.call("blind_time_left"))
		- ArsenalSystem.GOLDEN_BLIND_SECONDS) < 0.01,
		"2 la ceguera dura 7 s")
	var blind_seen: Dictionary = bank.call("_sense_player")
	_assert.check(not bool(blind_seen.get("visible", true)),
		"2 ciego, no ve al jugador ni teniéndolo enfrente")
	_assert.check_eq(float(blind_seen.get("exposure", -1.0)), 0.0,
		"2 ciego, la exposición visual es cero")
	bank.call("receive_sound", dummy.global_position, 0.8)
	_assert.check_eq(bank.get("last_known_position"),
		dummy.global_position,
		"2 ciego, el oído SÍ registra el sonido (amenaza justa)")
	_assert.check(float(bank.get("suspicion")) > 0.0,
		"2 ciego, la sospecha sube por el oído")
	# Se gasta una sola vez.
	_assert.check(arsenal.consume_golden_bullet(),
		"2 la dorada se gasta al dispararla")
	_assert.check_eq(arsenal.golden_count(), 0, "2 no queda otra dorada")
	_assert.check(not arsenal.is_golden_loaded(),
		"2 gastada, ya no está cargada")
	_assert.check(not arsenal.consume_golden_bullet(),
		"2 no se puede gastar dos veces")
	_free_node(weapon)
	_free_node(dummy)
	_free_node(bank)


# --- 3 · Las cadenas ---------------------------------------------

func _test_chain_lock() -> void:
	var lock := ChainLock.new()
	lock.lock_id = "test"
	lock.shells_inside = 2
	add_child(lock)
	lock.global_position = Vector3(0, 0, 0)
	_assert.check(not lock.is_broken(), "3 la cadena nace cerrada")
	var content := lock.content_pickup()
	_assert.check(content != null and not content.visible,
		"3 el contenido no se ve ni se recoge con la cadena puesta")
	lock.broken.connect(func(_l: ChainLock) -> void: _broken_count += 1)
	# Sin disparo no hay apertura: ni el paso del tiempo ni la
	# cercanía abren una cerradura mecánica.
	_assert.check(not lock.is_broken(),
		"3 sin disparo, la cadena sigue cerrada")
	var weapon := _weapon_at(Vector3(0, 1, 3))
	var hit: Node3D = weapon.fire()
	_assert.check(hit == lock, "3 el disparo alcanza la cadena")
	_assert.check(lock.is_broken(), "3 la cadena se rompió de un disparo")
	_assert.check_eq(_broken_count, 1, "3 la rotura se anunció una vez")
	_assert.check(not lock.apply_shot(), "3 lo roto no se vuelve a romper")
	lock.reveal_content()
	_assert.check(content.visible,
		"3 roto el candado, el contenido queda a la vista")
	_assert.check_eq(String(content.get("item_kind")), "shells",
		"3 el contenido son cartuchos")
	_assert.check_eq(int(content.get("shells_amount")), 2,
		"3 el gabinete guarda 2 cartuchos")
	# El arma los recibe en la reserva: el gabinete se paga.
	weapon.call("add_reserve", int(content.get("shells_amount")))
	_assert.check_eq(weapon.get("reserve_ammo"), 2,
		"3 los cartuchos entran en la reserva")
	_free_node(weapon)
	_free_node(lock)


# --- 4 · El cuerpo de la bala dorada ------------------------------

func _test_golden_pickup() -> void:
	_assert.check_eq(GoldenBulletPickup.POSITION_001,
		Vector3(50.5, 0, -18),
		"4 el escondite es el fondo de la Tesorería (K)")
	var gb := GoldenBulletPickup.new()
	add_child(gb)
	gb.global_position = GoldenBulletPickup.POSITION_001
	_assert.check_eq(gb.item_kind, "golden_bullet",
		"4 el cuerpo se recoge como bala dorada")
	var far := Node3D.new()
	add_child(far)
	far.global_position = Vector3(0, 0, 44)  # la entrada del bloque
	gb.tick(0.1, far)
	_assert.check_eq(gb.glint_energy(), 0.0,
		"4 de lejos no hay señal: el destello es solo de cerca")
	_assert.check(gb.collect(), "4 la bala se recoge una vez")
	_assert.check(not gb.collect(), "4 no se recoge dos veces")
	_free_node(far)
	_free_node(gb)


# --- 5 · Integración en el Bloque 001 real -------------------------

func _test_level_integration() -> void:
	var ps: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = ps.instantiate()
	add_child(level)
	var gb: Node = level.find_child("GoldenBullet", true, false)
	_assert.check(gb != null, "5 el 001 trae la bala dorada colocada")
	if gb != null:
		_assert.check_eq((gb as Node3D).position,
			GoldenBulletPickup.POSITION_001,
			"5 la bala está en su escondite de la Tesorería")
	var locks := 0
	var shells_total := 0
	for data in ChainLock.LOCKS_001:
		var node: Node = level.find_child(
			"ChainLock_" + String(data["id"]), true, false)
		_assert.check(node != null,
			"5 el 001 trae el gabinete " + String(data["id"]))
		if node != null:
			locks += 1
			shells_total += int(node.get("shells_inside"))
	_assert.check_eq(locks, 2, "5 son dos los gabinetes de cadena")
	_assert.check_eq(shells_total, 4,
		"5 entre los dos, los 4 cartuchos extra del diseño (≤4)")
	remove_child(level)
	level.free()
