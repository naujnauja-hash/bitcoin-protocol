class_name Perception
extends RefCounted
## PERCEPCIÓN UNIFICADA — Etapa 2 · Sesión 1 (T1 de la guía, REESCRITA
## desde la especificación escrita de INTEGRACION-JARVIS.md por la
## DECISION-CODIGO-GUIA-2026-12-19: código propio, probado contra el
## proyecto actual; el ZIP de la guía no se abre ni se ejecuta).
##
## UN SOLO sistema de visión para todo el que ve en el Bloque 001:
## el Banco Central y los drones (Scout, y por herencia Guardian y
## Hunter) preguntan aquí. Ningún enemigo calcula su propio rayo de
## visión: `intersect_ray` de visión vive SOLO en este archivo (las
## cámaras, cuando entren como sistema, serán otra entrada del MISMO
## sistema, no un rayo nuevo por su cuenta).
##
## REGLA MADRE (intocable): nadie conoce la posición del jugador por
## magia. Toda detección nace de un canal con su regla:
## - VISTA: cono + distancia + línea de vista real (rayos contra la
##   geometría), con TRES muestras del cuerpo (pies, pecho, cabeza;
##   agachado, más bajas). La fracción de muestras visibles es la
##   EXPOSICIÓN (0..1): ver una parte expone poco; ver todo, mucho
##   (plan de la guía §4). Quien pregunta decide qué hace con ella:
##   el Banco la convierte en sospecha gradual; el Scout, en su
##   medidor de detección.
## - OÍDO: no vive aquí porque ya tiene su sistema — el SoundManager
##   propaga por ZONAS de sonido del mapa (misma zona ×1.0, vecina
##   ×0.65, lejana ×0.35, cobertura de maquinaria por zona) y entrega
##   al Banco la intensidad efectiva por receive_sound_event(). La
##   percepción es una sola porque la DECISIÓN es una sola: todo
##   canal termina en last_known_position + suspicion del Banco.
## - SENSORES Y CÁMARAS: entrarán como emisores del mismo bus (un
##   sensor que se dispara o una cámara que ve llamarán a los mismos
##   puntos de entrada del Banco: player_spotted / receive_sound_event
##   con su posición de EVENTO, nunca la del jugador si no coincide).
##
## La única excepción del juego a la regla madre es Who Knows Who
## (021) y NO es de este bloque ni usa este sistema para saber: su
## excepción está dictada por Sr. Stone y vive en su propio diseño.

## Anillos de proximidad aprobados («NUESTROS NÚMEROS» #21): la
## presencia del Banco se siente por distancia SIN dirección en tres
## bandas — 32 / 16 / 8 m. Clase reducida: 24 m de techo. Clase
## sigilo: 0 m (no siente nada; paga su peaje de velocidad y sonido
## propio, tabla aprobada). La señal de proximidad en sí es la T4 de
## la guía; aquí queda su geometría, en un solo lugar.
const RING_OUTER := 32.0
const RING_MID := 16.0
const RING_INNER := 8.0
const RING_REDUCED_MAX := 24.0

## Clase de velocidad de THE BANKER (ADOPTADO-DbD, clase media de
## killer 110 %): su cuerpo, cuando se construya su encuentro, se
## mueve a esta clase. El cuerpo que patrulla el 001 es el Banco
## Central, cuyas velocidades son las de SU fila de la tabla
## aprobada (patrulla 3,2 / investigación 3,8 / persecución 4,6):
## no se mezclan — el Banquero cobra; el Banco patrulla.
const BANKER_CLASS_SPEED := 4.4

## Alturas de muestra del cuerpo (desde los pies del objetivo).
const SAMPLES_STANDING: Array[float] = [0.25, 1.0, 1.6]
const SAMPLES_CROUCHED: Array[float] = [0.2, 0.55, 0.9]


## La pregunta única de visión. Devuelve un Dictionary:
## {visible, exposure, distance, samples_seen, samples_total}.
## - `eye`: posición de los ojos del que mira.
## - `forward`: dirección a la que mira (se aplana a XZ).
## - `view_angle_degrees`: SEMIángulo del cono (55 = cono de 110°).
##   180 o más = sin cono (los drones miran en todas direcciones).
## - `concealment`: ocultación del objetivo (0..1); reduce la
##   distancia efectiva con el factor de siempre (1 - ocult×0,7).
##   La ocultación TOTAL del escondite no pasa por aquí: escondido
##   = no visible lo decide el que pregunta ANTES de llamar (regla
##   del 2026-12-19), porque el mueble del escondite no tiene cuerpo
##   que tape el rayo.
static func check(space_state: PhysicsDirectSpaceState3D, eye: Vector3, forward: Vector3, target: Node3D, view_distance: float, view_angle_degrees: float, exclude: Array[RID] = [], concealment: float = 0.0) -> Dictionary:
	var result := {
		"visible": false,
		"exposure": 0.0,
		"distance": -1.0,
		"samples_seen": 0,
		"samples_total": 0,
	}
	if space_state == null or target == null:
		return result
	var to_target := target.global_position - eye
	result["distance"] = to_target.length()
	var effective_view := view_distance * (1.0 - clampf(concealment, 0.0, 1.0) * 0.7)
	if float(result["distance"]) > effective_view:
		return result
	# Cono: ángulo horizontal entre la mirada y el objetivo.
	if view_angle_degrees < 180.0:
		var f := Vector3(forward.x, 0.0, forward.z)
		var t := Vector3(to_target.x, 0.0, to_target.z)
		if t.length() >= 0.01 and f.length() >= 0.01:
			if rad_to_deg(f.normalized().angle_to(t.normalized())) > view_angle_degrees:
				return result
	# Tres muestras del cuerpo: pies, pecho, cabeza (agachado, bajas).
	var crouching := false
	if target.get("is_crouching") != null:
		crouching = bool(target.get("is_crouching"))
	var heights: Array[float] = SAMPLES_CROUCHED if crouching else SAMPLES_STANDING
	var seen := 0
	for h in heights:
		var point: Vector3 = target.global_position + Vector3.UP * h
		if _los_clear(space_state, eye, point, exclude, target):
			seen += 1
	result["samples_total"] = heights.size()
	result["samples_seen"] = seen
	result["exposure"] = float(seen) / float(heights.size())
	result["visible"] = seen > 0
	return result


## Línea de vista limpia entre dos puntos: sin impacto, o el primer
## impacto es el propio objetivo (su cuerpo no se tapa a sí mismo).
static func _los_clear(space_state: PhysicsDirectSpaceState3D, from: Vector3, to: Vector3, exclude: Array[RID], target: Node3D) -> bool:
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = exclude
	var hit := space_state.intersect_ray(query)
	return hit.is_empty() or hit.get("collider") == target


## Banda de proximidad por distancia (sin dirección): -1 fuera de
## todo anillo; 0 dentro del anillo mayor; 1 dentro del medio;
## 2 dentro del interior. `mode`: "standard" (techo 32), "reduced"
## (techo 24, la clase reducida aprobada) o "stealth" (0 m: nunca
## siente, devuelve siempre -1).
static func proximity_band(distance: float, mode: String = "standard") -> int:
	if mode == "stealth":
		return -1
	var outer := RING_OUTER
	if mode == "reduced":
		outer = RING_REDUCED_MAX
	if distance > outer:
		return -1
	if distance <= RING_INNER:
		return 2
	if distance <= RING_MID:
		return 1
	return 0
