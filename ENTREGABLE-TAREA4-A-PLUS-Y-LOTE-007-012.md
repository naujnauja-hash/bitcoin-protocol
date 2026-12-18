# ENTREGABLE — TAREA 4 FASE B: decisión A+ (002/003/006) + lote 007–012

**Estado: EN CURSO.** Pasos a–d de la decisión A+ cerrados el
2026-12-18 (ver registro en README). Este documento se completa
al cerrar el Bloque 012 y ENTONCES se entrega a Sr. Stone
(detención de la decisión A+, paso e). Rama: `fase1-5/base-level`.
Sin merge a main hasta cerrar los 18.

## 1. Decisión A+ — resultado

| Paso | Resultado |
|---|---|
| (a) Extractor A+ | ✅ Commit `458aa00`: expansión de ganchos first/mid/last; eliminada la normalización de first/last; única diferencia permitida = versión del HUD; suite 135 + huella 18/18 |
| (b) Sabotaje | ✅ Rama temporal `sabotaje-a-plus-002` (descartada): 002 con el control en FIRST → `GOLDEN FAIL level_02`, exit 1, orden expandido en la posición equivocada; 17/18 PASS |
| (c) Prioridad en ejecución | ✅ `tools/test_priority.gd` (12 aserciones, en `run_tests.sh`): pasó con el código ORIGINAL antes de migrar (commit `16fe806`) y sigue pasando tras cada migración |
| (d) Migración 002/003/006 | ✅ Ver tabla §2 |
| (e) Lote 007–012 | ⏳ En curso; entrega al cerrar el 012 |

## 2. Niveles migrados en esta etapa

| Bloque | Líneas antes → después | Commit |
|---|---|---|
| 002 THE FLOODGATES | 1.196 → 195 | `c8920c3` |
| 003 THE PAPER ARCHIVES | 1.273 → 263 | `f431c52` |
| 006 THE PACKET HALL | 1.324 → 320 | `72dee0b` |

Revertidos en esta etapa: ninguno. Suite tras cada migración y
al cierre de la etapa: 135 aserciones + huella 18/18 +
prioridad 12/12, VERDE.

## 3. Posiciones de interacción propia (Condición 3)

| Bloque | Interacción propia | Posición |
|---|---|---|
| 002 | controles de compuerta/drenaje | mid (tras estaciones, antes de puertas) |
| 003 | controles de archivo, luego barricadas | mid (mismo orden interno que el original) |
| 006 | controles de paquetes, luego compuertas del salón | mid (mismo orden interno que el original) |

## 4. Lista viva de ganchos de BaseLevel (decisión A+, punto 4)

Orden de llamada dentro de la base: `_register_level_systems`
(fin de `_ready`) · `_show_welcome` (fin de `_ready`) ·
`_tick_level_systems` (inicio de `_physics_process`) ·
`_effective_player_noise` (en `_physics_process`, al emitir
los pasos del jugador) ·
`_try_level_interact_first` → `_try_level_interact_after_pickups`
(entre pickups y estaciones) → `_try_level_interact_mid` →
`_try_level_interact_last` (cadena de `_try_interact`) ·
`_on_chase_route_used` (en las ramas de puerta y ventana de la
cadena común) · `_extra_prompts_early` (en `_update_prompt`,
tras la ventana, antes de escondites) · `_node_denied_prompt`
(en el bucle de nodos de `_update_prompt`) · `_can_hack` /
`_on_hack_denied` (en el bucle de nodos de `_try_interact`) ·
`_can_exit` (en `_open_final` vía `_can_open_final` y en
`_on_exit_body_entered`) · `_can_open_final` (en `_open_final`) ·
`_on_exit_blocked_level` (en `_open_exit` cuando `_can_exit` es
falso) ·
`_on_node_completed_level` / `_on_node_exploded_level` ·
`_on_exit_opened_level` · `_extra_objective_lines`,
`_extra_status_early`, `_extra_status`, `_extra_prompts` ·
`_bank_room_speed_mult` (en `_apply_chase_rooms`) ·
`_on_emp_level` (en `_try_emp`) · `_on_hunter_flush`,
`_on_auditor_report`, `_handle_level_input`.

