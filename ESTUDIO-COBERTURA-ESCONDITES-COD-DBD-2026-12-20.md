# ESTUDIO — COBERTURA, ESCONDITES Y AMBIENTE: EL «SWEET SPOT» DE CoD Y DbD APLICADO AL BLOQUE 001

**Fecha:** 2026-12-20 · **Orden:** Sr. Stone, 2026-12-20 19:07–19:08 AST («investiga cómo Call of Duty y Dead by Daylight acomodan sus mapas en cuanto a elementos para esconderse del killer o para cubrirse y disparar, busca el sweet spot y que hasta el Bloque 1 tenga unos mínimos; y también el ambiente mismo de sus mapas»).
**Naturaleza:** estudio y propuesta. No construye nada ni modifica el juego.
**Alcance:** Parte 1 — cómo lo hacen DbD y CoD (cobertura, escondites, loops). Parte 2 — medición del Bloque 001 construido y tabla de mínimos. Parte 3 — ambiente y legibilidad en ambos juegos, y mínimos de ambiente para un banco interior.

**Etiquetas de origen usadas en todo el estudio:**
- **FUENTE** = dato con cita externa (URL al final de cada apartado) o dato oficial ya verificado en el estudio interno `ESTUDIO-DEAD-BY-DAYLIGHT-2026-12-19.md` (que cita notas de parche y la wiki oficial).
- **MEDICIÓN 001** = medido por Jarvis sobre el nivel construido (método declarado en la Parte 2).
- **SÍNTESIS** = rango o mínimo propuesto por Jarvis a partir de las fuentes; no es un dato de ningún juego.

---

# PARTE 1 — CÓMO LO HACEN ELLOS

## 1.1 Dead by Daylight — el mapa como presupuesto de recursos de persecución

### Tamaño y gramática de tiles (FUENTE)

- Los mapas se componen de **tiles** (piezas) de **16×16 m, 16×32 m y 32×32 m**; el segmento de muro fronterizo mide exactamente **8 m**, y la wiki oficial mide cada mapa en «square tiles» (sqT) de 8×8 m = 64 m² (wiki oficial, fichas de mapa).
- Tamaño medio de mapa ≈ **145 sqT ≈ 9.282 m²**. Ejemplos de la wiki oficial: *Greenville Square* 160 sqT = **10.240 m²**; *The Shattered Square* 144 sqT = **9.216 m²**; *Coal Tower* 132–136 sqT = 8.448–8.704 m²; *Midwich* (interior, dos pisos) 113,5 sqT = 7.264 m²; el más pequeño, *Treatment Theatre*, 98 sqT.
- Behaviour **recorta** mapas cuando la telemetría dice que correr sale demasiado barato: *The Shattered Square* bajó de 168 a 144 sqT (parche 7.3.0) y *Lampkin Lane* de 168 a 132 sqT. El tamaño es una variable de balance, no un capricho.

### Pallets: cantidad, distancia mínima y precio en segundos (FUENTE)

- **Distancia mínima de aparición entre pallets: 14 / 16 / 18 / 20 m según el mapa**, con un **mínimo global de 8 pallets** por mapa. Historia oficial de la cifra: 8 m en origen → 10 m (1.9.0) → 14–20 m (2.3.0). (Notas de parche recogidas en la wiki; verificado en el estudio interno.)
- **Conteos reales por mapa** (conteos de comunidad, discusión de Steam sobre densidad actual): la mayoría de mapas cae entre **14 y 24 pallets** — *Garden of Joy* 14, *Toba Landing* 15, *Nostromo* 16, *Dead Dawg Saloon* 17, *Forgotten Ruins* 18–19, *Greenville Square* 19, *Eyrie of Crows* 19, *The Shattered Square* 21, *Hawkins Underground* 21, *Raccoon City* 23, *Midwich* 23. La media práctica se mueve en **≈18–19 pallets por ~9.300 m² → 1 pallet cada ≈490–520 m²**.
- Cada mapa define en sus datos **mínimos y máximos** de recursos (ejemplo datamineado: pallets entre 8 y 20): la densidad está **acotada por diseño**, el generador sortea dentro de la banda.
- **Romper un pallet cuesta 2,34 s al killer** (3 s → 2,6 s → 2,34 s en la historia de parches): el pallet es un recurso que convierte la velocidad del perseguidor en **segundos comprados**, y su precio se expresa en tiempo.
- **Pallet «seguro» vs «de relleno»** (terminología de comunidad, sostenida por el estudio interno): seguro = tirarlo garantiza distancia porque el killer debe romperlo o dar un rodeo largo; de relleno/inseguro = el killer lo cruza o lo rodea tan rápido que tirarlo apenas compra tiempo. La distancia mínima entre pallets existe para que dos pallets cercanos no se encadenen en un loop sin coste. El parche 7.3.2 lo dice con palabras de Behaviour: «aumentado el número máximo de pallets **para evitar grandes áreas sin ningún pallet**» — el suelo del sistema es que **no existan desiertos de recursos**.
- **Densidad 2025 (parches 9.3.x):** Behaviour subió la densidad, se pasó en una dirección, corrigió, y la 9.3.2 quedó como punto medio, con nota pública de seguir monitorizando hasta encontrar el «punto dulce» para ambos roles. Lección: el sweet spot no se calcula una vez — **se calibra con telemetría, iterando**.

### Ventanas: el recurso reutilizable con presupuesto (FUENTE)

- **Conteos por mapa** (misma fuente de comunidad): entre **5 y 14 ventanas** por mapa — *Fallen Refuge* 5, *Nostromo* 6, *Midwich* 8, *Greenville* 9, *Dead Dawg* 10, *Raccoon City* 10, *Shattered Square* 11, *Eyrie of Crows* 11, *Hawkins* 12, *Ormond Lake Mine* 12, *Garden of Joy* 14. Media ≈ **9–10 ventanas por mapa**.
- **Entity Window Blocker (oficial, desde 1.1.2):** si un superviviente salta **la misma ventana 3 veces en una misma persecución**, la Entidad la bloquea **30 s solo para él**. La ventana es reutilizable pero con presupuesto por persecución: el abuso se paga, la ventana no desaparece para los demás.
- Velocidades de salto (oficial): el superviviente salta en 0,5/0,9/1,5 s según el tipo de salto; el killer tarda **1,7 s** — la ventana funciona porque cruzarla le cuesta al perseguidor más del doble que al perseguido en el salto rápido.
- Una ventana solo es recurso si **obliga al killer a rodear o a pagar el salto**: ventana con rodeo corto = decoración.

### Estructuras tipo: el loop viene empaquetado (FUENTE)

