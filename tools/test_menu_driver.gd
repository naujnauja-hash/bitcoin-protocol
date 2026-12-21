class_name MenuTestDriver
extends Node
## Conductor de la prueba del menú principal nuevo
## (2026-12-20): recorre el menú como un jugador —
## los cinco botones reales sobre la imagen oficial,
## CAMPAÑA con sus dos opciones (solitario / cooperativo
## en desarrollo), los paneles honestos de ONLINE y
## WALLET, SETTINGS con ajustes que se aplican de verdad
## — y cierra entrando al bloque 001 con NEW CHAIN,
## que desde la conexión del flujo (2026-12-21) entra
## por el tramo de llegada: cruzada la puerta del Banco
## de la llegada, el bloque 001 inicia.
##
## Respalda y restaura el guardado de campaña y el
## archivo de ajustes: la prueba no deja rastro.

const MENU := "res://scenes/main/main.tscn"
const ARRIVAL := "res://scenes/levels/arrival_001.tscn"
const LEVEL_01 := "res://scenes/levels/level_01.tscn"
const SETTINGS_PATH := "user://settings.cfg"
const OFFICIAL_ART := \
	"res://assets/concepto-final/menu-fondo-limpio-2026-12-20.webp"

var A: TestAssert
var _state := "boot"
var _wait := 0.0
var _save_backup: PackedByteArray
var _save_existed := false
var _settings_backup: PackedByteArray
var _settings_existed := false


func _init() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func _ready() -> void:
	_save_existed = FileAccess.file_exists(GameFlow.SAVE_PATH)
	if _save_existed:
		_save_backup = FileAccess.get_file_as_bytes(
			GameFlow.SAVE_PATH)
	_settings_existed = FileAccess.file_exists(SETTINGS_PATH)
	if _settings_existed:
		_settings_backup = FileAccess.get_file_as_bytes(
			SETTINGS_PATH)
	_delete_file(GameFlow.SAVE_PATH)
	_delete_file(SETTINGS_PATH)
	A = TestAssert.new()
	add_child(A)
	get_tree().change_scene_to_file(GameFlow.MENU_SCENE)
	_set_state("wait_menu", 15.0)


func _set_state(state: String, budget: float) -> void:
	_state = state
	_wait = budget


func _delete_file(path: String) -> void:
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)


func _restore_file(path: String, existed: bool,
		data: PackedByteArray) -> void:
	if existed:
		var f := FileAccess.open(path, FileAccess.WRITE)
		if f:
			f.store_buffer(data)
			f.close()
	else:
		_delete_file(path)


func _finish() -> void:
	_state = "done"
	_restore_file(GameFlow.SAVE_PATH, _save_existed, _save_backup)
	_restore_file(SETTINGS_PATH, _settings_existed,
		_settings_backup)
	A.finish()


func _fail_wait(what: String) -> void:
	A.ok(false, "menú: tiempo agotado esperando %s" % what)
	_finish()


func _scene_path() -> String:
	var cs := get_tree().current_scene
	return cs.scene_file_path if cs else ""


func _process(delta: float) -> void:
	if _state == "done":
		return
	_wait -= delta
	if _wait <= 0.0:
		_fail_wait("el paso " + _state)
		return
	match _state:
		"wait_menu":
			if _scene_path() == MENU:
				_step_menu()
		"wait_arrival":
			if _scene_path() == ARRIVAL:
				A.ok(true,
					"menú: CAMPAÑA (NEW CHAIN) entra al 001 por su tramo de llegada")
				var player := get_tree().current_scene.get_node(
					"Player") as Node3D
				player.global_position = Vector3(0, 0.95, -57)
				_set_state("wait_level1", 30.0)
		"wait_level1":
			if _scene_path() == LEVEL_01:
				A.ok(true,
					"menú: cruzada la puerta del Banco, el bloque 001 inicia")
				_finish()


# ------------------------------------------------------------------ pasos

