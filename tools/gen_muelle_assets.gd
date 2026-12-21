extends Node
## GENERADOR DE ACTIVOS DEL MUELLE — Muestra de aspecto de la Zona H
## (Etapa 1, Bloque 001 LA BÓVEDA DE LOS DEUDORES).
##
## Genera con código propio (política «open source primero»: sin assets
## de pago ni descargas) las texturas PBR procedurales y los materiales
## del acabado visual de la Zona H, según ART-BIBLE-V2-2026-12-19.md
## §3 (paleta) y §4 (albedo + normal + roughness en todo material).
##
## Dos fases (las texturas deben importarse antes de que los .tres
## puedan referenciarlas):
##   godot --headless --path . res://tools/gen_muelle_assets.tscn -- texturas
##   godot --headless --path . --import
##   godot --headless --path . res://tools/gen_muelle_assets.tscn -- materiales
##
## Texturas 1024², tileables (mezcla de 4 esquinas sobre el ruido), con
## densidad pensada para triplanar mundial: hormigón y suelo se repiten
## cada 4 m; acero y caja cada 2 m. Salida:
##   assets/materials/muelle/texturas/{hormigon,suelo,acero,caja}_*.png
##   assets/materials/muelle/mat_*.tres

const SIZE := 1024
const TEX_DIR := "res://assets/materials/muelle/texturas"
const MAT_DIR := "res://assets/materials/muelle"


# --- Ruido tileable -----------------------------------------------------------

func _noise(seed_val: int, freq: float, octaves: int) -> FastNoiseLite:
	var n := FastNoiseLite.new()
	n.seed = seed_val
	n.noise_type = FastNoiseLite.TYPE_PERLIN
	n.frequency = freq
	n.fractal_octaves = octaves
	n.fractal_gain = 0.5
	n.fractal_lacunarity = 2.0
	return n


## Muestra el ruido en (x, y) mezclando las 4 copias desplazadas una
## baldosa: el resultado se repite sin costura en ambos ejes.
func _tiled(n: FastNoiseLite, x: int, y: int) -> float:
	var fx := float(x) / SIZE
	var fy := float(y) / SIZE
	var v00 := n.get_noise_2d(x, y)
	var v10 := n.get_noise_2d(x - SIZE, y)
	var v01 := n.get_noise_2d(x, y - SIZE)
	var v11 := n.get_noise_2d(x - SIZE, y - SIZE)
	var top := lerpf(v00, v10, fx)
	var bot := lerpf(v01, v11, fx)
	return lerpf(top, bot, fy) * 0.5 + 0.5  # a [0,1]


## Grano fino por píxel (sin continuidad: es grano, no forma).
func _hash(x: int, y: int, seed_val: int) -> float:
	var h := (x * 374761393 + y * 668265263 + seed_val * 974634211) & 0x7fffffff
	h = ((h ^ (h >> 13)) * 1274126177) & 0x7fffffff
	return float(h & 0xffffff) / 16777215.0


func _smooth(a: float, b: float, v: float) -> float:
	return smoothstep(a, b, v)


func _byte(v: float) -> int:
	return clampi(int(round(clampf(v, 0.0, 1.0) * 255.0)), 0, 255)


func _save_rgb(data: PackedByteArray, path: String) -> void:
	var img := Image.create_from_data(SIZE, SIZE, false, Image.FORMAT_RGB8, data)
	var err := img.save_png(path)
	print("TEX ", path, " err=", err)


func _save_gray(data: PackedByteArray, path: String) -> void:
	var img := Image.create_from_data(SIZE, SIZE, false, Image.FORMAT_L8, data)
	var err := img.save_png(path)
	print("TEX ", path, " err=", err)


func _save_normal(height: PackedByteArray, strength: float, path: String) -> void:
	var img := Image.create_from_data(SIZE, SIZE, false, Image.FORMAT_L8, height)
	img.convert(Image.FORMAT_RGB8)
	img.bump_map_to_normal_map(strength)
	var err := img.save_png(path)
	print("TEX ", path, " err=", err)


## AO horneado desde el campo de altura y la suciedad: los huecos, las
## juntas y la mugre acumulada reciben menos luz ambiente. Es el
## equivalente de oclusión que funciona en la tubería actual (el
## renderer Compatibility de las capturas no tiene SSAO; en Forward+
## el Environment suma SSAO real). Godot lee el canal ROJO del mapa AO.
func _ao_from(height: PackedByteArray, extra_dark: PackedFloat32Array) -> PackedByteArray:
	var ao := PackedByteArray()
	ao.resize(SIZE * SIZE)
	for i in SIZE * SIZE:
		var h := float(height[i]) / 255.0
		var v := 0.68 + (h - 0.45) * 0.80 - extra_dark[i] * 0.28
		ao[i] = _byte(clampf(v, 0.28, 1.0))
	return ao