Las guías de comunidad que catalogan los tiles (con clave de color: muro alto / muro bajo / pallet / ventana / casillero) muestran que DbD no coloca recursos sueltos: los **empaqueta en estructuras** con composición casi fija:

| Estructura | Composición típica | Papel |
|---|---|---|
| **Killer Shack** (ancla de casi todo mapa) | 1 pallet garantizado, 1 ventana, **2 casilleros** | El loop más fuerte y el refugio de referencia del mapa |
| **Jungle gym** (Long/Short Wall) | 1 pallet, 1 ventana, 1 casillero | Loop estándar de fuerza media |
| **LT Wall** (muros en L y T) | 0 pallets, **2 ventanas**, 1 casillero | Loop fuerte sin consumible: se sostiene saltando |
| **4-Lane Walls** | 1 ventana + 1 pallet en lados opuestos | Loop equilibrado |
| **Pallet gym** | 1 pallet, 0 ventanas | Tile débil: muerto cuando el pallet cae |
| **Double Window gym** | 2 ventanas, 0 pallets | Loop de habilidad, sin consumible |
| **Maze tiles** | Muros altos, pallet + ventana, a menudo casilleros y generador | Los loops más fuertes; rompen línea de visión con muro alto |

**La lección estructural:** cada estructura de loop lleva **su propio refugio** (casillero) y **su propio cortador** (pallet y/o ventana). Esconderse y correr son dos lecturas del mismo espacio, no dos sistemas separados. Y los tipos se clasifican por **qué recurso consumen**: pallet = consumible único; ventana = reutilizable con presupuesto; casillero = refugio con riesgo (el killer puede abrirlo).

### Casilleros: distribución por racimos, no totales oficiales (FUENTE)

- Behaviour no publica un total de casilleros por mapa. Lo que la wiki oficial sí documenta es la **distribución por racimos junto a las estructuras**: el **Sótano** de todo mapa contiene **6 casilleros**; la cabaña lleva 2; cada gym/LT lleva 1; los edificios principales acumulan: el Matadero de *Rancid Abattoir* contiene **7**, el Gathering Hall de *Shattered Square* **6**, el Teatro de *Greenville* **6**, el almacén de *Coal Tower* 3 solo en su planta baja.
- Estimación de comunidad coherente con esos racimos: un mapa medio suma **del orden de 24–40 casilleros** incluyendo el sótano (SÍNTESIS a partir de los racimos documentados: 6 del sótano + 2 de la cabaña + 1 por gym/LT de los ~10–14 tiles con estructura + racimos de edificio principal). Densidad resultante: **≈1 casillero cada 230–390 m²**.
- Regla de colocación observable: el casillero vive **donde vive el loop**; un casillero en un rincón muerto no se usa nunca.

### Longitud de loop y línea de visión (FUENTE + SÍNTESIS)

- Un tile de loop mide 16×16 m (o 16×32): rodearlo por su perímetro útil da vueltas de **≈35–55 m**. A 4,0 m/s del superviviente frente a 4,6 m/s del killer base, una vuelta dura **≈9–14 s** — justo por debajo del primer escalón de Bloodlust (15 s, oficial): el loop estándar está dimensionado para que la persecución se decida por decisiones (tirar el pallet, saltar la ventana, cambiar de tile) antes de que el reloj la decida.
- **Encadenado:** la fuerza de un mapa no es el loop aislado sino la **cadena**: al gastar un tile, el siguiente recurso debe estar a una distancia alcanzable antes de que el killer recupere lo perdido. Con pallets a 14–20 m mínimos y tiles de 16 m, el siguiente recurso suele estar a **16–32 m** del anterior.
- **Muros altos vs muros bajos:** la clave de lectura de la comunidad distingue muro alto (rompe la línea de visión por completo: el loop se juega a ciegas, con *check spots*) y muro bajo (el killer a distancia puede disparar por encima; el superviviente se agacha para romper la vista). El loop «seguro» combina muro alto con dos salidas; el loop con solo muros bajos es un loop de distancia, no de ocultación.
- **Lo que hace «de relleno» a una zona:** recursos sin estructura (un pallet solo en campo abierto), loops sin segunda salida, y desiertos sin ningún recurso — los tres fallos que los parches de densidad (7.3.2, 9.3.x) corrigen explícitamente.

**Fuentes Parte 1.1:**
- Wiki oficial DbD — Greenville Square (160 sqT / 10.240 m²): https://deadbydaylight.fandom.com/wiki/Greenville_Square
- Wiki oficial DbD — The Shattered Square (144 sqT / 9.216 m²; parche 7.3.2): https://deadbydaylight.fandom.com/wiki/The_Shattered_Square
- Wiki oficial DbD — Basement (6 casilleros): https://deadbydaylight.fandom.com/wiki/Basement
- Wiki oficial DbD — Lockers: https://deadbydaylight.fandom.com/wiki/Lockers
- Wiki oficial DbD — Coal Tower (casilleros del almacén): https://deadbydaylight.fandom.com/wiki/Coal_Tower
- Wiki oficial DbD — Rancid Abattoir (7 casilleros del matadero): https://deadbydaylight.fandom.com/wiki/Rancid_Abattoir
- Tamaños de mapa y tiles (medición de comunidad): https://www.vintageisthenewold.com/faq/how-big-is-each-dbd-map
- Conteos de pallets y ventanas por mapa (comunidad): https://steamcommunity.com/app/381210/discussions/0/563674159937625490/?ctp=2
- Guía de looping — tiles, cabaña, muros altos/bajos (comunidad): https://steamcommunity.com/sharedfiles/filedetails/?id=3853189270
- Catálogo de tiles y gyms (comunidad): https://steamcommunity.com/sharedfiles/filedetails/?id=2904838739
- Mecánicas de pallets y rework 9.3.x: https://game.antewise.com/guides/dbd-map-mechanics-guide/
- Datos oficiales de parches (distancias de pallet, rotura 2,34 s, Window Blocker, Bloodlust) ya verificados en el estudio interno del proyecto: `ESTUDIO-DEAD-BY-DAYLIGHT-2026-12-19.md`.

## 1.2 Call of Duty — carriles, cobertura espejo y el contrato distancia/TTK

CoD no es un juego de persecución: es un juego de **tiroteos entre coberturas**. Lo que traslada al Bloque 001 no es su multijugador, es su **gramática de cobertura**: cómo se reparte, a qué altura, a qué distancia y con qué simetría.

### Los tres carriles y la posición de poder contestada (FUENTE)

