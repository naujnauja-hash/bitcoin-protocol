# ENTREGABLE — TAREA 4 FASE B: migración SOLO del Bloque 001

**Fecha:** 2026-12-18 · **Rama:** `fase1-5/base-level` · **Estado: ⛔ DETENIDO tras el 001 — espera el OK de Sr. Stone al patrón antes de los lotes 002–006 / 007–012 / 013–018 (Condición 4).**

Commits de esta fase: `655abbb` (paso 0, huella dorada) y `0037729` (migración del 001). Sin merge a main: la Tarea 4 no se cierra hasta migrar los 18.

## 1. Decisión de la Condición 1 (datos del nivel)

**Opción (a), la recomendada: métodos virtuales.** BaseLevel nunca referencia constantes de la hija. Cada nivel declara sus constantes y las devuelve con:

```gdscript
_get_fragments() -> Dictionary      # FRAGMENTS
_get_puzzles() -> Dictionary        # PUZZLES
_get_puzzle_seeds() -> Dictionary   # PUZZLE_SEEDS
_get_final_code_seed() -> int       # FINAL_CODE_SEED
_get_campaign_block() -> int        # CAMPAIGN_BLOCK
_get_node_titles() -> Dictionary    # NODE_TITLES (antes _node_title con match)
```

Las constantes idénticas en todos subieron a la base como suyas: `INTERACT_RANGE = 3.0`, `EXIT_RANGE = 4.0`, `CAMPAIGN_SAVE_PATH`. Toda variable de estado que subió a BaseLevel se borró del nivel (el nuevo `level_01.gd` no declara ninguna).

## 2. Diff del 001 (antes / después en líneas)

| Archivo | Antes | Después |
|---|---|---|
| `scripts/levels/level_01.gd` | 1.073 | **49** (solo datos + 6 métodos virtuales) |
| `scripts/levels/base_level.gd` | — | 1.103 (nuevo: todo el bucle común + 16 ganchos virtuales) |
| `scripts/ui/level_hud.gd` | — | 69 (nuevo) |
| `scripts/ui/puzzle_panel.gd` | — | 148 (nuevo) |

El diff completo del 001: `git show 0037729 -- scripts/levels/level_01.gd` (o `git diff 655abbb 0037729` para toda la migración).

## 3. Qué contiene cada archivo nuevo

- **`scripts/levels/base_level.gd`** (`class_name BaseLevel extends Node3D`): el bucle completo que el 001 tenía — `_ready` (jugador, Banco, Director con orden de nodos derivada de los fragmentos, Sound Manager, campaña, Flipper), `_input`, `_physics_process`, `_process`, `_try_interact` con los ganchos `_try_level_interact_first()` / `_try_level_interact_last()` de la Condición 3 en los extremos de la cadena común, interacciones (pickups, estaciones, puertas, ventanas, escondites, nodos con veto `_can_hack()`), EMP (con gancho `_on_emp_level()`), Flipper, FRANKENSTEIN, `_apply_director`, `_apply_chase_rooms`, nodos completados/explotados (con ganchos), salida (con `_can_exit()` y `_on_exit_opened_level()`), captura y cierre de campaña. Al final, los 16 ganchos virtuales documentados, vacíos o neutros por defecto.
- **`scripts/ui/level_hud.gd`** (`class_name LevelHud`): dueño de las 6 etiquetas del HUD de la escena; `show_message`, `set_objective/prompt/status/hack`, `show_big`, y `version_string()` — la versión sale de `application/config/version` (nuevo en `project.godot`: `"0.31"`); el literal «v0.12» del 001 desapareció.
- **`scripts/ui/puzzle_panel.gd`** (`class_name PuzzlePanel`): construye y refresca los paneles PuzzlePanel y FinalCodePanel con el código que el 001 duplicaba; los botones emiten `puzzle_option_chosen` / `final_option_chosen` y el nivel resuelve. El número de botones del panel final sale de los fragmentos del bloque. BaseLevel conserva las referencias `_puzzle_panel` / `_final_panel` que las pruebas existentes leen del nivel.

**No se tocó** ningún `*_system.gd`, ningún builder ni ninguna escena `.tscn` (Condición 5): la herencia nueva no lo exigió.

## 4. Paso 0 (huella dorada) — resumen

`tools/test_golden.gd` + su escena llevan cada nivel por E1→E5 por la ruta de las pruebas existentes, con el mundo congelado (process/physics desactivados) para textos deterministas, y guardan en `tools/golden/level_XX.txt` los textos exactos de objetivo/prompt/estado, fragmentos, salida y el orden de `_try_interact` extraído del código. Integrada a `tools/run_tests.sh`. Verificado: determinismo entre corridas (diff vacío), sabotaje de una huella → FAIL con la línea distinta, y restauración → PASS.

Segunda diferencia permitida (además de la versión): en la línea de orden de un nivel migrado, los dos marcadores de gancho de la Condición 3 en sus posiciones exactas (tras `is_hiding` y al final); la comparación los retira solo ahí — cualquier otro cambio de orden sigue fallando. Está documentado en la cabecera de `tools/test_golden.gd`.

## 5. Evidencia (suite antes / después)

- Antes de migrar (línea base de la sesión): `./tools/run_tests.sh` → exit 0, **135 aserciones, 18/18 OK**; huella en modo check **18/18 PASS**.
- Tras migrar el 001: `./tools/run_tests.sh` → exit 0, **135 aserciones, 18/18 OK** (la escena del 001: 23/23) y **huella 18/18 idénticas** — los textos del HUD del 001 salen iguales salvo la versión normalizada (v0.12 → v0.31).
- Importación headless sin errores.

## 6. Pendientes declarados para los lotes (no ocultos)

- Las funciones de categoría (a) que el 001 no tiene — `_try_ghost_fire`, `_collect_ghost`, `_collect_peacemaker`, `_try_peacemaker_fire`, `_nearest_free_auditor`, `_on_auditor_report` (de los bloques 008/011+) — aún no están portadas a BaseLevel: se portan con el primer lote que las usa, validadas por la huella de ese bloque, en vez de portarlas ahora sin ningún nivel que las ejercite.
- Los sistemas propios de cada bloque quedarán en sus ganchos (`_can_hack`, `_can_exit`, `_on_node_completed_level`, etc.) lote a lote, documentando en la tabla de migración la posición original de cada interacción propia (Condición 3) — la huella ya guarda ese orden por nivel.

**⛔ Aquí se detiene la Fase B. Con el OK de Sr. Stone al patrón, sigue el lote 002–006, un nivel por commit, con entrega al cerrar el lote.**
