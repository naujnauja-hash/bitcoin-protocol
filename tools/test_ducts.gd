extends Node
## PRUEBA DEL TRÁNSITO POR CONDUCTOS — Etapa 2 del Bloque 001
## (diseño del mapa §4.2; GDD §3G/§3I).
##
## Verifica, contra las reglas aprobadas:
##   1. las constantes (radio de entrada 2,2 m, gateo 1,0 m/s,
##      ocultación total 1,0) y los 2 enlaces del diseño
##      (bombas→C y técnico→J) con sus bocas exactas;
##   2. de pie NO se entra (la boca mide 1,1 m; el cuerpo de
##      1,8 m no cabe) y lejos de una boca tampoco;
##   3. el tránsito es LENTO y temporizado: dura la distancia
##      entre bocas a velocidad de gateo, no es instantáneo, y
##      a mitad de camino el jugador sigue dentro;
##   4. dentro: el punto del jugador es el punto intermedio —
##      dentro del vano del muro, donde el Banco no cabe — y
##      su ocultación efectiva es total;
##   5. la dirección se invierte según la boca de entrada;
##   6. el nivel real: el 001 coloca los 2 enlaces, [E] de pie
##      junto a la boca de bombas NO entra, [E] agachado SÍ,
##      el ciclo de ticks lo saca por la boca de C con la
##      telemetría contando entrada y salida, el enlace
##      técnico→J funciona en el sentido contrario, y el 002
##      no tiene conductos.

var _assert: TestAssert
var _started_count := 0
var _completed_count := 0


func _count_started(_link: DuctLink) -> void:
	_started_count += 1


func _count_completed(_link: DuctLink) -> void:
	_completed_count += 1


