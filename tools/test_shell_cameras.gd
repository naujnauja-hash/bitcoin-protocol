extends Node
## PRUEBA DE LAS CÁMARAS DE LA CÁSCARA — Etapa 2 del Bloque 001
## (diseño del mapa §4.5).
##
## Verifica, contra las reglas aprobadas:
##   1. las constantes (barrido 45 s, exposición continua 1,5 s,
##      EMP 12 s en 8 m) y las 6 cámaras del diseño (J×2, K×2,
##      H×1, I×1) — ninguna en el núcleo y CERO en L;
##   2. el cono barre: la dirección gira con el ciclo y vuelve;
##   3. la exposición es CONTINUA: ver 1,4 s no basta, salir del
##      cono reinicia, y la ocultación total nunca se ve; la
##      parcial alarga la exposición;
##   4. la alerta reporta LA POSICIÓN DE LA CÁMARA, nunca la
##      del cuerpo observado;
##   5. los huecos deliberados: la recepción de MISS BUNNY no
##      está en el cono de H-1 y el callejón central de J no
##      está en el de J-1;
##   6. el EMP apaga solo dentro de su radio, 12 s, y la cámara
##      apagada no ve ni acumula;
##   7. el interruptor por killer (regla de Sr. Stone,
##      2026-12-20, DECISIONES-CIERRE-REGLAS-JUGABILIDAD):
##      funcionales SOLO con «watcher» y «technocrat»; una
##      cámara solo visual en pleno cono no ve, no acumula,
##      no alerta y el EMP no tiene nada que apagar en ella;
##   8. el nivel real: el 001 coloca las 6 cámaras SOLO
##      VISUALES (su killer es THE BANKER): el jugador en
##      pleno cono de J-1 no suma alertas al Director ni
##      exposición, y el 002 no tiene cámaras de cáscara.
##      El comportamiento funcional a nivel de sistema lo
##      cubren los puntos 1–6 (las cámaras creadas a mano
##      nacen funcionales por defecto).

var _assert: TestAssert
var _alert_count := 0
var _last_alert_cam: ShellCamera = null


func _count_alert(cam: ShellCamera) -> void:
	_alert_count += 1
	_last_alert_cam = cam


