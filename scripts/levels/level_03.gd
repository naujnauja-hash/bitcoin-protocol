extends BaseLevel
## THE PAPER ARCHIVES (Bloque 003) — datos y sistema propio del
## bloque. La lógica común vive en BaseLevel (Fase 1.5, Tarea 4
## Fase B); este script declara los datos del bloque (métodos
## virtuales, Condición 1) y su sistema propio: THE BANK BOSS
## (BankBossSystem; cuerpo en scripts/ai/bank_boss.gd) — caza por
## rastro físico, levanta tormentas de papel y barricadas, y cae
## sellado en la bóveda del este. Sin su caída la salida no se abre.
##
## Posición de la interacción propia en la cadena de _try_interact
## (Condición 3): los controles de archivo y las barricadas van EN
## MITAD de la cadena (tras las estaciones del Arsenal, antes de
## las puertas de persecución), servidos por el gancho
## _try_level_interact_mid(), exactamente donde el original
## evaluaba _nearest_archive_control() y _nearest_barricade().
## La condición de salida del bloque va en _can_exit(): con el
## jefe libre, el panel del código final no se abre (la base lo
## consulta en _open_final) y sellarlo con el código listo abre
## la salida desde el propio control de sello, como el original.

const FRAGMENTS := {"NodeB": "8A", "NodeD": "C2", "NodeF": "5F"}
const PUZZLES := {"NodeB": "transaction_routing", "NodeD": "transaction_routing", "NodeF": "hash"}
const PUZZLE_SEEDS := {"NodeB": 903, "NodeD": 1203, "NodeF": 5150}
const FINAL_CODE_SEED := 31337
const CAMPAIGN_BLOCK := 3
const NODE_TITLES := {
	"NodeB": "B - WEST AISLES",
	"NodeD": "D - DEBT INDEX",
	"NodeF": "F - VAULT ANNEX",
}
const ARCHIVE_RANGE := 3.0
const BARRICADE_RANGE := 3.2

var _boss_sys: BankBossSystem = null
var _boss: Node3D = null
var _archive_controls: Array = []
var _barricade_panels := {}
var _vault_door_panel: MeshInstance3D = null
var _vault_door_shape: CollisionShape3D = null
var _trace_timer := 0.0
var _trace_last_pos := Vector3.ZERO
var _boss_tick_timer := 0.0
var _boss_sealed := false


func _get_fragments() -> Dictionary:
	return FRAGMENTS


func _get_puzzles() -> Dictionary:
	return PUZZLES


func _get_puzzle_seeds() -> Dictionary:
	return PUZZLE_SEEDS


func _get_final_code_seed() -> int:
	return FINAL_CODE_SEED


func _get_campaign_block() -> int:
	return CAMPAIGN_BLOCK


func _get_node_titles() -> Dictionary:
	return NODE_TITLES


func _show_welcome() -> bool:
	_show_message("BLOQUE 003 THE PAPER ARCHIVES: THE BANK BOSS caza por tu rastro. Completa los nodos, reordena el indice y sellalo en la boveda del este.", 7.0)
	return true


func _register_level_systems() -> void:
	_boss_sys = BankBossSystem.new()
	_boss = get_node_or_null("BankBoss")
	_archive_controls = get_tree().get_nodes_in_group("archive_controls")
	for bn in ["BarricadeWest", "BarricadeEast"]:
		var bp = get_node_or_null(bn)
		if bp:
			_barricade_panels[bn] = bp
	_vault_door_panel = get_node_or_null("VaultDoorPanel")
	_vault_door_shape = get_node_or_null("VaultDoorBody/VaultDoorShape")
	_trace_last_pos = _player.global_position if _player else Vector3.ZERO
	_update_archive_visuals()


func _tick_level_systems(delta: float) -> void:
	_apply_boss(delta)


