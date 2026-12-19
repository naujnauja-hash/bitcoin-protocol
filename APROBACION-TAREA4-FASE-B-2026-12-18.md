# APROBACIÓN — TAREA 4 FASE B (BaseLevel)

**Aprobado por: Sr. Stone · 2026-12-18**

Apruebo la propuesta PROPUESTA-BASELEVEL.md con las siguientes CONDICIONES OBLIGATORIAS. Regístralas en el proyecto antes de empezar.

## CONDICIÓN 1 — Datos del nivel compatibles con GDScript

BaseLevel NO puede referirse a constantes que solo existen en la clase hija (FRAGMENTS, PUZZLES, PUZZLE_SEEDS, FINAL_CODE_SEED, CAMPAIGN_BLOCK, NODE_TITLES), porque no compila. Elige UNA de estas formas y aplícala igual en los 18:
 (a) métodos virtuales en BaseLevel: _get_fragments(), _get_puzzles(), _get_puzzle_seeds(), _get_final_code_seed(), _get_campaign_block(), _get_node_titles(), que cada nivel sobrescribe devolviendo sus constantes; o
 (b) variables declaradas en BaseLevel que cada nivel asigna en _init().
Recomiendo (a). Las constantes iguales en todos (INTERACT_RANGE=3.0, EXIT_RANGE=4.0, CAMPAIGN_SAVE_PATH) suben a BaseLevel como constantes propias de la base.
Toda variable de estado que suba a BaseLevel (_player, _bank, _emp, _flipper, _frank, _pickups, _stations, _nodes, fragments_collected, _exit_open, temporizadores, referencias de HUD) debe BORRARSE del nivel migrado; Godot 4 no permite redeclararla.

## CONDICIÓN 2 — Huella dorada ANTES de migrar (paso 0, en su propio commit)

Crea tools/test_golden.gd y su escena: para CADA uno de los 18 niveles, sin migrar todavía, lleva el nivel por estos estados usando la ruta de prueba existente:
 E1 recién cargado · E2 primer nodo completado · E3 todos los fragmentos · E4 salida abierta (y en bloques con jefe: E5 jefe derrotado)
En cada estado guarda en tools/golden/level_XX.txt:
 - el texto exacto de objetivo, prompt y estado del HUD
 - fragments_collected y _exit_open
 - el orden en que _try_interact evalúa sus candidatos (añade temporalmente un registro de trazas solo en modo prueba)
Después agrégalo a tools/run_tests.sh: tras migrar un nivel, su huella debe salir IDÉNTICA (excepto la cadena de versión del HUD, que cambia a propósito de "v0.12" a la versión del proyecto; documenta esa única diferencia).
Si una huella cambia, ese nivel se revierte según la regla ya acordada.

## CONDICIÓN 3 — Orden de la cadena de interacción

Para cada nivel, documenta en la tabla de migración en qué posición de la cadena estaba su interacción propia. Si no está siempre en la misma posición, BaseLevel debe tener dos ganchos: _try_level_interact_first() -> bool (antes de la cadena común) y _try_level_interact_last() -> bool (después), y cada nivel usa el que preserve su orden original. La huella de la Condición 2 lo comprueba.

## CONDICIÓN 4 — Puntos de detención

 - Paso 0 (huella dorada) → commit → sigue.
 - Migra SOLO level_01 → suite + huella → commit → DETENTE y entrégame: diff de level_01 (antes/después en líneas), base_level.gd completo, level_hud.gd y puzzle_panel.gd, y la decisión que tomaste en la Condición 1. Espera mi OK.
 - Con mi OK, migra en lotes: 002–006, 007–012, 013–018. Un nivel por commit dentro de cada lote. Al terminar cada lote, DETENTE y entrega: niveles migrados, niveles revertidos (con motivo), líneas antes/después y resultado de suite y huella.

## CONDICIÓN 5 — Lo que no se toca

Los *_system.gd, los builders tools/build_level_*.gd y las escenas .tscn no cambian. Si el cambio de herencia obliga a tocar un builder o una escena, DETENTE y pregúntame antes.

## CONDICIÓN 6 — Cierre

Al terminar los 18: suite completa + 18 huellas idénticas, una búsqueda que demuestre que las 28 funciones de la categoría (a) ya no existen en ningún level_XX.gd, el total de líneas antes/después y el merge a main solo si todo está en verde. No crees el tag v0.31 todavía; eso será al cerrar la Tarea 7.

**Empieza por el paso 0 (huella dorada).**

---

## Notas de Sr. Stone al aprobar (2026-12-18, texto de su mensaje)

1. GDScript no deja que la clase base lea constantes de la clase hija; y Godot 4 da error si un hijo redeclara una variable que ya existe en el padre. Hay que decidir cómo pasan los datos (métodos virtuales o variables asignadas en _init()) y borrar del nivel las variables que suban a la base.
2. 135 aserciones son pocas para mover unas 10.000 líneas, porque las pruebas llaman métodos directamente y no pasan por _try_interact ni _input, las funciones más riesgosas. La huella dorada es la red de seguridad.
3. El orden de _try_interact importa: si la interacción propia iba antes que otra en la cadena y el gancho la mueve después, la tecla hace otra cosa y las pruebas no lo detectan. Documentar la posición por nivel; dos ganchos si hace falta.
4. Pausa después del 001: el 001 marca el patrón para los otros 17; si el patrón tiene un defecto, se replica 17 veces. Migrar el 001, detenerse, revisar, y luego seguir en lotes.

Cuando la sesión se detenga después del 001, Sr. Stone quiere recibir lo entregado (sobre todo base_level.gd y el diff del 001) para juzgar el patrón antes de replicarlo.

---

## OK AL PATRÓN DEL 001 — Sr. Stone, 2026-12-18 14:21 AST

Sr. Stone revisó el paquete de la detención tras el 001 (ENTREGABLE-TAREA4-001.md: diff 1.073 → 49 líneas, base_level.gd, level_hud.gd, puzzle_panel.gd, decisión de la Condición 1 = métodos virtuales) y respondió en el chat principal: **«El patrón está bien, sigue con el lote 002–006»**.

Autorizado: migrar el lote **002–006**, un nivel por commit, suite + huella tras cada nivel, revirtiendo cualquier nivel cuya huella cambie. Al cerrar el lote, DETENERSE y entregar: niveles migrados, niveles revertidos (con motivo), líneas antes/después y resultado de suite y huella. Los lotes 007–012 y 013–018 esperan la entrega y el OK de este lote.

---

## DECISIÓN DEL LOTE 002–006 Y DEL BLOQUEO DE ORDEN — Sr. Stone, 2026-12-18 14:51 AST

El lote cerró con 004 y 005 migrados y el «Bloqueo de Orden» (002 revertido; 003 y 006 sin migrar). Sr. Stone **aprobó lo hecho** y decidió el bloqueo con la **opción (A+)** — expandir los marcadores de gancho en el extractor de la huella en vez de retirarlos, más una prueba de prioridad en ejecución para 002/003/006 y una prueba de sabotaje que demuestre que la huella expandida sí falla. El texto íntegro y el orden de trabajo (a–e) están en **`DECISION-BLOQUEO-DE-ORDEN-2026-12-18.md`**, que manda. Con los tres bloques migrados se sigue al lote 007–012 sin detenerse entre ambos, con entrega combinada al cerrar el 012.