func _make_cam(data: Dictionary) -> ShellCamera:
	var cam := ShellCamera.new()
	cam.camera_id = String(data["id"])
	cam.watch_point = data["watch"]
	add_child(cam)
	cam.global_position = data["mount"]
	cam.alert_reported.connect(_count_alert)
	return cam


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Constantes y cámaras del diseño ----------------------
	_assert.check(is_equal_approx(ShellCamera.SWEEP_CYCLE, 45.0),
		"cámaras: el barrido dura 45 s (§4.5)")
	_assert.check(is_equal_approx(ShellCamera.EXPOSURE_TO_ALERT, 1.5),
		"cámaras: la alerta exige 1,5 s de exposición (§4.5)")
	_assert.check(is_equal_approx(ShellCamera.EMP_DISABLE_TIME, 12.0),
		"cámaras: el EMP las apaga 12 s (§4.5)")
	_assert.check(is_equal_approx(ShellCamera.EMP_RADIUS, 8.0),
		"cámaras: el EMP alcanza 8 m (§4.5)")
	_assert.check(ShellCamera.CAMERAS_001.size() == 6,
		"cámaras: el Bloque 001 tiene 6 (J×2, K×2, H×1, I×1)")
	var ids: Array = []
	var in_l := 0
	var in_core := 0
	for data in ShellCamera.CAMERAS_001:
		ids.append(String(data["id"]))
		var m: Vector3 = data["mount"]
		if m.x >= -52.0 and m.x <= -28.5 and m.z >= -28.5 \
				and m.z <= 16.5:
			in_l += 1
		if m.x > -28.5 and m.x < 28.5 and m.z > -28.5 \
				and m.z < 16.5:
			in_core += 1
	_assert.check(ids == ["j_oeste", "j_este", "k_tesoreria",
		"k_esclusa", "h_muelle", "i_bombas"],
		"cámaras: ids del diseño §4.5, en orden")
	_assert.check(in_l == 0,
		"cámaras: L lleva CERO cámaras a propósito (ruta ciega)")
	_assert.check(in_core == 0,
		"cámaras: el núcleo no lleva ninguna (tutorial limpio)")
	# El interruptor de la regla (2026-12-20): solo dos killers.
	_assert.check(ShellCamera.cameras_functional_for("watcher"),
		"cámaras: THE WATCHER sí tiene cámaras funcionales")
	_assert.check(ShellCamera.cameras_functional_for("technocrat"),
		"cámaras: THE TECHNOCRAT sí tiene cámaras funcionales")
	_assert.check(not ShellCamera.cameras_functional_for("banker"),
		"cámaras: THE BANKER no — con él son solo visuales")
	_assert.check(not ShellCamera.cameras_functional_for("president"),
		"cámaras: ningún otro killer activa las cámaras")
	_assert.check(not ShellCamera.cameras_functional_for(""),
		"cámaras: sin killer declarado, cámaras apagadas")

	# --- 2. El barrido mueve el cono --------------------------------
	var j1 := _make_cam(ShellCamera.CAMERAS_001[0])
	_assert.check(j1.base_forward().distance_to(Vector2(0, 1)) < 0.01,
		"cámaras: J-1 vigila hacia el sur, a su callejón")
	_assert.check(absf(j1.sweep_offset()) < 0.001,
		"cámaras: en t=0 el barrido mira a su eje")
	j1.tick(ShellCamera.SWEEP_CYCLE * 0.25)
	_assert.check(j1.sweep_offset() > 0.5,
		"cámaras: a un cuarto de ciclo el cono giró a un extremo")
	j1.tick(ShellCamera.SWEEP_CYCLE * 0.75)
	_assert.check(absf(j1.sweep_offset()) < 0.001,
		"cámaras: tras el ciclo completo el cono vuelve a su eje")

	# --- 3. Exposición continua --------------------------------------
	# El cuerpo observado: en el eje de J-1, a 11 m del montaje.
	var watched := Vector3(-40, 0, -36)
	j1.sweep_time = 0.0
	_assert.check(j1.can_see(watched, 0.0),
		"cámaras: el cuerpo en el cono y al alcance se ve")
	_assert.check(not j1.can_see(Vector3(40, 0, -36), 0.0),
		"cámaras: fuera del cono no se ve")
	_assert.check(not j1.can_see(watched, 1.0),
		"cámaras: la ocultación total nunca se ve")
	_alert_count = 0
	_assert.check(not j1.observe(1.4, watched, 0.0),
		"cámaras: 1,4 s de exposición no bastan")
	_assert.check(not j1.observe(0.5, Vector3(40, 0, -36), 0.0),
		"cámaras: salir del cono no alerta")
	_assert.check(is_equal_approx(j1.exposure, 0.0),
		"cámaras: salir del cono REINICIA la exposición (continua)")
	_assert.check(not j1.observe(1.4, watched, 0.0),
		"cámaras: tras reiniciar hay que sumar los 1,5 s enteros")
	_assert.check(j1.observe(0.2, watched, 0.0),
		"cámaras: 1,5 s continuos SÍ alertan")
	_assert.check(_alert_count == 1 and _last_alert_cam == j1,
		"cámaras: la alerta se emite una vez y es de esta cámara")
	# Ocultación parcial (zona oscura 0,7): la exposición corre
	# al 30 % — en 1,5 s reales no llega; necesita ~5 s seguidos.
	_assert.check(not j1.observe(1.5, watched, 0.7),
		"cámaras: con ocultación 0,7, 1,5 s reales no bastan")
	_assert.check(j1.observe(3.6, watched, 0.7),
		"cámaras: con ocultación 0,7, ~5 s continuos sí alertan")

	# --- 4. El reporte es la cámara, nunca el cuerpo ------------------
	_assert.check(j1.last_report_position.distance_to(
		j1.global_position) < 0.01,
		"cámaras: el reporte lleva la posición de LA CÁMARA")
	_assert.check(j1.last_report_position.distance_to(watched) > 5.0,
		"cámaras: el reporte NO lleva la posición del observado")
	_assert.check(j1.alerts_fired == 2,
		"cámaras: la cámara cuenta sus alertas")

	# --- 5. Huecos deliberados -----------------------------------------
	var h1 := _make_cam(ShellCamera.CAMERAS_001[4])
	# La recepción de MISS BUNNY (en torno a la desembocadura
	# del corredor A, al este del muelle): fuera de su cono.
	_assert.check(not h1.can_see(Vector3(0, 0, 26), 0.0),
		"cámaras: la recepción de MISS BUNNY es zona sin cámaras")
	_assert.check(h1.can_see(Vector3(-20, 0, 32), 0.0),
		"cámaras: H-1 sí vigila el muelle (su recurso)")
	# El callejón central de J (la zona oscura, x=0): J-1 no llega.
	_assert.check(not j1.can_see(Vector3(0, 0, -38), 0.0),
		"cámaras: el callejón central queda fuera del barrido de J-1")
	remove_child(h1)
	h1.free()

	# --- 6. EMP ----------------------------------------------------------
	_assert.check(not j1.apply_emp(Vector3(0, 0, 0)),
		"cámaras: un EMP lejano no apaga la cámara")
	_assert.check(j1.is_active(),
		"cámaras: tras el EMP lejano la cámara sigue viva")
	_assert.check(j1.apply_emp(j1.global_position + Vector3(5, 0, 0)),
		"cámaras: un EMP a 5 m SÍ la apaga")
	_assert.check(not j1.is_active(),
		"cámaras: apagada por EMP no está activa")
	_assert.check(not j1.can_see(watched, 0.0),
		"cámaras: apagada no ve")
	_assert.check(not j1.observe(3.0, watched, 0.0),
		"cámaras: apagada no acumula exposición")
	j1.tick(11.9)
	_assert.check(not j1.is_active(),
		"cámaras: a los 11,9 s sigue apagada")
	j1.tick(0.2)
	_assert.check(j1.is_active(),
		"cámaras: a los 12 s vuelve a estar viva")
	remove_child(j1)
	j1.free()

	# --- 7. Modo solo visual (regla 2026-12-20) ---------------------
	# La misma cámara del diseño, pero con functional = false:
	# el cuerpo en pleno cono, a la vista, durante 3 s — nada.
	var prop := _make_cam(ShellCamera.CAMERAS_001[0])
	prop.functional = false
	_alert_count = 0
	_assert.check(not prop.can_see(watched, 0.0),
		"cámaras solo visuales: en pleno cono NO ve a nadie")
	_assert.check(not prop.observe(3.0, watched, 0.0),
		"cámaras solo visuales: 3 s en el cono NO alertan")
	_assert.check(is_equal_approx(prop.exposure, 0.0),
		"cámaras solo visuales: la exposición nunca se acumula")
	_assert.check(prop.alerts_fired == 0 and _alert_count == 0,
		"cámaras solo visuales: cero alertas emitidas")
	_assert.check(not prop.apply_emp(prop.global_position),
		"cámaras solo visuales: el EMP no apaga una utilería")
	_assert.check(prop.is_active(),
		"cámaras solo visuales: no hay nada apagado en ella")
	remove_child(prop)
	prop.free()

	# --- 8. El nivel real --------------------------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var cams := get_tree().get_nodes_in_group("shell_cameras")
	_assert.check(cams.size() == 6,
		"cámaras 001: 6 cámaras en el nivel (hay %d)" % cams.size())
	var positions_ok := cams.size() == 6
	for i in cams.size():
		var want: Dictionary = ShellCamera.CAMERAS_001[i]
		var got := cams[i] as ShellCamera
		if got.camera_id != String(want["id"]) \
				or got.global_position.distance_to(
					want["mount"]) > 0.01:
			positions_ok = false
	_assert.check(positions_ok,
		"cámaras 001: montajes e ids = diseño §4.5")
	var director: Node = level.get_node_or_null("ThreatDirector")
	_assert.check(director != null, "cámaras 001: hay Threat Director")
	var bank: Node3D = level.get_node_or_null("CentralBank")
	_assert.check(bank != null, "cámaras 001: hay Banco Central")
	var player: Node3D = get_tree().get_first_node_in_group("player")
	_assert.check(player != null, "cámaras 001: hay jugador")
	# En el 001 las cámaras son SOLO VISUALES (el killer del
	# bloque es THE BANKER; regla de Sr. Stone, 2026-12-20):
	# las seis nacen con functional = false por el interruptor.
	var all_visual := cams.size() == 6
	for c in cams:
		if (c as ShellCamera).functional:
			all_visual = false
	_assert.check(all_visual,
		"cámaras 001: las 6 son solo visuales con THE BANKER")
	# El jugador se queda en el eje de J-1 (su callejón oeste),
	# en pleno cono, durante el ciclo real del nivel: al ser
	# solo visual no puede alertar, el Director no cuenta nada
	# y J-1 no acumula exposición.
	player.global_position = Vector3(-40, 0, -36)
	var alerts_before := int(director.get("camera_alerts"))
	for i in 25:
		(level as BaseLevel).call("_tick_level_systems", 0.1)
	_assert.check(int(director.get("camera_alerts")) == alerts_before,
		"cámaras 001: la cámara solo visual NO suma alertas al Director")
	var j1_real: ShellCamera = null
	for c in cams:
		if (c as ShellCamera).camera_id == "j_oeste":
			j1_real = c
	_assert.check(j1_real != null and j1_real.alerts_fired == 0,
		"cámaras 001: J-1 no alertó (es decoración del edificio)")
	_assert.check(j1_real != null
		and is_equal_approx(j1_real.exposure, 0.0),
		"cámaras 001: J-1 no acumuló exposición en pleno cono")
	# EMP junto a K-1 por el ciclo del nivel: en una cámara
	# solo visual no hay nada que apagar — queda intacta.
	var k1: ShellCamera = null
	for c in cams:
		if (c as ShellCamera).camera_id == "k_tesoreria":
			k1 = c
	player.global_position = k1.global_position + Vector3(-5, 0, 0)
	(level as BaseLevel).call("_on_emp_level", player.global_position)
	_assert.check(k1.is_active(),
		"cámaras 001: el EMP del nivel no apaga una cámara solo visual")
	_assert.check(j1_real.is_active(),
		"cámaras 001: las demás cámaras quedan intactas")
	remove_child(level)
	level.free()
	await get_tree().process_frame

	# --- Solo del 001 -------------------------------------------------------
	var packed2: PackedScene = load("res://scenes/levels/level_02.tscn")
	var level2: Node = packed2.instantiate()
	add_child(level2)
	await get_tree().physics_frame
	_assert.check(get_tree().get_nodes_in_group(
		"shell_cameras").size() == 0,
		"cámaras: el Bloque 002 no tiene cámaras de cáscara")
	remove_child(level2)
	level2.free()
	_assert.finish()