- Filosofía Treyarch, en palabras de su director de diseño Matt Scronce: **tres carriles** (dos laterales y uno central) que conectan los extremos del mapa; «**cada carril necesita un propósito**»; si un carril tiene una **posición de poder** (un edificio que domina), «lo más probable es que quieras una **posición de poder opuesta**» que la conteste; y la cobertura va **espejada por parejas**: «si yo puedo apostarme en esta cobertura, lo más probable es que quieras que el jugador contrario tenga **otra cobertura enfrente**, para que haya un enfrentamiento frontal en condiciones».
- David Vonderhaar (director de diseño de estudio, Treyarch), citado por la prensa especializada: al empezar, el jugador debe entender de inmediato que se navega «por aquí, por aquí y por aquí» — **nunca más de tres decisiones** de ruta en la cabeza.
- La productora Brittany Pirello (BO7): «definición clara de carriles, buena claridad de rutas y **controlar las líneas de visión**» como pilares declarados del regreso al tres carriles.

### Alturas de cobertura: el estándar medido (FUENTE)

El documento de estándares de gameplay de CoD4 (wiki de modding/mapping de la comunidad, que recoge los estándares de Infinity Ward de la era CoD2/CoD4) fija la gramática en unidades del motor (1 unidad = 0,0254 m):

| Elemento | Unidades | Metros |
|---|---|---|
| Jugador de pie / agachado | 72 / 36 | 1,83 / 0,91 m |
| **Cobertura de pie** (cubre agachado, disparas por encima) | 48 | **≈1,22 m** |
| **Cobertura agachado** (cubre tumbado/agachado bajo) | 32 | **≈0,81 m** |
| Cobertura tumbado | 16 | ≈0,41 m |
| Distancia buena de tiro SMG / rifle | 512 / 1.024 | **≈13 m / ≈26 m** |

- La **cobertura de pie de ≈1,2 m** es la pieza clave: protege el cuerpo entero del jugador agachado (0,91 m) y deja asomar cabeza y arma al incorporarse o al apuntar — es la altura que produce el **«head-glitch»**: desde tu lado ves y disparas con claridad; desde el lado contrario solo se te ve la coronilla y el arma. La comunidad lo define exactamente así: cobertura que expone «solo la parte superior de la cabeza y el arma» mientras el modelo queda casi entero oculto.
- **Mezcla deliberada de alturas:** cobertura completa (rompe la visión entera), media (cuerpo protegido, fuego por encima) y baja (solo agachado). Una guía de diseño de niveles PvP lo formula como gramática: «un mapa con solo cobertura completa produce estancamientos de asomar y esconderse; uno con solo cobertura media produce desgaste; **se mezcla a propósito**».

### Distancias de enfrentamiento y espaciamiento (FUENTE)

- El análisis técnico de balance de MW (2019) trabaja con una **distancia máxima media de enfrentamiento de ≈50 m** y explica que los diseñadores **colocan los puntos calientes del mapa en distancias elegidas** respecto a los escalones de daño de las armas — la distancia entre coberturas enfrentadas ES una decisión de balance, no de decoración.
- Guías de comunidad por mapa: los enfrentamientos típicos se concentran en **15–35 m**, con medias en torno a **≈20 m** en mapas compactos y techos prácticos de ~40 m en los compactos.
- Regla de espaciamiento en segundos (guía de diseño PvP): «la distancia entre piezas de cobertura determina la **ventana de exposición** al cruzar; esa ventana, **medida en segundos a velocidad de sprint, debe quedar bien por debajo de tu TTK** en las rutas comunes, y solo puede superarlo en atajos de alto riesgo». En CoD (sprint ≈ 6,5–7 m/s, TTK ≈ 0,2–0,5 s según arma y distancia) eso produce huecos típicos entre coberturas de **pocos metros en zona de combate** y la prohibición práctica de cruces largos sin cobertura intermedia.
- **Líneas de visión largas:** el fallo clásico no es que existan, es que sean **inevitables**. La receta: romperlas con geometría, cambios de elevación u obstrucciones que bloquean la vista pero no el movimiento; que los ángulos largos sean **pocos y esquivables**; y que ninguna ruta obligada fuerce un cruce abierto de 50 m sin cobertura ni alternativa.

**Fuentes Parte 1.2:**
- Treyarch sobre BO7 — «Every Lane Needs a Purpose» (Scronce/Miller): https://codmwstore.com/every-lane-needs-a-purpose-how-treyarch-crafts-multiplayer-maps-for-black-ops-7/ · versión Xbox Wire: https://news.xbox.com/en-us/2025/10/27/how-treyarch-crafts-multiplayer-maps-call-of-duty-black-ops-7/
- Profesionales sobre qué hace grande a un mapa CoD (Vonderhaar, tres decisiones): https://www.gamesradar.com/how-to-build-a-great-call-of-duty-multiplayer-map-according-to-the-players-that-know-the-game-best/
- Tres carriles y control de líneas de visión (Pirello): https://www.polygon.com/black-ops-7-bo7-call-of-duty-map-design-philosophy/
- Estándares de gameplay CoD4 (alturas de cobertura y distancias en unidades): https://wiki.zeroy.com/index.php?title=Call_of_Duty_4:_Gameplay_standards&diff=15872
- Análisis de balance MW2019 (distancia máxima media ≈50 m, puntos calientes): https://www.juncewang.com/post/call-of-duty-modern-warfare-2019-theoretical-analysis-of-weapon-stats-balance
- Gramática de cobertura PvP (alturas, espaciamiento en segundos, líneas inevitables): https://gamedesign.gg/articles/map-design-for-pvp/
- Fundamentos de FPS: líneas de visión, cobertura y flujo: https://paxl.co/blog/fps-level-design-sightlines-cover

## 1.3 El sweet spot — rangos defendibles (SÍNTESIS sobre las fuentes)

