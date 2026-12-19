# ESTUDIO DEAD BY DAYLIGHT — PARTE 2: NÚMEROS, SENSACIONES Y SISTEMAS DE CONTACTO

**Documento compañero de `ESTUDIO-DEAD-BY-DAYLIGHT-2026-12-19.md` (parte 1).** La parte 1 estudió colocación, decisiones y balance general; esta parte exprime la capa que aquella no exprimió: **las cifras exactas de los sistemas de contacto entre killer y jugador y la razón de cada cifra** — qué se rompe si sube, qué se rompe si baja — para imitar su funcionamiento y adaptarlo a BITCOIN PROTOCOL.

**Orden de Sr. Stone (2026-12-19 13:06 AST):** «No la rueda de arsenales — eso es característico nuestro. Hablo de lo de Dead by Daylight: aparte del tamaño del mapa, por qué colocan las cosas donde las colocan, las velocidades que puede tener el Killer en comparación con el jugador, el hecho de que te pueda dar cierta cantidad de veces antes de tumbarte, que alguien te pueda salvar… todas esas mecánicas. Toda la razón de cada cosa: eso es lo que tenemos que imitar. Cómo funcionan las trampas. Después nosotros vemos cómo las adaptamos a este juego. Cómo debe ser cuando el Killer se está acercando, para que el jugador lo presienta; cuántos elementos hay para esconderse; objetos para taparse; cómo funciona el que te encuentre. Todas esas cosas.»

**Etiquetas de fuente, como en la parte 1:** **OFICIAL** = wiki oficial (deadbydaylight.wiki.gg) o notas de parche / developer updates de Behaviour. **MEDICIÓN DE COMUNIDAD** = guías, datamine y trackers de la comunidad que recopilan los datos de la wiki. **INFERENCIA** = razonamiento nuestro sobre el dato. Toda cifra de BITCOIN PROTOCOL en este documento es **PROPUESTA** — pendiente de aprobación de Sr. Stone — y se presenta junto a su origen DbD.

**Nota de universo (la misma de la parte 1):** DbD es terror folk; BITCOIN PROTOCOL es terror cypherpunk financiero. Aquí se estudian **números y funciones**; la piel se reinventa. Nada de DbD (nombres, assets, texto) se incorpora al juego.

> **APROBACIÓN (Sr. Stone, 2026-12-19 13:21 AST):** Sr. Stone aprobó con un «Sí» la tabla «NUESTROS NÚMEROS» (§7) presentada en el chat. Los 30 valores dejan de ser PROPUESTA y pasan a ser la **especificación de trabajo vigente** del proyecto, ajustable — como todo lo numérico — cuando el playtest de Sr. Stone lo pida. Interpretación registrada por Jarvis; si el «Sí» se refería a otra cosa, esta aprobación se revierte sin coste.

---

## 1. Velocidades: la brecha que hace el juego

### 1.1 Las cifras de DbD

| Movimiento | Valor | Etiqueta |
|---|---|---|
| Superviviente corriendo | **4,0 m/s (100 %)** — es la referencia de todo el sistema | OFICIAL (wiki, *Movement Speeds*) |
| Superviviente caminando | **2,26 m/s (56,5 %)** | OFICIAL (wiki) |
| Superviviente agachado | **1,13 m/s (28,25 %)** | OFICIAL (wiki) |
| Superviviente arrastrándose (estado *dying*) | **0,7 m/s** | OFICIAL (wiki) |
| Killer clase estándar | **4,6 m/s (115 %)** | OFICIAL (wiki) |
| Killer clase lenta (poder a distancia o de zona) | **4,4 m/s (110 %)** | OFICIAL (wiki) |
| Killer clase de sigilo/acecho (p. ej., The Shape en modo acecho) | **4,2 m/s (105 %)** | OFICIAL (wiki) |
| Excepción: The Nurse | **3,85 m/s (96,25 %)** — más lenta que el superviviente | OFICIAL (wiki) |
| Embestida (*lunge*) del ataque básico | ×1,5 la velocidad del killer durante el golpe (4,6 → 6,9 m/s) | OFICIAL (wiki, *Attacks*) |
| Recuperación tras golpe acertado del killer | **2,7 s** (bajada de 3,0 s en el 6.1.0) | OFICIAL (wiki, *Attacks*; parche 6.1.0) |
| Recuperación tras golpe fallado u obstruido | **1,5 s** | OFICIAL (wiki, *Attacks*) |
| Impulso del superviviente al recibir un golpe | **1,8 s** de impulso de velocidad (bajado de 2,0 s en el 6.1.0); la magnitud se documenta comúnmente como +50 % | OFICIAL la duración; MEDICIÓN DE COMUNIDAD la magnitud |
| Salto de ventana del superviviente — rápido | **0,5 s** + notificación de ruido | MEDICIÓN DE COMUNIDAD (guías 2026 sobre datos de la wiki) |
| Salto de ventana — medio | **0,9 s** + notificación de ruido | MEDICIÓN DE COMUNIDAD |
| Salto de ventana — lento | **1,5 s**, silencioso | MEDICIÓN DE COMUNIDAD |
| Salto de ventana del killer | **1,7 s** por defecto | OFICIAL (wiki; ya en la parte 1) |
| Salto de pallet ya tirado — corriendo | **≈1,13 s** + notificación de ruido | MEDICIÓN DE COMUNIDAD |
| Salto de pallet ya tirado — caminando | **≈2,0 s**, silencioso | MEDICIÓN DE COMUNIDAD |
| Aturdimiento por pallet / rotura de pallet | **2 s / 2,34 s** | OFICIAL (parte 1, §2.2) |
| Bloodlust (persecución prolongada) | +0,2 / +0,4 / +0,6 m/s a los **15 / 25 / 35 s** de persecución | OFICIAL (parte 1, §3) |

### 1.2 La razón de cada cifra

- **Por qué el killer es más rápido, pero solo un 15 %.** La brecha estándar es de **0,6 m/s**: en línea recta y campo abierto, una ventaja de 10 m se agota en **≈17 s** (con 4,4 m/s, en ≈25 s). Es decir: **correr en línea recta siempre pierde, pero pierde despacio**. El superviviente no gana distancia corriendo — gana **tiempo** llegando a un loop, donde la geometría (él salta la ventana en 0,5 s; el killer en 1,7 s; él rodea el obstáculo por el lado corto) le devuelve metros que la velocidad pura le niega. Si la brecha fuera mayor (p. ej., 1,0 m/s), los loops no compensarían y la persecución sería un trámite; si fuera menor (0,2 m/s), el killer no cerraría nunca sin poder y las persecuciones se eternizarían hasta Bloodlust. El 115 % es el punto donde **la habilidad de ruta vale más que la velocidad**, sin que la velocidad deje de importar.
- **Por qué hay clases de velocidad.** La velocidad es **moneda de cambio del poder**: un killer con herramienta a distancia o de control de zona paga con 110 % (4,4); el de acecho paga con 105 % (4,2) mientras acecha; The Nurse, cuyo poder de teletransporte ignora la geometría, es la única que paga bajando del 100 % (3,85): si además corriera a 4,6, su poder no tendría coste. Regla extraíble: **todo sistema que ignora la distancia se paga con velocidad base**.
- **Por qué el agachado es el 28 %.** 1,13 m/s es lo bastante lento para que agacharse nunca sea una forma de huir, y lo bastante rápido para reposicionarse entre coberturas. Su precio no es solo tiempo: es que a esa velocidad no dejas marcas de arañazos (§5) — velocidad a cambio de invisibilidad estadística.
- **Por qué el salto rápido hace ruido y el lento no.** La ventana es un trueque **tiempo ↔ información**: 0,5 s y el killer sabe dónde estás; 1,5 s y no lo sabe, pero tu cuerpo está expuesto el triple de tiempo (y el killer puede agarrarte durante un salto lento). No hay opción dominante: hay decisión.
- **Por qué el golpe acertado castiga al killer con 2,7 s.** Sin esa recuperación, el killer encadenaría el segundo golpe sin dar ventana de escape: el primer golpe sería sentencia. Los 2,7 s + el impulso de 1,8 s del herido son **la distancia de la segunda oportunidad**: tras cada golpe, el superviviente gana unos metros garantizados y la persecución se «reinicia» en un loop cercano. El golpe fallado cuesta menos (1,5 s) porque ya pagó con no acertar.
- **Por qué Bloodlust existe si ya hay brecha.** Porque la brecha sola no cierra loops perfectos: un superviviente óptimo en un loop fuerte podría no ser alcanzado jamás. Bloodlust es el reloj que garantiza el fin (parte 1, §8.2 explica por qué **nosotros no lo copiamos**: nuestro Director cierra cambiando el entorno, no acelerando por decreto).

