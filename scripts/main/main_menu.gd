extends Control
## Menú principal — Fase 1.5, Tarea 7. Replica el diseño de la
## imagen oficial aprobada por Sr. Stone (2026-12-17,
## assets/ui/menu-principal-oficial.png): la propia imagen es el
## fondo vivo (la bóveda inundada) y sobre ella se montan los dos
## paneles funcionales — a la izquierda el logo y las opciones, a
## la derecha el CAMPAIGN CHAIN (§6) con los datos reales de
## Campaign.chain_entries().
##
## Opciones (Tarea 7, paso 2):
## - CONTINUE CHAIN: carga el guardado y entra al bloque en curso.
## - NEW CHAIN: partida nueva (campaña virgen guardada) y entra
##   al bloque 001.
## - La selección de bloque ES el panel CAMPAIGN CHAIN: chips por
##   acto; los completados y el en curso se pueden elegir, los
##   bloqueados se ven pero están deshabilitados, y 019–021 (sin
##   escena construida) se muestran como «PRÓXIMAMENTE».
## - CO-OP 1-5: el cooperativo llega tras la campaña (Directiva,
##   Fase 9.8); el botón existe como en la imagen oficial, con la
##   leyenda de Sr. Stone (1–5 jugadores) y deshabilitado.
## - SETTINGS: sin sistema de ajustes todavía; deshabilitado con
##   «PRÓXIMAMENTE» en vez de una pantalla falsa.
## - QUIT: sale del juego (deshabilitado en Web, donde el
##   navegador no permite cerrar la pestaña desde el juego).

const MINT := Color(0.45, 0.88, 0.64)
const MINT_DIM := Color(0.42, 0.62, 0.52)
const ORANGE := Color(1.0, 0.55, 0.1)
const INK := Color(0.74, 0.79, 0.75)
const FAINT := Color(0.38, 0.44, 0.41)
const PANEL_BG := Color(0.004, 0.022, 0.015, 0.94)

var _campaign: Campaign
var _continue_button: Button
var _chips: Dictionary = {}  # numero de bloque -> Button
var _footer: Label


func _ready() -> void:
	_campaign = GameFlow.load_campaign()
	_build_ui()
	_refresh()
	print("BITCOIN PROTOCOL ", LevelHud.version_string(),
		" — menú principal listo")


# ------------------------------------------------------------------ UI

func _panel_style() -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = PANEL_BG
	s.border_color = MINT_DIM
	s.set_border_width_all(1)
	s.set_corner_radius_all(6)
	s.content_margin_left = 26
	s.content_margin_right = 26
	s.content_margin_top = 22
	s.content_margin_bottom = 22
	return s


func _place_panel(panel: PanelContainer, l: float, t: float,
		r: float, b: float) -> void:
	panel.set_anchors_preset(Control.PRESET_TOP_LEFT)
	panel.anchor_left = l
	panel.anchor_top = t
	panel.anchor_right = r
	panel.anchor_bottom = b
	panel.offset_left = 0
	panel.offset_top = 0
	panel.offset_right = 0
	panel.offset_bottom = 0
	add_child(panel)


func _label(text: String, size: int, color: Color,
		align := HORIZONTAL_ALIGNMENT_LEFT) -> Label:
	var l := Label.new()
	l.text = text
	l.horizontal_alignment = align
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	return l


func _menu_button(text: String) -> Button:
	var b := Button.new()
	b.text = text
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.custom_minimum_size = Vector2(0, 52)
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_font_size_override("font_size", 29)
	b.add_theme_color_override("font_color", INK)
	b.add_theme_color_override("font_hover_color", Color.WHITE)
	b.add_theme_color_override("font_focus_color", ORANGE)
	b.add_theme_color_override("font_disabled_color", FAINT)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0, 0, 0, 0)
	normal.content_margin_left = 18
	var hover := StyleBoxFlat.new()
	hover.bg_color = Color(1.0, 0.55, 0.1, 0.10)
	hover.border_color = ORANGE
	hover.border_width_left = 3
	hover.content_margin_left = 18
	var focus := hover.duplicate() as StyleBoxFlat
	focus.bg_color = Color(1.0, 0.55, 0.1, 0.16)
	b.add_theme_stylebox_override("normal", normal)
	b.add_theme_stylebox_override("hover", hover)
	b.add_theme_stylebox_override("focus", focus)
	b.add_theme_stylebox_override("pressed", focus)
	b.add_theme_stylebox_override("disabled", normal)
	return b


