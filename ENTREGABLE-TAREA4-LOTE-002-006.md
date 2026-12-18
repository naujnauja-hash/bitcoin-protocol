# ENTREGABLE — TAREA 4 FASE B: lote 002–006

**Fecha:** 2026-12-18 · **Rama:** `fase1-5/base-level` · **Estado: ⛔ DETENIDO al cerrar el lote — espera el OK de Sr. Stone antes de los lotes 007–012 / 013–018 (Condición 4), y una decisión suya sobre el Bloqueo de Orden descrito en §3.**

Autorización de este lote: OK de Sr. Stone al patrón del 001, 2026-12-18 14:21 AST («El patrón está bien, sigue con el lote 002–006»), registrado en `APROBACION-TAREA4-FASE-B-2026-12-18.md`.

## 1. Resultado del lote

| Bloque | Resultado | Líneas antes → después |
|---|---|---|
| 002 THE FLOODGATES | ⚠️ **REVERTIDO** (ver §3) | 1.196 → (migración probada: ~190) → revertido a 1.196 |
| 003 THE PAPER ARCHIVES | ⛔ **NO MIGRADO — mismo bloqueo que el 002** (ver §3) | 1.273 → 1.273 |
| 004 THE ASCENT | ✅ Migrado (commit `8ee101d`) | 1.146 → **113** |
| 005 THE NETWORK | ✅ Migrado (commit `ffba630`) | 1.134 → **124** |
| 006 THE PACKET HALL | ⛔ **NO MIGRADO — mismo bloqueo que el 002** (ver §3) | 1.324 → 1.324 |

**Suite y huella tras cada nivel migrado y al cierre del lote:** `./tools/run_tests.sh` → exit 0, **135 aserciones, 18/18 OK, huella dorada 18/18 idénticas, SUITE: VERDE**. Línea base de la sesión (antes de tocar código): idéntica, 135 + 18/18.

## 2. Qué se hizo en los migrados

- **004:** AscentSystem y el Hunter quedan en el nivel con los ganchos `_register_level_systems()`, `_tick_level_systems()` (llama a su `_apply_ascent()`), `_on_node_completed_level()` (despierta al Hunter al 2.º nodo), `_extra_objective_lines()` («ASCENT: …») y `_extra_status_early()` («PLANTA BAJA»/«PASARELA SUPERIOR», que en el original va antes de la resistencia).
- **005:** NetworkSystem queda en el nivel con `_can_hack()` (veto por enlace, con su mensaje exacto), `_on_hack_denied()` (ruido `network_denied`), `_on_node_completed_level()` (malla, desbloqueo del UPLINK y alerta de Hunters) y `_extra_objective_lines()` (resumen de la red). Los 2 Hunters se conectan y activan en `_register_level_systems()`.
- **Ampliaciones de la base que este lote necesitó** (genéricas; el 001 no cambia de comportamiento):
  - `_open_final()` ahora crea el código final con `create_with_fragments(semilla, fragmentos del bloque)` — antes usaba los fragmentos fijos del 001; habría roto todos los bloques con fragmentos propios.
  - El objetivo incluye el segmento «- BLOQUE 0XX» para los bloques 002+ (el 001 original no lo llevaba), derivado de `_get_campaign_block()`.
  - Rama **nonce** portada a la base y a PuzzlePanel (línea «NONCE ACTUAL» y botones de incremento, y la rama de acierto con ruido de hackeo): la tenían los niveles con puzzle nonce (004) y la base no.
  - Ganchos nuevos, vacíos por defecto: `_show_welcome()` (mensaje de apertura propio de cada bloque), `_extra_status_early()`, `_on_hack_denied(nodo)`, `_bank_room_speed_mult()`, `_extra_prompts_early()`, `_node_denied_prompt(nodo)` y `_try_level_interact_mid()` (§3).
  - `_on_hunter_flush()` pasa a firma **sin argumentos**: la señal `flush_player` del Hunter no lleva ninguno; la firma anterior con dron no coincidía con ningún nivel real.

