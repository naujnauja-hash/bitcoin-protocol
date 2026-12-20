class_name ChaseDoor
extends Node3D
## Puerta de persecución — Protocol Loop (GDD §3I, fase 1).
##
## Puerta corredera de seguridad en los pasos de la columnata. El
## jugador la abre/cierra con E (vía el nivel). Cerrada, bloquea
## físicamente el paso: el Banco Central NO la atraviesa — si llega a
## ella cerrada, tarda `bank_force_delay` segundos en forzarla (ese es
## el tiempo que el loop compra), la abre con ruido y sigue. Nunca es
## un bloqueo permanente: siempre hay otras rutas y la propia puerta
## se puede reabrir.
##
## Bloqueo electrónico (base de la fase 3 del Protocol Loop):
## `lock_for()` impide que el JUGADOR la abra durante unos segundos —
## lo usará el Threat Director cuando aprenda el patrón de puerta
## repetida (GDD §3I). El Banco la fuerza igual tras su retardo.

signal state_changed(door: Node3D, closed: bool)
signal forced_open(door: Node3D)

@export var door_id := ""
## Segundos que el Banco Central tarda en forzar la puerta cerrada.
@export var bank_force_delay := 3.0
## Cuánto se desplaza el panel al abrirse (se esconde en el pilar).
@export var open_offset := 5.4

var is_closed := false
var lock_remaining := 0.0

var _bank_timer := 0.0
## Cierre pedido con el jugador en el vano: se completa en
## cuanto el vano quede libre (arreglo del playtest
## 2026-12-20, ver set_closed).
var _close_pending := false
var _panel: Node3D = null
var _shape: CollisionShape3D = null


func _ready() -> void:
	add_to_group("chase_doors")
	if door_id == "":
		door_id = name
	_panel = get_node_or_null("DoorBody/DoorPanelMesh")
	_shape = get_node_or_null("DoorBody/DoorShape")
	_apply()


func is_locked() -> bool:
	return lock_remaining > 0.0


## Bloqueo electrónico temporal: el jugador no puede ABRIRLA (sí
## cerrarla) hasta que expire. Lo invoca el Threat Director (fase 3).
func lock_for(seconds: float) -> void:
	lock_remaining = maxf(lock_remaining, seconds)


## Alterna el estado. Devuelve false si un bloqueo electrónico impide
## abrirla (cerrarla siempre se puede).
func toggle() -> bool:
	if is_closed and is_locked():
		return false
	set_closed(not is_closed)
	return true


func set_closed(value: bool) -> void:
	if not value:
		# Abrir (o reafirmar la apertura) cancela un cierre
		# pendiente: la última orden manda.
		_close_pending = false
	if is_closed == value:
		return
	if value and _player_in_doorway():
		# Arreglo del playtest 2026-12-20: el panel se desliza
		# al vano de forma instantánea; si el jugador está en
		# el vano, la forma se materializaba dentro de su
		# cápsula y la despenetración lo expulsaba a un lado
		# aleatorio — también al otro lado del muro. El cierre
		# queda PENDIENTE y se completa cuando el vano quede
		# libre: nunca se empuja al jugador a través del muro.
		_close_pending = true
		return
	_close_pending = false
	is_closed = value
	_bank_timer = 0.0
	_apply()
	state_changed.emit(self, is_closed)


## ¿Está el jugador dentro del vano que el panel ocuparía al
## cerrar? El vano es la posición cerrada del panel (x local 0
## en el espacio de DoorBody), crecida por el radio del
## jugador (0,35 m). Sin forma de panel no hay vano que
## proteger: no bloquea.
func _player_in_doorway() -> bool:
	if _shape == null or not (_shape.shape is BoxShape3D):
		return false
	var body := _shape.get_parent() as Node3D
	var player := get_tree().get_first_node_in_group("player") as Node3D
	if body == null or player == null:
		return false
	var local := body.global_transform.affine_inverse() \
		* player.global_position
	var size := (_shape.shape as BoxShape3D).size
	return absf(local.x) <= size.x * 0.5 + 0.35 \
		and absf(local.z - _shape.position.z) <= size.z * 0.5 + 0.35


func _apply() -> void:
	var x := 0.0 if is_closed else open_offset
	if _panel:
		_panel.position.x = x
	if _shape:
		_shape.position.x = x


func _physics_process(delta: float) -> void:
	if _close_pending and not _player_in_doorway():
		_close_pending = false
		set_closed(true)
	if lock_remaining > 0.0:
		lock_remaining = maxf(lock_remaining - delta, 0.0)
	if not is_closed:
		_bank_timer = 0.0
		return
	var bank := get_tree().get_first_node_in_group("central_bank") as Node3D
	if bank == null:
		return
	if bank.global_position.distance_to(global_position) <= 2.2:
		_bank_timer += delta
		if _bank_timer >= bank_force_delay:
			set_closed(false)
			forced_open.emit(self)
	else:
		_bank_timer = 0.0