func _make_link(data: Dictionary) -> DuctLink:
	var duct := DuctLink.new()
	duct.link_id = String(data["id"])
	duct.mouth_a = data["mouth_a"]
	duct.mouth_b = data["mouth_b"]
	add_child(duct)
	duct.transit_started.connect(_count_started)
	duct.transit_completed.connect(_count_completed)
	return duct


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Constantes y enlaces del diseño ----------------------
	_assert.check(is_equal_approx(DuctLink.ENTRY_RANGE, 2.2),
		"conductos: el radio de entrada es 2,2 m")
	_assert.check(is_equal_approx(DuctLink.CRAWL_SPEED, 1.0),
		"conductos: el gateo va a 1,0 m/s (lento, §4.2)")
	_assert.check(is_equal_approx(DuctLink.CONCEALMENT, 1.0),
		"conductos: la ocultación dentro es total (1,0)")
	_assert.check(DuctLink.LINKS_001.size() == 2,
		"conductos: el Bloque 001 tiene 2 enlaces (§4.2)")
	var ids: Array = []
	for data in DuctLink.LINKS_001:
		ids.append(String(data["id"]))
	_assert.check(ids == ["bombas_c", "tecnico_j"],
		"conductos: ids del diseño §4.2, en orden")
	var bombas := _make_link(DuctLink.LINKS_001[0])
	_assert.check(bombas.mouth_a.distance_to(Vector3(-30, 0, 13)) < 0.01,
		"conductos: la boca de bombas está en L (-30, 13)")
	_assert.check(bombas.mouth_b.distance_to(Vector3(-26, 0, 13)) < 0.01,
		"conductos: la boca de C está en el núcleo (-26, 13)")
	var tecnico := _make_link(DuctLink.LINKS_001[1])
	_assert.check(tecnico.mouth_a.distance_to(Vector3(-34, 0, -26.5)) < 0.01,
		"conductos: la boca del técnico está en L (-34, -26,5)")
	_assert.check(tecnico.mouth_b.distance_to(Vector3(-34, 0, -30.5)) < 0.01,
		"conductos: la boca del Archivo está en J (-34, -30,5)")
	_assert.check(is_equal_approx(bombas.span(), 4.0),
		"conductos: el enlace de bombas salva 4,0 m de muro y zonas")
	_assert.check(is_equal_approx(bombas.full_transit_time(), 4.0),
		"conductos: el tránsito completo dura 4,0 s a gateo")

	# --- 2. De pie no se entra; lejos tampoco ----------------------
	_assert.check(not bombas.can_enter(bombas.mouth_a, false),
		"conductos: DE PIE junto a la boca no se puede entrar")
	_assert.check(not bombas.can_enter(Vector3(0, 0, 0), true),
		"conductos: agachado pero lejos de las bocas no se entra")
	_assert.check(bombas.can_enter(bombas.mouth_a, true),
		"conductos: agachado junto a la boca SÍ se puede entrar")
	_assert.check(not bombas.start_transit(bombas.mouth_a, false),
		"conductos: el arranque de pie es rechazado")
	_assert.check(bombas.state == DuctLink.DuctState.IDLE,
		"conductos: tras el rechazo el enlace sigue libre")

	# --- 3/4. El tránsito: lento, dentro del vano ------------------
	_started_count = 0
	_completed_count = 0
	_assert.check(bombas.start_transit(bombas.mouth_a, true),
		"conductos: el arranque agachado desde L funciona")
	_assert.check(_started_count == 1,
		"conductos: el arranque se emite una vez")
	_assert.check(bombas.entry_mouth.distance_to(bombas.mouth_a) < 0.01
		and bombas.exit_mouth.distance_to(bombas.mouth_b) < 0.01,
		"conductos: entrar por A sale por B")
	_assert.check(bombas.midpoint().x >= -29.0 and bombas.midpoint().x <= -28.0,
		"conductos: el punto intermedio está DENTRO del muro oeste (x=%.1f)" % bombas.midpoint().x)
	_assert.check(not bombas.transit_tick(3.9),
		"conductos: a los 3,9 s el tránsito NO ha terminado (no es instantáneo)")
	_assert.check(bombas.transit_fraction() > 0.9
		and bombas.transit_fraction() < 1.0,
		"conductos: a los 3,9 s va el ~97 % del gateo")
	_assert.check(not bombas.can_enter(bombas.mouth_b, true),
		"conductos: con el enlace ocupado no se puede volver a entrar")
	_assert.check(bombas.transit_tick(0.2),
		"conductos: a los 4,1 s el tránsito se completa")
	_assert.check(_completed_count == 1 and bombas.transits_completed == 1,
		"conductos: la compleción se emite y se cuenta una vez")
	_assert.check(bombas.state == DuctLink.DuctState.IDLE,
		"conductos: tras salir el enlace queda libre")

	# --- 5. Dirección inversa ---------------------------------------
	_assert.check(tecnico.start_transit(tecnico.mouth_b, true),
		"conductos: el arranque desde J (boca B) funciona")
	_assert.check(tecnico.entry_mouth.distance_to(tecnico.mouth_b) < 0.01
		and tecnico.exit_mouth.distance_to(tecnico.mouth_a) < 0.01,
		"conductos: entrar por B sale por A")
	_assert.check(tecnico.midpoint().z > -29.0 and tecnico.midpoint().z < -28.0,
		"conductos: el punto intermedio del técnico está dentro del muro sur de J")
	_assert.check(tecnico.transit_tick(10.0),
		"conductos: el tránsito inverso también se completa")
	remove_child(bombas)
	bombas.free()
	remove_child(tecnico)
	tecnico.free()

	# --- 6. El nivel real ----------------------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var ducts := get_tree().get_nodes_in_group("duct_links")
	_assert.check(ducts.size() == 2,
		"conductos 001: 2 enlaces en el nivel (hay %d)" % ducts.size())
	var player: Node3D = get_tree().get_first_node_in_group("player")
	_assert.check(player != null, "conductos 001: hay jugador")
	var real_bombas: DuctLink = null
	var real_tecnico: DuctLink = null
	for d in ducts:
		if (d as DuctLink).link_id == "bombas_c":
			real_bombas = d
		if (d as DuctLink).link_id == "tecnico_j":
			real_tecnico = d
	_assert.check(real_bombas != null and real_tecnico != null,
		"conductos 001: están los dos enlaces del diseño")
	# De pie junto a la boca de bombas: [E] NO entra.
	player.global_position = Vector3(-30, 0, 13)
	(level as BaseLevel).call("_try_interact")
	_assert.check(not bool(player.get("in_duct")),
		"conductos 001: [E] de pie junto a la boca NO entra")
	_assert.check(real_bombas.state == DuctLink.DuctState.IDLE,
		"conductos 001: el enlace sigue libre tras el intento de pie")
	# Agachado (acción real: el controlador la reescribe desde
	# Input cada frame físico): [E] SÍ entra.
	Input.action_press("crouch")
	await get_tree().physics_frame
	await get_tree().physics_frame
	_assert.check(bool(player.get("is_crouching")),
		"conductos 001: el jugador está agachado para entrar")
	var enters_before := Telemetry.count("duct_enter")
	(level as BaseLevel).call("_try_interact")
	_assert.check(bool(player.get("in_duct")),
		"conductos 001: [E] agachado entra en el conducto")
	_assert.check(player.global_position.distance_to(
		Vector3(-28, 0, 13)) < 1.6,
		"conductos 001: dentro, el jugador está en el vano del muro (x=%.2f)" % player.global_position.x)
	_assert.check(is_equal_approx(
		float(player.call("effective_concealment")), 1.0),
		"conductos 001: dentro, la ocultación efectiva es total")
	_assert.check(Telemetry.count("duct_enter") == enters_before + 1,
		"conductos 001: la telemetría cuenta la entrada")
	# El ciclo real del nivel: 3,9 s no bastan; 4,1 s sacan por C.
	for i in 39:
		(level as BaseLevel).call("_tick_level_systems", 0.1)
	_assert.check(bool(player.get("in_duct")),
		"conductos 001: a los 3,9 s de ciclo sigue dentro")
	var exits_before := Telemetry.count("duct_exit")
	for i in 2:
		(level as BaseLevel).call("_tick_level_systems", 0.1)
	_assert.check(not bool(player.get("in_duct")),
		"conductos 001: a los 4,1 s de ciclo ya salió")
	_assert.check(Vector2(player.global_position.x,
		player.global_position.z).distance_to(
		Vector2(-26, 13)) < 0.01,
		"conductos 001: sale por la boca de C (-26, 13), en el núcleo")
	_assert.check(Telemetry.count("duct_exit") == exits_before + 1,
		"conductos 001: la telemetría cuenta la salida")
	_assert.check(real_bombas.transits_completed == 1,
		"conductos 001: el enlace de bombas cuenta su tránsito")
	# El enlace del técnico, en sentido J → L, por el ciclo real.
	player.global_position = Vector3(-34, 0, -30.5)
	await get_tree().physics_frame
	(level as BaseLevel).call("_try_interact")
	_assert.check(bool(player.get("in_duct")),
		"conductos 001: agachado en J entra en el conducto del técnico")
	for i in 41:
		(level as BaseLevel).call("_tick_level_systems", 0.1)
	_assert.check(not bool(player.get("in_duct"))
		and Vector2(player.global_position.x,
			player.global_position.z).distance_to(
			Vector2(-34, -26.5)) < 0.01,
		"conductos 001: sale por la boca del cuarto técnico, en L")
	Input.action_release("crouch")
	remove_child(level)
	level.free()
	await get_tree().process_frame

	# --- Solo del 001 ----------------------------------------------------
	var packed2: PackedScene = load("res://scenes/levels/level_02.tscn")
	var level2: Node = packed2.instantiate()
	add_child(level2)
	await get_tree().physics_frame
	_assert.check(get_tree().get_nodes_in_group("duct_links").size() == 0,
		"conductos: el Bloque 002 no tiene conductos del 001")
	remove_child(level2)
	level2.free()
	_assert.finish()