### 1.3 Adaptación a BITCOIN PROTOCOL — tabla de velocidades (PROPUESTA)

Nuestro GDD define los modos (caminar / correr / agacharse / aguantar la respiración, §3A) y la resistencia como miembro del trío anti-loop (§3I), pero **no fija cifras**: esta tabla las propone con la misma arquitectura de brecha de DbD.

| Actor / modo | DbD de origen | PROPUESTA BP | Razón |
|---|---|---|---|
| Jugador caminando | 2,26 m/s (andar) / 4,0 (correr) | **2,6 m/s** | Nuestro «caminar» es el modo normal de infiltración (el GDD lo define como movimiento normal, ruido bajo): debe servir para cruzar un bloque de ~10.000 m² sin ser un suplicio; queda por debajo de correr y por encima del andar de DbD |
| Jugador corriendo | 4,0 m/s = 100 % | **4,0 m/s** | Se conserva la referencia: toda la tabla enemiga se calcula contra este número, igual que en DbD |
| Jugador agachado | 1,13 m/s | **1,1 m/s** | Reposicionarse entre coberturas sin dejar rastro (§5); nunca una huida |
| Jugador aguantando la respiración | — (modo propio) | **0 m/s** (inmóvil) | Es un modo de silencio, no de desplazamiento (GDD §3A) |
| Jugador herido | DbD **no** reduce la velocidad del herido | **−10 %** (correr 3,6 m/s) | Desviación deliberada y declarada: nuestro perseguidor es una IA y nuestro coste corporal debe leerse en el cuerpo (GDD: «movimiento más lento y respiración más audible»). Se paga a cambio en información: el herido deja más canales abiertos (§5) |
| Jugador crítico | — | **−25 %** (correr 3,0 m/s) y visión afectada | El tercer estado del GDD es pre-captura: debe sentirse como tal sin ser todavía el fin |
| Banco Central — patrulla | — | **3,2 m/s** | Más lento que el jugador caminando despacio no: patrulla debe poder **evitarse** con ruta y sigilo; su amenaza es la red, no las piernas |
| Banco Central — investigación | — | **3,8 m/s** | Se acerca a investigar por debajo de la velocidad de huida: investigar no es perseguir |
| Banco Central — persecución | 4,6 m/s (115 %) | **4,6 m/s** | La brecha de 0,6 m/s íntegra: en campo abierto te alcanza en ~17 s por cada 10 m; en los loops, la arquitectura manda |
| Killer de tramo — clase estándar | 4,6 m/s (115 %) | **4,6 m/s** | Killers físicos de contacto (p. ej., la forma física que persigue en su tramo) |
| Killer de tramo — clase con poder de zona/a distancia | 4,4 m/s (110 %) | **4,4 m/s** | Quien controla zona o ataca a distancia paga 0,2 m/s (regla DbD: el poder se paga con velocidad) |
| Killer de tramo — clase de acecho | 4,2 m/s (105 %) | **4,2 m/s** en acecho | El sigilo se paga con velocidad mientras dura |
| Dron Scout | — | **5,2 m/s** | Más rápido que todos: su velocidad compra **información**, no daño; no puede bajar estados por sí solo (§2) |
| Dron Hunter | — | **4,8 m/s** | Persigue por encima de la brecha estándar, pero su función es acorralar hacia el Banco/killer, no ejecutar |
| Dron Guardian | — | **3,6 m/s** | Ancla de zona: lento a propósito; su amenaza es la cobertura, no la persecución (regla anti-Skull-Merchant de la parte 1, §8.5) |
| Resistencia del jugador (stamina) | DbD no tiene stamina de correr | **10 s de sprint continuo; recuperación completa en 8 s caminando** | El GDD (§3I) ya la exige como pata del trío anti-loop: es nuestro sustituto honesto de Bloodlust por el lado del jugador — el loop infinito se agota porque **tú** te agotas, no porque el enemigo acelere |

---

## 2. Golpes y estados de salud: dos impactos antes de caer

### 2.1 Las cifras de DbD

| Sistema | Valor | Etiqueta |
|---|---|---|
| Estados principales | **3**: Sano → Herido → *Dying* (derribado) | OFICIAL (wiki, *Health States*) |
| Golpes del killer para derribar | **2** (sano→herido, herido→derribado) | OFICIAL (wiki) |
| Estado especial *Deep Wound* (herida profunda) | Temporizador de desangrado de **20 s**; el temporizador **se pausa corriendo o remendando** (y en persecución) | OFICIAL (wiki, *Health States*; parche 2.4.0) |
| Remendar (*Mend*) — uno mismo | **12 s** | OFICIAL (wiki) |
| Remendar — un compañero | **8 s** | OFICIAL (wiki) |
| Curar un estado completo | **16 cargas a +1 c/s = 16 s** (un compañero) | OFICIAL (wiki) |
| Curar entre dos compañeros a la vez | **+2 c/s → 8 s** | OFICIAL (wiki) |
| Autocuración con penalización (perk *Self-Care*) | **+0,5 c/s → 32 s** (la mitad de velocidad) | OFICIAL (wiki) |
| *Dying*: arrastrarse | **0,7 m/s** | OFICIAL (wiki) |
| *Dying*: auto-recuperación | Hasta el **95 %** como máximo, a la **mitad** de velocidad de curación → **30,4 s** para llegar al tope; **nunca** puede levantarse solo del todo | OFICIAL (wiki) |
| *Dying*: desangrado total si nadie ayuda | **240 s** | OFICIAL (wiki) |
| Curar desde *dying* | Deja al superviviente en **Herido** (no en Sano) | OFICIAL (wiki) |
| El herido en DbD | **No pierde velocidad**; paga en información: charcos de sangre, gemidos audibles, un golpe de caer | OFICIAL (wiki, *Health States* / *Lockers*) |

### 2.2 La razón del sistema