## Interacción propia en su posición original de la cadena (mid):
## primero los controles de archivo y después las barricadas.
func _try_level_interact_mid() -> bool:
	var actl := _nearest_archive_control()
	if actl != null:
		_use_archive_control(actl)
		return true
	var barr := _nearest_barricade()
	if barr != "":
		_clear_barricade(barr)
		return true
	return false


## Prompt propio en su posición original de la cadena de prompts
## (tras la ventana saltable, antes de los escondites).
func _extra_prompts_early() -> String:
	var actl := _nearest_archive_control()
	if actl != null:
		return "[E] Usar: %s" % String(actl.get("display_name"))
	var barr := _nearest_barricade()
	if barr != "":
		return "[E] Despejar barricada de registros"
	return ""


## Sin la caída del BANK BOSS la salida no se abre.
func _can_exit() -> bool:
	return _boss_sys == null or _boss_sys.defeated


## Al caer un nodo: registrarlo en el sistema del jefe (el conteo
## ya incrementado por la base equivale al +1 del original) y
## avisar cuando el índice de la deuda queda reordenado.
func _on_node_completed_level(_node_id: String) -> void:
	if _boss_sys:
		_boss_sys.set_nodes_completed(fragments_collected)
		if _boss_sys.debt_reordered:
			_show_message("INDICE DE LA DEUDA REORDENADO: el mapa mental de THE BANK BOSS se desordena (busca mas lento). Atraelo a la boveda con su senuelo y SELLALO.", 6.0)


func _extra_objective_lines() -> Array:
	if _boss_sys:
		return ["BOSS: %s" % _boss_sys.summary()]
	return []


## --- THE BANK BOSS: trazas, senuelos, tormentas, barricadas y boveda -----

func _nearest_archive_control() -> Node3D:
	if _player == null:
		return null
	var best: Node3D = null
	var best_dist := ARCHIVE_RANGE
	for c in _archive_controls:
		var d: float = _player.global_position.distance_to(c.global_position)
		if d <= best_dist:
			best = c
			best_dist = d
	return best


func _barricade_at_player() -> String:
	# La barricada oeste cierra el vano x=-12; la este, el x=+12.
	if _player == null or _boss_sys == null:
		return ""
	if _boss_sys.is_barricade_closed("barricade_west") and absf(_player.global_position.x + 12.0) < 4.0 and absf(_player.global_position.z + 16.0) < 3.2:
		return "barricade_west"
	if _boss_sys.is_barricade_closed("barricade_east") and absf(_player.global_position.x - 12.0) < 4.0 and absf(_player.global_position.z + 16.0) < 3.2:
		return "barricade_east"
	return ""


func _nearest_barricade() -> String:
	return _barricade_at_player()


func _clear_barricade(route_id: String) -> void:
	if _boss_sys and _boss_sys.clear_barricade(route_id):
		_emit_noise("barricade", _player.global_position, 0.6)
		_show_message("Barricada despejada: la ruta de loop vuelve a estar abierta.", 3.0)
		_update_archive_visuals()
		_update_objective()


func _use_archive_control(ctl: Node3D) -> void:
	if _boss_sys == null:
		return
	if String(ctl.get("control_kind")) == "seal":
		var bpos: Vector3 = _boss.global_position if _boss else Vector3.ZERO
		var pillar: String = _boss_sys.seal_vault(bpos)
		if pillar != "":
			_boss_sealed = true
			_emit_noise("vault_seal", ctl.global_position, 0.9)
			if _boss and _boss.has_method("mark_defeated"):
				_boss.mark_defeated()
			if _campaign:
				_campaign.defeat_killer("bank_boss")
				_campaign.save_to(CAMPAIGN_SAVE_PATH)
			_update_archive_visuals()
			_show_message("THE BANK BOSS SELLADO EN LA BOVEDA. WHO KNOWS WHO pierde el pilar: %s. Reconstruye el codigo en la puerta del este." % pillar.to_upper(), 7.0)
			if _code_ready and not _exit_open:
				_open_exit()
		elif not _boss_sys.debt_reordered:
			_show_message("SELLO INACTIVO: primero completa los 3 nodos para reordenar el indice de la deuda.", 4.0)
		else:
			_show_message("SELLO: THE BANK BOSS no esta dentro de la boveda. Planta el SENUELO DE BOVEDA para atraerlo.", 4.0)
	else:
		var lure_pos: Vector3 = BankBossSystem.vault_center() if String(ctl.get("control_id")) == "decoy_vault" else ctl.global_position
		_boss_sys.place_decoy(lure_pos)
		_emit_noise("decoy", ctl.global_position, 0.7)
		_show_message("SENUELO plantado: una traza falsa en %s. THE BANK BOSS ira a leerla." % BankBossSystem.aisle_at(lure_pos).to_upper(), 4.0)
	_update_objective()


