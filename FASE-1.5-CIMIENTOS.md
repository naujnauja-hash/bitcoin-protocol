# FASE 1.5 — CIMIENTOS (plan adoptado por orden de Juan, 2026-12-18)

**Recomendación adoptada:** no tocar todavía el arte ni el contenido. Primero una Fase 1.5 de cimientos en este orden: red de seguridad (git), pruebas que fallen solas, y después la arquitectura. Si la Fase 2 visual se monta sobre 18 scripts duplicados, sin git y sin pruebas que avisen, cada mejora habrá que hacerla 18 veces y no habrá forma de volver atrás cuando algo se rompa.

**Orden y por qué:**
1. **Git + punto de restauración v0.30.** Sin esto, cualquier paso siguiente es una apuesta.
2. **Pruebas con aserciones y código de salida.** Antes de refactorizar 23.000 líneas necesitas algo que te diga «rompiste el bloque 012» sin que tengas que leer 461 líneas a mano.
3. **Arreglos pequeños y aislados.** El Threat Director tiene el orden de nodos del 001 metido a mano, y el Banco decide la intercepción leyendo la posición real del jugador. Se arreglan rápido, tienen poco riesgo y enseñan a trabajar con el nuevo flujo.
4. **Refactor a un `BaseLevel` común, un bloque a la vez.** Es el paso más importante y el más riesgoso.
5. **Capas de colisión + navmesh horneada + arreglo del error de NavigationServer.**
6. **Cuerpos físicos para jefes y secuaces.**
7. **Menú principal + flujo de campaña + preset de exportación para escritorio.**
8. Recién aquí empieza la **Fase 2 visual**: Art Bible y luego un solo bloque de referencia completo.

**Advertencia:** el error típico de un agente es intentar el refactor de los 18 niveles de una sola vez. Por eso cada tarea obliga a trabajar por partes, a correr las pruebas, a hacer commit y a detenerse para revisión. **Una tarea por sesión; no se pasa a la siguiente hasta que la anterior termine con todas las pruebas en verde. Las tareas con «DETENTE y espera mi aprobación/OK» (Tarea 4 Fase A y Tarea 6 paso 1) se detienen de verdad y esperan a Juan.**

---

## Prompt 0: reglas (rige al inicio de cada sesión)

```
CONTEXTO FIJO — BITCOIN PROTOCOL (Godot 4.3)
Proyecto: ~/workspace/bitcoin-protocol/
Godot: ~/workspace/bitcoin-protocol/tools/godot-4.3/ (usar este binario, headless para pruebas)
Versión base: v0.30 (bloques 001–018 jugables). Existe un informe de auditoría Fase 1 (2026-12-18) que es el estado oficial del proyecto.

REGLAS OBLIGATORIAS:
1. Trabaja en una rama git nueva por tarea (nombre: fase1-5/<tarea>). Nunca trabajes directo en main.
2. Antes de cambiar código, corre la suite completa y guarda el resultado como línea base.
3. Después de cada cambio significativo, corre la suite completa. Si algo que pasaba ahora falla, detente, revierte ese cambio y repórtalo. No "arregles" la prueba para que pase.
4. Haz commits pequeños con mensajes claros en español.
5. No toques arte, materiales, audio ni contenido de niveles salvo que la tarea lo pida.
6. No inventes resultados: todo lo que afirmes debe salir de un archivo leído o de un comando ejecutado, y muestra el comando.
7. Al terminar, entrega un REPORTE con: qué cambiaste (archivos), resultado de la suite antes/después, riesgos o cosas que dejaste sin hacer, y el comando exacto para verificarlo.
8. Si una decisión de diseño no está clara, pregunta antes de seguir.
```

## Tarea 1 — Control de versiones y punto de restauración v0.30

Objetivo: que el proyecto tenga git y un punto de restauración fiable ANTES de cualquier otro cambio. No modificar código del juego.

