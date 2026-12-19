# INFORME — DIMENSIONES DE LOS MAPAS Y ARMAS (2026-12-19)

**Encargo:** `NOTA-DIMENSIONES-ARMAS-2026-12-19.md` (dictado de Sr. Stone, 2026-12-19 11:42 AST). **Naturaleza:** análisis y papel — ningún código, escena ni builder fue modificado. **Autoridades consultadas:** GDD.md (§3J arsenal, §5 campaña, §7 cooperativo), `DIRECTIVA-ELEVACION-CALIDAD-2026-12-18.md` (presupuesto de hardware) e `INFORME-AUDITORIA-2026-12-18.md`.

**Titular:** los 18 bloques construidos comparten **exactamente la misma huella de planta** — 56 × 44 m de salón más corredor de entrada, **2.592 m² de suelo** — y esa huella es **mucho más pequeña** que un mapa de Dead by Daylight: equivale al **28 % del mapa DbD promedio** y al **41 % del mapa DbD más pequeño**. Contra la vara que pidió Sr. Stone («un poco más grande que un mapa de Dead by Daylight»), **los 18 bloques quedan cortos; ninguno sobra**. El detalle, con fuentes, sigue abajo.

---

## A) DIMENSIONES REALES DE LOS 18 BLOQUES

### Método

Cada bloque se genera desde su builder (`tools/build_level*.gd`), y las escenas guardadas salen de ahí: el builder es la fuente exacta. Las losas de suelo son las dos llamadas `_box(world, Vector3(...), Vector3(..., -0.5, ...), floorm)` de la función `_build_level()` de cada builder. La superficie navegable se toma de los rectángulos de `_navmesh()` (idénticos en los 18 builders, verificado por búsqueda en todos). 1 unidad de Godot = 1 metro (convención del proyecto: la rejilla del navmesh usa celdas de 4,0 y las distancias de interacción del GDD se expresan en metros sobre estas mismas coordenadas).

### La huella — idéntica en los 18 bloques

| Pieza | Tamaño | Posición (centro) | Superficie |
|---|---|---|---|
| Losa principal (salón + cámara norte) | 56 × 44 m | (0, −6) → x ∈ [−28, 28], z ∈ [−28, 16] | 2.464 m² |
| Losa del corredor de entrada | 8 × 16 m | (0, 24) → x ∈ [−4, 4], z ∈ [16, 32] | 128 m² |
| **Suelo total** | — | — | **2.592 m²** |
| Caja envolvente (ancho × largo total) | 56 × 60 m | z de −28 a 32 | 3.360 m² de envolvente |
| Superficie navegable (navmesh) | 55 × 43 m + 7 × 16 m | rects de `_navmesh()` | 2.365 + 112 = **2.477 m²** |
| Altura de muros perimetrales | 12 m | — | — |

**Subdivisión interior (medida en el builder del 001; la cáscara es la misma en los 18):** no son salas cerradas independientes — es **un salón abierto** dividido por una columnata en z = −16 (pilares con huecos, dos puertas de persecución y dos ventanas saltables), más el corredor de entrada:

| Espacio | Tamaño | Superficie |
|---|---|---|
| Salón principal (al sur de la columnata, z de −16 a 16) — **la sala mayor** | 56 × 32 m | 1.792 m² |
| Cámara norte (al norte de la columnata, z de −28 a −16) | 56 × 12 m | 672 m² |
| Corredor de entrada | 8 × 16 m | 128 m² |

Las «zonas A–G» de las que habla el diseño son **zonas dentro del salón abierto**, no salas con muros propios: los únicos muros interiores son la columnata y las columnas del salón (verificable en `tools/build_level.gd`, líneas 482–502: muros perimetrales, columnas y columnata; no hay tabiques de salas).

### Tabla por bloque

Las medidas son **las mismas en los 18** — lo que cambia de bloque en bloque son los sistemas, nodos, enemigos y props, no la planta. La columna «Fuente» da el builder y las líneas exactas de las dos losas:

| Bloque | Nombre (GDD §5) | Salón | Suelo total | Navegable | Fuente (builder, líneas de las losas) |
|---|---|---|---|---|---|
| 001 | THE UNDERGROUND | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level.gd:477-478` |
| 002 | THE FLOODGATES | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_02.gd:510-511` |
| 003 | THE PAPER ARCHIVES | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_03.gd:560-561` |
| 004 | THE ASCENT | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_04.gd:525-526` |
| 005 | THE NETWORK | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_05.gd:526-527` |
| 006 | THE PACKET HALL | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_06.gd:612-613` |
| 007 | THE WIRETAP | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_07.gd:587-588` |
| 008 | THE UPLINK | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_08.gd:617-618` |
| 009 | MONETARY CONTROL | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_09.gd:657-658` |
| 010 | THE SETTLEMENT VAULT | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_10.gd:600-601` |
| 011 | THE TRADING FLOOR | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_11.gd:574-575` |
| 012 | THE BOARDROOM | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_12.gd:653-654` |
| 013 | THE FREEZE | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_13.gd:573-574` |
| 014 | THE CORE | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_14.gd:598-599` |
| 015 | THE LEDGER | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_15.gd:665-666` |
| 016 | PROOF OF WORK | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_16.gd:574-575` |
| 017 | THE MIRROR VAULT | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_17.gd:576-577` |
| 018 | THE DECISION CHAMBER | 56 × 44 m | 2.592 m² | 2.477 m² | `tools/build_level_18.gd:759-760` |

Fuentes complementarias: rectángulos del navmesh en `tools/build_level.gd:414-417` (`_navmesh()`), idénticos en los 18 builders; muros perimetrales y columnata en `tools/build_level.gd:482-502` y, como muestra de que la cáscara se repite, en `tools/build_level_18.gd:761-769`.

### Lo que NO se puede medir sin ambigüedad (honestidad de medición)

1. **Superficie útil neta por bloque** (descontando racks, maquinaria, mesas de loop y props): los props varían por bloque y no existe en los builders una definición de «superficie útil»; dar una cifra por bloque sería inventarla. Se reportan la losa (exacta) y el navegable del navmesh (exacto según sus rects).
2. **«Salas» en 002–018:** la cáscara es idéntica, pero el mobiliario y los sistemas propios de cada bloque reparten el salón de forma distinta en la práctica. Sin una definición de sala por bloque en los builders, solo el 001 (zonas A–G documentadas en su propio builder) admite la subdivisión de la tabla anterior; para los demás se afirma la huella, no una subdivisión sala a sala.
3. La auditoría del 2026-12-18 ya advirtió que el navmesh es una **rejilla plana sin tallar paredes** (`INFORME-AUDITORIA-2026-12-18.md`, sistema 22): los 2.477 m² «navegables» son el rectángulo declarado, no el espacio libre real entre obstáculos.

---

## B) REFERENCIA — TAMAÑO DE LOS MAPAS DE DEAD BY DAYLIGHT

**Advertencia de fuente, expresa:** Behaviour Interactive **no publica medidas oficiales** de sus mapas. Todas las cifras son **mediciones de la comunidad** (la Wiki de Dead by Daylight, mantenida por fans, las midió a mano). Son la mejor referencia comparable que existe, pero deben leerse como **rango**, no como número oficial exacto.

**La unidad:** la Wiki mide en «square tiles» (sqT), donde **1 sqT = un cuadrado de 8 × 8 m = 64 m²** (la longitud de un segmento de muro exterior, poste a poste, es exactamente 8 m y no cambia entre iteraciones del mapa). La cifra de la Wiki es la **superficie que cubre el mapa** según sus muros exteriores, sin descontar las estructuras interiores — es decir, comparable a nuestra «caja envolvente / losa», no a un neto de suelo libre.

| Referencia DbD | sqT | En metros cuadrados |
|---|---|---|
| Mapa más pequeño (Treatment Theatre) | 98 sqT | 6.272 m² |
| Segundo más pequeño (Midwich Elementary School) | 113,5 sqT | 7.264 m² |
| **Mapa promedio** | **143 sqT** | **9.149 m²** |
| Mapas grandes 1v4 (Shelter Woods, Azarov's Resting Place) | 176 sqT | 11.264 m² |
| El mayor con medición clásica (Mother's Dwelling) | 188 sqT | 12.032 m² |
| Versión 2v8 de Mother's Dwelling | 200 sqT | 12.800 m² |

Fuentes:
- Dead by Daylight Wiki — «The Trial Grounds / Realms», sección *Map Sizes* (metodología, el tile de 8 × 8 m, promedio de 143 sqT / 9.149 m², mayor y menor; declara expresamente que no hay mediciones oficiales y que las suyas son manuales): https://deadbydaylight.fandom.com/wiki/Realms
- TimeSaver — «DBD Maps List» (recoge la misma medición de la Wiki: 1 sqT = 8 × 8 m; Treatment Theatre 98 sqT = 6.272 m²; Midwich 113,5 sqT; Shelter Woods y Azarov's 176 sqT; Mother's Dwelling 2v8 = 200 sqT = 12.800 m²): https://timesaver.gg/blog/dbd-maps-list-all-maps-realms
- Vintage Is The New Old — «How big is each DBD Map?» (espejo secundario de los datos de la Wiki; da un promedio ligeramente distinto, 145 sqT = 9.282 m², y Mother's Dwelling en 188 sqT — de ahí que el promedio se cite como rango 9.149–9.282 m²): https://www.vintageisthenewold.com/faq/how-big-is-each-dbd-map

**Conversión a nuestra escala:** nuestro bloque tiene 2.592 m² de losa = **40,5 sqT** (y 52,5 sqT si se usa la caja envolvente de 56 × 60 m, el criterio más parecido al de la Wiki). El objetivo de Sr. Stone — «un poco más grande que un mapa de Dead by Daylight» — leído contra el promedio DbD significa una superficie objetivo del orden de **9.600–10.200 m² (≈ 150–160 sqT)**; leído contra el mapa DbD **más pequeño**, ≈ **6.600 m² (≈ 103 sqT)**. En cualquiera de las dos lecturas, el objetivo es entre **2,5 y 3,9 veces** nuestra superficie actual.

---

## C) VEREDICTO POR BLOQUE

### La vara de medir

- **Ocupación de diseño (máximo DECIDIDO por Sr. Stone, §F):** hasta **5 jugadores + el killer + el Banco Central (sistema y cuerpo físico) + secuaces puntuales** (drones Scout/Hunter/Guardian, robots, piezas-zombie según el killer). En el peor caso razonable conviven en el mapa **9–11 entidades móviles**.
- **Densidad resultante hoy:** 2.477 m² navegables ÷ 9–11 entidades ≈ **225–275 m² por entidad**. En Dead by Daylight: 5 entidades (4 supervivientes + 1 killer) en ~9.149 m² ≈ **1.830 m² por entidad**. Nuestra densidad de ocupación es del orden de **7 veces** la de DbD: el killer y el Banco están siempre «al lado», y no hay espacio para que 5 jugadores se repartan el mapa sin pisarse las rutas de persecución.
- **Objetivo:** superficie tipo DbD (rango de la §B), «espacioso, no abismal».

### Veredicto

| Bloques | Huella | Veredicto |
|---|---|---|
| **001–018 (los 18, sin excepción)** | 56 × 44 m + corredor; 2.592 m² de suelo; 40,5 sqT | **QUEDAN CORTOS** frente al objetivo: son el 28 % del DbD promedio (143 sqT) y el 41 % del DbD más pequeño (98 sqT). |
| Ninguno | — | **Ningún bloque cumple** el «un poco más grande que DbD» y **ninguno sobra**. |

El veredicto es uniforme porque la planta es uniforme: no hay un bloque «grande» y otro «pequeño» — hay **una sola planta repetida 18 veces** con sistemas distintos encima. Como mapas de 1 jugador con el Banco y 2 drones (la ocupación para la que se construyeron) funcionan y están validados; como mapas para 5 jugadores + killer + secuaces con respiro tipo DbD, la superficie no alcanza.

**Matiz que no cambia el veredicto pero sí su lectura:** los mapas de DbD son exteriores (o interiores de pasillos largos) con mucho tránsito vacío entre tiles; nuestro salón es un único espacio continuo de juego. Aun contando solo la envolvente (52,5 sqT, el criterio de la Wiki), seguimos a la mitad del DbD más pequeño. Corto es corto.

### Qué implicaría ampliar los cortos SIN tocar el esqueleto funcional

El esqueleto validado — posiciones relativas de nodos, escondites, puertas y ventanas de persecución, rutas del Protocol Loop, temporizadores — vive **dentro** del salón de 56 × 44 m y está protegido por la red de seguridad (suite + huella dorada + prioridad). Ampliar sin tocarlo significa **crecer la cáscara alrededor del núcleo**, no estirar el núcleo:

1. **Anillo perimetral:** añadir una corona de salas y pasillos **fuera** del perímetro actual (más allá de los muros de ±28,5 / z = 16,5), conectada al salón por nuevas aberturas. El salón queda como corazón del mapa con todo en su sitio; el anillo aporta la superficie que falta (objetivo orientativo: llevar la losa total al rango 6.600–10.000 m² según la lectura del objetivo que confirme Sr. Stone). La entrada/spawn y la recepción se pueden mover al anillo sin tocar el núcleo.
2. **Lo que NO se mueve:** ninguna posición de nodo, escondite, puerta de persecución ni ruta validada cambia dentro del salón; la huella dorada (que captura textos y estados, no la cáscara nueva) y la suite deben seguir en verde tras la ampliación — esa es la comprobación de que el esqueleto quedó intacto.
3. **Costes y riesgos a vigilar (sin rediseñar nada aquí):**
   - **Navmesh:** hoy es una rejilla plana sobre dos rectángulos (problema ya registrado en la auditoría). Un anillo exige rehacer la malla con las paredes talladas — trabajo que la Fase 1.5 (Tarea 5) ya tiene en su órbita; ampliar antes de cerrar eso sería construir sobre la malla vieja.
   - **Rendimiento:** el presupuesto de la Directiva (Alienware de entrada: 60 FPS promedio, mínimos ≥ 45, VRAM ≤ 5,5 GB, RAM ≤ 8 GB) se defiende manteniendo la **densidad** de props/luces por m², no el total: más superficie con la misma densidad es asumible; más superficie *y* más densidad, no.
   - **Threat Director y patrullas:** las rutas de patrulla y los puntos de espera están pensados para 56 × 44 m; el anillo añade territorio que el sistema debe aprender a vigilar (la API de registro por nivel ya existe desde la Tarea 3). Es ajuste de parámetros, no rediseño del esqueleto jugable.
   - **Tiempos de recorrido:** con 2,5–3,9× de superficie, los temporizadores de nodo y los tiempos de las oleadas deben revalidarse jugando — la regla de la Directiva manda evidencia en el motor, no papel.

**Conclusión de la sección:** la ampliación es viable sin tocar el esqueleto si se hace como **cáscara nueva alrededor del núcleo validado**, y es trabajo de la fase de producción (después de los cimientos), no de este informe.

---

## D) FRANKENSTEIN — PROPUESTA DE DIFICULTAD DE CONSTRUCCIÓN

> **PROPUESTA — pendiente de aprobación de Sr. Stone. Nada de esto es diseño vigente.** El diseño vigente (GDD §3J y §5) dice: 5 componentes (bobina de cobre, placa electrónica, estructura de madera, cables y conectores, piezas industriales), los primeros aparecen en el 010, hay un taller completo en el 013 donde FRANKENSTEIN «puede ensamblarse si se reunieron sus componentes», mejoras en el 017, y el combustible es SCRAP FUEL procesado desde basura en estaciones. Lo que sigue pone **números** a esa dificultad, como pidió Sr. Stone («no debe de ser muy fácil hacerlo»).

### Parámetros propuestos

**Componentes — los 5, todos obligatorios, repartidos en 3 bloques:**

| Componente | Dónde (propuesta) | Custodia (propuesta) |
|---|---|---|
| Bobina de cobre | 010 THE SETTLEMENT VAULT (como ya dice el GDD) | Zona de nodo con dron Guardian |
| Placa electrónica | 010 THE SETTLEMENT VAULT (como ya dice el GDD) | Zona de nodo con dron Guardian |
| Estructura de madera | 011 THE TRADING FLOOR | Entre el caos sonoro del piso (recogerla hace ruido) |
| Cables y conectores | 012 THE BOARDROOM | Zona de secuaces en pareja |
| Piezas industriales | 012 THE BOARDROOM | Zona de secuaces en pareja; es además la pieza de las mejoras futuras |

- Recoger cada componente: interacción sostenida de **5 segundos** con un pulso de ruido al completarla (el sistema registra que algo se movió).
- Sin los 5 no hay ensamblaje: no existen versiones «a medias» del arma. El jugador que llega al 013 sin las 5 piezas tiene el taller delante y las manos vacías — la campaña le ha dado 3 bloques para reunirlas.

**Ensamblaje — solo en el taller completo (013, como ya dice el GDD):**

- **3 fases de 20 segundos cada una (60 segundos totales de trabajo expuesto):** (1) estructura + placa, (2) bobina + cables, (3) calibración y primera carga.
- Cada fase completada **se conserva** si el jugador huye o es interrumpido; la fase en curso se pierde. Volver al taller reanuda donde quedó.
- Cada fase emite **pulsos de ruido periódicos** (herramienta, chispazos) que alimentan al Threat Director: construir en el 013 — el bloque de las oleadas de bloqueo por sectores — es anunciar dónde estás, una y otra vez, durante un minuto acumulado.

**SCRAP FUEL — el combustible también cuesta:**

- Recolección: pilas de basura repartidas por los bloques (ya existen en el diseño como recurso).
- Procesamiento: **3 pilas de basura → 1 unidad de SCRAP FUEL**, en la estación de procesamiento, **15 segundos por unidad** con ruido continuo de máquina.
- Consumo (coherente con el GDD §3J: «cuantos más objetivos conectes, mayor consumo»): **1 unidad por objetivo conectado** en cada descarga encadenada (1–3 objetivos = 1–3 unidades).
- Capacidad de carga propuesta: **4 unidades**. Con el depósito lleno, el jugador elige entre dos descargas triples o cuatro simples — nunca le sobra.

**El riesgo, en una frase:** construir FRANKENSTEIN exige reunir 5 piezas custodiadas a lo largo de 3 bloques, quedarse quieto y ruidoso ~60 segundos en el taller del 013 y otros 15 segundos por cada unidad de combustible — todo ello con el Banco cazando y el Director aprendiendo que el taller es un punto caliente. Es un logro de campaña, no un trámite de nivel.

---

## E) PEACEMAKER Y GHOST — PROPUESTA DE OBTENCIÓN

> **PROPUESTA — la decisión es de Sr. Stone.** El diseño vigente (GDD §3J, reglas del arsenal, y §5) las define como armas que **se encuentran**: la GHOST en el Bloque 008 y la PEACEMAKER en el Bloque 011.

### Las dos opciones

| | **A. Se encuentran (diseño vigente)** | **B. El jugador ya entra con ellas** |
|---|---|---|
| Inicio de campaña | El infiltrado entra **sin armas de fuego**: sigilo, EMP, escondites | El infiltrado entra armado desde el Bloque 001 |
| Hitos | La GHOST (008) **abre** el combate silencioso a mitad de campaña; la PEACEMAKER (011) abre la opción desesperada en el Acto III | No hay hitos de arsenal: todo el arsenal de fuego existe desde el minuto uno |
| Ruido como recurso | El ruido extremo de la PEACEMAKER solo existe cuando el diseño ya enseñó a temerlo (Actos I–II son de sigilo puro) | El «botón de pánico» existe desde el 001: cada apuro temprano invita a resolverlo a escopetazos, y el sistema de ruido pierde su valor de lección |
| FRANKENSTEIN | Su construcción (§D) es **el** logro de arsenal de la campaña | Dos armas de fuego previas devalúan el logro: ¿para qué construir durante 3 bloques si ya disparas desde el primero? |
| En cooperativo | Las armas encontradas son **únicas y disputadas** por el grupo (como FRANKENSTEIN, que la porta un jugador — GDD §7): quién la lleva es una decisión de equipo | Cada jugador armado desde el inicio aplana esa capa de decisiones |
| Tensión | Los bloques 001–007 están diseñados y validados como sigilo sin armas de fuego; su tensión depende de ello | Habría que reequilibrar la primera mitad de la campaña entera |

### Recomendación: **la opción A — se encuentran, como ya dice el GDD**

Por tres razones de diseño:

1. **Progresión:** la campaña tiene dos «puertas de arsenal» colocadas con intención — la GHOST en el 008 cierra el Acto II abriendo el combate silencioso, y la PEACEMAKER en el 011 abre el Acto III con la herramienta desesperada. Entrar con ellas borra las dos puertas y deja los Actos I–II sin su arco de «aprender a sobrevivir sin disparar» (objetivo declarado del Acto I en el GDD §5).
2. **El ruido es un recurso que se aprende:** el sistema de ruido y el Threat Director enseñan por contraste — primero el silencio vale oro porque no hay alternativa; cuando la PEACEMAKER aparece, su ruido «extremadamente alto» (GDD §3J) se entiende como precio, no como defecto. Sin esa escuela previa, disparar es gratis mentalmente.
3. **FRANKENSTEIN manda:** el arma construida debe ser el techo del arsenal («la más poderosa», GDD §3J). Dos armas de fuego regaladas al inicio le quitan el trono antes de construirla.

*Nota de implementación (sin tocar código): la GHOST ya existe en el código de los bloques 008/009 en su forma «encontrada» — la opción A no exige deshacer nada; la opción B sí.*

---

## F) NÚMERO DE JUGADORES — DECIDIDO POR SR. STONE: MÁXIMO 5

- El **diseño anterior** decía cooperativo de **1 a 4 jugadores** (GDD §7, «Cooperativo 1–4 jugadores (diseño confirmado, 2026-12-17)»; también la tabla de identidad del GDD: «Cooperativo online 1–4 jugadores»).
- El **dictado de hoy** (2026-12-19 11:42 AST) dijo «es de 1 jugador **hasta 5 jugadores** más hay killer», y Sr. Stone lo **DECIDIÓ expresamente hoy, 2026-12-19 11:46 AST**: **el máximo es de 5 JUGADORES — cooperativo 1–5, más el killer y sus secuaces.** Ya no es un punto pendiente de confirmación.
- **Este informe dimensiona y juzga con ese máximo confirmado: 5 jugadores + killer + Banco + secuaces** (así se calculó la ocupación de la §C).
- **Consecuencias documentales que quedan anotadas (no ejecutadas en este informe):** el GDD §7 y la tabla de identidad deben corregirse con una nota fechada que sustituya el «1–4» por «1–5», y el escalado que el §7 describe «para 4» (respuesta del Threat Director, temporizadores, rescates, presión de los killers) debe revisarse para 5 jugadores cuando se armonice el GDD. La regla madre del §7 no cambia: el jugador en solitario puede completarlo todo.

---

## RESUMEN PARA LA DECISIÓN

1. **Dimensiones:** los 18 bloques miden lo mismo — 2.592 m² de suelo (40,5 sqT) — y quedan **cortos** frente a «un poco más grande que Dead by Daylight» (promedio DbD: 9.149 m² / 143 sqT, medido por la comunidad; no hay cifras oficiales). Ampliar es posible **sin tocar el esqueleto**: cáscara nueva (anillo perimetral) alrededor del salón validado, en la fase de producción.
2. **FRANKENSTEIN (propuesta):** 5 componentes obligatorios repartidos entre el 010 y el 012, ensamblaje en 3 fases × 20 s en el taller del 013, SCRAP FUEL a 3 pilas → 1 unidad con 15 s de procesado ruidoso, consumo de 1 unidad por objetivo conectado.
3. **PEACEMAKER y GHOST (propuesta):** mantenerlas **encontradas** (GHOST 008, PEACEMAKER 011), como ya dice el GDD.
4. **Jugadores — DECIDIDO (2026-12-19 11:46 AST):** cooperativo **1–5 jugadores**, más el killer y sus secuaces. Este informe dimensionó con ese máximo; queda anotada la corrección pendiente del GDD §7 (de «1–4» a «1–5») para cuando se armonice el documento.
