# ART BIBLE — BITCOIN PROTOCOL
**BORRADOR v2 — pendiente de aprobación de Sr. Stone**

**Documento maestro de dirección artística. Versión 2.0 (borrador) — 2026-12-19.**
**Base:** la v1.0 (2026-12-18), corregida según `CONTRASTE-ART-BIBLE-2026-12-19.md` y las decisiones fechadas de Sr. Stone posteriores a la v1. **Autoridad:** la Directiva de Elevación de Calidad (Sr. Stone, 2026-12-18); el GDD.md (§12) sigue siendo la autoridad de diseño; esta Biblia convierte esa dirección en estándares medibles de producción. Todo recurso nuevo la respeta; ningún recurso se declara terminado sin probarse en el motor según §11 de este documento.

**Qué cambió frente a la v1:** se aplicaron las 4 correcciones del contraste (oro frío; rojo solo como señal de amenaza; roster y mapa oficiales de los 7; secuencia de producción por bloques con foco total en el 001) y se integraron las decisiones del 2026-12-19: mapas de ~10.000 m² con cáscara perimetral, cooperativo 1–5 jugadores, LA HALVIN-GUN (4 componentes + combustible de basura) y la ficha cerrada de MISS BUNNY. Todo lo que la v1 tenía CONFORME se conserva.

---

## 1. Identidad en una frase
**Brutalismo financiero monumental frío, con el vientre inferior sumergido en decadencia verde, y el naranja Bitcoin como único color cálido del mundo físico.** Sensación buscada: escala y mundo de GTA, integración tecnológica de Cyberpunk 2077 — con identidad propia: ni copia de *Control* ni cyberpunk genérico de neón. La referencia alterna de ciudad neón (`assets/referencias/alterna-ciudad-neon-cypherion.jpg`) **no** es dirección vigente (GDD §12e).

> **PENDIENTE DE DECISIÓN DE SR. STONE — la referencia «Cypherion City»:** hoy está excluida de la dirección, pero su destino final (descartarla del todo o admitirla algún día) no está decidido. Esta Biblia no la usa mientras tanto.

## 2. Las tres capas del mundo (GDD §12a–c)
1. **Arriba — el poder monumental:** atrios de hormigón de escala imposible, geometrías masivas, luz fría cenital, simetría ritual, salas ceremoniales clásicas con **oro frío** donde el Banco decide (§12c). El edificio es el antagonista hecho espacio: debe hacer sentir pequeño al infiltrado.
2. **Abajo — el vientre podrido (§12b):** niveles inferiores inundados, tonos verde-teal, moho, agua. Sin luz roja de ambiente: el rojo en esta capa, como en todo el juego, es solo señal de amenaza puntual (ver §3). Casa natural de THE UNDERGROUND (Bloque 001).
3. **La piel mediática (§12f):** neón de casino verde/dorado **solo en pantallas** (tickers, propaganda, terminales estatales). Es sobre todo material de cinemáticas; en el juego es rastro ligero (una pantalla, un cartel, un documento), nunca escenario jugable. No cambia la paleta arquitectónica.

## 3. Paleta oficial (valores de producción en Godot, sRGB)
| Rol | Color | Uso |
|---|---|---|
| Hormigón frío | `#6B7178`–`#8A9096` (albedo base, con variación) | Estructura monumental |
| Hormigón en sombra / acero oscuro | `#2E3236`–`#3A3F44` | Profundidad, maquinaria, Banco Central |
| Decadencia sumergida | `#2F4F45`–`#46685A` (verde-teal) + moho `#5A6B3F` | Capa inferior, agua, vegetación |
| Luz fría cenital | `#C7D5E0` (temperatura fría) | Iluminación principal de atrios |
| **Oro frío** | familia pálida, tirando a oliva, saturación baja, **nunca emisivo** (valor de producción exacto a fijar al producir la primera sala del poder) | Metales nobles físicos: salas ceremoniales del poder (§12c), detalles del régimen. Nunca en niveles inferiores |
| **Señal de amenaza (rojo)** | `#B3202C` emisivo, solo en puntos pequeños | Ojos de dron hostil, pilotos, marcas puntuales. **Nunca luz de ambiente, nunca baña una sala — ni siquiera en estado de alarma** |
| **Naranja Bitcoin** | **`#F7931A`** | **Único acento cálido físico:** ₿, nodos Bitcoin, objetivos, LA HALVIN-GUN en carga. Acento significativo, no color dominante (Directiva Fase 2) |
| Verde fósforo Cipher | `#33FF66` sobre negro | Solo capa Cipher / terminales de texto (menú oficial) |
| Neón casino | verde/dorado de pantalla | Solo dentro de pantallas (§12f). Es luz de pantalla del régimen, no metal físico: no le aplica la regla del oro frío |

