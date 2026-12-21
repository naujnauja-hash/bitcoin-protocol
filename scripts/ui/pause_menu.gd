class_name PauseMenu
extends CanvasLayer
## Menú de pausa en nivel — Fase 1.5, Tarea 7 (flujo completo:
## menú → juego → pausa → fin de bloque → vuelta). BaseLevel lo
## crea en cada nivel, igual que LevelHud y PuzzlePanel. Vive en
## una capa alta y con PROCESS_MODE_ALWAYS: sigue recibiendo
## entrada con el árbol en pausa, que es lo que le permite
## reanudar con la misma tecla que lo abrió (acción «pause», Esc).
##
## Opciones: REANUDAR (cierra y sigue la partida) y VOLVER AL
## MENÚ (despausa y cambia a la escena principal).

const MINT := Color(0.45, 0.88, 0.64)
const ORANGE := Color(1.0, 0.55, 0.1)
const INK := Color(0.74, 0.79, 0.75)
const PANEL_BG := Color(0.004, 0.022, 0.015, 0.94)

var _resume_button: Button
var _hint: Label


func _init() -> void:
	layer = 100
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false


func _ready() -> void:
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.55)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var panel := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = PANEL_BG
	style.border_color = Color(0.42, 0.62, 0.52)
	style.set_border_width_all(1)
	style.set_corner_radius_all(6)
	style.content_margin_left = 44
	style.content_margin_right = 44
	style.content_margin_top = 30
	style.content_margin_bottom = 30
	panel.add_theme_stylebox_override("panel", style)
	center.add_child(panel)

	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	panel.add_child(v)
	var title := Label.new()
	title.text = "PAUSA"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 36)
	title.add_theme_color_override("font_color", Color.WHITE)
	v.add_child(title)
	_resume_button = _make_button("REANUDAR")
	_resume_button.pressed.connect(close_pause)
	v.add_child(_resume_button)
	var menu_button := _make_button("VOLVER AL MENÚ")
	menu_button.pressed.connect(_back_to_menu)
	v.add_child(menu_button)
	_hint = Label.new()
	_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint.add_theme_font_size_override("font_size", 13)
	_hint.add_theme_color_override("font_color", INK)
	v.add_child(_hint)
	_refresh_hint()


## La pista de reanudar nombra la tecla/botón de pausa del
## dispositivo en uso (InputPrompts): «[ESC]» en teclado,
## «[Options]»/«[Menu]» en mando. Se redibuja al abrir el
## menú y al cambiar de dispositivo con el menú abierto.
func _refresh_hint() -> void:
	if _hint:
		_hint.text = InputPrompts.rewrite_prompt(
			"[ESC] REANUDAR")


func _input(event: InputEvent) -> void:
	# Cierre de la capa de avisos (Paso 2): el menú alimenta
	# la misma memoria de dispositivo que el nivel (es
	# idempotente con el registro de BaseLevel) y redibuja
	# su pista si está abierto.
	InputPrompts.note_event(event)
	if visible:
		_refresh_hint()


func _make_button(text: String) -> Button:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(300, 48)
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_font_size_override("font_size", 24)
	b.add_theme_color_override("font_color", INK)
	b.add_theme_color_override("font_hover_color", Color.WHITE)
	b.add_theme_color_override("font_focus_color", ORANGE)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0, 0, 0, 0)
	var hover := StyleBoxFlat.new()
	hover.bg_color = Color(1.0, 0.55, 0.1, 0.14)
	b.add_theme_stylebox_override("normal", normal)
	b.add_theme_stylebox_override("hover", hover)
	b.add_theme_stylebox_override("focus", hover)
	b.add_theme_stylebox_override("pressed", hover)
	return b


func open_pause() -> void:
	if visible:
		return
	_refresh_hint()
	visible = true
	get_tree().paused = true
	_resume_button.grab_focus()


func close_pause() -> void:
	if not visible:
		return
	visible = false
	get_tree().paused = false


func _back_to_menu() -> void:
	get_tree().paused = false
	visible = false
	get_tree().change_scene_to_file(GameFlow.MENU_SCENE)


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("pause"):
		close_pause()
		get_viewport().set_input_as_handled()