- **Por qué dos golpes y no uno ni tres.** Con un golpe, el primer error sería el fin y nadie asomaría la cabeza: el juego se jugaría escondido y parado. Con tres, el killer no cerraría nunca contra cuatro supervivientes que se curan entre sí. **Dos** convierte el primer golpe en otra cosa: no es un castigo, es **un cambio de estado informativo y de mapa** — el herido grita, sangra, deja charcos, debe buscar cura (y curarse es tiempo que no repara generadores), y el killer sabe que esa presa ya vale doble presión. El primer golpe **crea la partida**; el segundo la cobra.
- **Por qué *Deep Wound* tiene temporizador que se pausa corriendo.** Es un reloj que castiga **quedarse quieto siendo inútil**, no huir: si corres, no te desangras; si te paras a remendar (12 s), tampoco. Lo que no puedes es ignorarlo. Y remendar es más rápido con ayuda (8 s) que solo (12 s): el sistema **subvenciona la cooperación** con un 33 % de descuento temporal, el mismo patrón que curar entre dos (8 s frente a 16 s).
- **Por qué el derribado puede recuperarse hasta el 95 % pero no levantarse.** El 95 % es una de las cifras más pensadas de DbD: el derribado **siempre tiene algo que hacer** (arrastrarse hacia ayuda, recuperarse) y su esfuerzo **casi** basta — pero el último 5 % exige a otro jugador. Nadie es autosuficiente en el suelo; nadie es un cadáver esperando. Y el desangrado de 240 s pone techo: ni siquiera el suelo es un escondite eterno.
- **Por qué curar desde el suelo te deja Herido.** Levantarse nunca es un reinicio gratis: vuelves a un golpe de caer, así que el rescate no borra la presión acumulada, solo la aplaza.

### 2.3 Adaptación a BITCOIN PROTOCOL — estados, impactos y tiempos (PROPUESTA)

Nuestro GDD ya fija **tres estados sin barra de vida** — Saludable, Herido («movimiento más lento y respiración más audible»), Crítico («visión afectada y riesgo de perder el conocimiento») — y una diferencia estructural con DbD: aquí no hay «segunda fase de gancho», hay **captura → celda de contención** (§3), y la muerte hace perder el progreso del nivel. La equivalencia propuesta:

| Sistema DbD | Equivalente BP (PROPUESTA) | Cifra propuesta | Razón |
|---|---|---|---|
| Sano → Herido (1.er golpe) | Saludable → Herido (1.er impacto del Banco o del killer) | **1 impacto** | Se conserva la ley de los dos impactos: el primero informa y presiona, no sentencia |
| Herido → *Dying* (2.º golpe) | Herido → Crítico (2.º impacto) | **1 impacto** | En Crítico ya estás a un contacto de la captura |
| — (en DbD el derribado espera recogida) | Crítico → **Captura** | **1 impacto más en Crítico**, o ser alcanzado por el Banco/killer durante el estado Crítico tras una persecución cerrada | Nuestro «tercer toque» no mata: **contiene**. La captura abre la secuencia de contención (§3), que es nuestro sistema de segundas oportunidades |
| Golpes de secuaces y drones | Los drones **no bajan estados por contacto**: el Scout nunca; el Hunter puede **derribar a un jugador en Crítico** (pasa a Incapacitado, §3); un secuaz del killer baja estado solo con su ataque principal, con la misma recuperación que el killer (2,7 s) | — | Si cada dron pudiera herir, la red entera sería un killer: los drones presionan, acorralan y delatan; **el daño con estado es privilegio del Banco y del killer** — la versión cypher de «el poder se paga»: aquí, el daño se reserva |
| *Deep Wound* (20 s, se pausa corriendo) | **Inestabilidad en Crítico**: al entrar en Crítico se abre una ventana de **30 s** de actividad (correr, hackear o ser estabilizado la mantiene a raya; quedarse inmóvil y sin hacer nada la consume) — si se agota, el jugador pierde el conocimiento y es capturado | **30 s** | Es el mismo reloj anti-pasividad con piel cypher: no es sangre, es el cuerpo fallando tras dos impactos; castiga esconderse a esperar, no huir |
| Curación altruista 16 s | **Estabilizar a un compañero**: Herido → Saludable en **16 s**; Crítico → Herido en **20 s** (solo un compañero puede hacerlo) | **16 s / 20 s** | Se hereda la cifra y su razón: ayudar cuesta el tiempo de un objetivo menor, y el rescatado de Crítico vuelve Herido, nunca nuevo |
| Autocuración penalizada 32 s | **Auto-estabilización** con baterías/herramientas del inventario: Herido → Saludable en **32 s**, con ruido bajo; en solitario, Crítico → Herido en **40 s** con ruido moderado | **32 s / 40 s** | La penalización del 50 % de DbD, intacta en espíritu; el caso solitario existe porque el solo debe ser siempre completable — pero es tan lento y ruidoso que el co-op sigue siendo el camino bueno |
| Recuperación en el suelo hasta el 95 % | El jugador **Incapacitado** (derribado por un Hunter en Crítico) puede arrastrarse a **0,7 m/s** y auto-recuperarse hasta el **95 %** en **≈30 s**; levantarse exige que un compañero complete el último tramo (**4 s**) o, en solitario, una herramienta de emergencia de un solo uso | **0,7 m/s; 95 %; 30 s** | Se copia la función entera porque es perfecta para co-op 1–5: el caído siempre juega, y el equipo siempre hace falta — en solitario, la herramienta de un solo uso sustituye al compañero sin regalar el levantamiento |

---

## 3. Rescates y segundas oportunidades: el gancho se convierte en contención

### 3.1 Las cifras de DbD

| Sistema | Valor | Etiqueta |
|---|---|---|
| Etapas del gancho | **3 etapas**; las etapas 1 y 2 duran **≈70 s cada una (≈140 s totales)** antes del sacrificio | MEDICIÓN DE COMUNIDAD (trackers actuales; la parte 1, §2.4 — históricamente fueron 60 s) |
| Etapa 1 | El colgado puede intentar liberarse solo: **4 % de éxito por intento**; cada intento fallido **cuesta el 16,67 % de la barra** restante | OFICIAL (wiki, *Hooks*) |
| Etapa 2 (*Struggle*) | El colgado debe superar *skill checks* de forcejeo para no acelerar su fin; solo otro superviviente puede sacarlo | OFICIAL (wiki) |
| *Wiggle* (ser cargado) | El medidor se llena a **+1 c/s** acertando los *skill checks* de forcejeo: **16 s** de aciertos continuos para soltarse; fallar un check **pausa** el avance; si el killer te suelta, el medidor gana **+25 %** al instante | OFICIAL (wiki, *Wiggle*) |
| Protección al ser descolgado (*basekit*) | Introducida en el **6.1.0**: *Endurance* **5 s** y **+7 %** de velocidad, cancelados por acciones conspicuas. Valor vigente según las notas del **10.1.X**: *Endurance* y **+10 % Haste durante 10 s** (antes 15 s), más *Elusive* **10 s** (nuevo; no aplica con las puertas alimentadas) | OFICIAL (notas de parche 6.1.0 y 10.1.X, wiki) |
| Anti-face-camp (7.3.0) | Medidor que se llena con el killer cerca; al llenarse, descuelgue propio con **100 %** de éxito + *Endurance* **15 s** | OFICIAL (parte 1, §2.4) |
| *Endurance* (efecto) | Un golpe que te derribaría te deja en su lugar con *Deep Wound*: la protección **absorbe un impacto** convirtiéndolo en herida con temporizador | OFICIAL (wiki, *Status Effects*) |

### 3.2 La razón del sistema