| Variable | Rango sweet spot | De dónde sale |
|---|---|---|
| Tamaño de mapa de persecución | 8.500–10.500 m² | DbD: media 9.282 m²; extremos sanos 8.448–10.496 m² (FUENTE) |
| Recurso consumible de persecución (tipo pallet) | 14–24 por mapa; **distancia mínima entre ellos 14–20 m**; ≈1 cada 490–520 m² | DbD oficial + conteos (FUENTE) |
| Recurso reutilizable (tipo ventana) | 5–14 por mapa; presupuesto de abuso: 3 usos/persecución → bloqueo 30 s | DbD (FUENTE) |
| Refugio duro (tipo casillero) | Racimos junto a los loops; ≈1 cada 230–390 m²; **ninguna zona de objetivos sin refugio en la zona o la adyacente** | DbD wiki + síntesis de racimos (FUENTE/SÍNTESIS) |
| Escondite/refugio total (todas las clases) | ≈1 cada 230–450 m² en el área jugable | SÍNTESIS DbD |
| Siguiente recurso alcanzable desde un loop | 16–32 m (un tile, tile y medio) | DbD: tiles de 16 m + distancia mínima de pallet (SÍNTESIS) |
| Vuelta de loop estándar | 35–55 m (≈9–14 s a velocidad de persecución) | DbD: perímetro de tile (SÍNTESIS) |
| Precio de un cortador para el perseguidor | 2,3–3,0 s (rotura de pallet 2,34 s; puertas 3,0 s) | DbD oficial (FUENTE) |
| Tramo recto sin romper línea de visión en ruta de persecución | ≤ 32–40 m; ángulos más largos: pocos, esquivables, nunca obligados | DbD tiles + CoD (SÍNTESIS) |
| Cobertura de tiro: altura «media» (head-glitch) | ≈1,1–1,3 m (cubre agachado ~0,9 m, asoma cabeza+arma) | CoD4 estándar 48u = 1,22 m (FUENTE) |
| Cobertura baja | ≈0,8 m | CoD4 estándar 32u = 0,81 m (FUENTE) |
| Hueco entre coberturas en zona de combate | ventana de exposición a sprint **< TTK**; en persecución: hueco ≤ ~2 s a velocidad de huida (≤8 m a 4,0 m/s) entre romper-vista y romper-vista | CoD/PvP (FUENTE) traducido a persecución (SÍNTESIS) |
| Distancias de enfrentamiento con arma | grueso en 13–26 m; techo práctico ~40–50 m | CoD4/MW (FUENTE) |
| Estructura de rutas | 3 carriles legibles; toda posición de poder, contestada por otra; cobertura espejo en los frentes | CoD Treyarch (FUENTE) |
| Desiertos de recursos | **Cero**: ninguna zona amplia sin ningún recurso (corrección explícita de Behaviour, 7.3.2) | DbD oficial (FUENTE) |

---

# PARTE 2 — EL BLOQUE 001 MEDIDO CONTRA EL SWEET SPOT

## 2.1 Método de medición (declarado)

- **Posiciones:** extraídas de las fuentes del nivel construido — la escena `scenes/levels/level_01.tscn` (escondites, puertas, ventanas, spawn, extracción) y las tablas de colocación en el código de cada sistema: `CoinBagTrap.FIELD_POSITIONS_001`, `FloorSensor.ZONES_001`, `ChaseRack.RACKS_001`, `ShellCamera.CAMERAS_001`, `DuctLink.LINKS_001`, `LedgerTerminal.TERMINALS_001` (en `scripts/items/`). Son las posiciones que el juego usa, no las del papel.
- **Distancias:** euclidianas sobre la planta (x, z) entre posiciones registradas. La distancia de camino real sobre la navmesh es siempre ≥; cuando un par cruza un muro, se indica la ruta por el vano correspondiente. Es el mismo criterio con el que el diseño fijó sus cifras (rodeos verificables sobre navmesh quedan como comprobación de construcción).
- **Superficies por zona:** las del diseño construido (`DISENO-MAPA-BLOQUE-001-2026-12-19.md` §3.3–3.4): total **10.012 m²** (losa 104 × 96 m).
- **Tramos de línea de visión:** estimados sobre la geometría de la planta (muros exteriores, columnata z = −16, tabiques de zona y obstáculos registrados), como tramo recto máximo entre rupturas. No son un raycast exhaustivo: donde la cifra es un riesgo, se marca «a verificar con raycast».
- **Nota de contexto:** los drones fueron retirados del 001 por decisión de Sr. Stone (son del Watcher); las cámaras del 001 son **solo visuales** con el Banker (regla dictada). Se miden como elementos del mapa igualmente: su hueco deliberado y su geometría siguen enseñando el sistema.

## 2.2 Inventario construido (MEDICIÓN 001)

| Elemento | Cantidad | Detalle |
|---|---|---|
| Zonas | 12 | A 128 · B 216 · C 594 · D 216 · E 594 · F 252 · G 693 · H 1.827 · I 1.449 · J 2.028 · K 1.058 · L 1.058 m² |
| Nodos (computadoras) | 5 | B (−20, −23,5) · D (+20, −23,5) · F (0, −25) · J (+18, −37) · I (+15,5, +19) |
| Escondites | **16** | 8 armarios (1,0) · 5 zonas oscuras (0,7) · 3 mesas (0,55) + **2 conductos** = 18 refugios |
| Racks derribables (consumible) | 4 | R1 G (−4, −13) · R2 J (0, −38) · R3 K (+40, −12) · R4 H (−14, +30) |
| Cortadores reutilizables | 13 | 3 puertas de persecución · 3 puertas sellables · 1 compuerta · 4 ventanas saltables · 2 barreras de columnata |
| Trampas de bolsas | 8 | G, 2 vanos de columnata, 2 retaguardias de nodo, esclusa, paso L↔J, atajo K↔I |
| Zonas de sensor de suelo | 5 | Umbral F↔J · esclusa K · 2 bocas de conducto L · canal I |
| Cámaras | 6 | 2 en J · 2 en K · 1 en H · 1 en I · **0 en L** (ruta ciega deliberada) — solo visuales en el 001 |
| Terminales del Ledger | 2 | J (0, −44) · K (+44, −26) |
| Puntos de patrulla del Banco | 9 | 4 núcleo + 5 cáscara |
| Spawn / extracción | (0, +44) / puerta (+51,5, 0) | Distancia recta spawn→extracción: 67,7 m |

## 2.3 Las mediciones clave (MEDICIÓN 001)

**Escondites — densidad y huecos**
- Densidad total: 16 escondites / 10.012 m² = **1 cada 626 m²** (18 refugios con conductos: 1 cada 556 m²). Armarios solos: 1 cada 1.252 m².
- Por zona: C y E 1/297 m² ✓ · K y L 1/529 · J 1/676 · I 1/724 · G 1/693 · H 1/914 · **A, B, D y F: cero**.
- Distancia al vecino más cercano entre escondites: media **17,8 m**, peor caso **29,4 m** (dentro de H: taquillas del muelle → mostrador de recepción).
- **Nodo → escondite más cercano:** I → 3,5 m ✓ · J → 17,5 m · B → 18,5 m · F → 21,3 m · D → 23,5 m. Los tres nodos del núcleo (B, D, F) **no tienen ningún escondite en su propia zona**: la cámara norte entera (B+D+F = 684 m², con 3 de los 5 nodos) tiene **cero** escondites. El diseño en papel (§4.2 del diseño del mapa) preveía 19 escondites + 2 conductos = 21 refugios, incluidos 3 que cerraban exactamente este hueco (sombra de racks en B y D, mesa bajo la consola en F); **el build quedó en 16 + 2: faltan esos 3**.