Reglas duras: si un elemento brilla naranja, importa — nada más compite en cálido. El oro físico es **frío** o no es. El rojo **señala**, nunca ilumina.

## 4. Materiales PBR (estándar mínimo)
- Todo material de producción lleva **albedo + normal + roughness**; metallic y AO cuando el material lo pide. Prohibido en producción: color plano sin mapas, superficies completamente lisas, repetición evidente de módulo.
- Catálogo base obligatorio: hormigón (con desgaste, manchas de humedad y juntas), acero, aluminio, vidrio técnico, pintura industrial desgastada, suelo húmedo, plástico técnico, compuesto oscuro del Banco.
- Materiales que entran con las referencias del 2026-12-19 (inspiración archivada en `REFERENCIAS-MAPAS-2026-12-19.md`): **suelo mojado reflectante** y **paneles/monolitos de cristal-espejo** (sala de espejos), y **niebla densa de umbral** como material de ambiente y sigilo en compuertas y exteriores controlados.
- Desgaste coherente con la capa: arriba = desgaste institucional mínimo y suciedad en juntas; abajo = humedad, moho, corrosión y sedimento.
- Texturas: resolución mínima 1024² en props cercanos, 2048² en superficies hero; texel density consistente dentro de un bloque.

## 5. Arquitectura y composición
- Cada bloque, composición propia: recorridos, alturas, espacios abiertos y estrechos, puntos de interés. Prohibido repetir la misma habitación con otros colores.
- **Escala de mapa (decidido 2026-12-19): ~10.000 m² por bloque** — un poco más grande que el mapa promedio de Dead by Daylight (~9.149 m²). Hoy cada bloque tiene 2.592 m²; la ampliación se hace con una **cáscara nueva (anillo perimetral) alrededor del núcleo validado**, sin tocar nodos, escondites ni rutas actuales. La escala debe alojar la ocupación de diseño: **cooperativo de 1 a 5 jugadores, más el killer, más sus secuaces** — espacioso, nunca abismal.
- Todo objeto tiene razón funcional o narrativa: columnas, vigas, paneles, puertas industriales, ventilación, tuberías, cableado, pasarelas, maquinaria, consolas, refrigeración, señalización, seguridad, sistemas eléctricos/financieros.
- **Bitcoin orgánico (no solo el ₿ en paredes):** infraestructura de minería y procesamiento, centros de datos, redes, terminales y nodos, representaciones de bloques/transacciones, arquitectura financiera, identidad corporativa del Banco, cultura clandestina de la resistencia (semillas en paredes, billeteras frías escondidas — ver GDD §1B).
- Señalización diegética del Banco: sobria, institucional, fría. La resistencia deja marcas pequeñas, escondidas, naranjas.
- **El umbral como momento de mapa** (referencia 2026-12-19): compuertas y esclusas entre el interior oscuro y exteriores de niebla verde-azulada; la niebla es material de sigilo, y las siluetas lejanas en ella son presencia inquietante sin mostrar de más.
- **Superficies reflectantes y simetría que desorienta** (referencia 2026-12-19): corredores de paneles espejo y suelo espejo donde jugador y enemigo se multiplican visualmente; su casa natural es el Bloque 017 THE MIRROR VAULT, con variantes de material para pasillos del Acto II.

## 6. Iluminación cinematográfica
- Indirecta y coherente; fuentes industriales motivadas (cada luz tiene una fuente visible o plausible).
- Contraste de profundidad: primer plano legible, fondo en penumbra fría; niebla/volumétrica solo cuando está justificada (agua, vapor, polvo de papel).
- `Environment` de producción: tonemap, glow contenido, niebla por capa, SSAO/SDFGI según presupuesto (§10). El estado auditado (ambiente mínimo sin glow/niebla/tonemap) es el punto de partida a corregir en el primer bloque, no el estándar.
- Iluminación de terminales y maquinaria como luz práctica secundaria.
- **Sin luz roja de ambiente en ningún estado, incluida la alarma:** la alarma se lee en señales puntuales emisivas (ver §3), nunca en un baño de luz.