## 3. ⚠️ BLOQUEO DE ORDEN — 002 revertido; 003 y 006 no migrados (decisión de Sr. Stone)

**Hecho verificado con el 002 (evidencia, no teoría):** la migración del 002 se completó con su interacción propia en la posición exacta original — los controles de agua van **en mitad de la cadena** de `_try_interact` (tras las estaciones del Arsenal, antes de las puertas de persecución), servidos por el gancho intermedio `_try_level_interact_mid()` de la base. Su comportamiento pasó: `test_scene_02` **6/6 PASS, sin errores de script**. Pero la **huella dorada difirió en una sola línea**:

```
guardada: orden_try_interact: is_hiding>_nearest_pickup>_nearest_station>_nearest_flood_control>_nearest_chase_door>…
actual:   orden_try_interact: is_hiding>_nearest_pickup>_nearest_station>_nearest_chase_door>…
```

**Causa:** el extractor de orden de `tools/test_golden.gd` lee `_try_interact` desde `base_level.gd` en los niveles migrados, y la base no puede contener el nombre propio del nivel (`_nearest_flood_control`): ese nombre vive en el gancho del nivel, invisible para el extractor. Los ganchos first/last sí están cubiertos por la normalización aprobada (se retiran en sus posiciones exactas); un gancho intermedio no lo está.

**Por qué no se «arregló»:** la regla del Prompt 0 y de la Condición 2 es no tocar la prueba para que pase. Ampliar la normalización de la huella es una decisión de diseño de la red de seguridad y corresponde a Sr. Stone. Por esa regla, la migración del 002 se **revirtió** (commit `2432306` lo documenta; la suite volvió a verde: 135 + 18/18) y los ganchos genéricos quedaron en la base, sin usar por ahora.

**003 y 006 están en el mismo caso, comprobable en sus huellas guardadas:**
- 003: `…>_nearest_station>_nearest_archive_control>_nearest_barricade>_nearest_chase_door>…`
- 006: `…>_nearest_station>_nearest_packet_control>_nearest_chase_door>…`

Migrarlos habría producido la misma diferencia de una línea, así que no se migraron: quedan anotados como bloqueados por este motivo (regla de la Fase B: revertir/anotar y no forzar).

### Decisión que se pide a Sr. Stone (una de dos)

- **(A) Recomendada:** autorizar ampliar la normalización de `tools/test_golden.gd` con una tercera diferencia permitida y documentada: retirar el marcador `_try_level_interact_mid` **solo** en su posición exacta (tras `_nearest_station`, antes de `_nearest_chase_door`), igual que ya se hace con first/last. La prioridad real de la interacción no cambia (el gancho mid ocupa exactamente la posición original en la cadena) y cualquier otro cambio de orden sigue haciendo fallar la huella. Con su OK, el 002, el 003 y el 006 se migran en el siguiente lote con el gancho mid.
- **(B)** No tocar la huella: entonces los controles propios de mitad de cadena tendrían que moverse al gancho *first* (antes de recoger objetos y estaciones), cambiando la prioridad real de la tecla E cuando dos cosas están en radio a la vez. No se recomienda.

## 4. Posiciones de interacción propia documentadas (Condición 3)

| Bloque | Interacción propia | Posición en la cadena original |
|---|---|---|
| 002 | controles de compuerta/drenaje | tras estaciones, antes de puertas (mid) |
| 003 | controles de archivo y barricadas | tras estaciones, antes de puertas (mid) |
| 004 | ninguna en la cadena (solo veto/efectos por ganchos) | — |
| 005 | ninguna en la cadena; veto de hackeo en el bucle de nodos | bucle de nodos (gancho `_can_hack`) |
| 006 | controles de paquetes | tras estaciones, antes de puertas (mid) |

## 5. Pendiente

- Sin merge a main (la Tarea 4 se cierra al migrar los 18) y sin sincronización a GitHub (HEAD no es main).
- Con el OK al lote y la decisión del §3: sigue el lote 007–012 (y, si la decisión es la (A), se reintentan 002/003/006 con el gancho mid).

**⛔ Aquí se detiene el lote 002–006, como manda la Condición 4.**
