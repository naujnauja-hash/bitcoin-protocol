class_name ArsenalWheel
extends CanvasLayer
## Rueda radial del arsenal — Etapa 3 (EL JUGADOR) del Bloque 001,
## diseño aprobado en DISENO-RUEDA-ARSENAL-2026-12-19.md.
##
## Mantener [Tab] (teclado) o [L1/LB] (mando) — la acción
## «inventory» — abre la rueda; el ratón o el stick derecho apuntan
## a una pieza; soltar la tecla confirma la selección. La rueda es
## SELECCIÓN, no pausa: el árbol no se detiene, pero en solitario
## el tiempo se frena mucho mientras está abierta (decisión de
## trabajo del diseño, reversible: SOLO_TIME_SCALE). Lo que no se
## tiene se ve apagado en su hueco y no se puede confirmar.
##
## Este componente NO conoce el inventario: recibe la foto del
## arsenal (ArsenalSystem.wheel_snapshot) al abrirse y emite
## wheel_confirmed(pieza) al cerrarse con confirmación; el nivel
## valida la selección contra su ArsenalSystem. Los nombres y el
## orden salen del propio snapshot, en el orden fijo de la rueda.

signal wheel_confirmed(piece: String)
signal wheel_closed

## Tiempo frenado en solitario con la rueda abierta (diseño §Uso).
const SOLO_TIME_SCALE := 0.05
## Radio muerto del apuntado: por debajo, se conserva la pieza
## destacada (ni el ratón quieto ni el stick en reposo la mueven).
const DEAD_ZONE := 0.30
## Radio de la rueda en píxeles y tamaño de cada hueco.
const WHEEL_RADIUS := 150.0

const PIECE_NAMES := {
	"halvin": "LA HALVIN-GUN",
	"ghost": "GHOST",
	"peacemaker": "PEACEMAKER",
	"emp": "EMP",
	"flipper": "FLIPPER",
	"bala_dorada": "BALA DORADA",
}
const COLOR_OWNED := Color(0.85, 0.9, 1.0)
const COLOR_LOCKED := Color(0.35, 0.38, 0.4)
const COLOR_HIGHLIGHT := Color(1.0, 0.55, 0.1)
const COLOR_SELECTED := Color(0.45, 0.88, 0.64)

var is_open := false
var highlighted := ""
var _snapshot: Array = []
var _labels := {}
var _center_label: Label = null
var _hint_label: Label = null
## Orden VIVO de los huecos: el del snapshot al abrir. Sin la
## bala dorada son los cinco de siempre; con ella en el bolsillo
## entra un sexto hueco (la rueda la muestra solo cuando se
## tiene — decisión 2026-12-20).
var _order: Array = []


func _init() -> void:
	layer = 90
	visible = false


func _ready() -> void:
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.45)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var ring := Control.new()
	ring.custom_minimum_size = Vector2(560, 420)
	center.add_child(ring)
	_center_label = Label.new()
	_center_label.text = "ARSENAL"
	_center_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_center_label.add_theme_font_size_override("font_size", 20)
	_center_label.add_theme_color_override("font_color", COLOR_SELECTED)
	_center_label.position = Vector2(190, 190)
	_center_label.size = Vector2(180, 30)
	ring.add_child(_center_label)
	_hint_label = Label.new()
	_hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint_label.add_theme_font_size_override("font_size", 14)
	_hint_label.add_theme_color_override("font_color", COLOR_OWNED)
	_hint_label.position = Vector2(190, 226)
	_hint_label.size = Vector2(180, 24)
	ring.add_child(_hint_label)
	# Etiquetas para los cinco huecos fijos y para el hueco
	# condicional de la bala dorada: su posición se calcula al
	# abrir, según el orden vivo (cinco o seis sectores).
	var all_pieces: Array = ArsenalSystem.WHEEL_ORDER.duplicate()
	all_pieces.append(ArsenalSystem.GOLDEN_PIECE)
	for piece in all_pieces:
		var lab := Label.new()
		lab.name = "Wheel_" + piece
		lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lab.add_theme_font_size_override("font_size", 17)
		lab.size = Vector2(220, 44)
		lab.visible = false
		ring.add_child(lab)
		_labels[piece] = lab


## Coloca las etiquetas según el orden vivo: tantos sectores
## como piezas trae el snapshot, la primera arriba y el resto
## en sentido horario. Las piezas fuera del snapshot se ocultan.
func _layout_labels() -> void:
	for piece in _labels.keys():
		(_labels[piece] as Label).visible = false
	for i in _order.size():
		var piece := String(_order[i])
		var lab := _labels.get(piece) as Label
		if lab == null:
			continue
		var ang := -PI / 2.0 + TAU * float(i) / float(_order.size())
		var pos := Vector2(280, 210) + Vector2(cos(ang), sin(ang)) * WHEEL_RADIUS
		lab.position = pos - Vector2(110, 22)
		lab.visible = true


