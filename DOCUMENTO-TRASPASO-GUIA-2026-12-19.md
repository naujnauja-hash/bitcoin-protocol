# BITCOIN PROTOCOL — DOCUMENTO DE TRASPASO PARA LA GUÍA ASESORA

**Fecha:** 2026-12-19 · **Preparado por:** Jarvis (asistente y ejecutor del proyecto), a petición expresa de Sr. Stone.
**Propósito:** que una guía externa (otra IA) vea el 100 % de lo hablado y decidido sobre este juego — qué se va a hacer, cómo y por qué — para poder aconsejar con el cuadro completo.
**Documento autoritativo del diseño:** `GDD.md` (en este mismo repositorio). Este traspaso lo resume y lo contextualiza; si algo discrepa, manda el GDD y manda Sr. Stone.

---

## 1. Quién manda y cómo se trabaja

- **Sr. Stone (Juan Navarro Pérez)** es el director creativo y el dueño. **Él decide** el roster, las habilidades, los nombres, la estética y toda decisión de diseño. Lo que no ha aprobado él, es provisional.
- **Jarvis** (la IA que escribe esto) ejecuta: construye el juego en sesiones automáticas cada 30 minutos (Godot 4.x), mantiene la documentación, investiga y reporta con evidencia. No decide diseño: propone, y Sr. Stone dispone.
- **La guía asesora** (usted) aconseja. No actúa sobre el repositorio; su valor está en ver el cuadro completo y señalar lo que nosotros no vemos.
- Regla de reporte de Sr. Stone: los resúmenes de progreso dicen **solo lo programado/hecho y lo que falta**, con evidencia (la suite de pruebas en verde), sin adornos.

## 2. Qué es el juego (ficha)

- **BITCOIN PROTOCOL** — survival-horror de **sigilo y hackeo** en **tercera persona** (sobre el hombro; al esconderse, la cámara se cierra a casi primera persona).
- **PC / Steam.** Objetivo de hardware: un Alienware de entrada actual (clase RTX 4050 Laptop): 1080p/60 FPS de media, VRAM ≤5,5 GB, carga ≤5 s.
- **Co-op en línea de 1 a 5 jugadores** (anfitrión vía Steam, sin servidores dedicados); en solitario funciona siempre y **sin conexión**. El modo solo **siempre** puede completarse: ninguna mecánica exige un segundo jugador.
- Premisa: los líderes del mundo prohibieron Bitcoin al público mientras lo acumulaban en secreto, y empujaron a la población a una economía de apuestas con una moneda centralizada. El jugador es un infiltrado (mochila, herramientas) que entra en las instalaciones del **Banco Central** a reconstruir, bloque a bloque, el código final.
- El antagonista sistémico es el **Banco Central**: una instalación de IA (cámaras, sensores, drones) más un perseguidor físico sin rostro. **Nunca puede eliminarse** y **nunca conoce la posición del jugador por arte de magia**: todo lo que sabe le llega por canales declarados (ver §6).

## 3. Estructura de la campaña

- **21 bloques (niveles) en 5 actos** (4-4-5-5-3), precedidos por la cinemática de apertura **«BLOQUE CERO»**.
- **LOS 7** — los siete líderes, en orden de poder: **Who Knows Who · The Family · The 33rd Degree Mason · The President · The Technocrat · The Banker · The Watcher**. Cada uno es el «killer» de un tramo de 3 niveles, con el encuentro en el tercero:
  001–003 **The Banker** · 004–006 **The Watcher** · 007–009 **The President** · 010–012 **The Technocrat** · 013–015 **The Mason** · 016–018 **The Family** (cinco figuras enmascaradas que actúan como UN solo killer y solo aparecen juntas) · 019–021 **Who Knows Who**.
- **MISS BUNNY** — la anfitriona: máscara de conejo de porcelana agrietada, estética cabaret, cortina roja. Recibe al jugador **en persona en la entrada de cada nivel** (su bienvenida forma parte de completar el bloque): sensual, provocadora y tenebrosa — nunca dulce — y entre el coqueteo deja **información real y útil** del nivel. Diseño cerrado por Sr. Stone el 2026-12-19.
- Existe un **final secreto protegido** con un easter egg personal de Sr. Stone. Es intocable, nunca aparece en material promocional ni en documentos que circulen, y no se detalla aquí a propósito: la guía no lo necesita para aconsejar.