**Nodos — dispersión**
- Distancias entre nodos: B–F 20,1 · F–D 20,1 · B–D 40,0 · F–J 21,6 · B–J 40,3 · D–I 42,7 · F–I 46,7 · B–I 55,4 · J–I 56,1 · **D–J 13,6 m ← la pareja más cercana del mapa**.
- El triángulo original B–F–D cumple la dispersión de diseño (20/20/40 m). Los dos nodos añadidos después rompen el patrón por un lado: **D y J distan 13,6 m** — por debajo de la distancia mínima DbD entre recursos (14 m) y muy por debajo de los 20 m del triángulo. Un solo punto de patrulla entre ambos (el arco D↔J está a ~7 m de cada uno) vigila los dos: es el único «doble nodo» del mapa, el equivalente local de un 3-gen blando.

**Racks — el consumible**
- Distancias entre racks: 25,3 / 44,0 / 44,1 / 47,7 / 68,4 / 69,4 m — **todas > 20 m** ✓ (regla de diseño). Distancia al escondite más cercano: R1 → 20,6 m · R2 → 14,3 m · R3 → 14,4 m · R4 → 13,0 m — todas ≥ 8 m ✓ (la regla interna rack↔escondite). Los racks son la clase mejor colocada del mapa.
- Densidad: 4 racks = 1 cada 2.503 m², frente a 1 pallet cada ≈500 m² en DbD. El déficit se compensa en parte con los cortadores reutilizables (puertas/ventanas), pero el **consumible** — el recurso que se gasta y obliga a rotar — está 5 veces por debajo de la densidad DbD.
- **Zonas sin ningún rack:** I y L (L compensa con la compuerta; **I no tiene ningún cortador de persecución**: ni rack, ni puerta de persecución, ni ventana, ni compuerta — solo sus islas de bombas como obstáculo de rodeo). I es además zona de nodo: 1.449 m² de vaso abierto con un nodo, un armario y una zona oscura, y **ningún cortador**.

**Cortadores — distancias entre la misma clase (regla interna: ≥14 m)**
- Puertas de persecución: columnata oeste–este = **8,0 m** (excepción heredada y registrada en el diseño: la pareja validada que guarda F; no se toca).
- Ventanas saltables: E (+20, −16) ↔ E-K (+28,5, −8) = **11,7 m < 14 m** ✗ — las dos ventanas del este están demasiado cerca: gastada una, la otra queda dentro de la misma persecución sin coste de rotación. El resto de parejas de ventanas: 18,1–57,6 m ✓.
- Puertas sellables: 46,3–57,1 m entre sí ✓.

**Líneas de visión (estimación sobre planta)**
- **Callejón central de J:** la banda del Archivo corre 104 m en x con tres callejones entre filas de estanterías; el callejón a z ≈ −38 (el de la patrulla y el R2) no tiene ruptura intermedia registrada entre los armarios de los extremos: **tramo potencial de ~90–100 m sin romper línea de visión** — el más largo del mapa, **a verificar con raycast**; si se confirma, duplica el techo práctico de CoD (~50 m) y triplica el módulo DbD (32 m).
- Cámara norte (B–F–D): recta de ~57 m a z ≈ −24, **rota en la práctica** por los racks de servidores de B y D en segmentos de ~15–20 m ✓ (estimación).
- Salón G este–oeste: ~56 m a z ≈ +10, roto por la mesa central en dos tramos de ~28 m ✓.
- Eje norte–sur spawn→columnata: ~60 m, roto por mostrador de recepción, mesa de G, maquinaria y columnata ✓.
- K norte–sur: ~44 m, roto por R3 y el sensor de la esclusa en tramos de ~16–20 m ✓.
- I: diagonal del vaso ~56 m, rota por las dos islas de bombas en tramos de ~20–25 m ✓ (pero sin cortadores: ver arriba).

**Loops principales (estimación sobre planta)**
- Loop de la maquinaria de G: vuelta ≈ 50–60 m ≈ 13–15 s a 4,0 m/s — en el borde alto del rango DbD (35–55 m) ✓.
- Circuito de la columnata (puerta ±4 → rodeo de F → ventana ±20): ≈ 45–55 m ✓, y es el «shack» del mapa: puertas + ventanas + barreras en un frente de 40 m.
- Loop de un callejón de J (rodeo de una fila de estanterías): ≈ 70–90 m — **más largo que el rango DbD**: vuelta de 18–22 s en la que el jugador no encuentra ningún recurso intermedio (el único rack de J está en el callejón central). Loop largo = loop de distancia, no de decisiones.

**Cobertura de tiro (para PEACEMAKER/GHOST y para cubrirse del fuego futuro)**
- El mapa es hoy casi binario: **muro completo** (12 m de altura de muro en el núcleo; tabiques de zona) o **mobiliario bajo puntual** (mesas-escondite, mostrador, consolas). No existe una clase sistemática de **cobertura media ≈1,2 m** (la altura head-glitch de CoD) colocada como posición de tiro: ni en G (la sala de tiro más probable), ni ante la esclusa de K, ni en los frentes de la columnata. Las barreras de columnata son la única pieza de altura intermedia, y son de paso, no de posición. **SÍNTESIS:** para un juego donde disparar es alternativo pero real, faltan posiciones de cobertura media espejo (una frente a otra) en los 2–3 frentes donde un tiroteo es plausible.

## 2.4 TABLA DE MÍNIMOS DEL BLOQUE 001 — cumple / falta / propuesta

Mínimos propuestos por Jarvis (SÍNTESIS) a partir del sweet spot de la Parte 1 y de las reglas que el propio diseño del 001 ya se dio. «Falta» = diferencia numérica contra el mínimo.