## Perfil de columnas teselable para vetas verticales: un valor por
## columna (mezcla envolvente en X), pensado para manchas que bajan.
func _column_profile(seed_val: int, freq: float) -> PackedFloat32Array:
	var prof := PackedFloat32Array()
	prof.resize(SIZE)
	var n := _noise(seed_val, freq, 2)
	for x in SIZE:
		var fx := float(x) / SIZE
		prof[x] = lerpf(n.get_noise_2d(x, 0), n.get_noise_2d(x - SIZE, 0), fx) * 0.5 + 0.5
	return prof


# --- Cada superficie: albedo + altura + rugosidad en una pasada ---------------

func _gen_hormigon() -> void:
	var base := _noise(101, 0.004, 4)     # variación grande del hormigón
	var blotch := _noise(202, 0.0025, 2)  # manchas de humedad
	var detail := _noise(303, 0.06, 2)    # poro y desgaste fino
	# Vetas que bajan desde las juntas: perfil de columnas teselable.
	var streak_prof := _column_profile(414, 0.015)
	var alb := PackedByteArray()
	var rgh := PackedByteArray()
	var hgt := PackedByteArray()
	var dark := PackedFloat32Array()
	alb.resize(SIZE * SIZE * 3)
	rgh.resize(SIZE * SIZE)
	hgt.resize(SIZE * SIZE)
	dark.resize(SIZE * SIZE)
	# VARIANTE OSCURA Y SUCIA (2026-12-19): paleta más oscura y verdosa,
	# hacia el frío verde-teal de la bóveda inundada de la referencia.
	var c_dark := Color(0.225, 0.258, 0.236)   # hormigón frío en sombra verdosa
	var c_light := Color(0.375, 0.415, 0.388)  # cara iluminada, verde grisáceo
	var c_wet := Color(0.072, 0.142, 0.122)    # humedad verde-teal profunda (#2F4F45 familia, más baja)
	var c_mold := Color(0.255, 0.315, 0.185)   # moho #5A6B3F atenuado
	var c_grime := Color(0.055, 0.075, 0.062)  # suciedad acumulada casi negra verdosa
	for y in SIZE:
		# fv: coordenada vertical de la baldosa (0 = filas que caen en la
		# base del muro y sobre cada junta de 4 m; las juntas van cada
		# 512 px = 2 m). La suciedad se concentra en la base y en las
		# juntas; las vetas bajan desde la junta de fv=0,5 y desde la
		# junta de borde (fv→1 en el mundo es «justo bajo la junta»).
		var fv := float(y) / SIZE
		var base_band := _smooth(0.17, 0.0, fv)
		var under_band := _smooth(0.86, 1.0, fv)
		var streak_low := clampf((0.50 - fv) / 0.30, 0.0, 1.0) if fv < 0.5 else 0.0
		var streak_high := clampf((fv - 0.68) / 0.30, 0.0, 1.0)
		for x in SIZE:
			var i := y * SIZE + x
			var b := _tiled(base, x, y)
			var w := _tiled(blotch, x, y)
			var d := _tiled(detail, x, y)
			# La humedad prefiere la parte baja de la baldosa.
			var wet := _smooth(0.50, 0.78, w) * (0.70 + 0.30 * (1.0 - fv))
			var col := c_dark.lerp(c_light, b)
			col = col.lerp(c_wet, wet * 0.68)
			var mold := _smooth(0.66, 0.90, d) * (0.35 + 0.65 * wet)
			col = col.lerp(c_mold, mold * 0.40)
			# Suciedad con historia: base + bajo junta + vetas.
			var scol := _smooth(0.58, 0.85, streak_prof[x])
			var streak := scol * maxf(streak_low, streak_high) * (0.45 + 0.55 * wet + 0.25)
			var grime := clampf(base_band * 0.85 + under_band * 0.45
					+ streak * 0.75, 0.0, 1.0)
			col = col.lerp(c_grime, grime * 0.72)
			# Juntas de encofrado cada 512 px (= 2 m a baldosa de 4 m).
			var joint := 0.0
			if x % 512 < 2 or y % 512 < 2:
				joint = 1.0
				col *= 0.80
			var g := (_hash(x, y, 7) - 0.5) * 0.05
			alb[i * 3] = _byte(col.r + g)
			alb[i * 3 + 1] = _byte(col.g + g)
			alb[i * 3 + 2] = _byte(col.b + g)
			rgh[i] = _byte(clampf(0.88 - wet * 0.34 - streak * 0.14
					+ grime * 0.06 + (d - 0.5) * 0.10, 0.35, 0.97))
			hgt[i] = _byte(clampf(0.45 + (b - 0.5) * 0.30 + (d - 0.5) * 0.35
					- wet * 0.05 - joint * 0.35 - grime * 0.16, 0.0, 1.0))
			dark[i] = clampf(joint * 0.8 + grime * 0.85 + streak * 0.4, 0.0, 1.0)
	_save_rgb(alb, TEX_DIR + "/hormigon_albedo.png")
	_save_gray(rgh, TEX_DIR + "/hormigon_rough.png")
	_save_normal(hgt, 2.0, TEX_DIR + "/hormigon_normal.png")
	_save_gray(_ao_from(hgt, dark), TEX_DIR + "/hormigon_ao.png")