| Gancho | Niveles que lo usan |
|---|---|
| `_get_*` (datos, Condición 1) | 001–011 (todos los migrados) |
| `_show_welcome` | 002, 003, 004, 005, 006, 007, 008, 009, 010, 011 |
| `_register_level_systems` | 002, 003, 004, 005, 006, 007, 008, 009, 010, 011 |
| `_tick_level_systems` | 002 (`_apply_water`), 003 (`_apply_boss`), 004 (`_apply_ascent`), 006 (`_apply_broadcaster`), 007 (`_apply_wiretap`), 008 (`_apply_uplink`), 009 (`_apply_oil_king`), 010 (`_apply_vault`), 011 (`_apply_trading`) |
| `_try_level_interact_after_pickups` | 011 (recoger la PEACEMAKER) — gancho nuevo en el lote 007–012; lo llama `_try_interact` de la base entre los pickups del Arsenal y las estaciones |
| `_effective_player_noise` | 011 (el caos sonoro tapa los pasos) — gancho nuevo en el lote 007–012; lo llama el bloque de emisión de pasos de `_physics_process` de la base |
| `_try_level_interact_mid` | 002, 003, 006, 007, 008, 009, 010, 011 |
| `_extra_prompts_early` | 002, 003, 006, 007, 008, 009, 010, 011 |
| `_can_hack` / `_on_hack_denied` | 002 (inundado), 005 (red en malla), 008 (NodeH sin ventana), 009 (nodo sin energía), 010 (nodo cubierto por el escudo del Guardian; ruido `guardian_shield` en la denegación) |
| `_node_denied_prompt` | 002 |
| `_can_exit` | 003 (BANK BOSS), 006 (BROADCASTER), 009 (OIL KING) |
| `_can_open_final` / `_on_exit_blocked_level` | 009 (código resuelto con la salida sellada) — ganchos nuevos en el lote 007–012; `_can_open_final` lo llama `_open_final` de la base (por defecto devuelve `_can_exit`) y `_on_exit_blocked_level` lo llama `_open_exit` cuando `_can_exit` es falso |
| `_on_node_completed_level` | 003, 004, 005, 006, 007, 008, 009, 010, 011 |
| `_extra_objective_lines` | 002 (AGUA), 003 (BOSS), 004, 005 (red), 006 (BOSS), 007 (CAPA DIGITAL), 008 (SUBIDA), 009 (CAMARA / SALIDA SELLADA), 010 (BOVEDA), 011 (PISO) |
| `_extra_objective_lines_early` | 008 (GHOST), 009 (GHOST), 010 (segmento vacío que preserva el separador literal « - » que el original ponía antes del sufijo de código/salida), 011 (PEACEMAKER + segmento vacío con el mismo separador literal) — gancho nuevo en el lote 007–012; lo llama `_update_objective` de la base |
| `_extra_status` | 008 (ventana/haz de subida), 009 (sector sellando/congelado o calendario), 010 (escudos activos de la bóveda), 011 (caos: sector que suena o silencio) |
| `_extra_status_early` | 004 (altitud) |
| `_bank_room_speed_mult` | 002 (agua frena al Banco) |
| `_on_emp_level` | 006 (visor del Broadcaster), 007 (cámaras del Wiretap) |
| `_on_chase_route_used` | 006 (rutas de loop → Broadcaster) — gancho nuevo en esta etapa |
| `_handle_level_input` | 008 (disparo de la GHOST con V), 009 (disparo con V, inerte), 011 (disparo de la PEACEMAKER con V); lo llama el `_input` común de la base |
| `_on_hunter_flush` | 004, 005, 006, 007, 008, 009, 010, 011 |

Al cerrar los 18 se revisará si sobra o se puede fusionar
algún gancho, como ordenó Sr. Stone.

## 5. Lote 007–012 (EN CURSO: 007, 008, 009, 010 y 011 migrados el 2026-12-18)