| # | Mínimo propuesto | Hoy (MEDICIÓN 001) | Estado | Qué añadir / mover para llegar |
|---|---|---|---|---|
| M1 | Toda zona con nodo tiene ≥1 escondite en la zona o en la adyacente a ≤12 m del nodo | B: 18,5 m · D: 23,5 m · F: 21,3 m · J: 17,5 m · I: 3,5 m | ✗ FALTA en 4 de 5 nodos | Construir los 3 escondites que el diseño ya preveía y no se construyeron (sombra de racks en B y D, mesa bajo consola en F) y acercar uno al Nodo J (p. ej. zona oscura en el callejón sur de J, a ~10 m del nodo). **+4 escondites** |
| M2 | Densidad de refugios ≥ 1 cada 450 m² (≈22 refugios en 10.012 m²) y ninguna zona jugable >600 m² sin refugio | 18 refugios = 1/556 m²; H 1/914, I 1/724, G 1/693 | ✗ FALTA ~4 | Los 4 de M1 + 1 en H norte (galería) + 1 en I (bajo pasarela ya hay oscura: añadir armario en el cuarto de bombas ya existe — el segundo de I va al vaso este). Con M1 + 2 más: 24 refugios = 1/417 m² ✓. La zona A queda exenta a propósito (garganta de entrada; su refugio es la recepción) — excepción declarada |
| M3 | Distancia mínima entre nodos ≥ 18 m (ningún «doble nodo» vigilable desde un punto) | D–J = 13,6 m | ✗ FALTA 4,4 m | Mover el Nodo J dentro de su zona hacia el oeste/fondo (p. ej. a (8, −40): D–J pasaría a ≈20 m) o mover el Nodo D al fondo de su sala. Un solo nodo se mueve; las rutas y la retaguardia de J no cambian |
| M4 | Consumibles de persecución (racks) ≥ 1 cada ~1.250 m² y ≥1 en cada zona de nodo o su anillo | 4 racks (1/2.503 m²); zonas de nodo sin rack: B, D, F (núcleo norte — lo cubre la columnata), **I: ninguno** | ◐ PARCIAL | **+2 racks**: uno en I (isla de bombas este: convierte el vaso en loop con recurso) y uno en L o en G sur (refuerzo del anillo). Total 6 = 1/1.669 m² — aún bajo DbD en consumible puro, compensado por 13 cortadores reutilizables (ver M5) |
| M5 | Cortadores totales (consumibles + reutilizables) ≥ 1 cada 450 m² y distancia entre misma clase ≥ 14 m | 17 cortadores = 1/589 m²; ventanas E↔E-K a 11,7 m | ✗ FALTA ~5 y 1 corrección | Los 2 racks de M4 + 1 ventana o puerta en el frente sur (C↔H o E↔I hoy solo tienen vanos abiertos) + 1 compuerta en I (la del diseño: canal de I — el diseño preveía 2 compuertas y se construyó 1) + separar la ventana E-K de la ventana E (mover E-K al tramo z = −14 o la de E a z = −20,5: distancia resultante ≥ 14 m) |
| M6 | Ningún tramo recto sin romper línea de visión > 40 m en ruta de persecución | Callejón central de J: ~90–100 m potenciales (a verificar con raycast); resto ≤ ~28 m por tramos | ✗ FALTA (si se confirma) | Una ruptura intermedia en el callejón central de J: una fila transversal corta de estanterías o un armario-pasillo a x ≈ ±20 que parta el callejón en tramos de ≤35 m sin cerrar el loop (la fila debe dejar dos pasos, como los gyms de DbD: recurso sin fortín) |
| M7 | Vuelta de loop estándar entre 35–55 m en los loops principales | Maquinaria G ✓ · columnata ✓ · callejón de J 70–90 m | ◐ PARCIAL | La ruptura de M6 acorta también el loop de J: con la fila transversal, el callejón ofrece vueltas de ~40–50 m por mitades |
| M8 | Cobertura media de tiro (≈1,1–1,3 m) en parejas espejo en los frentes de tiroteo plausibles (≥2 frentes) | Sin clase sistemática; solo barreras de columnata (de paso) | ✗ FALTA | Añadir 2 parejas espejo: frente de la esclusa en K (consola ↔ marco del portal, ya insinuado) y frente sur de G (maquinaria baja ↔ pila de cajas). Altura 1,2 m: cubre agachado (0,91 m del jugador… nuestro jugador agachado y su cámara mandan: verificar contra la cápsula propia 1,8/2,3 m del build) |
| M9 | Estructura de rutas legible: ≤3 decisiones por trayecto y toda posición fuerte contestada | 2 rutas independientes por trayecto verificadas en el diseño; autopistas L y K + columnata = 3 carriles de facto | ✓ CUMPLE | — (mantener al mover piezas: ninguna pieza nueva puede dejar un trayecto con una sola ruta) |
| M10 | Precio de cortador para el perseguidor entre 2,3–4,0 s (ni gratis ni muro) | Puerta persecución 3,0 s · sellable 4,0 s · compuerta 6,0 s · rack ~3 s + rodeo ≥15 m | ✓ CUMPLE (la compuerta, 6,0 s, es el cortador caro declarado: escaso — solo 1–2 por mapa) | — |

**Resumen de obra mínima para llegar a los mínimos (sin construir nada hoy; es la propuesta):** +4 escondites (los 3 del diseño no construidos + 1 junto al Nodo J) · +2 refugios extra (H norte, I este) · mover 1 nodo (J) · +2 racks (I, anillo sur) · +1 compuerta (canal de I, la segunda del diseño) · +1 ventana/puerta en el frente sur · mover 1 ventana (E-K) · 1 fila transversal en el callejón central de J · 2 parejas de cobertura media. **Total: ~10 piezas nuevas, 2 movimientos.** Todo son objetos colocados sobre la planta: por la regla de arreglabilidad del propio diseño (§7 del diseño del mapa), nada de esto toca la estructura.

---

# PARTE 3 — EL AMBIENTE: CÓMO CoD Y DbD HACEN QUE UN MAPA SE SIENTA UN LUGAR (Y SE PUEDA LEER)

## 3.1 Dead by Daylight — identidad por reino, niebla y vegetación con función

- **Cada reino es un lugar, no un decorado.** La dirección oficial actual de Behaviour (anunciada en su «Future of Dead by Daylight») lo formula como programa: cada mapa ganará «una identidad visual más fuerte y única mediante **paletas de color distintas, landmarks icónicos y atmósfera**», con la iluminación rehecha y detalle ambiental vivo — hierba que se mueve, hojas, luciérnagas junto a las luces, roedores en los sótanos — **sin tocar los layouts**, porque el conocimiento del mapa que el jugador ya tiene es sagrado. La legibilidad manda sobre la renovación: se cambia la piel, no el esqueleto.
- **Landmarks que orientan sin mapa:** todo mapa tiene un **edificio principal** reconocible (el landmark del reino) y la **cabaña** como ancla secundaria casi universal. El jugador se orienta por siluetas únicas («estoy junto al matadero», «la cabaña queda al norte»), no por geometría abstracta: las estructuras fuertes son también los puntos de referencia del callout.
- **La niebla como clima y como herramienta:** el reino entero vive dentro de **la Niebla** — limita la distancia de lectura, aplana el fondo y convierte cada silueta lejana en una duda. El sistema de clima dinámico anunciado la usa como **herramienta táctica temporal**: la lluvia reduce visibilidad y lava rastros más rápido; las tormentas, cortas, limitan mucho la visión y **tapan sonido** (pasos, generadores) con truenos. Principio: el clima intenso dura poco — crea momentos, no cambia el juego.
- **Vegetación con tres trabajos:** en los exteriores, la vegetación es (1) **cobertura blanda** — el maíz de Coldwind Farm y la plantación densa ocultan al superviviente agachado sin bloquear el movimiento; (2) **ambiente** — marca estación, abandono y escala; (3) **identidad de zona** — cada reino exterior se reconoce por su vegetación y su luz antes que por sus muros. En interiores (Midwich, The Game, RPD) el mismo trabajo lo hacen el mobiliario temático y la luz práctica: la vegetación es un medio, no un fin.
- **Narrativa ambiental:** cada reino cuenta qué pasó ahí con objetos: el matadero cuelga su función de los ganchos, el asilo de sus camas y sillas, el teatro de su cartelera. El objeto no es relleno: es la explicación del lugar, colocada donde el jugador pasa, no donde estorba el loop.
- **Legibilidad protegida:** el lenguaje de tiles es **el mismo en todos los reinos** (el gym se lee igual en el bosque que en el asilo): la piel cambia, la gramática no. Un jugador que aprendió a leer un muro alto en un reino lo lee en todos. Y la lectura es instantánea: muro alto = no veo a través; muro bajo = me agacho; pallet = consumible; casillero rojo = refugio con riesgo.

