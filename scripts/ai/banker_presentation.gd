class_name BankerPresentation
extends Node3D
## LA APARICIÓN DE THE BANKER EN EL BLOQUE 001 — OPCIÓN A
## APROBADA por Sr. Stone el 2026-12-20 (MANIFESTACION-THE-
## BANKER-BLOQUE-001-2026-12-19.md §4 y APROBACION-MANIFES-
## TACION-BANKER-OPCION-A-2026-12-20.md). Una presentación
## guionizada de ≈42 s en la Zona J (El Archivo de la Deuda):
## el Banquero sale de su despacho sellado, inspecciona su
## archivo con el puro y las tarjetas CBDC, cuenta lo suyo
## ante su puerta, reacciona SOLO por canales declarados y
## vuelve a su despacho, cuya puerta se sella tras él.
##
## REGLAS DURAS (del manifiesto, no negociables):
## - NO es un encuentro de combate: es una entidad ESCÉNICA,
##   fuera de la FSM del Banco Central — no puede perseguir,
##   golpear ni ser herido; no es objetivo válido de ningún
##   arma (sin colisión, sin grupos de objetivo); el Banco
##   Central sigue patrullando con sus reglas, intacto.
## - Él NO sabe dónde está el jugador: su variante depende
##   solo de canales declarados — visión real con oclusión
##   (Perception, el sistema único), eventos de sonido reales
##   (el bus del SoundManager) y el contacto con una bolsa.
## - No quita el control ni toca el estado del bloque: dura
##   ≈42 s, una sola vez por partida del bloque, y es
##   saltable manteniendo [E] (se abrevia a su beat final).
## - El despacho sigue INACCESIBLE para el jugador: la
##   puerta articulada es visual; un bloqueo invisible en el
##   vano detiene al jugador siempre (como el panel macizo
##   de antes — la prueba de la Zona J lo verifica igual).
##   El Banquero cruza porque su cuerpo es escénico.
##
## ADAPTACIONES DE ESCENA frente al guion del manifiesto
## (la geometría construida manda; registradas en
## CONSTRUCCION-BANKER-EN-PERSONA-2026-12-20.md): el
## callejón central de J está cortado por la fila 2 y el
## Rack R2, así que su paseo recorre el callejón norte (entre
## las filas 3 y 2) hacia el este y vuelve; y la cuenta se
## escenifica ante su puerta con las tarjetas en la mano (el
## terminal del Ledger del 001 vive, en el build, tras la
## pared del despacho: su posición lógica es (0, −44)).

signal line_spoken(text: String)
signal presentation_started
signal presentation_finished(variant: String)

## Duración de los seis beats del guion (§4.3): suman 42 s.
const BEAT_DUR: Array[float] = [3.0, 5.0, 8.0, 10.0, 8.0, 8.0]
## Su paso de dueño: por debajo de su clase de killer
## (4,4 m/s, ADOPTADO-DbD) — no persigue a nadie.
const OWNER_WALK_SPEED := 1.5
## Giro del cuerpo hacia un estímulo o una dirección (rad/s).
const TURN_SPEED := 2.6
## Visión escénica: el mismo cono y distancia del Banco como
## referencia de build (§5.3 del manifiesto): 18 m / 55°.
const VIEW_DISTANCE := 18.0
const VIEW_HALF_ANGLE := 55.0
## Oído escénico: tipos de evento que un hombre oye como
## «algo pasa» (correr, derribar, una puerta, un disparo) y
## el umbral de intensidad efectiva — espejo del
## HEAR_THRESHOLD del SoundManager (0,3): el mismo oído
## declarado para todos.
const HEAR_TYPES: Array[String] = ["run", "rack", "door", "peacemaker", "explosion"]
const HEAR_THRESHOLD := 0.3
## Saltar la aparición: [E] sostenido este tiempo la abrevia
## a su beat final (él entra y la puerta se sella).
const SKIP_HOLD := 0.8
## La puerta de bóveda: apertura hacia dentro del despacho
## y tiempo de recorrido completo del panel.
const DOOR_OPEN_ANGLE := 1.85
const DOOR_SWING_TIME := 2.8