- **Por qué ≈140 s de gancho.** El gancho es la moneda de presión del killer: cada segundo de colgado es un segundo en que un superviviente no repara y otro debe ir a rescatar. ≈70 s por etapa ≈ el tiempo de casi un generador (90 s): el equipo contrario «paga» el rescate con progreso. Si el gancho matara en 30 s, rescatar sería siempre tarde; si durara 5 minutos, colgar no presionaría nada.
- **Por qué el intento propio es solo un 4 %.** El auto-descuelgue existe para que el colgado **tenga agencia**, pero a 4 % con coste de barra es una apuesta desesperada, no una estrategia: si fuera un 25 %, nadie rescataría a nadie y el sistema de equipo se vaciaría. La esperanza está calibrada para no sustituir al compañero.
- **Por qué existe la protección post-descuelgue.** Sin ella, la jugada óptima del killer era quedarse esperando y volver a tumbar al rescatado en 5 s (*tunneling*): el rescate no salvaba a nadie, solo movía la muerte unos metros. *Endurance* + velocidad breve convierte el descuelgue en **una segunda oportunidad real**: el rescatado puede perder un golpe «gratis» (convertido en *Deep Wound*) y ganar distancia — y se cancela con acciones conspicuas para que no se use como escudo para reparar en la cara del killer. Es la misma lección que el anti-face-camp: **toda conducta degenerada recibe un medidor o una ventana, no una súplica de deportividad**.

### 3.3 Adaptación a BITCOIN PROTOCOL — rescate de contención (PROPUESTA)

Nuestro GDD (§3D y §7) ya define la forma: si el Banco captura a un jugador, va a la **celda de contención**; los compañeros pueden **liberarlo**, y el capturado puede intentar **su propia secuencia de escape** — rescatar es una opción, nunca una obligación; si un secuaz o dron incapacita a un jugador, un compañero puede **reanimarlo** con tiempo y ruido; si **todos** los jugadores activos están capturados a la vez, el nivel se reinicia. Las cifras propuestas, espejo de las de DbD:

| Sistema DbD | Equivalente BP (PROPUESTA) | Cifra propuesta | Razón |
|---|---|---|---|
| Etapas de gancho ≈70 s × 2 | **Ventana de contención en 2 fases**: Fase 1 «Aseguramiento» — el sistema registra, sella la celda y prepara el traslado; Fase 2 «Traslado» — al cerrarse, el jugador pasa a contención profunda | **60 s + 60 s = 120 s** | Algo menos que los ≈140 s de DbD porque nuestro rescatador no cruza un mapa de 4 contra 1: cruza un bloque vigilado por una red. Al final de la fase 2: en co-op, ese jugador queda fuera del nivel (espectador hasta el siguiente bloque); en solitario, captura total = se pierde el progreso del nivel (regla ya fijada en el GDD) |
| Intento propio al 4 % con coste | **Secuencia de escape propio**: un puzzle corto de la celda (el «wiggle» cypher: no forcejeas, **falseas tu registro**); cada intento fallido **cuesta 15 s de ventana y genera ruido** que puede atraer a un dron | Probabilidad/coste espejo: intento = apuesta, nunca estrategia | La agencia del capturado existe, pero el camino bueno sigue siendo el compañero — la lección del 4 %, traducida a puzzle porque nuestro jugador es un hacker, no un forzudo |
| Descuelgue por compañero | **Liberación por compañero**: interacción sostenida en la consola de la celda | **6 s con ruido moderado** | Más cara que un descuelgue (hay que abrir una celda del Banco, no descolgar un cuerpo), lo bastante rápida para ser viable bajo presión |
| *Wiggle* 16 s | **Traslado a la celda**: desde la captura hasta la celda hay un traslado durante el cual el capturado ejecuta su secuencia de forcejeo digital; si la completa, el traslado se interrumpe y queda libre en estado Crítico | **16 s** de secuencia perfecta | Se hereda la cifra: 16 s es lo que tarda el Banco en mover un cuerpo por su propia instalación — y es la ventana en la que un compañero puede interceptar el traslado |
| Protección post-descuelgue (*Endurance* + velocidad, 10 s) | **Firma fantasma**: durante **10 s** tras ser liberado o escapar, el jugador no deja rastros de datos (§5), su señal no aparece en cámaras, y un impacto que lo capturaría **solo le baja un estado** en su lugar; se cancela si hackea un nodo, dispara o usa el EMP | **10 s** | Es *Endurance* con piel de red: la protección no es un escudo mágico, es que el Banco tarda 10 s en **volver a registrar** una firma que acaba de falsear su salida. Sin ella, la jugada óptima del sistema sería esperar en la puerta de la celda — nuestro *tunneling* — y el rescate no salvaría a nadie |
| Anti-face-camp (medidor → libertad) | **Medidor de exposición de la celda**: si el Banco o el killer permanecen apostados junto a la celda, el medidor de «presión de vigilancia» se llena y la secuencia de escape propio se acelera hasta garantizar la salida | Espejo funcional del 7.3.0 | La IA no «campea» por maldad, pero una patrulla mal puesta puede equivaler a ello: el sistema se corrige a sí mismo con un medidor, no con suerte |
| Reanimación (levantar del suelo) | Compañero reanima a un Incapacitado: **12 s con ruido moderado** (GDD §7: «con tiempo y ruido») | **12 s** | Entre la liberación (6 s) y la estabilización (16 s): levantar a alguien es más que abrir una celda y menos que curarlo |

---

## 4. El killer se acerca: el presagio

### 4.1 Las cifras de DbD

| Canal | Valor | Etiqueta |
|---|---|---|
| Radio de terror estándar | **32 m** | OFICIAL (wiki) |
| Radio de terror reducido (clase 110 %) | **24 m** habitual | OFICIAL / MEDICIÓN DE COMUNIDAD (wiki; recopilaciones) |
| Radio de terror de acecho (The Shape reworked) | **16 m** en modo Perseguidor; 32 m en modo Acechador/Incarnado | OFICIAL (wiki, *The Shape*) |
| Radio de terror nulo | Estado *Undetectable*: suprime radio de terror, mancha roja y lectura de auras (p. ej., The Wraith con capa, The Ghost Face en *Night Shroud*) | OFICIAL (wiki, *Status Effects*) |
| Latido | Dentro del radio, el latido **acelera y sube de volumen** al acercarse el killer: da **distancia, no dirección** | OFICIAL (wiki, *Terror Radius*) |
| Música de persecución | Capas de música que entran por proximidad y estado de persecución (la parte 1, §5, documenta las **4 capas**) | OFICIAL (parte 1) |
| *Lullaby* (aviso secundario de algunos killers, p. ej. The Huntress) | Una capa de aviso **más ancha que el radio de terror** (≈45 m en el caso de la Huntress) | MEDICIÓN DE COMUNIDAD |
| Mancha roja (*Red Stain*) | Cono de luz roja **delante** del killer que muestra hacia dónde mira su cuerpo | OFICIAL (wiki) |

### 4.2 La razón del sistema

