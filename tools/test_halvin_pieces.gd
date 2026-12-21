extends Node
## PRUEBA DE LOS ESCONDITES DE LAS 5 PIEZAS — Etapa 4 del
## Bloque 001 (PROPUESTA-ESCONDITES-5-PIEZAS aprobada por
## Sr. Stone, 2026-12-20; sistema HalvinPieces).
##
## Verifica, contra la propuesta aprobada y el estudio de
## lógica de escondites:
##   1. las constantes de la señal (destello y «vista» solo de
##      cerca, < 8 m; recogida deliberada a 1,3 m) y que la
##      tabla de escondites lleva los 5 componentes de
##      Frankenstein en sus 5 zonas (C, D, I, L, J);
##   2. el registro puro del sistema: SIN VER -> VISTA (solo
##      con distancia Y línea de visión real: una pared en
##      medio lo impide) -> RECOGIDA (definitiva); el informe
##      de lo que falta nombra lo VISTO con su zona y de lo no
##      visto solo da el conteo (nunca su nombre ni su zona);
##   3. el destello: pulsa de cerca y está apagado de lejos;
##   4. en el nivel real 001: los cuerpos están en sus
##      posiciones del diseño, ya no quedan recogibles de
##      componente de escena, recoger con [E] concede el
##      componente a Frankenstein y la rueda vuelca el conteo;
##   5. la esclusa: con piezas sin recoger, la primera llegada
##      avisa y retiene; la reentrada confirma y completa;
##      con las 5 recogidas, la llegada completa sin aviso.

const PiecesScript := preload("res://scripts/items/halvin_pieces.gd")
const GateScript := preload("res://scripts/items/extraction_gate.gd")

var _assert: TestAssert
var _seen_events: Array = []
var _collected_events: Array = []


func _frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


func _on_seen(id: String) -> void:
	_seen_events.append(id)


func _on_collected(id: String) -> void:
	_collected_events.append(id)


