extends Node
## PRUEBA DE LA BASE QUATERNIUS — Paso 4 (CUERPOS Y ANIMACIÓN),
## ruta aprobada por Sr. Stone el 2026-12-20: quedarse en
## Godot 4.3 y usar la Universal Animation Library de Quaternius
## (CC0, verificada en LICENCIAS-ACTIVOS.md) como base de
## locomoción sobre UN solo esqueleto humanoide.
##
## Verifica contra el activo real importado
## (assets/animaciones/quaternius/AnimationLibrary_Godot_Standard.glb):
##   1. la escena carga y trae el esqueleto base del proyecto
##      (53 huesos, rig con prefijo DEF-, raíz «root») y la malla;
##   2. el AnimationPlayer trae las 46 animaciones y entre ellas
##      el conjunto de locomoción: Idle, Walk, Jog_Fwd, Sprint,
##      Crouch_Idle, Crouch_Fwd;
##   3. cada animación de locomoción REPRODUCE sin errores sobre
##      el esqueleto: avanza en el tiempo y mueve los huesos
##      (la pose agachada baja de verdad la cadera);
##   4. un AnimationTree con máquina de estados (Idle → Walk →
##      Run → Crouch), construido en código como se usará en la
##      locomoción del jugador, viaja entre estados y APLICA la
##      animación de cada estado al esqueleto (se verifica por
##      la pose: el pie se mueve al caminar/correr y la cadera
##      baja al agacharse). Nota de motor: con el árbol activo,
##      AnimationPlayer.current_animation queda vacío — el
##      árbol conduce al reproductor sin pasar por play(), así
##      que la pose del esqueleto es la señal fiable.
##
## Es una prueba de la BASE (esqueleto + animaciones), no de la
## integración con player_controller: eso llega en un paso
## posterior del Paso 4. El primer cuerpo que servirá esta base
## es el del jugador (Juan Stone).

const GLB_PATH := "res://assets/animaciones/quaternius/AnimationLibrary_Godot_Standard.glb"

var _assert: TestAssert
var _character: Node3D
var _skel: Skeleton3D
var _player: AnimationPlayer


## Los nombres del .glb traen sufijo «_Loop» en varias
## animaciones y el importador de Godot 4.3 los deja sin él;
## se resuelve el nombre real presente en la librería.
func _resolve_anim(base: String) -> String:
	if _player.has_animation(base):
		return base
	if _player.has_animation(base + "_Loop"):
		return base + "_Loop"
	return ""


func _play_and_sample(anim: String, bone: int) -> Dictionary:
	_player.play(anim)
	_player.seek(0.0, true)
	_player.advance(0.05)
	var pose_a := _skel.get_bone_global_pose(bone)
	var pos_a := _player.current_animation_position
	_player.advance(0.3)
	var pose_b := _skel.get_bone_global_pose(bone)
	var pos_b := _player.current_animation_position
	return {"pose_a": pose_a, "pose_b": pose_b,
		"pos_a": pos_a, "pos_b": pos_b}


