class_name PuzzlePanel
extends Node
## Componente de paneles de rompecabezas — Fase 1.5, Tarea 4 Fase B.
## Construye y refresca los dos paneles que antes cada nivel duplicaba
## en su script: el panel del puzzle del nodo (PuzzlePanel) y el del
## código final (FinalCodePanel), ambos bajo el CanvasLayer "HUD".
## No guarda el estado del puzzle: el nivel le pasa el NodePuzzle /
## FinalCodePuzzle vigente en cada refresco, y los botones emiten
## señales que el nivel resuelve con su lógica de siempre.

signal puzzle_option_chosen(idx: int)
signal final_option_chosen(idx: int)

var puzzle_panel: PanelContainer
var _puzzle_title: Label
var _puzzle_info: Label
var _puzzle_feedback: Label
var _puzzle_buttons: Array[Button] = []

var final_panel: PanelContainer
var _final_title: Label
var _final_info: Label
var _final_feedback: Label
var _final_code_label: Label
var _final_buttons: Array[Button] = []


## final_button_count: número de botones del panel final (en el 001
## original eran 3; sale de los fragmentos del bloque, Condición 1).
func build(hud: CanvasLayer, final_button_count: int) -> void:
	_build_puzzle_ui(hud)
	_build_final_ui(hud, final_button_count)


## Crea el NodePuzzle de un nodo según su ETAPA (parámetro de
## etapa, Tarea 4 Fase B — orden de Sr. Stone para el 014): los
## bloques de una sola etapa siempre piden la etapa 0 y reciben
## el puzzle de `puzzles`/`seeds`; un bloque con nodos de dos
## etapas (el 014, CoreSystem) declara además los diccionarios
## de la etapa 2 y, cuando el nivel reporta etapa >= 1 para ese
## nodo, el puzzle sale de ellos. Sin diccionarios de etapa 2,
## la etapa se ignora y se usa la etapa 1 de siempre.
func make_puzzle(node_id: String, stage: int, puzzles: Dictionary, seeds: Dictionary, puzzles_stage2: Dictionary, seeds_stage2: Dictionary) -> NodePuzzle:
	if stage >= 1 and not puzzles_stage2.is_empty():
		return NodePuzzle.create(String(puzzles_stage2.get(node_id, "hash")), int(seeds_stage2.get(node_id, 1)))
	return NodePuzzle.create(String(puzzles.get(node_id, "hash")), int(seeds.get(node_id, 1)))


func set_puzzle_visible(v: bool) -> void:
	if puzzle_panel:
		puzzle_panel.visible = v


func set_final_visible(v: bool) -> void:
	if final_panel:
		final_panel.visible = v


func refresh_puzzle(puzzle: NodePuzzle, feedback: String) -> void:
	if puzzle == null:
		return
	_puzzle_title.text = puzzle.title()
	_puzzle_info.text = puzzle.instructions()
	if puzzle.puzzle_type == "nonce":
		_puzzle_info.text += "\nNONCE ACTUAL: %d  →  %s…" % [
			puzzle.nonce_current, puzzle.current_hash().substr(0, 20)]
	if puzzle.puzzle_type == "signal":
		# Signal Decryption (Bloque 001, Cisterna): la señal
		# resultante se OBSERVA tras cada ajuste (diseño del
		# sistema de cinco computadoras §3): desplazamiento
		# actual frente a la frecuencia objetivo.
		_puzzle_info.text += "\nDESPLAZAMIENTO ACTUAL: %+d  →  FRECUENCIA OBJETIVO: %+d" % [
			puzzle.signal_current, puzzle.signal_target]
	_puzzle_feedback.text = feedback
	for i in _puzzle_buttons.size():
		var b := _puzzle_buttons[i]
		if i >= puzzle.options.size():
			b.visible = false
			continue
		b.visible = true
		var opt: Dictionary = puzzle.options[i]
		match puzzle.puzzle_type:
			"hash":
				b.text = "nonce %d  →  %s…" % [int(opt["nonce"]), String(opt["hash"]).substr(0, 16)]
			"nonce":
				b.text = "%s  →  probar nonce %d" % [
					String(opt["id"]), puzzle.nonce_current + int(opt["delta"])]
			_:
				b.text = String(opt["label"])
		b.disabled = puzzle.is_placed(i)


func refresh_final(fp: FinalCodePuzzle, feedback: String) -> void:
	if fp == null:
		return
	_final_title.text = fp.title()
	_final_info.text = fp.instructions()
	_final_code_label.text = "CODIGO: %s" % fp.code_so_far()
	_final_feedback.text = feedback
	for i in _final_buttons.size():
		var b := _final_buttons[i]
		if i >= fp.options.size():
			b.visible = false
			continue
		b.visible = true
		b.text = String(fp.options[i]["label"])
		b.disabled = fp.is_placed(i)


func _build_puzzle_ui(hud: CanvasLayer) -> void:
	puzzle_panel = PanelContainer.new()
	puzzle_panel.name = "PuzzlePanel"
	puzzle_panel.set_anchors_preset(Control.PRESET_CENTER)
	puzzle_panel.position = Vector2(-260, -190)
	puzzle_panel.size = Vector2(520, 380)
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 8)
	puzzle_panel.add_child(vbox)
	_puzzle_title = Label.new()
	_puzzle_title.add_theme_font_size_override("font_size", 20)
	_puzzle_title.add_theme_color_override("font_color", Color(1.0, 0.6, 0.2))
	vbox.add_child(_puzzle_title)
	_puzzle_info = Label.new()
	_puzzle_info.add_theme_font_size_override("font_size", 15)
	_puzzle_info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(_puzzle_info)
	for i in 4:
		var b := Button.new()
		b.add_theme_font_size_override("font_size", 16)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		var idx := i
		b.pressed.connect(func() -> void: puzzle_option_chosen.emit(idx))
		vbox.add_child(b)
		_puzzle_buttons.append(b)
	_puzzle_feedback = Label.new()
	_puzzle_feedback.add_theme_font_size_override("font_size", 15)
	vbox.add_child(_puzzle_feedback)
	puzzle_panel.visible = false
	hud.add_child(puzzle_panel)


func _build_final_ui(hud: CanvasLayer, button_count: int) -> void:
	final_panel = PanelContainer.new()
	final_panel.name = "FinalCodePanel"
	final_panel.set_anchors_preset(Control.PRESET_CENTER)
	final_panel.position = Vector2(-260, -170)
	final_panel.size = Vector2(520, 340)
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 8)
	final_panel.add_child(vbox)
	_final_title = Label.new()
	_final_title.add_theme_font_size_override("font_size", 20)
	_final_title.add_theme_color_override("font_color", Color(1.0, 0.6, 0.2))
	vbox.add_child(_final_title)
	_final_info = Label.new()
	_final_info.add_theme_font_size_override("font_size", 15)
	_final_info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(_final_info)
	_final_code_label = Label.new()
	_final_code_label.add_theme_font_size_override("font_size", 22)
	_final_code_label.add_theme_color_override("font_color", Color(1.0, 0.75, 0.3))
	vbox.add_child(_final_code_label)
	for i in maxi(button_count, 0):
		var b := Button.new()
		b.add_theme_font_size_override("font_size", 16)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		var idx := i
		b.pressed.connect(func() -> void: final_option_chosen.emit(idx))
		vbox.add_child(b)
		_final_buttons.append(b)
	_final_feedback = Label.new()
	_final_feedback.add_theme_font_size_override("font_size", 15)
	vbox.add_child(_final_feedback)
	final_panel.visible = false
	hud.add_child(final_panel)
