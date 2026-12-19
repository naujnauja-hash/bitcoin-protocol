# ENTREGABLE — CIERRE DE LA TAREA 4 (BaseLevel)

**Fecha:** 2026-12-18 23:00 AST · **Rama:** `fase1-5/base-level` → merge a `main`
**Orden:** Condición 6 de `APROBACION-TAREA4-FASE-B-2026-12-18.md` y punto 4 de
`APROBACION-LOTE-007-012-Y-ORDEN-LOTE-FINAL-2026-12-18.md`.
**Sin tag** (v0.31 es al cerrar la Tarea 7).

## 1. Pasos del cierre, en el orden mandado

1. ✅ **`_on_auditor_report` fuera de la base** (commit `d639727`): no tenía
   llamador en la base ni uso en ningún nivel — los bloques con Auditores
   (008/009/012/018) usan su propio método de nivel `_on_auditor_reported`.
   Quedan solo menciones históricas en comentarios de 009/012/018 que
   explican ese renombre; ninguna definición.
2. ✅ **Suite completa tras el cambio:** 135 aserciones + huella dorada
   **18/18 idéntica** + prioridad **125/125** — VERDE, exit 0
   (`./tools/run_tests.sh`). Línea base de la sesión, antes de tocar nada:
   idéntica (135 + 18/18 + 125/125).
3. ✅ **Búsqueda de las 28 funciones de la categoría (a)** en los 18
   `level_XX.gd` (definiciones `^func <nombre>`): **27 de 28 ya no existen
   en ningún nivel.** Detalle honesto:
   - En el primer paseo de la búsqueda quedaban 3: `_node_by_id` (011/013/
     014/016), `_sector_at` (011/013/016) y `_try_ghost_fire` (008/009).
   - `_node_by_id` y `_sector_at` eran idénticas entre sí y puras sobre
     `_nodes` (estado de la base): **subieron a BaseLevel** en el mismo
     commit del cierre y se borraron de los 4 niveles. Suite verde tras
     la subida.
   - **Excepción que queda: `_try_ghost_fire` en 008 y 009.** No puede
     subir tal cual: lee `_ghost`/`_has_ghost`, variables que viven en
     cada nivel (la base no puede referenciarlas — es la Condición 1).
     Subirla exige subir antes el estado de la GHOST a la base, un cambio
     mayor que el cierre no autorizaba. Queda anotada en la Deuda 4.5
     (§5) para su decisión; no se forzó.
4. ✅ Tabla final de líneas (§2) y lista final de ganchos (§3).
5. ✅ Merge a `main` solo con todo en verde (ver §4). Sin tag.

## 2. Líneas antes / después (método único: conteo de líneas del tag `v0.30` contra el archivo actual)

| Bloque | Antes (v0.30) | Después | Δ |
|---|---:|---:|---:|
| 001 | 1.069 | 49 | −1.020 |
| 002 | 1.192 | 195 | −997 |
| 003 | 1.269 | 263 | −1.006 |
| 004 | 1.142 | 113 | −1.029 |
| 005 | 1.130 | 124 | −1.006 |
| 006 | 1.320 | 320 | −1.000 |
| 007 | 1.266 | 267 | −999 |
| 008 | 1.332 | 340 | −992 |
| 009 | 1.409 | 445 | −964 |
| 010 | 1.236 | 273 | −963 |
| 011 | 1.286 | 326 | −960 |
| 012 | 1.396 | 490 | −906 |
| 013 | 1.318 | 374 | −944 |
| 014 | 1.259 | 346 | −913 |
| 015 | 1.383 | 489 | −894 |
| 016 | 1.311 | 381 | −930 |
| 017 | 1.301 | 349 | −952 |
| 018 | 1.521 | 658 | −863 |
| **Total niveles** | **23.140** | **5.802** | **−17.338 (−74,9 %)** |

