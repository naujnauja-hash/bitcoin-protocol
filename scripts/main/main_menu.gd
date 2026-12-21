extends Control
## Menú principal — rediseño del 2026-12-20 sobre la imagen
## oficial de Sr. Stone (la versión de las banderas CBDC: la
## institución se anuncia CBDC y el Bitcoin es la
## resistencia, como manda su directiva de señalética).
##
## El fondo es el arte oficial LIMPIO (assets/concepto-final/
## menu-fondo-limpio-2026-12-20.webp): la misma imagen con
## los cinco botones dibujados ELIMINADOS y la atmósfera
## reconstruida — logo, la fachada del BANCO CENTRAL y el
## protagonista vienen en el arte; botones no trae ninguno.
## El arte CON los botones dibujados (menu-principal-
## oficial-2026-12-20.jpg) queda como referencia de
## concepto: de él se MIDIERON los cinco paneles (BTN_RECTS)
## y sobre el fondo limpio viven solo los botones REALES —
## CAMPAÑA · ONLINE · WALLET · SETTINGS · QUIT — en esos
## mismos huecos medidos, ni más anchos ni más altos. Así
## ningún botón dibujado asoma bajo el real (veredicto de
## Sr. Stone del 2026-12-20: «No se ve igual», con el
## fantasma de los paneles pintados transparentándose).
## El aspecto de los botones reales reproduce el de los
## dibujados (corrección de Sr. Stone del 2026-12-20: «No se
## ven como su UI»): paneles PARALELOGRAMO inclinados de
## cristal oscuro con degradado, un icono por botón a la
## izquierda de la etiqueta y, en el botón con el foco, el
## borde y el resplandor NARANJA BITCOIN con el icono en
## naranja — como el CAMPAÑA del arte. Las texturas se
## generan con tools/generar_texturas_menu.py y viven en
## assets/ui/menu/; el foco es una textura de solo borde y
## resplandor que se dibuja sobre el estado base. Los
## paneles secundarios heredan el mismo lenguaje (los
## botones de panel usan las mismas texturas; el contenedor
## lleva el borde naranja coherente). No queda ninguna
## interfaz falsa visible: lo que se ve, funciona.
##
## Conducta honesta de cada botón (la auditoría del
## 2026-12-20 prohibió la deuda de presentación):
## - CAMPAÑA: abre las dos formas de jugar la cadena —
##   «CAMPAÑA» (en solitario: continuar / nueva partida /
##   elegir bloque, el flujo real de siempre; al bloque 001 se
##   entra por su tramo de llegada, su apertura) y «CAMPAÑA EN
##   COOPERATIVO» (la MISMA campaña en grupo de 1–5, decisión
##   de Sr. Stone: la campaña ES el cooperativo, sin modos
##   separados). Hoy el cooperativo muestra su panel de «en
##   desarrollo»: es el Paso 6 y no hay ni una línea de red.
## - ONLINE: el modo en línea distinto, aún indefinido;
##   panel de «en desarrollo», sin simular partida.
## - WALLET: sin sistema de billetera diseñado todavía;
##   panel sobrio de «en desarrollo».
## - SETTINGS: ajustes REALES (GameSettings): volumen
##   general, sensibilidad del ratón y calidad gráfica,
##   aplicados al momento y guardados.
## - QUIT: sale del juego; en Web queda deshabilitado con la
##   explicación VISIBLE bajo el botón (el navegador no
##   permite cerrar la pestaña desde el juego).

const ORANGE := Color(1.0, 0.55, 0.1)
const INK := Color(0.88, 0.91, 0.94)
const FAINT := Color(0.45, 0.52, 0.58)
const PANEL_BG := Color(0.004, 0.010, 0.020, 0.93)

# Texturas del lenguaje visual del arte (generadas por
# tools/generar_texturas_menu.py): panel paralelogramo en
# estado base y hover, overlay de foco (borde y resplandor
# naranja, centro transparente) y los cinco iconos en trazo
# blanco — el color del icono lo da el tema del botón
# (icon_*_color): claro en reposo, naranja con el foco.
const TEX_PANEL := preload("res://assets/ui/menu/panel_normal.png")
const TEX_PANEL_HOVER := preload("res://assets/ui/menu/panel_hover.png")
const TEX_PANEL_FOCO := preload("res://assets/ui/menu/panel_foco.png")
const ICON_CAMPANA := preload("res://assets/ui/menu/icon_campana.png")
const ICON_ONLINE := preload("res://assets/ui/menu/icon_online.png")
const ICON_WALLET := preload("res://assets/ui/menu/icon_wallet.png")
const ICON_SETTINGS := preload("res://assets/ui/menu/icon_settings.png")
const ICON_QUIT := preload("res://assets/ui/menu/icon_quit.png")

