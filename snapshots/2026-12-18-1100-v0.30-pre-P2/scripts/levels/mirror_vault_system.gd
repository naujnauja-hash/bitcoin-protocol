class_name MirrorVaultSystem
extends RefCounted
## Sistema de THE MIRROR VAULT — Bloque 017 (GDD §5).
##
## Logica pura y determinista (sin escena, probada headless).
## La boveda de espejos es el corazon de la vigilancia: el
## Banco se mira a si mismo en su capa digital. El jugador
## puede VOLVER ESA CAPA CONTRA LOS DRONES por ventanas
## breves, y la propia boveda guarda la MEJORA DE
## FRANKENSTEIN del acto:
##
## - ANULACION ESPEJO (mirror override): un control de espejo
##   refleja la capa digital sobre sus propios ojos durante
##   OVERRIDE_SECONDS (15 s): el nivel desactiva a todos los
##   enemigos electronicos alcanzables durante esa ventana
##   (disable_for del propio dron/secuaz — el Banco Central
##   NO es electronico y nunca se apaga: solo pierde a sus
##   ojos). Enfriamiento global OVERRIDE_COOLDOWN (30 s)
##   entre ventanas: la capa tarda en volver a confiar en
##   sus espejos.
## - NUCLEO ESPEJO (mejora de FRANKENSTEIN, §3J): con
##   UPGRADE_NODES nodos completados (3), el nucleo espejo
##   de la boveda queda accesible; instalarlo es permanente
##   en el bloque y sube FRANKENSTEIN a upgrade_level 2 —
##   su cadena de Blockchain Targeting pasa de 3 a 4
##   objetivos (la propia clase Frankenstein aplica el
##   limite: MAX_TARGETS + 1 con upgrade_level >= 2).
## - BOVEDA ABIERTA: con los 5 nodos la boveda queda
##   abierta (mirror_open) y la anulacion ya no hace falta:
##   no se puede activar mas.
##
## Sin killer: nada de sellado de salida; escapar solo
## exige reconstruir el codigo final de 5 fragmentos.

const NODES_TOTAL := 5
const OVERRIDE_SECONDS := 15.0
const OVERRIDE_COOLDOWN := 30.0
const UPGRADE_NODES := 3
const FRANKENSTEIN_UPGRADE_LEVEL := 2

var nodes_completed := 0
var overrides_used := 0
var upgrade_installed := false
var mirror_open := false

var _completed: Dictionary = {}
var _override_left := 0.0
var _cooldown := 0.0


func is_override_active() -> bool:
	return _override_left > 0.0


func override_time_left() -> float:
	return _override_left


func override_ready() -> bool:
	return _cooldown <= 0.0 and not is_override_active() and not mirror_open


func cooldown_left() -> float:
	return _cooldown


## Activa la ventana de anulacion: la capa digital se vuelve
## contra los drones durante OVERRIDE_SECONDS. Devuelve
## false si esta activa, en enfriamiento o la boveda ya
## esta abierta.
func activate_override() -> bool:
	if not override_ready():
		return false
	_override_left = OVERRIDE_SECONDS
	_cooldown = OVERRIDE_COOLDOWN
	overrides_used += 1
	return true


## El nucleo espejo se puede instalar con UPGRADE_NODES
## nodos completados y antes de instalarlo.
func upgrade_available() -> bool:
	return nodes_completed >= UPGRADE_NODES and not upgrade_installed


## Instala la mejora de FRANKENSTEIN (cadena de 4). Solo
## una vez y solo con el nucleo accesible.
func install_upgrade() -> bool:
	if not upgrade_available():
		return false
	upgrade_installed = true
	return true


func register_node_completed(node_id: String) -> void:
	if _completed.has(node_id):
		return
	_completed[node_id] = true
	nodes_completed += 1
	if nodes_completed >= NODES_TOTAL:
		mirror_open = true
		_override_left = 0.0


func tick(delta: float) -> void:
	if _override_left > 0.0:
		_override_left = maxf(_override_left - delta, 0.0)
	if _cooldown > 0.0:
		_cooldown = maxf(_cooldown - delta, 0.0)


func summary() -> String:
	if mirror_open:
		return "BOVEDA ABIERTA · ANULACIONES %d · MEJORA %s" % [
			overrides_used, "INSTALADA" if upgrade_installed else "SIN INSTALAR"]
	if is_override_active():
		return "ANULACION ACTIVA %ds · ANULACIONES %d" % [
			int(ceil(_override_left)), overrides_used]
	if upgrade_available():
		return "NUCLEO ESPEJO LISTO · ENFRIAMIENTO %ds" % int(ceil(_cooldown))
	return "ESPEJOS EN ESPERA · ENFRIAMIENTO %ds · NODOS %d/5" % [
		int(ceil(_cooldown)), nodes_completed]