- **Por qué 32 m.** El radio estándar es, aproximadamente, «lo que tardas en reaccionar y esconderte»: a 4,6 m/s, un killer que entra en tu radio tarda **≈7 s** en llegar a ti si viene directo — tiempo de dejar el generador, mirar alrededor y elegir cobertura. Con 16 m serían ≈3,5 s: solo viable para killers cuyo poder ya es el sigilo y que pagan esa cercanía con velocidad (105 %) o con condiciones. Con 48 m, el aviso llegaría tan pronto que nadie se sobresaltaría jamás y el mapa entero viviría en alerta falsa.
- **Por qué el latido no da dirección.** Es la decisión de información más importante de DbD (parte 1, §5 y §8.7): el presagio te dice **cuánto**, nunca **dónde**. Si diera dirección, el superviviente huiría en línea opuesta y el presagio sería un radar que resuelve el juego; al dar solo distancia, el presagio **crea una pregunta** («¿por dónde viene?») que se responde mirando — y mirar es exponerse. El terror de DbD es, en gran parte, esa pregunta repetida cada pocos segundos.
- **Por qué existe la mancha roja.** Es el canal simétrico: el killer también «presiente» por canales, y el superviviente necesita leer **la mirada** del killer para jugar alrededor de coberturas. La mancha roja convierte la dirección de la cabeza del killer en información pública y jugable (de ahí el *mindgame* de ocultarla mirando a una pared o caminando hacia atrás). Sin ella, asomarse sería una lotería.
- **Por qué el sigilo total cuesta.** Un killer sin radio de terror ni mancha roja (*Undetectable*) se acerca sin presagio: eso es tan fuerte que DbD lo vende siempre con un peaje — velocidad de acecho (105 %), un sonido propio que le delata (la campana del Wraith), o la necesidad de exponerse para activar el poder. **El silencio absoluto gratis no existe en DbD**: es la regla que más nos importa copiar.

### 4.3 Adaptación a BITCOIN PROTOCOL — señal de proximidad de vigilancia (PROPUESTA)

La parte 1 (§8.7) ya fijó la reconversión: radio de terror → **señal de proximidad de vigilancia** (interferencia, pulso de red, cámaras que giran), distancia sin dirección. Aquí van sus números:

| Anillo | Distancia | Qué percibe el jugador | Qué enemigo lo emite | Razón |
|---|---|---|---|---|
| Anillo exterior | **32 m** | Interferencia leve en su terminal: el HUD parpadea apenas, los sensores de la zona cambian su ritmo de barrido | Banco Central (cuerpo físico) y killers clase estándar | Espejo del 32 m: a 4,6 m/s son ≈7 s de reacción — el tiempo de soltar el nodo y elegir cobertura |
| Anillo medio | **16 m** | **Pulso de red audible** que se acelera al acercarse la amenaza (nuestro «latido»: es el tráfico de la red local saturándose) y las cámaras cercanas **giran hacia la amenaza**, no hacia ti | Banco, killers, dron Hunter | El canal principal de presagio: distancia sí, dirección no — la dirección se averigua mirando las cámaras, y mirar es exponerse, como con la mancha roja |
| Anillo interior | **8 m** | Interferencia fuerte: la imagen del terminal se rompe, el pulso es continuo, se oye la instalación «respirar» distinto | Todos los anteriores + dron Scout | A 8 m la amenaza es inminente: es el aviso de «muévete ya o escóndete ya», equivalente al latido al máximo |
| Radio reducido | **24 m** (anillos 24/12/6) | Los mismos canales, más tarde | Killers clase 110 % (poder de zona/a distancia) | Pagan su poder llegando «más cerca» antes de ser presentidos — el trueque de DbD, intacto |
| Sigilo | **0 m** de señal | Nada… salvo su peaje: el killer en sigilo se mueve al **105 %** y **emite un sonido propio** al entrar/salir del sigilo (un relé que canta, una firma que se registra) audible a **≈20 m** | El killer de acecho del tramo que corresponda | El silencio absoluto gratis no existe: se copia la regla del Wraith y su campana con piel de infraestructura |
| Drones | Scout **12 m** (solo anillo interior, débil); Guardian **12 m solo dentro de su zona** | El Scout casi no se presiente — su peligro no es él, es **lo que cuenta**; el Guardian solo «existe» como presagio en su territorio | Scout / Guardian | Un dron de reconocimiento con radio de 32 m sería un radar andante para el jugador: su sigilo relativo es su función |
| Mancha roja → | **Conos de sensor visibles**: el barrido de las cámaras y el haz de inspección del Banco/killer se **ven** en el mundo (polvo, vapor, el brillo del sensor) | El jugador lee la **dirección de la mirada** del sistema igual que el superviviente lee la mancha roja | Es el canal simétrico: el sistema también tiene una «mirada» pública y jugable; ocultarla (apagar su haz) le cuesta al Banco dejar de ver en esa dirección — el *mindgame* de DbD, diegético |

---

## 5. Escondites y cobertura: el inventario completo, y qué significa «que te encuentren»

### 5.1 Las cifras y reglas de DbD

| Elemento | Regla / cifra | Etiqueta |
|---|---|---|
| Casillero — entrar con prisa (*rushed*) | Mucho más rápido, pero crea **notificación de ruido fuerte** para el killer | OFICIAL (wiki, *Lockers*) |
| Casillero — entrar normal | Mucho más lento, **sin notificación**; aun así el chirrido de la puerta se oye si el killer está cerca | OFICIAL (wiki) |
| Casillero — registro por el killer | Registrar un casillero **vacío** cuesta **2,34 s** al killer | OFICIAL (wiki) |
| Casillero — si te encuentran dentro | El killer te **agarra y te carga al hombro** directamente (sin golpe previo): el escondite fallido convierte en captura | OFICIAL (wiki) |
| Casillero — jaula de Faraday | Dentro del casillero eres **inmune a la lectura de auras**; **no** suprime el *Killer Instinct* ni tus sonidos (respiración y gemidos se amortiguan, no se anulan) ni la sangre que dejaste al entrar | OFICIAL (wiki) |
| *Head On* (perk de casillero) | Tras **3 s** dentro, salir corriendo aturde al killer a **≤2,5 m** durante **3 s**; cuesta *Exhausted* **60/50/40 s**; si fallas, haces notificación de ruido | OFICIAL (wiki, *Head On*) |
| Pallets | Cobertura que **se consume**: aturde 2 s, el killer la rompe en 2,34 s o la saltas en ≈1,13 s (ruido) / ≈2,0 s (silencio) | OFICIAL / MEDICIÓN DE COMUNIDAD (§1) |
| Ventanas | Cobertura con presupuesto: el Entity Blocker cierra la ventana tras **3 saltos en una persecución** durante **30 s** solo para ti | OFICIAL (parte 1, §2.3) |
| Cobertura baja / agacharse | Agachado (1,13 m/s) rompes línea de visión tras cobertura baja y no dejas marcas | OFICIAL (wiki) |
| Marcas de arañazos (*scratch marks*) | Correr deja marcas visibles **solo para el killer** durante **10 s**; caminar o agacharse no deja | OFICIAL (parte 1, §5) |
| Charcos de sangre | El herido deja charcos periódicos que el killer puede seguir; dentro del casillero dejan de formarse, pero la sangre de la entrada delata el casillero | OFICIAL (wiki, *Lockers*) |
| Notificaciones de ruido fuerte | Salto rápido, casillero con prisa, pallet tirado, *skill check* fallado, descuelgue: el killer recibe una **burbuja visual en el lugar del evento** (alcance documentado de ≈48 m) que **no dice qué lo causó** | OFICIAL el sistema; MEDICIÓN DE COMUNIDAD el alcance |
| Cuervos | Cuervos posados que se asustan al pasar corriendo cerca = delación sonora/visual; los **cuervos ociosos** se acumulan sobre el superviviente que permanece demasiado tiempo inmóvil o escondido (anti-AFK) y al moverse los espanta con graznidos | OFICIAL el sistema (wiki, *Lockers* / *Crows*); cifra exacta en §8 sin verificar |
| La regla de oro | El killer juega en **primera persona, sin ayudas de posición**: todo lo que «sabe» llega por un canal declarado — ojos, marcas (10 s), sangre, ruido (burbuja), cuervos. No hay radar de jugadores | OFICIAL (diseño base del juego) |

### 5.2 La razón del inventario