# Márgenes nine-patch de las texturas de panel: dentro de
# ellos viven completas las esquinas anguladas y el
# resplandor; el centro (degradado) se estira sin deformar.
const TEX_MARGIN_X := 64.0
const TEX_MARGIN_Y := 18.0

# Huecos de los cinco paneles dibujados en el arte oficial
# CON botones (menu-principal-oficial-2026-12-20.jpg,
# 1179×664), medidos panel a panel sobre el arte el
# 2026-12-20 (bordes por píxel + rejilla sobre la columna):
# cada rectángulo es la CAJA del paralelogramo dibujado —
# esquina inferior izquierda a esquina superior derecha —
# ni un píxel más ancho ni más alto que el panel del arte.
# Esquinas medidas (px, sup-izq → inf-der): CAMPAÑA
# (102,248)→(322,304) · ONLINE (115,316)→(317,368) ·
# WALLET (123,378)→(310,429) · SETTINGS (128,439)→(303,490)
# · QUIT (132,500)→(296,551). La columna se estrecha hacia
# abajo (perspectiva del arte) y el borde superior va
# desplazado ≈13 px a la derecha del inferior: esa
# inclinación vive en las texturas (SLANT del generador).
const BTN_RECTS := {
	"campana": Rect2(0.0746, 0.3735, 0.2120, 0.0843),
	"online": Rect2(0.0865, 0.4759, 0.1934, 0.0783),
	"wallet": Rect2(0.0933, 0.5693, 0.1807, 0.0768),
	"settings": Rect2(0.0975, 0.6611, 0.1705, 0.0768),
	"quit": Rect2(0.1009, 0.7530, 0.1612, 0.0768),
}

var _campaign: Campaign
var _continue_button: Button
var _chips: Dictionary = {}  # numero de bloque -> Button

var _panel: PanelContainer
var _view_mode: VBoxContainer
var _view_chain: VBoxContainer
var _view_info: VBoxContainer
var _view_settings: VBoxContainer
var _info_title: Label
var _info_body: Label
var _info_back_to_mode := false
var _main_buttons: Dictionary = {}  # clave -> Button
var _opener: Button  # botón principal que abrió el panel


func _ready() -> void:
	GameSettings.apply_on_boot(get_viewport())
	SettingsApplier.ensure_installed(get_tree())
	_campaign = GameFlow.load_campaign()
	_build_ui()
	_refresh()
	(_main_buttons["campana"] as Button).grab_focus()
	print("BITCOIN PROTOCOL ", LevelHud.version_string(),
		" — menú principal listo")


# ------------------------------------------------------------------ UI

func _panel_style() -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = PANEL_BG
	# El contenedor hereda el lenguaje del arte con su borde
	# naranja coherente (tenue: cubre media pantalla) y las
	# esquinas casi rectas de los paneles angulados.
	s.border_color = Color(1.0, 0.55, 0.1, 0.35)
	s.set_border_width_all(1)
	s.set_corner_radius_all(2)
	s.content_margin_left = 30
	s.content_margin_right = 30
	s.content_margin_top = 26
	s.content_margin_bottom = 26
	return s


## StyleBox con una textura de panel del arte. Con
## draw_center=false la textura es el overlay de foco: solo
## el borde naranja y su resplandor, sobre el estado base.
func _tex_style(tex: Texture2D, draw_center: bool,
		margin_left: float, margin_right := 22.0) -> StyleBoxTexture:
	var s := StyleBoxTexture.new()
	s.texture = tex
	s.draw_center = draw_center
	s.texture_margin_left = TEX_MARGIN_X
	s.texture_margin_right = TEX_MARGIN_X
	s.texture_margin_top = TEX_MARGIN_Y
	s.texture_margin_bottom = TEX_MARGIN_Y
	s.content_margin_left = margin_left
	s.content_margin_right = margin_right
	s.content_margin_top = 6
	s.content_margin_bottom = 6
	return s