func _make_player() -> CharacterBody3D:
	var p := CharacterBody3D.new()
	var cs := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = 0.45
	cs.shape = sphere
	cs.position.y = 0.95
	p.add_child(cs)
	return p


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Constantes y tabla --------------------------------
	_assert.check(is_equal_approx(PiecesScript.GLINT_RANGE, 8.0),
		"piezas: el destello solo existe a menos de 8 m")
	_assert.check(is_equal_approx(PiecesScript.SEEN_RANGE, 8.0),
		"piezas: lo «visto» se decide al mismo radio de cerca")
	_assert.check(is_equal_approx(PiecesScript.PICKUP_RANGE, 1.3),
		"piezas: recoger es deliberado (1,3 m, menos que el radio común)")
	_assert.check_eq(PiecesScript.PLACEMENTS_001.size(), 5,
		"piezas: la cacería del 001 tiene 5 escondites")
	var ids: Array = []
	for data in PiecesScript.PLACEMENTS_001:
		ids.append(String(data["id"]))
	for c in ["copper_coil", "circuit_board", "wooden_frame",
			"cables", "industrial_parts"]:
		_assert.check(c in ids,
			"piezas: el escondite de %s está en la tabla" % c)
	var zones: Array = []
	for data in PiecesScript.PLACEMENTS_001:
		zones.append(String(data["zone_short"]))
	_assert.check_eq(zones, ["C", "D", "I", "L", "J"],
		"piezas: una por zona, en el orden de coste C, D, I, L, J")

	# --- 2. El sistema solo, con un jugador de apoyo ----------
	var pieces: Node = PiecesScript.new()
	add_child(pieces)
	var player := _make_player()
	add_child(player)
	player.global_position = Vector3(0, 0, 60)
	pieces.call("setup", player)
	pieces.connect("piece_seen", _on_seen)
	pieces.connect("piece_collected", _on_collected)
	await _frames(3)
	_assert.check_eq(int(pieces.call("collected_count")), 0,
		"piezas: el registro nace con 0 recogidas")
	var rep0: Dictionary = pieces.call("missing_report")
	_assert.check_eq(int(rep0["unseen_count"]), 5,
		"piezas: sin ver ninguna, faltan 5 por localizar")
	_assert.check((rep0["seen"] as Array).is_empty(),
		"piezas: sin ver ninguna, el registro no nombra zonas")
	for i in 4:
		pieces.call("tick", 0.3)
	_assert.check_eq(int(pieces.call("state_of", "wooden_frame")),
		PiecesScript.PieceState.UNSEEN,
		"piezas: de lejos (60 m) nada se registra como visto")
	# Vista con línea de visión: 3 m al sur del banco del taller.
	var bench: Node3D = pieces.call("body_of", "wooden_frame")
	_assert.check(bench.global_position.is_equal_approx(
		Vector3(-24.8, 0, -8)),
		"piezas: la Estructura está en el taller de C (-24.8, -8)")
	player.global_position = Vector3(-24.8, 0, -5.0)
	pieces.call("tick", 0.3)
	_assert.check_eq(int(pieces.call("state_of", "wooden_frame")),
		PiecesScript.PieceState.SEEN,
		"piezas: de cerca y a la vista, la pieza se registra VISTA")
	_assert.check_eq(_seen_events, ["wooden_frame"],
		"piezas: la señal de vista sale una sola vez")
	pieces.call("tick", 0.3)
	_assert.check_eq(_seen_events.size(), 1,
		"piezas: lo ya visto no se vuelve a anunciar")
	# Línea de visión cortada por una pared: NO se ve.
	var wall := StaticBody3D.new()
	wall.collision_layer = 1
	wall.collision_mask = 0
	var wcs := CollisionShape3D.new()
	var wbox := BoxShape3D.new()
	wbox.size = Vector3(5, 3, 0.5)
	wcs.shape = wbox
	wall.add_child(wcs)
	wall.global_position = Vector3(24.5, 1.5, -24.2)
	add_child(wall)
	await _frames(2)
	player.global_position = Vector3(24.5, 0, -21.0)
	pieces.call("tick", 0.3)
	_assert.check_eq(int(pieces.call("state_of", "copper_coil")),
		PiecesScript.PieceState.UNSEEN,
		"piezas: tras una pared, la Bobina NO se registra (sin magia)")
	# Rodeando la pared, con la vista libre, sí.
	player.global_position = Vector3(22.0, 0, -25.2)
	pieces.call("tick", 0.3)
	_assert.check_eq(int(pieces.call("state_of", "copper_coil")),
		PiecesScript.PieceState.SEEN,
		"piezas: con la vista libre, la Bobina se registra VISTA")
	remove_child(wall)
	wall.free()
	# El destello: de cerca pulsa; de lejos, apagado. (Sobre la
	# Bobina, ya vista: acercarse a otra pieza aquí la marcaría
	# vista y contaminaría el informe de la sección siguiente.)
	pieces.set("_time", 0.0)
	pieces.call("tick", 0.4)
	var coil_body: Node3D = pieces.call("body_of", "copper_coil")
	_assert.check(float(coil_body.call("glint_energy")) > 1.0,
		"piezas: de cerca, el destello cálido pulsa (%.2f)"
		% float(coil_body.call("glint_energy")))
	var cables_body: Node3D = pieces.call("body_of", "cables")
	_assert.check(is_equal_approx(
		float(cables_body.call("glint_energy")), 0.0),
		"piezas: de lejos, el destello está apagado (sin faros)")
	# Recogida: deliberada y definitiva.
	player.global_position = bench.global_position + Vector3(0, 0, 3.0)
	_assert.check_eq(String(pieces.call("nearest_collectable",
		player.global_position)), "",
		"piezas: a 3 m no se recoge nada (hay que llegar al mueble)")
	player.global_position = bench.global_position + Vector3(0, 0, 1.0)
	_assert.check_eq(String(pieces.call("nearest_collectable",
		player.global_position)), "wooden_frame",
		"piezas: junto al banco, la recogible es la Estructura")
	_assert.check(bool(pieces.call("collect", "copper_coil")),
		"piezas: recoger la Bobina funciona")
	_assert.check_eq(int(pieces.call("state_of", "copper_coil")),
		PiecesScript.PieceState.COLLECTED,
		"piezas: la Bobina queda RECOGIDA")
	_assert.check(not bool(pieces.call("collect", "copper_coil")),
		"piezas: lo recogido no se recoge dos veces")
	_assert.check_eq(_collected_events, ["copper_coil"],
		"piezas: la señal de recogida sale al recoger")
	# La conducta correcta al recoger (arreglo del playtest
	# 2026-12-20): desaparece SOLO la pieza — el mueble del
	# escondite y su colisión permanecen en el mundo. Antes el
	# cuerpo entero se ocultaba y se llevaba el mueble consigo
	# (el jugador recogía un objeto y desaparecía media sala).
	_assert.check(bool(coil_body.get("visible")),
		"piezas: al recoger, el mueble del escondite sigue visible")
	_assert.check(not bool(coil_body.call("piece_visible")),
		"piezas: al recoger, la pieza misma sí desaparece")
	var solids := 0
	for child in coil_body.get_children():
		if child is StaticBody3D:
			solids += 1
	_assert.check(solids >= 1,
		"piezas: al recoger, la colisión del mueble permanece")
	# El informe de lo que falta: lo visto con zona; lo no visto,
	# solo contado — su nombre y su zona NO se filtran al aviso.
	var rep: Dictionary = pieces.call("missing_report")
	_assert.check_eq((rep["seen"] as Array).size(), 1,
		"piezas: queda 1 vista sin recoger (la Estructura)")
	_assert.check_eq(String((rep["seen"] as Array)[0]["id"]),
		"wooden_frame",
		"piezas: la vista sin recoger es la Estructura")
	_assert.check_eq(int(rep["unseen_count"]), 3,
		"piezas: quedan 3 sin localizar (Placa, Cables, Piezas)")
	var warn: String = pieces.call("warning_text")
	_assert.check(warn.contains("Estructura de madera"),
		"piezas: el aviso nombra lo visto")
	_assert.check(warn.contains("C — West Hall"),
		"piezas: el aviso da la zona de lo visto")
	_assert.check(not warn.contains("Placa electrónica"),
		"piezas: el aviso NO filtra el nombre de lo no visto")
	_assert.check(not warn.contains("Cisterna"),
		"piezas: el aviso NO filtra la zona de lo no visto")
	_assert.check_eq(String(pieces.call("seen_zones_text")), "C",
		"piezas: el resumen de zonas vistas es solo «C»")
	var lines: Array = pieces.call("registry_lines")
	_assert.check(String(lines[0]).begins_with("VISTA"),
		"piezas: el registro lee la Estructura como VISTA")
	_assert.check(String(lines[1]).begins_with("RECOGIDA"),
		"piezas: el registro lee la Bobina como RECOGIDA")
	_assert.check(String(lines[2]).begins_with("SIN LOCALIZAR"),
		"piezas: el registro lee la Placa como SIN LOCALIZAR")
	remove_child(player)
	player.free()
	remove_child(pieces)
	pieces.free()

	# La confirmación de la esclusa, como pieza suelta.
	var gate: Node = GateScript.new()
	add_child(gate)
	_assert.check(bool(gate.call("confirm_departure")),
		"esclusa: la primera confirmación cuenta")
	_assert.check(not bool(gate.call("confirm_departure")),
		"esclusa: la confirmación no se repite")
	remove_child(gate)
	gate.free()

	# --- 4. El nivel real 001 ---------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await _frames(2)
	var lp: Node = level.get("_halvin_pieces")
	_assert.check(lp != null,
		"001 piezas: el nivel crea su sistema de escondites")
	_assert.check(level.get_node_or_null("PickupCoil") == null
		and level.get_node_or_null("PickupBoard") == null
		and level.get_node_or_null("PickupFrame") == null
		and level.get_node_or_null("PickupCables") == null
		and level.get_node_or_null("PickupParts") == null,
		"001 piezas: ya no hay recogibles de componente de escena")
	var pickup_count := 0
	for n in get_tree().get_nodes_in_group("pickups"):
		if level.is_ancestor_of(n):
			pickup_count += 1
	_assert.check_eq(pickup_count, 8,
		"001 piezas: el grupo de recogibles = 3 de basura + 5 piezas")
	for data in PiecesScript.PLACEMENTS_001:
		var b: Node3D = lp.call("body_of", String(data["id"]))
		_assert.check(b != null and b.global_position.is_equal_approx(
			data["pos"]),
			"001 piezas: %s está en su escondite del diseño %s"
			% [String(data["id"]), str(data["pos"])])
	var lplayer: Node3D = level.get("_player")
	var lfrank: Node = level.get("_frank")
	var lbench: Node3D = lp.call("body_of", "wooden_frame")
	lplayer.global_position = lbench.global_position + Vector3(0, 0, 1.0)
	level.call("_try_interact")
	_assert.check_eq(int(lfrank.call("components_collected")), 1,
		"001 piezas: [E] junto al banco concede el componente")
	_assert.check(bool(lfrank.get("components")["wooden_frame"]),
		"001 piezas: el componente concedido es la Estructura")
	_assert.check_eq(int(lp.call("state_of", "wooden_frame")),
		PiecesScript.PieceState.COLLECTED,
		"001 piezas: el registro la marca RECOGIDA")
	var snap: Array = level.call("_arsenal_snapshot")
	_assert.check_eq(String(snap[0]["state"]), "PIEZAS 1/5",
		"001 piezas: la rueda vuelca el registro (PIEZAS 1/5)")
	remove_child(level)
	level.free()

	# --- 5. La esclusa: aviso, retención y confirmación -------
	var level2: Node = packed.instantiate()
	add_child(level2)
	await _frames(2)
	var player2: Node = level2.get("_player")
	var gate2: Node = level2.get("_extraction")
	level2.call("_open_exit")
	_assert.check(bool(level2.get("_exit_open")),
		"001 piezas: la salida se abre para la prueba de esclusa")
	level2.call("_on_extraction_body_entered", player2)
	_assert.check(not bool(level2.get("_finished")),
		"001 piezas: con 0/5 recogidas, la esclusa NO completa a la primera")
	_assert.check(bool(level2.get("_departure_warned")),
		"001 piezas: el aviso de la esclusa queda mostrado")
	_assert.check(not bool(gate2.get("departure_confirmed")),
		"001 piezas: aún no hay confirmación de salida")
	_assert.check(Telemetry.count("extraction_departure_warned") >= 1,
		"001 piezas: la telemetría anota el aviso")
	level2.call("_on_extraction_body_entered", player2)
	_assert.check(bool(gate2.get("departure_confirmed")),
		"001 piezas: la reentrada tras el aviso confirma la salida")
	_assert.check(bool(level2.get("_finished")),
		"001 piezas: confirmada, la extracción completa el bloque")
	remove_child(level2)
	level2.free()

	# Con las 5 recogidas, la esclusa no retiene nada.
	var level3: Node = packed.instantiate()
	add_child(level3)
	await _frames(2)
	var lp3: Node = level3.get("_halvin_pieces")
	for data in PiecesScript.PLACEMENTS_001:
		lp3.call("collect", String(data["id"]))
	_assert.check(bool(lp3.call("all_collected")),
		"001 piezas: las 5 se pueden recoger todas")
	var frank3: Node = level3.get("_frank")
	_assert.check(bool(frank3.call("has_all_components")),
		"001 piezas: Frankenstein recibe los 5 componentes")
	level3.call("_open_exit")
	level3.call("_on_extraction_body_entered", level3.get("_player"))
	_assert.check(not bool(level3.get("_departure_warned")),
		"001 piezas: con las 5, no hay aviso que mostrar")
	_assert.check(bool(level3.get("_finished")),
		"001 piezas: con las 5, la extracción completa a la primera")
	remove_child(level3)
	level3.free()
	_assert.finish()
