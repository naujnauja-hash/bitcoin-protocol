class_name SettingsApplier
extends Node
## SettingsApplier — empujador de la sensibilidad (2026-12-20).
##
## El menú principal lo instala UNA vez como hijo de la raíz
## del árbol: sobrevive a los cambios de escena (menú → bloque
## → transición → menú) y aplica el multiplicador de
## sensibilidad de GameSettings al nodo del jugador en cuanto
## entra al árbol (antes de su primer input, porque la
## sensibilidad se lee al llegar cada evento de ratón).
##
## Con el multiplicador en 1.0 (el defecto) no toca nada: el
## valor de autor de cada escena queda intacto.

const NODE_NAME := "SettingsApplier"


static func ensure_installed(tree: SceneTree) -> void:
	if tree.root.has_node(NODE_NAME):
		return
	var applier := SettingsApplier.new()
	applier.name = NODE_NAME
	tree.root.add_child(applier)


func _ready() -> void:
	get_tree().node_added.connect(_on_node_added)


func _on_node_added(node: Node) -> void:
	if GameSettings.sensitivity_mult == 1.0:
		return
	if not node.is_in_group("player"):
		return
	var current = node.get("mouse_sensitivity")
	if current == null:
		return
	node.set("mouse_sensitivity",
		float(current) * GameSettings.sensitivity_mult)