## Los cinco estados de un botón con el lenguaje del arte:
## panel base, panel hover, y con el foco el resplandor
## naranja dibujado encima por el propio Button.
func _apply_panel_styles(b: Button, margin_left: float,
		margin_right := 22.0) -> void:
	var normal := _tex_style(TEX_PANEL, true, margin_left,
		margin_right)
	var hover := _tex_style(TEX_PANEL_HOVER, true, margin_left,
		margin_right)
	var foco := _tex_style(TEX_PANEL_FOCO, false, margin_left,
		margin_right)
	b.add_theme_stylebox_override("normal", normal)
	b.add_theme_stylebox_override("hover", hover)
	b.add_theme_stylebox_override("focus", foco)
	b.add_theme_stylebox_override("pressed", hover)
	b.add_theme_stylebox_override("disabled", normal)


func _label(text: String, size: int, color: Color,
		align := HORIZONTAL_ALIGNMENT_LEFT) -> Label:
	var l := Label.new()
	l.text = text
	l.horizontal_alignment = align
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	return l


func _main_button(text: String, rect: Rect2,
		icon: Texture2D) -> Button:
	var b := Button.new()
	b.text = text
	b.icon = icon
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	# 38: la etiqueta del arte ocupa ≈45 % de la altura del
	# panel (24 px de glifo en paneles de ≈52 px); con los
	# huecos ya medidos, 34 quedaba pequeña dentro del panel
	# y 44 desbordaba «SETTINGS» — el panel más estrecho con
	# la etiqueta más larga — por el borde inclinado derecho.
	b.add_theme_font_size_override("font_size", 38)
	b.add_theme_color_override("font_color", INK)
	b.add_theme_color_override("font_hover_color", Color.WHITE)
	b.add_theme_color_override("font_focus_color", Color.WHITE)
	b.add_theme_color_override("font_disabled_color", FAINT)
	# El icono va en trazo blanco: claro en reposo y al
	# pasar el ratón, NARANJA con el foco o al pulsar —
	# como el icono del CAMPAÑA encendido del arte.
	b.add_theme_color_override("icon_normal_color", INK)
	b.add_theme_color_override("icon_hover_color", Color.WHITE)
	b.add_theme_color_override("icon_focus_color", ORANGE)
	b.add_theme_color_override("icon_pressed_color", ORANGE)
	b.add_theme_color_override("icon_disabled_color", FAINT)
	b.add_theme_constant_override("h_separation", 12)
	# Márgenes de contenido ceñidos (24/12): con los huecos
	# medidos del arte, el conjunto icono + «SETTINGS» solo
	# cabe sin tocar el borde inclinado con este aire.
	_apply_panel_styles(b, 24, 12)
	b.set_anchors_preset(Control.PRESET_TOP_LEFT)
	b.anchor_left = rect.position.x
	b.anchor_top = rect.position.y
	b.anchor_right = rect.position.x + rect.size.x
	b.anchor_bottom = rect.position.y + rect.size.y
	b.offset_left = 0
	b.offset_top = 0
	b.offset_right = 0
	b.offset_bottom = 0
	add_child(b)
	return b


func _panel_button(text: String, height := 54.0) -> Button:
	var b := Button.new()
	b.text = text
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.custom_minimum_size = Vector2(0, height)
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_font_size_override("font_size", 27)
	b.add_theme_color_override("font_color", INK)
	b.add_theme_color_override("font_hover_color", Color.WHITE)
	b.add_theme_color_override("font_focus_color", Color.WHITE)
	b.add_theme_color_override("font_disabled_color", FAINT)
	# Los botones de los paneles secundarios hablan el mismo
	# idioma que los principales: panel angulado de cristal
	# y el resplandor naranja con el foco.
	_apply_panel_styles(b, 26)
	return b


