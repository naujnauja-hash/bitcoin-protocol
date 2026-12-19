# PROPUESTA — TAREA 4 FASE A: BaseLevel común (análisis, SIN cambios de código)

**Fecha:** 2026-12-18 · **Rama:** `fase1-5/base-level` · **Estado: ⛔ DETENIDA — espera la aprobación expresa de Sr. Stone antes de la Fase B.**

Método: comparación automática de los 18 scripts `scripts/levels/level_XX.gd`
(23.212 líneas en total) función por función. Dos huellas por función:
exacta (ignorando comentarios y espacios) y flexible (ignorando además
cadenas y números literales). 114 nombres de función distintos en total:
57 aparecen en ≥2 niveles y 57 en un solo nivel (esos ya son propios de
su bloque y no se tocan).

## 1. Resumen de la medición

| Categoría | Funciones | Qué significa |
|---|---|---|
| (a) Idénticas en todos los niveles donde aparecen | 28 | Copia literal: van a BaseLevel tal cual |
| (b) Iguales salvo parámetros (cadenas/números) | 2 | Van a BaseLevel; lo que varía pasa a constantes/datos del nivel |
| (c) Distintas entre niveles | 27 | Ver §3: casi todas son «esqueleto común + gancho propio», no lógica realmente distinta |

## 2. Tabla función por función (las 57 compartidas)

Leyenda: N = niveles donde aparece · V = variantes exactas · propuesta.

### (a) Idénticas → BaseLevel directo (28)

| Función | N | Líneas | Propuesta |
|---|---|---|---|
| `_apply_director` | 18 | 27 | BaseLevel |
| `_build_puzzle_ui` | 18 | 33 | Componente PuzzlePanel |
| `_close_final` | 18 | 6 | BaseLevel |
| `_close_puzzle` | 18 | 6 | BaseLevel |
| `_collect_pickup` | 18 | 12 | BaseLevel |
| `_enter_hiding` | 18 | 12 | BaseLevel |
| `_exit_position` | 18 | 5 | BaseLevel |
| `_find_node` | 18 | 5 | BaseLevel |
| `_near_exit` | 18 | 7 | BaseLevel |
| `_nearest_chase_door` | 18 | 11 | BaseLevel |
| `_nearest_hiding_spot` | 18 | 11 | BaseLevel |
| `_nearest_pickup` | 18 | 13 | BaseLevel |
| `_nearest_station` | 18 | 11 | BaseLevel |
| `_nearest_vault_window` | 18 | 11 | BaseLevel |
| `_node_by_id` | 6 | 9–12 | BaseLevel |
| `_on_door_forced_open` | 18 | 3 | BaseLevel |
| `_on_frankenstein_charge_started` | 18 | 3 | BaseLevel |
| `_on_player_caught` | 18 | 7 | BaseLevel |
| `_process` | 18 | 6 | BaseLevel |
| `_refresh_final_ui` | 18 | 15 | Componente PuzzlePanel |
| `_sector_at` | 3 | 9 | BaseLevel |
| `_set_screen` | 18 | 9 | Componente LevelHud |
| `_show_message` | 18 | 9 | Componente LevelHud |
| `_try_charge_release` | 18 | 8 | BaseLevel |
| `_try_charge_start` | 18 | 8 | BaseLevel |
| `_try_flipper` | 18 | 18 | BaseLevel |
| `_try_ghost_fire` | 2 | 31 | BaseLevel (solo la usan 008/011+) |
| `_use_station` | 18 | 19 | BaseLevel |

### (b) Iguales salvo parámetros → BaseLevel + datos del nivel (2)

| Función | N | V exactas / flexibles | Qué varía | Propuesta |
|---|---|---|---|---|
| `_build_final_ui` | 18 | 3 / 1 | Número de botones del código final (3, 4 o 5 fragmentos + holgura) | BaseLevel; el conteo sale de `FRAGMENTS.size()` del nivel |
| `_on_final_option` | 18 | 3 / 1 | Mismo motivo | BaseLevel |

### (c) Distintas → análisis individual (27)

