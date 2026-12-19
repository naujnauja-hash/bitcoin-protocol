# DISEÑO DE SONIDO — BLOQUE 001 · LA BÓVEDA DE LOS DEUDORES

**Fecha:** 2026-12-19 · **Naturaleza:** documento de DISEÑO (papel). No contiene código ni modifica escenas ni el Sound Manager.
**Mapa que suena:** `DISENO-MAPA-BLOQUE-001-2026-12-19.md` — LA BÓVEDA DE LOS DEUDORES (THE UNDERGROUND, Acto I): núcleo validado de 2.592 m² + cáscara nueva hasta ≈10.012 m², 12 zonas (A–L), 3 nodos (B, D, F), dominio sistémico de THE BANKER.

**Autoridades y fuentes:**

| Fuente | Qué aporta |
|---|---|
| `GDD.md` §3F (Sistema de sonido) | El sonido es una mecánica completa: cada evento lleva posición de origen, intensidad, radio máximo de detección, tipo y duración; propagación por habitaciones, no solo distancia |
| `GDD.md` §3B–§3E | Nodos y su explosión, el Banco y sus estados, drones Scout/Hunter/Guardian, EMP y Flipper |
| `GDD.md` §3J | Cada arma tiene una identidad sonora distinta; ruido relativo del arsenal |
| `ESTUDIO-DBD-NUMEROS-Y-SISTEMAS-2026-12-19.md` §4 y §7 | La señal de proximidad de vigilancia (anillos 32/16/8, reducida 24, sigilo 0 con peaje) y la tabla «NUESTROS NÚMEROS» aprobada por Sr. Stone el 2026-12-19 13:21 AST (filas #21 y #22) |
| `DISENO-MAPA-BLOQUE-001-2026-12-19.md` §3.4, §4, §5, §6 | El carácter acústico de las 12 zonas, la colocación de cada elemento y la tabla de variables del mapa |
| Build, `scripts/audio/sound_manager.gd` | Los perfiles de ruido ya existentes (PROFILES: intensidad, radio, duración por tipo de evento), la propagación por zonas (×1,0 / ×0,65 / ×0,35) y las coberturas del núcleo (A–G) — este diseño **usa esos perfiles**, no inventa otros |
| `REGLA-DBD-POR-DEFECTO-2026-12-19.md` | Lo no decidido se define como en Dead by Daylight, marcado **ADOPTADO-DbD**: la función se imita, la forma se reinventa |
| `ART-BIBLE-V2-BORRADOR-2026-12-19.md` §3, §6, §7 | El rojo solo señala amenaza en puntos pequeños y nunca baña una sala — ni en alarma —; el naranja #F7931A es del ₿, los nodos y el dron aliado del Flipper |

**Convención de lectura:** cada pieza de este diseño declara su **FUNCIÓN** (qué trabajo hace en el juego: qué información da, a quién, y qué decisión provoca) y su **FORMA CYPHER** (cómo suena en este universo: el lenguaje de interferencia de radio/datos, de infraestructura financiera y de papel y agua de la Bóveda — nunca la forma de otro juego). Cuando un valor viene de la regla por defecto, se marca **ADOPTADO-DbD**. Cuando un radio ya existe en el build, se cita el perfil.

---

## 0. La gramática sonora del bloque — antes de las piezas

Cinco principios gobiernan todo lo que sigue:

1. **El lenguaje es la interferencia, no el corazón.** En este universo nadie escucha un latido: el jugador lleva una terminal, y la instalación es una red. Todo presagio, aviso y estado se expresa como **tráfico de datos, interferencia de radio, conmutación de relés, maquinaria de custodia y papel**. La función de cada sonido de Dead by Daylight que se adopta se traduce a ese lenguaje (tabla de reconversión del Estudio, Parte 1 §8).
2. **El sonido es un evento, no una atmósfera suelta.** Todo sonido con consecuencia es un **evento §3F**: posición del **evento** (nunca del jugador si no coincide), intensidad, **radio máximo de detección declarado**, tipo y duración. Los oyentes — el Banco Central y los drones Scout — reciben el evento ya propagado por zonas (mismo sector ×1,0 · adyacente ×0,65 · lejano ×0,35), con las coberturas y el eco de cada zona aplicados (§5 de este documento). **Ningún sonido de este diseño existe sin su radio o su disparador en la tabla resumen (§7).**
3. **Distancia sí, dirección no — también en el oído.** La señal de proximidad (§1) suena **centrada, sin paneo hacia la amenaza**: dice *cuánto* se acerca el peligro, nunca *por dónde*. La dirección se averigua mirando — los conos de sensor visibles, las cámaras que giran — y mirar es exponerse. Es la decisión de información más importante del diseño, y es **ADOPTADO-DbD** (el latido da distancia, no dirección).
4. **Rojo sonoro = solo amenaza** (regla dura, §6.1): el timbre «rojo» — el registro agudo, metálico y cortante reservado a la amenaza real — suena únicamente cuando hay una amenaza real y presente. Ni el ambiente, ni la interfaz, ni un error de puzzle pueden gastarlo.
5. **El ruido alimenta al Director.** Cada evento no solo puede ser oído en el momento: **queda registrado** como dato de hábito (qué zonas suenan, qué rutas se repiten, qué taller se usa). El jugador no solo es escuchado: es **contabilizado**. En la Bóveda de los Deudores, sonar es firmar el libro.

---

## 1. La señal de proximidad de vigilancia — el presagio

**FUNCIÓN (ADOPTADO-DbD):** es el radio de terror de Dead by Daylight con la piel cambiada — **señal de proximidad de vigilancia** (NUESTROS NÚMEROS #21 y #22). Su trabajo: dar al jugador tiempo de reacción proporcional a la distancia de la amenaza — a 4,6 m/s de persecución del Banco, el anillo exterior concede ≈7 s para soltar el nodo y elegir cobertura — sin regalarle nunca la dirección. Lo emiten el **Banco Central (cuerpo físico)** y los killers de clase estándar; los drones tienen su régimen reducido (§1.4).

**FORMA CYPHER general:** la señal no es música ni latido: es **el estado de la red local oído a través de la terminal del jugador**. Cuanto más cerca está la amenaza, más se degrada el enlace: primero parpadea, luego pulsa, al final se rompe. El jugador no «oye al monstruo»: **oye cómo su propia conexión se pudre** — que es exactamente lo que un sistema de vigilancia total le haría a un intruso.

### 1.1 Anillo exterior — 32 m: interferencia leve

| | |
|---|---|
| **Disparador** | Una amenaza emisora entra a ≤32 m del jugador |
| **Forma** | La terminal **crepita**: micro-cortes de datos esporádicos, un grano de estática fina sobre el silencio, el HUD parpadea apenas una vez cada pocos segundos. Fuera de la terminal, el mundo lo acompaña: los **sensores de la zona cambian su ritmo de barrido** (su chasquido de relé se desacompasaba levemente). Nada suena «a peligro» todavía: suena a **red con interferencias** |
| **Función** | Aviso de cortesía con tiempo: «algo grande se mueve en tu sector». Es el anillo de la decisión tranquila — terminar el segmento de puzzle o dejarlo, mirar hacia las cámaras, preparar la ruta |
| **Dirección** | Ninguna. La crepitación es idéntica venga la amenaza de donde venga |
| **Detección inversa** | Este anillo es **solo para el jugador**: es su terminal degradándose, no un ruido que él emita. El Banco no recibe nada por este anillo |

### 1.2 Anillo medio — 16 m: el pulso de red

| | |
|---|---|
| **Disparador** | La amenaza entra a ≤16 m |
| **Forma** | Entra el **pulso de red**: una secuencia rítmica de paquetes — *tac-tac… tac-tac* de conmutación, como un router saturado conteniendo tráfico — que **se acelera y gana cuerpo al acercarse la amenaza** dentro del anillo. Las **cámaras cercanas giran hacia la amenaza, no hacia el jugador**, y su servomotor se oye: la dirección se puede *inferir mirando las cámaras*, jamás del pulso mismo |
| **Función** | Es **nuestro «latido»** — el canal principal de presagio (**ADOPTADO-DbD** en función: acelera y sube al acercarse, da distancia sin dirección). Su trabajo es crear la pregunta — «¿por dónde viene?» — que solo se responde exponiéndose a mirar |
| **Dirección** | Ninguna en el pulso. La única pista direccional del anillo es física y visible/oíble en el mundo: el giro de las cámaras hacia la amenaza (el equivalente de la mancha roja: la «mirada» pública del sistema) |
| **Nota de mezcla** | El pulso **no es un corazón**: su timbre es seco, digital, de paquetes conmutados; si en prueba suena a latido, está mal construido y se rehace |

### 1.3 Anillo interior — 8 m: interferencia fuerte

| | |
|---|---|
| **Disparador** | La amenaza entra a ≤8 m |
| **Forma** | La imagen de la terminal **se rompe**: la interferencia se vuelve continua, el pulso se satura hasta ser casi un tono, y debajo se oye a la **instalación «respirar» distinto** — la presión del aire de los conductos cambia, un zumbido grave de infraestructura sube medio tono. Es el sonido de estar **dentro** del campo de vigilancia del cuerpo que se acerca |
| **Función** | «Muévete ya o escóndete ya»: a 8 m y 4,6 m/s quedan menos de 2 s si viene directo. Es el equivalente al latido al máximo (**ADOPTADO-DbD**) y el último aviso que el diseño debe: a partir de aquí, lo que salva al jugador es la arquitectura (racks, puertas, escondites), no el oído |
| **Dirección** | Ninguna. Ni siquiera aquí: regalar la dirección a 8 m convertiría el presagio en radar y mataría el escondite como decisión |

### 1.4 Los regímenes especiales de la señal

| Régimen | Valor | Forma y función |
|---|---|---|
| **Señal reducida** | **24 m** (anillos 24/12/6) | Para amenazas de clase con poder de zona/a distancia (NN #21/#22): los mismos tres anillos, comprimidos. La amenaza «llega más cerca» antes de ser presentida — es el precio que su poder paga en sigilo, y el jugador lo aprende por clase, no por personaje. En el 001 aplica a lo que el diseño de mapa reserve a esa clase; el Banco del 001 emite en estándar 32/16/8 |
| **Sigilo** | **0 m** de señal, **con peaje** | La amenaza en sigilo no emite ningún anillo. Pero **el silencio absoluto gratis no existe** (**ADOPTADO-DbD**, la regla del Wraith y su campana): el killer en sigilo se mueve al **105 %** y **emite un sonido propio al entrar y salir del sigilo** — en forma cypher: **un relé que canta y una firma que se registra**, un chasquido armónico de conmutación audible a **≈20 m** (NN #22). Quien esté a 20 m oye *que algo cambió de estado*, sin saber qué ni dónde está ahora. En el 001 este régimen es gramática del sistema (su killer de acecho pertenece a su tramo); se diseña aquí porque la señal del bloque debe nacer completa |
| **Dron Scout** | Solo anillo interior, débil, a **12 m** | El Scout casi no se presiente: su peligro no es él, es **lo que cuenta**. A ≤12 m se oye apenas su firma de enlace — un gorjeo de telemetría fino — porque un dron de reconocimiento con presagio de 32 m sería un radar andante para el jugador (Estudio 2 §4.3) |
| **Dron Guardian** | **12 m, solo dentro de su zona** | Fuera de la tesorería/esclusa que custodia, el Guardian no «existe» como presagio: su señal nace al entrar en su territorio, como un sistema de alarma perimetral que se arma. Dentro, su presencia se oye como barrido denso de sensor (§3.3) |
| **Dron Hunter** | Sin anillo propio en patrulla; su activación es un evento (§3.2) | **No aparece en el Bloque 001 ni en su capítulo** (su debut es al final del 004, GDD §5): se diseña su sonido en §3.2 como pieza del sistema, marcada fuera de este bloque |

### 1.5 La persecución — capas que entran por estado

**FUNCIÓN (ADOPTADO-DbD):** Dead by Daylight superpone capas de música por proximidad y estado de persecución. **FORMA CYPHER:** aquí no hay orquesta: hay **tráfico**. Al entrar el Banco en INVESTIGATE, el pulso de red gana una capa de consultas — paquetes de búsqueda que barren el sector. En SEARCH, la capa se densifica: la red «pregunta» por todas las terminales. En CHASE, el tráfico se satura hasta el ruido blanco rítmico de un enlace en denegación de servicio: la persecución suena a **la instalación entera intentando procesarte**. Al romperse la persecución (rastro perdido), las capas se retiran en orden inverso y queda, unos segundos, el pulso residual que se apaga — el jugador oye cómo la red «deja de buscarle» antes de que el diseño se lo confirme con nada más. Ninguna capa usa el timbre rojo (§6.1) salvo el instante de identificación visual, que es amenaza real por definición.

---

## 2. Los nodos de hackeo — B · D · F

Los tres nodos del bloque (posiciones validadas, diseño del mapa §4.1) comparten gramática y se distinguen por puzzle. Todos los sonidos de nodo son **eventos §3F con perfil del build**: el Banco y los Scout pueden oírlos según su radio y la propagación por zonas — hackear nunca es gratis para el oído.

**La gramática común (los cuatro momentos de todo nodo):**

| Momento | Forma común | Perfil / radio |
|---|---|---|
| **Progreso** | El trabajo del puzzle suena como **procesamiento real**: un murmullo de cálculo continuo, de baja intensidad, que crece en densidad con el avance. Cada segmento completado se confirma con un **bloque que se añade a la cadena**: un golpe seco de datos — *la confirmación* — grave, breve, inconfundible tras oírlo dos veces. El progreso se puede seguir **con los ojos cerrados** contando confirmaciones: eso es deliberado, porque el jugador debe poder mirar alrededor mientras hackea | `hack`: intensidad 0,35 · **radio 10 m** · continuo mientras se trabaja |
| **Error** | Un **hash rechazado**: chirrido corto de checksum fallido, la cadena se tensa y **suelta un eslabón** (el sonido inverso de la confirmación). El error es información para los dos lados: el jugador sabe que falló; el sistema registra un evento | `puzzle_error`: intensidad 0,6 · **radio 14 m** |
| **Temporizador** | Cada nodo tiene **45 s** (build; diseño del mapa §5.5). El temporizador **no suena** durante la mayor parte de la cuenta — un reloj constante haría el nodo inhabitable —: suena en dos umbrales. A **15 s**: la terminal introduce un pulso de aviso bajo, un latido *de máquina* (regular, frío, distinto del pulso de red de §1.2: este es cuadrado y sintético). A **5 s**: el pulso se duplica y entra la cuenta hablada por la propia máquina en tonos — cinco golpes descendentes. A **cero**: la explosión (§2.4) | El pulso de aviso es sonido **local de terminal** (lo oye el jugador junto al nodo; no es un evento para el Banco). La explosión sí es evento, y de los grandes |
| **Completado** | La cadena se cierra: las confirmaciones suenan **en cascada ascendente** y el fragmento se entrega con su firma (§2.1–2.3). El nodo queda en un silencio nuevo — deja de zumbar en su tono de espera — que el jugador aprende a reconocer como «este ya está» al pasar cerca después | `node_complete`: intensidad 0,4 · **radio 12 m** |

**La distinción que el GDD manda:** *fallar un puzzle no es dejarlo explotar* — penas distintas, sonidos distintos. El error (§ gramatica, 14 m) es un aviso privado entre el jugador y los oyentes cercanos. La explosión es un escándalo de instalación (40 m). El diseño sonoro jamás debe hacer que un error «suene a» explosión pequeña: el jugador tiene que saber, solo por el oído, cuánto ha pagado.

### 2.1 Nodo B — SERVER ROOM (zona B) · Hash Puzzle · fragmento `7F`

- **Progreso:** el puzzle es *encontrar la combinación*: cada intento suena como una **tirada de hash** — una ráfaga breve de cálculo que cae en un tono. Los intentos que «casi» aciertan (prefijo más largo coincidente) suenan **más largos y más graves**: la máquina tarda más en rechazar lo que casi es válido. El jugador aprende a oír la cercanía de la solución — es la única ayuda que el puzzle da, y es sonora.
- **Error:** el hash rechazado en su forma más pura: ráfaga cortada a mitad, *checksum* denegado.
- **Completado:** el hash válido **mina su bloque**: la cascada de confirmaciones termina en un golpe final más profundo — el bloque aceptado por la red — y el fragmento `7F` se firma con dos tonos (el «7» y la «F» como dos golpes de distinta altura: cada fragmento del bloque tiene su firma de dos notas, para poder distinguirlos de oído en el código final).
- **Contexto zonal:** la sala zumba con cobertura **0,25** (§5, zona B): el murmullo del puzzle se mezcla con el zumbido de los servidores — hackear en B es, sonoramente, esconderse dentro del ruido de la propia sala.

### 2.2 Nodo D — NETWORK ROOM (zona D) · Block Sequence · fragmento `A3`

- **Progreso:** el puzzle es *ordenar bloques*: cada bloque colocado suena como una **pieza de cadena que encaja** — percusión seca de datos, con altura según la posición en la secuencia. Colocar en orden correcto produce una **melodía mecánica ascendente** involuntaria: si la secuencia va bien, «suena bien»; el jugador lo nota antes de verlo.
- **Error:** un bloque fuera de orden **no encaja**: suena el golpe hueco del rechazo y la secuencia entera hace el sonido de **una cadena que se destensa** — hay que volver a tensarla. El error de D es el más «físico» de los tres: no es un chirrido, es un desarme.
- **Completado:** la secuencia completa se **reproduce sola una vez**, rápida, en orden — la cadena validándose en voz alta — y el fragmento `A3` se firma con sus dos tonos.
- **Contexto zonal:** espejo de B (cobertura **0,25**): mismo zumbido de red, pero la percusión de bloques se distingue del zumbido mejor que el murmullo de B — D es el nodo donde el jugador se oye trabajar con más claridad, y eso también lo oyen los demás.

### 2.3 Nodo F — CORE TERMINAL (zona F) · Private Key Fragment · fragmento `9C`

- **Progreso:** el puzzle es *reconstruir una clave a partir de pistas*: cada fragmento de clave probado suena como una **llave parcial girando en una cerradura digital** — un giro de tonos que, al acercarse a la clave correcta, deja de rozar y empieza a **deslizar**. El progreso de F es el más íntimo de los tres: suena cerca, bajo, como un secreto que se está forzando.
- **Error:** la llave falsa **se atasca**: un solo golpe sordo y la terminal deniega con el perfil de denegación de red ya existente en el build (`network_denied`: intensidad 0,45 · **radio 10 m** — más discreto que el error estándar: F castiga menos por error porque su peligro no es el error, es **quién patrulla la sala**).
- **Completado:** la clave gira entera: los fragmentos suenan **en acorde** por única vez en el bloque — la única consonancia plena del diseño de nodos — y el fragmento `9C` se firma. Es el sonido más «valioso» del 001 y debe sentirse así: F es la sala del panel ₿ y el spawn del Banco.
- **Contexto zonal:** F tiene la **mayor cobertura del núcleo (0,35)**: el zumbido de la Core Terminal tapa pasos y hackeo mejor que ninguna sala — el mejor sitio para hackear *si el Banco no está*, y el Banco **empieza** aquí. La tensión de F es exactamente esa frase, oída.

### 2.4 La explosión de un nodo — el temporizador a cero

Si el temporizador de 45 s llega a cero, el ordenador **explota** (GDD §3B; diseño del mapa §5.5): posición aproximada revelada, alarma, los drones investigan, el nivel de vigilancia sube. Su sonido es el **evento extremo** del sistema de perfiles: `explosion`: intensidad 1,0 · **radio 40 m** · 2,5 s — la onda de una máquina de custodia reventando: golpe eléctrico grave, lluvia de datos corruptos, y tras ella el **silencio roto** de la sala (el nodo muerto deja de zumbar: su ausencia se oye). A la explosión sigue la **alarma de seguridad** (`alarm`: intensidad 0,9 · **radio 35 m**): no un baño rojo sonoro continuo — la alarma del Banco es **institucional**: una voz de sistema sin inflexión y tonos de aviso espaciados, que se calla en cuanto el estado baja de SEARCH; una alarma que no se calla nunca dejaría de informar (y gastaría el timbre rojo, §6.1).

### 2.5 El código final y la esclusa (cierre del bloque)

La reconstrucción del código **a mano, en la puerta del este**, con los 3 fragmentos (`7F`·`A3`·`9C`): cada fragmento introducido suena con **su firma de dos tonos** (§2.1–2.3) — el jugador oye su propio inventario — y cada error de reconstrucción usa el perfil `final_error` (intensidad 0,7 · **radio 16 m**): reconstruir mal **delata más** que fallar un puzzle, porque la puerta es el sitio que el Banco vigila al final. La apertura del portal y el tránsito de la esclusa respiran presión (diseño del mapa §3.4, zona K): el sello de la esclusa es el perfil `airlock_lock` / `vault_seal` del build (intensidad 0,9 · **radio 30 m**) — el final del bloque suena a bóveda abriéndose, y todo el mapa lo sabe.

---

## 3. Los drones — los cobradores mecánicos de THE BANKER

En este capítulo los drones **son instrumentos de THE BANKER** (dictado de Sr. Stone, diseño del mapa §2.1): patrullan la deuda — nodos, archivo y extracción. Cada modelo tiene **tres estados sonoros** — presencia, detección, persecución — y una **firma de rotor y enlace** inconfundible: en este juego, un dron se identifica de oído antes que de vista, igual que cada arma tiene su identidad sonora (GDD §3J, regla 4).

**La gramática común de los tres:**

- **Presencia:** el rotor y el enlace de telemetría. El rotor da *distancia aproximada* por volumen (sonido físico en el mundo, con oclusión por zonas); el enlace da *estado* (su ritmo cambia según lo que el dron está haciendo). Presencia nunca da posición exacta a través de paredes: da **presencia en el sector**, propagada por zonas como todo evento.
- **Detección:** todo dron detecta **gradual** (el Scout acumula detección; no es instantáneo — diseño del mapa §5.2). Su sonido lo refleja: la telemetría **acelera sus consultas** a medida que la detección crece — el jugador que está siendo «leído» lo oye leerle, y puede romper la línea antes de que la lectura se complete.
- **Transmisión:** cuando un dron confirma al jugador, **transmite su posición al Banco por canal declarado** (GDD §3E): la transmisión se oye — un envío de datos denso, ascendente — porque es justo que el jugador sepa que acaba de ser **contado**. La transmisión no es instantánea ni mágica: es un sonido con duración, y matarla (EMP) a mitad es una jugada legítima.
- **Muerte/caída:** un dron derribado (PEACEMAKER, o el Guardian por `guardian_down`: intensidad 0,6 · **radio 16 m**) suena a máquina pequeña cayendo: rotor que se desafina hasta parar, un solo golpe contra el suelo, y su enlace cortándose a mitad de frase.

### 3.1 Scout — los ojos del cobrador (×3 en el 001)

| Estado | Forma cypher | Función / radio |
|---|---|---|
| **Presencia** | Rotor **ligero y alto** (es el dron rápido: 5,2 m/s), telemetría en gorjeos cortos y espaciados — un pájaro de datos que va contando el pasillo. Su presagio propio es solo el anillo interior débil a **12 m** (§1.4) | Se le oye patrullar de lejos por el rotor (sonido físico, atenuado por zonas); su peligro no es su cuerpo, es su libreta |
| **Detección** | Sus gorjeos se **acortan y se aceleran** según crece su detección acumulada (visión 11 m, gradual). Al completarla, la **transmisión**: envío denso al Banco, y el Scout se retira a distancia de observación — su trabajo era contar, no cazar | El jugador oye el contador subir: la detección del Scout es una **cuenta atrás audible** que se puede interrumpir perdiéndolo de vista |
| **Persecución** | El Scout **no persigue**: marca. Tras transmitir, su telemetría pasa a un modo de **seguimiento intermitente** — un gorjeo cada pocos segundos mientras mantenga contacto visual — que le dice al jugador «sigues contado» sin decirle dónde está el Banco que viene | Persecución delegada: el sonido de la persecución del Scout es, en realidad, la señal de proximidad del Banco (§1) entrando por los anillos |

### 3.2 Hunter — el perseguidor (NO está en el 001)

> **Registro deliberado:** el Hunter **no patrulla el Bloque 001 ni su capítulo entero**; su debut es al final del Bloque 004 (GDD §5; diseño del mapa §2.2 y §4.6). Su diseño sonoro se fija aquí porque la gramática de drones debe nacer completa, pero **ninguna de estas piezas suena en La Bóveda de los Deudores**.

| Estado | Forma cypher | Función / radio |
|---|---|---|
| **Presencia** | Rotor **más grave y cargado** que el Scout (4,8 m/s, construido para espacios pequeños): se oye **peso** donde el Scout oye prisa | Distinguible del Scout sin mirarlo: esa es su función |
| **Activación** | El evento ya existe en el build: `hunter_active` (intensidad 0,85 · **radio 26 m**) — un **despertar de caza**: el dron cambia de régimen con un aullido de telemetría que se afila, audible en todo el sector. Que su activación se oiga a 26 m es justicia: un perseguidor que se activa en silencio sería magia | Aviso amplio y honesto del cambio de régimen |
| **Persecución** | Persigue de verdad: su rotor **marca la distancia por ritmo** (más rápido y más presente al cerrar) y su maniobra de desalojo de escondites usa el perfil `hunter_flush` (intensidad 0,7 · **radio 16 m**): una ráfaga de aire y datos pensada para sacar al jugador de cobertura. Los drones **no bajan estados de salud**; el Hunter solo derriba a un jugador ya Crítico (NN #12) — su sonido de persecución amenaza **posición**, no vida, hasta ese caso | Es el único dron cuyo sonido de persecución usa casi el registro de amenaza — y aun así no gasta el timbre rojo hasta el contacto (§6.1) |

### 3.3 Guardian — el guardián de la esclusa (×1 en el 001, zona K)

| Estado | Forma cypher | Función / radio |
|---|---|---|
| **Presencia** | Rotor **lento y pesado** (3,6 m/s) y un **barrido de sensor denso y regular** — un pulso de inspección que recorre su zona como un faro lento. Su cobertura **rota** (20 s tesorería / 20 s esclusa): el barrido se oye **irse** cuando rota — el jugador aprende el horario del guardián con el oído | Su presagio solo existe **dentro de su zona (12 m, §1.4)**: entrar en la tesorería es entrar en su sonido |
| **Detección** | El barrido **se detiene sobre ti**: el pulso de inspección se fija, gana un segundo armónico y empieza a cerrarse — el sonido de un foco que se queda. Su escudo/maniobra de protección usa el perfil `guardian_shield` (intensidad 0,55 · **radio 14 m**); su señuelo/llamada, `guardian_lure` (0,7 · **18 m**) | Detección como **iluminación sonora**: no grita, **se queda mirando**, y eso se oye |
| **Persecución** | El Guardian no abandona su territorio para cazar el mapa: **expulsa**. Su persecución es corta y territorial — empuja al jugador fuera de la zona protegida con barrido continuo y rotor en régimen de carga — y si el jugador sale de la zona, el Guardian **vuelve a su rotación** y su sonido se normaliza. Derribado: `guardian_down` (0,6 · **16 m**) | Su sonido enseña su regla: no te quiere a ti, quiere **su puerta** |

### 3.4 El dron aliado del Flipper — el naranja sonoro

**FUNCIÓN:** el Flipper domina un dron enemigo y lo vuelve aliado **hasta que lo destruyan**, una vez cada dos bloques (usado en el 001 → vuelve en el 003; GDD §3E). El jugador debe poder saber **de oído y sin mirar** qué dron es suyo — en mitad de una persecución no hay tiempo de buscar el ojo naranja (Art Bible §7: ojo rojo puntual en hostiles, **naranja solo para el dron aliado**).

**FORMA CYPHER — la traducción sonora del naranja:**

- **El dominio:** usar el Flipper suena a **apretón de manos de frecuencias** (perfil `flipper`: intensidad 0,45 · **radio 12 m**): el dispositivo del jugador ofrece, el dron duda un ciclo entero — su telemetría hostil se desordena — y **acepta**: su firma cambia delante del jugador. Dominar no es instantáneo ni silencioso: es una negociación de un segundo que los oyentes cercanos pueden oír.
- **La firma aliada:** el dron dominado conserva su rotor (sigue siendo la misma máquina) pero su telemetría pasa al **registro cálido**: donde los hostiles emiten en el registro frío y cortante de la red del Banco, el aliado emite en un **armónico mayor, redondo, con el pulso del ₿** — la misma familia sonora que la carga de la Halvin-Gun y las confirmaciones de los nodos. Es, literalmente, el **naranja hecho sonido**: el único timbre cálido del bloque, reservado a lo que es del jugador, como el #F7931A es el único cálido visual.
- **Su trabajo sonoro:** el aliado **canta lo que ve** en su registro: su telemetría aliada marca detecciones enemigas con la versión cálida de los gorjeos del Scout — el jugador oye a *su* dron leer el sector por él. Cuando el sistema lo destruye, su caída suena como la de cualquier dron (§3, gramática) pero su enlace se corta con la firma cálida apagándose a mitad: el jugador oye **perder a los suyos** de forma distinta a derribar a los otros.
- **Regla dura:** ningún otro sonido del juego puede usar el registro cálido del aliado. Si todo suena cálido, nada es aliado (espejo sonoro de la regla visual del naranja).

---

## 4. THE BANKER en el 001 — su dominio sonoro

**El punto de partida, sin maquillar:** en el Bloque 001, THE BANKER **no está en persona**. Su encuentro cierra el capítulo en el 003; en la Bóveda manda su **dominio sistémico** — trampas, drones y el Ledger — y su **despacho sellado** en el Archivo (diseño del mapa §2.3 y §4.8). **Cómo se manifiesta físicamente en el 001 es un PUNTO ABIERTO de Sr. Stone**: se le presentará **en imagen** antes de construir, como manda la orden del Nivel 1 al 100 %, y este diseño **remite a esa decisión** — no la toma, no la anticipa y no diseña ningún sonido de «aparición» del Banker en el 001. Lo que sí diseña, completo, es **cómo suena su dominio**: el jugador debe terminar el bloque sabiendo de oído de quién es esta casa, sin que el dueño haya salido a escena.

### 4.1 Las bolsas de monedas — el tintineo que cobra

| Pieza | Forma | Función / radio |
|---|---|---|
| **La bolsa armada, en la oscuridad** | **Tintineo audible a 3 m** (variable de diseño del mapa §4.8): unas monedas que se rozan dentro de la bolsa cuando el aire de la instalación la mueve — apenas nada, un brillo de sonido. Con luz, la bolsa **brilla**; sin luz, **tintinea**: los dos sentidos cobran el mismo peaje | Es la didáctica del dominio: la primera bolsa (junto a la maquinaria de G, visible y fuera del camino obligado) enseña el brillo y el tintineo sin cobrar a quien aún no sabe. Radio de disparo: **0,9 m** al caminar o correr encima (se evita rodeándola; agacharse es para los sensores, no para las bolsas) |
| **La bolsa pisada** | El chasquido de la bolsa cerrándose en la pierna y el **primer cascabel**: monedas sueltas contra el suelo | El instante del contrato: pisaste sin mirar, y el suelo te ha firmado |
| **La bolsa puesta — el ruido continuo** | **Ruido continuo de monedas** a cada paso: el jugador se convierte en un cascabel (NN #27: **−40 % de velocidad + ruido continuo** hasta cortarla). Su evento es **permanente mientras se lleva**: cada paso emite con el perfil de pasos **amplificado por el tintineo** — caminar con la bolsa suena más que correr sin ella en zona silenciosa | El coste de la trampa no es el suelo: es la **información**. La bolsa es la única pieza del bloque que convierte al jugador en emisor continuo contra su voluntad — y el Director lo contabiliza paso a paso. Un secuaz que pise una bolsa la dispara igual (simetría del terreno): su tintineo lo delata ante el propio jugador |
| **El corte** | Cortarla con una hoja: **3,5 s solo / 1,5 s con compañero** (NN #28) — el sonido es íntimo y tenso: la tela que se tensa, la hoja que busca el nudo, y al final **las monedas cayendo a puñado sobre el suelo**, un solo derrame sonoro que también es un evento (cortarse la bolsa **anuncia el final del ruido con un último ruido**: nada es gratis ni al liberarse) | El silencio que sigue al corte es el sonido más elocuente de la pieza: el jugador oye su propia ausencia de cascabel y entiende lo que ha estado pagando |

### 4.2 El despacho sellado — el silencio del dueño (zona J)

El despacho del Banker (J centro-norte, tras la puerta de bóveda rotulada BITCOIN de su imagen oficial) está **sellado** en el 001. Su diseño sonoro es, deliberadamente, **un silencio con marco**:

- **La puerta no suena a hueco: suena a macizo.** Acercarse al despacho es el único punto del Archivo donde el papel y el polvo (§5, zona J) se cortan contra una superficie que no devuelve nada: la puerta de bóveda **absorbe** el sonido del callejón. El jugador nota el despacho primero como un **agujero acústico** en la pared norte.
- **Ningún sonido sale del despacho.** Ni pasos, ni voz, ni maquinaria de oficina. Este diseño fija expresamente lo que el despacho **no** puede hacer: no puede emitir ningún sonido que sugiera una posición, una presencia o una actividad de THE BANKER en su interior — porque **el diseño no ha decidido que esté ahí** (§2.3 del mapa: la decisión es de Sr. Stone y se presenta en imagen). Un despacho que «respirara» sería una revelación por magia, y además una mentira de diseño si la decisión final es que el Banker no pisa el 001.
- **Lo único que suena en el despacho es su puerta como objeto**: si el jugador la examina, el metal frío de la bóveda responde con el golpe sordo de lo que no se va a abrir — el perfil de bóveda del build (`vault`: intensidad 0,5 · **radio 12 m**) pertenece a los cierres del mapa, y su sello mayor (`vault_seal`: 0,9 · **30 m**) a los cierres de fin de fase. Tocar la puerta del dueño **hace ruido en su casa**: hasta curiosearle el despacho le cuesta información al jugador.

### 4.3 Los terminales del Ledger — el libro que se consulta y que te apunta

Dos terminales (sala del Ledger de J y tesorería de K): consultar el libro (3 s, **ruido bajo de hackeo** — perfil `ledger_entry` del build: intensidad 0,5 · **radio 14 m**) muestra el **estado** de las zonas (qué zonas están «calientes» según el Director) — **nunca posiciones** de nadie. Su forma: papel digital — el paso de páginas de un libro mayor que no es de papel, asientos que se escriben con golpe de sello (`settlement_seal`: 0,95 · **30 m** es el sello mayor del sistema, reservado a los cierres de liquidación del capítulo, no a una consulta). Consultar el Ledger **deja registro**: el Director anota la costumbre, y el propio sonido de la consulta — ese sello pequeño, ese asiento — es la firma del jugador en el libro del Banker. La información de estado es gratis en contenido y pagada en hábito: así suena la contabilidad como amenaza.

### 4.4 Lo que el Banker NO suena en el 001 (registro expreso)

- **No tiene tema, ni motivo, ni presagio propio** en este bloque: la señal de proximidad del §1 pertenece al Banco Central y a las clases estándar; atribuirle al Banker un anillo propio en el 001 implicaría un cuerpo emitiendo en el mapa, y ese cuerpo no está decidido.
- **Su regla del −15 %** (su habilidad aprobada y definitiva: cada impacto suyo reduce un 15 % la velocidad de reparación de computadoras) **no suena en el 001**, porque se aplica donde él golpea — su encuentro del 003. En el 001 su presión es trampas + drones + Ledger, y suena exactamente a eso.
- Cuando su manifestación se decida y se presente, su firma sonora se diseñará **con** esa decisión y con su clase de velocidad dentro de la banda aprobada (NN #4), no antes. Este documento deja el hueco **reservado y en silencio**, que es la única forma honesta de reservarlo.

---

## 5. Ambiente por zona — las 12 zonas A–L

El sistema de zonas del build (Sound Manager) ya gobierna el núcleo A–G con rectángulos y carácter acústico; la cáscara H–L entra con el mapa nuevo y se registra en el mismo sistema (diseño del mapa §3.4). La propagación entre zonas es la del build: **mismo sector ×1,0 · sector adyacente ×0,65 · sector lejano ×0,35**, y cada zona aplica su **cobertura** (cuánto tapa los sonidos suaves: pasos y hackeo — nunca las explosiones) o su **eco**.

Para cada zona: **capa base** (lo que suena siempre), **eventos** (lo que suena a veces), **qué enmascara** (qué sonidos del jugador tapa) y **qué delata** (qué sonidos entrega a los oyentes con ventaja).

### A · ENTRY — el corredor inundado (128 m²) ●

- **Capa base:** agua hasta el tobillo en movimiento mínimo: el goteo de la infraestructura y el roce del agua contra los muros del corredor. Es la primera cosa que el jugador oye del bloque tras la recepción, y es agua: la Bóveda se presenta mojándose los pies.
- **Eventos:** cada paso del jugador es un **chapoteo** — en A no hay paso silencioso sobre el agua, solo paso más o menos lento.
- **Qué enmascara:** nada. El agua no tapa: **amplifica**. El carácter de A es **chapoteo +0,15 de intensidad** sobre caminar y correr (perfiles del build): el corredor cobra un recargo sonoro por cruzarlo.
- **Qué delata:** la llegada misma. Cruzar A corriendo es anunciar la entrada a todo el sector sur (MISS BUNNY lo advierte en su recepción, con información real: «el corredor de entrada chapotea»). La garganta no tiene escondite (diseño del mapa §4.2): su seguridad es cruzarla bien, y «bien» se oye.

### B · SERVER ROOM — la sala del Nodo B (≈216 m²) ●

- **Capa base:** el **zumbido de los servidores**: ventiladores y fuentes en un acorde grave y continuo, el más «eléctrico» del núcleo.
- **Eventos:** los racks ciclan sus ventiladores por oleadas — el zumbido **respira** en periodos largos, subiendo y bajando de densidad.
- **Qué enmascara:** **cobertura 0,25** sobre pasos y hackeo: los sonidos suaves del jugador se disuelven en el zumbido. Hackear el Nodo B dentro de su propia sala es trabajar dentro del ruido de la sala (§2.1).
- **Qué delata:** todo lo que supere la cobertura — errores (14 m), salidas bruscas, disparos — sale de B limpio. Y la cobertura tiene un filo: cuando el zumbido **baja** en su ciclo, la sala queda desnuda unos segundos; el jugador que aprendió el ciclo trabaja con la marea del zumbido, no contra ella.

### C · WEST HALL — el pasillo oeste (≈594 m²) ●

- **Capa base:** casi ninguna: el silencio institucional del pasillo, con el agua y el zumbido de los vecinos llegando atenuados por zonas (×0,65/×0,35). En C se oye **lo que pasa en C**.
- **Eventos:** los del jugador y los de quien patrulle: pasos, puertas, el taller del oeste (§5, nota de estaciones).
- **Qué enmascara:** **nada — cobertura 0**. Es la zona honesta del mapa: cada ruido que haces es tuyo, entero, sin descuento.
- **Qué delata:** todo, a su radio de perfil sin rebaja zonal. C es donde el jugador aprende el precio real de sus sonidos antes de que las coberturas de B/D/F le enseñen los descuentos. Su silencio también es un recurso: en C se **oye venir** — la señal y los rotores llegan legibles porque nada los tapa.

### D · NETWORK ROOM — la sala del Nodo D (≈216 m²) ●

- **Capa base:** zumbido de red, espejo de B pero de **conmutación** en vez de ventilación: chasquidos de relé lejanos dentro del muro de sonido, un tráfico que se oye pensar.
- **Eventos:** ráfagas de enrutamiento cuando el sistema mueve datos entre la cámara norte y el resto del piso — la sala tiene «conversaciones» propias a las que el jugador se suma o se resta.
- **Qué enmascara:** **cobertura 0,25**, espejo de B.
- **Qué delata:** la percusión del Block Sequence (§2.2) se recorta sobre el zumbido con más claridad que el murmullo del Hash Puzzle en B: en D, el jugador **se oye trabajar**, y esa claridad es simétrica — también la oyen los oyentes dentro del radio.

### E · EAST HALL — el pasillo este (≈594 m²) ●

- **Capa base:** silencio institucional, espejo de C, con una diferencia: en E está el **portal de salida** y el procesador de basura del este, y ambos tienen su respiración propia en espera (el procesador frío huele a nada y suena a menos: una máquina aguardando materia).
- **Eventos:** los del jugador; el procesador al trabajar (15 s de ruido continuo de máquina por unidad de SCRAP FUEL — el coste sonoro del combustible se paga aquí o en su estación gemela); la puerta del este al final del bloque (§2.5).
- **Qué enmascara:** nada — **cobertura 0**, espejo de C.
- **Qué delata:** todo, sin rebaja. E es el pasillo del final del bloque: su silencio hace que la fase de presión (SEARCH sostenido sobre el sector de salida, diseño del mapa §4.9) se oiga venir paso a paso — en E, el jugador escucha su propia cuenta atrás sin que nadie se la narre.

### F · CORE TERMINAL — la sala del Nodo F (≈252 m²) ●

- **Capa base:** el zumbido **mayor** del núcleo: la Core Terminal zumba como zumba el corazón de una custodia — grave, denso, con el panel ₿ presidiendo también en sonido: bajo el zumbido hay un **pulso eléctrico cálido** apenas perceptible, la única nota «de ₿» del ambiente del bloque (la familia sonora de las confirmaciones y del dron aliado, en su mínima expresión).
- **Eventos:** el spawn del Banco: cuando el cuerpo del Banco está en F, la sala entera es su señal de proximidad (§1) sin distancia que valga.
- **Qué enmascara:** **cobertura 0,35 — la mayor del núcleo**: pasos y hackeo se hunden en el zumbido mejor que en ningún sitio. El mejor sitio para hackear *si el Banco no está* (§2.3).
- **Qué delata:** la paradoja de F es que su cobertura protege del oído y su dueño protege con la presencia: lo que F tapa en sonido lo entrega en riesgo de encuentro. Y la cobertura nunca tapa explosiones: un nodo que explota en F explota para todo el mapa (40 m).

### G · CENTRAL HALL — el salón de looping (≈693 m²) ●

- **Capa base:** la maquinaria central del salón en régimen bajo y el **espacio** mismo: G es el único sector abierto y alto del núcleo, y suena a nave — cada sonido nace con su cola.
- **Eventos:** la maquinaria de loop, las puertas de persecución de la columnata (forzarla le cuesta al Banco 3,0 s y se oye forzándola), los racks al caer (§6.2), la primera bolsa de monedas junto a la maquinaria (§4.1).
- **Qué enmascara:** nada por cobertura — G castiga por la vía contraria: **eco ×1,25: el radio de cualquier ruido crece un 25 %** dentro del salón. Correr en G se oye en las zonas adyacentes como si fuera más cerca.
- **Qué delata:** todo, y más lejos. G es el salón de las persecuciones y los loops: el jugador gana tiempo con la arquitectura y lo paga con alcance sonoro. El eco también trabaja para él: en G se oye **venir** al Banco con la misma ventaja — la señal y los pasos del cuerpo llegan con su cola de eco inconfundible, y leer esa cola es la habilidad del salón.

### H · EL MUELLE DE RECEPCIÓN (≈1.827 m²) ○

- **Capa base:** dos salas en una zona. El **muelle**: infraestructura de descarga en reposo activo — cadenas, un montacargas que cicla, metal que se asienta. La **recepción**: cortesía institucional, el silencio caro de un vestíbulo del Banco, con la presencia de MISS BUNNY (su recepción es escena de personaje: su voz y su escena son capa de personaje, no de este diseño de sistemas; lo que aquí se fija es el **espacio acústico** que la rodea).
- **Eventos:** el **ruido industrial intermitente del muelle**: ráfagas de maquinaria que arrancan y paran sin horario fijo.
- **Qué enmascara:** el muelle tapa **a ráfagas**: durante una ráfaga, los sonidos suaves del jugador quedan cubiertos (cobertura temporal, no constante — su valor fino se fija al construir la zona, como corresponde a una zona ○); entre ráfagas, el muelle es tan honesto como C. Moverse con las ráfagas es la habilidad del sitio — la misma lección que la Cisterna enseña con ritmo fijo, aquí en versión aleatoria.
- **Qué delata:** la recepción no delata a propósito: es **zona sin cámaras ni patrulla** (el Banco no entra; la cámara H-1 vigila el muelle, no el interior) — el primer respiro del bloque es seguro por diseño. Su silencio tiene función: en la recepción el jugador oye, por primera vez y sin interferencias, **cómo suena él mismo** — sus pasos, su equipo — antes de entrar en la instalación.

### I · LA CISTERNA (≈1.449 m²) ○

- **Capa base:** el vaso inundado: **chapoteo en todo el vaso** (como A, pero grande) y las **bombas** del cuarto de bombas marcando un **ritmo fijo** de trabajo — golpe, aspiración, golpe — que estructura todo el sonido de la zona.
- **Eventos:** las compuertas del canal (reapertura del Banco: 6,0 s con **ruido alto, radio 22 m** — perfil `floodgate` del build), el cruce del canal con su zona de sensor, las dos islas de bombas como obstáculos de loop.
- **Qué enmascara:** las bombas tapan **a ritmo fijo**: su golpe cubre los sonidos suaves en su ventana exacta de cada ciclo. **Moverse al ritmo de la bomba es la habilidad del sitio** (diseño del mapa §3.4): el jugador que sincroniza sus pasos y su recogida con el ciclo de bombeo trabaja gratis; el que no, paga chapoteo entero.
- **Qué delata:** el chapoteo entre golpes de bomba: en I, el silencio entre ciclos es tan revelador como el ruido — un chapoteo **fuera de ritmo** es una firma que cualquier oyente del sector reconoce como «alguien se mueve en el vaso».

### J · EL ARCHIVO DE LA DEUDA (≈2.028 m²) ○

- **Capa base:** **el silencio de papel**: papel y polvo. La zona más silenciosa del mapa en capa base — el aire de archivo, denso, sin maquinaria — rota solo por el roce lejano de las estanterías y el goteo que se filtra desde el núcleo. La luz entra en haces entre estanterías; el sonido, en callejones: cada callejón de estanterías es un pasillo acústico propio dentro de la zona.
- **Eventos:** el Scout 3 barriendo los callejones que las cámaras no ven fijos; los terminales del Ledger (§4.3); los racks del archivo al caer (R2); el despacho sellado como agujero acústico (§4.2); las bolsas ante los arcos de B y D (§4.1).
- **Qué enmascara:** el papel **amortigua lo agudo**: dentro de los callejones, los sonidos pierden filo con la distancia más rápido que en el núcleo (la atenuación por zonas ya lo cobra: J es cáscara, y llegar a ella desde el núcleo paga el ×0,65/×0,35). Pero su silencio base hace que **cualquier sonido propio se recorte nítido** para quien esté en el mismo callejón: J protege de lejos y expone de cerca.
- **Qué delata:** trabajar en el archivo — consultar el Ledger, derribar el rack, pisar la bolsa del arco — suena **solo**, sin zumbido que lo arrope. J es la retaguardia de los nodos y el corazón del dominio del Banker, y suena exactamente a eso: a un sitio donde todo lo que haces queda **asentado en el libro**.

### K · LA TESORERÍA Y LA ESCLUSA (≈1.058 m²) ○

- **Capa base:** la zona más «banco moderno» del piso: **fría, ordenada, vigilada** — climatización fina, el barrido del Guardian (§3.3), los sensores de la tesorería en su espera electrónica casi subliminal. K suena a dinero guardado por máquinas que no duermen.
- **Eventos:** el Guardian rotando (20 s tesorería / 20 s esclusa: su barrido se oye cambiar de sala); la bolsa de la aproximación a la esclusa; la **esclusa que respira presión** en el final del bloque: al iniciarse la reconstrucción del código, la esclusa empieza a ciclar su presión — el jugador oye el final del bloque **presurizándose** antes de abrirse (§2.5).
- **Qué enmascara:** poco y a propósito: la tesorería no tapa pasos; su climatización tapa solo el registro más suave del movimiento agachado **junto a las consolas** — el rincón de la consola de la esclusa (donde está la mesa-escondite y el hueco deliberado de la cámara K-2) es el único bolsillo amable de la zona.
- **Qué delata:** casi todo, y con testigos: entre el Guardian, la cámara K-1/K-2 y la zona de sensor de la aproximación, K es la zona donde sonar sale más caro por metro. Su diseño sonoro lo subraya: en K no hay cobertura que culpar — si te oyen, te oyeron **a ti**.

### L · EL ANILLO DE MANTENIMIENTO (≈1.058 m²) ○

- **Capa base:** penumbra de servicio también en sonido: cuartos técnicos con maquinaria pequeña, la **sala de bombas del sur** con su régimen propio (distinto del de I: aquí las bombas son de mantenimiento, intermitentes y viejas), la espina de conductos como tubo que **lleva** el sonido de un extremo a otro.
- **Eventos:** las dos bocas de conducto (con zona de sensor: el conducto es la ruta más segura y la más registrada), la compuerta del mamparo de la espina (6,0 s, ruido alto 22 m), los sensores de suelo — **L no tiene cámaras: su riesgo no es ser visto, es ser registrado y oído**.
- **Qué enmascara:** la espina de conductos **enmascara la posición y delata el tránsito**: dentro del conducto, los sonidos del jugador se propagan por el tubo y se oyen **en las dos bocas** sin posición clara entre ellas — el Banco oye *que* el conducto está ocupado sin oír *dónde* (distancia sin posición, otra vez la gramática del §0.3 aplicada a un tubo).
- **Qué delata:** las entradas y salidas: las bocas llevan sensor, y salir de un conducto es un evento con sitio. L es la ruta ciega del mapa a propósito — ciega para las cámaras, no para el oído ni para el registro.

**Nota de estaciones (transversal a las zonas):** el **taller** del oeste (en C) y el **procesador** del este (en E) del núcleo validado tienen su sonido fijado por el sistema del arsenal: el procesado de SCRAP FUEL cuesta **15 s de ruido continuo de máquina por unidad** y el trabajo de taller/ensamblaje emite pulsos periódicos (perfil `craft`: intensidad 0,45 · **radio 12 m**). En la campaña completa esas estaciones viven en sus bloques (taller completo en el 013); en el 001 suenan como lo que el build ya registra: **trabajar con las manos es anunciarse**.

---

## 6. Las reglas duras

### 6.1 Rojo sonoro = solo amenaza

Espejo exacto de la regla visual de la Art Bible (§3 y §6: el rojo `#B3202C` señala en puntos pequeños, nunca ilumina, ni siquiera en alarma):

- Existe un **registro tímbrico «rojo»** — agudo, metálico, cortante, imposible de confundir con el zumbido institucional ni con la familia cálida del ₿ — y está **reservado a la amenaza real y presente**: la identificación visual del jugador por el Banco (el instante en que INVESTIGATE se convierte en CHASE), el contacto de un dron en persecución sobre un jugador Crítico, y ningún otro momento del bloque.
- **La alarma no es roja continua:** la alarma de seguridad (§2.4) es institucional y espaciada, y se calla al bajar el estado. Un bloque que «grita rojo» durante minutos enseña al jugador a ignorar el rojo — y entonces el rojo deja de funcionar cuando importa.
- **Los errores no son rojos:** ni el error de puzzle (14 m), ni el de reconstrucción (16 m), ni una denegación de red usan el registro rojo. Son sonidos de **sistema**, no de amenaza. Confundir «has fallado» con «te han visto» sería mentir con el oído.
- **El ambiente nunca es rojo:** ninguna zona, ni en su evento más violento (la compuerta, la explosión), usa el timbre rojo como color local. La explosión es grave y eléctrica, no roja.

### 6.2 El ruido es información — y alimento del Director

- Cada evento §3F lleva **posición del evento, intensidad, radio, tipo y duración** (GDD §3F), y se propaga por zonas con los factores del build (×1,0 / ×0,65 / ×0,35) y el carácter de cada zona (§5). **No hay sonido con consecuencia que no esté en la tabla del §7 con su radio o su disparador.**
- El Banco recibe **eventos, no posiciones del jugador**: investiga el sitio del evento; si el jugador ya no está, encuentra el rastro frío. La ambigüedad es mecánica, no defecto (**ADOPTADO-DbD**: la burbuja de ruido no dice qué la causó; el evento §3F no dice qué acción lo produjo — un rack, una salida brusca y un señuelo pueden sonar en el mismo registro de «algo pasó aquí»).
- Todo evento **alimenta al Threat Director**: los hábitos sonoros (zonas que suenan, rutas que se repiten, estaciones que se usan, bolsas que se pisan) engordan su memoria por bloque. El Director puede contrarrestar hábitos — inspeccionar el escondite que abusas, vigilar la salida que abusas — **nunca todo a la vez y nunca gana automáticamente** (GDD §3D/§3I). El jugador que suena siempre igual acaba jugando contra su propio historial, y eso también se oye: las inspecciones del Banco sobre *tus* escondites son el sonido de tu historial volviendo.
- El ruido es también **herramienta del jugador**, con las mismas reglas: lanzar un objeto, provocar una alarma en otra zona o derribar un rack lejos crea eventos reales que el Banco investiga de verdad (perfil `decoy` del build: intensidad 0,7 · **radio 18 m**). El engaño funciona porque el sistema no distingue un evento «de señuelo» de uno «real»: distingue eventos, y todos le cuestan la misma investigación.

### 6.3 Nada de sonido que revele posiciones por magia

- **La señal de proximidad no tiene dirección** (§1): ni paneo, ni filtro direccional, ni «se oye más por la izquierda». La dirección se lee en el mundo (cámaras que giran hacia la amenaza, conos de sensor visibles), nunca en el presagio.
- **Ningún sonido atraviesa el mapa sin pagar la propagación:** todo evento se atenúa por zonas y por la cobertura/eco de la zona de origen. No hay «gritos» globales salvo los perfiles que ya los declaran (explosión 40 m, alarma 35 m) — y aun esos llegan **como evento en un sitio**, con la atenuación de las zonas intermedias, no como conocimiento.
- **Las cámaras no suenan al jugador:** una cámara que detecta (1,5 s de exposición en su cono, barrido de 45 s) manda al Banco a **investigar la posición de la cámara** — el jugador no recibe ningún aviso sonoro de «te han visto por cámara», porque la cámara no le habla a él: le habla al Banco, y el Banco se oirá **venir**. Darle al jugador un pitido de cámara sería un canal mágico en su favor, y la magia está prohibida en los dos sentidos.
- **Los sensores de suelo no revelan:** dispararse registra un *paso* para el Director (§4.5 del mapa), sin posición del jugador para nadie en tiempo real; su sonido local es el de su propia consola, no un aviso al intruso.
- **El despacho del Banker no emite nada** (§4.2): ningún sonido puede crear una presencia que el diseño no ha colocado.
- **El silencio también está regulado:** la «firma fantasma» post-rescate (10 s sin rastros ni ruido de pasos, NN #20) y la entrada cuidadosa a escondites (2 s, silenciosa, frente a la entrada con prisa que sí es evento — **ADOPTADO-DbD**: el trueque tiempo↔información del casillero) son los dos únicos silencios «gratis» del bloque, y ambos tienen precio en tiempo o en estado. El sigilo absoluto sin coste no existe en este diseño, ni para el enemigo (§1.4) ni para el jugador.

### 6.4 Radios declarados — la lista cerrada

Los radios de detección de este diseño son **exactamente** los perfiles del build (`sound_manager.gd`, PROFILES) más los anillos aprobados de la señal (NN #21/#22). Ninguna pieza de este documento introduce un radio nuevo sin marcarlo como variable de diseño del mapa (el tintineo de bolsa a 3 m y la rotación del Guardian de 20 s + 20 s ya lo son en su documento). Si una pieza necesita un radio que no está en la tabla del §7, **la pieza no está diseñada todavía**.

---

## 7. Tabla resumen — pieza / función / forma / radio o disparador

| Pieza | Función | Forma cypher | Radio / disparador |
|---|---|---|---|
| Señal anillo exterior | Presagio con tiempo de reacción (≈7 s) | Crepitación de datos en la terminal; barridos de sensor desacompasados | **32 m** de la amenaza emisora |
| Señal anillo medio | Presagio principal: distancia sin dirección | Pulso de red que se acelera al acercarse; cámaras que giran hacia la amenaza | **16 m** |
| Señal anillo interior | Aviso inminente: muévete o escóndete | Interferencia fuerte continua; la instalación «respira» distinto | **8 m** |
| Señal reducida | Presagio comprimido de clases con poder | Los mismos anillos, comprimidos | **24 / 12 / 6 m** |
| Sigilo (peaje) | Que el silencio total no sea gratis | Relé que canta + firma que se registra al entrar/salir del sigilo | Señal **0 m**; peaje audible a **≈20 m**; velocidad 105 % |
| Scout — presagio propio | Que el contador casi no se presienta | Gorjeo de telemetría fino | Solo anillo interior débil: **12 m** |
| Guardian — presagio propio | Presagio territorial | Barrido denso de sensor dentro de su zona | **12 m**, solo en su zona |
| Capas de persecución | Leer el estado del Banco (INVESTIGATE/SEARCH/CHASE) | Tráfico de red que se densifica hasta saturarse; se retira al perder el rastro | Por estado de la FSM, sobre la señal |
| Nodo — progreso | Seguir el avance con los ojos cerrados | Murmullo de cálculo + golpe de confirmación por segmento | `hack` 0,35 · **10 m**, continuo |
| Nodo B — Hash Puzzle | Oír la cercanía de la solución | Tiradas de hash que se alargan y agravan al «casi acertar» | `hack` **10 m** |
| Nodo D — Block Sequence | Oír si la cadena va bien | Percusión de bloques que encajan; melodía mecánica si el orden es correcto | `hack` **10 m** |
| Nodo F — Private Key | Forzar un secreto en voz baja | Llave parcial que roza y luego desliza en la cerradura digital | `hack` **10 m**; su error usa `network_denied` **10 m** |
| Nodo — error | Avisar del fallo a jugador y oyentes cercanos | Hash rechazado: chirrido de checksum, eslabón que se suelta | `puzzle_error` 0,6 · **14 m** |
| Nodo — temporizador | Avisar sin habitar: dos umbrales | Pulso de máquina a 15 s; cinco golpes descendentes a 5 s | **45 s** por nodo; aviso **local** de terminal (no es evento) |
| Nodo — explosión | El escándalo del fallo total | Onda eléctrica grave, datos corruptos, la sala que pierde su zumbido | `explosion` 1,0 · **40 m** |
| Alarma de seguridad | Subir la vigilancia de la instalación | Voz de sistema sin inflexión, tonos espaciados; se calla al bajar el estado | `alarm` 0,9 · **35 m** |
| Nodo — completado | Cerrar la cadena y firmar el fragmento | Confirmaciones en cascada + firma de dos tonos por fragmento | `node_complete` 0,4 · **12 m** |
| Código final — error | Que reconstruir mal en la puerta cueste más | Firma del fragmento mal asentada, denegación de puerta | `final_error` 0,7 · **16 m** |
| Esclusa / portal | El final suena a bóveda | Respiración de presión; sello de esclusa | `airlock_lock`/`vault_seal` 0,9 · **30 m** |
| Scout — detección | Cuenta atrás audible de la lectura | Gorjeos que se acortan y aceleran con la detección acumulada (visión 11 m, gradual) | Detección completa → transmisión al Banco |
| Scout — transmisión | Saber que has sido contado | Envío denso y ascendente de datos al Banco | Al completar la detección; interrumpible con EMP |
| Hunter — activación *(no está en el 001)* | Aviso honesto del cambio de régimen | Aullido de telemetría que se afila | `hunter_active` 0,85 · **26 m** |
| Hunter — desalojo *(no está en el 001)* | Sacar al jugador de cobertura | Ráfaga de aire y datos | `hunter_flush` 0,7 · **16 m** |
| Guardian — escudo / señuelo | Proteger su puerta en voz alta | Barrido que se fija y gana armónico; llamada de señuelo | `guardian_shield` 0,55 · **14 m** / `guardian_lure` 0,7 · **18 m** |
| Dron derribado | Cerrar la máquina con un sonido | Rotor que se desafina, golpe, enlace cortado a mitad de frase | `guardian_down` 0,6 · **16 m** (familia de caídas) |
| EMP | Abrir la ventana de escape | Pulso electromagnético moderado | `emp` 0,5 · **14 m** (efecto: radio 8 m, 12 s, solo drones/sensores) |
| Flipper — dominio | Negociar la máquina delante de testigos | Apretón de manos de frecuencias; la firma hostil se desordena y acepta | `flipper` 0,45 · **12 m**; 1 uso cada 2 bloques |
| Dron aliado | Saber de oído qué dron es tuyo | Rotor igual; telemetría en **registro cálido** (el naranja sonoro), pulso del ₿ | Continuo mientras viva; muere con él |
| Bolsa de monedas — aviso | Enseñar la trampa sin cobrar | Tintineo leve de monedas rozándose | Audible a **3 m**; disparo a **0,9 m** |
| Bolsa puesta | Convertir al jugador en emisor continuo | Cascabel de monedas a cada paso; **−40 %** velocidad | Evento **continuo** mientras se lleva puesta |
| Bolsa — corte | Liberarse pagando un último ruido | Tela, hoja, y el derrame final de las monedas al suelo | Corte **3,5 s** solo / **1,5 s** con compañero |
| Ledger — consulta | Información de estado, pagada en hábito | Páginas digitales y sello pequeño de asiento | `ledger_entry` 0,5 · **14 m**; consulta de 3 s |
| Despacho del Banker | Reservar el hueco del dueño **en silencio** | Agujero acústico; la puerta responde como objeto macizo | Sin emisión. Tocar la puerta: `vault` 0,5 · **12 m** |
| Rack derribado | Cortar la persecución pagando ruido | Caída del mobiliario del archivo; el Banco lo rompe en ~3 s (aturdido 1,5 s si está pegado) | Evento §3F en el sitio; un solo uso |
| Puerta de persecución | Comprar 3,0 s de Banco forzándola | Corredera que se cierra; el Banco forzándola se oye | Evento en el sitio; fuerza del Banco **3,0 s** |
| Puerta sellable / compuerta | Comprar 4,0 s / 6,0 s | Sello electrónico / mamparo de inundación | Compuerta: `floodgate` 0,75 · **22 m**; reaperturas 4,0 s / 6,0 s |
| Recogida de objeto | Que recoger se registre | Manipulación breve y pulso al completar | `pickup` 0,25 · **8 m** (componentes: 5 s sostenidos) |
| Trabajo de taller / procesado | Que fabricar y procesar anuncien | Pulsos de herramienta y chispazos; máquina continua de procesado | `craft` 0,45 · **12 m**; procesado: **15 s** continuos por unidad |
| Pasos del jugador | La base de todo el sistema | Pasos según superficie y postura, modificados por zona (§5) | `crouch` 0,1 · **4 m** / `walk` 0,3 · **9 m** / `run` 0,8 · **20 m** |
| Señuelo del jugador | Engañar con un evento verdadero | Objeto lanzado / alarma provocada en otra zona | `decoy` 0,7 · **18 m** |
| Carga de la Halvin-Gun | El ritual se oye y te expone | Bobinas, ₿ que se ilumina en sonido: CHARGE → HASH | `frankenstein_charge`* 0,55 · **16 m**, 3 s |
| Descarga de la Halvin-Gun | El techo del arsenal también suena a techo | La transacción ejecutada: onda de datos por la cadena | `frankenstein_discharge`* 0,85 · **28 m** |
| PEACEMAKER | El botón de pánico: un dron por cartucho | Estruendo de escopeta de doble cañón | `peacemaker` 1,0 · **40 m** |
| GHOST *(no está en el 001; 008)* | El polo silencioso del arsenal | Disparo con silenciador, presente pero bajo | `ghost` 0,35 · **10 m** |

\* *Los perfiles del build conservan el identificador heredado «frankenstein» para el arma hoy llamada LA HALVIN-GUN; el renombre de identificadores corresponde a la capa de código, no a este diseño (ya anotado en el GDD §3J).*

---

## 8. Verificación cruzada

**Afirmaciones de este diseño y su fuente:**

| Afirmación | Fuente |
|---|---|
| Anillos 32/16/8 (interferencia / pulso / interferencia fuerte), reducida 24, sigilo 0 con peaje (105 % + sonido propio ≈20 m) | ESTUDIO-DBD §4.3 y §7 (NN #21, #22), aprobada 2026-12-19 13:21 AST |
| La señal da distancia sin dirección; la dirección se lee en la «mirada» pública del sistema (conos/cámaras) | ESTUDIO-DBD §4.2–4.3 (función del latido y la mancha roja, **ADOPTADO-DbD**) |
| Scout: presagio solo interior débil 12 m; Guardian: 12 m solo en su zona | ESTUDIO-DBD §4.3 |
| Cada evento lleva posición del evento, intensidad, radio, tipo y duración; propagación por habitaciones | GDD §3F; build, `sound_manager.gd` |
| Propagación por zonas ×1,0 / ×0,65 / ×0,35; A chapoteo +0,15; B/D cobertura 0,25; F 0,35; G eco ×1,25 | Build, `sound_manager.gd`; diseño del mapa §5.2 y §6.1 |
| Perfiles y radios citados (hack 10 m, puzzle_error 14 m, explosion 40 m, alarm 35 m, peacemaker 40 m, ghost 10 m, emp 14 m, flipper 12 m, etc.) | Build, `sound_manager.gd` (PROFILES) |
| 3 nodos en B/D/F con Hash Puzzle / Block Sequence / Private Key Fragment, fragmentos `7F`·`A3`·`9C`, temporizador 45 s y explosión con posición aproximada + alarma + investigación | Diseño del mapa §4.1 y §5.5; GDD §3B–§3C |
| Fallar un puzzle ≠ dejarlo explotar: penas (y sonidos) distintos | GDD §3B; diseño del mapa §5.5 |
| Drones: Scout detecta y transmite; Hunter persigue; Guardian protege objetivos/extracción; EMP 2 cargas / 12 s / radio 8 m, nunca contra el Banco; Flipper 1 uso cada 2 bloques, aliado hasta que lo destruyan | GDD §3E |
| El Hunter no está en el 001 ni en el capítulo; debut al final del 004 | GDD §5; diseño del mapa §2.2 y §4.6 |
| En el 001 hay 3 Scout y 1 Guardian (tesorería↔esclusa, rotación 20 s + 20 s) | Diseño del mapa §4.6 y §6.7 |
| Ojo rojo en hostiles, naranja solo en el aliado del Flipper → registro cálido sonoro reservado al aliado | Art Bible v2 §7 (regla visual) — la traducción a sonido es de este diseño |
| Bolsa de monedas: tintineo a 3 m, disparo 0,9 m, −40 % + ruido continuo, corte 3,5 s / 1,5 s, simetría (los secuaces también la disparan) | Diseño del mapa §4.8 y §6.7; NN #27, #28; ESTUDIO-DBD §6.3 |
| El Banker en el 001 es dominio sistémico (trampas, drones, Ledger); su despacho está sellado en J; su manifestación física es punto abierto que se presenta en imagen | Diseño del mapa §2.1, §2.3 y §4.8 |
| La regla del −15 % del Banker se aplica donde él golpea (003), no en el 001 | Diseño del mapa §2.1 y §5.5; GDD §3K (habilidad aprobada definitiva) |
| Ledger: muestra estado de zonas, nunca posiciones; consultar deja registro en el Director | Diseño del mapa §4.8 |
| Cámaras solo en la cáscara: cono visible, barrido 45 s, alerta a 1,5 s de exposición, el Banco investiga la cámara; L sin cámaras; recepción de H sin cámaras ni patrulla | Diseño del mapa §4.5 y §4.7 |
| Rojo solo amenaza puntual, nunca baño de sala ni en alarma | Art Bible v2 §3 y §6; diseño del mapa §4.10 (la alarma no tiñe el mapa) |
| El Banco nunca conoce la posición sin canal declarado; el Director nunca contrarresta todo a la vez ni gana automáticamente | GDD §3D e §3I; diseño del mapa §5.2–5.3 |
| Firma fantasma post-rescate 10 s; entrada cuidadosa a escondite 2 s silenciosa | NN #20, #24 |

**Tensiones encontradas en las fuentes (hechos, no opiniones):**

- **T1 — El Hunter se pide y no está.** La lista cerrada del capítulo (diseño del mapa §2.2) registra expresamente que el Hunter **no aparece en el 001 ni en el capítulo** y debuta al final del 004; sin embargo, un diseño de sonido «de drones» del 001 que lo omitiera dejaría la gramática incompleta. Solución adoptada en este documento: su sonido se diseña (§3.2) **marcado como fuera del bloque** en su sección y en la tabla resumen, sin que suene en La Bóveda de los Deudores.
- **T2 — La alarma del build contradice la regla del rojo.** El diseño del mapa (§4.10) registra que el build actual enciende un **omni rojo de alarma** en la cámara norte, y que la Art Bible (§6) lo prohíbe expresamente: la alarma se lee en señales puntuales y en sonido. Este diseño se ha escrito ya bajo la regla corregida (alarma institucional, no roja, §2.4 y §6.1): si la construcción del mapa nuevo no trae esa corrección visual, el sonido y la imagen del bloque se contradirán en el mismo momento.
- **T3 — La manifestación de THE BANKER en el 001 sigue abierta, y eso limita este diseño.** El mapa (§2.3) reserva su despacho y deja la decisión a Sr. Stone, con presentación en imagen. En consecuencia, este documento **no puede** diseñar su aparición, su presagio propio ni su firma de impacto en el 001 (§4.4): diseña su dominio completo y deja el hueco en silencio. Cualquier documento que «complete» ese hueco por su cuenta estaría decidiendo por Sr. Stone.
- **T4 — Las zonas de la cáscara (H–L) no tienen aún valores de cobertura en el build.** El Sound Manager del build cubre solo A–G; los caracteres de H–L vienen de la tabla §3.4 del diseño del mapa (ráfagas en H, ritmo de bomba en I, papel en J, etc.). Este diseño los desarrolla como **carácter** y, donde propone comportamiento de cobertura (las ráfagas de H, la climatización de K), lo marca como propio de zonas ○ cuyo valor fino se fija al construirlas — no se ha inventado ninguna cifra de cobertura para H–L.
- **T5 — El temporizador de nodo castiga con «posición aproximada», no exacta.** El GDD §3B dice que la explosión entrega «tu ubicación aproximada» y el diseño del mapa lo repite; este diseño lo respeta en la forma del evento (§2.4): la explosión es un evento en el sitio del nodo — que es donde el jugador estaba trabajando, no un rastreador sobre el jugador si ya huyó. La distinción importa: si el jugador abandona el nodo antes de que explote, el Banco investiga **el nodo**, no a la persona.
- **T6 — Identificadores heredados.** Los perfiles de sonido del arma construible se llaman `frankenstein_charge` / `frankenstein_discharge` en el build, y el arma se llama LA HALVIN-GUN desde la decisión de Sr. Stone registrada en el GDD §3J. Este diseño cita los perfiles por su nombre real de build y anota el renombre pendiente (§7, nota), en vez de fingir que el build ya usa el nombre nuevo.

---

**Cierre:** el Bloque 001 suena a lo que es — una bóveda de custodia inundada donde la deuda duerme bajo el agua y todo lo que duerme tiene un guardián —: el agua cobra en A e I, el zumbido arropa en B, D y F, el eco delata en G, el papel calla en J, la tesorería vigila en K, el servicio registra en L, y sobre todo ello la red del Banco se degrada en la terminal del jugador a 32, 16 y 8 metros de la amenaza, sin decirle jamás por dónde viene. Cada sonido de este documento tiene función, forma y radio; el que no los tenga, no entra en el bloque.