func _gen_suelo() -> void:
	var base := _noise(404, 0.004, 4)
	var blotch := _noise(505, 0.0022, 2)  # charcos
	var detail := _noise(606, 0.05, 2)
	var alb := PackedByteArray()
	var rgh := PackedByteArray()
	var hgt := PackedByteArray()
	alb.resize(SIZE * SIZE * 3)
	rgh.resize(SIZE * SIZE)
	hgt.resize(SIZE * SIZE)
	# VARIANTE OSCURA Y SUCIA: suelo más oscuro y verdoso, charcos más
	# presentes y con anillo de sedimento en el borde (el agua deja
	# marca donde llega y se retira).
	var c_dark := Color(0.112, 0.134, 0.122)   # hormigón en sombra verdosa
	var c_light := Color(0.185, 0.212, 0.195)  # cara alta, verde grisáceo
	var c_teal := Color(0.075, 0.155, 0.130)   # decadencia sumergida
	var c_sed := Color(0.048, 0.062, 0.050)    # sedimento del borde del charco
	var dark := PackedFloat32Array()
	dark.resize(SIZE * SIZE)
	for y in SIZE:
		for x in SIZE:
			var i := y * SIZE + x
			var b := _tiled(base, x, y)
			var praw := _tiled(blotch, x, y)
			var p := _smooth(0.44, 0.68, praw)  # máscara de charco (más cobertura)
			var ring := _smooth(0.36, 0.45, praw) * (1.0 - p)  # borde de sedimento
			var d := _tiled(detail, x, y)
			var col := c_dark.lerp(c_light, b)
			col = col.lerp(c_teal, p * 0.55)
			col *= 1.0 - p * 0.35  # el agua oscurece el hormigón
			col = col.lerp(c_sed, ring * 0.65)
			var joint := 0.0
			if x % 512 < 2 or y % 512 < 2:
				joint = 1.0
				col *= 0.85
			var g := (_hash(x, y, 11) - 0.5) * 0.04
			alb[i * 3] = _byte(col.r + g)
			alb[i * 3 + 1] = _byte(col.g + g)
			alb[i * 3 + 2] = _byte(col.b + g)
			# Suelo mojado reflectante: rugosidad muy baja en el charco
			# (0,08: recoge los prácticos); el sedimento es áspero.
			rgh[i] = _byte(clampf(lerpf(0.76, 0.08, p) + ring * 0.22
					+ (d - 0.5) * 0.08 + joint * 0.15, 0.06, 0.95))
			var h := 0.45 + (b - 0.5) * 0.22 + (d - 0.5) * 0.22 - joint * 0.3
			hgt[i] = _byte(lerpf(h, 0.5, p * 0.85))  # el charco es plano
			dark[i] = clampf(joint * 0.8 + ring * 0.5, 0.0, 1.0)
	_save_rgb(alb, TEX_DIR + "/suelo_albedo.png")
	_save_gray(rgh, TEX_DIR + "/suelo_rough.png")
	_save_normal(hgt, 1.0, TEX_DIR + "/suelo_normal.png")
	_save_gray(_ao_from(hgt, dark), TEX_DIR + "/suelo_ao.png")