- **Por qué el casillero es una apuesta y no un refugio.** Cada capa del casillero está diseñada para que esconderte **nunca sea gratis**: entrar rápido delata, entrar lento expone, estar dentro no apaga tus sonidos ni la sangre de tu entrada, el registro le cuesta al killer solo 2,34 s (lo bastante barato para que registre, lo bastante caro para que no registre todos), y si te encuentra, no hay golpe ni persecución: **captura directa**. El casillero perfecto no existe; existe el casillero *bien elegido en el momento justo*. Y su jaula de Faraday (anti-auras) protege del canal más «mágico» del juego, pero no de los canales físicos — la jerarquía es deliberada: **lo físico siempre puede contigo**.
- **Por qué «que te encuentren» es un sistema y no un sentido.** DbD podría haber dado al killer un sentido de detección; en su lugar construyó **una economía de rastros**: cada acción del superviviente tiene un precio en información (correr = marcas 10 s; herido = sangre; prisa = burbuja de ruido; quietud eterna = cuervos). El killer no «sabe»: **lee**. Por eso el juego funciona en primera persona sin ayudas — y por eso es imitable por una IA: nuestros canales deben poder enumerarse igual que los suyos.
- **Por qué la burbuja de ruido no dice qué la causó.** Si dijera «casillero», el killer iría directo; al decir solo «algo pasó aquí», obliga a interpretar contexto — y deja espacio al engaño (provocar un ruido falso en otra punta). La ambigüedad es una mecánica, no un defecto.

### 5.3 Adaptación a BITCOIN PROTOCOL — canales de detección, canal por canal (PROPUESTA)

Nuestro GDD ya declara los canales del Banco (visión, sonido §3F con propagación por habitaciones, sensores, cámaras) y la graduación de escondites (§3G: armario, bajo mesas, conductos, cuartos técnicos, zonas oscuras). La tabla los pone en correspondencia exacta con DbD y les da cifra:

| Canal DbD | Canal BP | Regla y cifra propuesta | Garantía anti-magia |
|---|---|---|---|
| Marcas de arañazos, 10 s, solo al correr | **Rastros de datos**: paquetes anómalos y registros de sensores de suelo que el Banco lee durante **10 s** tras tu paso corriendo; caminar o agachado no deja rastro consultable | **10 s** | El Banco los ve en su vista de red; el jugador puede **ver su propio rastro** en su terminal y aprender — el rastro es un registro con retardo, no un sentido |
| Charcos de sangre del herido | **Firma del herido**: respiración audible a mayor radio (GDD §3F) + goteo de firma térmica periódica que un dron cercano puede seguir | Respiración herido: radio ×1,5 sobre la base | Son canales físicos del GDD (sonido y sensores), no una aura |
| Burbuja de ruido fuerte (sin decir qué) | **Evento de ruido §3F**: salto rápido de ventana, cortador usado, puzzle fallado, puerta forzada, liberación de celda → el Banco recibe **posición del evento e intensidad, nunca identidad de la acción**, con propagación por habitaciones (no distancia euclídea) | Radios por tipo ya tipificados en el §3F del GDD (bajo/muy bajo/alto/extremo) | El Banco investiga el evento; si el jugador ya no está, encuentra el rastro frío — exactamente la ambigüedad de DbD, y la base de los señuelos del GDD |
| Cuervos que se asustan | **Sensores ambientales que se rearman**: pasar corriendo junto a un sensor de movimiento en reposo lo dispara con un destello visible también para el jugador | — | El sensor es infraestructura visible: se puede ver, evitar agachado, o disparar a propósito como señuelo |
| Cuervos ociosos (anti-AFK) | **Despertar de sensores por quietud**: permanecer **60 s** en el mismo escondite o sin cambiar de zona hace que los sensores locales «despierten» y empiecen a estrechar la zona de búsqueda del Banco sobre ese sector | **60 s** (PROPUESTA) | No revela tu posición: revela tu **sector**, y solo tras un minuto de quietud total — es la versión sistémica de la inspección de escondites por hábito que el Director ya hace (GDD §3D) |
| Casillero con prisa = ruido; normal = silencio y exposición | **Escondites §3G con dos entradas**: entrada rápida (ruido alto: evento §3F) o entrada cuidadosa (**2 s** expuesto, silenciosa) | **2 s** la entrada cuidadosa | El trueque tiempo↔información de DbD, con nuestros escondites graduados (el armario protege más y expone más al entrar; bajo la mesa es al revés) |
| Registro de casillero vacío: 2,34 s | **Inspección de escondite por el Banco/secuaz: 2,3 s** por escondite vacío | **2,3 s** | Inspeccionar cuesta lo bastante para no inspeccionarlo todo, y poco bastante para que inspeccione: el mismo filo que DbD |
| Si te encuentran en el casillero: captura directa | Si el Banco o el killer **abre tu escondite**, es **captura directa** a contención (sin pasar por estados); un dron que te descubre dentro solo te **delata** (marca el escondite para el Banco), no captura | — | La jerarquía física de DbD: el cuerpo captura; el sensor, informa |
| Jaula de Faraday anti-auras | Esconderse bloquea **cámaras y lectura de sensores de posición**, pero **no** apaga los canales físicos: el ruido que hiciste al entrar, el rastro que dejaste fuera, tu respiración si estás herido | — | Lo digital se apaga; lo físico permanece — la misma jerarquía |
| *Head On* (salida que aturde, con coste) | **Salida brusca**: tras **3 s** escondido, salir de golpe **deslumbra/aturde 3 s** a un secuaz o dron a ≤2,5 m; coste: ruido extremo (evento §3F) y no puede repetirse en **40 s** | **3 s / 3 s / 2,5 m / 40 s** | Contra el Banco (cuerpo principal) no aturde: solo rompe su línea de visión un instante — el Banco no se aturde con puertas, se le gana tiempo (parte 1, §8.3) |
| Agacharse tras cobertura baja | Nuestro agachado (1,1 m/s) tras mobiliario de la instalación rompe línea de visión de cámaras y del Banco; los conductos (§3G) son la cobertura total: cambian de zona pero **pueden tener sensores** | — | Cobertura = geometría + canales, nunca un estado de invisibilidad |

---

## 6. Trampas: el coste de no mirar

### 6.1 Las cifras de DbD

**The Trapper — trampas para osos (*Bear Traps*):**

| Parámetro | Valor | Etiqueta |
|---|---|---|
| Trampas iniciales / repartidas por el mapa | Empieza con **2**; hay **8** más desarmadas repartidas por el escenario; puede cargar **2** a la vez y ve el aura de todas sus trampas siempre | OFICIAL (wiki, *Bear Trap*) |
| Armar una trampa | **2,5 s** (0,5 agacharse + 1,5 armar + 0,5 levantarse); tras armar, **+7,5 % Haste durante 5 s** | OFICIAL (wiki) |
| Distancia mínima entre trampas | **1,5 m**; **3 s** de gracia tras armarla (ni él mismo la pisa) | OFICIAL (wiki) |
| Escape propio del atrapado | Cada intento dura **1,8 s** con **16,67 %** de éxito; máximo **6 intentos** (el sexto siempre funciona) | OFICIAL (wiki; datos vigentes 10.2.x) |
| Rescate por compañero | **1,5 s** | OFICIAL (wiki) |
| Desarmarla (otro superviviente, antes de que caiga nadie) | **3,5 s** | OFICIAL (wiki) |
| Efecto al caer | Inmoviliza; si estabas Sano, te deja **Herido** | OFICIAL (wiki) |
| Su propia trampa le atrapa a él | Si el Trapper pisa una trampa armada, queda atrapado hasta liberarse — y **suelta al superviviente que cargaba** | OFICIAL (wiki) |