func _build_ui() -> void:
	var bg := TextureRect.new()
	bg.name = "FondoOficial"
	bg.texture = load(
		"res://assets/concepto-final/menu-fondo-limpio-2026-12-20.webp")
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	# --- Los cinco botones reales sobre los huecos del arte --
	var campana := _main_button("CAMPAÑA", BTN_RECTS["campana"],
		ICON_CAMPANA)
	campana.name = "BtnCampana"
	campana.pressed.connect(ui_open_campaign)
	_main_buttons["campana"] = campana
	var online := _main_button("ONLINE", BTN_RECTS["online"],
		ICON_ONLINE)
	online.name = "BtnOnline"
	online.pressed.connect(ui_open_online)
	_main_buttons["online"] = online
	var wallet := _main_button("WALLET", BTN_RECTS["wallet"],
		ICON_WALLET)
	wallet.name = "BtnWallet"
	wallet.pressed.connect(ui_open_wallet)
	_main_buttons["wallet"] = wallet
	var settings := _main_button("SETTINGS",
		BTN_RECTS["settings"], ICON_SETTINGS)
	settings.name = "BtnSettings"
	settings.pressed.connect(ui_open_settings)
	_main_buttons["settings"] = settings
	var quit := _main_button("QUIT", BTN_RECTS["quit"],
		ICON_QUIT)
	quit.name = "BtnQuit"
	quit.pressed.connect(ui_quit)
	_main_buttons["quit"] = quit
	if OS.has_feature("web"):
		quit.disabled = true
		var caption := _label(
			"En el navegador, cierra la pestaña para salir.",
			16, FAINT)
		caption.set_anchors_preset(Control.PRESET_TOP_LEFT)
		caption.anchor_left = 0.105
		caption.anchor_top = 0.838
		caption.anchor_right = 0.34
		caption.anchor_bottom = 0.870
		caption.offset_left = 0
		caption.offset_top = 0
		caption.offset_right = 0
		caption.offset_bottom = 0
		add_child(caption)

	# Navegación vertical con mando/teclado entre los cinco.
	var chain: Array = [campana, online, wallet, settings, quit]
	for i in chain.size():
		var b := chain[i] as Button
		if i > 0:
			b.focus_neighbor_top = (chain[i - 1] as Button).get_path()
		if i < chain.size() - 1:
			b.focus_neighbor_bottom = (chain[i + 1] as Button).get_path()

	# Sin etiqueta de versión en la esquina: era residuo de
	# depuración visible en el menú («v0.32»). La versión se
	# queda donde pertenece — el HUD de nivel y la consola de
	# arranque —; aquí no se pinta.

	_build_panel()


func _build_panel() -> void:
	_panel = PanelContainer.new()
	_panel.name = "Panel"
	_panel.add_theme_stylebox_override("panel", _panel_style())
	_panel.set_anchors_preset(Control.PRESET_TOP_LEFT)
	_panel.anchor_left = 0.372
	_panel.anchor_top = 0.070
	_panel.anchor_right = 0.980
	_panel.anchor_bottom = 0.945
	_panel.offset_left = 0
	_panel.offset_top = 0
	_panel.offset_right = 0
	_panel.offset_bottom = 0
	_panel.visible = false
	add_child(_panel)
	var root := VBoxContainer.new()
	root.add_theme_constant_override("separation", 10)
	_panel.add_child(root)

	_view_mode = _make_view(root)
	_build_mode_view(_view_mode)
	_view_chain = _make_view(root)
	_build_chain_view(_view_chain)
	_view_info = _make_view(root)
	_build_info_view(_view_info)
	_view_settings = _make_view(root)
	_build_settings_view(_view_settings)


func _make_view(root: VBoxContainer) -> VBoxContainer:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 10)
	v.visible = false
	root.add_child(v)
	return v


func _back_button(btn_name := "") -> Button:
	var b := _panel_button("VOLVER")
	if btn_name != "":
		b.name = btn_name
	b.pressed.connect(ui_close_panel)
	return b


func _back_to_mode() -> void:
	_show_view(_view_mode)
	_focus_first(_view_mode)


func _build_mode_view(v: VBoxContainer) -> void:
	v.name = "ViewMode"
	v.add_child(_label("CAMPAÑA", 36, Color.WHITE))
	v.add_child(_label(
		"La cadena de 21 bloques. Una sola campaña: se juega "
		+ "en solitario o en grupo, sin modos separados.",
		20, INK))
	var solo := _panel_button("CAMPAÑA", 64)
	solo.name = "BtnModoSolo"
	solo.pressed.connect(_show_chain)
	v.add_child(solo)
	v.add_child(_label("La cadena en solitario: continuar, "
		+ "empezar de nuevo o elegir bloque.", 17, FAINT))
	var coop := _panel_button("CAMPAÑA EN COOPERATIVO", 64)
	coop.name = "BtnModoCoop"
	coop.pressed.connect(_show_coop_info)
	v.add_child(coop)
	v.add_child(_label("La misma campaña con 1–5 jugadores.",
		17, FAINT))
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(spacer)
	v.add_child(_back_button("BtnModeBack"))


