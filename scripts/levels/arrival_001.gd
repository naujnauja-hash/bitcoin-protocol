extends Node3D
## TRAMO DE LLEGADA AL BLOQUE 001 — el exterior del Banco, el
## portón del perímetro y el Salón Redondo (documento de diseño:
## MAPA-TRAMO-LLEGADA-001-2026-12-20.md).
##
## NO es un nivel: no hay killer, ni computadoras, ni enemigos.
## Es el momento de llegada que precede al Bloque 001 (decisión de
## Sr. Stone, 2026-12-20): la secuencia EXTERIOR/PORTÓN → SALÓN
## REDONDO → PUERTA AL BLOQUE 001, con Miss Bunny en la entrada
## de todo y el agua en el camino, nunca dentro del Banco.
##
## Este guion solo mueve las dos puertas del tramo (las verjas del
## portón y la puerta del Banco) cuando un cuerpo del jugador se
## acerca, hace girar despacio el globo del Salón y ejecuta la
## conexión final: al cruzar el umbral del vestíbulo, la partida
## pasa al Bloque 001 (LA BÓVEDA DE LOS DEUDORES), cuya Recepción
## (Zona H) es la antesala interior de esta misma puerta.
##
## Y coloca a MISS BUNNY en su puesto (REGLA-BUNNY-ANTES-DEL-
## KILLER-2026-12-21): ella está en la entrada de todo y da la
## bienvenida ANTES de entrar a donde está el killer — aquí abre
## el juego en su marcador MissBunnyEntrada, con el mismo sistema
## completo de su recepción del 001 (cuerpo, telón, guion y
## ojo-vórtice), sin locomoción: presencia de umbral. El tramo no
## tiene HUD, así que sus líneas se muestran en un rótulo sobre
## su puesto (el tramo ya habla con rótulos Label3D).

## La conexión del tramo: la puerta norte del Salón Redondo.
const NEXT_SCENE := "res://scenes/levels/level_01.tscn"

## Apertura 0..1 de cada puerta (la leen las pruebas).
var gate_open_amount := 0.0
var door_open_amount := 0.0
## El cuerpo del jugador cruzó el umbral final del vestíbulo.
var advance_requested := false
## Solo pruebas: con esto activo, cruzar el umbral marca la
## bandera pero NO cambia la escena.
var debug_hold_scene := false

var _gate_target := 0.0
var _door_target := 0.0
var _gate_l: Node3D
var _gate_r: Node3D
var _door_l: Node3D
var _door_r: Node3D
var _globe: Node3D
## Miss Bunny en su puesto de la entrada de todo (su marcador
## manda) y el rótulo que muestra sus líneas en este tramo.
var _miss_bunny: MissBunny = null
var _bunny_label: Label3D = null

## Giro de cada verja sobre su poste al abrir (~100°, hacia dentro).
const GATE_OPEN_ANGLE := 1.75
## Apertura de cada hoja de la puerta del Banco (~106°).
const DOOR_OPEN_ANGLE := 1.85


func _ready() -> void:
	_gate_l = get_node("Porton/GateLeafL")
	_gate_r = get_node("Porton/GateLeafR")
	_door_l = get_node("PuertaBanco/DoorPivotL")
	_door_r = get_node("PuertaBanco/DoorPivotR")
	_globe = get_node("SalonRedondo/Globe")
	(get_node("Porton/GateTrigger") as Area3D).body_entered.connect(
		_on_gate_body)
	(get_node("PuertaBanco/DoorTrigger") as Area3D).body_entered.connect(
		_on_door_body)
	(get_node("PuertaBanco/AdvanceTrigger") as Area3D).body_entered.connect(
		_on_advance_body)
	_colocar_miss_bunny()


## MISS BUNNY en la entrada de todo: se instancia sobre su
## marcador MissBunnyEntrada (−8.5, 0.5, 57.6), construida por
## el constructor del tramo junto a su plataforma, su dosel y su
## telón TelonMissBunny. Ella mira hacia la calle de la que
## llega el jugador (su frente local es +Z y el spawn está a +Z
## de ella: sin rotación ya lo encara), igual que en su
## recepción del 001 mira hacia el muelle.
func _colocar_miss_bunny() -> void:
	_miss_bunny = MissBunny.new()
	_miss_bunny.name = "MissBunny"
	var marker := get_node_or_null("MissBunnyPost/MissBunnyEntrada") as Node3D
	if marker:
		_miss_bunny.position = marker.global_position
	_miss_bunny.line_spoken.connect(_on_bunny_line)
	_miss_bunny.reception_completed.connect(_on_bunny_reception_completed)
	add_child(_miss_bunny)
	# El rótulo de sus líneas, sobre su puesto y de cara a la
	# calle: sin HUD en el tramo, su bienvenida se lee aquí.
	_bunny_label = Label3D.new()
	_bunny_label.name = "MissBunnyLine"
	_bunny_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_bunny_label.width = 700.0
	_bunny_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_bunny_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_bunny_label.font_size = 64
	_bunny_label.pixel_size = 0.006
	_bunny_label.modulate = Color(1.0, 0.95, 0.9)
	_bunny_label.outline_size = 12
	_bunny_label.outline_modulate = Color(0.05, 0.02, 0.03)
	_bunny_label.position = Vector3(-8.5, 3.35, 57.9)
	add_child(_bunny_label)


## Sus líneas van al rótulo de su puesto; los susurros — los
## datos reales que deja caer — se tiñen de rosa pálido.
func _on_bunny_line(text: String, whisper: bool) -> void:
	if _bunny_label:
		_bunny_label.text = text
		_bunny_label.modulate = (Color(1.0, 0.82, 0.85) if whisper
			else Color(1.0, 0.95, 0.9))


## Cumplida la bienvenida, el rótulo se apaga: ella se queda en
## su puesto, en la espera.
func _on_bunny_reception_completed() -> void:
	if _bunny_label:
		_bunny_label.text = ""


func _physics_process(delta: float) -> void:
	gate_open_amount = move_toward(gate_open_amount, _gate_target, delta / 1.6)
	_gate_l.rotation.y = GATE_OPEN_ANGLE * gate_open_amount
	_gate_r.rotation.y = -GATE_OPEN_ANGLE * gate_open_amount
	door_open_amount = move_toward(door_open_amount, _door_target, delta / 1.4)
	_door_l.rotation.y = DOOR_OPEN_ANGLE * door_open_amount
	_door_r.rotation.y = -DOOR_OPEN_ANGLE * door_open_amount
	# El globo del Salón gira despacio, como un monumento vivo.
	_globe.rotation.y += delta * 0.05


func _on_gate_body(_body: Node3D) -> void:
	_gate_target = 1.0


func _on_door_body(_body: Node3D) -> void:
	_door_target = 1.0


func _on_advance_body(body: Node3D) -> void:
	advance_requested = true
	if debug_hold_scene:
		return
	if body.is_in_group("player"):
		get_tree().change_scene_to_file(NEXT_SCENE)