## 4. El bucle de juego (cómo se juega un bloque)

1. **Explorar** la instalación (mapa objetivo: **~10.000 m² por bloque**, ver §7).
2. **Hackear los nodos** (3–5 por bloque) resolviendo puzles criptográficos temporizados (5 tipos; son simulaciones). Si un temporizador llega a cero: explosión/alarma.
3. **Sigilo**: escondites, respiración, ruido. Correr y fallar hace ruido; el ruido alimenta al sistema.
4. **Escapar** al reconstruir el código final del bloque, bajo presión creciente.
- **Threat Director**: una IA que aprende los hábitos del jugador y adapta la presión (patrones de patrulla, inspecciones), con dos límites duros: nunca contraataca todo a la vez y **nunca gana automáticamente**.
- **Protocol Loop**: la persecución tiene tres estilos (bucle, sigilo, ambiental) que rotan para que ninguna ruta se vuelva rutina segura.

## 5. Arsenal y herramientas (el combate es alternativo, nunca el núcleo)

- **LA HALVIN-GUN** — la única arma **fabricable**: se construye con componentes repartidos y custodiados por el mapa + combustible de chatarra. Debe ser **difícil** de construir. Se carga manteniendo el gatillo 3 s; su disparo encadena hasta 3 objetivos por la cadena de bloques. Cargar deja vulnerable.
- **GHOST** — pistola con silenciador que se **encuentra** (no se fabrica ni se empieza con ella). **PEACEMAKER** — escopeta de dos cañones que se encuentra: 2 disparos, muy ruidosa.
- **EMP** — 2 cargas; desactiva drones y sensores 12 s. No afecta a nada más.
- **FLIPPER** — domina un dron para que luche de tu lado hasta ser destruido. **Una sola vez cada dos niveles** (en co-op, una por grupo).
- **La rueda del arsenal** (pedida por Sr. Stone el 2026-12-19): rueda radial que muestra armas y gadgets con su estado (munición, cargas, combustible, disponibilidad del Flipper) y permite cambiar sin salir de la partida. En solitario el tiempo se frena al abrirla (decisión de trabajo, reversible); en co-op, no. Diseño en `DISENO-RUEDA-ARSENAL-2026-12-19.md`.
- **Salud**: 3 estados, sin barra. Guardado solo entre niveles.

## 6. Reglas madre (no negociables sin orden de Sr. Stone)

1. El Banco **nunca** sabe dónde estás sin un canal declarado (cámara que te ve, sensor que disparas, ruido que haces, rastro que dejas). La única excepción es el jefe final, **Who Knows Who**: sabe dónde estás **solo mientras estás quieto** — su contrajuego es el movimiento constante y las herramientas. Es una excepción declarada y cerrada.
2. **Solo siempre completable**; co-op 1–5 sin que el número de jugadores rompa el diseño.
3. **Ningún arma elimina permanentemente al Banco Central.**
4. Escondido = **no visible**. La visión enemiga la bloquean la geometría y el escondite de verdad (ver §9: esto falló en el playtest y está en corrección).
5. Las **habilidades de LOS 7 las decide Sr. Stone**. Las mecánicas que Jarvis describa sin su dictado son andamiaje provisional.

## 7. LOS 7 — habilidades: qué es definitivo y qué no

**Definitivas (3):**
- **THE BANKER** (aprobada por Sr. Stone): sus impactos reducen un 15 % la velocidad de reparación de computadoras; trampas de bolsas de monedas que se agarran a las piernas y se cortan con una hoja.
- **THE FAMILY** (dictada por Sr. Stone): se mueven como un solo killer; cadenas tipo escorpión que atraen al jugador; una niebla acumulable que se disipa muy despacio y a través de la cual ellos sí ven; cuando queda una sola computadora, se separan y cazan individualmente.
- **WHO KNOWS WHO** (dictada por Sr. Stone): la excepción de la regla madre 1; dispone de los ayudantes secundarios de todos los jefes anteriores (drones, peones-zombi de ajedrez, robots) pero despliega **solo uno a la vez** y puede retirarlo para desplegar otro.