func _build_chain_view(v: VBoxContainer) -> void:
	v.name = "ViewChain"
	v.add_child(_label("CAMPAÑA — LA CADENA", 32, Color.WHITE))
	v.add_child(_label("21 BLOCKS  //  5 ACTS", 15, ORANGE))
	_continue_button = _panel_button("CONTINUE CHAIN")
	_continue_button.name = "BtnContinue"
	_continue_button.pressed.connect(ui_continue)
	v.add_child(_continue_button)
	var new_button := _panel_button("NEW CHAIN")
	new_button.name = "BtnNewChain"
	new_button.pressed.connect(ui_new_chain)
	v.add_child(new_button)
	v.add_child(HSeparator.new())
	for act in range(1, 6):
		var a: Dictionary = Campaign.ACTS[act]
		v.add_child(_label("ACT %s  —  %s" % [a["roman"], a["title"]],
			14, ORANGE))
		var row := HBoxContainer.new()
		row.alignment = BoxContainer.ALIGNMENT_CENTER
		row.add_theme_constant_override("separation", 8)
		v.add_child(row)
		for n in range(int(a["first"]), int(a["last"]) + 1):
			var chip := _make_chip(n)
			_chips[n] = chip
			row.add_child(chip)
		if act == 5:
			v.add_child(_label("PRÓXIMAMENTE", 11, FAINT,
				HORIZONTAL_ALIGNMENT_CENTER))
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(spacer)
	var back := _panel_button("VOLVER")
	back.name = "BtnChainBack"
	back.pressed.connect(_back_to_mode)
	v.add_child(back)


func _build_info_view(v: VBoxContainer) -> void:
	v.name = "ViewInfo"
	_info_title = _label("", 32, Color.WHITE)
	v.add_child(_info_title)
	_info_body = _label("", 21, INK)
	_info_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	v.add_child(_info_body)
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(spacer)
	var back := _panel_button("VOLVER")
	back.name = "BtnInfoBack"
	back.pressed.connect(_on_info_back)
	v.add_child(back)


# --- SETTINGS: controles reales de GameSettings ---------------

var _vol_slider: HSlider
var _vol_value: Label
var _sens_slider: HSlider
var _sens_value: Label
var _quality_buttons: Dictionary = {}  # calidad -> Button