func _ready() -> void:
	_assert = TestAssert.new()
	add_child(_assert)

	# --- 1. Carga y esqueleto base ------------------------------
	var packed := load(GLB_PATH) as PackedScene
	_assert.check(packed != null,
		"quaternius: el .glb de la librería carga como PackedScene")
	_character = packed.instantiate() as Node3D
	add_child(_character)
	_skel = _character.find_child("Skeleton3D", true, false) as Skeleton3D
	_player = _character.find_child("AnimationPlayer", true, false) as AnimationPlayer
	_assert.check(_skel != null,
		"quaternius: la escena trae Skeleton3D")
	_assert.check(_player != null,
		"quaternius: la escena trae AnimationPlayer")
	_assert.check_eq(_skel.get_bone_count(), 53,
		"quaternius: el esqueleto base tiene 53 huesos")
	for bone_name in ["root", "DEF-hips", "DEF-spine.001",
			"DEF-thigh.L", "DEF-thigh.R", "DEF-upper_arm.L",
			"DEF-upper_arm.R", "DEF-head"]:
		_assert.check(_skel.find_bone(bone_name) != -1,
			"quaternius: hueso base presente: " + bone_name)
	_assert.check(_character.find_child("Mannequin", true, false) != null,
		"quaternius: la escena trae la malla Mannequin")

	# --- 2. Librería y conjunto de locomoción -------------------
	var all_anims := _player.get_animation_list()
	_assert.check_eq(all_anims.size(), 46,
		"quaternius: la librería trae 46 animaciones")
	var loco := {}
	for base in ["Idle", "Walk", "Jog_Fwd", "Sprint",
			"Crouch_Idle", "Crouch_Fwd"]:
		var resolved := _resolve_anim(base)
		_assert.check(resolved != "",
			"quaternius: animación de locomoción presente: " + base)
		loco[base] = resolved

	# --- 3. Reproducción sobre el esqueleto ---------------------
	var foot := _skel.find_bone("DEF-foot.L")
	var hips := _skel.find_bone("DEF-hips")
	var hips_y := {}
	for base in ["Walk", "Jog_Fwd", "Sprint", "Crouch_Fwd"]:
		var s := _play_and_sample(loco[base], foot)
		_assert.check(_player.is_playing()
				and _player.current_animation == loco[base],
			"quaternius: reproduce " + loco[base])
		_assert.check((s["pose_a"] as Transform3D).origin
				.distance_to((s["pose_b"] as Transform3D).origin) > 0.001,
			"quaternius: " + loco[base] + " mueve el pie del esqueleto")
	for base in ["Idle", "Crouch_Idle"]:
		var s := _play_and_sample(loco[base], foot)
		_assert.check(_player.is_playing()
				and _player.current_animation == loco[base],
			"quaternius: reproduce " + loco[base])
		_assert.check(float(s["pos_b"]) > float(s["pos_a"]) + 0.1,
			"quaternius: " + loco[base] + " avanza en el tiempo")
		hips_y[base] = (_skel.get_bone_global_pose(hips)).origin.y
	_assert.check(float(hips_y["Crouch_Idle"])
			< float(hips_y["Idle"]) - 0.15,
		"quaternius: la pose agachada baja la cadera del esqueleto")
	_player.stop()

	# --- 4. AnimationTree: máquina de estados de locomoción -----
	var sm := AnimationNodeStateMachine.new()
	var states := {"Idle": loco["Idle"], "Walk": loco["Walk"],
		"Run": loco["Jog_Fwd"], "Crouch": loco["Crouch_Idle"]}
	for state_name in states:
		var node_anim := AnimationNodeAnimation.new()
		node_anim.animation = states[state_name]
		sm.add_node(state_name, node_anim)
	for pair in [["Start", "Idle"], ["Idle", "Walk"],
			["Walk", "Run"], ["Run", "Crouch"]]:
		var tr := AnimationNodeStateMachineTransition.new()
		tr.advance_mode = AnimationNodeStateMachineTransition.ADVANCE_MODE_ENABLED
		tr.xfade_time = 0.1
		sm.add_transition(pair[0], pair[1], tr)
	var tree := AnimationTree.new()
	tree.tree_root = sm
	add_child(tree)
	# La ruta al reproductor se calcula con ambos nodos ya dentro
	# del árbol (si no, get_path_to devuelve una ruta inválida).
	tree.anim_player = tree.get_path_to(_player)
	tree.active = true
	var playback := tree.get("parameters/playback") \
		as AnimationNodeStateMachinePlayback
	# La máquina construida en código se arranca en su primer
	# estado con start(); travel() mueve entre los demás.
	playback.start("Idle")
	await get_tree().create_timer(0.35).timeout
	_assert.check_eq(playback.get_current_node(), "Idle",
		"quaternius: el AnimationTree arranca en Idle")
	var standing_hips_y := _skel.get_bone_global_pose(hips).origin.y
	for target in ["Walk", "Run"]:
		playback.travel(target)
		await get_tree().create_timer(0.35).timeout
		_assert.check_eq(playback.get_current_node(), target,
			"quaternius: el AnimationTree viaja a " + target)
		var w1 := _skel.get_bone_global_pose(foot).origin
		await get_tree().create_timer(0.3).timeout
		var w2 := _skel.get_bone_global_pose(foot).origin
		_assert.check(w1.distance_to(w2) > 0.001,
			"quaternius: en " + target + " el árbol mueve el esqueleto ("
			+ states[target] + ")")
	playback.travel("Crouch")
	await get_tree().create_timer(0.4).timeout
	_assert.check_eq(playback.get_current_node(), "Crouch",
		"quaternius: el AnimationTree viaja a Crouch")
	_assert.check(_skel.get_bone_global_pose(hips).origin.y
			< standing_hips_y - 0.15,
		"quaternius: en Crouch el árbol agacha el esqueleto ("
		+ states["Crouch"] + ")")
	tree.active = false

	_assert.finish()