## Posiciones de la escena (mundo; la Zona J construida).
const POS_INSIDE := Vector3(0.0, 0.0, -45.2) # dentro del despacho
const POS_DOORWAY := Vector3(0.0, 0.0, -43.3) # el vano, ya fuera
const POS_FRONT := Vector3(0.0, 0.0, -40.8) # ante su puerta
const POS_EAST := Vector3(8.5, 0.0, -41.2) # el callejón norte, al este
const DOOR_PIVOT_POS := Vector3(-1.5, 0.0, -41.9) # jamb oeste del vano
const DOOR_SOUND_POS := Vector3(0.0, 0.0, -46.0) # el sonido nace en la puerta
const BLOCKER_POS := Vector3(0.0, 1.7, -41.95) # el vano, cerrado al jugador

## Sus frases de cobrador (contenido fijado por el manifiesto
## §4.4: no son amenazas de muerte, son anotaciones en la
## cuenta). El texto fino es trabajo de la Etapa 2/personaje:
## estas dos líneas son PROVISIONALES en su redacción.
const LINE_SEEN := "Queda anotado en la cuenta."
const LINE_BAG := "Ese tintineo también queda anotado."

## Multiplicador de tiempo (las pruebas lo aceleran; en el
## juego vale 1).
var time_scale := 1.0

var _phase := "espera" # espera · beat0..beat5 · terminada
var _t := 0.0 # tiempo dentro del beat en curso
var _nodes_touched := false
var _variant := ""
var _stimulus := Vector3.ZERO
var _perceived := false
var _bag_latched := false
var _bag_pos := Vector3.ZERO
var _skip_timer := 0.0
var _door_angle := 0.0
var _door_target := 0.0
var _beat4_stage := 0
var _beat2_stage := 0
var _beat4_line_sent := false
var _counting := false

var _visual: BankerVisual
var _door_pivot: Node3D
var _player: Node3D
var _sound: Node


## El nivel lo crea y lo deja listo: referencias, la puerta
## articulada con su bloqueo y el cuerpo dentro del despacho.
func setup(player: Node3D, sound: Node, vault_label: Node) -> void:
	_player = player
	_sound = sound
	_build_door(vault_label)
	_visual = BankerVisual.new()
	_visual.name = "BankerBody"
	_visual.position = POS_INSIDE
	_visual.rotation.y = PI # de cara a la puerta (el sur)
	_visual.visible = false
	add_child(_visual)
	if _sound != null and _sound.has_signal("noise_emitted"):
		_sound.connect("noise_emitted", _on_noise_event)


## Un nodo fue tocado (iniciado o completado): la aparición
## queda armada para la siguiente entrada en J (o la actual).
func notify_node_touched() -> void:
	_nodes_touched = true


## Una bolsa del campo se pisó: si la escena está en curso,
## es el canal de la variante (c).
func notify_bag_triggered(bag_pos: Vector3) -> void:
	if _phase.begins_with("beat"):
		_bag_latched = true
		_bag_pos = bag_pos


## ¿La aparición ya ocurrió en esta partida del bloque?
func has_played() -> bool:
	return _phase == "terminada"


## ¿Está en curso ahora mismo?
func is_playing() -> bool:
	return _phase.begins_with("beat")


## La variante aplicada ("" hasta que el beat 4 la decide).
func variant() -> String:
	return _variant


## El ciclo de la escena; lo mueve el nivel en su tick de
## sistemas con el contexto del jugador.
func tick(delta: float, interact_held: bool, bag_attached: bool) -> void:
	if _phase == "terminada":
		return
	var dt := delta * time_scale
	_update_door(dt)
	if _phase == "espera":
		if _nodes_touched and _player != null and _sound != null \
				and String(_sound.zone_at(_player.global_position)) == "J":
			_start()
		return
	_t += dt
	# La ventana de percepción del guion: beats 1 a 3.
	if _phase == "beat1" or _phase == "beat2" or _phase == "beat3":
		_evaluate_vision()
	# El salto: [E] sostenido (sin bolsa puesta que cortar).
	if interact_held and not bag_attached and _phase != "beat5":
		_skip_timer += dt
		if _skip_timer >= SKIP_HOLD:
			_skip_to_final()
			return
	else:
		_skip_timer = 0.0
	match _phase:
		"beat0":
			if _t >= BEAT_DUR[0]:
				_enter_beat(1)
		"beat1":
			if _t >= BEAT_DUR[1]:
				_enter_beat(2)
		"beat2":
			_beat2(dt)
			if _t >= BEAT_DUR[2]:
				_enter_beat(3)
		"beat3":
			_beat3(dt)
			if _t >= BEAT_DUR[3]:
				_enter_beat(4)
		"beat4":
			_beat4(dt)
			if _t >= BEAT_DUR[4]:
				_enter_beat(5)
		"beat5":
			_beat5(dt)


