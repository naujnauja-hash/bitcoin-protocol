# DISEÑO DE HUD Y AVISOS SEGÚN DISPOSITIVO — BITCOIN PROTOCOL
## Interfaz en partida del Bloque 001 (y base para todo el juego)

**Fecha:** 2026-12-19 · **Naturaleza:** documento de DISEÑO completo de la interfaz en partida. No es código. No modifica escenas, ni el mapa de controles implementado, ni el diseño aprobado de la rueda del arsenal: los integra.
**Autoridades que lo gobiernan:** Art Bible v2 (borrador) §9 (HUD mínimo, diegético) y §3 (paleta) · GDD §6 (interfaz del jugador), §3E (EMP y Flipper), §3J (arsenal), §3B/§5 y tabla «NUESTROS NÚMEROS» (valores aprobados) · Diseño del mapa del Bloque 001 §5 y §6 (reglas y variables del 001) · `MAPA-CONTROLES-PS5-XBOX.md` (controles implementados, 2026-12-19) · `DISENO-RUEDA-ARSENAL-2026-12-19.md` (rueda aprobada por Sr. Stone, 2026-12-19 13:01 AST).

**Marcas de estado usadas en todo el documento:**

- **● YA EN BUILD** — la regla o el dato ya vive en la versión jugable.
- **◐ PARCIAL** — la base existe; la presentación definida aquí entra al construir la interfaz.
- **○ DISEÑADO AQUÍ** — no está en el build; este documento lo define por primera vez.
- **ADOPTADO-DbD** — definición que viene de la **regla «DbD por defecto»** dictada por Sr. Stone (2026-12-19 14:31 AST): lo no decidido por él y no definido en el GDD, en «NUESTROS NÚMEROS» o en un diseño aprobado se define siguiendo la solución documentada de Dead by Daylight, con la función imitada y la forma reinventada en clave cypher. Todo ADOPTADO-DbD es **reversible con una palabra de Sr. Stone**.
- **CANDIDATO** — vía de implementación registrada en la política «open source primero», pendiente de evaluación por su protocolo. Nunca se afirma como hecho.

---

## 1. El principio que gobierna todo el HUD

> **HUD mínimo, diegético, parte del universo; nada genérico ni panel de estadísticas.** (Art Bible v2 §9, que recoge el GDD §6: «Minimalista. Nada de llenar la pantalla con indicadores innecesarios».)

De ese principio se derivan las cinco reglas madre de este diseño:

1. **Nada vive en pantalla sin un trabajo.** Cada elemento existe porque responde a una pregunta que el jugador se hace *en ese momento* («¿cuánto me queda de nodo?», «¿cuántos EMP llevo?», «¿qué tan cerca está?»). Si la pregunta no está viva, el elemento no está en pantalla.
2. **El estado se lee primero en el mundo y en el cuerpo; el HUD solo confirma.** La salud se lee en el infiltrado, la proximidad en la interferencia de su terminal, la carga de LA HALVIN-GUN en el propio arma. El HUD es la capa fina que hace legible lo que el mundo ya dice — nunca un panel que sustituya al mundo.
3. **Tipografía de terminal con prompt «> » para la capa Cipher** (Art Bible v2 §9). Todo texto del HUD habla como la terminal del infiltrado: sobrio, en mayúsculas cortas, precedido de «> » cuando es mensaje del sistema Cipher. Nada de tipografía de shooter genérico.
4. **Paleta cerrada (Art Bible v2 §3):** el **naranja Bitcoin `#F7931A`** es el único acento cálido y significa siempre «esto importa: objetivo, nodo, ₿»; el **verde fósforo Cipher `#33FF66` sobre negro** es solo para la capa de terminal/texto; el **rojo `#B3202C`** aparece solo como señal puntual de amenaza (nunca como relleno, nunca como baño de pantalla, ni siquiera en alarma — Art Bible v2 §6). El resto: blancos fríos y grises sobre la imagen del mundo.
5. **La información se separa, como manda la lección DbD adoptada (Estudio 1 §5 y Mapa §8.5): distancia sí, dirección no; estado gratis, posición pagada.** El HUD jamás muestra un radar, una flecha hacia el enemigo ni la posición de nadie. Lo que el HUD sabe, lo sabe por un canal declarado del mundo (la terminal del infiltrado, su cuerpo, su equipo).

**Lo que el HUD nunca muestra** (lista cerrada): barra de vida · minimapa o radar · flechas direccionales hacia enemigos o nodos · contador de enemigos · panel de estadísticas del Threat Director · porcentajes de hábitos · posición de ningún personaje. Si una información no puede llegar al infiltrado por un canal de su mundo, no llega a la pantalla.

---

## 2. Qué muestra el HUD y cuándo — elemento por elemento

Disposición general: la pantalla en partida está **vacía por defecto**. Los elementos viven en los bordes (inferior izquierdo: cuerpo y equipo; inferior derecho: arma en mano; centro inferior: la señal; centro: solo prompts y la mira de carga) y **aparecen, cambian o desaparecen según su regla**. Ningún elemento permanente compite con el mundo.

### 2.1 Estado de salud — 3 estados, SIN barra ●/◐

