class_name LevelHud
extends Node
## Componente de HUD de nivel — Fase 1.5, Tarea 4 Fase B.
## Dueño de las etiquetas del CanvasLayer "HUD" de la escena
## (ObjectiveLabel, StatusLabel, PromptLabel, HackLabel, MessageLabel
## y BigLabel): los niveles calculan los textos y este componente los
## presenta. También es el ÚNICO lugar de donde sale la cadena de
## versión del HUD: application/config/version del proyecto
## (antes cada nivel llevaba su literal, p. ej. "v0.12" en el 001).

var _objective: Label
var _status: Label
var _prompt: Label
var _hack: Label
var _message: Label
var _big: Label
var _proximity: Label
var _aim_reticle: Label


static func version_string() -> String:
	return "v" + String(ProjectSettings.get_setting("application/config/version", "0.31"))


func setup(hud: CanvasLayer) -> void:
	_objective = hud.get_node_or_null("ObjectiveLabel") as Label
	_status = hud.get_node_or_null("StatusLabel") as Label
	_prompt = hud.get_node_or_null("PromptLabel") as Label
	_hack = hud.get_node_or_null("HackLabel") as Label
	_message = hud.get_node_or_null("MessageLabel") as Label
	_big = hud.get_node_or_null("BigLabel") as Label
	# Lectura visual MÍNIMA de la señal de proximidad (diseño de
	# HUD §2.6): una etiqueta propia bajo la de estado, creada
	# aquí para no tocar las escenas ni la huella dorada (que
	# solo lee las etiquetas originales). Dice el anillo, jamás
	# la dirección ni qué amenaza lo alimenta.
	_proximity = Label.new()
	_proximity.name = "ProximityLabel"
	_proximity.position = Vector2(16, 62)
	_proximity.add_theme_font_size_override("font_size", 16)
	_proximity.add_theme_color_override("font_color",
		Color(0.85, 0.9, 1.0))
	hud.add_child(_proximity)
	# Retícula de puntería (decisión de Sr. Stone, 2026-12-21:
	# apuntar con las pistolas enseña la mira): una cruz en el
	# centro exacto de la pantalla, creada aquí por el mismo
	# motivo que la de proximidad — no tocar las escenas ni la
	# huella dorada. Solo se ve mientras el jugador apunta.
	_aim_reticle = Label.new()
	_aim_reticle.name = "AimReticleLabel"
	_aim_reticle.text = "+"
	_aim_reticle.set_anchors_preset(Control.PRESET_CENTER)
	_aim_reticle.offset_left = -24.0
	_aim_reticle.offset_top = -24.0
	_aim_reticle.offset_right = 24.0
	_aim_reticle.offset_bottom = 24.0
	_aim_reticle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_aim_reticle.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_aim_reticle.add_theme_font_size_override("font_size", 30)
	_aim_reticle.add_theme_color_override("font_color",
		Color(1.0, 1.0, 1.0, 0.9))
	_aim_reticle.visible = false
	hud.add_child(_aim_reticle)


func set_objective(text: String) -> void:
	if _objective:
		_objective.text = text


func set_prompt(text: String) -> void:
	if _prompt:
		# Paso 2, punto 2: el glifo del aviso sale del
		# dispositivo en uso (InputPrompts); en teclado el
		# texto pasa intacto. Este es el ÚNICO embudo de
		# prompts de nivel: todo «[E] …» del juego pasa
		# por aquí.
		_prompt.text = InputPrompts.rewrite_prompt(text)


func set_status(text: String, alert: bool) -> void:
	if _status == null:
		return
	_status.text = text
	_status.add_theme_color_override("font_color",
		Color(1.0, 0.25, 0.2) if alert else Color(0.85, 0.9, 1.0))


func set_hack(text: String) -> void:
	if _hack:
		_hack.text = text


## Señal de proximidad: "" fuera del anillo exterior (sin
## rastro); dentro, solo el nombre del anillo (HUD §2.6).
func set_proximity(text: String) -> void:
	if _proximity:
		_proximity.text = text


## Retícula de puntería: visible solo mientras el jugador
## apunta con una pistola (decisión 2026-12-21).
func set_aim_reticle(active: bool) -> void:
	if _aim_reticle:
		_aim_reticle.visible = active


func show_big(text: String) -> void:
	if _big:
		_big.text = text
		_big.visible = true


func show_message(text: String, seconds: float) -> void:
	if _message == null:
		return
	# Paso 2 (cierre de la capa de avisos): los mensajes de
	# ayuda/contexto pasan por el mismo embudo que los
	# prompts — sus tokens («[E]», «[Q]») salen con el
	# glifo del dispositivo en uso; en teclado el texto
	# pasa intacto. La comparación del tween usa el texto
	# ya reescrito, que es el que la etiqueta muestra.
	var shown := InputPrompts.rewrite_prompt(text)
	_message.text = shown
	var tw := create_tween()
	tw.tween_interval(seconds)
	tw.tween_callback(func() -> void:
		if _message and _message.text == shown:
			_message.text = "")