# --- La puerta de bóveda articulada y su bloqueo -------------

func _build_door(vault_label: Node) -> void:
	var mat_metal := StandardMaterial3D.new()
	mat_metal.albedo_color = Color(0.07, 0.07, 0.09)
	mat_metal.metallic = 0.65
	mat_metal.roughness = 0.55
	var mat_oro := StandardMaterial3D.new()
	mat_oro.albedo_color = Color(0.48, 0.38, 0.19)
	mat_oro.metallic = 0.85
	mat_oro.roughness = 0.42 # oro frío y mate: nunca emisivo
	_door_pivot = Node3D.new()
	_door_pivot.name = "PuertaBoveda"
	_door_pivot.position = DOOR_PIVOT_POS
	add_child(_door_pivot)
	var panel := MeshInstance3D.new()
	panel.name = "PanelBoveda"
	var bm := BoxMesh.new()
	bm.size = Vector3(3.0, 3.4, 0.18)
	panel.mesh = bm
	panel.material_override = mat_metal
	panel.position = Vector3(1.5, 1.7, 0.0)
	_door_pivot.add_child(panel)
	# La rueda de la bóveda, en oro frío, sobre la cara sur.
	var rueda := MeshInstance3D.new()
	var tm := TorusMesh.new()
	tm.inner_radius = 0.30
	tm.outer_radius = 0.38
	tm.rings = 28
	tm.ring_segments = 10
	rueda.mesh = tm
	rueda.material_override = mat_oro
	rueda.position = Vector3(1.5, 1.7, 0.14)
	_door_pivot.add_child(rueda)
	var buje := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.07
	cm.bottom_radius = 0.07
	cm.height = 0.10
	buje.mesh = cm
	buje.material_override = mat_oro
	buje.position = Vector3(1.5, 1.7, 0.14)
	buje.rotation_degrees = Vector3(90.0, 0.0, 0.0)
	_door_pivot.add_child(buje)
	# El rótulo BITCOIN del nivel pasa a vivir en la puerta:
	# se mueve con ella al abrirse y vuelve a su sitio al
	# sellarse (el pivote en reposo es la identidad).
	if vault_label != null:
		var padre := vault_label.get_parent()
		if padre != null:
			padre.remove_child(vault_label)
		_door_pivot.add_child(vault_label)
		vault_label.position = Vector3(1.5, 1.8, 0.20)
	# El bloqueo del vano: el despacho es inaccesible para el
	# jugador en el 001, con la puerta abierta o cerrada —
	# exactamente como el panel macizo que sustituye. El
	# Banquero cruza porque su cuerpo es escénico (sin
	# colisión), como manda el manifiesto.
	var blocker := StaticBody3D.new()
	blocker.name = "BloqueoDespacho"
	blocker.collision_layer = 1 # mundo_estatico
	blocker.collision_mask = 0
	# Es geometría del mundo, no conducta: debe colisionar
	# SIEMPRE, aunque este nodo quede deshabilitado (las
	# pruebas de zona apagan los scripts de scripts/ai/ para
	# congelar al Banco, y sin esto el bloqueo heredaba el
	# apagado y el vano quedaba franco — lo cazó test_zone_j).
	blocker.process_mode = Node.PROCESS_MODE_ALWAYS
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(3.0, 3.4, 0.3)
	shape.shape = box
	blocker.add_child(shape)
	blocker.position = BLOCKER_POS
	add_child(blocker)


func _update_door(dt: float) -> void:
	if _door_pivot == null:
		return
	var paso := DOOR_OPEN_ANGLE / DOOR_SWING_TIME * dt
	_door_angle = move_toward(_door_angle, _door_target, paso)
	_door_pivot.rotation.y = _door_angle