func _build_ui() -> void:
	var bg := TextureRect.new()
	bg.texture = load("res://assets/ui/menu-principal-oficial.png")
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	# --- Panel izquierdo: logo + opciones -------------------------
	var left := PanelContainer.new()
	left.add_theme_stylebox_override("panel", _panel_style())
	_place_panel(left, 0.022, 0.030, 0.300, 0.970)
	var lv := VBoxContainer.new()
	lv.add_theme_constant_override("separation", 10)
	left.add_child(lv)

	lv.add_child(_label(
		"0x3f8a1c9e7b4d02f6  a7f3c91d  4e8b02aa  9d6f31c7  02be77\n"
		+ "SHA-256:  000000000019d6689c085ae16583e1e93",
		12, MINT_DIM))

	var atlas := AtlasTexture.new()
	atlas.atlas = load("res://assets/ui/menu-principal-oficial.png")
	atlas.region = Rect2(120, 75, 360, 300)
	var logo := TextureRect.new()
	logo.texture = atlas
	logo.custom_minimum_size = Vector2(330, 250)
	logo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	lv.add_child(logo)

	_continue_button = _menu_button("CONTINUE CHAIN")
	_continue_button.pressed.connect(ui_continue)
	lv.add_child(_continue_button)
	var new_button := _menu_button("NEW CHAIN")
	new_button.pressed.connect(ui_new_chain)
	lv.add_child(new_button)
	var coop_button := _menu_button("CO-OP 1-5")
	coop_button.disabled = true
	coop_button.tooltip_text = "PRÓXIMAMENTE — el cooperativo llega tras la campaña"
	lv.add_child(coop_button)
	var settings_button := _menu_button("SETTINGS")
	settings_button.disabled = true
	settings_button.tooltip_text = "PRÓXIMAMENTE"
	lv.add_child(settings_button)
	var quit_button := _menu_button("QUIT")
	quit_button.pressed.connect(ui_quit)
	if OS.has_feature("web"):
		quit_button.disabled = true
		quit_button.tooltip_text = "En el navegador, cierra la pestaña"
	lv.add_child(quit_button)

	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	lv.add_child(spacer)

	lv.add_child(_label(
		"01001000 01100101 01111000\na9f2e7a1b c4d006f3  e6122a1b\n"
		+ "decrypting chain... OK\nnode: synced [840000/840000]",
		11, MINT_DIM))
	lv.add_child(_label("THREAT DIRECTOR: ADAPTIVE", 13, MINT_DIM))
	lv.add_child(_label(LevelHud.version_string()
		+ "  //  BLOCK 840,000  //  SHA-256 VERIFIED", 15, MINT))
	_footer = _label("", 13, INK)
	lv.add_child(_footer)
	_refresh_footer()

	# --- Panel derecho: CAMPAIGN CHAIN ----------------------------
	var right := PanelContainer.new()
	right.add_theme_stylebox_override("panel", _panel_style())
	_place_panel(right, 0.769, 0.030, 0.984, 0.970)
	var rv := VBoxContainer.new()
	rv.add_theme_constant_override("separation", 8)
	right.add_child(rv)
	rv.add_child(_label("CAMPAIGN CHAIN", 32, Color.WHITE,
		HORIZONTAL_ALIGNMENT_CENTER))
	rv.add_child(_label("21 BLOCKS  //  5 ACTS", 15, MINT,
		HORIZONTAL_ALIGNMENT_CENTER))
	rv.add_child(HSeparator.new())

	for act in range(1, 6):
		var a: Dictionary = Campaign.ACTS[act]
		rv.add_child(_label("ACT %s  —  %s" % [a["roman"], a["title"]],
			14, MINT))
		var row := HBoxContainer.new()
		row.alignment = BoxContainer.ALIGNMENT_CENTER
		row.add_theme_constant_override("separation", 8)
		rv.add_child(row)
		for n in range(int(a["first"]), int(a["last"]) + 1):
			var chip := _make_chip(n)
			_chips[n] = chip
			row.add_child(chip)
		if act == 5:
			rv.add_child(_label("PRÓXIMAMENTE", 11, FAINT,
				HORIZONTAL_ALIGNMENT_CENTER))

	var rspacer := Control.new()
	rspacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	rv.add_child(rspacer)
	rv.add_child(HSeparator.new())
	rv.add_child(_label("CO-OP 1-5", 24, Color.WHITE,
		HORIZONTAL_ALIGNMENT_CENTER))
	rv.add_child(_label("SOLO: EVERY BLOCK COMPLETABLE", 13, MINT,
		HORIZONTAL_ALIGNMENT_CENTER))