Pasos:
1. Copia de seguridad completa fuera de la carpeta: ~/backups/bitcoin-protocol-v0.30-<fecha>.tar.gz (excluye .godot/). Verificar que existe y su tamaño.
2. .gitignore para Godot 4 que excluya como mínimo: .godot/ · builds/ · tools/godot-4.3/ · tools/*.zip · *.tmp · export_credentials.cfg. (Los scripts .gd y .tscn de tools/ SÍ entran al repo; solo se excluyen el binario y el zip de Godot.)
3. .gitattributes preparando Git LFS para assets futuros: *.png *.jpg *.exr *.glb *.gltf *.fbx *.wav *.ogg *.mp3. Si git-lfs no está instalado, instalarlo; si no se puede, decirlo y seguir sin LFS.
4. git init, primer commit con todo el estado actual: "v0.30 — estado auditado Fase 1". Crear el tag v0.30.
5. Mover los zips antiguos de builds/ (v0.1, v0.2) a ~/backups/ para que no se pierdan al estar ignorados.
6. Rama main y convención: main = siempre estable; cada tarea en su rama.
7. Verificar: git status limpio, git log muestra el commit, git tag muestra v0.30, tamaño del repo (du -sh .git) razonable (<50 MB). Si es mayor, decir qué archivo pesa y no seguir.

Criterio de aceptación: backup existe + repo con tag v0.30 + .git < 50 MB + el proyecto sigue importando sin errores (godot --headless --path . --import).

> **Estado (2026-12-18):** el repo inicial creado por Jarvis incluía builds/ (390 MB). Se rehízo según esta tarea: ver registro en README y el reporte de la sesión del 2026-12-18.

## Tarea 2 — Suite de pruebas con aserciones y código de salida (rama: fase1-5/tests)

Problema (auditoría Problema 10): las 18 escenas de prueba (tools/test_scene*.tscn con tools/test_run*.gd) imprimen líneas "TEST ..." pero no tienen aserciones; siempre terminan con exit 0.

Objetivo: que cualquier valor incorrecto haga fallar la suite automáticamente.

Pasos:
1. Correr las 18 escenas como están y guardar la salida en tools/baseline/ (un .txt por escena). Esto es la línea base.
2. Crear tools/test_assert.gd (clase TestAssert) con:
   - check(cond: bool, nombre: String) → imprime "PASS nombre" o "FAIL nombre" y cuenta fallos
   - check_eq(actual, esperado, nombre)
   - finish() → imprime "RESUMEN: X pasaron, Y fallaron" y llama get_tree().quit(1 si Y>0, si no 0)
3. Convertir cada línea TEST existente en aserciones usando los valores que HOY imprime la línea base (ej.: full_exit_open=true → check(full_exit_open, "002 salida abierta")). No cambiar la lógica de las pruebas, solo agregar aserciones.
4. Crear tools/run_tests.sh que:
   - corre las 18 escenas headless con el binario de tools/godot-4.3/
   - por escena: falla si exit ≠ 0, si aparece "SCRIPT ERROR" o si aparece "FAIL"
   - IGNORA solo estos ruidos conocidos: 'Parameter "m" is null' (renderer dummy) y el error de NavigationServer "before first map synchronization" (se arreglará en la Tarea 5; marcarlo con un TODO)
   - imprime una tabla final: escena | aserciones | fallos | tiempo
   - devuelve exit 1 si cualquier escena falla
5. Probar que la suite DE VERDAD falla: cambiar a propósito una aserción a un valor incorrecto, correr run_tests.sh, confirmar exit 1, y revertir.
6. Commit y merge a main solo si todo está en verde.

Criterio de aceptación: ./tools/run_tests.sh → exit 0 con todas las aserciones en PASS, y el sabotaje del paso 5 demostrado con exit 1. Reportar el número total de aserciones.

## Tarea 3 — Quitar los atajos del Threat Director y del Banco Central (rama: fase1-5/ia-coherencia)

Problema A (auditoría Problema 7): scripts/managers/threat_director.gd
- _next_node_id() usa la lista fija ["NodeB","NodeD","NodeF"] del Bloque 001.
- La intercepción de ventana usa posición + Vector3(0,0,-3.4) ("salida norte de la columnata" del 001).
Arreglo:
1. Que cada nivel registre su orden de nodos y la posición de espera de cada ventana usando la API que ya existe (register_node_position, register_window_position) y, si hace falta, una nueva register_node_order(ids: Array[String]).
2. Eliminar del manager toda constante específica del 001. Si un nivel no registró datos, el Director no aplica esa adaptación (y lo dice con un print de aviso), en vez de usar datos del 001.
3. Registrar los datos en los 18 niveles (el 001 con sus valores actuales, para que su comportamiento no cambie).

Problema B (auditoría Problema 8): scripts/ai/central_bank.gd::get_chase_target()
- Decide la intercepción con _player.global_position (posición real, conocimiento mágico).
Arreglo: decidir con last_known_position (lo último visto u oído). La regla del GDD: el Banco nunca conoce mágicamente la posición del jugador.

Pruebas nuevas (con TestAssert):
- En al menos 2 bloques distintos del 001 (ej.: 005 y 014), el Director apunta al siguiente nodo correcto de ESE bloque.
- El Banco NO intercepta si el jugador está cerca de la ventana pero no fue visto ni oído; SÍ intercepta si fue percibido cerca.
- Búsqueda en todo scripts/ai/ y scripts/managers/ de otros usos de la posición real del jugador para tomar decisiones, y listarlos (no arreglarlos aún, solo el reporte).

Criterio: ./tools/run_tests.sh en verde + pruebas nuevas en verde + lista del rastreo.

## Tarea 4 — Extraer la base común de nivel (rama: fase1-5/base-level) — EL MÁS IMPORTANTE

Problema (auditoría Problema 2): los 18 scripts scripts/levels/level_XX.gd (23.140 líneas, 74% del código) repiten HUD, paneles de puzzle y código final, interacciones (EMP, Flipper, carga), aplicación del Director y mensajes. Hay ≥30 funciones con el mismo nombre en los 18 (_open_puzzle, _refresh_puzzle_ui, _try_interact, _try_emp, _try_flipper, _apply_director...).

Objetivo: una clase BaseLevel con todo lo común y, en cada nivel, solo lo propio (geometría, nodos, enemigos, sistema de jefe, textos del bloque).

FASE A — Análisis (NO cambiar código todavía):
1. Comparar las 18 versiones de cada función repetida. Clasificarlas en: (a) idénticas en los 18 · (b) iguales salvo parámetros (textos, número de nodos) → variables/exports · (c) realmente distintas → se quedan en el nivel o se vuelven métodos virtuales.
2. Entregar una tabla: función | categoría | qué varía | propuesta.
3. Proponer la estructura: scripts/levels/base_level.gd (extends Node3D, class_name BaseLevel) + componentes separados si conviene (ej.: scripts/ui/level_hud.gd, scripts/ui/puzzle_panel.gd).
4. **DETENTE y espera la aprobación de Juan.**

FASE B — Migración (después de su OK), un nivel por commit:
1. Crear BaseLevel y migrar SOLO level_01.gd. Correr la suite completa. Commit.
2. Migrar level_02.gd. Suite. Commit.
3. Continuar de uno en uno. Si un nivel falla, revertir ese nivel, anotarlo y pasar al siguiente; no forzar.
4. Corregir de paso la deriva conocida: el HUD del 001 dice "v0.12"; la versión debe salir de un solo lugar (ProjectSettings application/config/version = "0.31").
5. Al final: líneas totales antes/después por archivo, lista de niveles migrados y pendientes.

Criterio: suite en verde después de CADA nivel; ningún nivel con lógica de HUD/paneles/interacciones duplicada; el comportamiento jugable no cambia.

## Tarea 5 — Capas de colisión, navmesh real y error de NavigationServer (rama: fase1-5/fisica-navegacion)

Problemas (auditoría Problema 3):
- project.godot no define capas de colisión; todo usa capa 1/máscara 1.
- La navmesh es una rejilla plana de celdas de 4 m (tools/build_level.gd::_navmesh(), copiada en los builders 02–18) que no recorta paredes; el Banco llega resbalando con move_and_slide.
- En todas las escenas: "NavigationServer navigation map query failed because it was made before first map synchronization".

Pasos:
1. Definir y nombrar capas en project.godot (layer_names/3d_physics): 1 mundo_estatico · 2 jugador · 3 enemigos_cuerpo · 4 drones · 5 interactuables · 6 escondites · 7 bloquea_vision · 8 triggers. Documentar en docs/colisiones.md quién choca con quién (matriz).
2. Asignar las capas en los builders (no editando las .tscn a mano) y regenerar los niveles con los builders. Verificar que la geometría de los niveles no cambió (mismo número de nodos y mallas).
3. Reemplazar _navmesh() por una navmesh horneada desde la geometría real: NavigationRegion3D + NavigationMesh con parsed_geometry_type = STATIC_COLLIDERS, collision_mask = capa 1, agent_radius ≈ radio del Banco, cell_size 0.25. Hornear en el builder y guardar el resultado en la escena. Usar NavigationLink3D para puertas y ventanas del Protocol Loop.
4. Error de arranque: encontrar qué consulta rutas antes de la primera sincronización y hacer que espere (await get_tree().physics_frame o la señal NavigationServer3D.map_changed) antes de la primera consulta.
5. Quitar de tools/run_tests.sh la excepción del error de NavigationServer: desde ahora debe hacer fallar la suite.
6. Prueba nueva: en 001 y en 2 bloques más, pedir una ruta del Banco entre dos puntos separados por una pared y verificar que el camino RODEA la pared (ningún segmento cruza el colisionador).

Criterio: suite en verde, 0 errores de NavigationServer, prueba de rodeo en verde, docs/colisiones.md creado.

## Tarea 6 — Cuerpos físicos para jefes, secuaces y drones (rama: fase1-5/cuerpos)

Problema (auditoría Problema 4): solo jugador y Banco son CharacterBody3D. Jefes (scripts/ai/*.gd excepto central_bank.gd), secuaces (Auditor, Sentence) y drones (scripts/drones/) son Node3D movidos por código, sin colisión.

1. Proponer para cada tipo qué cuerpo usar y por qué: Jefes y secuaces: CharacterBody3D + NavigationAgent3D (capa 3) · Drones: CharacterBody3D volador o Area3D con movimiento por código (capa 4); justificar la decisión. **DETENTE y espera el OK de Juan.**
2. Migrar un tipo a la vez (primero Scout, ya que Hunter y Guardian heredan de él). Suite tras cada uno.
3. Conservar los puntos de ruta autorales como destinos, pero el desplazamiento ahora debe respetar colisiones.
4. Verificar que EMP, Flipper, FRANKENSTEIN (cadena ≤3) y los escondites siguen funcionando (las pruebas existentes lo cubren; si alguna no lo cubre, agregar la aserción).

Criterio: suite en verde; búsqueda "extends Node3D" en scripts/ai y scripts/drones no devuelve enemigos sin cuerpo.

## Tarea 7 — Flujo de juego real y exportación de escritorio (rama: fase1-5/flujo)

Problemas (auditoría Problema 5): se arranca directo en level_01; scenes/main/main.tscn es un Node3D vacío; el menú oficial existe solo como imagen (assets/ui/menu-principal-oficial.png); solo hay preset Web.

1. Implementar scenes/main/main.tscn como menú principal replicando el diseño de assets/ui/menu-principal-oficial.png (mostrar una captura del resultado comparada con la imagen).
2. Opciones: Continuar (carga el guardado de Campaign), Nueva partida, Selección de bloque (usa Campaign.chain_entries(); los bloques bloqueados se ven pero no se pueden elegir; 019–021 aparecen como "próximamente"), Salir.
3. Pantalla de transición entre bloques: al abrir la salida → guardar con Campaign → pantalla con nombre del siguiente bloque → cargar.
4. Cambiar run/main_scene a scenes/main/main.tscn.
5. Agregar presets de exportación Windows y Linux en export_presets.cfg y generar una build Linux de prueba en builds/ (fuera de git).
6. Prueba nueva: desde el menú, nueva partida → completar 001 por la ruta de prueba → verificar que carga 002 y que el guardado registra 001 completado → reiniciar → "Continuar" entra a 002.

Criterio: suite en verde + prueba de flujo en verde + build Linux que arranca en el menú.

---

**Al terminar la Tarea 7:** merge a main, tag **v0.31 «cimientos»** y aviso a Juan. Ahí se prepara la Fase 2 (Art Bible y un bloque de referencia).