## La puerta está sellada (panel cerrado del todo).
func door_sealed() -> bool:
	return _door_angle <= 0.001 and _door_target <= 0.0


# --- El guion, beat a beat ------------------------------------

func _start() -> void:
	_phase = "beat0"
	_t = 0.0
	Telemetry.record("banker_presentation_started", {"zone": "J"})
	presentation_started.emit()
	# Beat 0: el piso se calla y se oye, lejano, una puerta
	# de bóveda que se despresuriza — un evento de sonido
	# REAL emitido desde la puerta, propagado por zonas.
	if _sound != null and _sound.has_method("emit_noise"):
		_sound.emit_noise("vault", DOOR_SOUND_POS)


func _enter_beat(n: int) -> void:
	_phase = "beat%d" % n
	_t = 0.0
	match n:
		1:
			# Beat 1: la puerta se entreabre; su silueta ya
			# está tras ella, de pie en su despacho.
			_door_target = DOOR_OPEN_ANGLE
			if _visual != null:
				_visual.visible = BankerVisual.USE_BANKER_BODY
				_visual.position = POS_INSIDE
				_visual.rotation.y = PI
				_visual.play_state("Idle")
		2:
			_beat2_stage = 0 # el paseo se conduce en _beat2
		3:
			pass # la cuenta se conduce en _beat3
		4:
			_decide_variant()
		5:
			_door_target = DOOR_OPEN_ANGLE


## Beat 2 — sale el dueño: cruza el vano y recorre el
## callejón norte hacia el este, inspeccionando su archivo.
func _beat2(dt: float) -> void:
	# Dos tramos con pestillo: salir al vano y DESPUÉS pasear
	# al este. Sin pestillo, al alejarse del vano la distancia
	# vuelve a superar el umbral y el tramo se reengancha —
	# con pasos grandes (time_scale de prueba) el cuerpo
	# oscilaba en la puerta sin pasear jamás.
	if _beat2_stage == 0:
		var llego := _visual.position.distance_to(POS_DOORWAY) <= 0.3
		if not llego:
			llego = _Avanza(POS_DOORWAY, dt)
		if llego:
			_beat2_stage = 1
		return
	_Avanza(POS_EAST, dt)


## Beat 3 — cuenta lo suyo: vuelve ante su puerta, se gira
## hacia ella (su Ledger vive tras la pared) y repasa la
## cuenta con las tarjetas en la mano.
func _beat3(dt: float) -> void:
	if _visual.position.distance_to(POS_FRONT) > 0.3:
		_Avanza(POS_FRONT, dt)
		return
	if _turn_toward(0.0, dt): # de cara al norte: su puerta
		if not _counting:
			_counting = true
			_visual.set_counting(true)
			_visual.play_state("Count")


## Beat 4 — la variante: (a) no percibido, sigue su
## inspección y se retira; (b) percibido por visión o ruido,
## se gira hacia el estímulo y anota; (c) bolsa pisada, se
## gira hacia el tintineo y anota.
func _beat4(dt: float) -> void:
	if _variant == "a":
		_Avanza(POS_FRONT, dt)
		return
	var dir := _stimulus - _visual.position
	dir.y = 0.0
	if dir.length() < 0.1:
		_Avanza(POS_FRONT, dt)
		return
	var objetivo := atan2(-dir.x, -dir.z)
	match _beat4_stage:
		0:
			if _turn_toward(objetivo, dt):
				_beat4_stage = 1
		1:
			_visual.play_state("Talk")
			if not _beat4_line_sent:
				_beat4_line_sent = true
				line_spoken.emit(LINE_BAG if _variant == "c" else LINE_SEEN)
			if _t >= BEAT_DUR[4] - 2.5:
				_beat4_stage = 2
		2:
			_Avanza(POS_FRONT, dt)


## Beat 5 — se sella: entra en su despacho y la puerta de
## bóveda se cierra tras él. Fin de la escena.
func _beat5(dt: float) -> void:
	# Failsafe del beat final: si algo lo retiene, la escena
	# se cierra igual — él entra y la puerta se sella.
	if _t >= BEAT_DUR[5] + 4.0:
		_visual.position = POS_INSIDE
		_door_angle = 0.0
		_door_target = 0.0
		_finish()
		return
	if _visual.position.distance_to(POS_INSIDE) > 0.4:
		_Avanza(POS_INSIDE, dt)
		return
	_visual.play_state("Idle")
	_door_target = 0.0
	if door_sealed():
		_finish()


