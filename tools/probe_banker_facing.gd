extends Node3D
## SONDA (herramienta de verificación, no es prueba de suite):
## mide el FRENTE ANATÓMICO real del cuerpo del Banker en el
## espacio local de BankerVisual, para contrastarlo con la
## convención de orientación del proyecto (frente = −Z):
##   - la dirección de los dedos del pie (toe − foot): el
##     frente anatómico del modelo, verdad de terreno;
##   - dónde cae la barriga (pieza delantera del retrato);
##   - dónde cae una lente de las gafas (cara).
## Si los tres apuntan a −Z local, la convención heredada
## del jugador es correcta para este cuerpo; si apuntan a
## +Z, el cuerpo caminaría «moonwalk» y hay que corregirlo.
## RESULTADO (2026-12-20): la sonda midió el frente a +Z
## (dedos: punto con +Z = 0,9998) y el vestuario caía a la
## espalda; BankerVisual quedó corregido (giro π de la
## instancia + Z del vestuario al frente anatómico de cada
## hueso) y la sonda debe leer ahora: dedos y lente con
## punto ≈ +1 contra −Z, y la barriga en Z local NEGATIVO
## (el frente del nodo ya es −Z).
## Uso: godot --headless --path . res://tools/probe_banker_facing.tscn

var _assert := TestAssert.new()


func _ready() -> void:
	var body := BankerVisual.new()
	add_child(body)
	body.play_state("Walk")
	for i in 45:
		await get_tree().physics_frame
	var skel := body.skeleton_node()
	_assert.check(skel != null, "sonda: el cuerpo tiene esqueleto")
	var inv := body.global_transform.affine_inverse()

	var foot := Vector3.ZERO
	var toe := Vector3.ZERO
	for lado in ["L", "R"]:
		var f := skel.find_bone("DEF-foot." + lado)
		var t := skel.find_bone("DEF-toe." + lado)
		foot += inv * (skel.global_transform * skel.get_bone_global_pose(f)).origin
		toe += inv * (skel.global_transform * skel.get_bone_global_pose(t)).origin
	foot /= 2.0
	toe /= 2.0
	var dir_pies := toe - foot
	dir_pies.y = 0.0
	dir_pies = dir_pies.normalized()
	print("SONDA frente anatómico (dedos del pie): ", dir_pies,
		" · punto con −Z = ", dir_pies.dot(Vector3(0, 0, -1)),
		" · punto con +Z = ", dir_pies.dot(Vector3(0, 0, 1)))

	# La barriga: la esfera del aditamento de DEF-spine.001.
	var barriga_pos := Vector3.ZERO
	var lente_pos := Vector3.ZERO
	var cabeza_pos := Vector3.ZERO
	for att in skel.get_children():
		if not (att is BoneAttachment3D):
			continue
		var a := att as BoneAttachment3D
		if a.bone_name == "DEF-spine.001" and a.get_child_count() > 0:
			barriga_pos = inv * (a.get_child(0) as Node3D).global_position
		if a.bone_name == "DEF-head":
			cabeza_pos = inv * (skel.global_transform
				* skel.get_bone_global_pose(skel.find_bone("DEF-head"))).origin
			if a.get_child_count() > 1:
				lente_pos = inv * (a.get_child(1) as Node3D).global_position
	var dir_barriga := barriga_pos
	dir_barriga.y = 0.0
	print("SONDA barriga en local: ", barriga_pos,
		" · su Z = ", barriga_pos.z)
	var dir_lente := lente_pos - cabeza_pos
	dir_lente.y = 0.0
	dir_lente = dir_lente.normalized()
	print("SONDA dirección de la lente (cara): ", dir_lente,
		" · punto con −Z = ", dir_lente.dot(Vector3(0, 0, -1)),
		" · punto con +Z = ", dir_lente.dot(Vector3(0, 0, 1)))
	get_tree().quit()