## 7. Personajes y enemigos
- Siluetas reconocibles y diferenciadas por clase y por jefe: **ninguna silueta se reutiliza para amenazas diferentes** (Directiva Fase 2).
- Infiltrado: capucha, mochila, parche ₿; proporciones humanas realistas; ropa y equipo con materiales PBR.
- Banco Central: presencia monumental, sin rostro (portada oficial), compuesto oscuro; su escala se lee contra la arquitectura.

> **PENDIENTE DE DECISIÓN DE SR. STONE — distinción visual Banco Central vs. WHO KNOWS WHO:** hoy ambos son figura de abrigo largo, sin rostro, bajo el haz de luz, y el jugador debe distinguirlos al instante. Hasta que Sr. Stone decida el lenguaje propio de cada uno (silueta, presencia, luz, sonido), la ficha comparada de ambos queda abierta — y debe cerrarse antes de construir el Bloque 021.

- **Los 7 — roster oficial y mapa de bloques** (dictado y aprobado por Sr. Stone, 2026-12-19; autoridad: `LOS-7-REGISTRO-2026-12-19.md`). El orden de la lista es orden de poder, no de aparición. Cada killer con identidad visual y lenguaje de movimiento propios, desde su imagen oficial archivada:
  1. **WHO KNOWS WHO** — Bloque 021 THE LAST PROTOCOL. El dueño del mundo. Habilidad dictada por Sr. Stone (definitiva): sabe dónde estás si estás quieto; despliega un solo ayudante a la vez, de entre todos los de los demás jefes. Su distinción visual frente al Banco Central está pendiente (ver recuadro arriba).
  2. **THE FAMILY** — Bloque 020 BLOCK ZERO, **solo junta, como consejo**: las cinco personas de las casas (Bank Boss, Broadcaster, Oil King, Arms Broker, Harvest Lord) aparecen juntas aquí y en ningún otro bloque. Imagen oficial archivada. Habilidad dictada por Sr. Stone (definitiva): se mueven como un solo killer, cadenas que atraen al jugador, niebla propia que ellos sí atraviesan con la vista, y se separan a cazar solo cuando queda una computadora.
  3. **THE 33RD DEGREE MASON** — Bloque 015 THE LEDGER (hereda el libro de raciones y remedios; al arder su libro maestro, el Threat Director pierde la memoria de hábitos desde el 016). Imagen oficial: cabeza y manos de **metal dorado — leído en esta Biblia como oro frío pulido, nunca cálido ni emisivo** — grabadas con la escuadra, el compás y el ojo que todo lo ve; traje de rayas. El ritual hecho sistema, no un anciano de ceremonia.
  4. **THE PRESIDENT** — Bloque 018 THE DECISION CHAMBER, segundo del bloque (tras el Technocrat). Imagen oficial archivada.
  5. **THE TECHNOCRAT** — Bloque 018 THE DECISION CHAMBER, primero del bloque. Imagen oficial archivada.
  6. **THE BANKER** — Bloque 003 THE PAPER ARCHIVES (hereda la mecánica del archivo de la deuda). Imagen oficial **propia** (`the-banker-oficial.jpg`): banquero obeso de gafas y puro, reclinado entre fajos de billetes, tarjetas holográficas CBDC en la mano, bóveda rotulada BITCOIN detrás. Es figura propia: **no** es el Bank Boss de la Familia ni el Banco Central hecho persona. Habilidad aprobada por Sr. Stone como **definitiva** (2026-12-19): golpes que reducen un 15 % la velocidad de reparar computadoras + trampas de bolsas de monedas atadas a la pierna hasta cortarlas con una cuchilla.
  7. **THE WATCHER** — Bloque 006 THE PACKET HALL (hereda la interceptación de señal). El tema natural del mundo es la vigilancia total.

> **PENDIENTE DE DECISIÓN DE SR. STONE — imagen oficial de THE WATCHER:** es el único de los 7 sin imagen oficial suya; la máscara de un solo lente que lleva en la hoja de conjunto es invención de Jarvis. Su ficha visual queda abierta hasta que Sr. Stone pase o apruebe su versión.

