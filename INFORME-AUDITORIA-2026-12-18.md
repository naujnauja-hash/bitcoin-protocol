# INFORME DE AUDITORÍA — BITCOIN PROTOCOL · FASE 1
**Fecha:** 2026-12-18 · **Orden:** Directiva de Elevación de Calidad (Sr. Stone, 2026-12-18), Fase 1.
**Alcance:** auditoría de solo lectura sobre el proyecto Godot en `~/workspace/bitcoin-protocol/`. No se modificó código del juego. Todo lo afirmado sale de un archivo leído o de una ejecución real registrada en la sección 6.
**Versión auditada:** v0.30 (Bloque 018 jugable, según README.md).

---

## 1. Resumen ejecutivo

BITCOIN PROTOCOL tiene hoy una **base lógica de juego sorprendentemente completa y verificada**: los 18 bloques construidos (001–018) cargan, corren sin un solo error de script y sus sistemas —hackeo con 5 tipos de rompecabezas reales, código final manual, escondites, EMP, Flipper, Threat Director activo, Protocol Loop, Arsenal completo y 7 de los 8 jefes de la escalera (5 casas + Tecnócrata + Presidente)— responden correctamente en las pruebas automatizadas. Esa es la parte fuerte y es real. La parte débil es todo lo que rodea a esa lógica: **la arquitectura está duplicada 18 veces** (cada nivel reimplementa el mismo HUD, las mismas interacciones y la misma orquestación: 23.140 de las 31.211 líneas de script viven en los 18 scripts de nivel), **la navegación no conoce las paredes** (la malla es una rejilla plana y los enemigos llegan a los sitios resbalando por física, no por pathfinding), **solo existen dos cuerpos físicos en todo el juego** (jugador y Banco Central; drones, jefes y secuaces son nodos sin colisión movidos por código), **no hay flujo de juego** (la escena principal entra directa al Bloque 001; el menú oficial aprobado es solo una imagen; `scenes/main/main.tscn` es un nodo vacío), **varios sistemas del GDD no existen en código** (salud del jugador, estado CONTAINMENT, Cipher Protocol jugable, cinemática, cooperativo, Bitcoin Móvil, bloques 019–021 y WHO KNOWS WHO), **no hay control de versiones** (sin git: la Fase 8 de la propia directiva no se puede cumplir hoy), y **la capa de presentación es placeholder integral**: cero texturas, cero modelos, cero animaciones con AnimationPlayer, materiales de color plano y audio 100% tonos procedurales. En una frase: el *juego como sistema* está construido y probado; el *juego como producto* —arquitectura sostenible, presentación, flujo y red de seguridad— está por construir, y la elevación de calidad debe empezar por la arquitectura y el control de versiones, no por añadir contenido.

---

## 2. Clasificación de sistemas

Escala de la directiva: **Aprobado** / **Funcional, pero mejorable** / **Necesita rediseño** / **Incompleto** / **No validado**.