## El pie del menú nombra los gestos de aceptar/volver del
## dispositivo en uso (InputPrompts, diseño de avisos §3.2):
## «[ENTER] / [ESC]» en teclado, «[✕] / [Options]» en
## PlayStation, «[A] / [Menu]» en Xbox. El menú alimenta la
## misma memoria de dispositivo que los niveles.
func _refresh_footer() -> void:
	if _footer:
		_footer.text = InputPrompts.rewrite_prompt(
			"[ENTER] SELECT          [ESC] BACK")


func _input(event: InputEvent) -> void:
	InputPrompts.note_event(event)
	_refresh_footer()


func _make_chip(n: int) -> Button:
	var info := Campaign.block_info(n)
	var chip := Button.new()
	chip.name = "Chip%03d" % n
	chip.text = String(info["label"])
	chip.custom_minimum_size = Vector2(56, 44)
	chip.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	chip.add_theme_font_size_override("font_size", 19)
	chip.pressed.connect(ui_select_block.bind(n))
	var killers: Array = info["killers"]
	if killers.is_empty():
		chip.tooltip_text = String(info["title"])
	else:
		var names: Array = []
		for kid in killers:
			names.append(String(Campaign.killer_info(String(kid))["name"]))
		chip.tooltip_text = "%s — sellado con jefe: %s" % [
			String(info["title"]), ", ".join(names)]
	return chip


func _chip_style(bg: Color, border: Color, width: int,
		killer: bool) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.set_border_width_all(width)
	s.set_corner_radius_all(4)
	if killer:
		# StyleBoxFlat no tiene color por lado en Godot 4.3: el sello
		# de jefe se marca con el borde inferior más grueso.
		s.border_width_bottom = 3
	return s


func _refresh() -> void:
	_campaign = GameFlow.load_campaign()
	var cur := _campaign.current_block()
	_continue_button.disabled = not GameFlow.has_save() or cur == 0
	if cur == 0 and GameFlow.has_save():
		_continue_button.tooltip_text = "Cadena completa — elige un bloque para rejugarlo"
	var entries := _campaign.chain_entries()
	for e in entries:
		var n := int(e["number"])
		var chip: Button = _chips[n]
		var scene := GameFlow.scene_for_block(n)
		var killer := bool(e["killer_sealed"])
		if scene == "":
			chip.disabled = true
			chip.add_theme_color_override("font_disabled_color", FAINT)
			chip.add_theme_stylebox_override("disabled",
				_chip_style(Color(0, 0, 0, 0.25), FAINT, 1, killer))
			continue
		match String(e["state"]):
			"completed":
				chip.disabled = false
				chip.add_theme_color_override("font_color", MINT)
				chip.add_theme_stylebox_override("normal",
					_chip_style(Color(0.10, 0.25, 0.16, 0.35), MINT, 1, killer))
			"current":
				chip.disabled = false
				chip.add_theme_color_override("font_color", ORANGE)
				chip.add_theme_stylebox_override("normal",
					_chip_style(Color(1.0, 0.55, 0.1, 0.14), ORANGE, 2, killer))
			_:
				chip.disabled = true
				chip.add_theme_color_override("font_disabled_color", FAINT)
				chip.add_theme_stylebox_override("disabled",
					_chip_style(Color(0, 0, 0, 0.25), FAINT, 1, killer))
		var hover := _chip_style(Color(1, 1, 1, 0.08),
			chip.get_theme_color("font_color"), 2, killer)
		chip.add_theme_stylebox_override("hover", hover)
		chip.add_theme_stylebox_override("focus", hover)
	if not _continue_button.disabled:
		_continue_button.grab_focus()
	elif _chips.has(1):
		(_chips[1] as Button).grab_focus()


# ------------------------------------------------------------------ acciones

## Continuar: entra al bloque en curso del guardado.
func ui_continue() -> void:
	_campaign = GameFlow.load_campaign()
	var cur := _campaign.current_block()
	if cur == 0:
		return
	var scene := GameFlow.scene_for_block(cur)
	if scene != "":
		get_tree().change_scene_to_file(scene)


## Nueva partida: campaña virgen guardada y entrada al bloque 001.
func ui_new_chain() -> void:
	var fresh := Campaign.new()
	fresh.save_to(GameFlow.SAVE_PATH)
	GameFlow.reset()
	get_tree().change_scene_to_file(GameFlow.scene_for_block(1))


## Selección de bloque desde el CAMPAIGN CHAIN: solo bloques
## desbloqueados y con escena construida.
func ui_select_block(n: int) -> void:
	_campaign = GameFlow.load_campaign()
	if not _campaign.is_unlocked(n):
		return
	var scene := GameFlow.scene_for_block(n)
	if scene != "":
		get_tree().change_scene_to_file(scene)


func ui_quit() -> void:
	get_tree().quit()
