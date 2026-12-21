extends Node
## PRUEBA DE LA RETROALIMENTACIÓN DE ESTADOS — Paso 2, punto 3
## del plan de cierre de brechas: los estados del jugador y del
## killer se comunican con IMAGEN Y SONIDO, no con etiquetas.
##
## Verifica, contra el diseño de HUD y avisos (§2.1 y §1.2):
##   1. los parámetros: salud sana = sin marca; herido y
##      crítico con viñeta creciente y pulso que se acelera
##      (la respiración pasa a latido); amenaza tranquila =
##      sin marco; persecución y contención con el marco más
##      fuerte y rápido (monotonía estricta en ambos canales);
##   2. la imagen real: las dos viñetas viven en su capa, el
##      alfa aplicado sigue al alfa calculado y el pulso hace
##      oscilar el alfa dentro de su ciclo (mínimo < máximo);
##   3. el sonido de transición: bajar de salud emite el golpe
##      grave, recuperarla el tono suave, entrar en
##      persecución la subida tensa y salir la liberación;
##      repetir el mismo estado NO emite nada;
##   4. en el Bloque 001 real: el nodo StateFeedback vive en
##      el nivel, nace en silencio y sin marca, y un golpe del
##      jugador enciende la viñeta de herido con su señal.

var _assert: TestAssert


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Parámetros de salud y de amenaza ------------------
	var h0 := StateFeedback.health_params(0)
	var h1 := StateFeedback.health_params(1)
	var h2 := StateFeedback.health_params(2)
	_assert.check(not bool(h0.get("active", true))
		and float(h0.get("alpha", 1.0)) == 0.0,
		"estados: sano no lleva marca (la ausencia es el estado)")
	_assert.check(bool(h1.get("active", false))
		and bool(h2.get("active", false)),
		"estados: herido y crítico llevan viñeta")
	_assert.check(float(h1["alpha"]) < float(h2["alpha"]),
		"estados: la viñeta se cierra al empeorar la salud")
	_assert.check(float(h1["period"]) > float(h2["period"]),
		"estados: el pulso se acelera de herido (respiración) a crítico (latido)")
	var t0 := StateFeedback.threat_params(0)
	var t1 := StateFeedback.threat_params(1)
	var t2 := StateFeedback.threat_params(2)
	var t3 := StateFeedback.threat_params(3)
	var t4 := StateFeedback.threat_params(4)
	_assert.check(not bool(t0.get("active", true)),
		"estados: en vigilancia no hay marco de amenaza")
	_assert.check(float(t1["alpha"]) < float(t2["alpha"])
		and float(t2["alpha"]) < float(t3["alpha"])
		and float(t3["alpha"]) < float(t4["alpha"]),
		"estados: el marco crece con el régimen del Banco")
	_assert.check(float(t3["period"]) > 0.0
		and float(t3["period"]) < float(t2["period"])
		and float(t4["period"]) < float(t3["period"]),
		"estados: el marco pulsa y se acelera en persecución y contención")

	# --- 2. La imagen real y su pulso --------------------------
	var fb := StateFeedback.new()
	add_child(fb)
	fb.set_process(false)
	_assert.check(fb.health_rect() != null and fb.threat_rect() != null,
		"estados: las dos viñetas existen")
	_assert.check(fb.health_alpha_now() == 0.0
		and fb.threat_alpha_now() == 0.0,
		"estados: nace sin marca ni marco")
	fb.set_health(1)
	var hmin := 10.0
	var hmax := -1.0
	var t := 0.0
	while t < 3.2:
		fb.call("_process", 0.1)
		t += 0.1
		hmin = minf(hmin, fb.health_alpha_now())
		hmax = maxf(hmax, fb.health_alpha_now())
	_assert.check(hmax > hmin and hmin > 0.0,
		"estados: la viñeta de herido respira (su alfa oscila sin apagarse)")
	_assert.check(is_equal_approx(fb.health_rect().modulate.a,
		fb.health_alpha_now()),
		"estados: el alfa de la viñeta aplicada es el calculado")
	fb.set_threat(3)
	_assert.check(fb.threat_alpha_now() > 0.0
		and is_equal_approx(fb.threat_rect().modulate.a,
			fb.threat_alpha_now()),
		"estados: en persecución el marco se enciende y se aplica")

	# --- 3. El sonido de las transiciones ---------------------
	var cues0 := fb.cue_count
	fb.set_health(1)
	_assert.check(fb.cue_count == cues0,
		"estados: repetir el mismo estado no emite señal")
	fb.set_health(2)
	_assert.check(fb.cue_count == cues0 + 1
		and fb.last_cue == "health_down",
		"estados: bajar a crítico emite el golpe grave")
	fb.set_health(1)
	_assert.check(fb.last_cue == "health_recover",
		"estados: recuperar un estado emite el tono suave")
	fb.set_threat(0)
	var cues1 := fb.cue_count
	fb.set_threat(2)
	_assert.check(fb.cue_count == cues1,
		"estados: subir a búsqueda (sin persecución) no emite señal")
	fb.set_threat(3)
	_assert.check(fb.last_cue == "chase_start",
		"estados: entrar en persecución emite la subida tensa")
	fb.set_threat(1)
	_assert.check(fb.last_cue == "chase_release",
		"estados: salir de la persecución emite la liberación")
	var player := fb.get_node_or_null("CuePlayer") as AudioStreamPlayer
	_assert.check(player != null and player.stream != null,
		"estados: la señal deja su stream cargado en el reproductor")
	remove_child(fb)
	fb.free()

	# --- 4. El Bloque 001 real --------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var lfb := level.get_node_or_null("StateFeedback") as StateFeedback
	_assert.check(lfb != null,
		"estados 001: el nivel tiene su nodo de retroalimentación")
	_assert.check(level.get("_state_feedback") == lfb,
		"estados 001: el nivel guarda la referencia")
	_assert.check(lfb.health_alpha_now() == 0.0
		and lfb.threat_alpha_now() == 0.0 and lfb.cue_count == 0,
		"estados 001: el nivel nace sano, en vigilancia y en silencio")
	var player_node: Node = get_tree().get_first_node_in_group("player")
	_assert.check(player_node != null,
		"estados 001: hay jugador")
	player_node.call("apply_hit")
	level.call("_update_status")
	_assert.check(lfb.health_state() == 1
		and lfb.health_alpha_now() > 0.0
		and lfb.last_cue == "health_down",
		"estados 001: un golpe enciende la viñeta de herido con su señal")
	remove_child(level)
	level.free()
	_assert.finish()
