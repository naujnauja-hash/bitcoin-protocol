extends Node

var _t := 0.0
var _done := false


func _ready() -> void:
	var ps: PackedScene = load("res://scenes/levels/level_01.tscn")
	add_child(ps.instantiate())


func _physics_process(delta: float) -> void:
	_t += delta
	if _t >= 1.0 and not _done:
		_done = true
		var region: NavigationRegion3D = get_tree().get_first_node_in_group("player").get_parent().get_node("NavigationRegion3D")
		var map := region.get_navigation_map()
		print("DEBUG map valid=", NavigationServer3D.map_is_active(map))
		var from := Vector3(0, 0, -22)
		var to := Vector3(-20, 0, -24)
		print("DEBUG closest from=", NavigationServer3D.map_get_closest_point(map, from))
		print("DEBUG closest to=", NavigationServer3D.map_get_closest_point(map, to))
		var path := NavigationServer3D.map_get_path(map, from, to, true)
		print("DEBUG path points=", path.size(), " path=", path)
		var bank: Node3D = get_tree().get_first_node_in_group("central_bank")
		var agent: NavigationAgent3D = bank.get_node("NavigationAgent3D")
		agent.target_position = to
		print("DEBUG agent finished=", agent.is_navigation_finished(), " next=", agent.get_next_path_position())
		get_tree().quit()