## Abre la rueda con la foto del arsenal. La pieza destacada al
## abrir es la seleccionada del snapshot (o la primera propia).
func open_wheel(snapshot: Array) -> void:
	_snapshot = snapshot
	_order = []
	for entry in _snapshot:
		_order.append(String(entry.get("piece", "")))
	_layout_labels()
	highlighted = ""
	# Con la dorada cargada, DOS entradas salen seleccionadas (la
	# pistola que la lleva y la propia bala): manda la bala, que
	# es lo que hay en la mano — por eso se sigue recorriendo
	# hasta ella en vez de parar en la primera.
	for entry in _snapshot:
		if bool(entry.get("selected", false)) and bool(entry.get("owned", false)):
			highlighted = String(entry.get("piece", ""))
			if highlighted == ArsenalSystem.GOLDEN_PIECE:
				break
	if highlighted == "":
		for entry in _snapshot:
			if bool(entry.get("owned", false)):
				highlighted = String(entry.get("piece", ""))
				break
	is_open = true
	visible = true
	Engine.time_scale = SOLO_TIME_SCALE
	_refresh()


## Cierra la rueda y restaura el tiempo. Con confirmación, emite
## la pieza destacada SOLO si se tiene; devuelve la pieza
## confirmada o "" si no hubo confirmación válida.
func close_wheel(confirm: bool) -> String:
	if not is_open:
		return ""
	is_open = false
	visible = false
	Engine.time_scale = 1.0
	var piece := ""
	if confirm and highlighted != "" and _entry_owned(highlighted):
		piece = highlighted
	wheel_closed.emit()
	if piece != "":
		wheel_confirmed.emit(piece)
	return piece


## Apuntado por vector (ratón desde el centro, o stick derecho):
## divide el círculo en tantos sectores como piezas, con la
## primera (HALVIN) arriba y el orden de la rueda en sentido
## horario. Dentro de la zona muerta conserva la destacada.
func highlight_from_vector(v: Vector2) -> String:
	if v.length() < DEAD_ZONE:
		return highlighted
	if _order.is_empty():
		return highlighted
	var a := wrapf(atan2(v.y, v.x) + PI / 2.0, 0.0, TAU)
	var sector := TAU / float(_order.size())
	var idx := int(floor((a + sector / 2.0) / sector)) % _order.size()
	highlighted = String(_order[idx])
	_refresh()
	return highlighted


func _process(_delta: float) -> void:
	if not is_open:
		return
	var stick := Vector2(
		Input.get_joy_axis(0, JOY_AXIS_RIGHT_X),
		Input.get_joy_axis(0, JOY_AXIS_RIGHT_Y))
	if stick.length() >= DEAD_ZONE:
		highlight_from_vector(stick)


func _input(event: InputEvent) -> void:
	if not is_open:
		return
	if event is InputEventMouseMotion:
		var mm := event as InputEventMouseMotion
		var center := get_viewport().get_visible_rect().size / 2.0
		highlight_from_vector((mm.position - center) / WHEEL_RADIUS)


func _entry_owned(piece: String) -> bool:
	for entry in _snapshot:
		if String(entry.get("piece", "")) == piece:
			return bool(entry.get("owned", false))
	return false


## Texto de estado vivo de un hueco, sin inventar: sin dato (-1)
## no se pinta conteo; lo no propio se lee BLOQUEADO.
static func state_text(entry: Dictionary) -> String:
	if not bool(entry.get("owned", false)):
		return "BLOQUEADO"
	var piece := String(entry.get("piece", ""))
	if piece == "peacemaker" or piece == "ghost":
		var ammo := int(entry.get("ammo", -1))
		var reserve := int(entry.get("reserve", -1))
		if ammo >= 0 and reserve >= 0:
			return "%d/%d" % [ammo, reserve]
		if ammo >= 0:
			return "%d" % ammo
		return "LISTA"
	if piece == "emp":
		var charges := int(entry.get("charges", -1))
		if charges >= 0:
			return "%d CARGAS" % charges
		return "LISTO"
	var st := String(entry.get("state", ""))
	return st if st != "" else "LISTO"


func _refresh() -> void:
	for entry in _snapshot:
		var piece := String(entry.get("piece", ""))
		var lab := _labels.get(piece) as Label
		if lab == null:
			continue
		var owned := bool(entry.get("owned", false))
		var marker := "  " if piece != highlighted else "▸ "
		lab.text = "%s%s\n%s" % [marker, String(PIECE_NAMES.get(piece, piece.to_upper())), state_text(entry)]
		if piece == highlighted:
			lab.add_theme_color_override("font_color", COLOR_HIGHLIGHT)
		elif owned:
			lab.add_theme_color_override("font_color", COLOR_OWNED)
		else:
			lab.add_theme_color_override("font_color", COLOR_LOCKED)
	if _center_label:
		_center_label.text = "ARSENAL · %s" % String(PIECE_NAMES.get(highlighted, "—"))
	if _hint_label:
		# Aviso de disparo (Paso 2, cierre de la capa de
		# avisos): si la pieza destacada es un arma de fuego
		# que se tiene, la rueda enseña el gesto de disparar
		# con el glifo del dispositivo en uso — hasta hoy
		# nada nombraba esa tecla/gatillo.
		var hint := ""
		if (highlighted == "peacemaker" or highlighted == "ghost") \
				and _entry_owned(highlighted):
			hint = InputPrompts.rewrite_prompt("[V] Disparar")
		_hint_label.text = hint
