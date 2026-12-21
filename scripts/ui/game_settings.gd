class_name GameSettings
extends RefCounted
## Ajustes del juego — menú principal nuevo (2026-12-20).
##
## La auditoría del 2026-12-20 cazó el botón SETTINGS del menú
## deshabilitado «porque no había sistema de ajustes»: este es
## el sistema. Tres ajustes REALES y aplicados, nada decorativo:
##
## - Volumen general: se aplica al bus Master de AudioServer
##   en el acto y se guarda.
## - Sensibilidad del ratón: multiplicador sobre el valor de
##   autor de cada escena (0.002 en todos los bloques hoy). Lo
##   empuja al jugador el SettingsApplier en cuanto el nodo del
##   jugador entra al árbol; con el multiplicador en 1.0 no se
##   toca nada.
## - Calidad gráfica: MSAA 3D y escala de render del viewport
##   raíz. Se aplica al cambiarla y en el arranque SOLO si hay
##   un ajuste guardado: sin guardado, el render queda tal
##   como lo trae el proyecto (cero cambios por defecto).
##
## Persistencia: user://settings.cfg (ConfigFile). Los valores
## viven en variables estáticas: cargan una vez por proceso.

const PATH := "user://settings.cfg"
const SECTION := "settings"

const QUALITY_BAJA := 0
const QUALITY_MEDIA := 1
const QUALITY_ALTA := 2

static var volume_linear: float = 1.0
static var sensitivity_mult: float = 1.0
static var quality: int = QUALITY_ALTA
static var has_saved_quality: bool = false
static var _loaded: bool = false


static func load_settings() -> void:
	if _loaded:
		return
	_loaded = true
	var cfg := ConfigFile.new()
	if cfg.load(PATH) != OK:
		return
	volume_linear = clampf(
		float(cfg.get_value(SECTION, "volume", 1.0)), 0.0, 1.0)
	sensitivity_mult = clampf(
		float(cfg.get_value(SECTION, "sensitivity_mult", 1.0)),
		0.3, 2.5)
	if cfg.has_section_key(SECTION, "quality"):
		quality = clampi(
			int(cfg.get_value(SECTION, "quality", QUALITY_ALTA)),
			QUALITY_BAJA, QUALITY_ALTA)
		has_saved_quality = true


static func save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value(SECTION, "volume", volume_linear)
	cfg.set_value(SECTION, "sensitivity_mult", sensitivity_mult)
	cfg.set_value(SECTION, "quality", quality)
	cfg.save(PATH)


static func apply_volume() -> void:
	var idx := AudioServer.get_bus_index("Master")
	if idx < 0:
		return
	if volume_linear <= 0.001:
		AudioServer.set_bus_mute(idx, true)
	else:
		AudioServer.set_bus_mute(idx, false)
		AudioServer.set_bus_volume_db(idx,
			linear_to_db(volume_linear))


static func apply_graphics(viewport: Viewport) -> void:
	if viewport == null:
		return
	match quality:
		QUALITY_BAJA:
			viewport.msaa_3d = Viewport.MSAA_DISABLED
			viewport.scaling_3d_scale = 0.7
		QUALITY_MEDIA:
			viewport.msaa_3d = Viewport.MSAA_2X
			viewport.scaling_3d_scale = 0.85
		_:
			viewport.msaa_3d = Viewport.MSAA_4X
			viewport.scaling_3d_scale = 1.0


## Arranque (lo llama el menú principal, la escena de entrada):
## carga el guardado, aplica volumen siempre y la calidad solo
## si el jugador la eligió alguna vez.
static func apply_on_boot(viewport: Viewport) -> void:
	load_settings()
	apply_volume()
	if has_saved_quality:
		apply_graphics(viewport)