| Función | N | V | Diagnóstico | Propuesta |
|---|---|---|---|---|
| `_ready` | 18 | 18 | Esqueleto común (buscar nodos, conectar señales, construir UI) + registro propio de cada sistema de bloque | BaseLevel orquesta; gancho virtual `_register_level_systems()` por nivel |
| `_physics_process` | 18 | 18 (17 flexibles) | Núcleo común (temporizadores, Director, HUD) + tick del sistema propio | BaseLevel; gancho virtual `_tick_level_systems(delta)` |
| `_try_interact` | 18 | 17 | Cadena de interacción común (nodos, escondites, puertas, ventanas, estaciones, pickups) + interacciones propias del bloque intercaladas | BaseLevel con la cadena común; gancho `_try_level_interact() -> bool` que el nivel responde si consume la tecla |
| `_update_objective` | 18 | 18 | Formato común + líneas del sistema propio y textos por bloque | BaseLevel arma la base; gancho `_extra_objective_lines() -> Array[String]` |
| `_update_prompt` | 18 | 16 | Prompts comunes + prompts propios | Igual: base común + gancho `_extra_prompts()` |
| `_update_status` | 18 | 13 | Estado común (Banco, zona, estilo) + estado del sistema propio | Base común + gancho `_extra_status()` |
| `_on_node_completed` | 18 | 17 | Registro común (fragmento, Director, campaña) + efecto del sistema propio (compuertas, red, dossier…) | BaseLevel; gancho `_on_node_completed_level(node_id)` |
| `_on_exit_body_entered` | 18 | 18 (3 flexibles) | Cierre común + condición de jefe sellado en bloques con killer | BaseLevel; gancho virtual `_can_exit() -> bool` (por defecto `true`) |
| `_open_exit` | 18 | 17 (7 flexibles) | Apertura común + avisos/efectos del bloque | BaseLevel; gancho `_on_exit_opened_level()` |
| `_node_title` | 18 | 18 (5 flexibles) | Solo textos: nombre visible de cada nodo por bloque | Dato del nivel: diccionario `NODE_TITLES` |
| `_open_final` | 18 | 18 (4 flexibles) | Casi igual; varía el requisito previo (jefe sellado en 6 bloques) | BaseLevel usando el mismo gancho `_can_exit()` |
| `_input` | 18 | 4 | Entradas comunes + teclas propias (GHOST/PEACEMAKER en su bloque) | BaseLevel; gancho `_handle_level_input(event)` |
| `_try_emp` | 18 | 4 | Núcleo común + efectos extra (aturdir visor del Broadcaster, apagar cámaras del 007…) | BaseLevel; gancho `_on_emp_level(position)` |
| `_emit_noise` | 18 | 2 | Enrutado común al SoundManager + perfiles extra por bloque | BaseLevel |
| `_exit_hiding` | 18 | 2 | Común + registro extra en un grupo de bloques | BaseLevel |
| `_refresh_puzzle_ui` | 18 | 2 | Común + una variante con etapa 2 (014) | PuzzlePanel con parámetro de etapa |
| `_open_puzzle` | 18 | 3 (2 flexibles) | Común + sistemas que vetan el hackeo (agua, congelación, ventana de subida…) | BaseLevel; gancho `_can_hack(node_id) -> String` (motivo de denegación o vacío) |
| `_on_puzzle_option` | 18 | 3 | Común + ramas de sistemas propios | BaseLevel; gancho `_on_puzzle_option_level(...)` opcional |
| `_on_node_exploded` | 18 | 4 | Común + efectos (dossier +20 en 012, entradas del Libro en 015…) | BaseLevel; gancho `_on_node_exploded_level(node_id)` |
| `_apply_chase_rooms` | 18 | 3 | Común + modificadores extra en pocos bloques | BaseLevel |
| `_on_frankenstein_discharged` | 18 | 2 | Común + registro en sistemas propios | BaseLevel; gancho opcional |
| `_on_hunter_flush` | 15 | 11 | Varía mucho: cada bloque reacciona distinto al pulso | **Se queda en el nivel** (método virtual con implementación vacía en BaseLevel) |
| `_collect_peacemaker` | 8 | 3 (2 flexibles) | Recogida común en los bloques que la traen | BaseLevel |
| `_try_peacemaker_fire` | 7 | 3 | Disparo común + efectos (dossier en 012) | BaseLevel; gancho opcional |
| `_collect_ghost` | 3 | 2 | Recogida común | BaseLevel |
| `_nearest_free_auditor` | 4 | 2 | Solo bloques con Auditores | BaseLevel (inofensiva donde no hay auditores) |
| `_on_auditor_report` | 4 | 4 | Reacción por bloque | Virtual en BaseLevel, implementación por nivel |