func _build_settings_view(v: VBoxContainer) -> void:
	v.name = "ViewSettings"
	v.add_child(_label("SETTINGS", 32, Color.WHITE))

	v.add_child(_label("VOLUMEN GENERAL", 16, ORANGE))
	var vrow := HBoxContainer.new()
	vrow.add_theme_constant_override("separation", 14)
	v.add_child(vrow)
	_vol_slider = HSlider.new()
	_vol_slider.name = "VolSlider"
	_vol_slider.min_value = 0
	_vol_slider.max_value = 100
	_vol_slider.step = 1
	_vol_slider.custom_minimum_size = Vector2(420, 40)
	_vol_slider.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_vol_slider.value_changed.connect(_on_volume_changed)
	vrow.add_child(_vol_slider)
	_vol_value = _label("", 20, INK)
	vrow.add_child(_vol_value)

	v.add_child(_label("SENSIBILIDAD DEL RATÓN", 16, ORANGE))
	var srow := HBoxContainer.new()
	srow.add_theme_constant_override("separation", 14)
	v.add_child(srow)
	_sens_slider = HSlider.new()
	_sens_slider.name = "SensSlider"
	_sens_slider.min_value = 50
	_sens_slider.max_value = 200
	_sens_slider.step = 5
	_sens_slider.custom_minimum_size = Vector2(420, 40)
	_sens_slider.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_sens_slider.value_changed.connect(_on_sensitivity_changed)
	srow.add_child(_sens_slider)
	_sens_value = _label("", 20, INK)
	srow.add_child(_sens_value)

	v.add_child(_label("CALIDAD GRÁFICA", 16, ORANGE))
	var qrow := HBoxContainer.new()
	qrow.add_theme_constant_override("separation", 10)
	v.add_child(qrow)
	var group := ButtonGroup.new()
	for q in [GameSettings.QUALITY_BAJA, GameSettings.QUALITY_MEDIA,
			GameSettings.QUALITY_ALTA]:
		var qb := Button.new()
		qb.name = "BtnQuality%d" % q
		qb.text = ["BAJA", "MEDIA", "ALTA"][q]
		qb.toggle_mode = true
		qb.button_group = group
		qb.custom_minimum_size = Vector2(150, 48)
		qb.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		qb.add_theme_font_size_override("font_size", 20)
		qb.add_theme_color_override("font_color", INK)
		qb.add_theme_color_override("font_hover_color", Color.WHITE)
		qb.add_theme_color_override("font_focus_color", Color.WHITE)
		# Mismo lenguaje en SETTINGS: cristal oscuro de
		# esquinas casi rectas; la calidad elegida se marca
		# con el borde naranja y su tinte.
		var q_normal := StyleBoxFlat.new()
		q_normal.bg_color = Color(0.010, 0.016, 0.028, 0.9)
		q_normal.border_color = Color(0.45, 0.55, 0.68, 0.55)
		q_normal.set_border_width_all(1)
		q_normal.set_corner_radius_all(2)
		var q_hover := q_normal.duplicate() as StyleBoxFlat
		q_hover.bg_color = Color(0.030, 0.048, 0.078, 0.95)
		q_hover.border_color = Color(0.70, 0.78, 0.88, 0.9)
		var q_pressed := q_normal.duplicate() as StyleBoxFlat
		q_pressed.bg_color = Color(1.0, 0.55, 0.1, 0.16)
		q_pressed.border_color = ORANGE
		q_pressed.set_border_width_all(2)
		qb.add_theme_stylebox_override("normal", q_normal)
		qb.add_theme_stylebox_override("hover", q_hover)
		qb.add_theme_stylebox_override("pressed", q_pressed)
		qb.add_theme_stylebox_override("focus", q_pressed)
		qb.add_theme_stylebox_override("disabled", q_normal)
		qb.pressed.connect(_on_quality_pressed.bind(q))
		qrow.add_child(qb)
		_quality_buttons[q] = qb

	v.add_child(_label(
		"Los ajustes se aplican al momento y se guardan.",
		16, FAINT))
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(spacer)
	v.add_child(_back_button("BtnSettingsBack"))
	_sync_settings_controls()


func _sync_settings_controls() -> void:
	_vol_slider.set_value_no_signal(GameSettings.volume_linear * 100.0)
	_vol_value.text = "%d%%" % int(round(GameSettings.volume_linear * 100.0))
	_sens_slider.set_value_no_signal(GameSettings.sensitivity_mult * 100.0)
	_sens_value.text = "%d%%" % int(round(GameSettings.sensitivity_mult * 100.0))
	for q in _quality_buttons:
		(_quality_buttons[q] as Button).button_pressed = \
			q == GameSettings.quality


func _on_volume_changed(value: float) -> void:
	GameSettings.volume_linear = value / 100.0
	_vol_value.text = "%d%%" % int(round(value))
	GameSettings.apply_volume()
	GameSettings.save_settings()


func _on_sensitivity_changed(value: float) -> void:
	GameSettings.sensitivity_mult = value / 100.0
	_sens_value.text = "%d%%" % int(round(value))
	GameSettings.save_settings()


func _on_quality_pressed(q: int) -> void:
	GameSettings.quality = q
	GameSettings.has_saved_quality = true
	GameSettings.apply_graphics(get_viewport())
	GameSettings.save_settings()


# ------------------------------------------------------------------ panel

func _show_view(view: VBoxContainer) -> void:
	for v in [_view_mode, _view_chain, _view_info, _view_settings]:
		(v as VBoxContainer).visible = v == view
	_panel.visible = true


func _focus_first(view: VBoxContainer) -> void:
	for child in view.get_children():
		if child is Button and not (child as Button).disabled:
			(child as Button).grab_focus()
			return
		if child is HSlider:
			(child as HSlider).grab_focus()
			return