| Bloque | Líneas antes → después | Commit |
|---|---|---|
| 007 THE WIRETAP | 1.270 → 267 | `28ca7e7` |
| 008 THE UPLINK | 1.336 → 340 | `6c16f19` |
| 009 MONETARY CONTROL | 1.413 → 445 | `676b718` |
| 010 THE SETTLEMENT VAULT | 1.240 → 273 | `96b0a58` |
| 011 THE TRADING FLOOR | 1.290 → 342 | `3740d5b` |
| 012 | — | pendiente |

Revertidos en este lote (hasta ahora): ninguno. Suite tras cada
migración: 135 aserciones + huella 18/18 + prioridad 12/12, VERDE.

Posiciones de interacción propia (Condición 3):

| Bloque | Interacción propia | Posición |
|---|---|---|
| 007 | estaciones de señal falsa (Wiretap) | mid (tras estaciones, antes de puertas) |
| 008 | recoger la GHOST (comprobación en línea sobre `_ghost_pickup`, sin función `_nearest_*`, como el original) | mid (tras estaciones, antes de puertas) |
| 009 | recoger la GHOST (en línea, inerte en este bloque) y luego controles de la cámara (`_nearest_oil_control`: picos de consumo falsos y consola de liquidación/sellado) | mid (tras estaciones, antes de puertas; mismo orden interno que el original) |
| 010 | controles de bóveda (`_nearest_vault_control`: señuelos que sacan al Guardian de su puesto 20 s) | mid (tras estaciones, antes de puertas) |
| 011 | recoger la PEACEMAKER (en línea sobre `_pm_pickup`, sin función `_nearest_*`, como el original) | entre pickups y estaciones (gancho `_try_level_interact_after_pickups`) |
| 011 | consolas de distracción (`_nearest_trading_control`: campanas falsas) | mid (tras estaciones, antes de puertas) |

Ganchos nuevos en este lote:

| Gancho | Lo llama (código común de BaseLevel) | Niveles |
|---|---|---|
| `_extra_objective_lines_early` (commit `067ad1a`) | `_update_objective()` de la base, entre FRANKENSTEIN y el sufijo de código | 008 (segmento GHOST; SUBIDA sigue en `_extra_objective_lines`, tras el sufijo, como el original) |
| `_can_open_final` y `_on_exit_blocked_level` (commit `6cc1762`) | `_open_final()` y `_open_exit()` de la base | 009 (el original abre el panel del código con el Rey libre y sella solo la salida, dejando `_code_solved = true`; la base bloqueaba el panel vía `_can_exit` y habría roto ese comportamiento). Por defecto `_can_open_final` devuelve `_can_exit` y el bloqueo no hace nada: sin cambio para 001–008 (suite verde tras ese commit solo) |
| `_try_level_interact_after_pickups` y `_effective_player_noise` (commit `6b195b5`) | `_try_interact()` de la base, entre `_nearest_pickup` y `_nearest_station`; y el bloque de emisión de pasos de `_physics_process()` de la base | 011 (el original recogía la PEACEMAKER entre los pickups y las estaciones, y su caos sonoro tapaba los pasos en el sector que suena). Por defecto el gancho de interacción devuelve false y el de ruido devuelve el ruido sin cambio: sin efecto en 001–010 (suite verde tras ese commit solo, antes de migrar el 011) |

Notas para la revisión de ganchos de un solo nivel (orden del
2026-12-18 15:17 AST, se completa al cerrar los 18):
- `_on_auditor_report` de la base NO lo llama ningún código común
  ni lo usa el 008: el reporte del Auditor quedó como método
  propio del nivel (`_on_auditor_reported`, conectado por el
  propio nivel a la señal `report_player`). Candidato a salir de
  la base en la revisión final.
- `_handle_level_input` lo llama el `_input` común de la base
  (tras las acciones comunes); lo usan el 008 y el 009
  (disparo de la GHOST con V) — justificado como gancho.
- En el 009, igual que en el 008, el reporte del Auditor quedó
  como método propio del nivel (`_on_auditor_reported`, conectado
  por el propio nivel a la señal `report_player`).
- `_on_chase_route_used` lo llaman las ramas de puerta y ventana
  de la cadena común `_try_interact`; lo usa solo el 006 —
  justificado como gancho.

(Por completar al cerrar el 012: tabla completa de líneas,
revertidos con motivo, posiciones de interacción y ganchos.)
