class_name LedgerTerminal
extends Node3D
## Terminal del Ledger (Etapa 2 del Bloque 001; diseño del mapa
## §4.8 — el dominio sistémico de THE BANKER).
##
## El libro mayor del Banquero: consultar un terminal muestra el
## ESTADO de las zonas del bloque — qué zonas están «calientes»
## (actividad registrada por el Threat Director en esa zona) —
## y NUNCA la posición de nadie: ni del jugador, ni del Banco,
## ni de los drones. La fórmula del estudio DbD adoptado: la
## información de estado es gratis; la de posición se paga
## (Estudio 1 §5.3). Este sistema no conoce posición alguna que
## no sea la suya propia.
##
## Reglas aprobadas (§4.8 y diseño de sonido §4.3):
##  - Consulta sostenida de 3 s junto al terminal ([E] mantenido,
##    dentro del radio); soltar la tecla o alejarse reinicia el
##    avance — consultar es quedarse expuesto ante el libro.
##  - La consulta hace ruido bajo de hackeo: el perfil
##    `ledger_entry` del SoundManager (intensidad 0,5 · radio
##    14 m) — el nivel lo emite como evento al completarse.
##  - Consultar DEJA REGISTRO: el Director anota la costumbre
##    (register_ledger_consult) y suma actividad a la zona del
##    terminal. Usar su libro es útil y a la vez entrar en su
##    contabilidad.
##
## Construcción modular (orden de producción del Bloque 001):
## todos los valores viven AQUÍ; el nivel solo coloca los dos
## terminales, mueve su ciclo y pinta el informe que este
## sistema compone desde los datos del Director.

## Segundos de consulta sostenida para abrir el libro (§4.8).
const CONSULT_TIME := 3.0
## Distancia máxima del jugador para consultar el terminal.
const USE_RANGE := 2.2
## Intensidad del ruido de la consulta (perfil ledger_entry).
const NOISE_INTENSITY := 0.5
## Etiquetas del estado de zona que el libro muestra.
const HEAT_LABELS := ["FRÍA", "TEMPLADA", "CALIENTE"]

## Los 2 terminales del Bloque 001 (§4.8): sala del Ledger de
## J (0, −44) y tesorería de K (+44, −26).
const TERMINALS_001: Array[Dictionary] = [
	{"id": "j_ledger", "center": Vector3(0, 0, -44)},
	{"id": "k_tesoreria", "center": Vector3(44, 0, -26)},
]

## Identificador del terminal (lo asigna el nivel).
var terminal_id := ""
## Avance de la consulta en curso (segundos sostenidos).
var consult_progress := 0.0
## Consultas completadas en este terminal.
var consults_done := 0

signal consulted(terminal: LedgerTerminal)


func _ready() -> void:
	add_to_group("ledger_terminals")
	# Marcador funcional mínimo (el aspecto final es la Etapa
	# 5): consola baja con pantalla en verde fósforo Cipher
	# sobre negro — la capa de pantalla del Ledger según la
	# manifestación del Banquero (§2.2), nunca oro emisivo.
	var body := MeshInstance3D.new()
	var body_mesh := BoxMesh.new()
	body_mesh.size = Vector3(0.9, 1.1, 0.4)
	body.mesh = body_mesh
	body.position.y = 0.55
	var body_mat := StandardMaterial3D.new()
	body_mat.albedo_color = Color(0.13, 0.14, 0.16)
	body_mat.metallic = 0.7
	body_mat.roughness = 0.4
	body.material_override = body_mat
	add_child(body)
	var screen := MeshInstance3D.new()
	var screen_mesh := BoxMesh.new()
	screen_mesh.size = Vector3(0.7, 0.45, 0.05)
	screen.mesh = screen_mesh
	screen.position = Vector3(0, 0.82, -0.2)
	screen.rotation_degrees.x = -18.0
	var screen_mat := StandardMaterial3D.new()
	screen_mat.albedo_color = Color(0.02, 0.08, 0.03)
	screen_mat.emission_enabled = true
	screen_mat.emission = Color(0.2, 1.0, 0.4)
	screen_mat.emission_energy_multiplier = 0.9
	screen.material_override = screen_mat
	screen.name = "Screen"
	add_child(screen)


## ¿Puede el jugador consultar este terminal desde `player_pos`?
func can_use(player_pos: Vector3) -> bool:
	return global_position.distance_to(player_pos) <= USE_RANGE


## Avanza la consulta: exige estar dentro del radio con la
## tecla sostenida durante CONSULT_TIME segundos. Al completar,
## emite `consulted` y devuelve true SOLO en esa llamada. Si el
## jugador se aleja o suelta la tecla, el avance se pierde (lo
## decide el nivel llamando a interrupt_consult, o esta misma
## función al detectar que ya no se cumple la condición).
func consult_tick(delta: float, player_pos: Vector3,
		key_held: bool) -> bool:
	if not key_held or not can_use(player_pos):
		consult_progress = 0.0
		return false
	consult_progress += delta
	if consult_progress < CONSULT_TIME:
		return false
	consult_progress = 0.0
	consults_done += 1
	consulted.emit(self)
	return true


## Interrumpir la consulta pierde el progreso: abrir el libro
## exige los 3 s enteros junto al terminal.
func interrupt_consult() -> void:
	consult_progress = 0.0


## Las zonas del Bloque 001 en orden (A–L): las mismas de la
## tabla ZONES del SoundManager, que es quien decide a qué
## zona pertenece cada posición; aquí solo vive el orden de
## presentación del informe.
const ZONE_IDS: Array[String] = ["A", "B", "C", "D", "E", "F",
	"G", "H", "I", "J", "K", "L"]


## Compone el informe del libro desde los datos del Director:
## SOLO estados de zona (etiqueta por zona, en orden A–L).
## No contiene posiciones, distancias ni direcciones de nadie
## — por construcción: este método solo recibe contadores por
## zona y etiquetas, nunca coordenadas.
func report(director: Node) -> String:
	var lines: Array[String] = ["EL LEDGER — ESTADO DE LAS ZONAS:"]
	var heat: Dictionary = {}
	if director != null and director.has_method("zone_heat"):
		heat = director.call("zone_heat")
	for zid in ZONE_IDS:
		var level := int(heat.get(zid, 0))
		lines.append("Zona %s · %s" % [
			zid, HEAT_LABELS[clampi(level, 0, 2)]])
	return "\n".join(lines)


## Texto de ayuda cuando el jugador está en distancia de uso.
func get_prompt() -> String:
	return "[E] Consultar el Ledger (mantén 3 s)"