**Descritas por Jarvis, PENDIENTES de la aprobación de Sr. Stone (4):** The Watcher (cámaras que solo te ven si él está quieto + drones marcadores) · The Technocrat (cerraduras cibernéticas, no daña directamente, 3 robots) · The Mason (desplazamiento fantasmal, tableros, enjambre lento de fichas-esclavo) · The President (computadoras ilusorias). La guía puede opinar sobre ellas sabiendo que **no** son oficiales.

**Retratos:** Sr. Stone ha entregado las imágenes oficiales de The President, The Technocrat, The Family, The Banker y The Mason. **The Watcher es el único sin imagen oficial suya.**

## 8. La referencia: Dead by Daylight — qué se estudia y cómo se usa

Sr. Stone ordenó estudiar DbD **a fondo y en todo**: colocación de elementos y su porqué, mecánicas, reglas, velocidades, golpes, rescates, presagio, escondites, trampas, y sus decisiones (incluidas las revertidas). Hay dos estudios en el repositorio:

- `ESTUDIO-DEAD-BY-DAYLIGHT-2026-12-19.md` — decisiones y colocación (su «3-gen» y su blindaje, Bloodlust, su objetivo oficial de ~60 % de kill rate, errores revertidos).
- `ESTUDIO-DBD-NUMEROS-Y-SISTEMAS-2026-12-19.md` — los números: velocidades (superviviente 4,0 m/s; killer 4,6 = la brecha de 0,6 que hace que el loop compre tiempo, no distancia), dos golpes y estados, rescates, radio de terror (distancia sin dirección), canales de detección, trampas. Cierra con la tabla **«NUESTROS NÚMEROS»**: 30 valores adaptados a este juego, **todos marcados PROPUESTA**, pendientes de la aprobación de Sr. Stone.

**Principio de uso (orden de Sr. Stone):** DbD es su propio universo de terror folk; este es **cypher** — terror cypherpunk financiero. Se imita la **función** (por qué cada cosa funciona) y se reinventa la **forma** con los materiales de este mundo: la regresión de generadores → **reversión de transacciones** con tope de **confirmaciones**; la escotilla → **la ruta que se abre al reconstruir el código final**; el radio de terror → **señal de proximidad de vigilancia** (interferencia, pulso de red, cámaras: distancia sin dirección); las marcas de arañazos → **rastros de datos que se desvanecen**; Bloodlust → nuestro Director aprende, pero **nunca acelera por decreto**. La rueda del arsenal **no** es de DbD (ellos equipan antes de la partida): es diseño propio.

El tamaño de mapa (~10.000 m²) también viene de medir DbD (media comunitaria ≈9.149 m²) y de la decisión de Sr. Stone: los bloques actuales miden 2.592 m² y se amplían con una cáscara perimetral alrededor del núcleo validado.

## 9. Estado real de producción (2026-12-19, sin maquillar)

