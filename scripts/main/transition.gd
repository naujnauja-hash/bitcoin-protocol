extends Control
## Pantalla de transición entre bloques — Fase 1.5, Tarea 7,
## paso 3. Al abrirse la salida de un bloque, BaseLevel guarda la
## compleción con Campaign y registra el resultado en GameFlow;
## esta pantalla lo presenta (bloque completado, acto cerrado con
## su fragmento de Satoshi si lo hay, nombre del siguiente bloque)
## y carga la escena que sigue. Avanza sola a los pocos segundos
## o en cuanto el jugador pulsa una tecla/botón. Si la cadena se
## completó, felicita y vuelve al menú principal.

const MINT := Color(0.45, 0.88, 0.64)
const MINT_DIM := Color(0.42, 0.62, 0.52)
const ORANGE := Color(1.0, 0.55, 0.1)
const INK := Color(0.74, 0.79, 0.75)
const AUTO_ADVANCE_SECONDS := 4.0

var _advanced := false
var _timer := 0.0

var title_label: Label
var detail_label: Label
var next_label: Label


func _ready() -> void:
	var bg := ColorRect.new()
	bg.color = Color(0.002, 0.012, 0.008)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 14)
	center.add_child(v)

	title_label = _make_label("", 46, Color.WHITE)
	v.add_child(title_label)
	detail_label = _make_label("", 19, MINT)
	v.add_child(detail_label)
	var sep := HSeparator.new()
	sep.custom_minimum_size = Vector2(420, 0)
	v.add_child(sep)
	next_label = _make_label("", 30, ORANGE)
	v.add_child(next_label)
	v.add_child(_make_label("CARGANDO…  ·  PULSA UNA TECLA PARA CONTINUAR",
		13, INK))

	_present()
	set_process(true)


func _make_label(text: String, size: int, color: Color) -> Label:
	var l := Label.new()
	l.text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	return l


func _present() -> void:
	var done := GameFlow.completed_block
	if done <= 0:
		# Sin escape registrado (entrada directa a la escena):
		# la pantalla se comporta como un simple pase al menú.
		title_label.text = "BITCOIN PROTOCOL"
		detail_label.text = ""
		next_label.text = "MENÚ PRINCIPAL"
		return
	var info := Campaign.block_info(done)
	title_label.text = "BLOQUE %s COMPLETADO" % String(info["label"])
	var detail := "%s  ·  ACTO %s — %s" % [
		String(info["title"]), String(info["act_roman"]),
		String(info["act_title"])]
	if GameFlow.act_completed > 0:
		detail += "\nACTO %s COMPLETADO — FRAGMENTO DE SATOSHI %d/5" % [
			String(info["act_roman"]), GameFlow.satoshi_fragments]
	detail_label.text = detail
	if GameFlow.campaign_complete or GameFlow.next_block == 0:
		next_label.text = "LA CADENA ESTÁ COMPLETA"
	elif GameFlow.scene_for_block(GameFlow.next_block) == "":
		next_label.text = "SIGUIENTE: %s — PRÓXIMAMENTE" % \
			String(Campaign.block_info(GameFlow.next_block)["label"])
	else:
		var ni := Campaign.block_info(GameFlow.next_block)
		next_label.text = "SIGUIENTE: %s — %s" % [
			String(ni["label"]), String(ni["title"])]


func _process(delta: float) -> void:
	_timer += delta
	if _timer >= AUTO_ADVANCE_SECONDS:
		advance()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_pressed() and not event.is_echo():
		advance()


## Carga la escena que sigue: el siguiente bloque, o el menú si la
## cadena terminó o el siguiente bloque aún no está construido.
func advance() -> void:
	if _advanced:
		return
	_advanced = true
	var target := GameFlow.MENU_SCENE
	if not GameFlow.campaign_complete and GameFlow.next_block > 0:
		var scene := GameFlow.scene_for_block(GameFlow.next_block)
		if scene != "":
			target = scene
	get_tree().change_scene_to_file(target)