func _btn(menu: Node, btn_name: String) -> Button:
	return menu.find_child(btn_name, true, false) as Button


func _step_menu() -> void:
	_set_state("working", 60.0)
	var menu := get_tree().current_scene
	A.ok(menu.has_method("ui_new_chain")
		and menu.has_method("ui_continue"),
		"menú: la escena de arranque es el menú principal")

	# El fondo es el arte oficial LIMPIO del 2026-12-20: la
	# misma imagen sin los botones dibujados (el arte con
	# botones queda de referencia de concepto; si el fondo
	# volviera a traer paneles pintados, asomarían bajo los
	# botones reales — el fantasma que Sr. Stone cazó).
	var bg := menu.find_child("FondoOficial", true, false) \
		as TextureRect
	A.ok(bg != null and bg.texture != null
		and bg.texture.resource_path == OFFICIAL_ART,
		"menú: el fondo es el arte oficial limpio (sin botones dibujados, banderas CBDC)")

	# Los cinco botones reales, con sus textos exactos.
	var expected := {
		"BtnCampana": "CAMPAÑA", "BtnOnline": "ONLINE",
		"BtnWallet": "WALLET", "BtnSettings": "SETTINGS",
		"BtnQuit": "QUIT",
	}
	for btn_name in expected:
		var b := _btn(menu, btn_name)
		A.ok(b != null and b.text == expected[btn_name],
			"menú: botón real %s («%s»)" % [btn_name,
				expected[btn_name]])
		if b and btn_name != "BtnQuit":
			A.ok(not b.disabled,
				"menú: %s está habilitado" % btn_name)
	if not OS.has_feature("web"):
		var quit := _btn(menu, "BtnQuit")
		A.ok(quit != null and not quit.disabled,
			"menú: QUIT habilitado fuera de la web")

	# Sin panel al arrancar.
	var panel := menu.find_child("Panel", true, false) as Control
	A.ok(panel != null and not panel.visible,
		"menú: el panel arranca oculto")

	# CAMPAÑA abre las dos opciones de la cadena.
	_btn(menu, "BtnCampana").pressed.emit()
	var view_mode := menu.find_child("ViewMode", true, false) \
		as Control
	A.ok(panel.visible and view_mode.visible,
		"menú: CAMPAÑA abre el panel con las dos opciones")
	A.ok(_btn(menu, "BtnModoSolo") != null
		and _btn(menu, "BtnModoCoop") != null,
		"menú: existen «CAMPAÑA» y «CAMPAÑA EN COOPERATIVO»")

	# El cooperativo: panel honesto, sin simular partida.
	_btn(menu, "BtnModoCoop").pressed.emit()
	var view_info := menu.find_child("ViewInfo", true, false) \
		as Control
	var title := menu.get("_info_title") as Label
	var body := menu.get("_info_body") as Label
	A.ok(view_info.visible and title.text
		== "CAMPAÑA EN COOPERATIVO",
		"menú: el cooperativo abre su panel")
	A.ok(body.text.contains("EN DESARROLLO")
		and body.text.contains("Paso 6")
		and body.text.contains("misma cadena"),
		"menú: el cooperativo se declara en desarrollo "
		+ "(Paso 6, la misma cadena)")
	_btn(menu, "BtnInfoBack").pressed.emit()
	A.ok(view_mode.visible and not view_info.visible,
		"menú: VOLVER del cooperativo regresa a las opciones")

	# El solitario: la cadena real, sin guardado = sin continuar.
	_btn(menu, "BtnModoSolo").pressed.emit()
	var view_chain := menu.find_child("ViewChain", true, false) \
		as Control
	var cont := menu.get("_continue_button") as Button
	A.ok(view_chain.visible, "menú: el solitario abre la cadena")
	A.ok(cont != null and cont.disabled,
		"menú: sin guardado, CONTINUE CHAIN está deshabilitado")
	A.ok(_btn(menu, "BtnNewChain") != null,
		"menú: NEW CHAIN existe en la cadena")
	_btn(menu, "BtnChainBack").pressed.emit()
	A.ok(view_mode.visible and not view_chain.visible,
		"menú: VOLVER de la cadena regresa a las opciones")
	_btn(menu, "BtnModeBack").pressed.emit()
	A.ok(not panel.visible, "menú: VOLVER cierra el panel")

	# ONLINE y WALLET: paneles honestos.
	_btn(menu, "BtnOnline").pressed.emit()
	A.ok(view_info.visible and title.text == "ONLINE"
		and body.text.contains("EN DESARROLLO")
		and body.text.contains("en línea"),
		"menú: ONLINE se declara en desarrollo, sin fingir partida")
	menu.call("ui_close_panel")
	_btn(menu, "BtnWallet").pressed.emit()
	A.ok(view_info.visible and title.text == "WALLET"
		and body.text.contains("EN DESARROLLO")
		and body.text.contains("billetera"),
		"menú: WALLET se declara en desarrollo")
	menu.call("ui_close_panel")

	# SETTINGS: ajustes que se aplican de verdad.
	_btn(menu, "BtnSettings").pressed.emit()
	var view_settings := menu.find_child("ViewSettings", true,
		false) as Control
	A.ok(view_settings.visible, "menú: SETTINGS abre sus ajustes")
	var vol := menu.find_child("VolSlider", true, false) as HSlider
	var sens := menu.find_child("SensSlider", true, false) as HSlider
	A.ok(vol != null and sens != null,
		"menú: existen los controles de volumen y sensibilidad")
	vol.value = 50.0
	var bus := AudioServer.get_bus_index("Master")
	A.ok(is_equal_approx(GameSettings.volume_linear, 0.5)
		and absf(AudioServer.get_bus_volume_db(bus)
			- linear_to_db(0.5)) < 0.05,
		"menú: el volumen se aplica al bus Master al momento")
	sens.value = 150.0
	A.ok(is_equal_approx(GameSettings.sensitivity_mult, 1.5),
		"menú: la sensibilidad queda en 150%")
	_btn(menu, "BtnQuality0").pressed.emit()
	A.ok(GameSettings.quality == GameSettings.QUALITY_BAJA
		and get_viewport().msaa_3d == Viewport.MSAA_DISABLED,
		"menú: la calidad gráfica se aplica al viewport")
	var cfg := ConfigFile.new()
	var cfg_ok := cfg.load(SETTINGS_PATH) == OK
	A.ok(cfg_ok
		and is_equal_approx(
			float(cfg.get_value("settings", "volume", -1.0)), 0.5)
		and is_equal_approx(float(cfg.get_value(
			"settings", "sensitivity_mult", -1.0)), 1.5)
		and int(cfg.get_value("settings", "quality", -1)) == 0,
		"menú: los ajustes se guardan en settings.cfg")
	menu.call("ui_close_panel")

	# Barrido de honestidad: ningún texto vende funciones
	# inexistentes (la vieja promesa «CO-OP 1-5» desaparece).
	var fake_found := false
	var stack: Array = [menu]
	while not stack.is_empty():
		var node: Node = stack.pop_back()
		for child in node.get_children():
			stack.push_back(child)
		if node is Button and (node as Button).text \
				.contains("CO-OP 1-5"):
			fake_found = true
		if node is Label and (node as Label).text \
				.contains("CO-OP 1-5"):
			fake_found = true
	A.ok(not fake_found,
		"menú: ningún texto promete «CO-OP 1-5» como función")

	# Dejar los ajustes por defecto antes de entrar a jugar.
	GameSettings.volume_linear = 1.0
	GameSettings.apply_volume()
	GameSettings.sensitivity_mult = 1.0
	GameSettings.quality = GameSettings.QUALITY_ALTA
	GameSettings.apply_graphics(get_viewport())

	# CAMPAÑA inicia partida de verdad.
	menu.call("ui_new_chain")
	_set_state("wait_arrival", 30.0)