- **Encuentros sin figura de los 7:** Bloque 009 MONETARY CONTROL (aparato de la casa de la energía — mecánica del racionamiento) y Bloque 012 THE BOARDROOM (aparato de la casa de las armas — mecánica del expediente de guerra). Se diseñan como aparatos del sistema, no como personas.
- **Estado de las demás habilidades:** las de THE WATCHER, THE 33RD DEGREE MASON, THE TECHNOCRAT y THE PRESIDENT están descritas y pendientes de aprobación de Sr. Stone como definitivas (su regla: «Yo decido las habilidades»). Ninguna sesión las presenta como cerradas.
- Drones: ojo de sensor **rojo puntual y emisivo** en hostiles (categoría señal de amenaza, §3); naranja solo para el dron aliado del Flipper (regla ya jugable). La familia de siluetas suma el **dron esférico con anillos de rotor iluminados** de la referencia del 2026-12-19.
- Ningún modelo se acepta por una imagen estática: se revisa en movimiento, con otra iluminación, a varias distancias, en animación, en interacción y desde la cámara real.

### 7B. MISS BUNNY — la anfitriona (personaje cerrado por Sr. Stone, 2026-12-19)
- **Nombre: MISS BUNNY.** «La Anfitriona» es su papel, no su nombre.
- **Imagen de concepto oficial:** `assets/concepto-final/la-anfitriona-concepto.jpg` (suministrada por Sr. Stone) — máscara de conejo de porcelana agrietada, corsé y encaje de cabaret, tras un telón rojo. La máscara la conecta con el mundo ceremonial enmascarado de THE FAMILY; el cabaret, con la capa de espectáculo del régimen.
- **Presencia: EN PERSONA**, en la puerta de cada nivel — no por pantallas. Su recepción forma parte de completar cada bloque: ningún bloque se da por terminado sin su bienvenida en la entrada.
- **Función:** recibe al jugador a la entrada de **cada uno de los 21 bloques**. No es jefa ni enemiga de combate: es presencia del orden mundial.
- **Sus líneas dejan información REAL:** entre el coqueteo suelta un consejo verdadero y útil para el nivel que empieza. La información es real, no una pista falsa plantada.
- **Trato y tono — corrección expresa de Sr. Stone: NO es dulce.** Su registro es **sensual, sexy y provocativa**, con lo **tenebroso** siempre presente: siempre toquetea un poco al jugador como parte del coqueteo (un roce, una mano que se demora), puede incluir susurros sexys y gestos de ese tipo. En ella la atracción y la amenaza son la misma cosa; no hay una cara amable encima de la oscura.
- **Producción:** pertenece a la capa de personajes/cinemática, como el resto del elenco; su escena de recepción es corta y en persona, en el umbral de cada bloque.

## 8. Armas con identidad visual
- **LA HALVIN-GUN** — el arma construible insignia (antes llamada «Frankenstein»; el nombre nuevo manda en diseño). Se construye con **4 componentes** — alusión deliberada al **Halving de Bitcoin**: cada 4 años, más escaso y más fuerte — **más el combustible, que es basura** (SCRAP FUEL procesado de la basura del nivel). Construirla **no debe ser fácil**: es un logro del nivel, con componentes repartidos, estaciones y riesgo real. Su lenguaje visual es el del sistema de carga Bitcoin ya definido: carga → hash → conexión entre nodos → descarga, con el naranja `#F7931A` como acento en carga.

> **PENDIENTE DE DECISIÓN DE SR. STONE — la fusión de componentes de LA HALVIN-GUN:** la lista heredada tiene 5 piezas (bobina de cobre, placa electrónica, estructura de madera, cables/conectores, piezas industriales) y debe bajar a 4. La fusión propuesta — unir cables/conectores + piezas industriales en un «kit industrial de conexión» — espera su visto bueno; esta Biblia no la da por hecha.

- **PEACEMAKER y GHOST:** su vía de obtención (encontradas en el mundo, como dice el diseño vigente — GHOST en el 008, PEACEMAKER en el 011 — o en mano desde el inicio) está en revisión a petición de Sr. Stone; la propuesta fundamentada va en el informe de dimensiones y armas y la decisión final es suya. Mientras tanto no se fija estándar visual de obtención.

## 9. Interfaz
- Menú principal oficial aprobado (2026-12-17): bóveda inundada de THE UNDERGROUND, panel izquierdo de opciones, panel derecho CAMPAIGN CHAIN, capa cypher en verde fósforo. Referencia: `assets/ui/menu-principal-oficial.png`. Nota de implementación: el texto del menú en el juego debe decir **CO-OP 1-5** (máximo de 5 jugadores decidido el 2026-12-19); la imagen aprobada no se altera.
- HUD: legible, mínimo, parte del universo; nada genérico ni panel de estadísticas. Tipografía de terminal con prompt «> » para la capa Cipher.