## Refleja barricadas (subidas = cerradas) y la puerta de la boveda
## (bajada y sellada cuando el jefe cae dentro).
func _update_archive_visuals() -> void:
	if _boss_sys == null:
		return
	var by_route := {"BarricadeWest": "barricade_west", "BarricadeEast": "barricade_east"}
	for bn in by_route:
		var bp = _barricade_panels.get(bn)
		if bp:
			var closed: bool = _boss_sys.is_barricade_closed(String(by_route[bn]))
			bp.visible = closed
			var body = bp.get_node_or_null("BarricadeBody/BarricadeShape") as CollisionShape3D
			if body:
				body.disabled = not closed
	if _vault_door_panel:
		_vault_door_panel.position.y = 1.6 if _boss_sys.defeated else 5.6
	if _vault_door_shape:
		_vault_door_shape.disabled = not _boss_sys.defeated


## Ciclo del jefe: trazas del jugador (cada 4 s si se movio),
## tormentas, barricadas y movimiento del cuerpo hacia su objetivo
## (traza o senuelo; nunca la posicion actual del jugador).
func _apply_boss(delta: float) -> void:
	if _boss_sys == null:
		return
	_boss_sys.tick(delta)
	if _player and not bool(_player.get("is_hiding")) and not _boss_sys.defeated:
		_trace_timer += delta
		if _trace_timer >= 4.0:
			_trace_timer = 0.0
			if _player.global_position.distance_to(_trace_last_pos) > 2.0:
				_trace_last_pos = _player.global_position
				_boss_sys.register_trace(BankBossSystem.aisle_at(_player.global_position), _player.global_position)
	if _boss_sys.should_trigger_storm():
		var dom: String = _boss_sys.dominant_aisle()
		if _boss_sys.trigger_storm():
			_emit_noise("paper_storm", _player.global_position if _player else Vector3.ZERO, 0.8)
			var route := "barricade_west" if dom == "west" else "barricade_east"
			if _boss_sys.raise_barricade(route):
				_emit_noise("barricade", _player.global_position if _player else Vector3.ZERO, 0.6)
				_update_archive_visuals()
			_show_message("TORMENTA DE PAPEL: THE BANK BOSS leyo tu rastro en %s. Vision cegada y una barricada cierra tu ruta." % dom.to_upper(), 5.0)
	# Vision durante la tormenta: ciega tambien al Banco Central.
	if _bank:
		var vf: float = _boss_sys.vision_factor()
		_bank.set("room_view_multiplier", float(_bank.get("room_view_multiplier")) * vf if vf < 1.0 else float(_bank.get("room_view_multiplier")))
	_boss_tick_timer += delta
	if _boss and _boss_tick_timer >= 0.5:
		_boss_tick_timer = 0.0
		_boss.set("speed_mult", _boss_sys.boss_speed_mult())
		var tgt: Dictionary = _boss_sys.boss_target()
		if bool(tgt.get("has_target", false)):
			_boss.set_target(tgt["position"], String(tgt["source"]))
			if String(tgt["source"]) == "decoy" and _boss.global_position.distance_to(tgt["position"]) < 1.5:
				_boss_sys.clear_decoy()