Código común nuevo: `base_level.gd` **1.361** + `level_hud.gd` **69** +
`puzzle_panel.gd` **168** = **1.598 líneas**. Niveles + común: 7.400
(antes 23.140 solo en niveles).
Total del proyecto (todos los `.gd` del repo, mismo método en ambos
extremos): v0.30 = 82.816 líneas → tras el merge = **68.766 líneas
(−14.050)**, incluyendo las herramientas de prueba nuevas de las
Tareas 2–4 (huella dorada y prioridad, ~1.400 líneas).

Revertidos en toda la Tarea 4: ninguno de forma definitiva (el 002 se
revirtió en su lote y se migró después con la etapa A+ aprobada).

## 3. Lista final de ganchos (41 métodos virtuales sobrescritos por al menos un nivel, más `_extra_prompts` anotado al final de la tabla)

Llamador = función común de BaseLevel que lo invoca. Datos del bloque
(Condición 1, opción (a) — métodos virtuales):

| Gancho | Llamador en la base | Niveles |
|---|---|---|
| `_get_fragments` | `_ready`, `_ordered_fragments`, `_total_fragments`, `_on_node_completed`, `_update_objective` | 001–018 |
| `_get_puzzles` | `_open_puzzle` | 001–018 |
| `_get_puzzle_seeds` | `_open_puzzle` | 001–018 |
| `_get_puzzles_stage2` | `_open_puzzle` | 014 |
| `_get_puzzle_seeds_stage2` | `_open_puzzle` | 014 |
| `_get_final_code_seed` | `_open_final` | 001–018 |
| `_get_campaign_block` | `_ready`, `_try_flipper`, `_on_exit_body_entered`, `_update_objective` | 001–018 |
| `_get_node_titles` | `_node_title` | 001–018 |
| `_register_level_systems` | `_ready` | 002–018 |
| `_tick_level_systems` | `_physics_process` | 002–018 (salvo 005) |
| `_try_level_interact_after_pickups` | `_try_interact` | 011–018 |
| `_try_level_interact_mid` | `_try_interact` | 002, 003, 006–018 (salvo 004, 005, 014) |
| `_effective_player_noise` | `_physics_process` | 011, 016 |
| `_show_welcome` | `_ready` | 002–018 |
| `_on_hack_denied` | `_try_interact` | 005, 008, 009, 010, 013, 016, 018 |
| `_puzzle_stage` | `_open_puzzle` | 014 |
| `_on_hack_started_level` | `_try_interact` | 014 |
| `_on_puzzle_stage_solved` | `_on_puzzle_option` | 014 |
| `_extra_status_early` | `_update_status` | 004 |
| `_bank_room_speed_mult` | `_apply_chase_rooms` | 002 |
| `_extra_room_concealment` | `_apply_chase_rooms` | 013 |
| `_extra_prompts_early` | `_update_prompt` | 002, 003, 006–018 |
| `_node_denied_prompt` | `_update_prompt` | 002, 013, 014, 016 |
| `_can_hack` | `_try_interact` | 002, 005, 008, 009, 010, 013, 016, 018 |
| `_can_exit` | `_on_exit_body_entered`, `_open_exit` | 003, 006, 009, 012, 015 |
| `_can_open_final` | `_open_final` | 009, 012, 015, 018 |
| `_on_exit_blocked_level` | `_open_exit` (vía `_can_exit`) | 009, 012, 015 |
| `_on_node_completed_level` | `_on_node_completed` | 003–018 |
| `_on_node_exploded_level` | `_on_node_exploded` | 012, 015, 016 |
| `_on_exit_opened_level` | `_open_exit` | 018 |
| `_objective_suffix` | `_update_objective` | 018 |
| `_extra_objective_lines` | `_update_objective` | 002–018 |
| `_extra_objective_lines_early` | `_update_objective` | 008–018 |
| `_extra_prompts` | (definido en la base; sin sobrescritura actual — ver Deuda 4.5) | — |
| `_extra_status` | `_update_status` | 008–018 |
| `_handle_level_input` | `_input` | 008, 009, 011–018 |
| `_on_emp_level` | `_try_emp` | 006, 007, 015 |
| `_on_noise_emitted` | `_emit_noise` | 018 |
| `_on_hunter_flush` | conexión de señal del dron Hunter en la base | 004–018 |
| `_on_chase_route_used` | `_try_interact` | 006, 015 |
| `_on_exit_hiding_level` | `_exit_hiding` | 015 |
| `_on_frankenstein_discharged_level` | `_on_frankenstein_discharged` | 012 |

