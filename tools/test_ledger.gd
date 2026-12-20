extends Node
## PRUEBA DE LOS TERMINALES DEL LEDGER — Etapa 2 del Bloque 001
## (diseño del mapa §4.8; diseño de sonido §4.3).
##
## Verifica, contra las reglas aprobadas:
##   1. las constantes (consulta 3 s, ruido ledger_entry 0,5) y
##      las 2 posiciones del diseño §4.8 (J y K);
##   2. la lógica pura: consultar exige estar cerca y sostener
##      la tecla los 3 s enteros; soltar o alejarse reinicia;
##   3. el Director: la consulta deja registro (costumbre), la
##      actividad por zona clasifica fría/templada/caliente y
##      una zona vacía no suma;
##   4. el informe: SOLO estados por zona (A–L con etiqueta) —
##      sin coordenadas, sin posiciones de nadie;
##   5. el nivel real: el 001 coloca los 2 terminales, la
##      consulta por el ciclo del nivel registra en el Director
##      y en la telemetría, y el 002 no tiene terminales.

var _assert: TestAssert
var _consult_count := 0


func _count_consult(_term: LedgerTerminal) -> void:
	_consult_count += 1


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Constantes y posiciones aprobadas -------------------
	_assert.check(is_equal_approx(LedgerTerminal.CONSULT_TIME, 3.0),
		"ledger: la consulta dura 3 s (§4.8)")
	_assert.check(is_equal_approx(LedgerTerminal.NOISE_INTENSITY, 0.5),
		"ledger: ruido bajo de hackeo 0,5 (perfil ledger_entry)")
	_assert.check(LedgerTerminal.TERMINALS_001.size() == 2,
		"ledger: el Bloque 001 tiene 2 terminales (§4.8)")
	var j_pos: Vector3 = LedgerTerminal.TERMINALS_001[0]["center"]
	var k_pos: Vector3 = LedgerTerminal.TERMINALS_001[1]["center"]
	_assert.check(j_pos == Vector3(0, 0, -44),
		"ledger: terminal de J en la sala del Ledger (0, −44)")
	_assert.check(k_pos == Vector3(44, 0, -26),
		"ledger: terminal de K en la tesorería (+44, −26)")

	# --- 2. Lógica pura de la consulta ---------------------------
	var term := LedgerTerminal.new()
	term.terminal_id = "TX"
	add_child(term)
	term.global_position = Vector3.ZERO
	term.consulted.connect(_count_consult)
	_consult_count = 0
	_assert.check(not term.can_use(Vector3(9, 0, 0)),
		"ledger: lejos no se puede consultar")
	_assert.check(not term.consult_tick(3.5, Vector3(9, 0, 0), true),
		"ledger: sostener la tecla desde lejos no consulta")
	_assert.check(is_equal_approx(term.consult_progress, 0.0),
		"ledger: desde lejos el avance no suma")
	_assert.check(not term.consult_tick(2.9, Vector3(1, 0, 0), true),
		"ledger: 2,9 s junto al terminal no bastan")
	_assert.check(not term.consult_tick(0.5, Vector3(1, 0, 0), false),
		"ledger: soltar la tecla reinicia la consulta")
	_assert.check(is_equal_approx(term.consult_progress, 0.0),
		"ledger: tras soltar, el avance vuelve a 0")
	_assert.check(not term.consult_tick(2.0, Vector3(1, 0, 0), true),
		"ledger: el avance recomienza desde 0")
	term.interrupt_consult()
	_assert.check(is_equal_approx(term.consult_progress, 0.0),
		"ledger: interrumpir pierde el progreso")
	_assert.check(term.consult_tick(3.1, Vector3(1, 0, 0), true),
		"ledger: 3 s sostenidos completan la consulta")
	_assert.check(_consult_count == 1,
		"ledger: la consulta emite su señal una vez")
	_assert.check(term.consults_done == 1,
		"ledger: el terminal cuenta su consulta")

	# --- 3. El Director: registro y calor por zona ---------------
	var director_script: GDScript = load(
		"res://scripts/managers/threat_director.gd")
	var director: Node = director_script.new()
	add_child(director)
	director.register_ledger_consult("TX")
	_assert.check(int(director.get("ledger_consults")) == 1,
		"ledger: el Director anota la costumbre de consultar")
	_assert.check(int(director.call("zone_heat_level", "J")) == 0,
		"ledger: zona sin actividad = fría")
	director.register_zone_activity("")
	_assert.check(int(director.call("zone_heat_level", "")) == 0,
		"ledger: zona vacía no suma actividad")
	director.register_zone_activity("J")
	_assert.check(int(director.call("zone_heat_level", "J")) == 1,
		"ledger: 1 evento en la zona = templada")
	director.register_zone_activity("J", 2)
	_assert.check(int(director.call("zone_heat_level", "J")) == 2,
		"ledger: 3 eventos en la zona = caliente")
	_assert.check(int(director.call("zone_heat_level", "K")) == 0,
		"ledger: la actividad de J no calienta K")

	# --- 4. El informe: solo estados, nunca posiciones -----------
	var report := term.report(director)
	_assert.check(report.contains("Zona J · CALIENTE"),
		"ledger: el informe muestra el estado caliente de J")
	_assert.check(report.contains("Zona K · FRÍA"),
		"ledger: el informe muestra el estado frío de K")
	var zones_listed := 0
	for zid in LedgerTerminal.ZONE_IDS:
		if report.contains("Zona %s ·" % zid):
			zones_listed += 1
	_assert.check(zones_listed == 12,
		"ledger: el informe lista las 12 zonas A–L")
	_assert.check(not report.contains("-44")
		and not report.contains("44,")
		and not report.contains("("),
		"ledger: el informe no contiene coordenadas de nadie")
	_assert.check(not report.to_lower().contains("jugador")
		and not report.to_lower().contains("banco central"),
		"ledger: el informe no nombra posiciones de nadie")
	remove_child(term)
	term.free()
	remove_child(director)
	director.free()

	# --- 5. El nivel real -----------------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var terms := get_tree().get_nodes_in_group("ledger_terminals")
	_assert.check(terms.size() == 2,
		"ledger 001: 2 terminales en el nivel (hay %d)" % terms.size())
	var positions_ok := terms.size() == 2
	for i in terms.size():
		var want: Dictionary = LedgerTerminal.TERMINALS_001[i]
		var got := terms[i] as LedgerTerminal
		if got.terminal_id != String(want["id"]) \
				or got.global_position.distance_to(want["center"]) > 0.01:
			positions_ok = false
	_assert.check(positions_ok,
		"ledger 001: posiciones e ids = diseño §4.8")
	var tj: LedgerTerminal = null
	for t in terms:
		if (t as LedgerTerminal).terminal_id == "j_ledger":
			tj = t
	_assert.check(tj != null, "ledger 001: existe el terminal de J")
	var player: Node3D = get_tree().get_first_node_in_group("player")
	_assert.check(player != null, "ledger 001: hay jugador")
	player.global_position = tj.global_position + Vector3(1.0, 0, 0)
	await get_tree().physics_frame
	Input.action_press("interact")
	(level as BaseLevel).call("_tick_ledger_terminals", 3.1)
	Input.action_release("interact")
	_assert.check(tj.consults_done == 1,
		"ledger 001: mantener [E] 3 s junto al terminal lo consulta")
	var lvl_director: Node = level.get_node_or_null("ThreatDirector")
	_assert.check(lvl_director != null
		and int(lvl_director.get("ledger_consults")) == 1,
		"ledger 001: el Director del nivel anotó la consulta")
	_assert.check(lvl_director != null
		and int(lvl_director.call("zone_heat_level", "J")) >= 1,
		"ledger 001: la consulta suma actividad a su zona (J)")
	_assert.check(Telemetry.count("ledger_consult") >= 1,
		"ledger 001: la telemetría cuenta la consulta")
	remove_child(level)
	level.free()
	await get_tree().process_frame

	# --- Solo del 001 ----------------------------------------------
	var packed2: PackedScene = load("res://scenes/levels/level_02.tscn")
	var level2: Node = packed2.instantiate()
	add_child(level2)
	await get_tree().physics_frame
	_assert.check(get_tree().get_nodes_in_group(
		"ledger_terminals").size() == 0,
		"ledger: el Bloque 002 no tiene terminales del Ledger")
	remove_child(level2)
	level2.free()
	_assert.finish()