**Fuentes Parte 3.1:**
- El futuro de DbD — identidad por mapa, landmarks, clima dinámico, vida ambiental (recopilación del anuncio oficial): https://vortexgaming.io/en/postdetail/1338737
- Guía de mapas — interiores/exteriores, rasgos por mapa (p. ej. Crystal Lake: «dense plant cover»): https://ntgame.com/en/deadbydaylight/maps/
- Wiki oficial DbD — fichas de mapa y landmarks (mismas URLs de la Parte 1.1).

## 3.2 Call of Duty — landmarks de callout, historia inyectada y claridad intocable

- **Landmarks como infraestructura de comunicación:** los mapas nacen de bocetos y referencias reales buscando «landmarks icónicos» que los jugadores puedan nombrar: el callout («en el autobús», «torre», «segunda planta de la casa amarilla») es una función de diseño, no un accidente del arte. Infinity Ward lo describe como proceso: referencia real → blockout → el arte entra y **desplaza edificios enteros** si eso mejora el lugar, sin romper el layout de juego.
- **Historia por mapa, con freno de legibilidad:** el director de arte de Infinity Ward (MW4) lo dice sin rodeos: usan fotogrametría y landmarks distintivos, «elegimos **dónde** se inyecta la narrativa ambiental» y se aseguran en playtesting de que «**esos elementos narrativos mejoran la experiencia sin distraer del juego competitivo**»; el director de diseño añade que cada mapa tiene **una historia** («¿por qué están los equipos aquí?») que crea el incidente y el propósito — pero «tenemos que tener **claridad de líneas de visión**; tiene que estar ahí, pero no puede impactar el gameplay negativamente».
- **Asimetría de piel sobre geometría:** la solución clásica al mapa espejo que desorienta es **geometría simétrica con arte asimétrico** (una mitad es fundición, la otra astillero): el jugador siempre sabe en qué mitad está por la piel, aunque la planta sea idéntica.
- **El ambiente nunca tapa lo jugable:** la jerarquía declarada es claridad de rutas y de líneas de visión primero, atmósfera después — el detalle se concentra donde no se pelea (fondos, techos, fuera de los frentes) y se adelgaza en los frentes de combate.

**Fuentes Parte 3.2:**
- Infinity Ward — proceso de diseño de mapas de principio a fin (landmarks, referencia, blockout): https://www.dexerto.com/call-of-duty/interview-call-of-duty-developers-break-down-map-design-process-2150268/
- Infinity Ward — MW4: landmarks, narrativa ambiental y claridad de líneas (Gill/Smith): https://techie.lk/call-of-duty-modern-warfare-4-inside-the-maps-and-movement-of-multiplayer/
- Arte asimétrico sobre geometría simétrica; gramática de cobertura: https://gamedesign.gg/articles/map-design-for-pvp/

## 3.3 El Bloque 001 medido contra eso — identidad y landmarks hoy

**Estado construido (honesto):** el vestido visual completo es la **Etapa 5** y no ha ocurrido: en `main`, las 12 zonas son cáscaras con su geometría, sus sistemas y sus prácticos básicos. La **única zona vestida** con el método aprobado es la **H (Muelle de Recepción)**, en su rama de calibración no mergeada (~300 piezas funcionales, cortina roja, techo, tuberías, haces): es la prueba del nivel al que debe llegar cada zona, no el estado del mapa. Lo que sigue separa **identidad diseñada** (papel, §3.4 y §4.10 del diseño del mapa) de **identidad construida** (lo que un jugador ve hoy al entrar).

| Zona | Identidad diseñada (papel) | Lo que la distingue HOY en el build | Landmark real |
|---|---|---|---|
| A · Entry | Corredor inundado, chapoteo | Agua y garganta: se distingue por el suelo y el sonido | El corredor inundado |
| B · Server Room | Racks, zumbido | Filas de racks — **idéntica en planta a D** | — (espejo de D) |
| C · West Hall | Pasillo oeste, taller | Taller al fondo — **planta espejo de E** | El taller (débil) |
| D · Network Room | Racks, zumbido | Filas de racks — **espejo de B** | — (espejo de B) |
| E · East Hall | Pasillo este, procesador | Procesador y portal — **espejo de C** | El portal de salida |
| F · Core Terminal | El panel ₿ preside | **El ₿ encendido: único punto cálido del mapa** | **EL landmark del bloque** |
| G · Central Hall | Salón de looping, eco | Maquinaria central y la columnata | La columnata |
| H · Recepción | Muelle + recepción de Miss Bunny | Muelle, mostrador, su punto de recepción; **vestida solo en la rama de calibración** | La recepción / la cortina |
| I · Cisterna | Vaso inundado, bombas, pasarela | Agua a gran escala, pasarela, islas de bombas | La cisterna misma |
| J · Archivo | Callejones de estanterías, Ledger, despacho | Filas de estanterías, sala del Ledger, **puerta de bóveda BITCOIN** | La puerta de la bóveda |
| K · Tesorería/Esclusa | Fría, ordenada, vigilada | Tesorería y la esclusa de extracción | La esclusa |
| L · Mantenimiento | Penumbra de servicio, sin cámaras | Cuartos técnicos y espina de conductos; la zona más oscura | — (identidad por ausencia: la ruta ciega) |