**Regla de Sr. Stone (gancho de un solo nivel):** los 13 ganchos usados
por un solo nivel (`_get_puzzles_stage2`, `_get_puzzle_seeds_stage2`,
`_puzzle_stage`, `_on_hack_started_level`, `_on_puzzle_stage_solved`,
`_extra_status_early`, `_bank_room_speed_mult`, `_extra_room_concealment`,
`_on_exit_opened_level`, `_objective_suffix`, `_on_noise_emitted`,
`_on_exit_hiding_level` y `_on_frankenstein_discharged_level`) están
**todos llamados por código común de la base** (columna
«Llamador»), ninguno solo por su propio nivel: se quedan como ganchos.
En la base existen además, sin sobrescritura en ningún nivel,
`_try_level_interact_first` y `_try_level_interact_last` (la cadena real
usa `after_pickups`/`mid`): candidatos a retirar en la Tarea 4.5.

## 4. Merge

Merge de `fase1-5/base-level` a `main` ejecutado solo tras la suite
verde del cierre (merge `c9dbc3f`); suite repetida sobre `main` tras
el merge: **135 + huella 18/18 + prioridad 125/125, VERDE, exit 0**.
**Sin tag v0.31** (es de la Tarea 7).
⚠️ **Respaldo a GitHub NO logrado en esta sesión:** `git_mirror.py`
(HEAD = main) falló dos veces con HTTP 422 de la API de GitHub
(primer intento: «tree.sha … is not a valid blob» al crear el árbol;
segundo: «Tree SHA does not exist» al crear el commit). El `main`
local está completo y en verde; la sincronización remota queda
pendiente de reintento en la próxima sesión. No se afirma lo contrario.

## 5. Deuda para la Tarea 4.5 (solo anotada, NO ejecutada — orden de Sr. Stone)

- Fusionar los pares de ganchos `_early`/normal (`_extra_status_early`,
  `_extra_objective_lines_early`, `_extra_prompts_early`) y retirar
  `_try_level_interact_first`/`_try_level_interact_last` si se confirma
  que sobran, y `_extra_prompts` si sigue sin uso.
- Quitar los «segmentos vacíos que preservan el separador literal» del
  HUD (rarezas del original copiadas por la huella en 010–018), arreglar
  esos textos a propósito y **regenerar las huellas con aprobación de
  Sr. Stone**.
- `_try_ghost_fire` (008/009): decidir si el estado de la GHOST
  (`_ghost`, `_has_ghost`, `_ghost_pickup`) sube a la base para poder
  subir también el disparo, o si se queda como método de nivel.
- Limpieza de textos del HUD en general.

## 6. Verificación

Comando exacto: `cd ~/workspace/bitcoin-protocol && ./tools/run_tests.sh`
→ 135 aserciones, huella 18/18, prioridad 125/125, «SUITE: VERDE», exit 0
(antes y después del cambio de cierre, y sobre `main` tras el merge).

**⛔ DETENCIÓN:** cierre de la Tarea 4 entregado. La Tarea 5
(colisiones/navegación) NO se empieza en esta sesión: una tarea por
sesión. Espera el OK de Sr. Stone a este reporte.

---

## ADDENDA — OK DE SR. STONE (2026-12-19 10:58 AST)

Sr. Stone dio su OK expreso a este cierre en el chat principal («Doy mi OK a la Tarea 4 y prepara la Fase 2 en paralelo desde ya»). **La Tarea 5 queda autorizada a arrancar** en la próxima sesión de construcción, en su rama `fase1-5/fisica-navegacion`. Registro: `OK-CIERRE-TAREA4-2026-12-19.md`. La preparación de la Fase 2 corre en paralelo como documento (`PROMPTS-FASE-2-PREPARADOS-2026-12-19.md`); su producción sigue esperando el tag v0.31 al cierre de la Tarea 7.