func _gen_acero() -> void:
	var base := _noise(707, 0.006, 3)
	var detail := _noise(808, 0.09, 2)   # arañazos (cresta)
	var blotch := _noise(909, 0.003, 2)  # corrosión
	# Cepillado vertical: un valor por columna, tileable en X.
	var col_shade := PackedFloat32Array()
	col_shade.resize(SIZE)
	var cn := _noise(111, 0.02, 2)
	for x in SIZE:
		var fx := float(x) / SIZE
		col_shade[x] = lerpf(cn.get_noise_2d(x, 0), cn.get_noise_2d(x - SIZE, 0), fx)
	var alb := PackedByteArray()
	var rgh := PackedByteArray()
	var hgt := PackedByteArray()
	alb.resize(SIZE * SIZE * 3)
	rgh.resize(SIZE * SIZE)
	hgt.resize(SIZE * SIZE)
	# VARIANTE OSCURA Y SUCIA: base más oscura y corrosión avanzada
	# (más cobertura, más profunda, más áspera), sin cálidos.
	var c_base := Color(0.240, 0.256, 0.270)  # acero oscuro frío, más bajo que la muestra (calibrado: a 0,205 el rack leía silueta negra)
	var c_corr := Color(0.068, 0.128, 0.108)  # corrosión teal profunda, sin cálidos
	var dark := PackedFloat32Array()
	dark.resize(SIZE * SIZE)
	for y in SIZE:
		for x in SIZE:
			var i := y * SIZE + x
			var b := _tiled(base, x, y)
			var d := _tiled(detail, x, y)
			var ridge := 1.0 - absf(d * 2.0 - 1.0)
			var scratch := _smooth(0.955, 0.99, ridge)
			var corr := _smooth(0.60, 0.84, _tiled(blotch, x, y))
			var col := c_base * (0.86 + b * 0.24 + col_shade[x] * 0.10)
			col = col.lerp(c_corr, corr * 0.78)
			col += Color(0.13, 0.14, 0.15) * scratch  # metal desnudo en el arañazo
			var g := (_hash(x, y, 13) - 0.5) * 0.015
			alb[i * 3] = _byte(col.r + g)
			alb[i * 3 + 1] = _byte(col.g + g)
			alb[i * 3 + 2] = _byte(col.b + g)
			rgh[i] = _byte(clampf(0.46 + col_shade[x] * 0.10 - scratch * 0.28
					+ corr * 0.44, 0.12, 0.95))
			hgt[i] = _byte(clampf(0.5 + (b - 0.5) * 0.15 + scratch * 0.25
					- corr * 0.20, 0.0, 1.0))
			dark[i] = corr * 0.55
	_save_rgb(alb, TEX_DIR + "/acero_albedo.png")
	_save_gray(rgh, TEX_DIR + "/acero_rough.png")
	_save_normal(hgt, 1.2, TEX_DIR + "/acero_normal.png")
	_save_gray(_ao_from(hgt, dark), TEX_DIR + "/acero_ao.png")


func _gen_caja() -> void:
	var base := _noise(121, 0.005, 4)
	var blotch := _noise(232, 0.003, 2)  # desgaste de la pintura
	var detail := _noise(343, 0.07, 2)
	var alb := PackedByteArray()
	var rgh := PackedByteArray()
	var hgt := PackedByteArray()
	alb.resize(SIZE * SIZE * 3)
	rgh.resize(SIZE * SIZE)
	hgt.resize(SIZE * SIZE)
	# VARIANTE OSCURA Y SUCIA: pintura más baja, desgaste extendido y
	# suciedad en la base (las cajas viven en el suelo mojado).
	var c_paint := Color(0.175, 0.180, 0.155)  # pintura industrial fría, oliva grisáceo, más baja
	var c_bare := Color(0.095, 0.100, 0.108)   # metal bajo la pintura
	var c_band := Color(0.118, 0.120, 0.108)   # banda pintada
	var c_grime := Color(0.045, 0.060, 0.050)  # suciedad de base
	var dark := PackedFloat32Array()
	dark.resize(SIZE * SIZE)
	for y in SIZE:
		var fv := float(y) / SIZE
		var base_band := _smooth(0.20, 0.0, fv)
		for x in SIZE:
			var i := y * SIZE + x
			var b := _tiled(base, x, y)
			var wear := _smooth(0.50, 0.80, _tiled(blotch, x, y))
			var d := _tiled(detail, x, y)
			var col := c_paint * (0.86 + b * 0.28)
			col = col.lerp(c_bare, wear * 0.85)
			col = col.lerp(c_grime, base_band * 0.6)
			if y >= 430 and y < 472:
				col = col.lerp(c_band, 0.65)  # banda de rotulación
			var g := (_hash(x, y, 17) - 0.5) * 0.05
			alb[i * 3] = _byte(col.r + g)
			alb[i * 3 + 1] = _byte(col.g + g)
			alb[i * 3 + 2] = _byte(col.b + g)
			rgh[i] = _byte(clampf(lerpf(0.58, 0.82, wear) + (d - 0.5) * 0.10, 0.3, 0.95))
			hgt[i] = _byte(clampf(0.5 + (b - 0.5) * 0.25 + (d - 0.5) * 0.25
					- wear * 0.10, 0.0, 1.0))
			dark[i] = clampf(wear * 0.5 + base_band * 0.8, 0.0, 1.0)
	_save_rgb(alb, TEX_DIR + "/caja_albedo.png")
	_save_gray(rgh, TEX_DIR + "/caja_rough.png")
	_save_normal(hgt, 1.8, TEX_DIR + "/caja_normal.png")
	_save_gray(_ao_from(hgt, dark), TEX_DIR + "/caja_ao.png")