**The Hag — trampas fantasma (*Phantasm Traps*):**

| Parámetro | Valor | Etiqueta |
|---|---|---|
| Trampas máximas | **10**, dibujadas en el suelo, visibles solo para ella | OFICIAL (wiki, *Blackened Catalyst*) |
| Activación | Se dispara al cruzar su área **sin ir agachado** (corriendo o caminando erguido); agachado **no** la dispara; interactuar con objetos dentro del área tampoco | OFICIAL (wiki) |
| Efecto al dispararse | Aparece un fantasma de barro que **arrastra tu cámara** hacia él (desorientación) y emite un **radio de terror falso de 8 m**; la Hag puede **teletransportarse** a la trampa disparada hasta a **48 m** | OFICIAL (wiki) |
| Borrarla | Agachado sobre ella, **4 s** de borrado silencioso | OFICIAL (wiki) |
| Add-ons como capa de ajuste (ambas) | Los add-ons mueven las cifras base unos puntos (armar más rápido, escape/rescate más lento, trampas que se rearman solas a los 2 s, trampas que infligen *Deep Wound* al escapar…) sin cambiar la estructura | OFICIAL (wiki, add-ons del Trapper y de la Hag) |

**Breve — otras trampas emblemáticas:** las trampas de *The Pig* (cepos de mandíbula invertidos con temporizador y llaves en cajas que hay que registrar: la trampa como **reloj personal** que te obliga a moverte por el mapa) y las de *The Skull Merchant* (drones de zona: la trampa como **territorio** — y el caso de estudio de la parte 1, §7, de lo que pasa cuando la zona hace óptimo no moverse). La función común de todas: **imponer un coste de atención** (hay que mirar al suelo y a las rutas) **y un coste de ruta** (la ruta corta puede estar cobrada), con contrajuego siempre declarado: verla, agacharse, desarmarla pagando tiempo, o rodearla pagando distancia.

### 6.2 La razón del sistema

- **Por qué el escape de la trampa es 16,67 % con tope de 6 intentos.** Es la misma filosofía que el 4 % del gancho pero más amable: la trampa no debe ser una sentencia ni un trámite. Con 16,67 % por intento de 1,8 s, el tiempo esperado de escape ronda los **3–4 intentos (≈6 s)** de ruido y exposición, con garantía matemática de salir al sexto: **el azar tiene techo**. Y el rescate del compañero (1,5 s) es diez veces más eficiente que el escape medio en solitario: otra vez, el sistema subvenciona el equipo.
- **Por qué armar cuesta 2,5 s y da Haste después.** Colocar la trampa es tiempo que el killer no patrulla: el coste se paga en **presencia de mapa**. El +7,5 % durante 5 s es la devolución parcial: Behaviour no quiere que armar se sienta como perder, quiere que se sienta como **invertir**.
- **Por qué la trampa atrapa a su dueño.** Es la regla de simetría que hace el sistema honesto: el suelo es peligroso para todos, y cargar a un superviviente sobre tus propias trampas es un riesgo real (soltarlo al pisarla). Una trampa que solo castiga al rival sería un muro invisible; una que castiga a ambos es **terreno**.
- **Por qué la trampa de la Hag se evita agachado y se borra en 4 s.** Su contrajuego es **postura y atención**: el jugador que mira al suelo y se agacha en las zonas calientes la desactiva gratis en información, pero paga en velocidad (1,13 m/s) y en 4 s de borrado expuesto. La trampa no caza al descuidado rápido: caza al que **nunca cambia de modo**.

### 6.3 Adaptación a BITCOIN PROTOCOL — nuestras trampas heredan la función (PROPUESTA)

Nuestro juego ya tiene su trampa emblemática dictada por Sr. Stone: **las bolsas de monedas de THE BANKER** — trampas que se atan a la pierna del jugador y se cortan con una cuchilla (habilidad definitiva aprobada, §3K del GDD) — y un segundo sistema de «trampa» sistémico: las **zonas de sensores y los drones Guardian**.

| Sistema DbD | Sistema BP (PROPUESTA) | Cifras propuestas | Función heredada |
|---|---|---|---|
| Trampa para osos (inmoviliza; escape con azar techado) | **Bolsa de monedas de THE BANKER**: al pisarla, la bolsa se cierra en la pierna: **ruido continuo de monedas** (evento §3F permanente mientras la lleves) y **−40 % de velocidad**; no inmoviliza del todo porque nuestro juego es de infiltración en solitario también: te convierte en un cascabel, no en una estatua | Corte propio con cuchilla: **3,5 s** quieto y expuesto (espejo del desarme de 3,5 s); un compañero la corta en **1,5 s** (espejo del rescate de 1,5 s) | El coste no es tiempo de suelo: es **información** — llevas una alarma en la pierna. El compañero vuelve a ser 2× más eficiente: la subvención al equipo de DbD, intacta |
| La trampa atrapa a su dueño | Las bolsas son **mercancía del Banco**: un secuaz que cruce una bolsa armada la dispara igual (se le ata a su unidad y su ruido lo delata ante… el propio jugador) | — | Simetría de terreno: el suelo cobra a todos |
| Trampa fantasma (se evita agachado; se borra en 4 s; avisa a su dueña) | **Zonas de sensor del suelo/red**: cruzarlas erguido o corriendo dispara una **alarma silenciosa para el jugador** — solo el Banco lo sabe (espejo del teletransporte de la Hag: el Banco no se teletransporta, pero **redespacha** su patrulla y sus drones a esa zona); agachado **no** se disparan; desactivar el sensor en su consola: **4 s** agachado junto a ella | **4 s** de desactivación | La trampa como coste de atención y de postura: el jugador que nunca se agacha ni mira el suelo vive alarmado; el que sí, paga en velocidad |
| Add-ons que ajustan cifras | **Variantes por tramo**: en tramos avanzados, las bolsas pueden llevar sello (cortarlas hace más ruido) o las zonas de sensor, doble anillo (hay que desactivar dos consolas) | Ajustes de ±, nunca de estructura | La capa fina de ajuste de DbD: se mueven números, no reglas |
| Trampa-reloj de The Pig | Nuestro temporizador de nodo que **explota** (GDD §3B) ya es esa función: una cuenta atrás personal que te obliga a moverte y decidir | Ya en el GDD | No hace falta importar la forma: la función ya vive en nuestro sistema central |

---

## 7. TABLA FINAL — «NUESTROS NÚMEROS» (todo PROPUESTA, pendiente de aprobación de Sr. Stone)