**Lectura de la medición:**
- **Landmarks fuertes reales: 4** (el ₿ de F, la puerta de bóveda de J, la esclusa de K, la recepción de H) + 2 de escala (la cisterna de I, el corredor de A). Para 12 zonas es una base sana — DbD funciona con 2 anclas por mapa — **pero ninguno de los 4 se ve desde otra zona**: el ₿ preside solo dentro de la cámara norte; no hay **ningún landmark de orientación lejana** (nada que se vea por encima de los tabiques o a través de los vanos y diga «el norte es allí»). Los muros de 12 m del núcleo hacen que cada zona sea una caja cerrada: dentro de G no se ve F, dentro de J no se ve nada fuera de J.
- **El riesgo de desorientación está en los espejos:** B↔D y C↔E son parejas espejo **por diseño** (el diseño las llama «espejo» a sí mismas). En CoD eso se resuelve con arte asimétrico; en el 001, hoy, un jugador en B no tiene **ninguna** señal visual de que no está en D (los nodos tienen el mismo aspecto; los racks, la misma disposición). Es el fallo de identidad más concreto del mapa.
- **Narrativa ambiental: casi cero fuera del papel.** El mapa cuenta su historia en los documentos (la deuda duerme bajo el agua), pero en el build no hay objetos que la cuenten: ni expedientes en el Archivo, ni efectos de deudores en la recepción, ni restos de trabajo en el taller, ni mercancía en la tesorería. Los únicos objetos-historia son funcionales (bolsas de monedas, terminales del Ledger, la puerta rotulada).
- **Vegetación: ninguna — y es correcto.** Es un banco interior: la vegetación de DbD es un medio exterior. Lo que el estudio de contraste de referencias ya fijó y aquí se confirma: **el árbol y el atrio que Sr. Stone reservó pertenecen al futuro bloque de área abierta**; al interior del 001 **no traslada la planta, traslada la función** — un volumen único, alto y luminoso que orienta de lejos. En el 001 esa función la puede cumplir la cámara norte con el ₿ si se le da lectura a distancia (haz, resplandor sobre la columnata), sin plantar nada.
- **Niebla/clima interior:** lo que traslada de la Niebla de DbD no es niebla exterior: es **atmósfera de interior** — vapor en la Cisterna, polvo en los haces del Archivo, humedad y goteo en el Anillo. Con la regla de la casa ya fijada en el diseño: **siluetas legibles a 10 m en todo sector de patrulla** — la atmósfera se construye con prácticos motivados, nunca con ausencia de luz.
- **Gradiente deterioro/lujo (dictado de Sr. Stone):** en el papel está; en el build, ninguna zona lo muestra aún fuera de la H de calibración. Es el contenido principal de la Etapa 5 junto con la señalética **CENTRAL BANK / CBDC** (placa, banderas y directorios en español en H y K, según la directiva de señalética): hoy el mapa no lleva **ninguna** señalética institucional construida — ni un solo rótulo que diga dónde estás.

## 3.4 MÍNIMOS DE AMBIENTE DEL BLOQUE 001 (banco interior)

| # | Mínimo de ambiente | Hoy | Estado |
|---|---|---|---|
| A1 | **1 landmark primario** legible desde la mayoría del mapa (orientación sin mapa) | El ₿ de F solo se lee dentro de la cámara norte | ✗ FALTA su lectura a distancia (haz/resplandor visible sobre la columnata desde G y desde los arcos de J) |
| A2 | **≥1 rasgo distintivo por zona** que la haga nombrable en un callout («los racks», «la cisterna», «el muelle»…) | 8 de 12 zonas nombrables; B, D sin rasgo propio; L solo por ausencia | ◐ PARCIAL |
| A3 | **Ninguna pareja de zonas espejo sin diferenciador visual** (la lección CoD del arte asimétrico) | B↔D y C↔E espejo sin diferenciador construido | ✗ FALTA (diferenciador barato: luz — B fría azul / D con un práctico cálido de servicio; C taller activo / E procesador con vapor — piel, no geometría) |
| A4 | **Identidad lumínica y cromática propia por zona** dentro de la paleta (único cálido: ₿ naranja; rojo solo señal de amenaza) | Diseñada por zona (§4.10 del diseño); construida: receta base común | ◐ PARCIAL (es el grueso de la Etapa 5) |
| A5 | **Señalética institucional** CENTRAL BANK / CBDC en entrada y zonas de poder (directiva dictada) + directorio de zonas en la recepción | Ninguna construida | ✗ FALTA (Etapa 5; H y K primero) |
| A6 | **Narrativa ambiental: ≥2 objetos-historia por zona** que cuenten qué pasa ahí sin texto | ~0 fuera de objetos funcionales | ✗ FALTA (Etapa 5: expedientes y efectos de deudores en J/H, mercancía y precintos en K, herramientas y trabajo a medias en C/L, restos de inundaciones pasadas en I/A) |
| A7 | **Gradiente deterioro/lujo aplicado**: tránsito deteriorado ↔ zonas de poder impecables (dictado) | Solo en la H de calibración | ◐ PARCIAL (método probado; falta extenderlo) |
| A8 | **Legibilidad protegida**: siluetas a 10 m en patrulla; la atmósfera (vapor/polvo) nunca baja de esa línea; lo jugable (cortadores, escondites, trampas) se lee antes que el decorado | Regla fijada en el diseño; sin verificar en build vestido | ◐ PARCIAL (se verifica al vestir cada zona, con la H como patrón) |

**Lo que NO traslada al 001 (registrado para que nadie lo «corrija» luego):** la vegetación como cobertura (es exterior; el interior usa mobiliario y agua), el árbol/atrio (reservado por Sr. Stone al bloque de área abierta), la niebla exterior como sistema (traslada como vapor/polvo interior con la línea de legibilidad de 10 m), y el clima dinámico como sistema de juego (en el 001 la «atmósfera que cambia» ya la hace el Director con sensores, cámaras y presión — no hace falta lluvia dentro de un banco).

---

# CIERRE — LAS TRES TABLAS EN UNA FRASE CADA UNA

- **Cobertura/escondites (Parte 2):** el 001 tiene la estructura bien (rutas, precios de cortador, racks bien separados) y el déficit en **cantidad y en un punto**: faltan ~6 refugios (los de las zonas de nodo primero), 2 racks, la segunda compuerta de I, una ventana mal separada, un nodo mal puesto (D–J a 13,6 m) y una ruptura en el callejón de J.
- **Ambiente (Parte 3):** el 001 tiene los landmarks **nombrados** pero no **construidos**: con la Etapa 5 hecha al nivel de la Zona H — señalética, diferenciadores anti-espejo, objetos-historia y el ₿ legible a distancia — el mapa se orienta solo; sin ella, son 12 cajas grises con buenos sistemas dentro.
- **Método (Parte 1):** ni CoD ni DbD acertaron sus cifras a la primera: las **calibraron con telemetría** (DbD lo sigue haciendo en público). Estos mínimos son el punto de partida medido; el punto dulce final del 001 lo fijará el playtest con datos, como manda la regla de la casa.

*Estudio registrado también en el repositorio del proyecto (rama docs). No se ha modificado el juego.*