# --- Materiales -----------------------------------------------------------------

func _pbr(name: String, stem: String, metallic: float, tile_m: float,
		normal_scale: float) -> void:
	var m := StandardMaterial3D.new()
	m.albedo_texture = load(TEX_DIR + "/" + stem + "_albedo.png")
	m.normal_enabled = true
	m.normal_texture = load(TEX_DIR + "/" + stem + "_normal.png")
	m.normal_scale = normal_scale
	m.roughness_texture = load(TEX_DIR + "/" + stem + "_rough.png")
	m.roughness = 1.0
	m.metallic = metallic
	# AO horneado (variante oscura): asienta los objetos y oscurece
	# juntas y rincones en cualquier renderer; canal rojo del mapa.
	m.ao_enabled = true
	m.ao_texture = load(TEX_DIR + "/" + stem + "_ao.png")
	m.ao_light_affect = 0.35
	# Triplanar mundial: las mallas de Cyclops convertidas no traen UV
	# útiles; la proyección por posición mundial da densidad constante
	# (1 baldosa = tile_m metros) en suelos, muros y props por igual.
	m.uv1_triplanar = true
	m.uv1_world_triplanar = true
	var s := 1.0 / tile_m
	m.uv1_scale = Vector3(s, s, s)
	if "uv1_triplanar_sharpness" in m:
		m.set("uv1_triplanar_sharpness", 0.65)
	var err := ResourceSaver.save(m, MAT_DIR + "/" + name + ".tres")
	print("MAT ", name, " err=", err)


func _gen_materiales() -> void:
	_pbr("mat_hormigon_frio", "hormigon", 0.0, 4.0, 0.7)
	_pbr("mat_suelo_humedo", "suelo", 0.08, 4.0, 0.5)
	# Metálico 0,60 (la muestra llevaba 0,85): sin mapa de entorno, un
	# metal casi puro no recoge el ambiente y sus caras sin luz directa
	# leen silueta negra (la trasera del rack R4 en la captura 02);
	# a 0,60 conserva el carácter metálico bajo luz directa y deja
	# que el ambiente levante las caras en sombra.
	_pbr("mat_acero_oscuro", "acero", 0.60, 2.0, 0.5)
	_pbr("mat_caja_industrial", "caja", 0.30, 2.0, 0.7)
	# Lámpara de recepción: el ÚNICO acento cálido de la zona
	# (naranja Bitcoin #F7931A, Art Bible §3). Emisivo pequeño y
	# localizado; motiva la omni cálida del mostrador.
	var lamp := StandardMaterial3D.new()
	lamp.albedo_color = Color(0.10, 0.05, 0.01)
	lamp.emission_enabled = true
	lamp.emission = Color(0.969, 0.576, 0.102)  # #F7931A
	lamp.emission_energy_multiplier = 4.5
	lamp.roughness = 0.4
	var err := ResourceSaver.save(lamp, MAT_DIR + "/mat_lampara_recepcion.tres")
	print("MAT mat_lampara_recepcion err=", err)


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	var phase := "texturas"
	if args.size() >= 1:
		phase = args[0]
	DirAccess.make_dir_recursive_absolute(TEX_DIR)
	DirAccess.make_dir_recursive_absolute(MAT_DIR)
	if phase == "materiales":
		_gen_materiales()
	else:
		_gen_hormigon()
		_gen_suelo()
		_gen_acero()
		_gen_caja()
	print("GEN_MUELLE fase=", phase, " OK")
	get_tree().quit()