| # | Sistema | Valor BITCOIN PROTOCOL | Origen DbD |
|---|---|---|---|
| 1 | Jugador — caminar / correr / agachado | **2,6 / 4,0 / 1,1 m/s** | 2,26 / 4,0 / 1,13 m/s |
| 2 | Jugador herido / crítico (corriendo) | **3,6 / 3,0 m/s** (−10 % / −25 %) | DbD no penaliza; desviación declarada |
| 3 | Banco Central — patrulla / investigación / persecución | **3,2 / 3,8 / 4,6 m/s** | Killer 115 % = 4,6 m/s (brecha 0,6) |
| 4 | Killer de tramo — estándar / zona-distancia / acecho | **4,6 / 4,4 / 4,2 m/s** | Clases 115 / 110 / 105 % |
| 5 | Drones — Scout / Hunter / Guardian | **5,2 / 4,8 / 3,6 m/s** | La velocidad se paga/se cobra según función |
| 6 | Stamina de sprint | **10 s** de sprint; recarga en **8 s** caminando | Sustituto del jugador para Bloodlust (sin copiarlo) |
| 7 | Recuperación del perseguidor tras impacto acertado / fallado | **2,7 s / 1,5 s** | 2,7 s / 1,5 s |
| 8 | Impulso del jugador al recibir un impacto | **1,8 s** | 1,8 s (6.1.0) |
| 9 | Salto de ventana jugador — rápido / medio / lento | **0,5 / 0,9 / 1,5 s** (rápido y medio = ruido) | 0,5 / 0,9 / 1,5 s |
| 10 | Salto del Banco/killer | **1,7 s** | 1,7 s |
| 11 | Estados de salud | **3** (Saludable → Herido → Crítico → Captura) | 3 estados; 2 golpes para derribar |
| 12 | Impactos para bajar un estado | Banco/killer: **1 por estado**; drones: **no bajan estados** (Hunter derriba solo a un Crítico) | 1 golpe = 1 estado |
| 13 | Inestabilidad en Crítico (reloj anti-pasividad) | **30 s** de actividad para mantenerla a raya | *Deep Wound*: 20 s, se pausa corriendo |
| 14 | Estabilizar a un compañero | Herido→Saludable **16 s**; Crítico→Herido **20 s** | Curación altruista: 16 s |
| 15 | Auto-estabilización penalizada | **32 s** (y Crítico→Herido en solitario: **40 s**, ruidosa) | *Self-Care*: 32 s |
| 16 | Incapacitado: arrastre / auto-recuperación / techo | **0,7 m/s** / hasta el **95 %** en **≈30 s** / compañero completa en **4 s** | *Dying*: 0,7 m/s; 95 %; 30,4 s |
| 17 | Ventana de contención (2 fases) | **60 s + 60 s** | Gancho: ≈70 s × 2 etapas |
| 18 | Liberación por compañero / reanimación | **6 s** (ruido moderado) / **12 s** (ruido moderado) | Descuelgue rápido; levantar = tiempo y ruido |
| 19 | Escape propio de la contención | Puzzle con coste por fallo: **15 s de ventana + ruido**; traslado interrumpible en **16 s** de secuencia | Intento al 4 % con coste; *wiggle* 16 s |
| 20 | Protección post-rescate («firma fantasma») | **10 s** sin rastros ni captura por contacto; se cancela hackeando, disparando o con EMP | *Endurance* basekit: 10 s (10.1.X) |
| 21 | Señal de proximidad — anillos estándar | **32 / 16 / 8 m** (interferencia / pulso / interferencia fuerte) | Radio de terror 32 m; latido por distancia |
| 22 | Señal reducida / sigilo | **24 m** (clase con poder) / **0 m** con peaje: 105 % de velocidad + sonido propio a **≈20 m** | 24 m; *Undetectable* con coste |
| 23 | Rastro del que corre | **10 s** de rastros de datos; caminar/agachado no deja | Marcas de arañazos: 10 s |
| 24 | Escondites: entrada cuidadosa / inspección enemiga | **2 s** silenciosa / **2,3 s** por escondite vacío | Entrada lenta silenciosa / registro 2,34 s |
| 25 | Salida brusca de escondite | Aturde secuaz/dron ≤**2,5 m** durante **3 s** tras **3 s** escondido; recarga **40 s**; ruido extremo | *Head On*: 3 s dentro, 3 s de aturdimiento, 2,5 m |
| 26 | Despertar de sensores por quietud | **60 s** en el mismo escondite/zona → el sector se estrecha | Cuervos ociosos (anti-AFK) |
| 27 | Bolsa de monedas (Banker): penalización | **−40 %** de velocidad + ruido continuo hasta cortarla | Trampa para osos: inmoviliza y hiere |
| 28 | Cortar la bolsa: solo / compañero | **3,5 s / 1,5 s** | Desarme 3,5 s / rescate 1,5 s |
| 29 | Zona de sensor: desactivación | **4 s** agachado en su consola; agachado no la dispara | Borrar trampa fantasma: 4 s; agachado la evita |
| 30 | Inspección de escondites por hábito (Director) | El riesgo de un escondite **crece con su uso** (sin cifra: es la curva del Director, GDD §3D) | Entity Blocker: presupuesto por recurso |

---

## 8. Afirmaciones relevantes que quedaron SIN VERIFICAR

1. **Duración exacta de tirar un pallet** (la acción de derribo en sí, distinta de saltarlo): no localizada en fuente primaria en esta pasada; el estudio solo afirma lo verificado — aturdimiento 2 s, rotura 2,34 s, saltos ≈1,13/≈2,0 s.
2. **Duraciones numéricas de entrar en un casillero** (con prisa frente a normal): la wiki verifica la diferencia cualitativa y la notificación, no los segundos, en las fuentes consultadas.
3. **Temporizador exacto de los cuervos ociosos** (cuántos segundos de inmovilidad los acumulan): el sistema está verificado; la cifra (≈60 s según la comunidad) no se afirma — y nuestro 60 s de la fila 26 es PROPUESTA, no un dato de DbD.
4. **Duración de la interacción de descuelgue por un compañero**: no localizada en fuente primaria en esta pasada (el estudio no la afirma; nuestra liberación de 6 s es PROPUESTA con su propia razón).
5. **Velocidad del killer cargando a un superviviente**: consta que está estandarizada entre killers (wiki, *The Shape*), pero su valor no se afirma aquí.
6. **Radio exacto del área de efecto de la trampa fantasma** de la Hag: verificados activación, borrado (4 s), teletransporte (48 m) y radio de terror falso (8 m); el radio del área en metros no se afirma.
7. **Etapas del gancho en segundos oficiales**: los ≈70 s por etapa proceden de trackers de la comunidad (ya etiquetados así en la parte 1); Behaviour no publica la cifra como un único número en las fuentes consultadas.
8. **Magnitud del impulso tras recibir un golpe**: la duración (1,8 s) es oficial (parche 6.1.0); el +50 % es la cifra que documenta la comunidad, no confirmada en fuente primaria en esta pasada.
9. **Radio del *lullaby* de The Huntress (≈45 m)**: MEDICIÓN DE COMUNIDAD; se usa solo como ilustración de la capa de aviso secundario.

## Fuentes principales consultadas

- Wiki oficial de Dead by Daylight (deadbydaylight.wiki.gg): *Movement Speeds*, *Health States*, *Attacks*, *Wiggle*, *Hooks*, *Lockers*, *Head On*, *Bear Trap* (The Trapper), *Blackened Catalyst* (The Hag), *Terror Radius*, *Status Effects*, The Shape; notas de parche 2.4.0, 6.1.0 y 10.1.X.
- Parte 1 de este estudio (`ESTUDIO-DEAD-BY-DAYLIGHT-2026-12-19.md`): Bloodlust, Entity Blocker, anti-face-camp 7.3.0, capas de música, kill rate y metodología de balance.
- Recopilaciones secundarias sobre datos de la wiki (EntityBot — *Mechanics*; guías de comunidad 2026), siempre etiquetadas como MEDICIÓN DE COMUNIDAD donde sostienen una cifra.

*Fin del estudio — parte 2. Documento de diseño interno de BITCOIN PROTOCOL: se estudian los números y las razones de Dead by Daylight para construir los propios; ni nombres, ni assets, ni texto de DbD se incorporan al juego. Todas las cifras de la §7 son PROPUESTAS pendientes de aprobación de Sr. Stone.*