func ui_open_campaign() -> void:
	_opener = _main_buttons["campana"]
	_show_view(_view_mode)
	_focus_first(_view_mode)


func _show_chain() -> void:
	_refresh()
	_show_view(_view_chain)
	if not _continue_button.disabled:
		_continue_button.grab_focus()
	else:
		_focus_first(_view_chain)


func _show_coop_info() -> void:
	_info_back_to_mode = true
	_show_info("CAMPAÑA EN COOPERATIVO",
		"EN DESARROLLO — La campaña en cooperativo (1–5 "
		+ "jugadores) está en desarrollo: es ESTA misma "
		+ "cadena, jugable en solitario o en grupo, sin "
		+ "modos separados. Llega en el Paso 6; hoy todavía "
		+ "no se puede jugar en grupo.")


func ui_open_online() -> void:
	_opener = _main_buttons["online"]
	_info_back_to_mode = false
	_show_info("ONLINE",
		"EN DESARROLLO — El modo en línea es un modo "
		+ "distinto de la campaña, aún en definición. "
		+ "Llegará más adelante; hoy no hay juego en "
		+ "línea disponible.")


func ui_open_wallet() -> void:
	_opener = _main_buttons["wallet"]
	_info_back_to_mode = false
	_show_info("WALLET",
		"EN DESARROLLO — La billetera aún no está "
		+ "disponible en esta versión.")


func _show_info(title: String, body: String) -> void:
	if _opener == null:
		_opener = _main_buttons["campana"]
	_info_title.text = title
	_info_body.text = body
	_show_view(_view_info)
	_focus_first(_view_info)


func _on_info_back() -> void:
	if _info_back_to_mode:
		_info_back_to_mode = false
		_back_to_mode()
	else:
		ui_close_panel()


func ui_open_settings() -> void:
	_opener = _main_buttons["settings"]
	_sync_settings_controls()
	_show_view(_view_settings)
	_vol_slider.grab_focus()


func ui_close_panel() -> void:
	_panel.visible = false
	if _opener != null:
		_opener.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if _panel.visible and event.is_action_pressed("ui_cancel"):
		ui_close_panel()
		get_viewport().set_input_as_handled()


## Memoria de dispositivo (InputPrompts, Paso 2): el menú
## registra el último dispositivo usado para que el
## primer aviso de la partida nazca en la familia
## correcta. Este menú es interfaz de botones y no
## muestra textos de teclas: aquí no hay nada que
## reescribir, solo la memoria que alimentar.
func _input(event: InputEvent) -> void:
	InputPrompts.note_event(event)


# ------------------------------------------------------------------ cadena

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
				chip.add_theme_color_override("font_color",
					Color(0.45, 0.88, 0.64))
				chip.add_theme_stylebox_override("normal",
					_chip_style(Color(0.10, 0.25, 0.16, 0.35),
						Color(0.45, 0.88, 0.64), 1, killer))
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


# ------------------------------------------------------------------ acciones

## Continuar: entra al bloque en curso del guardado (al 001 se
## entra por su tramo de llegada: GameFlow.entry_scene_for_block).
func ui_continue() -> void:
	_campaign = GameFlow.load_campaign()
	var cur := _campaign.current_block()
	if cur == 0:
		return
	var scene := GameFlow.entry_scene_for_block(cur)
	if scene != "":
		get_tree().change_scene_to_file(scene)


## Nueva partida: campaña virgen guardada y entrada al bloque 001
## por su tramo de llegada (la apertura del bloque: la calle, el
## portón y el Salón Redondo preceden a la puerta del Banco).
func ui_new_chain() -> void:
	var fresh := Campaign.new()
	fresh.save_to(GameFlow.SAVE_PATH)
	GameFlow.reset()
	get_tree().change_scene_to_file(GameFlow.entry_scene_for_block(1))


## Selección de bloque desde la cadena: solo bloques
## desbloqueados y con escena construida (el 001, por su llegada).
func ui_select_block(n: int) -> void:
	_campaign = GameFlow.load_campaign()
	if not _campaign.is_unlocked(n):
		return
	var scene := GameFlow.entry_scene_for_block(n)
	if scene != "":
		get_tree().change_scene_to_file(scene)


func ui_quit() -> void:
	get_tree().quit()