- **Construido:** 18 de 21 bloques jugables de principio a fin en versión «greybox» (faltan 019–021). Versión interna v0.31.
- **Fase 1.5 — Cimientos** (calidad antes que contenido; orden de Sr. Stone): Tareas 1–5 **cerradas** (control de versiones, suite de pruebas, arreglos del Director/Banco, arquitectura común BaseLevel, colisiones y navegación con navmesh horneada). **Tarea 6 en curso** (cuerpos físicos reales: drones Scout migrados; faltan Auditor, Sentence y los jefes). **Tarea 7 pendiente** (menú, flujo, exportación). Al cerrarla: etiqueta v0.31 «cimientos».
- **Red de seguridad:** suite en verde — 135 aserciones + huella dorada 18/18 + prioridad 125/125 + navegación 9/9.
- **Orden suprema vigente — «NIVEL 1 AL 100 %»** (`NIVEL-1-AL-100-ORDEN-2026-12-19.md`): al cerrar los cimientos, **todo** el esfuerzo va al Bloque 001 como si fuera el juego entero: mapa a ~10.000 m², aspecto final, protagonista completo, Miss Bunny recibiendo, The Banker dominando el nivel, los tres controles con paridad total (teclado+ratón, PlayStation, Xbox — con textos de ayuda según el dispositivo en uso) y la rueda del arsenal. Los demás bloques y killers quedan **congelados en papel** hasta que Sr. Stone juegue el Nivel 1 y lo apruebe.
- **Página jugable (pública, por orden de Sr. Stone):** https://super-speculoos-0dcfbd.netlify.app — sirve la v2 (controles de mando + iluminación corregida). La v3 está en corrección (ver fallos abajo) y la reemplazará en la misma dirección.
- **Primer playtest de Sr. Stone (hoy, 2026-12-19)** — encontró tres cosas que ninguna captura veía: (1) la primera versión se veía **casi negra** (la receta de exposición vivía solo en las capturas de evidencia; corregido y verificado sin trucos); (2) **paredes que se traspasan** (colisión incompleta); (3) **escondido, los enemigos lo veían «como si vieran a través»** (la detección no consultaba el estado de escondido ni la oclusión real). (2) y (3) están en corrección con pruebas automáticas nuevas. Su veredicto sobre el tamaño también quedó registrado: «demasiado pequeño» — es el mapa viejo; la ampliación es el primer trabajo tras los cimientos.
- **GitHub:** repositorio `naujnauja-hash/bitcoin-protocol`. El espejo automático lleva días fallando (la copia en GitHub está **atrasada**; el repositorio local está completo y en verde). Sr. Stone autorizó hoy hacerlo **público por un tiempo** para que la guía lo vea sin invitaciones; el cambio de visibilidad solo puede hacerlo él desde su cuenta (la llave de Jarvis no tiene ese permiso) y está en sus manos ahora mismo.
- **Ritmo:** sesiones de construcción cada 30 minutos; vitrina con evidencia real cada noche a las 22:00 AST. Estimación honesta dada a Sr. Stone: 3–5 semanas para **un** bloque con buen diseño y gráficos decentes (no el juego completo).

## 10. Decisiones pendientes de Sr. Stone (la guía debe saber que están abiertas)

1. Aprobar o corregir las **4 habilidades** descritas por Jarvis (Watcher, Technocrat, Mason, President).
2. Aprobar la **Biblia de Arte v2** (`ART-BIBLE-V2-BORRADOR-2026-12-19.md`) — incluye decidir el contraste visual entre The Banker y Who Knows Who y el destino de la ciudad de referencia.
3. Entregar la **imagen oficial de The Watcher** (el único de LOS 7 sin ella).
4. La **fusión de componentes** de La Halvin-Gun (de 5 piezas a 4: cables + piezas industriales como un solo kit) — propuesta, sin aprobar.
5. El **nombre «ONE»** para la moneda centralizada de la premisa — propuesta, sin aprobar.
6. Dos supuestos de la cinemática BLOQUE CERO (el póster ₿ en blanco hueso; el terminal del Beat 8 es el del Beat 7).
7. La tabla **«NUESTROS NÚMEROS»** del estudio DbD parte 2 (30 valores en PROPUESTA).
8. Cómo se manifiesta **The Banker dentro del Bloque 001** (¿solo ambiente y trampas, o también cara a cara?) — se le presentará **en imagen** antes de construirlo: Sr. Stone dirige viendo y jugando.
9. Detalles menores abiertos en el código (una excepción de disparo en los bloques 008/009; armonizar tres nombres viejos de jefes en la premisa del GDD).

## 11. Cómo aconsejar (para la guía)

- Lea primero el **GDD** y los dos estudios DbD: son el suelo común. Este documento es el mapa; ellos son el territorio.
- Aconseje sobre **función y sistema**, no sobre piel: si una idea viene de otro juego, la pregunta útil es «¿qué problema resuelve y cómo se re-expresa en este mundo cypher?».
- Tenga presente al jugador real: Sr. Stone prueba todo jugando. Lo que no se siente al jugar, no existe.
- Las decisiones de diseño **no se dan por cerradas** sin su aprobación expresa; si su consejo toca una regla madre (§6) o una habilidad (§7), márquelo como propuesta para él.
- El proyecto valora la honestidad de estado por encima del optimismo: si algo le parece mal encaminado, dígalo con el porqué — así trabaja Jarvis y así lo espera Sr. Stone.

---

*Fin del traspaso. El repositorio contiene, además de este documento: GDD.md, la Directiva de Elevación de Calidad, el plan de Fase 1.5, la orden del Nivel 1, la Biblia de Arte v2 (borrador), los dos estudios de Dead by Daylight, el registro de LOS 7, el diseño de la rueda del arsenal y el código completo del juego en su estado actual.*