**La regla del juego (GDD §4 e §Inventario; «NUESTROS NÚMEROS» #11–#12; Mapa §5.4):** salud en **3 estados — Sano / Herido / Crítico — sin barra de vida tradicional**. Un golpe del Banco Central o del killer baja **un estado**; los drones **no** bajan estados (el Hunter solo derriba a un jugador ya Crítico). En Crítico corre la **inestabilidad de 30 s** hasta caer incapacitado si no se mantiene la actividad (NN #13).

**Cómo se lee — en este orden, del mundo a la pantalla:**

| Canal | Sano | Herido | Crítico |
|---|---|---|---|
| **El cuerpo (canal principal)** | Postura erguida, paso normal, respiración inaudible. | El infiltrado se encorva levemente, se lleva la mano al costado al detenerse; correr cuesta: **3,6 m/s** (NN #2). Respiración **audible** — el jugador la oye y sabe que el mundo también puede oírla (su radio de detección crece). | Cojeo visible, la mano busca apoyo en paredes al pasar; correr: **3,0 m/s**. La respiración es trabajosa y es un evento de sonido real. |
| **La pantalla (confirmación)** | Sin marca alguna. La ausencia de marca *es* el estado sano. | **Viñeta fría tenue** en los bordes que respira con el personaje (entra y sale con la respiración audible) + un solo glifo de estado en la esquina inferior izquierda: `> ESTADO: HERIDO` en verde fósforo, que aparece 3 s al cambiar de estado y luego queda reducido al glifo mínimo `> HERIDO`. | **Visión afectada** (regla expresa del GDD §4): la viñeta se cierra más, el foco pierde nitidez en los bordes a pulsos, y el glifo pasa a `> CRÍTICO` con el **conteo de inestabilidad legible como pulso** — no como barra: el borde de la viñeta late cada vez más rápido conforme los 30 s se consumen, y se calma si el jugador se mueve y estabiliza su situación. El número exacto de segundos **no** se muestra: se lee en el ritmo, como se lee un pulso. |
| **El mando (si hay mando)** | — | Un pulso háptico único al recibir el golpe. | Latido háptico continuo, sincronizado con la viñeta, que se acelera con la inestabilidad. En teclado/ratón este canal no existe y no se sustituye por nada visual extra: el ritmo ya vive en la viñeta. **ADOPTADO-DbD** en su función — el latido como lectura corporal de la proximidad del fin, sin cifra en pantalla (la forma DbD es el corazón del radio de terror; aquí late el propio cuerpo). |
| **Co-op** | Cada jugador lee **su** cuerpo. El estado de un compañero se lee en *su* cuerpo (postura, cojeo) y, al acercarse a estabilizarlo, en el prompt de interacción con su tiempo (16 s Herido→Sano / 20 s Crítico→Herido; autoestabilización 32 s / 40 s — NN #14–#15). Nunca hay barras sobre las cabezas de los compañeros. | | |

**Cuándo aparece:** el glifo de estado solo existe en Herido y Crítico. En Sano, el HUD no dice nada de salud: decir «estás bien» todo el rato es ruido.
**Regla que lo gobierna:** GDD §4 («sin barra de vida tradicional; tres estados») + NN #11–#13. La lectura corporal en tres canales es la traducción de esa regla a pantalla — no añade ningún estado, cifra ni barra.

### 2.2 Cargas EMP ●

**La regla del juego (GDD §3E; Mapa §5.5):** el EMP desactiva drones y sensores dentro de un radio de **8 m** durante **12 s**; **jamás** funciona contra el Banco Central; cargas limitadas: **2** en el Bloque 001. Es una herramienta que se administra por nivel.

**Cómo se lee:** en la esquina inferior izquierda, junto al glifo de estado, un único contador diegético de terminal: `> EMP ▮▮` — un bloque por carga disponible, bloques huecos por carga gastada (`▮▯`). Sin número grande, sin icono de granada genérico. El contador **solo es visible en dos momentos**: (a) de forma permanente pero mínima mientras queden cargas — es equipo que el jugador consulta antes de cada decisión —, y (b) en grande durante 2 s tras gastar una carga, para que el gasto quede registrado sin mirar abajo.
**Cuándo cambia:** al lanzar un EMP (la carga se apaga en el acto y la terminal anota `> EMP: 1` 2 s) y al recoger una carga, si el mapa la ofrece.
**Regla que lo gobierna:** GDD §3E y §6 («inventario: cargas EMP disponibles» es uno de los seis elementos que el GDD manda mostrar). La presentación en bloques de terminal es decisión de este diseño bajo Art Bible v2 §9.

### 2.3 Estado del FLIPPER ●

**La regla del juego (GDD §3E):** el Flipper **domina un dron** enemigo y lo vuelve aliado **hasta que lo destruyan** (sin temporizador); límite duro: **1 uso cada dos bloques** (usado en el 001 → vuelve en el 003). No funciona contra el Banco Central. En co-op la cadencia es por grupo (diseño de la rueda del arsenal).

**Cómo se lee:** el Flipper **no tiene contador: tiene estado**, y se lee en tres sitios coherentes entre sí:
- **En el HUD mínimo:** un glifo de terminal junto al EMP: `> FLIPPER: LISTO` solo cuando está listo y hay un dron válido en el mundo cercano; `> FLIPPER: EN CADENCIA` no vive en pantalla — la cadencia se consulta en la rueda (§4), porque no es una pregunta de cada segundo.
- **En el mundo:** el dron dominado lleva el ojo **naranja** (el aliado se distingue del hostil, cuyo ojo es rojo puntual — Art Bible v2 §7). Mientras el aliado viva, el jugador no necesita ningún icono: su dron *es* el indicador. Al caer el aliado, la terminal anota una sola línea 3 s: `> FLIPPER: ENLACE PERDIDO`.
- **En la rueda del arsenal:** su estado completo (listo / usado en este bloque / vuelve en el bloque N) — ver §4.
**Cuándo aparece:** el glifo LISTO aparece al entrar un dron dominable en radio de uso y desaparece al salir de radio o al usarse. Nada más.
**Regla que lo gobierna:** GDD §3E. Que su escasez se lea como estado y no como munición es consecuencia directa de su regla: no se gasta por nivel, se administra por campaña.

### 2.4 Munición de PEACEMAKER y GHOST ◐/○

**Las reglas del juego (GDD §3J; Mapa §5.5):** la **PEACEMAKER** es equipo **inicial** desde el Bloque 001 con **2 cartuchos** (decisión de Sr. Stone, 2026-12-19 13:46 AST); cada cartucho puede derribar un dron, y su estruendo revela la zona y alimenta al Director; los cartuchos extra son hallazgo escaso (techo de diseño del 001: ≤4 por bloque). La **GHOST** (pistola con silenciador, ruido bajo) **no está en este capítulo**: se encuentra en el Bloque 008. Ningún arma elimina permanentemente al Banco Central.

**Cómo se lee:** solo existe contador para **el arma en mano**, en la esquina inferior derecha, y solo mientras esa arma está en mano:
- PEACEMAKER: `> ▮▮` — **un bloque por cartucho en el arma**, porque su verdad jugable es binaria y escasa (2 disparos: se leen de un vistazo, como manda la rueda). La reserva, si la hay, va tras un separador: `> ▮▮ +1`. Sin totales de tres cifras, sin icono de escopeta.
- GHOST (desde el 008, definido ya como base): el mismo lenguaje — bloques por cartucho en el cargador y reserva tras el separador.
- Al disparar, el bloque se apaga en el acto y la terminal **no** comenta el disparo: el estruendo ya lo comentó el mundo entero.
- Arma guardada = sin contador en pantalla. Su munición vive en la rueda (§4), que es donde se consulta el arsenal.
**Cuándo aparece:** al sacar el arma (vía rueda) y mientras esté en mano; desaparece al guardarla o al cambiar a LA HALVIN-GUN (cuyo «contador» es su carga, §2.5).
**Regla que lo gobierna:** GDD §3J + §6. En el Bloque 001 este elemento cubre solo la PEACEMAKER; la fila de la GHOST queda diseñada como base y **apagada** en el 001 (no obtenida — el mismo apagado que muestra su hueco en la rueda).

### 2.5 Carga de LA HALVIN-GUN ◐

**La regla del juego (GDD §3J, Bitcoin Charge System):** LA HALVIN-GUN no dispara al instante: **mantener** el disparo carga (3 s a carga completa), el **₿ aparece en el centro de la mira con un indicador circular que se carga a su alrededor** y la iluminación naranja aumenta progresivamente; en carga se seleccionan objetivos que se conectan como **nodos de una cadena** (máximo 3 inicialmente); al **soltar** al 100 % se produce la descarga por la cadena; interrumpir voluntariamente pierde parte de la energía; su combustible es **SCRAP FUEL** producido de la basura del nivel; cargar deja al jugador **vulnerable** y detectable.

**Cómo se lee — es el único elemento que ocupa el centro de la pantalla, porque ya es diseño del juego, no de este documento:**
- **El anillo ₿ central:** al empezar a cargar aparece la mira-₿ con su anillo; el anillo se llena en el lenguaje del arma — `CHARGE → HASH → CONNECT → VALIDATE → DISCHARGE` — con fragmentos hexadecimales breves orbitando el anillo en verde fósforo y el naranja `#F7931A` creciendo con la carga. Cada objetivo conectado se marca **en su cuerpo en el mundo** como un nodo geométrico, y los enlaces se dibujan entre ellos como cadena — nunca como líneas sobre el HUD: la cadena vive en el mundo, el anillo vive en la mira.
- **El combustible:** bajo el anillo, una sola línea de terminal mientras se carga: `> SCRAP: ▮▮▮` (unidades de SCRAP FUEL disponibles). Fuera de la carga, el nivel de combustible se consulta en la rueda (§4), donde la rueda aprobada ya lo exige visible.
- **Soltar antes del 100 %:** el anillo se deshace perdiendo la energía acumulada según la regla del arma; no hay descarga parcial «de regalo» ni penalización extra en pantalla.
- **Recibir un golpe cargando:** puede hacer perder la carga (regla del arma); la pantalla lo dice con el anillo rompiéndose, sin texto de aviso adicional.
**Cuándo aparece:** solo mientras el jugador mantiene la carga. En reposo, LA HALVIN-GUN no pone nada en pantalla salvo, si está en mano, su línea mínima de combustible en la esquina inferior derecha (`> SCRAP ▮▮▮`).
**Regla que lo gobierna:** GDD §3J íntegro (fases, lenguaje visual y parámetros). Este diseño solo fija dónde vive cada pieza (anillo al centro, combustible bajo el anillo y en la rueda) bajo Art Bible v2 §8 y §9.

### 2.6 Señal de proximidad de vigilancia — anillos 32 / 16 / 8 m ○

**La regla del juego («NUESTROS NÚMEROS» #21–#22, aprobados 2026-12-19; Mapa §5.2 y §6.3):** la cercanía de la vigilancia se anuncia por **anillos de distancia sin dirección**: **32 m / 16 m / 8 m** en el estándar; **24 m** (anillos 24/12/6) para la clase reducida; **0 m con peaje propio** para la clase de sigilo (se mueve al 105 % y emite un sonido propio audible a ≈20 m). Es la reconversión cypher del radio de terror de DbD: **informa cuánto, nunca dónde** (Estudio 1 §5; Mapa §8.5). Su diseño de sonido — interferencia, pulso de red, respiración de la instalación — vive en el diseño de sonido del juego; **este documento define solo su lectura visual mínima**, que es deliberadamente la menor posible:

| Anillo | Distancia | Lectura visual mínima (este diseño) | Qué NO hace nunca |
|---|---|---|---|
| Exterior | **32 m** | La terminal del infiltrado **parpadea apenas**: un único destello de interferencia en el glifo de estado al cruzar el anillo. Si el jugador no lo ve, no pierde nada: es el aviso más débil a propósito. | No suena por sí solo en pantalla, no colorea bordes, no persiste. |
| Medio | **16 m** | **Interferencia sostenida leve** en la franja de terminal (la línea de estado vibra con micro-glitch) mientras la amenaza siga dentro del anillo. Es presencia, no alarma. | No indica dirección, no crece en tamaño, no usa rojo. |
| Interior | **8 m** | **Interferencia fuerte:** la franja de terminal se rompe con glitch visible y el borde inferior de la viñeta — solo el inferior, el de la terminal — tiembla al ritmo del pulso sonoro. Es el «muévete ya o escóndete ya» visual. | No llena la pantalla de rojo (prohibido: Art Bible v2 §6), no señala de dónde viene. |

- **La dirección se averigua mirando el mundo, no el HUD:** los conos de sensor y los barridos de cámara son visibles en el mundo (polvo, vapor, brillo del sensor — Mapa §4.5 y Estudio 2 §4.3), y las cámaras cercanas giran hacia la amenaza. El HUD se niega a responder la pregunta «¿por dónde?»; esa pregunta se responde exponiéndose a mirar — esa es la mecánica.
- **Drones:** el Scout solo alimenta el anillo interior y débil (su presagio propio es ≈12 m; su peligro no es él, es lo que cuenta); el Guardian solo «existe» como presagio **dentro de su zona** (tesorería/esclusa en el 001). El HUD no distingue en pantalla qué clase de amenaza alimenta el anillo: distinguirla es trabajo de los ojos y los oídos del jugador.
- **Clase de sigilo (0 m):** no hay lectura visual alguna — por diseño. Su peaje es sonoro (su sonido propio a ≈20 m) y vive en el diseño de sonido; el HUD no lo compensa. **El silencio absoluto gratis no existe** (regla DbD adoptada): quien no da señal visual la paga en sonido, y este HUD no le regala al jugador lo que el killer pagó por quitarle.
**Cuándo aparece:** solo con una amenaza dentro del anillo exterior; al salir la amenaza de los 32 m, toda lectura visual cesa sin rastro.
**Regla que lo gobierna:** NN #21–#22 + Mapa §5.2. **Marca:** el *sistema* (distancia sin dirección, tres anillos, trueque del sigilo) es la solución DbD confirmada en «NUESTROS NÚMEROS» aprobados — su origen es **ADOPTADO-DbD** en la adopción original de los estudios, hoy ya valor aprobado de la casa; la *lectura visual mínima* de esta tabla es diseño propio de este documento bajo Art Bible v2 §9, no una copia de forma alguna de DbD (nada de corazones ni manchas: interferencia de terminal).

### 2.7 Temporizadores de nodo ●

**La regla del juego (GDD §3B; Mapa §5.5):** cada nodo de hackeo tiene un temporizador de **45 s**; si llega a cero, el ordenador **explota** (posición aproximada revelada, alarma, los drones investigan, sube la vigilancia). Fallar un puzzle ≠ dejarlo explotar: son penas distintas. En el 001 hay **3 nodos, todos obligatorios** (B · Hash Puzzle, fragmento `7F` — D · Block Sequence, `A3` — F · Private Key Fragment, `9C`).

**Cómo se lee — en dos lugares, según la pregunta:**
- **En el nodo (pregunta: «¿cuánto le queda a ESTE nodo?»):** el tiempo vive **en la terminal del propio nodo, en el mundo**: su pantalla muestra la cuenta como línea de terminal `> T-45 …` en verde fósforo que desciende, visible al estar junto a él e interactuando. Durante el puzzle, la cuenta es parte de la interfaz del puzzle mismo (la pantalla del nodo), no del HUD general.
- **En el HUD (pregunta: «¿cómo va el bloque?»):** el HUD muestra solo el **estado de los nodos**, no sus relojes: una línea mínima en la esquina superior izquierda, `> NODOS 1/3`, que se actualiza al completar cada nodo y entrega su fragmento (`> FRAGMENTO 7F REGISTRADO`). El reloj de un nodo que no estás mirando **no** corre en tu pantalla: correr a ciegas hacia un número es exactamente el panel de estadísticas que la Art Bible prohíbe. La excepción es la explosión misma: si un nodo explota, el evento se anuncia una vez, en abierto — `> NODO PERDIDO — EXPLOSIÓN` — porque el mundo entero ya lo oyó; ocultarlo sería hacer trampas al revés.
- **El −15 % de THE BANKER** (su habilidad aprobada y definitiva: cada impacto suyo reduce un 15 % la velocidad de reparación) se lee donde ocurre: en la pantalla del nodo, la velocidad de progreso del puzzle desciende — el HUD no añade ningún icono de maldición. En el 001 su presión llega por trampas y drones (su encuentro es el 003; Mapa §2.1), pero la lectura queda definida para el capítulo entero.
**Cuándo aparece:** la línea de nodos aparece al descubrir el primer nodo y permanece mínima hasta completar los tres; los relojes, solo en la pantalla de cada nodo y durante su puzzle.
**Regla que lo gobierna:** GDD §3B y §6 («temporizador de las computadoras» y «computadoras completadas» son dos de sus seis elementos) + Mapa §5.5. La separación reloj-en-el-mundo / estado-en-el-HUD es la aplicación directa del principio §1.2 de este diseño.

### 2.8 Estado de escondite ○/◐

**Las reglas del juego (GDD §3G; Mapa §4.2 y §5.2):** escondites graduados — **armario 1,0** (ocultación total, inspeccionable) · **zona oscura 0,7** · **mesa 0,55** · conductos (cambian de zona, con sensores en las bocas). Regla v3 ●: escondido en cualquier escondite, el jugador **no es visible** para el Banco ni los drones; la graduación gobierna cámaras, sensores y el registro del Director. Entrada cuidadosa: **2 s** silenciosa; entrada rápida: ruido. Salida brusca tras 3 s escondido: aturde a secuaz/dron a ≤2,5 m durante 3 s, con recarga de 40 s y ruido extremo. Tras **60 s** quieto en el mismo escondite o zona, un sensor cercano despierta: quedarse también cuesta.

**Cómo se lee — casi todo fuera de pantalla, por diseño:**
- **Al entrar:** la cámara se cierra a **casi primera persona** (decisión oficial de cámara de Sr. Stone, 2026-12-18). Ese cambio de cámara *es* el indicador principal de «estás escondido»: no hace falta icono para lo que la propia vista declara.
- **El único glifo:** durante la **entrada cuidadosa (2 s)**, una línea mínima al centro inferior — `> ENTRANDO…` con el prompt de soltar para cancelar — que desaparece al completarse la entrada. Una vez dentro, el HUD de escondite es **cero**: ni icono de ojo, ni medidor de ocultación, ni porcentaje. Mostrar «ocultación 1,0» sería convertir el escondite en estadística, y su graduación real la juega el mundo (cámaras, sensores, el Director que aprende tus escondites), no una cifra tranquilizadora.
- **La salida brusca:** cuando lleva **3 s** escondido y la salida brusca está disponible, el prompt contextual cambia una sola vez a su forma de salida brusca (con su glifo de dispositivo, §3); su recarga de 40 s no se muestra — se muestra solo su disponibilidad, en el prompt, cuando vuelve a estar lista.
- **El sensor dormido (60 s):** el HUD **no** avisa de que el sensor despertó. Avisar sería regalar el canal: el jugador aprende la regla (no eternizarse) porque el diseño la fijó, y el mundo la ejecuta sin anunciarla — como tampoco anuncia qué escondites está aprendiendo el Director. **ADOPTADO-DbD** en su función: es el equivalente cypher de los cuervos ociosos anti-quietud de DbD (Estudio 2 §5.3, NN #26): la quietud eterna estrecha el cerco sin revelar posición.
**Cuándo aparece:** solo durante los 2 s de entrada y en el prompt de salida. Dentro del escondite, nada.
**Regla que lo gobierna:** GDD §3G + Mapa §4.2/§5.2/§6.3 + NN #24–#26. La decisión de HUD-cero dentro del escondite es de este diseño, derivada del principio §1.1–1.2: dentro de un armario, la pregunta viva no es «¿cuánto me oculta esto?» sino «¿qué se oye fuera?» — y eso lo responde el sonido, no un medidor.

### 2.9 Los demás elementos que el GDD §6 manda — y dónde viven

El GDD §6 lista seis elementos; todos están cubiertos arriba o aquí, sin añadir ninguno:

| Elemento del GDD §6 | Dónde vive en este diseño |
|---|---|
| Objetivo actual: computadoras completadas | §2.7 — línea `> NODOS n/3` + fragmentos registrados. Sin texto de misión largo en partida: el objetivo largo vive en la pausa, no en el HUD. |
| Indicador de detección: si el enemigo sospecha | Es la señal de proximidad (§2.6) **más** el estado del Banco leído en el mundo (su haz, su paso, su sonido). El HUD no añade un «ojo de sospecha» con niveles: sospecha sin dirección ni identidad es exactamente lo que los anillos ya dicen. Añadir un segundo indicador duplicaría el canal y lo convertiría en radar blando. |
| Inventario: cargas EMP disponibles | §2.2 (EMP) + §2.3 (Flipper) + la rueda (§4) para el arsenal completo. |
| Estado físico del jugador | §2.1. |
| Indicador de proximidad sonora del enemigo | §2.6 (su lectura visual mínima; su cuerpo sonoro vive en el diseño de sonido). |
| Temporizador de las computadoras | §2.7. |
| Fragmentos del código de escape | §2.7 (registro al completar) y §2.10 (la reconstrucción). |

### 2.10 La reconstrucción del código final y la fase de presión ○

**La regla (GDD §3H; Mapa §4.9 y §5.6):** con los 3 fragmentos, el jugador reconstruye el código **a mano, en la puerta del este** (el portal, zona E), mientras el Banco puede acercarse; al abrirse, la salida cruza la esclusa de K (≈20 m) hasta el punto de extracción. Al completarse el último nodo, el Banco pasa a SEARCH sostenido sobre el sector de salida; al iniciarse la reconstrucción, el Director ejecuta **una** escalada de contención (sella una puerta de la cáscara — nunca la esclusa ni sus dos accesos — y el Guardian se fija en la esclusa). **Sin temporizador de muerte:** la presión escala; no cuenta atrás hasta matarte (**ADOPTADO-DbD** en su función: el Endgame Collapse traducido a escalada de contención, Mapa §8.6).

**Cómo se lee:** durante la reconstrucción, el centro inferior muestra el progreso como secuencia de la propia clave — los fragmentos `7F · A3 · 9C` se van sellando en naranja conforme la secuencia avanza — y nada más: ni reloj, ni barra de «escape». La esclusa no pone nada en el HUD: se lee en el mundo (su luz, su respiración de presión). Si el Director sella una puerta, el mundo lo anuncia con su sonido y su piloto; el HUD no lo comenta — el jugador que oye una puerta sellarse detrás de él no necesita que se lo escriban.

---

## 3. Avisos y prompts según dispositivo — el sistema que cierra la deuda de los ~40 textos

### 3.1 La deuda, declarada

El mapa de controles implementado (2026-12-19) lo dejó escrito: **los textos de ayuda del HUD siguen mostrando la tecla de teclado** («[E] …», «Pulsa E para salir») — son **~40 apariciones en 16 archivos**, capturadas por la huella dorada. Mostrar el botón del último dispositivo usado exige un helper de prompts con memoria de dispositivo y tocar todos los sitios. Quedó anotado como tarea propia. **Este documento es el diseño de esa tarea: define el sistema completo para que, al implementarse, los ~40 textos dejen de existir como textos fijos y pasen a ser una sola llamada.**

### 3.2 El sistema — cuatro piezas

**Pieza 1 — Memoria del último dispositivo usado.**
El sistema mantiene en todo momento una única variable de presentación: `ultimo_dispositivo ∈ {teclado_raton, dualsense, xbox}`. Se inicializa al arrancar según el primer dispositivo que produzca entrada en la sesión (o el último recordado entre sesiones, si lo hay) y gobierna **todos** los glifos de todos los prompts del juego. No hay prompts «de teclado» y prompts «de mando»: hay prompts, y se dibujan con la familia vigente.

**Pieza 2 — Cambio en caliente (hot-swap).**
Cualquier entrada real de otra familia **cambia la variable al instante y redibuja el prompt visible en ese mismo fotograma de interacción**: si el jugador está frente a un nodo viendo `[E]` y toca el ✕ del DualSense, el prompt pasa a mostrar `[✕]` sin parpadeo de texto intermedio; si luego mueve el ratón o pulsa una tecla, vuelve a `[E]`. Reglas del cambio:
- El cambio lo provoca **entrada de acción**, no movimiento inercial: mover un stick sin contexto de prompt no roba la familia al teclado si el jugador solo apoyó el mando; cualquier **botón, gatillo, tecla o clic** sí la cambia. (El movimiento de cámara con stick derecho sostenido durante 1 s también cuenta como «estoy jugando con mando» — es la entrada continua que delata la mano puesta.)
- En **co-op local no hay** (el co-op es online); cada cliente dibuja los prompts con **su** último dispositivo. La memoria es por jugador, nunca por partida.
- El cambio en caliente **nunca** cambia la acción, solo su glifo: la paridad de los tres esquemas es la del mapa de controles implementado y no se toca.

**Pieza 3 — Una sola llamada por prompt (la muerte de los ~40 textos).**
Ningún sitio del juego escribe ya su propio «[E] Pulsa E para…». Cada punto de interacción pide su prompt al sistema con tres datos: **acción** (la del mapa de controles), **modo** (pulsar / mantener / soltar) y **texto** (qué se hace: «Hackear nodo», «Salir del escondite»…). El sistema compone: `[glifo según ultimo_dispositivo] + texto`. Los ~40 sitios actuales se convierten en ~40 llamadas al mismo helper — que es exactamente el alcance que el mapa de controles anotó («un helper de prompts con memoria de dispositivo y tocar todos los sitios») — y a partir de ahí, **ningún texto nuevo puede nacer con una tecla escrita a mano**: si no pasa por el helper, no es un prompt.
Formato del prompt: glifo dentro de corchetes en la tipografía de terminal, seguido del texto en forma breve e imperativa: `[E] Hackear nodo` · `[✕] Hackear nodo` · `[A] Hackear nodo`. Los modos se leen en el propio glifo compuesto: mantener se marca con el glifo sostenido y la palabra «mantener» solo cuando la acción lo exige por diseño (la carga de LA HALVIN-GUN, §3.3); soltar solo se anuncia en la carga del arma, que es la única acción de soltar del juego.

**Pieza 4 — Iconos por familia.**
Tres familias, un solo juego de glifos por familia, tomados **exactamente** del mapa de controles implementado (§3.3). En teclado se muestra la tecla tal cual; en DualSense, el símbolo de la botonera (✕ □ △ ○) y los nombres de sistema (L1/L2/L3, panel táctil, Options); en Xbox, la letra (A B X Y) y los nombres de sistema (LB/LT, View, Menu). **Nunca se mezclan familias en un mismo prompt** y nunca se muestra la alternativa («pulsa E o ✕»): se muestra la tuya.

### 3.3 Tabla de glifos — copiada del mapa de controles implementado

Autoridad: `MAPA-CONTROLES-PS5-XBOX.md` (implementado el 2026-12-19 en la rama `controles/gamepad-ps5-xbox`; los tres esquemas conviven, ningún binding de teclado se quitó, `device = -1` en los eventos de mando). Esta tabla no añade ni cambia ningún binding: es la misma tabla, leída como tabla de presentación.

| Acción | Teclado / ratón | PS5 (DualSense) | Xbox |
|---|---|---|---|
| Interactuar (nodos, escondites, puertas, recoger) | **E** | **✕** | **A** |
| EMP | **F** | **□** | **X** |
| Flipper (dominar un dron) | **R** | **△** | **Y** |
| Cargar LA HALVIN-GUN (mantener; soltar = descargar) | **Q** (mantener) | **L2** (mantener; soltar = descargar) | **LT** (mantener; soltar = descargar) |
| Disparar arma convencional (GHOST / PEACEMAKER) | **V** | **R2** | **RT** |
| Rueda del arsenal / Inventario | **Tab** | **Panel táctil** *(inventario — ver nota de la rueda, §4.2)* | **View (⧉)** *(inventario — ver nota de la rueda, §4.2)* |
| Pausa (y salto de la escena de recepción en repeticiones) | **Esc** | **Options** | **Menu (☰)** |
| Correr (mantener) | **Shift** (mantener) | **L3** — pulsar el stick izquierdo (mantener) | **L3** — pulsar el stick izquierdo (mantener) |
| Agacharse (mantener) | **Ctrl** (mantener) | **○** (mantener) | **B** (mantener) |
| Moverse | WASD / flechas | Stick izquierdo (analógico) | Stick izquierdo (analógico) |
| Cámara | Ratón | Stick derecho | Stick derecho |
| Abrir la rueda del arsenal (mantener; soltar = confirmar) | **Tab** (mantener) | **L1** (mantener) | **LB** (mantener) |

**Notas de fidelidad al mapa implementado:**
- Los gatillos conservan su semántica verificada en el código: `weapon_charge` se consume con `is_action_pressed`/`is_action_released`, así que **mantener L2/LT carga y soltarlo descarga**, idéntico a Q; `weapon_fire` se consume con `is_action_pressed`, así que **apretar R2/RT dispara**, idéntico a V. El sistema de prompts hereda esa semántica: el prompt de carga dice «mantener» y el de disparo no.
- La fila de la rueda merece una precisión honesta (ver §4.2): el mapa implementado asigna **Tab / panel táctil / View** a *Inventario*, y el diseño aprobado de la rueda asigna **mantener Tab** en teclado y **mantener L1/LB** en mando a *abrir la rueda*, declarando que en teclado Tab «sustituye a la pantalla de inventario como gesto principal». Ambas fuentes conviven así: **Tab es el gesto de la rueda en teclado** y **L1/LB es el gesto de la rueda en mando**; el panel táctil / View quedan como el gesto de inventario en mando según el mapa implementado. Este diseño no reasigna ninguno: presenta cada gesto con su glifo correcto en su familia y deja la convivencia exactamente como las dos fuentes la fijaron.
- Movimiento y cámara no generan prompts de botón (son ejes); cuando un tutorial necesite nombrarlos, se nombran por su fila («Stick izquierdo», «Ratón») con la misma memoria de dispositivo.

### 3.4 Dónde aparece cada prompt — inventario de contextos

Todo prompt del juego nace de esta lista de contextos (los ~40 textos actuales se reparten entre ellos); cada contexto usa la acción indicada y el sistema de §3.2:

| Contexto | Acción | Ejemplo compuesto (teclado / DualSense / Xbox) |
|---|---|---|
| Hackear un nodo | Interactuar | `[E] Hackear nodo` / `[✕] Hackear nodo` / `[A] Hackear nodo` |
| Entrar en un escondite | Interactuar | `[E] Esconderse` / `[✕] …` / `[A] …` |
| Salir de un escondite (incl. salida brusca disponible) | Interactuar | `[E] Salir` / `[✕] Salir` / `[A] Salir` |
| Abrir / cerrar puerta, derribar rack, recoger objeto o cartucho | Interactuar | `[E] Recoger cartucho` / … |
| Reconstruir el código en la puerta del este | Interactuar (mantener durante la secuencia) | `[E] Reconstruir código` / … |
| Cortar la bolsa de monedas de la pierna | Interactuar (mantener: 3,5 s solo / 1,5 s acompañado) | `[E] Cortar la bolsa` / … |
| Desactivar sensor en su consola | Interactuar (4 s, agachado) | `[E] Desactivar sensor` / … |
| Estabilizar / liberar / reanimar a un compañero (co-op) | Interactuar (mantener: 16/20 s · 6 s · 12 s) | `[E] Estabilizar` / … |
| Lanzar EMP | EMP | `[F] EMP` / `[□] EMP` / `[X] EMP` |
| Dominar un dron | Flipper | `[R] Dominar dron` / `[△] …` / `[Y] …` |
| Cargar / descargar LA HALVIN-GUN | Cargar (mantener / soltar) | `[Q mantener] Cargar` / `[L2 mantener] Cargar` / `[LT mantener] Cargar` |
| Disparar PEACEMAKER (o GHOST) | Disparar | `[V] Disparar` / `[R2] Disparar` / `[RT] Disparar` |
| Abrir la rueda del arsenal | Rueda (mantener) | `[Tab mantener] Arsenal` / `[L1 mantener] Arsenal` / `[LB mantener] Arsenal` |
| Correr / agacharse (solo tutorial del 001) | Correr / Agacharse | `[Shift mantener] Correr` / `[L3 mantener] …` · `[Ctrl mantener] Agacharse` / `[○ mantener] …` / `[B mantener] …` |
| Pausar; saltar la recepción en repetición | Pausa | `[Esc] Pausa` / `[Options] …` / `[Menu] …` |

Los prompts de tutorial (correr, agacharse, la rueda, el EMP) solo existen en el Bloque 001 y solo hasta que el jugador ejecuta la acción una vez: el tutorial se retira al ser obedecido, no al ser leído.

### 3.5 Vía de implementación — G.U.I.D.E, CANDIDATO registrado

En la política «open source primero» (adoptada por Sr. Stone, 2026-12-19) consta registrado **G.U.I.D.E** (de godotneers, licencia **MIT**) como candidato para exactamente esta pieza: «entrada unificada teclado/PS/Xbox con contextos, remapeo en vivo y **avisos en pantalla según el dispositivo** (iconos Xelu CC0) — cierra la tarea pendiente de prompts por dispositivo». La propia política anota su cautela: **su README admite poco uso todavía; entra como candidato a evaluar, no como hecho**.

Este diseño se escribe **agnóstico a la vía**: el sistema de §3.2 (memoria, hot-swap, llamada única, tres familias) es el requisito; G.U.I.D.E es la **candidatura registrada para implementarlo**, a evaluar por el protocolo de la política (licencia verificada en la fuente oficial, versión fijada compatible con el Godot del proyecto, mantenimiento vivo, integración por rama con la suite en verde y lectura previa del código de terceros). Si la evaluación lo descarta, el sistema se construye propio con la misma especificación — y en ningún caso este documento afirma que G.U.I.D.E esté integrado hoy. Lo que sí está cerrado es el diseño: la deuda de los ~40 textos se paga con este sistema, lo implemente quien lo implemente.

---

## 4. La rueda del arsenal — integrada, no rediseñada

Autoridad íntegra: `DISENO-RUEDA-ARSENAL-2026-12-19.md` (pedida expresamente por Sr. Stone, 2026-12-19 13:01 AST). Esta sección **no rediseña la rueda**: fija cómo convive con el resto del HUD definido en §2.

### 4.1 La rueda, tal como fue aprobada (resumen fiel)

- **Qué es:** una **rueda radial de selección** que muestra de un vistazo todo lo que el jugador lleva y permite cambiar sin salir de la partida. Es **selección, no un menú de pausa**: no abre pantallas ni detiene al Banco.
- **Contenido (5 piezas):** **LA HALVIN-GUN** (con su nivel de carga/combustible de basura visible) · **GHOST** (con su munición) · **PEACEMAKER** (con su munición — 2 disparos: se lee de un vistazo) · **EMP** (con las cargas que quedan) · **FLIPPER** (con su estado: listo o en su cadencia — una vez cada dos niveles en solitario; por grupo en co-op). **Lo que no se tiene todavía aparece apagado/bloqueado en su hueco**: la rueda también enseña qué falta por encontrar o construir.
- **Uso:** en mando, **mantener L1/LB** abre la rueda, el **stick derecho** apunta a la pieza y **soltar L1/LB confirma**; en teclado/ratón, **mantener Tab** abre la rueda (sustituye a la pantalla de inventario como gesto principal), el **ratón** apunta y **soltar Tab confirma**.
- **Tiempo:** abrir la rueda no pausa el peligro — en **solitario** el tiempo se frena mucho mientras está abierta (decisión de trabajo, reversible); en **co-op** no se frena (el mundo es compartido).
- **Cambio de pieza:** rápido pero **no instantáneo** — la animación de cambio es la ventana de vulnerabilidad. Sacar la PEACEMAKER no hace ruido; dispararla sigue alimentando al Director.
- **Estética:** cypher — anillo de nodos estilo cadena de bloques; cada pieza es un nodo del anillo, con el ₿ y el estado en el lenguaje visual del juego (carga → hash → conexión); nunca una rueda genérica de otro juego.
- **Dónde entra:** forma parte del Nivel 1 al 100 % y se construye con la capa de personaje/arsenal, junto con la interfaz de carga de LA HALVIN-GUN.

### 4.2 Convivencia con el HUD — las reglas de integración

1. **Mientras la rueda está abierta, el HUD mínimo se retira a su mínima expresión:** quedan solo el glifo de estado de salud (si es Herido/Crítico) y la señal de proximidad en su lectura visual — porque el peligro no se ha pausado y esos dos canales son los que pueden matarte mientras eliges. Desaparecen: contadores de esquina, línea de nodos y cualquier prompt contextual (el prompt activo pasa a ser el de la rueda: apuntar y soltar para confirmar). Al cerrarse la rueda, el HUD vuelve exactamente como estaba.
2. **La rueda es la casa de lo consultable; el HUD, de lo urgente.** Todo lo que §2 dejó «a consultar» vive aquí y solo aquí: la munición del arma guardada, el estado completo del Flipper (listo / en cadencia / vuelve en el bloque N), el combustible total de LA HALVIN-GUN y los componentes que le falten, las cargas EMP en su forma completa. La rueda no duplica lo urgente: no muestra salud (eso lo dice el cuerpo) ni relojes de nodo (eso lo dice cada nodo).
3. **Los estados se leen con el mismo lenguaje que el HUD:** bloques por cartucho y por carga (`▮▮`), naranja `#F7931A` solo para lo que importa en el momento (la pieza apuntada y el ₿ del anillo), verde fósforo para los textos de estado, huecos **apagados** — gris oscuro, sin glifo de candado genérico — para lo no obtenido: en el 001, la **GHOST** vive apagada (se encuentra en el 008) y **LA HALVIN-GUN** muestra su progreso de construcción (componentes reunidos de los del nivel y combustible), no un candado: enseñar qué falta es su función aprobada.
4. **Apertura y glifos por dispositivo:** la rueda se abre con el gesto de su familia — **Tab** mantener (teclado) · **L1** mantener (DualSense) · **LB** mantener (Xbox) — y su prompt, cuando el tutorial del 001 lo presenta, sale del sistema de §3 con esa misma memoria de dispositivo. Dentro de la rueda, apuntar es **ratón** (teclado) o **stick derecho** (mando) y confirmar es **soltar** el gesto de apertura en las tres familias — la única acción de «soltar para confirmar» junto con la descarga de LA HALVIN-GUN, y el prompt de la rueda lo dice con esa palabra.
5. **La convivencia Tab / inventario queda como las fuentes la fijaron** (ver la nota de §3.3): en teclado, mantener Tab es el gesto principal de la rueda y sustituye a la pantalla de inventario como gesto; en mando, el mapa implementado asigna el inventario al panel táctil (DualSense) / View (Xbox) y la rueda a L1/LB. Este diseño no mueve ninguno de los dos gestos: los presenta, cada uno con su glifo, y registra la convivencia como tensión documental en §6 para que la integración la deje escrita en un solo sitio al construir.
6. **El cambio de pieza se anuncia en el HUD al completarse:** al cerrar la rueda con una pieza nueva, la esquina inferior derecha adopta durante 2 s la lectura de la pieza elegida (su munición o su combustible, según §2.4–§2.5) y luego vuelve a su estado normal. Si la pieza elegida es la que ya estaba en mano, la rueda se cierra sin anuncio: no ha pasado nada y el HUD no finge que pasó.
7. **En co-op la rueda no frena el tiempo** (regla aprobada) y por tanto tampoco retira el HUD con la misma profundidad: la señal de proximidad y el estado se quedan siempre; es la misma rueda, con el mundo corriendo — cada jugador abre la suya con su dispositivo y su memoria de glifos (§3.2, pieza 2).

---

## 5. TABLA FINAL — cada elemento × (cuándo aparece · cómo se lee en cada dispositivo · regla que lo gobierna)

*«Cómo se lee en cada dispositivo» se refiere a la presentación: el HUD es visual y corporal; lo que cambia por dispositivo es (a) el glifo de sus prompts (§3) y (b) el canal háptico, que solo existe con mando. Donde no hay diferencia, la fila lo dice: inventar diferencias sería romper la paridad implementada.*

| Elemento | Cuándo aparece | Cómo se lee — Teclado/ratón | Cómo se lee — DualSense | Cómo se lee — Xbox | Regla que lo gobierna |
|---|---|---|---|---|---|
| **Salud: Sano** | Siempre (como ausencia) | Sin marca: cuerpo erguido, sin viñeta ni glifo | Ídem (+ sin háptica) | Ídem | GDD §4 — 3 estados sin barra |
| **Salud: Herido** | Al bajar un estado por golpe del Banco/killer | Viñeta fría que respira + `> HERIDO`; postura y respiración audible en el mundo | Ídem + **un pulso háptico** al recibir el golpe | Ídem + un pulso háptico | GDD §4 · NN #11–#12 · velocidad 3,6 m/s (NN #2) |
| **Salud: Crítico + inestabilidad** | Al bajar el segundo estado | Visión afectada, viñeta que **late** al ritmo de los 30 s (sin número ni barra) | Ídem + **latido háptico** continuo acelerándose | Ídem + latido háptico | GDD §4 · NN #13 (30 s) · el latido como lectura corporal: **ADOPTADO-DbD** en función |
| **Cargas EMP** | Permanente mínimo si quedan; grande 2 s al gastar/recoger | `> EMP ▮▮` (bloques por carga) | Ídem (sin glifo: no es prompt) | Ídem | GDD §3E y §6 · 2 cargas, 12 s, 8 m (Mapa §5.5) |
| **Flipper: listo** | Solo con un dron dominable en radio | `> FLIPPER: LISTO` + prompt `[R] Dominar dron` | Ídem + prompt `[△] Dominar dron`; el dron aliado se lee por su ojo naranja en el mundo | Ídem + prompt `[Y] Dominar dron` | GDD §3E — 1 uso cada 2 bloques, aliado hasta que lo destruyan |
| **Flipper: enlace perdido** | 3 s al caer el dron aliado | `> FLIPPER: ENLACE PERDIDO` | Ídem | Ídem | GDD §3E |
| **Munición del arma en mano (PEACEMAKER; GHOST desde el 008)** | Solo con el arma en mano | `> ▮▮ (+reserva)` en bloques por cartucho | Ídem | Ídem | GDD §3J · PEACEMAKER inicial con 2 (decisión 2026-12-19) · GHOST en el 008 |
| **Carga de LA HALVIN-GUN** | Solo mientras se mantiene la carga | Anillo ₿ central + cadena de nodos en el mundo + `[Q mantener]`; combustible `> SCRAP ▮▮▮` bajo el anillo | Ídem con `[L2 mantener; soltar = descargar]` | Ídem con `[LT mantener; soltar = descargar]` | GDD §3J — carga 3 s, ≤3 objetivos, SCRAP FUEL |
| **Señal de proximidad 32 m** | Al entrar una amenaza en el anillo exterior | Un destello de interferencia en la franja de terminal | Ídem | Ídem | NN #21 — distancia sin dirección (**ADOPTADO-DbD** en origen, hoy valor aprobado) |
| **Señal de proximidad 16 m** | Amenaza dentro del anillo medio | Interferencia sostenida leve (micro-glitch) en la franja de terminal | Ídem | Ídem | NN #21 · la dirección se lee en el mundo (conos y cámaras visibles), nunca en el HUD |
| **Señal de proximidad 8 m** | Amenaza dentro del anillo interior | Interferencia fuerte + temblor del borde inferior al ritmo del pulso sonoro | Ídem | Ídem | NN #21 · sin baño rojo jamás (Art Bible v2 §6) |
| **Señal reducida 24 m / sigilo 0 m** | Clase reducida: anillos 24/12/6 · Clase sigilo: **ninguna lectura visual** (su peaje es sonoro) | Sin lectura (sigilo) | Sin lectura (sigilo) | Sin lectura (sigilo) | NN #22 — el silencio absoluto gratis no existe (**ADOPTADO-DbD**) |
| **Estado de nodos** | Desde el primer nodo descubierto hasta completar los 3 | `> NODOS n/3` + `> FRAGMENTO … REGISTRADO` al completar | Ídem | Ídem | GDD §3B y §6 · 3 nodos obligatorios en el 001 (Mapa §5.5) |
| **Temporizador de nodo** | En la pantalla del propio nodo y durante su puzzle — **nunca** como reloj global | `> T-45 …` en la terminal del nodo, en el mundo | Ídem | Ídem | GDD §3B · 45 s; a cero, explosión (Mapa §5.5) |
| **Aviso de explosión de nodo** | Una sola vez, al explotar un nodo | `> NODO PERDIDO — EXPLOSIÓN` | Ídem | Ídem | GDD §3B — el mundo ya lo oyó; el HUD no lo oculta |
| **Entrada a escondite** | Durante los 2 s de la entrada cuidadosa | `> ENTRANDO…` + prompt de cancelar; al completarse, **HUD cero** dentro | Ídem con glifos ✕ | Ídem con glifos A | NN #24 (2 s) · Mapa §4.2 |
| **Dentro del escondite** | Todo el tiempo escondido | Nada en pantalla: la cámara a casi primera persona *es* el indicador | Ídem | Ídem | Cámara oficial 2026-12-18 · GDD §3G · graduación 1,0/0,7/0,55 sin cifra en pantalla |
| **Salida brusca disponible** | Tras 3 s escondido, en el prompt de salida; su recarga (40 s) no se muestra | El prompt de salida cambia a su forma brusca: `[E] Salir` | `[✕] Salir` | `[A] Salir` | NN #25 — aturde ≤2,5 m, 3 s, recarga 40 s |
| **Sensor dormido (60 s de quietud)** | **Nunca se anuncia** | — | — | — | NN #26 — **ADOPTADO-DbD** en función (cuervos ociosos → sensores que despiertan) |
| **Bolsa de monedas en la pierna** | Al pisar una bolsa, hasta cortarla | El mundo lo dice (ruido continuo, −40 % de velocidad) + prompt `[E] Cortar la bolsa` al detenerse a cortar | Ídem con `[✕]` | Ídem con `[A]` | Habilidad aprobada de THE BANKER · NN #27–#28 (corte 3,5 s / 1,5 s) |
| **Prompt contextual genérico** | Al entrar en radio de cualquier interacción | `[E] + texto` — glifo del último dispositivo usado | `[✕] + texto` | `[A] + texto` | Sistema de §3 — memoria de dispositivo + cambio en caliente; cierra la deuda de los ~40 textos |
| **Prompt EMP / Flipper** | Con el objetivo en radio | `[F]` / `[R]` | `[□]` / `[△]` | `[X]` / `[Y]` | Mapa de controles implementado (glifos exactos) |
| **Rueda del arsenal** | Mientras se mantiene el gesto de apertura | **Tab** mantener; ratón apunta; soltar confirma | **L1** mantener; stick derecho apunta; soltar confirma | **LB** mantener; stick derecho apunta; soltar confirma | Diseño de la rueda aprobado (2026-12-19) — §4 de este documento la integra sin rediseñarla |
| **Reconstrucción del código final** | En la puerta del este, con los 3 fragmentos, durante la secuencia | Fragmentos `7F · A3 · 9C` sellándose en naranja; sin reloj ni barra | Ídem | Ídem | GDD §3H · Mapa §4.9 · fase de presión **sin** temporizador de muerte (**ADOPTADO-DbD** en función) |
| **Pausa / salto de escena** | Al pulsar el gesto de pausa | `[Esc]` | `[Options]` | `[Menu]` | Mapa de controles implementado |

---

## 6. Verificación cruzada

### 6.1 Contra el mapa de controles implementado (`MAPA-CONTROLES-PS5-XBOX.md`)

| Comprobación | Resultado |
|---|---|
| Glifos de Interactuar **E / ✕ / A** | ✔ Copiados exactos (§3.3) |
| Glifos de EMP **F / □ / X** y de Flipper **R / △ / Y** | ✔ Copiados exactos |
| Carga **Q mantener / L2 / LT** con soltar = descargar; disparo **V / R2 / RT** | ✔ Con su semántica verificada en el código (`is_action_pressed`/`is_action_released`), heredada por los prompts |
| Inventario **Tab / panel táctil / View** y Pausa **Esc / Options / Menu** | ✔ Copiados exactos |
| Correr **Shift / L3** y Agacharse **Ctrl / ○ / B**, ambos «mantener» | ✔ Copiados exactos, con su «mantener» |
| Ningún binding nuevo ni cambiado por este diseño | ✔ Este documento es de presentación: la paridad de los tres esquemas queda intacta |
| La deuda anotada por el propio mapa (~40 textos «[E]…» en 16 archivos; hace falta «un helper de prompts con memoria de dispositivo y tocar todos los sitios») | ✔ §3 diseña exactamente ese helper: memoria del último dispositivo, cambio en caliente y llamada única por prompt. La huella dorada que captura esos textos se moverá al implementarlo — es el coste ya anotado por la fuente, no una sorpresa nueva |
| **Tensión registrada (hecho):** el mapa implementado no contiene ninguna fila para **L1/LB** — la rueda en mando (**L1/LB**, del diseño aprobado de la rueda) no es un binding del mapa de controles | ⚠ No es contradicción de diseño (son documentos de capas distintas: bindings implementados vs. diseño aprobado pendiente de construir), pero al construir la rueda habrá que **añadir** esos bindings al mapa y a esta tabla en el mismo cambio. Este diseño lo deja escrito para que no se pierda |

### 6.2 Contra el diseño aprobado de la rueda (`DISENO-RUEDA-ARSENAL-2026-12-19.md`)

| Comprobación | Resultado |
|---|---|
| Contenido: HALVIN-GUN con carga/combustible · GHOST con munición · PEACEMAKER con munición · EMP con cargas · FLIPPER con estado | ✔ §4.1 y la tabla final lo recogen sin alterar una pieza |
| Lo no obtenido aparece **apagado/bloqueado** en su hueco | ✔ §4.2.3 — en el 001: GHOST apagada; HALVIN-GUN muestra su progreso de construcción |
| Apertura: mantener **L1/LB** (mando) o **Tab** (teclado); apuntar con stick derecho / ratón; soltar confirma | ✔ §3.3, §4.1, §4.2.4 y tabla final |
| La rueda es selección, no pausa; en solitario el tiempo se frena mucho, en co-op no | ✔ §4.1 y §4.2.1/4.2.7 — el HUD se retira sin fingir pausa |
| Cambio de pieza rápido pero no instantáneo; la animación es la ventana de vulnerabilidad | ✔ §4.1; §4.2.6 fija su anuncio en el HUD al completarse |
| Estética cypher: anillo de nodos estilo cadena de bloques, ₿ y lenguaje carga → hash → conexión | ✔ §4.2.3 — el mismo lenguaje que la carga de LA HALVIN-GUN (§2.5) |
| **Tensión registrada (hecho):** la rueda dice que en teclado Tab «sustituye a la pantalla de inventario como gesto principal», mientras el mapa implementado asigna Tab / panel táctil / View a *Inventario* sin distinguir gesto corto/largo ni rueda en mando | ⚠ §3.3 (nota) y §4.2.5 fijan la convivencia sin reasignar nada: Tab = rueda en teclado; L1/LB = rueda en mando; panel táctil/View = inventario en mando. La unificación en un solo texto corresponde a la integración al construir la rueda — este diseño no la resuelve por su cuenta porque ninguna de las dos fuentes autoriza a tocar la otra |

### 6.3 Contra el GDD, la Art Bible y el mapa del 001

| Comprobación | Resultado |
|---|---|
| Los seis elementos del GDD §6 están todos, y no sobra ninguno | ✔ Tabla de §2.9, elemento por elemento |
| Salud en 3 estados sin barra (GDD §4) | ✔ §2.1 — la lectura es corporal/pantalla/háptica; ninguna barra ni número de vida en todo el documento |
| HUD mínimo y diegético, tipografía de terminal «> », nada de panel de estadísticas (Art Bible v2 §9) | ✔ Principio §1 y su aplicación en cada elemento |
| Paleta: naranja `#F7931A` único cálido · rojo `#B3202C` solo señal puntual · verde fósforo solo capa Cipher (Art Bible v2 §3 y §6) | ✔ §1.4; la señal de proximidad y la alarma nunca tiñen la pantalla de rojo |
| Anillos 32/16/8, reducida 24, sigilo 0 con peaje (NN #21–#22; Mapa §5.2/§6.3) | ✔ §2.6 con su lectura visual mínima; el diseño de sonido queda remitido a su propio documento, como manda la tarea |
| Temporizador de nodo 45 s y explosión (GDD §3B; Mapa §5.5) | ✔ §2.7 |
| EMP 2 / 12 s / 8 m y Flipper 1 cada 2 bloques (GDD §3E) | ✔ §2.2 y §2.3 |
| PEACEMAKER inicial con 2 cartuchos; GHOST en el 008; HALVIN-GUN 3 s / ≤3 / SCRAP FUEL (GDD §3J) | ✔ §2.4 y §2.5 |
| Escondites graduados 1,0/0,7/0,55, entrada 2 s, inspección 2,3 s, salida brusca y sensor dormido 60 s (Mapa §4.2/§5.2; NN #24–#26) | ✔ §2.8 — con HUD cero dentro del escondite |
| G.U.I.D.E como vía para los avisos por dispositivo | ✔ §3.5 — registrado como **CANDIDATO** (MIT, godotneers, iconos Xelu CC0) según la política «open source primero», con su cautela («poco uso todavía») copiada; nunca afirmado como integrado |
| Marcas ADOPTADO-DbD solo donde manda la regla por defecto | ✔ Marcados: el latido corporal de Crítico, el sensor dormido sin anuncio, la fase de presión sin temporizador de muerte, y el origen del sistema de anillos (hoy ya valor aprobado en NN). Todo lo demás nace de decisiones de Sr. Stone, del GDD, de NN o de diseños aprobados — y así se cita en cada fila |

**Tensiones detectadas (hechos):** las dos únicas son las registradas en §6.1 y §6.2 — ambas sobre la rueda (la ausencia de L1/LB en el mapa de bindings implementado y la convivencia Tab/inventario entre las dos fuentes). Ninguna afecta a los glifos, a los valores ni a ningún elemento del HUD: son tareas de integración al construir la rueda, y quedan escritas aquí para que se resuelvan en un solo cambio, con Sr. Stone pudiendo revertir cualquier ADOPTADO-DbD con una palabra.

---
*Fin del diseño. El HUD del Bloque 001 queda definido elemento a elemento, el sistema de avisos por dispositivo cierra en diseño la deuda de los ~40 textos, y la rueda aprobada queda integrada sin tocar su diseño. Lo siguiente es implementarlo — por la vía candidata registrada o por código propio — cuando la capa de interfaz entre en construcción.*