func _decide_variant() -> void:
	_beat4_stage = 0
	_beat4_line_sent = false
	_counting = false
	if _visual != null:
		_visual.set_counting(false)
	if _bag_latched:
		_variant = "c"
		_stimulus = _bag_pos
	elif _perceived:
		_variant = "b"
	else:
		_variant = "a"
	Telemetry.record("banker_presentation_variant", {
		"variant": _variant,
		"channel": "bag" if _variant == "c" else ("vision_or_noise" if _variant == "b" else "none"),
	})


func _finish() -> void:
	_phase = "terminada"
	if _visual != null:
		_visual.visible = false
	Telemetry.record("banker_presentation_finished", {"variant": _variant})
	presentation_finished.emit(_variant)


## El salto: la aparición se abrevia a su beat final — él
## entra en su despacho y la puerta se sella.
func _skip_to_final() -> void:
	_skip_timer = 0.0
	if _visual != null:
		_visual.position = POS_FRONT
		_visual.rotation.y = PI
		_visual.set_counting(false)
		_counting = false
	if _variant == "":
		_decide_variant()
	_enter_beat(5)


# --- Movimiento y giro del cuerpo escénico ---------------------

## Avanza hacia un punto a su paso de dueño, girando el
## cuerpo hacia la marcha. Devuelve true al llegar.
func _Avanza(target: Vector3, dt: float) -> bool:
	if _visual == null:
		return true
	var to := target - _visual.position
	to.y = 0.0
	var dist := to.length()
	if dist <= 0.05:
		_visual.play_state("Idle")
		return true
	var dir := to / dist
	_turn_toward(atan2(-dir.x, -dir.z), dt)
	var paso := minf(OWNER_WALK_SPEED * dt, dist)
	_visual.position += dir * paso
	_visual.play_state("Walk")
	return dist - paso <= 0.05


## Gira el cuerpo hacia un ángulo absoluto; true al llegar.
func _turn_toward(objetivo: float, dt: float) -> bool:
	if _visual == null:
		return true
	var actual := _visual.rotation.y
	var diff := wrapf(objetivo - actual, -PI, PI)
	var paso := TURN_SPEED * dt
	if absf(diff) <= paso:
		_visual.rotation.y = objetivo
		return true
	_visual.rotation.y = actual + signf(diff) * paso
	return false


# --- Percepción: solo canales declarados -----------------------

## Visión real con oclusión (Perception, el sistema único),
## evaluada durante los beats 1 a 3. Escondido = no visible:
## lo decide esta capa ANTES de preguntar, como con el Banco.
func _evaluate_vision() -> void:
	if _perceived or _visual == null or _player == null:
		return
	if bool(_player.get("is_hiding")):
		return
	var concealment := 0.0
	if _player.has_method("effective_concealment"):
		concealment = float(_player.effective_concealment())
	var space := _visual.get_world_3d().direct_space_state
	var fwd := -_visual.global_transform.basis.z
	fwd.y = 0.0
	var excl: Array[RID] = []
	var res := Perception.check(space, _visual.eye_position(), fwd,
		_player, VIEW_DISTANCE, VIEW_HALF_ANGLE, excl, concealment)
	if bool(res.get("visible", false)):
		_perceived = true
		_stimulus = _player.global_position


## El bus de sonido real: un evento lo bastante fuerte en su
## posición, durante los beats 1 a 3, es haberlo oído.
func _on_noise_event(event: Dictionary) -> void:
	if _perceived:
		return
	if not (_phase == "beat1" or _phase == "beat2" or _phase == "beat3"):
		return
	var tipo := String(event.get("type", ""))
	if not HEAR_TYPES.has(tipo):
		return
	if _visual == null or _sound == null:
		return
	var pos := Vector3.ZERO
	if event.has("position"):
		pos = event["position"]
	var eff := float(_sound.effective_intensity(tipo, pos, _visual.position))
	if eff >= HEAR_THRESHOLD:
		_perceived = true
		_stimulus = pos
