extends Node
## PRUEBA DEL VAULT DE VENTANA DEL KILLER (dictado de
## Sr. Stone, 2026-12-21: «que el killer tenga la opción de
## hacerlo pero más lento»; REGLAS-TRAVESIA-Y-AGACHARSE-
## 2026-12-21 §1.3).
##
## En el nivel real 001, en plena persecución: el Banco está
## junto a una ventana de vault y su objetivo (la última
## posición conocida del jugador) está al otro lado. El
## Banco debe:
##   1. iniciar el vault en vez de rodear;
##   2. cruzarlo en su tiempo — 1,7 s (constantes universales
##      DbD), más lento que cualquier nivel del jugador
##      (0,5/0,9/1,5 s);
##   3. cruzarlo por el vano, con trayectoria continua (ningún
##      frame teletransporta) y el arco por encima de la
##      barrera;
##   4. NO atacar durante el vault (ni toque ni embestida);
##   5. aterrizar al otro lado de la ventana.
##
## El jugador se coloca a 8 m al otro lado: fuera del alcance
## de la embestida (6 m), para que el caso sea el del loop de
## DbD — el killer llega a la ventana y la cruza — y no un
## ataque a través del vano.

var _assert: TestAssert


func _step_frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)
	var packed: PackedScene = load("res://scenes/levels/level_01.tscn")
	var level: Node = packed.instantiate()
	add_child(level)
	await _step_frames(15)
	var bank := level.get("_bank") as CharacterBody3D
	var player := level.get("_player") as CharacterBody3D
	_assert.check(bank != null and player != null,
		"killer vault: el 001 trae Banco y jugador")
	var windows := get_tree().get_nodes_in_group("vault_windows")
	_assert.check(windows.size() > 0,
		"killer vault: el 001 trae ventanas saltables")
	var win := windows[0] as Node3D
	var axis := String(win.get("cross_axis"))
	var off_bank := Vector3(0, 0, 1.8)
	var off_player := Vector3(0, 0, -8.0)
	if axis == "x":
		off_bank = Vector3(1.8, 0, 0)
		off_player = Vector3(-8.0, 0, 0)
	# El Banco, junto a la ventana en su lado; el jugador, al
	# otro lado. Persecución declarada por el canal justo:
	# el Banco lo ha visto ahí (player_spotted), sin
	# conocimiento mágico posterior.
	bank.velocity = Vector3.ZERO
	bank.global_position = win.global_position + off_bank \
		+ Vector3(0, 1.15, 0)
	player.velocity = Vector3.ZERO
	player.global_position = win.global_position + off_player \
		+ Vector3(0, 0.95, 0)
	await _step_frames(3)
	bank.call("player_spotted", player.global_position)
	_assert.check(int(bank.get("current_state")) == 3,
		"killer vault: el Banco está en persecución (CHASE)")
	var vaults_before := Telemetry.count("bank_window_vault")
	# Muestreo de la persecución hasta que el vault termine.
	var saw_vault := false
	var vault_frames := 0
	var attacked_during := false
	var worst_step := 0.0
	var peak := -INF
	var prev := bank.global_position
	var guard := 0
	while guard < 600:
		await get_tree().physics_frame
		guard += 1
		worst_step = maxf(worst_step,
			bank.global_position.distance_to(prev))
		prev = bank.global_position
		if bool(bank.get("is_vaulting")):
			saw_vault = true
			vault_frames += 1
			peak = maxf(peak, bank.global_position.y)
			if bool(bank.call("is_attacking")):
				attacked_during = true
		elif saw_vault:
			break
	_assert.check(saw_vault,
		"killer vault: junto a la ventana y con el objetivo al otro lado, el Banco la cruza en vez de rodear")
	_assert.check(vault_frames >= 88 and vault_frames <= 118,
		"killer vault: el cruce dura ~1,7 s (medido %.2f s; el jugador tarda 0,5–1,5 s)"
		% (vault_frames / 60.0))
	_assert.check(is_equal_approx(
		float(bank.get("vault_duration")), 1.7),
		"killer vault: su tiempo registrado es 1,7 s (constantes universales DbD)")
	_assert.check(not attacked_during,
		"killer vault: NO ataca durante el cruce")
	_assert.check(worst_step < 0.35,
		"killer vault: el cruce es continuo (paso máx %.3f m, sin teletransporte)"
		% worst_step)
	_assert.check(peak > win.global_position.y + 1.6,
		"killer vault: el arco pasa por el vano, sobre la barrera (pico %.2f m)"
		% (peak - win.global_position.y))
	_assert.check(Telemetry.count("bank_window_vault")
		== vaults_before + 1,
		"killer vault: la telemetría cuenta el cruce")
	# Aterrizó al otro lado: el signo a lo largo del eje de
	# cruce se invirtió respecto a su lado de partida.
	var side_after := 0.0
	if axis == "x":
		side_after = signf(bank.global_position.x
			- win.global_position.x)
	else:
		side_after = signf(bank.global_position.z
			- win.global_position.z)
	var side_player := 0.0
	if axis == "x":
		side_player = signf(player.global_position.x
			- win.global_position.x)
	else:
		side_player = signf(player.global_position.z
			- win.global_position.z)
	_assert.check(side_after != 0.0 and side_after == side_player,
		"killer vault: el Banco aterriza al otro lado de la ventana")
	level.queue_free()
	await _step_frames(3)
	_assert.finish()