> **PENDIENTE DE DECISIÓN DE SR. STONE — el nombre «ONE»:** el nombre diegético propuesto para la stablecoin del Banco figura en el GDD como propuesta pendiente de su aprobación. Esta Biblia no lo usa en señalética ni pantallas hasta que él lo decida.

> **PENDIENTE DE DECISIÓN DE SR. STONE — el ₿ del cartel de «BLOQUE CERO»:** el desglose de producción en borrador propone que el ₿ del cartel «BITCOIN IS ILLEGAL» de la cinemática de apertura vaya en blanco hueso con tachadura roja, para que el primer naranja verdadero aparezca después («el viaje del naranja»). Es propuesta de un borrador, no estándar: entra en esta Biblia solo si Sr. Stone lo aprueba.

## 10. Presupuesto de rendimiento (Directiva, hardware objetivo)
Alienware 15 (2026) base — RTX 4050 Laptop 6 GB, 16 GB RAM, 1920×1080/1200:
**60 FPS promedio, mínimos ≥45 FPS · VRAM ≤5.5 GB · RAM del proceso ≤8 GB · carga de bloque ≤5 s.**
Toda mejora visual se mide contra este presupuesto en el bloque en producción antes de darse por buena. La ampliación de mapas a ~10.000 m² (§5) se valida contra este mismo presupuesto: la cáscara perimetral no puede romperlo.

## 11. Validación del bloque en producción (estándar de aceptación)
Seis vistas obligatorias, capturadas en el motor: (1) vista general, (2) cámara real del jugador, (3) persecución, (4) interacción con terminales, (5) iluminación alternativa, (6) prueba de rendimiento registrada. Comparación antes/después obligatoria y verificación de que **todas** las mecánicas siguen funcionando (dimensiones funcionales, rutas, interacciones, puzzles, escondites y rutas de persecución conservados — en los bloques ampliados, el núcleo validado se conserva y la cáscara se valida como espacio nuevo).

## 12. Secuencia de producción — orden por bloques (decidido 2026-12-19)
- La unidad de trabajo y de cierre es **el bloque (el mapa)**; «capítulo» es solo la forma de hablar del grupo de bloques que cierra un killer.
- **Foco total en el primer nivel:** tras el cierre de la Fase 1.5 (tag v0.31), todo el esfuerzo va al **Bloque 001 THE UNDERGROUND hasta dejarlo al 100 %** — ampliación a ~10.000 m² por cáscara perimetral, aspecto final completo según esta Biblia, sistemas pulidos, la recepción de Miss Bunny en su entrada y el rendimiento validado (§10–§11). Solo entonces se pasa al siguiente bloque, poco a poco, uno a uno. Nada de frentes paralelos entre bloques.
- El primer grupo que cierra killer (001–003 + THE BANKER entero: modelo, animaciones, su habilidad ya definitiva y cinemáticas) se completa en ese orden bloque a bloque; el juicio de Sr. Stone sobre cada bloque cerrado manda antes de abrir el siguiente.
- El resto de la Directiva sigue vigente: esta Biblia antes de producir arte, red de seguridad (suite + huella + prioridad) tras cada cambio, y presupuesto de la Alienware de entrada en cada validación.

## 13. Qué falta para aprobarla
Esta v2 es un **borrador**. Para que Sr. Stone la apruebe como estándar cerrado falta:

1. **El borrador de Art Bible de la IA paralela** (`ART-BIBLE-BITCOIN-PROTOCOL-BORRADOR.md`, vía 1) — producido por la IA paralela pero **aún no entregado por Sr. Stone**; no obra en el proyecto. Cuando llegue, se contrastará sección por sección con las mismas autoridades y lo que aporte se sumará a esta v2 antes de la aprobación.
2. **Sus decisiones sobre los pendientes marcados en el texto:**
   - Distinción visual Banco Central vs. WHO KNOWS WHO (§7).
   - Imagen oficial de THE WATCHER (§7).
   - La fusión de componentes de LA HALVIN-GUN (§8).
   - El nombre diegético «ONE» para la stablecoin del Banco (§9).
   - El ₿ del cartel de «BLOQUE CERO» en blanco hueso (§9).
   - El destino final de la referencia «Cypherion City» (§1).
3. Con eso incorporado, la v2 vuelve a Sr. Stone para su **aprobación final** y se convierte en el estándar que rige la producción del Bloque 001.
