extends Node
## PRUEBA DEL PULSO DE PROXIMIDAD — Paso 2 del plan de cierre
## de brechas (la capa de retroalimentación): la proximidad
## del perseguidor se OYE (latido por anillos) y el texto del
## HUD queda como apoyo.
##
## Verifica, contra lo aprobado en el Paso 2:
##   1. los parámetros por anillo: sin anillo no hay pulso;
##      al fortalecerse el anillo el latido es más rápido,
##      más alto y algo más agudo (monotonía estricta);
##   2. el ritmo real: conduciendo _process a mano, el anillo
##      interior produce más latidos que el exterior en el
##      mismo tiempo, y fuera de anillo el conteo se detiene;
##      cada latido deja su stream cargado en el reproductor
##      con el volumen del anillo vigente;
##   3. en el Bloque 001 real: el nodo ProximityPulse vive en
##      el nivel, sigue al anillo que calcula la señal (Banco
##      a 5 m = interior activo a su intervalo; lejos = nada).

var _assert: TestAssert


func _drive(pulse: Node, seconds: float, step := 0.05) -> void:
	var t := 0.0
	while t < seconds:
		pulse.call("_process", step)
		t += step


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	const R := ProximitySignal.Ring

	# --- 1. Parámetros por anillo -------------------------------
	var p_none := ProximityPulse.pulse_params(R.NONE)
	var p_outer := ProximityPulse.pulse_params(R.OUTER)
	var p_mid := ProximityPulse.pulse_params(R.MID)
	var p_inner := ProximityPulse.pulse_params(R.INNER)
	_assert.check(not bool(p_none.get("active", true)),
		"pulso: sin anillo no hay latido")
	_assert.check(bool(p_outer.get("active", false))
		and bool(p_mid.get("active", false))
		and bool(p_inner.get("active", false)),
		"pulso: los tres anillos laten")
	_assert.check(float(p_outer["interval"]) > float(p_mid["interval"])
		and float(p_mid["interval"]) > float(p_inner["interval"]),
		"pulso: el latido se acelera al acercarse la amenaza")
	_assert.check(float(p_outer["gain_db"]) < float(p_mid["gain_db"])
		and float(p_mid["gain_db"]) < float(p_inner["gain_db"]),
		"pulso: el latido sube de volumen al acercarse la amenaza")
	_assert.check(float(p_outer["freq"]) < float(p_mid["freq"])
		and float(p_mid["freq"]) < float(p_inner["freq"]),
		"pulso: el tono grave sube algo al acercarse la amenaza")

	# --- 2. El ritmo, conducido a mano ---------------------------
	var pulse := ProximityPulse.new()
	add_child(pulse)
	pulse.set_process(false)
	_assert.check(not pulse.is_active()
		and pulse.current_ring() == R.NONE,
		"pulso: nace en silencio")
	pulse.set_ring(R.OUTER)
	_drive(pulse, 1.5)
	_assert.check(pulse.pulse_count == 0,
		"pulso: a 1,5 s del anillo exterior aún no toca (intervalo 1,6)")
	_drive(pulse, 0.2)
	_assert.check(pulse.pulse_count == 1,
		"pulso: el primer latido llega al cumplirse el intervalo")
	var player := pulse.get_node_or_null("PulsePlayer") as AudioStreamPlayer
	_assert.check(player != null and player.stream != null,
		"pulso: el latido deja su stream cargado en el reproductor")
	_assert.check(player != null and is_equal_approx(player.volume_db,
		float(p_outer["gain_db"])),
		"pulso: el latido suena al volumen de su anillo")
	pulse.set_ring(R.INNER)
	var before_inner := pulse.pulse_count
	_drive(pulse, 1.2)
	_assert.check(pulse.pulse_count - before_inner == 2,
		"pulso: el anillo interior late 2 veces en 1,2 s (intervalo 0,55)")
	pulse.set_ring(R.NONE)
	var before_none := pulse.pulse_count
	_drive(pulse, 5.0)
	_assert.check(pulse.pulse_count == before_none and not pulse.is_active(),
		"pulso: fuera de anillo el latido se detiene")
	remove_child(pulse)
	pulse.free()

	# --- 3. El Bloque 001 real -----------------------------------
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var lp := level.get_node_or_null("ProximityPulse") as ProximityPulse
	_assert.check(lp != null,
		"pulso 001: el nivel tiene su nodo de pulso")
	_assert.check(level.get("_proximity_pulse") == lp,
		"pulso 001: el nivel guarda la referencia del pulso")
	var player_node: Node3D = get_tree().get_first_node_in_group("player")
	var bank: Node3D = get_tree().get_first_node_in_group("central_bank")
	_assert.check(player_node != null and bank != null,
		"pulso 001: hay jugador y Banco")
	bank.global_position = player_node.global_position + Vector3(120, 0, 0)
	level.call("_update_status")
	_assert.check(lp.current_ring() == R.NONE and not lp.is_active(),
		"pulso 001: lejos del Banco, silencio")
	bank.global_position = player_node.global_position + Vector3(5, 0, 0)
	level.call("_update_status")
	_assert.check(lp.current_ring() == R.INNER and lp.is_active()
		and is_equal_approx(lp.current_interval(),
			float(p_inner["interval"])),
		"pulso 001: el Banco a 5 m pone el latido interior a su ritmo")
	remove_child(level)
	level.free()
	_assert.finish()