## 3. Datos que ya son parámetros (no código)

Cada nivel ya declara como constantes lo que lo diferencia, con el mismo
nombre en los 18: `FRAGMENTS`, `PUZZLES`, `PUZZLE_SEEDS`, `FINAL_CODE_SEED`,
`INTERACT_RANGE` (3.0 en todos), `EXIT_RANGE` (4.0 en todos),
`CAMPAIGN_BLOCK` y `CAMPAIGN_SAVE_PATH` (idéntica en todos). En la Fase B
esas constantes se quedan en cada nivel y BaseLevel las lee; el estado
común (`_player`, `_bank`, `_emp`, `_flipper`, `_frank`, `_pickups`,
`_stations`, `_nodes`, `fragments_collected`, `_exit_open`, temporizadores
y referencias de HUD) es idéntico en nombre y tipo en los niveles
revisados (001/005/014) y sube a BaseLevel.

Deriva conocida a corregir en la Fase B (paso 4 de la tarea): el HUD del
001 dice «v0.12» (`level_01.gd:799`, literal). La versión pasará a salir de
`ProjectSettings application/config/version = "0.31"` en un solo lugar
(LevelHud).

## 4. Estructura propuesta

```
scripts/levels/base_level.gd        class_name BaseLevel extends Node3D
  - estado común, _ready/_process/_physics_process/_input orquestadores
  - interacciones comunes (EMP, Flipper, carga, escondites, pickups)
  - aplicación del Director y de ChaseRooms
  - ganchos virtuales (sin lógica por defecto salvo _can_exit()=true):
    _register_level_systems(), _tick_level_systems(delta),
    _try_level_interact(), _can_hack(node_id), _can_exit(),
    _on_node_completed_level(), _on_node_exploded_level(),
    _on_exit_opened_level(), _extra_objective_lines(),
    _extra_prompts(), _extra_status(), _handle_level_input(event),
    _on_emp_level(pos), _on_hunter_flush(drone), _on_auditor_report(...)
scripts/ui/level_hud.gd             componente HUD (objetivo, estado,
                                    prompts, mensajes, versión desde
                                    ProjectSettings)
scripts/ui/puzzle_panel.gd          componente paneles de puzzle y de
                                    código final (build/refresh/open/close)
scripts/levels/level_XX.gd          extends BaseLevel — solo: constantes
  del bloque (FRAGMENTS/PUZZLES/semillas/títulos), geometría ya en la
  escena, su sistema propio (*_system.gd, que NO cambia) y los ganchos.
```

Los sistemas propios (`*_system.gd`, clases puras) y los constructores
`tools/build_level_*.gd` no cambian en esta tarea.

## 5. Orden de migración propuesto (Fase B, tras el OK)

Un nivel por commit, suite completa tras cada uno, en este orden:
001 (referencia, comportamiento idéntico) → 002 → 003 → … → 018.
Si un nivel falla: se revierte ese nivel, se anota y se sigue con el
siguiente; no se fuerza. Estimación de reducción: las 28 funciones (a) +
las 2 (b) + los esqueletos de (c) suman ≈ 9.000–11.000 líneas duplicadas
que saldrían de los niveles (a confirmar con la medición real por commit).

## 6. Riesgos

- Los builders `tools/build_level_*.gd` generan las escenas y referencian
  el script del nivel: hay que verificar en el primer commit (001) que el
  cambio de herencia no exige tocar los builders.
- `_try_interact` y `_physics_process` concentran el riesgo: son los
  ganchos con más ramas propias; por eso van con gancho, no con copia.
- Las pruebas actuales cubren el comportamiento por la UI del nivel; si
  una aserción falla tras migrar un nivel, se revierte ese nivel (regla
  del Prompt 0), no se toca la prueba.

## 7. Verificación de esta Fase A

- Línea base antes del análisis: `./tools/run_tests.sh` → exit 0,
  135 aserciones, 18/18 escenas OK (2026-12-18, esta sesión).
- Esta fase no cambió código del juego: solo este documento y el registro
  del README. La suite tras el cierre se corre igual como control.

---

**⛔ PUERTA DE DETENCIÓN:** aquí termina la Tarea 4 Fase A. La Fase B
(crear `base_level.gd` y migrar niveles) NO se ejecuta sin la aprobación
expresa de Sr. Stone registrada en el proyecto o en el chat.