| # | Sistema | Clasificación | Evidencia breve |
|---|---------|---------------|-----------------|
| 1 | Bucle jugable de nivel (nodos → fragmentos → código final → salida) | **Aprobado** | Las 18 escenas de prueba (tools/test_scene*.tscn) terminan con la salida abierta o el jefe derrotado; 0 errores de script en todas las corridas. |
| 2 | NodePuzzle — 5 tipos (hash PoW real SHA-256, block_sequence, key_chain, transaction_routing, nonce) | **Aprobado** | `scripts/puzzles/node_puzzle.gd`: lógica pura determinista por semilla; probada en unidad y en integración. El error histórico de `is_placed()` con puzzles hash está **corregido y verificado en ejecución** (ver §6.5). |
| 3 | FinalCodePuzzle (reconstrucción manual del código) | **Aprobado** | `scripts/puzzles/final_code_puzzle.gd`; probado en los 18 bloques con fragmentos propios por bloque. |
| 4 | BitcoinNode (estados IDLE→HACKING→COMPLETED/EXPLODED, temporizador 45 s) | **Funcional, pero mejorable** | Funciona y está probado; simplificación declarada en el propio código/README: tras explotar, el nodo se enfría 10 s y se reintenta (el GDD contempla consecuencias más duras). |
| 5 | Central Bank — FSM y percepción (visión con raycast, audición por eventos) | **Funcional, pero mejorable** | `scripts/ai/central_bank.gd`: respeta la regla de no-conocimiento mágico en visión/sonido (solo `last_known_position` por percepción). Pero: el estado CONTAINMENT nunca se activa (ver #29), la búsqueda usa desplazamientos aleatorios sin memoria espacial, y la intercepción aprendida decide leyendo la posición real del jugador (ver Problema 8). |
| 6 | Drones Scout / Hunter / Guardian | **Funcional, pero mejorable** | Buena reutilización: Hunter y Guardian heredan de Scout (`scripts/drones/`). Pero son `Node3D` sin cuerpo físico: se mueven por código entre puntos autorales, sin colisión ni navegación. |
| 7 | Secuaces élite (Auditor, Sentence) | **Funcional, pero mejorable** | Lógica probada a nivel de sistema en las suites; cuerpos `Node3D` sin física, misma limitación que los drones. |
| 8 | Jefes de capítulo — sistemas de combate (BankBoss, Broadcaster, OilKing, ArmsBroker, HarvestLord, DecisionChamber) | **Aprobado** (lógica) | `scripts/levels/*_system.gd`: cada jefe tiene mecánica propia, consecuencias de pilar y pruebas dedicadas que pasan (incl. el capítulo doble 018 completo). |
| 9 | Jefes de capítulo — cuerpos y presencia física | **Funcional, pero mejorable** | `scripts/ai/bank_boss.gd`, `technocrat.gd`, `president.gd`, etc.: todos `extends Node3D`, títeres movidos por el nivel, sin colisión, sin navegación, sin diferenciación visual (primitivas, ver #21). |
| 10 | Threat Director (dificultad adaptativa) | **Funcional, pero mejorable** | Activo, con topes por acto, expiración y señales medibles; probado. Pero `_next_node_id()` está hardcodeado al orden del Bloque 001 (`NodeB/NodeD/NodeF`) y la posición de intercepción usa un desplazamiento fijo pensado para la columnata del 001: en bloques con otros nodos, dos adaptaciones se degradan (ver Problema 7). |
| 11 | Protocol Loop (puertas, ventanas, resistencia, habitaciones diferenciadas) | **Aprobado** | `scripts/items/chase_door.gd`, `vault_window.gd`, `scripts/levels/chase_rooms.gd` (componentes compartidos) + orquestación por nivel; fases 1–4 probadas en la suite del 001 (intercepción, bloqueo electrónico, inspección post-persecución, estilos por sala). |
| 12 | Sound Manager (propagación por zonas) | **Funcional, pero mejorable** | El modelo de propagación (zonas, atenuación, enmascaramiento) es sólido y está probado; lo reutilizan los 18 niveles. La salida audible es 100% tonos procedurales (ver #26) y las zonas A–G nacieron diseñadas para el Bloque 001. |
| 13 | Arsenal — FRANKENSTEIN (componentes, chatarra, carga 3 s, descarga en cadena ≤3) | **Aprobado** | `scripts/items/frankenstein.gd` (MAX_TARGETS = 3 verificado en código); pruebas de ensamblaje, carga, interrupción (conserva 25%), descarga y mejora a nivel 2 (Bloque 017) en verde. |
| 14 | Armas encontradas — GHOST y PEACEMAKER | **Funcional, pero mejorable** | `scripts/items/found_weapon.gd` + pickups: funcionan, con ruido diferenciado que alimenta al Director (probado). Presentación y respuesta sensorial: placeholder. |
| 15 | EMP Device (2 cargas, 12 s, nunca al Banco) | **Aprobado** | Probado en la suite del 001 y reutilizado por los 18 niveles vía grupo `electronic_enemies`. |
| 16 | Flipper Device (1 uso cada 2 bloques, dron aliado) | **Aprobado** | Probado en escena (dron aliado, inmunidad al EMP propio, destrucción) y su cadencia entre bloques vía Campaign. |
| 17 | Escondites (HidingSpot, ocultación total/parcial) | **Aprobado** | Probado: el Banco no ve al jugador con ocultación ≥0.99 ni captura dentro de escondite total. |
| 18 | Campaign (21 bloques, progresión, pilares, persistencia JSON) | **Funcional, pero mejorable** | Lógica pura completa y probada, incluido guardado/carga (roundtrip en tests). Pero **ningún flujo de juego la consume**: no hay menú que la presente ni encadenado de bloques fuera de las pruebas. |
| 19 | Controlador del jugador y movimiento | **Funcional, pero mejorable** | `scripts/player/player_controller.gd`: velocidades directas sin aceleración/desaceleración, **sin salto** (no existe acción de salto en el mapa de entrada), sin deslizamiento; la verticalidad la resuelven las geometrías de cada nivel, no el controlador. Ruido por estado y resistencia bien implementados y probados. |
| 20 | Cámara de tercera persona (SpringArm sobre el hombro) | **Funcional, pero mejorable** | Funciona y está probada (incl. cierre casi a primera persona al esconderse). El comentario del código sigue diciendo «PROTOTIPO… el GDD todavía dice primera persona»: documentación interna desactualizada tras la oficialización. |
| 21 | Modelo y animación del infiltrado | **Necesita rediseño** | Maniquí de primitivas animado 100% por código (`infiltrator_visual.gd`). **No existe ni un solo AnimationPlayer/AnimationTree en todo el proyecto** (verificado por búsqueda total). Es un placeholder declarado, no una base animable. |
| 22 | Navegación (NavigationAgent3D + navmesh) | **Necesita rediseño** | La malla se genera como rejilla plana de celdas de 4 m sobre rectángulos completos (`tools/build_level.gd::_navmesh()`), **sin tallar paredes ni obstáculos**: el pathfinding no esquiva muros; el Banco llega resbalando por colisión física. Funciona en estos trazados autorales; no escalará a escenarios con la geometría rica de la Fase 2. Incluye un error de NavigationServer al arrancar en todas las escenas (ver Problema 3). |
| 23 | Físicas y colisiones | **Funcional, pero mejorable** | Solo **2 CharacterBody3D en todo el juego** (jugador y Banco Central). Todo lo demás es `Node3D` sin cuerpo. **No hay capas de colisión definidas**: `project.godot` no declara capas y las escenas usan la capa 1/máscara 1 por defecto para todo. La solidez de cada objeto depende de cada builder, sin reglas globales. |
| 24 | Escenarios — geometría (greybox de los 18 bloques) | **Funcional, pero mejorable** | Como greybox cumple: trazados, rutas y zonas diferenciadas por bloque, construidos por builders reproducibles. Como producción es primitiva: cajas y formas básicas (117 MeshInstance3D en el 001, casi todo BoxMesh). |
| 25 | Materiales y texturas PBR | **Incompleto** | **Cero texturas en el proyecto** (`assets/materials/` vacío; ninguna textura albedo/normal/ORM en las escenas). Los materiales son `StandardMaterial3D` con color plano, roughness/metallic y emisión puntual. |
| 26 | Audio — recursos e identidad sonora | **Incompleto** | `assets/sounds/` vacío. Todo el audio son tonos `AudioStreamWAV` generados en código por el Sound Manager; sin buses de mezcla (project.godot no define buses), sin identidad por entorno/jefe/arma más allá del tipo de evento. La Fase 5 parte de cero en recursos (la lógica de propagación, #12, sí es rescatable). |
| 27 | Iluminación y ambiente | **Incompleto** | `Environment` mínimo en los niveles: color de fondo + luz ambiente; **sin glow, sin niebla, sin tonemap, sin SSAO/SDFGI**. Iluminación puntual con Omni/Spot colocados por los builders (8 Omni + 5 Spot en el 001). |
| 28 | HUD e interfaz en nivel | **Funcional, pero mejorable** | Funcional y parcialmente probado; pero su código está **duplicado en los 18 scripts de nivel** y la presentación son etiquetas por defecto. Detalle de deriva: el HUD del Bloque 001 aún anuncia «v0.12» con el proyecto en v0.30. |
| 29 | Estado CONTAINMENT del Banco + secuencia de contención/escape | **Incompleto** | El estado existe en la FSM (`central_bank.gd`) pero **ningún código lo activa jamás** (verificado por búsqueda: no hay transición a CONTAINMENT en todo el proyecto) y su manejador es un stub con TODO («Fase 3»). Hoy, captura = mensaje y reinicio del nivel a los 3.5 s. |
| 30 | Sistema de salud del jugador (3 estados, GDD) | **Incompleto** | No existe: la única «salud» del código es la del dron aliado del Flipper. El controlador menciona «el sistema de salud» en un comentario, pero no hay variable ni sistema. El daño al jugador es binario (captura → reinicio). |
| 31 | Cipher Protocol (transmisiones cifradas) | **Incompleto** | `scripts/puzzles/cipher_protocol.gd` implementa niveles 1–3 (binario/hex/César) y **no lo usa ningún nivel ni sistema** (verificado: ninguna referencia fuera de su propio archivo); niveles 4–5 declarados como no implementados en su propio encabezado. No existe sistema de transmisiones del desarrollador ni del jugador. |
| 32 | Satoshi Protocol (fragmento por acto) | **Funcional, pero mejorable** | El conteo por acto vive en Campaign y pasa sus pruebas lógicas; **ningún script de nivel referencia «satoshi»**: no hay presencia jugable verificable dentro de los bloques. |
| 33 | Menú principal y flujo de juego | **Incompleto** | El diseño oficial aprobado existe solo como imagen (`assets/ui/menu-principal-oficial.png`). No hay escena ni código de menú; `scenes/main/main.tscn` es un `Node3D` vacío y ni siquiera es la escena de arranque (`run/main_scene` = level_01). Sin menú, sin selección de bloque, sin pantallas de transición. |
| 34 | Cinemática de apertura «BLOQUE CERO» | **Incompleto** | Solo especificación en el GDD. Sin escena, sin código, sin producción. |
| 35 | Cooperativo en línea 1–4 | **Incompleto** | **Cero código de red/multijugador en todo el proyecto** (verificado por búsqueda total). Requisito de diseño (GDD §7) aún no iniciado; los niveles tampoco reservan estructura para 4 cuerpos más allá de la intención declarada. |
| 36 | BITCOIN MÓVIL y secuencia final de conducción | **Incompleto** | Cero código de vehículo (sin VehicleBody3D ni equivalente). Pertenece al Bloque 021, no construido. |
| 37 | Easter egg Motita/Riamar + Final Desktop + archivo BONO | **Incompleto** | Cero implementación en código o escenas (búsqueda por palabra completa sin resultados). Correctamente ausente de todo material promocional, pero tampoco existe aún en el juego. |
| 38 | Exportación y publicación | **Funcional, pero mejorable** | Solo existe preset de exportación **Web** (`export_presets.cfg`); no hay preset de escritorio (Windows/Linux) pese a que el destino declarado es PC/Steam. La build web más reciente en `builds/` es v0.9. |
| 39 | Control de versiones y puntos de restauración | **Necesita rediseño** (proceso) | **No hay repositorio git** en el proyecto. Los únicos puntos de restauración son dos zips antiguos (v0.1, v0.2) y carpetas de evidencia. La Fase 8 de la directiva (no sobrescribir una versión estable sin copia recuperable) no se cumple hoy. |
| 40 | Suite de pruebas | **Funcional, pero mejorable** | Ver §5: amplia en lógica de sistemas, débil en forma (sin aserciones automáticas) y en cobertura de experiencia real. |

**Conteo:** Aprobado: 9 · Funcional, pero mejorable: 15 · Necesita rediseño: 3 · Incompleto: 13 · No validado: 0 (todo lo clasificado tiene al menos una evidencia de archivo o de ejecución; lo no ejecutable se clasificó Incompleto, no No validado).

---

## 3. Los diez problemas de mayor impacto (priorizados)

### 1. No existe control de versiones
- **Qué es:** el proyecto no tiene repositorio git ni sistema de puntos de restauración. **Dónde:** raíz del proyecto (ausencia de `.git`). **Evidencia:** `ls -d .git` → no existe; `builds/` solo conserva `bitcoin-protocol-v0.1.zip` y `v0.2.zip` como copias históricas.
- **Impacto:** la Directiva (Fase 8) ordena trabajar con control de versiones y prohíbe sobrescribir versiones estables sin copia recuperable. Hoy, cualquier sesión de construcción que rompa un bloque no tiene vuelta atrás fiable. Es el riesgo número uno antes de tocar nada más.
- **Recomendación:** inicializar git con el estado v0.30 como primer commit etiquetado, antes de cualquier cambio de la Fase 2 en adelante.

### 2. Duplicación masiva: la lógica de nivel está copiada 18 veces
- **Qué es:** cada script de nivel (1.069–1.521 líneas) reimplementa el mismo HUD, los mismos paneles de puzzle y de código final, las mismas interacciones (EMP, Flipper, carga), la misma aplicación del Director y los mismos mensajes. **Dónde:** `scripts/levels/level_01.gd` … `level_18.gd`. **Evidencia:** 23.140 líneas en los 18 scripts de nivel = **74 % de todo el código del juego** (31.211 líneas); al menos 30 nombres de función idénticos aparecen en los 18 archivos (`_open_puzzle`, `_refresh_puzzle_ui`, `_try_interact`, `_try_emp`, `_try_flipper`, `_apply_director`…).
- **Impacto:** cualquier mejora de las Fases 2–6 (HUD nuevo, física nueva, ajuste de IA) habría que aplicarla y probarla 18 veces, con deriva garantizada (ya visible: el HUD del 001 anuncia v0.12). Es el principal freno estructural de la elevación de calidad.
- **Recomendación:** extraer una base común de nivel (clase base o composición) con HUD, paneles e interacciones una sola vez, y dejar en cada nivel solo su geometría, sus nodos y su sistema propio. Hacerlo ANTES de la transformación visual.

### 3. La navegación no conoce las paredes
- **Qué es:** la malla de navegación se genera como rejilla plana de celdas de 4×4 m sobre dos rectángulos completos, sin tallar muros, puertas ni mobiliario. **Dónde:** `tools/build_level.gd::_navmesh()` (patrón replicado por los builders 02–18). **Evidencia:** código del generador (rectángulos + rejilla) y los vértices volcados en `level_01.tscn` (rejilla regular a y=0.05 sobre todo el plano). Además, **todas** las ejecuciones (18 tests + partida libre + reproducción) abren con `ERROR: NavigationServer navigation map query failed because it was made before first map synchronization`: algo consulta rutas antes de la primera sincronización del mapa.
- **Impacto:** el Banco Central «navega» resbalando contra las paredes por `move_and_slide`, no rodeándolas. Funciona en los trazados actuales porque son autorales y abiertos; con la geometría rica de la Fase 2 (columnas, maquinaria, pasarelas) las persecuciones se atascarán. La Fase 4 de la directiva (IA que decide con coherencia espacial) no se puede construir sobre esta base.
- **Recomendación:** pasar a navmesh horneada desde la geometría real (o rejilla tallada por las colisiones), con enlaces para puertas/ventanas, y corregir la consulta prematura al arrancar.

### 4. Solo hay dos cuerpos físicos en todo el juego
- **Qué es:** drones, jefes y secuaces son `Node3D` sin cuerpo: se desplazan por código entre puntos fijados por el nivel, sin colisión, sin navegación y sin respuesta a obstáculos. **Dónde:** `scripts/drones/*.gd` (Scout y herederos), `scripts/ai/*.gd` excepto `central_bank.gd`. **Evidencia:** búsqueda de `extends CharacterBody3D` en todo el proyecto → solo `player_controller.gd` y `central_bank.gd`. Y no hay capas de colisión definidas: todo usa capa 1 / máscara 1 por defecto.
- **Impacto:** estos enemigos no pueden interactuar físicamente con un entorno que cambie (objetos desplazables, puertas que se cierran en su ruta, escenarios transformados): atravesarán o ignorarán lo que no esté previsto en su ruta autoral. Limita directamente las Fases 2, 3 y 4.
- **Recomendación:** dar cuerpo físico (CharacterBody3D o Area3D con reglas explícitas) al menos a jefes y secuaces, definir capas de colisión con nombres en `project.godot` y documentar qué es sólido para quién.

### 5. No existe el flujo de juego: ni menú, ni arranque, ni encadenado jugable
- **Qué es:** el «juego» que arranca es directamente el Bloque 001; no hay menú principal implementado, ni selección de bloque, ni pantallas entre bloques, pese a que el diseño del menú es oficial desde el 2026-12-17 y Campaign ya expone todos los datos. **Dónde:** `project.godot` (`run/main_scene = level_01.tscn`), `scenes/main/main.tscn` (un `Node3D` vacío, sin usar), ausencia total de escenas de menú. **Evidencia:** lectura de los tres archivos y búsqueda de código de menú (solo Campaign menciona «CAMPAIGN CHAIN» como dato).
- **Impacto:** hoy no se puede «jugar BITCOIN PROTOCOL» como producto: se entra a un nivel suelto. La Fase 6 (interfaz y experiencia) y cualquier validación de sesión completa dependen de construir este flujo.
- **Recomendación:** implementar la escena principal con el menú oficial aprobado consumiendo `Campaign.chain_entries()`, y el encadenado real entre bloques con la persistencia ya probada.

### 6. La capa de presentación es placeholder integral (arte, animación, iluminación)
- **Qué es:** no hay ni un modelo 3D, ni una textura, ni una animación con sistema de animación en todo el proyecto. **Dónde:** `assets/characters/`, `assets/environments/`, `assets/materials/` (vacíos, solo `.gitkeep`); escenas de nivel (primitivas con materiales de color plano); `Environment` sin glow/niebla/tonemap. **Evidencia:** listados de assets; búsqueda total de `AnimationPlayer|AnimationTree` → 0 resultados; búsqueda de texturas en `level_01.tscn` → ninguna; conteo de materiales (167 StandardMaterial3D de color en el 001).
- **Impacto:** es honesto registrar que la Fase 2 no parte de «algo mejorable» sino de cero recursos de producción: todo el arte, la animación y la iluminación cinematográfica están por crear, y el maniquí del infiltrado no es una base animable (ver #21). Cualquier estimación de la fase visual debe partir de esta base real.
- **Recomendación:** seguir el orden de la propia directiva: Art Bible → un bloque de referencia completo en el motor → sistema reutilizable → réplica. No declarar avances con imágenes conceptuales.

### 7. El Threat Director tiene piezas hardcodeadas al Bloque 001
- **Qué es:** dos adaptaciones del Director asumen el mundo del Bloque 001: `_next_node_id()` busca el siguiente nodo solo en la lista canónica `["NodeB","NodeD","NodeF"]`, y la intercepción de ventana calcula la posición de espera como `posición + Vector3(0,0,-3.4)` («salida norte de la columnata», según su propio comentario). **Dónde:** `scripts/managers/threat_director.gd` (`_next_node_id`, `_build_modifiers`). **Evidencia:** lectura directa del código; los bloques 005–018 tienen 4–5 nodos con sus propios esquemas (NodeH, NodeK…), fuera de la lista canónica.
- **Impacto:** en la mayoría de los bloques, «vigilar la siguiente estación» solo puede apuntar a nodos del esquema 001 (o a ninguno) y la intercepción espera en un punto calculado para otra geometría. La adaptación —pieza central del diseño— se degrada silenciosamente fuera del 001 sin que ninguna prueba lo señale (las pruebas del Director se corren sobre el 001).
- **Recomendación:** que cada nivel registre en el Director su orden de nodos y las salidas de sus ventanas (la API de registro ya existe: `register_node_position`, `register_window_position`); eliminar las constantes del 001 del manager.

### 8. La intercepción del Banco lee la posición real del jugador
- **Qué es:** `CentralBank.get_chase_target()` decide si interceptar comprobando la distancia entre la **posición real actual** del jugador y la ventana aprendida (`_player.global_position.distance_to(...)`). **Dónde:** `scripts/ai/central_bank.gd::get_chase_target()`. **Evidencia:** lectura del código; el propio comentario lo defiende como «radio aprendido», pero la decisión se toma con un dato que el Banco no ha percibido por visión ni sonido.
- **Impacto:** es una grieta en la regla innegociable del GDD («nunca conoce mágicamente la posición del jugador»): el efecto práctico es pequeño (solo elige entre dos destinos ya legítimos), pero la directiva Fase 4 ordena auditar exactamente esto, y el precedente en código invita a más atajos de este tipo.
- **Recomendación:** decidir la intercepción con la última posición conocida (si el jugador fue visto/oído cerca de la ventana, interceptar), no con su posición real.

### 9. Sistemas del GDD que figuran en el relato pero no existen en código
- **Qué es:** un conjunto de piezas de diseño que el README/GDD describen como parte del juego y que en código están ausentes o muertos: **salud del jugador en 3 estados** (no existe), **CONTAINMENT** (estado jamás activado + manejador TODO), **captura con contención/escape** (hoy: reinicio a los 3.5 s), **Cipher Protocol jugable** (utilidad sin un solo uso), **Satoshi dentro de los niveles** (sin referencias), **BLOQUE CERO**, **cooperativo**, **Bitcoin Móvil**, **Final Desktop/BONO**. **Dónde:** ver filas 29–37 de la tabla. **Evidencia:** búsquedas totales y lectura de los archivos citados en cada fila.
- **Impacto:** el estado real del proyecto es menor que el estado narrado. Sin esta corrección, la planificación de las Fases 2–9 contaría como hechas piezas que hay que diseñar y construir desde cero.
- **Recomendación:** adoptar la tabla del §2 como estado oficial y replanificar esas piezas como construcción nueva, no como mejora.

### 10. Las pruebas verifican valores impresos, no la experiencia — y no pueden fallar solas
- **Qué es:** la suite son 18 escenas que imprimen líneas `TEST ...` con valores; **no hay aserciones**: ningún mecanismo convierte un valor incorrecto en un fallo con código de salida (todas las corridas terminan con exit 0 pase lo que pase; el veredicto «209/209» es lectura humana de la salida). Además, las pruebas manipulan el estado directamente —teletransportan drones junto al jugador, llaman `start_hacking()`, `set_progress()`, `complete_hacking()`— en lugar de jugar con entrada real, y todo corre headless con renderer dummy (que escupe 122 errores `Parameter "m" is null` por corrida completa, ensuciando los registros). **Dónde:** `tools/test_run*.gd`, `tools/test_scene*.tscn`. **Evidencia:** lectura de `test_run.gd` y salidas reales de las 18 corridas (§6.2).
- **Impacto:** la suite es valiosa —cubre la lógica de casi todos los sistemas y hoy está en verde—, pero no puede detectar regresiones sola, no prueba persecuciones reales, ni rendimiento, ni una sesión completa jugada. La directiva Fase 7 pide exactamente esa ampliación.
- **Recomendación:** convertir las comprobaciones en aserciones con contador de fallos y código de salida ≠ 0, añadir una prueba de sesión jugada con entrada simulada por la ruta real (interactuar, no llamar métodos), y una prueba de rendimiento con renderer real.

---

## 4. Estado bloque por bloque (verificado)

Método: existencia de escena/script/builder/prueba en disco + ejecución real de su escena de prueba (exit 0, 0 errores de script) + línea de compleción en su salida (salida abierta / jefe derrotado). Tiempos de carga medidos en §6.3.

| Bloque | Escena | Script | Prueba | Resultado de la verificación |
|--------|--------|--------|--------|------------------------------|
| 001 THE UNDERGROUND | ✅ 92 KB | ✅ 1.069 líneas | ✅ test_scene (216 líneas TEST) | Completo: suite integral en verde (nodos, puzzles, Director, Loop, Arsenal, Campaign). |
| 002 THE FLOODGATES | ✅ 100 KB | ✅ | ✅ test_scene_02 | Completo: `full_exit_open=true`. |
| 003 THE PAPER ARCHIVES (BANK BOSS) | ✅ 108 KB | ✅ | ✅ test_scene_03 | Completo: `boss_defeated=true`, `exit_open_after_seal=true`. |
| 004 THE ASCENT | ✅ 104 KB | ✅ | ✅ test_scene_04 | Completo: `exit_open=true`. |
| 005 THE NETWORK | ✅ 100 KB | ✅ | ✅ test_scene_05 | Completo: `exit_open=true`. |
| 006 THE PACKET HALL (BROADCASTER) | ✅ 116 KB | ✅ | ✅ test_scene_06 | Completo: `boss_defeated=true`, `exit_open_after_lock=true`. |
| 007 THE WIRETAP | ✅ 112 KB | ✅ | ✅ test_scene_07 | Completo: `exit_open=true`. |
| 008 THE UPLINK (GHOST) | ✅ 112 KB | ✅ | ✅ test_scene_08 | Completo: `exit_open=true`. |
| 009 MONETARY CONTROL (OIL KING) | ✅ 116 KB | ✅ | ✅ test_scene_09 | Completo: `king_defeated=true`, `exit_open=true`, pilar energía registrado. |
| 010 THE SETTLEMENT VAULT | ✅ 120 KB | ✅ | ✅ test_scene_10 | Completo: `exit_open=true`. |
| 011 THE TRADING FLOOR (PEACEMAKER) | ✅ 108 KB | ✅ | ✅ test_scene_11 | Completo: `exit_open=true`. |
| 012 THE BOARDROOM (ARMS BROKER) | ✅ 116 KB | ✅ | ✅ test_scene_12 | Completo: `broker_defeated=true`, `exit_open=true`. |
| 013 THE FREEZE | ✅ 108 KB | ✅ | ✅ test_scene_13 | Completo: `exit_open=true`. |
| 014 THE CORE | ✅ 116 KB | ✅ | ✅ test_scene_14 | Completo: 5 nodos en 2 etapas, `exit_open=true`. |
| 015 THE LEDGER (HARVEST LORD) | ✅ 132 KB | ✅ | ✅ test_scene_15 | Completo: `lord_defeated=true`, `exit_open=true` (y la salida NO se abre con el Lord libre: `exit_open_with_lord_free=false`). |
| 016 PROOF OF WORK | ✅ 112 KB | ✅ | ✅ test_scene_16 | Completo: `exit_open=true`. |
| 017 THE MIRROR VAULT | ✅ 116 KB | ✅ | ✅ test_scene_17 | Completo: `exit_open=true`. |
| 018 THE DECISION CHAMBER (TECNÓCRATA → PRESIDENTE) | ✅ 128 KB | ✅ 1.521 líneas | ✅ test_scene_18 (26 líneas TEST18) | Completo: canales cegados → Tecnócrata derrotado → Presidente entra, firma interrumpida por ruido → derrotado por el código → `exit_open=true`; Campaign registra ambos pilares. |
| 019 GENESIS | ❌ | ❌ | ❌ | Solo ficha en `Campaign.BLOCKS` con `scene = ""`. Sin escena, sin builder, sin prueba. |
| 020 BLOCK ZERO | ❌ | ❌ | ❌ | Solo ficha en Campaign (`scene = ""`). Nada construido. |
| 021 THE LAST PROTOCOL (WHO KNOWS WHO) | ❌ | ❌ | ❌ | Solo ficha en Campaign (`scene = ""`). No existe script del jefe final (`scripts/ai/` no contiene WHO KNOWS WHO), ni la secuencia final, ni el Final Desktop. |

**Matiz obligatorio:** «completo» significa que la lógica del bloque responde de principio a fin **cuando la prueba la conduce llamando a sus métodos**. Ninguna prueba juega el bloque con entrada real de principio a fin (ver §5). Ningún bloque tiene aún su versión visual de producción (ver filas 24–27).

---

## 5. Estado de las pruebas: qué cubren y qué no cubren

**Qué existe.** 18 escenas de prueba (`tools/test_scene.tscn` + `test_scene_02..18.tscn`) con sus scripts (`test_run.gd`, 1.475 líneas, y `test_run_02..18.gd`). En la corrida de esta auditoría imprimieron **461 líneas TEST** en total (216 la suite del 001; 245 las otras 17), cada línea con varias comprobaciones empaquetadas. La cifra «209 pruebas» del README corresponde a un conteo anterior de comprobaciones individuales; la suite actual imprime más líneas y cada una agrupa varios valores — no hay un contador oficial que las sume.

**Qué cubren de verdad (verificado en las salidas):**
- Lógica pura de puzzles (los 5 tipos + código final), con SHA-256 real.
- Lógica pura de los sistemas de jefe (los 7 sistemas de bloque con jefe + sistemas sin jefe: Floodgate, Network, Wiretap, Uplink, Settlement, Trading, Freeze, ProofOfWork, Mirror, DecisionChamber).
- Campaign: progresión, desbloqueo secuencial, pilares, cadencia del Flipper, fragmentos Satoshi por acto, guardado/carga JSON.
- Threat Director sobre el Bloque 001: registro de hábitos, topes por nivel, expiración, modificadores aplicados al Banco.
- Integración en escena del Bloque 001: patrulla real del Banco con navegación, hackeo de nodo, EMP sobre dron real, Flipper sobre dron real, escondites frente a la visión real del Banco, Protocol Loop (puertas/ventanas/resistencia) y Arsenal sobre drones reales.
- Por bloque (002–018): existencia de nodos/enemigos/controles, y compleción lógica del bloque (salida abierta / jefe derrotado) conduciendo el sistema.
- Cámara de tercera persona: existencia del rig, longitudes del SpringArm, ocultación del modelo al esconderse.

**Qué NO cubren:**
- **Aserciones automáticas:** no hay framework ni código de salida de fallo; un valor incorrecto no detiene nada. El «verde» es lectura de la salida.
- **Juego real con entrada:** ninguna prueba mueve al jugador con el mapa de entrada, ni completa un bloque jugando; se teletransporta y se invocan métodos (`set_progress`, `complete_hacking`).
- **Persecuciones reales sostenidas:** no hay prueba de una persecución de minutos con el Banco navegando el nivel (la navegación sin obstáculos, Problema 3, no queda expuesta por ninguna prueba).
- **Rendimiento:** ninguna prueba mide FPS, tiempos de carga ni memoria (las métricas del §6.3–6.4 se midieron ad hoc para esta auditoría, fuera de la suite).
- **Render real:** todo corre headless con renderer dummy; nada verifica cómo se ve el juego (las capturas de evidencia son herramienta aparte, `tools/capture_*.gd`, no parte de la suite).
- **Guardado en flujo real:** el roundtrip de Campaign se prueba como lógica; no hay prueba de guardar/salir/reentrar en el juego real (no existe flujo, Problema 5).
- **Sesiones completas / regresión entre bloques:** no hay prueba que encadene bloques en el orden de campaña dentro del juego.
- **Cooperativo, cinemática, menú:** no existen → nada que probar.

---

## 6. Métricas reales medidas en esta auditoría (con método)

Entorno de medición: esta VM (Linux, 1.5 CPU compartidas, sin GPU), Godot 4.3 estable del propio proyecto (`tools/godot-4.3/`). Scripts de medición externos en `/tmp` (no se añadió nada al proyecto).

### 6.1 Importación del proyecto
`godot --headless --path . --import` → **10.4 s, 0 errores, 0 avisos**. El proyecto importa limpio.

### 6.2 Suite de pruebas completa (ejecución real, 2026-12-18)
Las 18 escenas de prueba, una a una, headless:
- **18/18 terminan con exit 0. 0 errores de script (SCRIPT ERROR) en ninguna.**
- Líneas TEST impresas: 216 (001) + 245 (002–018) = **461**.
- Tiempo: suite del 001 ≈ **10.2 s**; cada escena por bloque ≈ **4–5 s**; total ≈ **80 s**.
- Errores de motor por corrida: **1× NavigationServer** («map query before first map synchronization», al arrancar, en las 18 escenas) y **122× `Parameter "m" is null`** repartidos entre todas las corridas — este último es un artefacto del renderer *dummy* de headless al liberar escenas con mallas (aparece también en la medición de carga al hacer `queue_free`), no un error del juego con renderer real; sí ensucia los registros.

### 6.3 Tiempos de carga e instanciación por nivel
Método: script SceneTree externo que hace `load()` + `instantiate()` de cada escena y cronometra con `Time.get_ticks_msec()`:
- Carga (`load`): **66–152 ms** por nivel (el 001, el primero, 152 ms; el resto 66–97 ms).
- Instanciación: **13–33 ms**. Nodos por escena: **299–451**.
- Conclusión: los niveles son ligeros; el tiempo de carga no es hoy un problema.

### 6.4 FPS con render activo (método y límites)
Método: Xvfb + Mesa **llvmpipe (render 100% por software)**, driver OpenGL3 Compatibility, Bloque 001 en juego libre 15 s, conteo de frames en `_process`:
- **10.4 FPS de media; peor frame: 118 ms.**
- **Límites de la medición:** es render por software en una VM compartida sin GPU y con el driver Compatibility, **no** la ruta Forward+/Vulkan del proyecto ni hardware objetivo. El número vale como cota inferior en software y como señal de que el coste por frame ya es apreciable con solo primitivas (117 MeshInstance3D, 8 luces Omni + 5 Spot en el 001); **no** es el rendimiento esperado en un PC real. La medición en hardware objetivo sigue pendiente y la suite no la cubre (§5).
- En la misma corrida con renderer real apareció también el error de NavigationServer del arranque (no es artefacto headless) y 0 errores de script.

### 6.5 Reproducción del error conocido del Hash Puzzle
Método: script externo que instancia el nivel real, abre el panel del nodo hash (`_open_puzzle` sobre NodeB) y fuerza 4 refrescos de UI (`_refresh_puzzle_ui`), que es la ruta que llama a `NodePuzzle.is_placed()`:
- **Resultado: 0 errores de script.** El código actual de `is_placed()` (node_puzzle.gd:249) devuelve `false` para el tipo hash antes de tocar la clave `id`, y las opciones del tipo nonce sí llevan `id`. El propio README (líneas 350 y 1727) registra la corrección.
- **Veredicto: el error conocido está corregido en el código actual; no se reproduce.** Puede retirarse de la lista de pendientes.

### 6.6 Partida libre de la escena principal
`level_01.tscn` (la escena de arranque real) corriendo 25 s sin harness de prueba: **1 único error** (el de NavigationServer al arrancar) y **0 errores de script** con el Banco patrullando y los drones activos.

### 6.7 Datos estructurales del proyecto (conteo directo)
- Código: **31.211 líneas GDScript** en `scripts/`; de ellas **23.140 (74 %) en los 18 scripts de nivel**; 122 archivos `.gd` y 61 `.tscn` en total.
- Funciones replicadas: ≥30 nombres de función presentes en los 18 scripts de nivel.
- Cuerpos físicos: **2** (`CharacterBody3D`: jugador y Banco Central). AnimationPlayer/AnimationTree: **0**. Texturas: **0**. Archivos de audio: **0**. Código multijugador: **0**. Repositorio git: **no**.
- Tamaños: proyecto total 390 MB, de los que `builds/` son 182 MB y `tools/` 156 MB (incluye el binario y el zip de Godot dentro del proyecto); el juego en sí: escenas 2.0 MB + scripts 1.3 MB.

---

## 7. Nota de alcance

Esta auditoría verificó código, escenas y ejecución. No evalúa la *diversión* ni la calidad de la experiencia jugada con mando/teclado por un humano — ninguna herramienta de esta fase puede hacerlo, y la propia directiva prohíbe confundir una prueba en verde con una experiencia satisfactoria. La Fase 1 deja el mapa; las decisiones de rediseño (base común de niveles, navegación real, cuerpos físicos para enemigos, flujo de juego) deben tomarse con este informe antes de iniciar la Fase 2.
