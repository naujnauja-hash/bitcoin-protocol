# BITCOIN PROTOCOL — Game Design Document

**Versión:** 1.1 · **Estado:** Diseño confirmado por Sr. Stone

> **Estado de armonización — 2026-12-20.** Este documento se armonizó hoy
> con las decisiones de Sr. Stone del 2026-12-19 y el 2026-12-20. Queda
> incorporado: el roster oficial de **LOS 7** y su mapa de tramos (§3K,
> sin nombres del escalafón prototipo anterior); las habilidades
> definitivas de **THE BANKER** (−15 % a la velocidad de reparar + trampas
> de bolsas de monedas; **sin drones**) y su **manifestación en persona en
> el Bloque 001 (Opción A)** y en la cinemática **BLOQUE CERO**; la regla
> de que **los drones son el poder de THE WATCHER** (debut en su tramo;
> el Bloque 001 no tiene drones); la regla de **cámaras** (funcionales
> solo con THE WATCHER y THE TECHNOCRAT; en los demás bloques son solo
> aspecto visual) y los **sensores de suelo** como sistemas funcionales
> del edificio; la **Tesorería** cuidada por sensores y la ruta del
> Banker, sin enemigos de relleno; el **Bloque 001 con cinco
> computadoras** y el **Sistema de Descripción** (cinco tipos de desafío,
> una pista por terminal, sistema de pistas **híbrido** — en el mundo y
> en el inventario — y contraseña maestra en la Esclusa), con la regla de
> presión cerrada en **30 s por intento** y progreso persistente; la
> contraseña de la Esclusa en **cooperativo** (registro de pistas
> compartido: cualquiera la introduce mientras los demás cubren); el
> **brinco del jugador** y la separación de botones (interactuar en
> □/X); los **escondites aprobados de las 5 piezas de LA HALVIN-GUN en el
> Bloque 001** (la cacería vive en el 001: las secciones del taller del
> 013 y las mejoras del 017 quedan marcadas como superadas en ese punto);
> **MISS BUNNY** como puerta de **entrada y salida** de cada bloque, con
> su máscara oficial de porcelana agrietada con forma de cara humana y su
> **vórtice en el ojo**; la **regla del agua** (hay agua, nunca dentro del
> banco) y el **tramo de llegada** previo al 001 como pieza futura; la
> **señalética** (la cara pública es CENTRAL BANK y CBDC; la marca
> Bitcoin, solo en la bóveda) y el **contraste deterioro/lujo**; las
> **constantes universales de ataque** como plantilla del Banco Central y
> de LOS 7, con el **modelo de captura por golpes** del paquete de escape
> (la captura solo ocurre con un golpe sobre un jugador ya en Crítico;
> velocidad de persecución del Banker fijada en 4,4 m/s); y la tabla de
> **velocidades aprobadas** como regla vigente (§3A).
>
> **Queda ABIERTO / PENDIENTE (no decidir en este documento):** la
> **fusión 5→4** de componentes de LA HALVIN-GUN (propuesta; el diseño
> vigente es de **5 componentes**); las **habilidades descritas de 4
> killers** pendientes de aprobación de Sr. Stone — THE WATCHER (con la
> parte de los drones ya **ratificada** el 2026-12-20; el resto,
> pendiente), THE PRESIDENT, THE TECHNOCRAT y THE 33RD DEGREE MASON —;
> los **estilos de laptop por personaje** y las **habilidades de los
> personajes jugables**; la **imagen oficial de THE WATCHER**; el punto de
> código **INC-6** (la excepción `_try_ghost_fire` en 008/009); la
> **relación entre el tramo de llegada y la cinemática BLOQUE CERO**; el
> **panel ₿ de la zona F** (su encaje con la directiva de señalética se
> decide en la Etapa 5); y el **conflicto C-1** (Bloodlust de DbD contra
> el Threat Director), listado y sin resolver. El **cooperativo** está
> **DISEÑADO** (diseño cerrado, §7); su **implementación** en red está en
> el **Paso 6 del plan de cierre de brechas** — el GDD describe el diseño,
> no el estado del código.
**Actualización 2026-12-17:** la campaña pasa a **21 niveles en 5 actos**, se
especifica la cinemática de apertura «BLOQUE CERO» y el **cooperativo 1–4
jugadores** pasa a ser requisito de diseño (decisión de Sr. Stone).
**Actualización 2026-12-17 (killers):** se añaden los **7 killers** — ejecutores
de élite del Banco Central, uno cerrando cada capítulo de 3 bloques
(003/006/009/012/015/018/021), §3K (decisión de Sr. Stone).
**Corrección 2026-12-17 (18:41 AST):** el killer del Bloque 021 **no es THE
EXECUTOR**: es **WHO KNOWS WHO, el dueño del mundo** — una persona por
**encima** del Banco Central, no un ejecutor suyo; el Banco responde ante él
(§3K). THE EXECUTOR queda retirado como jefe del 021 (decisión de Sr. Stone).
**Reestructuración 2026-12-17 (18:44–18:45 AST):** los killers se redefinen —
**THE FAMILY** (cinco casas: banca, señal, energía, armas y cosecha; Bloques
003–015), el **capítulo doble del poder visible** en el Bloque 018
(**THE TECHNOCRAT** → **THE PRESIDENT**) y **WHO KNOWS WHO** en el 021. Los
seis ejecutores del Banco quedan retirados como jefes y se conservan como
clases de secuaces de élite (§3K) (decisión de Sr. Stone).
**Roster oficial 2026-12-19 (00:29 AST):** Sr. Stone nombró él mismo a
**los 7 personajes jefe**: **WHO KNOWS WHO · THE FAMILY · THE 33RD DEGREE
MASON · THE PRESIDENT · THE TECHNOCRAT · THE BANKER · THE WATCHER**
(registro en `LOS-7-REGISTRO-2026-12-19.md`). THE FAMILY cuenta como uno
de los 7 (en el 020, según la corrección anterior). Figuras nuevas sin
diseño aún: THE 33RD DEGREE MASON y THE WATCHER; THE BANKER queda por
fijar contra la figura bancaria de la Familia y el Banco Central. El orden de su lista es de
poder, no de aparición.
**Mapa de niveles APROBADO 2026-12-19 (01:31 AST):** 003 **THE BANKER** ·
006 **THE WATCHER** · 009 aparato de la casa de la energía · 012 aparato
de la casa de las armas · 015 **THE 33RD DEGREE MASON** · 018 THE
TECHNOCRAT → THE PRESIDENT · 020 **THE FAMILY** junta · 021 **WHO KNOWS
WHO**. THE BANKER rige por su imagen oficial propia (suministrada por
Sr. Stone el 2026-12-19), figura propia distinta de la figura bancaria de la Familia. Tabla y
consecuencias en `LOS-7-REGISTRO-2026-12-19.md`; la armonización del
texto del §3K con este mapa es el paso documental siguiente.
**Requisito 2026-12-19 (01:32 AST):** **cada boss tendrá sus habilidades
y sus cinemáticas**. **Corrección 2026-12-19 (01:37 AST): «Yo decido las
habilidades» — las habilidades de cada boss las dicta Sr. Stone.** Los
núcleos mecánicos que hoy corren por encuentro quedan como **andamiaje
provisional** (mantienen el juego jugable y la suite en verde); ninguno
es la habilidad definitiva hasta que él dicte la suya, y ninguna sesión
inventa ni presenta como final una habilidad no dictada por él. Hoja
para dictarlas: `~/workspace/proactivity/los-7-habilidades-hoja.md`.
Las cinemáticas de jefe no existen aún en el código y se producirán en
la capa de personajes/cinemáticas (tras la Fase 2). Prueba
de jugabilidad e incongruencias detectadas:
`INFORME-PRUEBA-JUGABILIDAD-2026-12-19.md` (suite verde: 135 aserciones
+ huella 18/18 + prioridad 125/125; INC-1: las identidades en código y
en la tabla de campaña siguen siendo las del escalafón anterior).
**Actualización 2026-12-19 (armonización con las decisiones del día):**
cinco decisiones de Sr. Stone tomadas hoy quedan aplicadas en este
documento como notas fechadas junto a cada texto afectado: **(1)** el
cooperativo pasa de 1–4 a **1–5 jugadores** (§7, tabla de identidad, §6);
**(2)** el arma construible se llama **LA HALVIN-GUN** — ya no
FRANKENSTEIN — y se construye con **4 componentes + combustible de
basura**, en alusión al Halving de Bitcoin (§3J) *(corrección
2026-12-20: esa redacción daba la fusión por decidida; la lectura que
manda — la del propio §3J y la de `DISENO-HALVIN-GUN-FUSION-4-2026-12-19.md`
— es que el diseño **vigente es de 5 componentes** y la fusión a 4 es una
**propuesta pendiente** de aprobación de Sr. Stone)*; **(3)** el tamaño
objetivo de los mapas es **~10.000 m² por bloque**, por ampliación en
cáscara perimetral sobre el núcleo validado (§5); **(4)** el orden de
producción pasa a ser **por bloques, con foco total en el Bloque 001
hasta dejarlo al 100 %** antes de pasar al siguiente (§5); **(5)**
**MISS BUNNY** entra al elenco con su ficha cerrada (§3L). Fuentes:
`NOTA-DIMENSIONES-ARMAS-2026-12-19.md`,
`DECISION-ORDEN-POR-CAPITULOS-2026-12-19.md`,
`PERSONAJE-LA-ANFITRIONA-2026-12-18.md`.
**Reescritura 2026-12-19 (12:10–12:13 AST):** por orden de Sr. Stone, la
**§3K queda reescrita** con el roster oficial de los 7, y se actualizan
las marcas de killer de la §5 y la fila «Jefes» de la tabla de identidad
— se cierra la parte documental de **INC-1/INC-3** (el renombre en la
tabla de campaña del código queda para la capa de código). Dos
correcciones suyas del mismo mediodía quedan aplicadas: **cada killer es
dueño de un tramo de 3 niveles** (7 × 3 = 21; su dominio y su presencia
recorren los tres niveles y el encuentro cierra en el tercero) y **THE
TECHNOCRAT y THE PRESIDENT son dos killers por separado**, no un dúo en
el 018. **Único tramo confirmado: 001–003 THE BANKER**; Sr. Stone
dictará dónde va cada uno de los demás, así que las colocaciones
anteriores (Watcher 006, Mason 015, Technocrat→President 018, Family
020, Who Knows Who 021, aparatos dueños de 009/012) quedan **en
suspenso** hasta su dictado, y las mecánicas construidas se conservan
como andamiaje de sus bloques.
**Dictado de tramos 2026-12-19 (12:17 AST):** Sr. Stone dictó el
reparto completo, y la suspensión anterior queda **superada**: **001–003
THE BANKER · 004–006 THE WATCHER · 007–009 THE PRESIDENT · 010–012 THE
TECHNOCRAT · 013–015 THE 33RD DEGREE MASON · 016–018 THE FAMILY junta ·
019–021 WHO KNOWS WHO**, con el encuentro de cada killer en el tercer
bloque de su tramo. Cambios frente al mapa anterior: el Presidente domina
007–009 (ya no está en el 018), el Tecnócrata domina 010–012 (ya no
comparte el 018), La Familia domina 016–018 y su encuentro conjunto es en
el 018 (sustituye su colocación anterior del 020, que queda superada), y
Who Knows Who domina el tramo final con el encuentro en el 021. Las
mecánicas construidas de cada bloque quedan como mecánicas del tramo de
su dueño según este reparto (§3K, §5).
**Corrección 2026-12-18 (21:39 AST):** **THE FAMILY aparece SOLO JUNTA,
en el penúltimo nivel (Bloque 020 BLOCK ZERO)** — las cinco casas reunidas
como consejo, no repartidas como jefes individuales de los capítulos
003/006/009/012/015 (decisión de Sr. Stone, que sustituye en ese punto a la
reestructuración anterior). Las **mecánicas** de esos cinco capítulos (el
archivo de papel, la señal, el racionamiento de energía, el expediente de
guerra, el libro de raciones) se conservan; lo que queda **pendiente de su
decisión** es la identidad de esos cinco encuentros — la propuesta
registrada: en cada capítulo se enfrenta el aparato / la mano derecha de
cada casa, y las personas de la Familia esperan juntas en el 020. Los
textos del §3K y la tabla de jefes se armonizarán cuando él decida ese
punto; el 018 (poder visible) y el 021 (WHO KNOWS WHO) no cambian.
**Actualización 2026-12-17 (18:51 AST):** se escribe la **premisa central
del mundo — LA GRAN PROHIBICIÓN** (§1B): los líderes mundiales declararon
Bitcoin ilegal y es el símbolo de la resistencia; la élite lo prohíbe en
público y lo acumula todo en secreto; a la población se la mantiene en la
**economía del gambling** sobre la stablecoin del dólar altamente
centralizada del Banco (nombre diegético propuesto: **ONE**, pendiente de
aprobación de Sr. Stone), bajo inteligencia artificial y vigilancia extrema
(decisión de Sr. Stone).
**Corrección 2026-12-17 (18:54 AST):** la **economía del gambling** como
espectáculo (la sala-casino estatal, la gente en las terminales de apuestas,
los tickers de meme coins como escenario) pertenece a la **capa animada** —
la cinemática de apertura «BLOQUE CERO» (§1) y las cinemáticas de la
historia —, **no** a los espacios de juego. En el juego, el gambling aparece
solo como **rastros ligeros** (propaganda, documentos, una pantalla de
fondo); lo que sí vive en los niveles es lo de Bitcoin y la acumulación
(§1B) (decisión de Sr. Stone).
**Género:** Survival horror / Stealth · **Perspectiva:** Tercera persona (cámara al hombro; al esconderse, la cámara se cierra a casi primera persona) — **decisión oficial de Sr. Stone, 2026-12-18**: el prototipo de tercera persona queda como la cámara definitiva del juego.
**Plataforma inicial:** PC · **Motor:** Godot 4.x (GDScript)

---

## Identidad del proyecto

| Característica | Decisión |
|---|---|
| Género | Survival horror / Stealth |
| Perspectiva | Tercera persona (oficial desde 2026-12-18) |
| Antagonista | Híbrido físico-digital (CENTRAL BANK) |
| Dificultad | Progresiva y adaptativa (Threat Director) |
| Ambientación | Distopía financiera |
| Mecánica principal | Hackeo bajo presión |
| Objetivo | Sobrevivir y escapar |
| Campaña | 21 niveles (Bloques 001–021) en 5 actos |
| Jefes | 7 **killers**, cada uno dueño de un **tramo de 3 niveles** (7 × 3 = 21), dictado por Sr. Stone (2026-12-19): **001–003 THE BANKER · 004–006 THE WATCHER · 007–009 THE PRESIDENT · 010–012 THE TECHNOCRAT · 013–015 THE 33RD DEGREE MASON · 016–018 THE FAMILY (junta, un solo killer) · 019–021 WHO KNOWS WHO** (§3K). El Banco Central nunca es un killer ni cae |
| Multijugador | Cooperativo **online** 1–5 jugadores: requisito de diseño — **diseño cerrado** (§7); su implementación en red va tras el núcleo en solitario (Paso 6 del plan de cierre de brechas). La campaña en solitario es **offline** |
| Plataforma inicial | PC |
| Motor | Godot 4.x |

**Fantasy:** Estás infiltrado en el sistema financiero más poderoso del mundo. No puedes
derrotarlo por la fuerza. Tienes que entenderlo, sabotearlo y escapar antes de que te encuentre.

**Dirección artística:** Horror industrial, arquitectura financiera monumental, iluminación
fría, negro y gris, con el naranja Bitcoin como identidad visual.

---

## 1. Visión y concepto

En un futuro donde las instituciones financieras han consolidado el control de la
infraestructura monetaria mundial, una organización clandestina descubre que el Banco
Central ha desarrollado un sistema capaz de monitorear, restringir y manipular todas las
transacciones digitales.

El jugador se infiltra en una de sus instalaciones para intervenir una serie de nodos
informáticos y recuperar información necesaria para liberar una red monetaria
descentralizada. La instalación está protegida por una inteligencia artificial denominada
**CENTRAL BANK**. Su objetivo es impedir la infiltración.

El jugador no dispone de armas convencionales. Debe utilizar el sigilo, la tecnología y
sus conocimientos criptográficos para completar su misión.

### Los tres pilares

1. **Supervivencia** — El jugador es vulnerable. La exploración, los escondites y la
   administración de recursos determinan sus posibilidades de sobrevivir.
2. **Criptografía** — Las computadoras no son simples interruptores. Son desafíos
   interactivos que requieren lógica y rapidez.
3. **Persecución inteligente** — El enemigo aprende, investiga, predice y adapta sus
   estrategias.

### El protagonista

No es un soldado profesional ni un superhéroe: es un infiltrado especializado en sistemas
informáticos.

- No es un combatiente: su primera opción es siempre el sigilo. Aun así, puede
  defenderse con el arsenal de la §3J (LA HALVIN-GUN, PEACEMAKER, GHOST) contra los
  secuaces del Banco Central — nunca como un soldado, y ninguna arma puede eliminar
  permanentemente al Banco Central.
- Puede correr, esconderse y utilizar herramientas.
- Puede hackear estaciones y dispositivos.
- Tiene capacidad limitada para soportar daño.
- Depende del entorno para sobrevivir.
- Su identidad real puede mantenerse desconocida durante los primeros niveles.

---

### La cinemática de apertura — «BLOQUE CERO» (diseño de Juan, 2026-12-17)

El juego abre con una cinemática de nivel cinematográfico que presenta el mundo
antes de entregar el control. Especificación de guion (todavía no producida):

- **Duración objetivo:** 90–150 segundos.
- **Cuándo se ve:** al iniciar una campaña nueva (NEW PROTOCOL). Se puede
  saltar tras la primera visualización completa.
- **Sin spoilers:** presenta la fortaleza, al antagonista y la infiltración.
  Nada del final de la campaña ni de sus secretos.

**Guion por beats:**

- **Beat 0 — El mundo de arriba** *(añadido por la corrección de Sr. Stone,
  2026-12-17, 18:54 AST)*. Antes de la fortaleza, el mundo que la fortaleza
  gobierna — un plano breve de establecimiento: la sala de ciudadanos
  convertida en **casino estatal**, filas de terminales de apuestas
  brillando en verde y dorado, la gente jugando hipnotizada, los tickers de
  meme coins corriendo sobre las pantallas, la stablecoin ONE en todas las
  manos y, enorme en la pared, el cartel **«BITCOIN IS ILLEGAL»** con el ₿
  tachado. Así se presenta la economía del gambling (§1B): como espectáculo
  del mundo oficial, en la capa animada — no como espacio de juego.
  Referencia visual: el keyframe de la sala-casino en
  `assets/concepto-final/media-generation-photorealistic-cinematic-scene-0-2bc6ecc6-bc34-4c7f-9ce5-62ca71f9ed13.webp`
  — referencia de **esta cinemática**, no de ningún nivel. El orden de la
  apertura queda: **el mundo de arriba → la fortaleza → la infiltración**.
- **Beat 1 — Negro y sonido.** Pantalla negra. Primero se oye la instalación:
  un zumbido de servidores, agua lejana, una alarma que nace y muere. El
  sistema existe antes de verse.
- **Beat 2 — La fortaleza.** Exterior nocturno: la fortaleza del Banco Central,
  brutalismo financiero monumental a escala imposible, luz fría sobre el
  hormigón. Un solo punto cálido en todo el encuadre: el **₿ encendido** en lo
  alto — la única luz cálida del mundo físico, como en todo el juego (el
  neón del Beat 0 es luz de pantalla del régimen, §12f).
- **Beat 3 — El sistema despierta.** Interior: cámaras que se encienden en
  cadena, compuertas que se sellan, drones que salen de sus bahías. La
  instalación despierta como un organismo.
- **Beat 4 — El sin rostro.** El atrio: la figura física del Banco Central
  inmóvil bajo la luz cenital, el rostro liso, sin rasgos. Un dron desciende
  ante él como quien reporta. La figura gira la cabeza hacia cámara: no busca
  a nadie todavía — sabe que algo viene.
- **Beat 5 — La infiltración.** Abajo, en el vientre inundado de THE
  UNDERGROUND, una rejilla se abre y el infiltrado emerge del agua: capucha,
  parche ₿; revisa su EMP y su terminal. Al fondo, el primer resplandor naranja
  de un nodo.
- **Beat 6 — La célula (versión cooperativa).** La misma rejilla se abre más:
  hasta cuatro siluetas emergen y se separan en cuatro direcciones sin decir
  una palabra. En solitario, el beat es el infiltrado solo: **la cinemática es
  la misma y el beat refleja el número real de jugadores de la partida.**
  **Actualización 2026-12-19:** con el máximo cooperativo en **5
  jugadores** (§7), las siluetas de este beat son **hasta cinco**, y la
  referencia a «(1–4)» de la nota de producción de abajo se lee «(1–5)».
- **Beat 7 — El costo.** El infiltrado encuentra la terminal abandonada de
  otro que lo intentó antes: un código a medias y silencio. Respiración, agua.
  A lo lejos se cierra una compuerta y la figura del atrio empieza a caminar.
  El tono queda declarado: esto es survival horror, no un atraco.
- **Beat 8 — Título.** El ₿ de la terminal se enciende por completo; corte a
  negro; el título **BITCOIN PROTOCOL** se graba en naranja: SURVIVE · DECRYPT
  · ESCAPE. Corte al Bloque 001, con el control en manos del jugador.

**Producción — tiempo real vs. pregrabado:** la cinemática se produce **en
tiempo real dentro del motor** (Godot), con la misma imagen que el juego. Tres
razones: coherencia visual total con el gameplay; el Beat 6 puede reflejar
cuántos jugadores hay en la partida (1–4) sin grabar versiones separadas; y se
puede saltar sin archivos de video. El pregrabado queda solo como recurso
puntual si una toma concreta lo exigiera. **El material de video generado de
apoyo espera la renovación del cupo de generación (lunes 2026-12-21)**; la
captura dentro del motor no depende de ese cupo.

**Addenda 2026-12-20 — THE BANKER también sale en «BLOQUE CERO».**
Decisión de Sr. Stone (2026-12-20, al aprobar la Opción A de su
manifestación en el Bloque 001): el Banquero **aparece también en esta
cinemática** — es el primer killer del juego y su presentación empieza
aquí. Su presencia queda decidida desde hoy y se incorpora cuando la
cinemática entre en producción; el desglose finalizado de la cinemática
no se reescribe ahora (`ADDENDA-BLOQUE-CERO-BANKER-2026-12-20.md`).

**Nota 2026-12-20 — el tramo de llegada (pieza futura, no es un nivel).**
Antes del Bloque 001 habrá además un **tramo de llegada**: lo que el
jugador hace para **llegar** al primer nivel — «como el bloque cero»,
en palabras de Sr. Stone, pero **no es un nivel** ni un bloque más de la
cadena. Lo diseñará él cuando llegue su momento; hoy solo queda
reservado su sitio (`DECISION-AGUA-Y-LLEGADA-BLOQUE-001-2026-12-20.md`).
**Punto ABIERTO:** si ese tramo absorbe a esta cinemática, la acompaña o
va aparte se decide cuando Sr. Stone lo diseñe; este desglose no se
toca por esta nota.

## 1B. El mundo — LA GRAN PROHIBICIÓN (premisa de Sr. Stone, 2026-12-17)

Todo lo anterior — la instalación, los killers, la escalera de poder de la
§3K — ocurre dentro de un mundo con una ley y una mentira. Esta sección es el
fundamento: si algo del diseño contradice esta premisa, manda la premisa.

### El decreto

Los líderes mundiales declararon **Bitcoin ilegal**. Poseerlo, moverlo o
minarlo es delito. El ₿ es **el símbolo de la resistencia**: llevarlo encima
es llevar la bandera del enemigo del orden.

Los firmantes públicos del decreto, en el lore, son **los siete líderes**:
Richard «Rich» Coleman, Emil Varga, Shen Wei-Long, Rashid al-Kader, Adaeze
Okonkwo, Rafael Duarte y Kael (roster de referencia en
`~/workspace/lideres-juego/assets/`). Ellos son la cara que firma ante las
cámaras. La escalera real del poder — quién se beneficia y quién manda de
verdad — es la de la §3K: THE FAMILY, el poder visible y, arriba de todo,
WHO KNOWS WHO.

### La hipocresía — el motor del mundo

La prohibición es una mentira con dos caras:

- **En público**, Bitcoin es el crimen: el dinero de los terroristas, de los
  traficantes, de los enemigos del sistema.
- **En secreto**, la élite **lo acumula todo**. Entienden perfectamente su
  importancia — precisamente por eso no quieren que nadie más lo tenga.

**Prohibición para la gente, monopolio para ellos.** Cada confiscación «por
su seguridad» alimenta las reservas de la élite: las bóvedas de acumulación
de las casas de THE FAMILY, las reservas del Banco y, sobre todas, la gran
reserva de WHO KNOWS WHO. La ley no existe para acabar con Bitcoin: existe
para que todo el Bitcoin termine en las mismas manos.

Y hay una razón técnica que la élite nunca dice en voz alta: **Bitcoin es
incontrolable por diseño**. Nadie puede apagar la red, nadie puede imprimir
más, y nadie puede confiscar de verdad lo que no puede abrir sin las claves.
No pueden destruirlo ni controlarlo — así que hacen lo único que pueden:
**prohibirlo, confiscarlo y acumularlo**.

### La economía del gambling — el opio oficial

Mientras Bitcoin está prohibido, a la población se la empuja a vivir dentro
de una **economía del azar permanente**:

- La moneda de todos los días es una **stablecoin del dólar altamente
  centralizada**, emitida y vigilada por el Banco Central. Nombre diegético
  propuesto: **ONE** *(propuesta pendiente de aprobación de Sr. Stone)*.
  Cada pago con ONE queda registrado: el Banco lo ve todo.
- Alrededor de ONE, una cultura de casino sin pausa: juegos de azar
  estatales, apuestas y **meme coins** promovidos sin descanso en cada
  pantalla. No es entretenimiento inocente: es **distracción y trampa**. La
  gente busca en el casino la oportunidad que la moneda seria le tiene
  prohibida — y en el casino, la casa siempre gana para la casa.

**Dónde vive esta economía en la obra** *(corrección de Sr. Stone,
2026-12-17, 18:54 AST)*: como **espectáculo** — la sala-casino, la multitud
hipnotizada en las terminales, los tickers como escenografía — pertenece a
la **capa animada**: la cinemática de apertura «BLOQUE CERO» (§1, Beat 0) y
las cinemáticas de la historia. **No es un espacio de juego**: ningún nivel
es un casino ni se juega entre terminales de apuestas. Dentro del juego, el
gambling solo deja **rastros ligeros** — propaganda de la prohibición,
documentos, una pantalla con tickers como detalle de fondo — sobre los
espacios de siempre: la instalación brutalista y el sigilo.

El jugador **nunca usa ONE**: usarla es dejar rastro en el libro del Banco.
El jugador es la resistencia, y la resistencia se mueve fuera del registro.

### Vigilancia extrema

El mundo oficial funciona bajo **inteligencia artificial y vigilancia
extrema**: drones, cámaras, sensores y el registro completo de cada pago
(el Ledger). Todo lo que se hace con ONE queda escrito para siempre. Por
eso la resistencia no paga con ONE, no habla en claro y no se mueve a la
luz: se comunica por el **Cipher Protocol** (§9) y opera con Bitcoin
**físico y escondido** — billeteras frías, papel, frases semilla escritas
en paredes.

### Cómo se representa

1. **Lenguaje visual doble — y dos capas.** La economía oficial habla en
   **neón de casino**: verde y dorado, pantallas con tickers de meme coins,
   anuncios de apuestas. Ese espectáculo es de la **capa animada**
   (cinemáticas, §1): la sala-casino, la gente hipnotizada en las
   terminales, los tickers como escenografía. **En el juego** ese lenguaje
   aparece solo como **rastro ligero**: la propaganda del régimen en las
   paredes, una pantalla con tickers como detalle de fondo, una mención en
   un documento — nunca un piso de casino jugable. Bitcoin, en cambio, sí
   vive en el juego, y habla en **naranja, físico y escondido**: billeteras
   frías, papel, semillas grabadas en la pared. La arquitectura sigue
   siendo el brutalismo frío de la §12 — el neón es la piel mediática del
   sistema, no su estructura.
2. **Propaganda de la prohibición.** Carteles «BITCOIN IS ILLEGAL», el ₿
   tachado en la señalética oficial, documentos y pantallas del régimen: el
   rastro del mundo oficial dentro de la fortaleza. La escena completa —
   la sala de ciudadanos convertida en casino, con la gente hipnotizada en
   las terminales — **es de las cinemáticas, no del juego** (Beat 0 de
   «BLOQUE CERO», §1).
3. **La hipocresía descubrible.** Documentos y terminales con órdenes de
   confiscación «por su seguridad» que enrutan el BTC confiscado a la
   «Reserva Estratégica» de la élite. Las **bóvedas secretas de acumulación**
   de cada casa — la primera, tras el archivo de la deuda del Bloque 003,
   en el tramo de THE BANKER — y la **gran reserva final** de WHO KNOWS
   WHO sobre el Bloque 021. El
   jugador no se lo cuentan: lo encuentra.
4. **La vigilancia es el sistema que ya existe.** Drones (§3E), cámaras y
   el registro total de pagos: la stablecoin no se puede gastar sin dejar
   rastro, y por eso el jugador no la toca. Todo lo que el Banco ve del
   mundo, lo ve porque el mundo paga con ONE.
5. **El ₿ como contrabando y bandera.** El parche naranja del infiltrado no
   es decoración: es la marca de la resistencia dentro de la fortaleza del
   enemigo.

**Latidos de la premisa por nivel (ejemplos, no lista cerrada):**

- **001 LA BÓVEDA DE LOS DEUDORES:** frases semilla escritas en las paredes inundadas;
  un cartel de la prohibición pudriéndose bajo el agua.
- **003 THE PAPER ARCHIVES:** tras el archivo de la deuda, la bóveda de
  acumulación; órdenes de confiscación firmadas «por su
  seguridad».
- **006 THE PACKET HALL:** una pantalla de fondo con los tickers de meme
  coins del régimen, como detalle ambiental entre el enrutamiento de datos
  — rastro ligero; el espectáculo completo de la señal del régimen
  vendiendo el casino es material de las cinemáticas.
- **007 THE WIRETAP:** el centro de escucha es, en la práctica, el registro
  en vivo de cada pago con ONE.
- **009 MONETARY CONTROL:** la cámara desde la que se emite y se vigila
  ONE — un sistema de la instalación (emisión y registro de la stablecoin),
  sin casino: aquí ONE es infraestructura del Banco, no espectáculo.
- **013 THE FREEZE:** las cuentas congeladas de la gente que intentó salir
  del sistema.
- **015 THE LEDGER:** el gran libro: cada pago de cada persona, para
  siempre — el libro de raciones del Bloque 015 es solo su versión en
  papel.
- **017 THE MIRROR VAULT:** el corazón de la vigilancia: el mundo oficial
  entero, reflejado y grabado.
- **021 THE LAST PROTOCOL:** sobre la ruta de escape, la gran reserva: todo
  el Bitcoin que el mundo creyó destruido, acumulado en las manos del dueño.

## 2. El ciclo principal del juego

Estructura que se repite en cada nivel:

1. **Explorar** — Entras en una instalación del Banco Central. Investigas habitaciones,
   buscas computadoras, herramientas y rutas alternativas.
2. **Localizar los nodos** — Encuentras las estaciones informáticas que necesitas
   intervenir para completar el objetivo.
3. **Hackear** — Interactúas con cada computadora y resuelves un minijuego criptográfico
   bajo presión.
4. **Sobrevivir** — Evitas al Banco Central, esquivas drones y administras tus EMP.
5. **Descifrar** — Al completar todos los nodos, obtienes fragmentos de un código que
   debes reconstruir.
6. **Escapar** — Abres la puerta, llegas al punto de extracción y avanzas al próximo nivel.

**Clave:** ninguna de estas actividades es completamente segura. Incluso resolviendo un
rompecabezas, debes sentir que alguien puede encontrarte.

---

## 3. Mecánicas principales

### A. Movimiento y sigilo

| Mecánica | Funcionamiento |
|---|---|
| Caminar | Movimiento normal, ruido bajo. |
| Correr | Mayor velocidad, mucho ruido. |
| Agacharse | Reduce visibilidad y sonido. |
| Brincar | Salto libre desde parado, caminando o corriendo — **no** agachado ni escondido. Ápex ≈1,22 m: supera obstáculos bajos, sin daño por caída a esa escala. Al caer hace un **ruido leve** (canal justo: el mundo reacciona a lo que oye). Botones: **Espacio** (teclado) · **✕** (PlayStation) · **A** (Xbox). Decisión de Sr. Stone, 2026-12-20 — el brinco libre es evolución propia sobre la copia de DbD (donde el superviviente no brinca: hace *vault* de obstáculos, que sigue siendo su sistema aparte). |
| Esconderse | Armarios, escritorios, conductos y habitaciones. |
| Asomarse | Observar sin exponerse completamente. |
| Interactuar | Computadoras, puertas, interruptores y objetos. |
| Aguantar la respiración | Reduce el ruido durante momentos críticos. |

**Nuestros números — velocidades y movimiento (APROBADOS por Sr. Stone,
2026-12-19; tabla completa de 30 valores en
`ESTUDIO-DBD-NUMEROS-Y-SISTEMAS-2026-12-19.md` §7):** esta tabla es la
regla vigente; si el código difiere, el que se corrige es el código.

| Sistema | Valor aprobado |
|---|---|
| Jugador — caminar / correr / agachado | **2,6 / 4,0 / 1,1 m/s** |
| Jugador corriendo herido / crítico | **3,6 / 3,0 m/s** (−10 % / −25 %) |
| Banco Central — patrulla / investigación / persecución | **3,2 / 3,8 / 4,6 m/s** |
| Killer de tramo — estándar / zona-distancia / acecho | **4,6 / 4,4 / 4,2 m/s** (THE BANKER: clase 4,4; su persecución quedó fijada en **4,4 m/s** tras la re-medición del paquete de escape, 2026-12-20) |
| Drones — Scout / Hunter / Guardian | **5,2 / 4,8 / 3,6 m/s** (del tramo de THE WATCHER, §3E) |
| Stamina de sprint | **10 s** de sprint; recarga en **8 s** caminando |
| Salto de ventana del jugador — rápido / medio / lento | **0,5 / 0,9 / 1,5 s** |
| Señal de proximidad — anillos | **32 / 16 / 8 m** (reducida: 24 m) |

**Decisión importante:** el jugador NO tiene armas convencionales. La defensa depende de
su inteligencia, herramientas y capacidad para esconderse.

### B. Las computadoras Bitcoin (mecánica central)

Cada nivel tiene entre 3 y 5 estaciones informáticas, según su dificultad.
**El Bloque 001 tiene CINCO** (decisión de Sr. Stone, 2026-12-20: el bloque
sube de tres a cinco computadoras, con el Sistema de Descripción de abajo).

Flujo: te acercas → inicias la conexión → aparece la interfaz de procesamiento → debes
completar un desafío → si lo terminas, el nodo queda registrado como completado.
Cada conexión empieza con la **animación de conectar la laptop** del personaje
(cada personaje jugable tiene su laptop personalizada; su estilo concreto lo
define Sr. Stone — punto abierto).

**El problema es el tiempo — regla de presión CERRADA (2026-12-20):** cada
computadora trabaja con una ventana de **30 segundos por intento**. Si el
temporizador llega a cero, la computadora **explota** y genera una alerta
sonora. Si el jugador se desconecta antes — porque huye, porque lo
interrumpen —, **el progreso se conserva** y el temporizador se reinicia al
reconectar: los desafíos largos se resuelven en varias sesiones cortas bajo
presión, nunca de una sentada segura. *(Esta es la cifra vigente: cualquier
redacción anterior con otra ventana — 45 s — queda corregida a 30 s.)*

Consecuencias de la explosión:

- El enemigo recibe tu ubicación aproximada.
- Los drones cercanos investigan el ruido (donde los haya: los drones son
  del tramo de THE WATCHER, §3E; en el Bloque 001 no hay drones).
- Se activa una alarma de seguridad.
- Algunas puertas pueden bloquearse.
- Aumenta el nivel de vigilancia.

Debe existir diferencia entre fallar un rompecabezas y dejar explotar la computadora:
no todo error tiene la misma penalización.

#### El Sistema de Descripción del Bloque 001 (adoptado el 2026-12-20)

Las cinco computadoras del Bloque 001 no son cinco veces el mismo trámite:
cada terminal plantea un **tipo de desafío distinto** y entrega **una
pista**; con las cinco pistas se descubre la **contraseña maestra** que
abre la Esclusa (§3H). Filosofía: **inteligencia bajo persecución** — el
sistema solo usa canales justos (ruido, tiempo de permanencia, repetición,
comportamiento, interrupciones); el enemigo nunca aparece por magia.

| # | Terminal | Zona | Tipo de desafío | Pista que entrega |
|---|---|---|---|---|
| 1 | NodeB | B · Server Room | **Hash Alignment** | Pieza directa |
| 2 | NodeD | D · Network Room | **Blockchain Validation** | Pieza directa |
| 3 | NodeF | F · Core Terminal | **Code Reconstruction** | Pieza directa |
| 4 | NodeJ | J · El Archivo de la Deuda | **Network Reconstruction** | La **lógica de orden** + su pieza |
| 5 | NodeI | I · La Cisterna | **Signal Decryption** | La **lógica de transformación** + su pieza cifrada |

**Sistema de pistas HÍBRIDO (decisión de Sr. Stone, 2026-12-20):** las
pistas viven **en el mundo y en el inventario** a la vez — cada terminal
muestra su pista en su pantalla al completarse (la del mundo), y el
**inventario criptográfico** del jugador las organiza en su orden
canónico ya interpretadas (la del inventario). El mundo proporciona; el
inventario organiza. Sin las cinco pistas, la contraseña **no se deriva
a medias**: el rompecabezas final exige la cadena completa.

**Las piezas del Bloque 001** (orden canónico **B → D → F → J → I**):
NodeB entrega `7F` · NodeD entrega `A3` · NodeF entrega `9C` · NodeJ
entrega `E1` y enseña **dónde va cada pieza** · NodeI entrega su pieza
cifrada — en el mundo se lee `B4` y, aplicada su propia regla (la señal
llega invertida: se lee al revés), vale `4B`. La contraseña maestra de
la Esclusa del 001 es **`7F-A3-9C-E1-4B`**, derivable solo con las cinco
pistas. Diseño detallado:
`DISENO-SISTEMA-CINCO-COMPUTADORAS-001-2026-12-20.md`.

### C. Los rompecabezas criptográficos

Bitcoin deja de ser decoración y se convierte en gameplay. Cinco tipos de desafío:

| Desafío | Qué debe hacer el jugador |
|---|---|
| Hash Puzzle | Encontrar la combinación correcta de caracteres. |
| Block Sequence | Ordenar bloques siguiendo reglas determinadas. |
| Transaction Routing | Conectar transacciones correctamente. |
| Nonce Challenge | Encontrar un valor que cumpla una condición. |
| Private Key Fragment | Reconstruir una clave ficticia a partir de pistas. |

Cada estación utiliza un desafío diferente. La dificultad aumenta progresivamente: al
principio rompecabezas sencillos; después, resolverlos mientras se escuchan pasos
acercándose. La dificultad depende de la cantidad de pasos, el tiempo disponible y la
complejidad lógica — no solo de escribir más rápido.

**Importante:** son simulaciones jugables inspiradas en conceptos reales de criptografía
y Bitcoin, no operaciones sobre claves o fondos reales. SHA-256 se usa como referencia de
autenticidad y verificación (es una función hash, no un sistema de descifrado).

**En el Bloque 001**, estos desafíos toman la forma de los cinco tipos del
Sistema de Descripción (§3B) — **Hash Alignment · Network Reconstruction ·
Code Reconstruction · Signal Decryption · Blockchain Validation** — uno por
terminal, sin repetir: alinear, reconstruir la red, reconstruir el código,
sintonizar la señal y validar la cadena son cinco verbos distintos.

### D. El Banco Central: el enemigo principal

No es un monstrufo convencional. Es una inteligencia artificial que controla toda la
instalación **y** tiene una representación física humanoide. No son dos enemigos
independientes: el cuerpo es la representación física del sistema.

| Dimensión | Función |
|---|---|
| Digital | Controla puertas, sensores y alarmas. Las **cámaras** solo ven cuando el killer del tramo es **THE WATCHER** o **THE TECHNOCRAT** (regla de abajo); los **drones no son un sistema del Banco**: son el poder de THE WATCHER (§3E). |
| Física | Persigue al jugador, inspecciona escondites y bloquea rutas. |

**Regla de cámaras y sensores (CORREGIDA por Sr. Stone, 2026-12-20):** las
cámaras **no son funcionales para nadie, con dos únicas excepciones: THE
WATCHER y THE TECHNOCRAT** — solo con ellos las cámaras tienen «como quien
dice omnipresencia»: son los únicos que ven a través de ellas. Con cualquier
otro killer — incluido THE BANKER en el Bloque 001 — las cámaras están **solo
como aspecto visual**: decoración del edificio, sin detección y sin alertas.
El sistema de cámaras se conserva construido y se activa como funcional en
los tramos del Watcher (004–006) y del Technocrat (010–012), con un parámetro
por bloque/killer. Los **sensores de suelo**, en cambio, son **sistemas del
edificio, funcionales** en el Bloque 001 y en adelante: detectan y alimentan
la alerta general. Y la **Tesorería** del Bloque 001 (zona K), sin el dron
Guardián, la cuidan **sus sensores de suelo y la ruta de patrulla del
Banker** — sin enemigos nuevos de relleno: cada enemigo tiene nombre y
función o no entra.

La inteligencia digital no desaparece cuando su representación física se aleja: el
jugador debe sentir que está dentro de un sistema que lo observa constantemente.

**Reglas de comportamiento (innegociables):**

- No puede morir.
- No puede ser desactivado permanentemente.
- Puede ser distraído.
- Puede perder temporalmente el rastro del jugador.
- Aprende de comportamientos repetidos.
- Puede modificar la seguridad de la instalación.
- **No conoce mágicamente la posición del jugador.** Debe usar información que realmente
  pueda obtener del entorno (visión, sonido, sensores, cámaras). Un enemigo que hace
  trampa deja de dar miedo y empieza a frustrar.

**Comportamientos:**

- **Patrullaje:** recorre las instalaciones siguiendo rutas variables.
- **Investigación:** cuando escucha un ruido, se dirige a investigar.
- **Persecución:** cuando te identifica, comienza a perseguirte.
- **Predicción:** aprende cuáles escondites y rutas utilizas con frecuencia.
- **Adaptación:** modifica las medidas de seguridad para dificultarte el siguiente intento.

Ejemplos de memoria de hábitos: si siempre te escondes en armarios, empieza a
inspeccionarlos; si corres constantemente, instala más sensores acústicos; si utilizas
mucho los conductos, comienza a vigilarlos; si hackeas siempre en el mismo orden,
aumenta la vigilancia de las estaciones siguientes.

**Estados de comportamiento:**

| Estado | Descripción |
|---|---|
| 1. Vigilancia (PATROL) | El enemigo patrulla normalmente. |
| 2. Sospecha (INVESTIGATE) | Detecta un ruido o anomalía. Investiga. |
| 3. Alerta (SEARCH) | Sabe que hay un intruso en el área. Busca activamente. |
| 4. Persecución (CHASE) | Te ha identificado visualmente y comienza a cazarte. |
| 5. Contención (CONTAINMENT) | Activa bloqueos, sensores y unidades de seguridad para atraparte. |

**Captura — el modelo de golpes (paquete de escape, 2026-12-20):** el Banco
**no captura por contacto**. Ser visto no es sentencia y tocar al jugador no
lo atrapa: lo que baja al jugador son los **golpes**. Cada golpe que conecta
baja un **estado de salud** (Saludable → Herido → Crítico, §4), con su
penalización de velocidad, y cada golpe **no** capturante le da al jugador el
**impulso del golpeado: +50 % de velocidad durante 1,8 s** — el golpe le da
distancia para escapar, no se la quita toda. La **captura solo ocurre cuando
un golpe conecta sobre un jugador que ya está en Crítico**. Al capturarlo, el
Banco no necesariamente lo mata: lo envía a la **contención** (ventana de
60 s + 60 s; liberación por un compañero en 6 s; escape propio con su puzzle
y su coste), creando la secuencia especial de escape o la penalización de
progreso. Este modelo sustituye a cualquier redacción anterior de captura
instantánea por contacto.

**La plantilla de ataque universal (constantes adoptadas de DbD,
2026-12-20):** el Banco Central y **cada uno de LOS 7** atacan con la misma
base — lo único de cada killer es su poder. Ataque rápido de toque corto, o
**embestida (lunge)**: velocidad **×1,5** durante el impulso, con piso de
4,6 m/s (→ 6,9 m/s), alcance ≈6 m y ventana de 0,5 s siguiendo la ruta de
navegación — una embestida comprometida **se puede esquivar** rompiendo la
distancia. **Recuperaciones:** 2,7 s tras acertar · 1,5 s tras fallar ·
1,5 s si el golpe es obstruido, con el movimiento del atacante muy reducido
durante la recuperación (×0,35, valor propio declarado). Una estantería que
cae sobre el atacante **cancela el ataque en curso** y lo aturde **2,0 s**;
despejar una estantería caída le toma **2,34 s**. El killer no patea
computadoras: el «dañar generador» de DbD no tiene análogo forzado. El
conflicto **C-1** (el *Bloodlust* de DbD contra nuestro Threat Director)
sigue **listado y sin resolver**: lo decide Sr. Stone, no este documento.
Registro: `CONSTANTES-UNIVERSALES-KILLER-DBD-2026-12-20.md`.

### E. Los drones de vigilancia — el poder de THE WATCHER

**Regla (decisión de Sr. Stone, 2026-12-20): los drones responden a los
PODERES DEL KILLER del bloque — nunca son parte del entorno del banco.** Un
sistema repetido en todas partes pierde la gracia: si los drones ya están en
cada bloque como mobiliario, cuando el killer al que le pertenecen los
despliegue, el momento se siente repetido y aburrido. **Los drones son de
THE WATCHER** y se guardan para él: **ningún dron de ningún tipo aparece
antes de su territorio** — el debut es el **Hunter al final del Bloque
004**, donde empieza su tramo (004–006, encuentro en el 006), y su
despliegue completo es el acontecimiento de ese tramo. **El Bloque 001 no
tiene drones**: los poderes de THE BANKER son otros (§3K), y su Tesorería
la cuidan los sensores y su patrulla (§3D). El código y los sistemas de
drones se conservan intactos, reservados para el Watcher — la retirada del
001 es de despliegue, no de existencia
(`DECISION-DRONES-DEL-WATCHER-2026-12-20.md`).

Enemigos secundarios del Watcher, especializados en detectar intrusos. Tres modelos:

1. **Scout Drone (detección):** patrulla pasillos, detecta movimiento y transmite tu
   posición al Banco Central.
2. **Hunter Drone (persecución):** puede perseguirte por espacios pequeños y obligarte a
   abandonar escondites.
3. **Guardian Drone (protección):** protege las computadoras importantes y las zonas de
   extracción.

**El EMP — tu herramienta de defensa:**

- Desactiva temporalmente los drones dentro de su radio.
- Puede interrumpir sensores electrónicos.
- Puede abrir una ventana para escapar.
- **No funciona contra el Banco Central.**
- Tiene cargas limitadas.

Valores iniciales (a ajustar en pruebas de balance): **2 cargas**, **12 segundos** de
desactivación, **radio 8 m**. No se recuperan instantáneamente. Esto obliga a pensar:
¿usas el EMP para evitar que te descubran o lo reservas para la huida?

#### El Flipper

Un dispositivo estilo Flipper Zero que permite **dominar un dron enemigo**: en lugar de
desactivarlo, lo vuelves tuyo. *(Como domina drones, su terreno es donde los
drones existen: en el Bloque 001 no tiene objetivo válido — los drones son
del Watcher, §3E.)*

- El dron dominado pasa a estar **del lado del jugador**: lo acompaña y lo apoya contra
  el sistema (vigilancia, distracción y presión sobre los demás drones).
- **No tiene temporizador:** permanece aliado **hasta que lo destruyan**. Su fin no es
  un reloj: es que los otros drones o el propio Banco Central lo destruyan.
- **Límite duro: funciona solo 1 vez cada dos niveles.** Si lo usas en el nivel 1, no
  vuelve a estar disponible hasta el nivel 3. La carga no se recupera dentro del nivel
  ni en el siguiente.
- Es una herramienta de inventario como el EMP, pero **mucho más escasa**: el EMP se
  administra por nivel; el Flipper se administra por campaña.
- **No funciona contra el Banco Central**, igual que el EMP: dominas máquinas menores,
  nunca al sistema.
- El **Threat Director** registra su uso como un hábito más. Posibilidad de adaptación
  anotada: si el jugador lo usa siempre en cuanto puede, en niveles posteriores el
  sistema puede proteger mejor a sus drones (firmas rotadas, enlaces más duros) para
  que dominarlos cueste más — sin cambiar las reglas de la FSM.

Esto obliga a la pregunta más cara del juego: ¿gastas tu único Flipper de estos dos
niveles en este dron, o lo guardas para el que viene?

### F. Sistema de sonido

El sonido es una mecánica completa, no un efecto ambiental. Cada acción genera un nivel
de ruido distinto:

| Acción | Nivel de ruido |
|---|---|
| Caminar | Bajo |
| Agacharse | Muy bajo |
| Correr | Alto |
| Abrir puertas | Variable |
| Caer objetos | Alto |
| Hackear | Bajo o moderado |
| Explosión informática | Extremo |
| Utilizar EMP | Moderado |

El enemigo puede escuchar y distinguir algunos sonidos. Cada evento de ruido lleva:
posición de origen, intensidad, radio máximo de detección, tipo de sonido y duración.
La detección considera paredes y obstáculos (propagación simplificada por habitaciones),
no solo distancia en línea recta.

El jugador puede usar el sonido estratégicamente: lanzar un objeto para distraer un
dron, activar una alarma en otra habitación, provocar que el Banco Central investigue
una ubicación falsa, aprovechar el ruido de maquinaria para moverse.

### G. Sistema de escondites

No todos los escondites ofrecen la misma protección:

| Escondite | Ventaja | Desventaja |
|---|---|---|
| Armario | Ocultación visual | Puede ser inspeccionado |
| Debajo de mesas | Acceso rápido | Poca protección |
| Conductos | Permiten cambiar de zona | Pueden tener sensores |
| Cuartos técnicos | Buenos para ocultarse | Pueden tener drones (solo en el tramo del Watcher, §3E) |
| Zonas oscuras | Difícil identificación | No garantizan protección |

### H. El código final: la última barrera

Al completar todas las computadoras del nivel no puedes simplemente salir: cada
computadora entrega una pieza de información (primera secuencia, segundo fragmento,
algoritmo de ordenamiento, clave de validación…). Debes **reconstruir el código final**.

El Banco Central sabe que intentas escapar: mientras descifras el código, puede acercarse
a tu ubicación. La última parte del nivel es una carrera entre completar la secuencia y
sobrevivir. Si descifras, se abre la salida. Si no, puedes ser capturado.

**En el Bloque 001, el código final es la contraseña maestra del Sistema de
Descripción (§3B):** cinco fragmentos — tres piezas directas (B, D, F), la
pieza de J que solo tiene sentido en su sitio según la **lógica de orden**, y
la pieza de I que llega **cifrada** y se lee según la **lógica de
transformación** que su propia terminal enseña. La Esclusa exige la cadena
completa en su orden canónico: es el rompecabezas final del bloque, y se
resuelve con lo que el jugador **entendió**, no con lo que recogió sin mirar.

**En cooperativo (regla aprobada el 2026-12-20):** el registro de pistas es
**del equipo entero** — compartido — y **cualquier jugador puede introducir
la contraseña maestra en la Esclusa mientras los demás lo cubren**. En
solitario, el mismo sistema sin cambios (§7).

### I. Protocol Loop — el sistema de persecución (diseño de Juan, 2026-12-17)

Cuando el Banco Central te descubre, huir en línea recta no es la única opción: el
jugador puede **usar la arquitectura del nivel para mantener al perseguidor ocupado**,
ganar tiempo y buscar su oportunidad de escapar. Es la mecánica conocida como
*looping* en Dead by Daylight, llevada a un nivel propio: aquí no solo importa
correr, importa **conocer el mapa**.

**Elementos de persecución del escenario:**
- **Ventanas:** saltar por una ventana; el enemigo debe rodearla o trepar por ella.
- **Mesas y maquinaria:** correr alrededor de obstáculos para mantener la distancia.
- **Puertas:** atravesarlas y cerrarlas para retrasar al perseguidor unos segundos.
- **Habitaciones conectadas:** entrar por un lado y salir por otro.
- **Escaleras:** usar las alturas para cambiar la ruta de persecución.
- **Conductos:** espacios pequeños por donde el Banco Central no cabe.
- **Obstáculos móviles:** moverlos para bloquear rutas temporalmente.

**Los tres estilos de persecución (conviven en el mismo juego):**
1. **LOOPING** — ventanas, obstáculos, puertas y habitaciones para mantener distancia.
2. **STEALTH ESCAPE** — romper la línea de visión, esconderse y lograr que el
   enemigo pierda el rastro.
3. **ENVIRONMENTAL ESCAPE** — usar el entorno: apagar luces, activar maquinaria,
   cerrar compuertas, provocar distracciones.

**Conexión con el Threat Director — el Banco Central APRENDE tus loops:**
- Si usas siempre la misma ventana → busca rutas alternativas para interceptarte.
- Si das vueltas alrededor de una mesa → intenta cortarte el camino.
- Si usas una puerta repetidamente → puede bloquearla electrónicamente.
- Si te escondes después de cada persecución → inspecciona los escondites cercanos.
- Si escapas por las escaleras → vigila otra salida (con un dron, en los bloques donde los drones existen: el tramo del Watcher, §3E).

**Regla fundamental (innegociable, como el resto de la IA):** el enemigo NUNCA
contrarresta todas las estrategias de inmediato y nunca gana automáticamente.
Siempre existe una oportunidad real de escapar. El jugador debe sentir que perdió
por un error propio, jamás porque el juego hizo trampa.

**Contra los loops infinitos (regla indispensable de Juan):** correr diez minutos
alrededor de una mesa sin riesgo mata la emoción. Tres mecanismos lo impiden:
1. **Resistencia:** correr constantemente consume energía; hay que administrar el esfuerzo.
2. **Adaptación:** el Threat Director aprende patrones repetitivos y busca interceptar.
3. **Entorno dinámico:** puertas, rutas y obstáculos pueden cambiar durante la persecución.

**Regla de diseño de niveles:** cada habitación favorece posibilidades de persecución
distintas — unas favorecen los loops, otras el sigilo, otras la improvisación. El
jugador no aprende un truco: aprende a **dominar la arquitectura de cada instalación**.

---

### J. El arsenal y el combate (diseño de Juan, 2026-12-17)

El protagonista puede defenderse y neutralizar a determinados **secuaces** del Banco
Central, sin convertirse en un soldado ni abandonar la esencia de supervivencia,
infiltración y sigilo. El combate es **una alternativa, nunca una obligación**.

#### LA HALVIN-GUN — la única arma fabricable

**Nombre (2026-12-19):** el arma **se llama LA HALVIN-GUN** (nombre
dictado por Sr. Stone, con esa grafía; antes se llamaba FRANKENSTEIN, y
ese nombre queda retirado en todo el documento). Se construye con **5
componentes** — el diseño **vigente** — **más el combustible, que es
basura** (el SCRAP FUEL de esta misma sección). Construirla **no debe
ser fácil**: es un logro, no un trámite — componentes escondidos con
coste real y procesamiento del combustible con tiempo y riesgo.

**Fusión 5→4 — PROPUESTA PENDIENTE de aprobación de Sr. Stone:** bajarla
a 4 componentes fusionando **cables/conectores + piezas industriales**
en un solo componente, el «kit industrial de conexión» (quedarían:
bobina de cobre · placa electrónica · estructura de madera · kit
industrial de conexión), en alusión al **Halving de Bitcoin** — cada 4
años el halving vuelve a Bitcoin más fuerte porque lo hace más escaso.
Mientras Sr. Stone no la apruebe, **mandan los 5 componentes** de la
tabla de abajo (`DISENO-HALVIN-GUN-FUSION-4-2026-12-19.md`, que registra
la propuesta y la alternativa vigente íntegra).

El arma casera más poderosa del juego, y la más reconocible: una máquina absurda
construida con basura que necesita tiempo para despertar. **Es única: no hay copias
repartidas por el mapa.**

- No se encuentra terminada: el jugador encuentra sus **componentes** escondidos
  en el **Bloque 001** (colocación aprobada abajo) y la construye en un **taller
  o estación de mantenimiento** cuando los tiene todos, con su SCRAP FUEL.
- Apariencia improvisada, extraña y casi ridícula, con identidad visual original,
  construida con componentes recuperados de las instalaciones.
- Capacidad de incapacitación superior contra determinados secuaces.
- Produce **bastante ruido** y puede alertar al Banco Central.
- Puede **mejorarse progresivamente** con piezas industriales.

Componentes:

| Componente | Función |
|---|---|
| Bobina de cobre | Parte del mecanismo eléctrico |
| Placa electrónica | Control del dispositivo |
| Estructura de madera | Cuerpo y empuñadura |
| Cables y conectores | Componentes de ensamblaje |
| Piezas industriales | Mejoras y modificaciones |

**Dónde se encuentran — los escondites del Bloque 001 (APROBADOS por
Sr. Stone, 2026-12-20).** La cacería de las 5 piezas vive en el Bloque
001: esta colocación **sustituye** el diseño de campaña anterior, que las
repartía por los bloques 010–012 con el taller de ensamblaje en el 013
(las secciones del 013 y de las mejoras del 017 quedan marcadas como
superadas en ese punto, §5; los bloques 010–013 heredarán otro contenido
cuando les toque). La lógica es la del estudio de escondites adoptado:
**una sola señal** — un destello cálido breve, el naranja Bitcoin, visible
solo de cerca (< ~8 m), nunca un faro lejano ni un marcador en pantalla —,
**colocación fija, nunca aleatoria**, y **cada pieza cuesta una decisión
distinta**: la dificultad sube por coste, no oscureciendo la señal. El
registro (el inventario híbrido, §3B) anota cada pieza por zona: sin ver /
vista en… / recogida. **Ninguna pieza se pierde para siempre:** antes de
que la Esclusa se selle, el registro muestra las que queden sin recoger y
el jugador decide si vuelve por ellas o sale sin el arma.

| # | Pieza | Zona | Escondite | Qué cuesta |
|---|---|---|---|---|
| 1 | Estructura | C · West Hall | Sobre el banco del taller, iluminado, en la ruta natural de entrada | Nada: es la lección — enseña el destello y el registro |
| 2 | Bobina | D · Network Room | En un armario eléctrico al fondo; se ve desde la puerta entre los racks | Un rodeo corto + abrir armarios iguales (tiempo y atención) |
| 3 | Placa | I · La Cisterna | En la caja de control sellada del cuarto de bombas, tras cruzar el vaso inundado | **Ruido**: vadear chapotea; la habilidad del sitio es moverse al ritmo de las bombas |
| 4 | Cables y conectores | L · Anillo de Mantenimiento | En una fila de casilleros técnicos de la espina de conductos; uno entreabierto, con una orden de trabajo colgando — la anomalía es la pista | **Paciencia y riesgo**: sin cámaras, pero con sensores de suelo y la patrulla |
| 5 | Piezas industriales | J · El Archivo de la Deuda | En la sala del Ledger, al borde del despacho sellado del Banker; se ve desde temprano, mucho antes de que sea seguro tomarla | **El corazón de la patrulla del Banker**: el regreso final, el examen del bloque — son maquinaria **embargada** que el banco guarda como garantía de deudas |

Si la fusión 5→4 se aprueba algún día, el «kit industrial de conexión»
ocuparía el escondite 5 y el 4 quedaría para otro hallazgo. Propuesta
íntegra: `PROPUESTA-ESCONDITES-5-PIEZAS-BLOQUE-001-2026-12-20.md`.

#### BITCOIN CHARGE SYSTEM — carga y disparo de LA HALVIN-GUN

LA HALVIN-GUN no dispara al instante: tiene un ritual propio.

1. **Fase de carga** — Al mantener presionado el disparo: las bobinas se activan, se
   escuchan sonidos eléctricos, el símbolo **₿** aparece en el centro de la mira, un
   indicador circular se carga alrededor del símbolo y la iluminación naranja aumenta
   progresivamente.
2. **Fase de apuntado (BLOCKCHAIN TARGETING)** — Mientras carga, el jugador selecciona
   varios secuaces: el primer objetivo aparece como un **nodo**; el segundo se conecta
   con el primero; el tercero se añade como el siguiente bloque. Los enlaces forman una
   **cadena digital** que recuerda una blockchain, no una mira militar tradicional.
3. **Fase de disparo (BLOCKCHAIN DISCHARGE)** — Al 100 %: el ₿ alcanza su máxima
   iluminación, suena la señal de carga completa, y una descarga recorre los objetivos
   conectados, que quedan incapacitados. El disparo **no es una bala ni un láser**: es
   una transacción de blockchain convertida en ataque visual — una onda de datos viaja
   por la cadena.

**La mecánica de riesgo:** mientras cargas eres más vulnerable; el Banco Central puede
detectarte; si recibes un ataque, puedes perder la carga; cuantos más objetivos
conectes, mayor puede ser el consumo de SCRAP FUEL. Decisión constante: ¿disparar
rápido a uno o arriesgar más tiempo para conectar varios? El jugador **puede
interrumpir la carga voluntariamente**, pero pierde parte de la energía acumulada: no
queda obligado a completar la carga si la situación cambia.

**Lenguaje visual** — la frase del arma es **CHARGE → HASH → CONNECT → VALIDATE →
DISCHARGE**: hexadecimal y fragmentos de código flotando, nodos geométricos conectados
entre objetivos, bloques de información que se ensamblan, líneas que transmiten la
descarga. Colores: blanco, gris frío y naranja Bitcoin **moderado**. Los nodos se
proyectan sobre los cuerpos de los enemigos como **interfaz de apuntado** — los
enemigos no parecen hologramas; los efectos de la descarga ocurren físicamente en el
entorno. No debe parecer un arma eléctrica convencional: debe parecer que el arma
**ejecuta un protocolo digital en el mundo físico**.

Parámetros iniciales (para probar, no definitivos):

| Característica | Propuesta |
|---|---|
| Carga completa | 3 segundos |
| Objetivos máximos | 3 inicialmente |
| Indicador | Logo ₿ con anillo de progreso |
| Color | Naranja Bitcoin |
| Disparo | Descarga encadenada |
| Combustible | SCRAP FUEL |
| Penalización | Vulnerabilidad durante la carga |

#### SCRAP FUEL — combustible de basura

LA HALVIN-GUN no usa munición convencional: consume un combustible ficticio producido
desde basura y materiales de desecho recuperados. El jugador puede recolectar basura y
componentes, encontrar **estaciones de procesamiento**, convertir materiales en SCRAP
FUEL, almacenarlo y decidir cuándo gastar sus reservas. La escasez hace que cada
descarga tenga valor.

#### PEACEMAKER — escopeta de doble cañón (equipo inicial, no se fabrica)

Escopeta clásica estilo viejo oeste. Dos disparos antes de recargar. Gran impacto a
corta distancia. **Ruido extremadamente alto**: puede generar una respuesta de
seguridad importante. Pensada para situaciones desesperadas.

**DECISIÓN DE SR. STONE (2026-12-19 13:46 AST): el jugador EMPIEZA con la
PEACEMAKER y dos cartuchos**, desde el Bloque 001, para poder **eliminar a los
drones voladores** desde el primer bloque. El intercambio es el de siempre: cada
disparo derriba un dron, pero el estruendo delata la zona y alimenta al Director.
Los cartuchos adicionales se encuentran durante la campaña; los dos iniciales son
un recurso que se piensa antes de gastarse. *(Armonización 2026-12-20: con la
decisión de los drones del mismo día, en el Bloque 001 **no hay drones**
— son del Watcher, §3E —; el equipo inicial se mantiene tal cual, y su
valor antidron vive desde el territorio del Watcher en adelante. En el 001
la PEACEMAKER es lo que siempre fue: dos decisiones desesperadas con
estruendo.)*

#### GHOST — pistola con silenciador (se encuentra, no se fabrica)

Menor potencia, mayor precisión, **menor ruido**: permite neutralizar secuaces con
menor probabilidad de alertar al enemigo principal. No es completamente silenciosa: el
Banco Central puede escucharla si está suficientemente cerca.

#### El ruido como consecuencia del combate

| Arma | Ruido relativo | Consecuencia |
|---|---|---|
| LA HALVIN-GUN | Alto | Puede atraer al Banco Central |
| PEACEMAKER | Extremadamente alto | Puede generar una respuesta de seguridad importante |
| GHOST | Bajo | El enemigo debe estar más cerca para escucharla |

El sistema de ruido (§3F) considera distancia, paredes y puertas, distribución de
habitaciones, intensidad y sensores/vigilancia; el **Threat Director** puede usar las
señales detectadas para modificar la vigilancia y la respuesta de seguridad.

#### Reglas fundamentales del arsenal

1. LA HALVIN-GUN es la única arma fabricable, y es la más poderosa.
2. La PEACEMAKER es el equipo inicial del jugador (con dos cartuchos; decisión de
   Sr. Stone, 2026-12-19); la GHOST es un arma convencional que se encuentra
   durante la campaña.
3. Las armas tienen recursos limitados.
4. Cada arma tiene una identidad sonora distinta.
5. El combate es una alternativa, no una obligación.
6. Los secuaces pueden ser incapacitados.
7. **El Banco Central no puede ser eliminado permanentemente con ninguna de estas
   armas.**

El arsenal se suma a — no reemplaza — PROTOCOL LOOP (§3I), THREAT DIRECTOR,
ENVIRONMENTAL CONTROL, CIPHER PROTOCOL (§9), el hackeo de computadoras, el EMP, la
infiltración y el sigilo, y la exploración y recolección. El jugador elige entre
esconderse, engañar, hackear, escapar o defenderse.

### K. Los killers — los 7, sus tramos y el dueño del mundo (roster oficial de Sr. Stone, 2026-12-19)

> **Reescrita el 2026-12-19 por orden de Sr. Stone con el roster oficial
> de los 7 — cierra la parte documental de INC-1/INC-3; el renombre en la
> tabla de campaña del código queda para la capa de código.**

El Banco Central es la máquina, pero la máquina tiene amos. Por encima del
Banco hay una **escalera de personas** — el poder real — y cada peldaño que
el jugador desarma es un **killer**. Arriba de todo está **WHO KNOWS WHO, el
dueño del mundo**. Debajo de él, el **poder oculto**: **THE FAMILY**, cinco
casas que actúan como un solo killer. Y el **poder visible** en dos personas
que **no forman dúo**: **THE TECHNOCRAT**, que opera la máquina, y **THE
PRESIDENT**, que la representa y la firma — dos killers por separado, cada
uno con su encuentro propio (corrección de Sr. Stone, 2026-12-19 12:12 AST:
«El Tecnócrata y el Presidente no van juntos — son dos killers por
separado»).

**El roster oficial (orden de poder, dictado por Sr. Stone el 2026-12-19,
00:29 AST; registro en `LOS-7-REGISTRO-2026-12-19.md`):**

1. **WHO KNOWS WHO** — el dueño del mundo, por encima del Banco.
2. **THE FAMILY** — el poder oculto: cinco casas, un solo killer.
3. **THE 33RD DEGREE MASON** — el ritual hecho sistema.
4. **THE PRESIDENT** — el poder visible que firma.
5. **THE TECHNOCRAT** — el poder no electo que opera.
6. **THE BANKER** — la deuda hecha persona.
7. **THE WATCHER** — la vigilancia hecha persona.

El orden de la lista es **de poder, no de aparición**.

**La regla de los tramos (Sr. Stone, 2026-12-19 12:11–12:13 AST):** son
**7 killers y cada uno tiene 3 niveles de dominio** — 7 × 3 = 21. Cada
killer es **dueño de su tramo completo**: su dominio y su presencia temática
recorren los tres niveles del tramo — no aparece solo en el bloque jefe — y
el **encuentro que lo cierra está en el tercer nivel** del tramo. **El
reparto lo dictó Sr. Stone el 2026-12-19 (12:17 AST)** — «Yo te digo dónde
va cada uno» — y es este:

| Tramo | Dueño | Cierre |
|---|---|---|
| 001–003 | **THE BANKER** | Bloque 003 |
| 004–006 | **THE WATCHER** | Bloque 006 |
| 007–009 | **THE PRESIDENT** | Bloque 009 |
| 010–012 | **THE TECHNOCRAT** | Bloque 012 |
| 013–015 | **THE 33RD DEGREE MASON** | Bloque 015 |
| 016–018 | **THE FAMILY** (junta, un solo killer) | Bloque 018 |
| 019–021 | **WHO KNOWS WHO** | Bloque 021 |

Este dictado **supera** las colocaciones del mapa anterior: el Presidente
domina 007–009 (ya no está en el 018), el Tecnócrata domina 010–012 (ya no
comparte el 018), La Familia domina 016–018 y su encuentro conjunto es en
el 018 (su colocación anterior del 020 queda superada), y Who Knows Who
domina el tramo final con el encuentro en el 021. Las **mecánicas ya
construidas** de cada bloque (el archivo de papel en el 003, la
interceptación de señal en el 006, el racionamiento de energía en el 009,
el expediente de autorización en el 012, el libro de raciones en el 015, la
reescritura de sistemas y la firma de medidas en el 018) **se conservan
todas**: quedan como **mecánicas del tramo de su dueño** según este
reparto — el campo de batalla sobre el que cada killer cierra su tramo —
y nada construido se pierde ni se mueve por un cambio de nombre.

**Regla de diseño (innegociable) — el killer cae; el Banco, nunca:**

- Los killers **sí pueden ser derrotados e incapacitados de forma permanente**
  dentro de su tramo. Incapacitado queda incapacitado: no reaparece en
  niveles posteriores. Si el jugador muere y reinicia el nivel, el killer
  sigue activo — la derrota solo cuenta cuando el bloque de cierre se
  completa.
- **Ningún killer es el Banco Central ni lo reemplaza.** El Banco sigue
  presente en los niveles de killer con su FSM normal (§3D) — patrulla,
  investiga, persigue — y sus reglas no cambian: no puede morir, no puede
  ser desactivado permanentemente. Lo que se pierde con cada killer caído no
  es una pieza del Banco: es **un pilar de WHO KNOWS WHO**, y la instalación
  lo nota porque ese pilar sostenía uno de sus sistemas. **Esto no cambia
  con WHO KNOWS WHO**: él tampoco es el Banco — es la **persona por encima
  de la institución**. Ninguna arma elimina al Banco y el Banco nunca cae,
  ni siquiera en el bloque final: lo que cierra la campaña no es la caída
  del Banco, es el enfrentamiento con su dueño.
- **Ningún killer conoce mágicamente la posición del jugador** — la misma
  regla innegociable del §3D. Cada killer detecta **por sus medios**: trazas
  físicas, sensores de su dominio, registros con retardo, persecución visual
  y sonora. Si un killer parece saber dónde estás, es porque su dominio se
  lo contó, y el jugador puede aprender a no contárselo. **La única
  excepción es la dictada por Sr. Stone para WHO KNOWS WHO** (ver su
  entrada): sabe dónde estás **solo si estás quieto** — una excepción
  declarada y específica del jefe final, con contra-juego claro, que manda
  sobre cualquier redacción general anterior en este punto.
- El **EMP no incapacita a un killer**: no es un dron (§3E). Las armas del
  arsenal (§3J) sí pueden incapacitar a las personas — pero **siempre existe
  además una ruta sistémica o ambiental** para derrotarlos: el combate
  directo es una alternativa, nunca una obligación, también con los jefes.
- **Cada killer tendrá sus habilidades Y sus cinemáticas** (requisito de
  Sr. Stone, 2026-12-19). Las **habilidades las dicta él** («Yo decido las
  habilidades», 2026-12-19 01:37 AST): en cada entrada se dice el estado de
  la suya — **definitiva** (dictada por él o aprobada por él) o **descrita,
  pendiente de su aprobación** — y ninguna habilidad descrita se presenta
  como definitiva. Las cinemáticas de jefe **no existen aún en el código**
  (INC-2): se producirán en la capa de personajes/cinemáticas, tras la
  Fase 2.

#### Las figuras — en orden de poder

- **WHO KNOWS WHO — el dueño del mundo.** No un ejecutor del Banco, sino el
  **dueño** al que el Banco responde. El Banco Central administra el sistema
  financiero; **el mundo es de él**. **Su nombre es su amenaza:** sabe quién
  es quién, quién hizo qué, quién está dónde — el conocimiento total **sobre
  las personas**, no solo sobre el dinero. Donde el Banco ve transacciones,
  él ve personas: nombres, historias, culpas, deudas que no son de dinero.
  **Aspecto:** el de la figura del keyframe del encuentro (referencia:
  `assets/concepto-final/`, el frame del atrio) — abrigo largo, **sin rostro
  visible**, inmóvil bajo el haz de luz. No corre, no grita, no se apura: no
  le hace falta. **Habilidad — DICTADA POR SR. STONE, DEFINITIVA
  (2026-12-19 10:53 AST):** sabe dónde estás en todo momento **si estás
  quieto** — con él no es esconderse: es ganar tiempo con tus herramientas
  y seguir moviéndote, porque estar quieto te delata —; y tiene **todos los
  ayudantes secundarios de los jefes anteriores** — desde los drones hasta
  los zombies fichas de ajedrez y los robots, lo tiene todo — pero **solo
  puede desplegar uno a la vez**, y puede deshacer el que ya desplegó para
  desplegar otro. **Su pelea diseñada:** pelea con **lo que sabe de tu
  campaña** — los tramos que cayeron y cómo cayeron, tus patrones, tu
  identidad dentro del sistema — y el jugador puede **degradar ese saber en
  directo**: cegar fuentes, escribir entradas falsas, cortar canales; cada
  fuente muerta es algo que él deja de saber a tiempo. Su arena diseñada es
  la ruta de escape final, durante la reconstrucción del código final en su
  forma definitiva (§3H) bajo contención total, y derrotarlo abre la FINAL
  SEQUENCE (§11). **Tramo: 019–021** — su dominio recorre los tres niveles
  finales y su encuentro cierra el tramo y la campaña en el **Bloque 021**.
  **Pendiente de diseño (anotado 2026-12-17):** la **distinción visual**
  entre la forma física del Banco Central y WHO KNOWS WHO — hoy ambos son
  una figura de abrigo largo sin rostro bajo la luz, y el jugador debe
  distinguirlos **al instante** (INC-7): se definirá en la Biblia de Arte
  antes de construir su bloque. *Nota opcional:* el material de **THE
  EXECUTOR** («la Mano del Banco», retirado como jefe final en la
  corrección del 2026-12-17) puede aprovecharse como título menor dentro de
  la corte de WHO KNOWS WHO o como **fase previa** de su encuentro, si al
  construirlo suma más de lo que confunde. El jefe es WHO KNOWS WHO y nadie
  más.

- **THE FAMILY — el poder oculto, un solo killer.** Cinco casas, cinco
  pilares: **la banca, la señal, la energía, las armas y la cosecha**.
  Dinastías ficticias que se heredan — referencia a la teoría de las
  familias poderosas que controlan el mundo (ficción: nombres inventados,
  nunca familias reales). Sus cinco personas son las **figuras
  enmascaradas de las cinco casas** — banca, señal, energía, armas y
  cosecha —: **no son jefes individuales de capítulo ni llevan nombres
  individuales fijados**; son los cinco miembros del consejo, un solo
  killer, y su imagen oficial de conjunto (las cinco figuras enmascaradas
  de la casa) es su retrato. Los nombres individuales que el escalafón
  prototipo anterior les daba quedan **retirados por orden de Sr. Stone**:
  dentro del consejo no hay figuras con nombre propio — hay cinco casas
  y una sola voluntad. **Habilidad — DICTADA POR SR. STONE,
  DEFINITIVA (2026-12-19 10:48 AST):** THE FAMILY es como **un solo
  killer — siempre se mueven juntos**; tienen **cadenas que pueden lanzar y
  acercarte a ellos, tipo Scorpion**; pueden **crear niebla que dificulta la
  vista y se disipa muy lentamente**, así que pueden acumularla en varios
  puntos estratégicos para jugar sucio: **el jugador no ve, pero ellos sí
  ven a través de la niebla**; y **cuando falta solo una computadora, se
  separan y te intentan cazar por separado**, haciéndolo muy difícil.
  *Contraste de regla:* ver a través de su propia niebla es una ventaja
  sensorial declarada **dentro de la niebla que ellos crearon**, no
  conocimiento mágico de la posición en todo el mapa — pasa la regla así,
  limitada a la niebla. **Qué cambia con su caída:** caen las cinco casas a
  la vez — banca, señal, energía, armas y cosecha dejan de responderle al
  dueño en un solo golpe. **Tramo: 016–018** — su dominio recorre los tres
  niveles y su **encuentro conjunto es en el Bloque 018**: este dictado
  (2026-12-19 12:17 AST) **sustituye** su colocación anterior del Bloque
  020, que queda superada. Lo que no cambia es su naturaleza: aparecen y
  pelean **juntos**, como un solo killer. El diseño fino de su encuentro
  conjunto en la cámara del 018 se escribe en su capa de producción.

- **THE 33RD DEGREE MASON — el ritual hecho sistema.** **Imagen oficial**
  (suministrada por Sr. Stone, 2026-12-19): figura de traje de rayas con
  **cabeza metálica dorada pulida** grabada con la escuadra y el compás y el
  ojo que todo lo ve, **manos articuladas de metal dorado** unidas en gesto
  de cálculo, alfiler y gemelos masónicos. No es un anciano de ceremonia: es
  una máquina dorada con traje. **Habilidad — descrita, PENDIENTE de
  aprobación de Sr. Stone:** dash con aura fantasmal + tableros de mate en
  1 de 7 segundos ante golpes inevitables + enjambre lento de fichas
  esclavas (piezas-zombie). *Ojo de regla:* los «golpes inevitables» chocan
  con la regla de que el jugador debe perder por su error, nunca porque el
  sistema gane automáticamente — a afinar con Sr. Stone antes de darla por
  definitiva. **Andamiaje construido (Bloque 015 — THE LEDGER):** el libro
  maestro de **raciones y remedios del mundo** — cada persona tiene una
  entrada, y la entrada decide su mesa y su farmacia —, custodiado por el
  aprendizaje del Threat Director hecho encuentro: contramedidas contra los
  patrones reales de la campaña del jugador, con la regla de oro del §3I
  intacta (**nunca lo contrarresta todo ni gana automáticamente**; su
  registro envejece y debe volver a las terminales del libro a consultarlo,
  vulnerable mientras lee). Detecta por el libro: cada nodo, puerta y
  escondite escribe una entrada que se lee **con retardo** — sabe dónde
  estuviste; jamás dónde estás. **Qué cambia (diseño del encuentro
  construido):** al arder el libro maestro, el Threat Director pierde su
  **memoria de hábitos entre niveles** — desde el Bloque 016 empieza cada
  nivel sabiendo mucho menos del jugador — y las reservas de raciones y
  medicinas quedan fuera de registro. **Tramo: 013–015** — su encuentro
  cierra el tramo en el **Bloque 015**, sobre el libro construido.

- **THE PRESIDENT — el que firma.** El hombre de WHO KNOWS WHO en el poder
  visible: un **magnate hecho presidente** — personaje ficticio, de aspecto
  levemente evocador de Trump (el peinado barrido, el bronceado, el traje
  impecable, la corbata larga) sin ser él —: oro, superlativos y la firma
  como espectáculo. **Retrato oficial** suministrado por Sr. Stone
  (2026-12-18). Es **un killer por separado**: no comparte encuentro ni
  tramo con THE TECHNOCRAT (corrección 2026-12-19 12:12 AST). **Habilidad —
  descrita, PENDIENTE de aprobación de Sr. Stone:** computadoras ilusión
  que parecen reales y **se desvanecen al terminarlas**, para hacer perder
  el tiempo al jugador. **Tramo: 007–009** — su encuentro cierra el tramo
  en el **Bloque 009**. **Mecánicas construidas de su tramo:** las del
  Bloque 009 — el aparato de la casa de la energía (racionamiento y
  congelación de sectores; ver «Los aparatos de las casas», abajo): la
  cámara de compensación es el campo sobre el que manda su tramo. **Su
  mecánica de firma** — él no opera sistemas, los **autoriza**: a
  intervalos se sienta a firmar decisiones y **cada firma promulga una
  medida** (sellado progresivo de sectores, refuerzos, protocolos de
  contención); una firma interrumpida — ruido, un señuelo, llegar al nodo
  de promulgación antes de que la pluma termine — anula la medida antes de
  que entre en vigor — fue diseñada para el Bloque 018 y **queda en ese
  bloque**, que por el dictado de tramos pertenece hoy al tramo de THE
  FAMILY; el diseño fino de su encuentro en el 009 se escribe en su capa
  de producción. Detecta por su aparato: la escolta y los
  reportes que le llegan a la mesa, todo con el retardo de lo ceremonial
  (las cámaras no le sirven: no es uno de los dos killers con cámaras
  funcionales, §3D).
  **Qué cambia con su caída:** WHO KNOWS WHO pierde a su **firmante** — en
  lo que queda de campaña **nadie puede firmar autorizaciones nuevas**; la
  instalación corre solo con lo ya firmado.

- **THE TECHNOCRAT — el que redacta y ejecuta.** El poder **no electo**:
  nadie votó por él, y él es quien de verdad opera la máquina del mundo.
  Gris, preciso, sin carisma a propósito — el anti-Presidente. Responde ante
  WHO KNOWS WHO; no pertenece a THE FAMILY. **Retrato oficial** suministrado
  por Sr. Stone (2026-12-18). Es **un killer por separado**: no comparte
  encuentro ni tramo con THE PRESIDENT (corrección 2026-12-19 12:12 AST).
  **Habilidad — descrita, PENDIENTE de aprobación de Sr. Stone:** candados
  cibernéticos en las computadoras + él mismo no hace daño propio: pelea
  con **3 robots** — uno de golpe fuerte, uno silencioso y otro de glitch
  visual progresivo. **Tramo: 010–012** — su encuentro cierra el tramo en
  el **Bloque 012**. **Mecánicas construidas de su tramo:** las del Bloque
  012 — el aparato de la casa de las armas (el expediente de autorización;
  ver «Los aparatos de las casas», abajo). **Su mecánica propia** es la
  pelea **con los sistemas mismos** — **reescribe la cámara en directo**:
  recalcula los parámetros del rompecabezas mientras se juega, re-sella
  puertas con el retardo de un trámite, reprograma ciclos y mueve las
  prioridades de los nodos — fue diseñada para el Bloque 018 y **queda en
  ese bloque**, hoy dentro del tramo de THE FAMILY; el diseño fino de su
  encuentro en el 012 se escribe en su capa de producción. Detecta por los
  sistemas de la cámara: cada acción del jugador es un trámite que pasa por
  su mesa, con retardo. El jugador lo **degrada cortando sus canales**: cada
  terminal de gestión cegada es una orden suya que llega tarde. Cuando sus
  canales ya no le ejecutan nada, baja en persona — y ahí es incapacitable.
  **Qué cambia con su caída:** WHO KNOWS WHO pierde a su **operador** — los
  sistemas de la instalación **ya no se reescriben en directo** en lo que
  queda de campaña; todo corre con lo que quedó programado. *Nota:* el
  Bloque 018 ya no es «el capítulo doble» de nadie: por el dictado de
  tramos es el cierre del tramo de THE FAMILY, y el Tecnócrata y el
  Presidente tienen cada uno su tramo y su encuentro propios.

- **THE BANKER — la deuda hecha persona.** El **primer tramo del reparto
  dictado**: dueño de los **Bloques 001–003**, y su dominio — la banca y el archivo de
  la deuda — **tiñe los tres niveles enteros**: el mundo de papel, deuda y
  cobro se respira desde el 001, no solo en su arena. **Imagen oficial
  propia** (suministrada por Sr. Stone, 2026-12-19): banquero obeso de
  gafas y puro, reclinado entre fajos de billetes, tarjetas holográficas
  **CBDC** en la mano y una puerta de bóveda rotulada **BITCOIN** detrás;
  anillos y gemelos con el templo del banco. Es una **figura propia, con
  rostro propio**: no es el Banco Central hecho persona; dentro de THE
  FAMILY, la figura de la casa bancaria es **otra persona**, que espera
  con el consejo. **Habilidad — APROBADA POR
  SR. STONE COMO DEFINITIVA (2026-12-19 11:26 AST):** golpes que **reducen
  un 15 % la velocidad de reparar computadoras** + **trampas de bolsas de
  monedas atadas a la pierna** del jugador hasta que las corta con una
  cuchilla. **Sin drones**: los drones no están entre sus poderes — son
  de THE WATCHER (§3E). **Manifestación en el Bloque 001 — OPCIÓN A
  APROBADA (2026-12-20):** el Banquero **sale en persona** en el primer
  bloque: una **aparición guionizada de ≈42 s en la Zona J** (El Archivo
  de la Deuda) — sale de su despacho sellado, inspecciona su archivo con
  el puro y las tarjetas CBDC, cuenta dinero y vuelve a entrar; la puerta
  se sella tras él. Es **presentación sin combate**: en el 001 no golpea,
  no persigue y no puede caer; tiene **tres variantes** según canales
  declarados (no percibido / percibido por visión o ruido / una bolsa
  pisada durante la escena), ocurre **una sola vez por partida** del
  bloque y es **saltable en repeticiones**. En el 001 cobra por su
  sistema: el **campo de 8 trampas de bolsas** está activo (cortar una
  bolsa: 3,5 s en solitario / 1,5 s con un compañero; penalización −40 %
  de velocidad y ruido continuo mientras tanto); el **−15 %** se ejerce
  donde él golpea: su **encuentro del 003**. Y **también aparece en la
  cinemática de apertura «BLOQUE CERO»** (§1, addenda 2026-12-20). **Andamiaje construido (Bloque 003 — THE PAPER ARCHIVES):** su
  arena es el archivo en papel, a oscuras — el registro físico de **la deuda
  del mundo**, porque el papel no se borra a distancia. El papel manda:
  tormentas de papel que ciegan la línea de visión de ambos y hacen ruido,
  barricadas de registros compactados que cierran rutas de loop (Protocol
  Loop, §3I), y **lectura de trazas**: el papel removido, las huellas en el
  polvo y los estantes tocados le cuentan por dónde pasó el jugador —
  detecta por rastro físico, nunca por magia. La búsqueda (SEARCH)
  prolongada del nivel es su cacería personal: está buscando al deudor que
  no pagó. **Cómo cae (diseño construido):** al completar los nodos, el
  Transaction Routing reordena el índice de la deuda y su mapa mental se
  desordena con él; la incapacitación final es ambiental — **sellarlo dentro
  de la bóveda de registros ignífuga** usando la propia seguridad del
  archivo. **Qué cambia:** la banca deja de responderle a WHO KNOWS WHO — el
  registro de la deuda queda desordenado y sellado, y en niveles posteriores
  **nadie lee el rastro físico del jugador**: las búsquedas vuelven a ser
  solo del Banco Central.

- **THE WATCHER — la vigilancia hecha persona.** La figura más joven del
  roster: **aún no tiene imagen oficial de Sr. Stone** — la máscara pálida
  de un solo lente de cámara que lleva en la hoja de conjunto es una
  invención provisional de Jarvis, no su rostro. **Habilidad — descrita,
  PENDIENTE de aprobación de Sr. Stone, con una parte ya DEFINITIVA:** los
  **drones de vigilancia son su poder** — su despliegue de drones, que
  **marcan la ubicación del jugador** cuando realmente lo están viendo —
  **RATIFICADO por Sr. Stone el 2026-12-20**: los drones se guardan para
  él y debutan en su territorio (§3E). El resto de lo descrito sigue
  **pendiente**: las cámaras del mapa solo lo ven
  **estando él quieto** (su red de cámaras es su cuerpo extendido — y su
  tramo es uno de los dos donde las cámaras son funcionales, §3D).
  *Ojo de regla:* la marca en tiempo real solo puede valer cuando el dron o
  la cámara realmente están viendo al jugador; si marcara siempre, rompería
  la regla de que nadie sabe la posición por magia. **Andamiaje construido
  (Bloque 006 — THE PACKET HALL):** el cazador de la señal — no persigue por
  detrás, **corta el camino**: corre a los **puntos de intercepción** (las
  salidas probables) y redirige las compuertas del salón a mitad de la huida
  para embudar al jugador (bloqueos dinámicos personales). Es el aprendizaje
  de patrones del §3I hecho encuentro: si el jugador repite una ventana o
  una puerta, la próxima vez la ruta ya está cortada. Detecta por los
  sensores de flujo del salón: los hackeos son paquetes, y un patrón
  descuidado se puede rastrear. Los señuelos le venden rutas falsas — son
  señales falsas, su propio idioma —; su visor sensorial es su punto ciego
  breve tras un EMP cercano (aturdido segundos, nunca incapacitado).
  **Cómo cae (diseño construido):** con los nodos completados, el salón se
  inunda de tráfico y sus intercepciones empiezan a fallar; la
  incapacitación final es su propia trampa devuelta — **encerrarlo en la
  esclusa de mantenimiento** redirigiendo las compuertas durante una de sus
  carreras de intercepción. **Qué cambia (diseño construido):** la señal
  deja de responderle a WHO KNOWS WHO — las alertas **ya no se propagan
  entre sectores** y cada zona queda local, sin avisar a la siguiente; y su
  llave de enrutamiento abre la capa profunda del Bloque 007.
  **Tramo: 004–006** — su dominio de vigilancia recorre los tres niveles y
  su encuentro cierra el tramo en el **Bloque 006**, sobre la interceptación
  construida.

#### Los aparatos de las casas — las mecánicas construidas del 009 y el 012

Dos bloques de cierre de tramo guardan, como mecánica construida, el
**aparato** de una casa de THE FAMILY — su sistema, no su persona (las
personas esperan juntas en el consejo, en el 018). Por el dictado de
tramos, esos aparatos **trabajan dentro de los tramos de otros killers**:
el de la energía, en el tramo de **THE PRESIDENT** (007–009), y el de las
armas, en el tramo de **THE TECHNOCRAT** (010–012) — son las mecánicas
construidas de esos tramos, el campo sobre el que sus dueños cierran. Los
aparatos no son killers ni tienen habilidad propia dictada: son sistemas
del Banco al servicio de su casa.

- **Bloque 009 — el aparato de la casa de la energía** *(MONETARY CONTROL;
  tramo de THE PRESIDENT).*
  La cámara de compensación, dividida en sectores. **Mecánica construida:**
  **racionamiento de energía** — el aparato congela sectores a voluntad:
  le corta la energía y el sector se apaga (puertas selladas, nodos
  inaccesibles mientras dure el corte), y si el jugador queda dentro de un
  sector que se está sellando, debe salir por conductos o rutas secundarias
  antes del cierre total o es contención. Los bloqueos dinámicos de zona de
  la campaña **nacen aquí**, como arma del aparato. Detecta por los sensores
  de consumo: cada hackeo en un sector con energía es un gasto visible. Los
  rompecabezas combinados del nivel (Hash + Routing) revelan el
  **calendario de suministro**: el ciclo se puede leer, y lo leído se puede
  usar. **Cómo se resuelve (diseño construido):** atraer la atención del
  aparato a un sector y **disparar su propio corte desde la consola de
  liquidación** (el nodo final del nivel): el sistema, apagado por su propio
  mecanismo. **Qué cambia:** la red pasa a modo manual — los bloqueos
  dinámicos **siguen existiendo** (son sistema del Banco desde este bloque),
  pero con **ciclos fijos y predecibles** para el resto de la campaña, porque
  ya nadie ajusta el suministro en tiempo real.

- **Bloque 012 — el aparato de la casa de las armas** *(THE BOARDROOM;
  tramo de THE TECHNOCRAT).* El
  piso ceremonial de salas de juntas, con Auditores en parejas: la fuerza
  que la casa financia. **Mecánica construida:** **el expediente de
  autorización** — un dossier que crece con cada alarma, cada ruido fuerte y
  cada avistamiento del nivel (se alimenta de lo que el Threat Director
  registra) y que autoriza despliegues por niveles: expediente bajo, los
  Auditores solo patrullan; expediente medio, pueden inspeccionar escondites
  y detener; expediente alto, control de luces, sellos de puertas del piso y
  **refuerzos armados**. La pelea no empieza cuando se ve el aparato:
  **empieza con el primer ruido que el jugador hace en el nivel** — su
  sigilo es la barra de vida al revés. Con la GHOST (008) y la PEACEMAKER
  (011) ya en mano, el enfrentamiento directo existe, pero un expediente
  alto lo convierte en un monstruo autorizado. **Cómo se resuelve (diseño
  construido):** desactivar el aparato (arsenal, o el entorno ceremonial: la
  sala de juntas tiene su propia sala de pánico sellable) antes de que el
  expediente lo corone — o con el expediente ya alto, sobrevivirlo. **Qué
  cambia:** la fuerza de la instalación pierde su cadena de autorización:
  los Auditores pierden coordinación y sistema de expediente para el resto
  de la campaña, y **no vuelven a llegar refuerzos armados autorizados**; el
  archivo del expediente queda como registro narrativo legible.

#### Las clases retiradas — secuaces de élite del Banco (ya no son jefes)

Los seis ejecutores que cerraban capítulos en el diseño anterior (2026-12-17,
retirados como jefes el mismo día) **se conservan como las clases de secuaces
de élite del Banco Central** — por encima de los Auditores (§5, Bloque 008),
por debajo de cualquier killer. No cierran capítulos, no tienen arena de jefe
ni incapacitación de campaña: son presencias de élite dentro de los bloques
de su dominio, y su material queda aquí para no perder el trabajo:

- **THE ARCHIVIST (clase).** El rastreador de trazas de las zonas de archivo:
  lee el papel removido, las huellas en el polvo y los estantes tocados. En
  el Bloque 003 sirve en el territorio del archivo, dentro del tramo de
  THE BANKER.
- **THE INTERCEPTOR (clase).** La unidad de intercepción rápida: durante las
  persecuciones corre a las salidas probables y redirige compuertas menores.
  Es la versión de clase de la interceptación construida en el Bloque 006.
- **THE LIQUIDATOR (clase).** El operador de los ciclos de racionamiento:
  ejecuta los cortes de energía por sectores del aparato del Bloque 009 —
  y cuando ese encuentro se resuelve, opera los ciclos fijos y predecibles
  que quedan.
- **THE CHIEF AUDITOR (clase).** El comandante de parejas de Auditores, con
  expediente local por nivel: coordina inspecciones de escondites y
  detenciones dentro de su bloque.
- **THE REGISTRAR (clase).** El lector del libro con retardo: pre-inspecciona
  escondites según los hábitos del jugador **dentro del nivel en curso** (la
  memoria entre niveles muere con el libro maestro del Bloque 015).
- **THE SENTENCE (clase).** La guardia personal del Banco: el perseguidor
  físico pesado — rompe obstáculos móviles y barricadas ligeras, y fuerza
  las puertas cerradas tras un retardo (cerrar puertas a mitad de persecución
  contra él compra segundos, no salvación). En el Bloque 018, tal como está
  construido hoy, aporta la presión física de la cámara junto al cuerpo del
  Banco. Se le oye venir: ese es su precio. *(Su núcleo — el perseguidor
  pesado que rompe obstáculos — es también la presión física que el diseño
  anterior asignaba al jefe de ese bloque: ni THE TECHNOCRAT ni THE
  PRESIDENT son brutos; la presión pesada es de esta clase y del Banco.)*

**Los killers en cooperativo 1–5:** la resistencia base de cada killer es la
misma para 1 o para 5 jugadores — **nada de barras de vida infladas**. Lo que
escala es su **presión**: secuaces de apoyo adicionales (Auditores; drones de
escolta en el tramo del Watcher), ciclos más rápidos (el racionamiento del aparato del 009, las
intercepciones construidas en el 006), el expediente del 012 creciendo con el
ruido **total del equipo**, y más frentes simultáneos que atender. Cada
killer se enfrenta igual en equipo que en solitario — su encuentro es suyo,
no se reparte con otro jefe —. Cinco jugadores dividen su atención; un
jugador solo enfrenta a un killer con menos presión pero sin ayuda — y la
regla madre del §7 se mantiene intacta: **en solitario, todo killer se puede
derrotar**, por la ruta del arsenal o por la sistémica.

### L. MISS BUNNY — la anfitriona de cada nivel (personaje de Sr. Stone, 2026-12-18; ficha cerrada 2026-12-19)

**MISS BUNNY** es el rostro recurrente del régimen entre nivel y nivel:
la que **recibe al jugador en persona a la entrada de cada uno de los 21
bloques — y lo despide en la salida** (directiva de Sr. Stone,
2026-12-20: ella es la puerta de cada bloque, en los dos extremos). No
es una jefa ni una enemiga de combate: es presencia del
orden mundial — parte del orden, no de su aparato de caza. **Su máscara
oficial (decidida): porcelana agrietada con forma de cara humana**
(`assets/concepto-final/miss-bunny-mascara-OFICIAL-porcelana.jpg`) — la
conecta con el mundo ceremonial enmascarado de THE FAMILY. *(La imagen
de la cabeza completa de conejo es una máscara **rechazada**: queda solo
como referencia de ambiente, no es su rostro.)*

- **Nombre:** MISS BUNNY es su nombre oficial (decisión de Sr. Stone,
  2026-12-19). «La Anfitriona» era la etiqueta de trabajo y queda como
  su papel, no su nombre.
- **Presencia — la puerta en los DOS extremos (2026-12-20):** está en
  persona en un umbral físico a la **entrada** y a la **salida** de cada
  bloque — no a través de las pantallas del régimen. Ella, con su telón
  — como el telón de una obra de teatro —, enmarca el paso: se entra por
  ella y se sale por ella. **La forma de la puerta varía por bloque:**
  no siempre es un telón rojo; lo que sea la puerta de cada bloque se
  diseña en el camino, bloque a bloque. Su bienvenida en la entrada es
  una escena corta y **forma parte de completar cada bloque**: ningún
  bloque se da por terminado sin su recepción. En el Bloque 001: la
  entrada es su recepción en la Zona H con su telón rojo; su presencia
  en la salida — la Esclusa de la Zona K — es elemento de escenografía a
  diseñar al cerrar el bloque, sin cambiar la lógica de extracción.
- **Registro — sensual, no dulce:** es **sensual, sexy y provocativa**,
  con lo **tenebroso** siempre presente (corrección expresa de
  Sr. Stone, 2026-12-19: «no es dulce»). En ella la atracción y la
  amenaza son la misma cosa; no hay una cara amable encima de la oscura.
- **Trato:** siempre **toquetea un poco** al jugador como parte de su
  coqueteo — un roce, una mano que se demora —, con **susurros sexys**
  y gestos de ese tipo.
- **Lo que dice importa:** entre el coqueteo, Miss Bunny **deja
  información real — un consejo verdadero y útil para el nivel que
  empieza**. La información es real, no una pista falsa plantada por el
  Banco: la bienvenida no es solo ambiente.
- **El vórtice en su ojo (directiva de Sr. Stone, 2026-12-20):** si
  alguien le **dispara**, en su ojo se forma un pequeño **agujero
  negro** — como el Kamui de Obito y Kakashi — y el vórtice **se traga
  la bala**: ella no recibe daño; la bala deja de existir dentro de su
  ojo. Si el jugador insiste y le dispara **más de una vez**, ella se
  traga las balas y suelta su línea, con una **risa morbosa**:

  > «Te sorprendería todo lo que puede entrar en estos agujeros»

  Es un poder de ella, en su tono — sensual, provocadora y tenebrosa,
  nunca dulce. Aplica en sus apariciones de entrada y de salida (el
  jugador lleva armas desde el Bloque 001 y puede intentarlo; el juego
  responde con el vórtice, no con daño). Sr. Stone lo dictó para
  **disparos (proyectiles)**: cualquier extensión a otros ataques queda
  sin dictar y no se asume. Su construcción va con la de su figura y sus
  escenas — el Bloque 001 no cierra sin ella.
- **Producción:** pertenece a la capa de personajes/cinemáticas, como el
  resto del elenco. Ficha íntegra:
  `PERSONAJE-LA-ANFITRIONA-2026-12-18.md`.

## 4. Otras mecánicas que completan el juego

### Inventario y recursos

El jugador no puede llevarlo todo:

| Recurso | Uso |
|---|---|
| EMP | Desactivar drones. |
| Flipper | Dominar un dron y volverlo aliado hasta que lo destruyan (1 uso cada dos niveles). |
| Señuelo | Desviar enemigos. |
| Tarjetas de acceso | Abrir zonas restringidas. |
| Baterías | Alimentar herramientas. |

### Sistema de salud

Sin barra de vida tradicional. Tres estados:

- **Saludable:** movimiento y capacidades normales.
- **Herido:** movimiento más lento y respiración más audible.
- **Crítico:** visión afectada y riesgo de perder el conocimiento.

Los enemigos deben representar una amenaza real, no simples obstáculos.

### Puertas y seguridad

El Banco Central controla la infraestructura: puertas automáticas, cámaras (solo
funcionales con THE WATCHER y THE TECHNOCRAT; con cualquier otro killer son
solo aspecto visual, §3D), sensores de
movimiento, lectores biométricos, ascensores y sistemas de bloqueo. El jugador puede
manipular algunos de estos sistemas, pero hacerlo puede generar alertas.

### Muerte y reinicio

Al morir, pierdes el progreso del nivel actual. Se guarda el progreso **entre** niveles,
pero no durante una infiltración normal: cada misión conserva su tensión.

---

## 5. Diseño de niveles y progresión

La campaña completa son **21 niveles en 5 actos** (decisión de Sr. Stone,
2026-12-17). Cada acto es una parte distinta de la infraestructura financiera, y
cada nivel es un **bloque** de la cadena — **Bloque 001 a Bloque 021** — en
coherencia con el menú principal, que presenta la campaña como una cadena de
bloques.

**Distribución: 4 – 4 – 5 – 5 – 3.** Los actos I y II reciben 4 niveles cada uno:
primero se aprende a sobrevivir y después a administrar, sin prisa. Los actos III
y IV reciben 5 cada uno porque ahí el juego es más rico — entran la adaptación
plena del Banco, los bloqueos dinámicos, el arsenal y los rompecabezas
combinados — y necesitan espacio para escalar sin saltos bruscos. El Acto V se
comprime a 3 niveles deliberadamente: el final no se estira; cada nivel de
GENESIS es más largo y denso que los anteriores, y la campaña cierra con
intensidad, no con relleno.

**Actualización 2026-12-19 (11:47 AST) — tamaño de los mapas:** el
tamaño objetivo de cada bloque es **~10.000 m²** — un poco más grande
que el mapa promedio de Dead by Daylight (~9.149 m², medición de
comunidad citada en `INFORME-DIMENSIONES-ARMAS-2026-12-19.md`). Hoy
cada bloque construido mide **2.592 m²** (planta 56 × 44 m): la
ampliación es de casi 4× y se hace **por cáscara** — un anillo
perimetral nuevo alrededor del núcleo validado, **sin tocar** nodos,
escondites ni rutas actuales. La ocupación para la que se dimensiona:
**5 jugadores + el killer + el Banco Central + los secuaces** que el
killer tenga (drones, robots, piezas-zombie) — espacioso, pero no
abismal. Este tamaño pasa a ser parte del estándar de producción de
cada bloque.

**Regla de diseño para los 21:** cada nivel introduce una novedad (de zona, de
enemigo o de rompecabezas) y ningún nivel repite la combinación del anterior. La
dificultad fija sube por acto y el Threat Director adapta dentro de cada nivel.
**LA BÓVEDA DE LOS DEUDORES (Bloque 001) sigue siendo el vertical slice actual**: todo lo
construido hasta la v0.7 vive en ese bloque.

**Tramos de 3 bloques y los killers (regla de Sr. Stone, 2026-12-19).**
Sobre los actos se superpone un segundo ritmo: la campaña se lee también en
**tramos de 3 bloques** (001–003, 004–006, 007–009, 010–012, 013–015,
016–018, 019–021), y **cada tramo pertenece a uno de los 7 killers** (§3K):
su dominio y su presencia temática recorren los tres niveles del tramo, y
el **encuentro que lo cierra está en el tercer bloque** (003, 006, 009, 012,
015, 018 y 021). **El reparto lo dictó Sr. Stone el 2026-12-19 (12:17
AST): 001–003 THE BANKER · 004–006 THE WATCHER · 007–009 THE PRESIDENT ·
010–012 THE TECHNOCRAT · 013–015 THE 33RD DEGREE MASON · 016–018 THE
FAMILY junta · 019–021 WHO KNOWS WHO.** El Presidente y el Tecnócrata son
dos killers por separado, cada uno con su tramo; La Familia cierra su
tramo junta en el 018. Las mecánicas ya construidas de cada bloque quedan
como mecánicas del tramo de su dueño. Las dos estructuras no
compiten: **los actos son los arcos de historia** (qué parte de la
institución estás desarmando) y **los tramos son el pulso de tensión**
(cada cuánto el juego te pone un jefe delante). Por eso las fronteras no
coinciden a propósito — un tramo puede cerrar dentro de un acto o justo en
su borde — y el jugador siente dos relojes a la vez: el arco largo del acto
y la cuenta atrás corta hasta el próximo killer.

**Actualización 2026-12-19 (11:25–12:00 AST) — orden de producción por
bloques:** el orden por capas queda sustituido, a partir del cierre de
la Fase 1.5, por el **orden por bloques**: se termina **un mapa
completo a la vez** — con su aspecto final y, en su bloque jefe, su
killer entero (modelo, animaciones, habilidad definitiva y
cinemáticas) — antes de pasar al siguiente. Aclaración de Sr. Stone:
«capítulo» es solo su manera de hablar del grupo de bloques que cierra
un killer; **la unidad de trabajo y de cierre es el bloque**. Y manda
el **foco total en el primer nivel**: todo el esfuerzo va al **Bloque
001 hasta dejarlo al 100 %** — ampliación a ~10.000 m², aspecto final
completo, sistemas pulidos, la recepción de MISS BUNNY en su entrada
(§3L) y el rendimiento validado — y solo entonces se pasa al 002, poco
a poco, uno a uno. Nada de frentes paralelos de producción entre
bloques: un nivel terminado de verdad vale más que veintiuno a medias.
Decisión íntegra: `DECISION-ORDEN-POR-CAPITULOS-2026-12-19.md`.

**Actualización 2026-12-20 — el agua, el tramo de llegada y el área
abierta (decisiones de Sr. Stone):**

- **La regla del agua:** el agua **sí va** — hay áreas con agua y su
  código y sistemas se conservan —, pero **nunca dentro del banco**: las
  áreas del Banco y del dominio bancario (el despacho del Banker, la
  Tesorería, la Esclusa, las salas de poder) son **secas**. El agua vive
  en **el camino**: los pasillos y los alrededores mientras se llega. En
  el mapa del 001, la Cisterna (Zona I) y los puntos bajos húmedos de
  tránsito leen como infraestructura y acceso, y se quedan como están.
- **El tramo de llegada (futuro, no es un nivel):** antes del Bloque 001
  habrá un tramo de llegada — lo que el jugador hace para llegar al
  primer nivel — que diseñará Sr. Stone cuando llegue su momento (§1).
  Su relación con la cinemática «BLOQUE CERO» queda **ABIERTA**.
- **El área abierta de paso (futura, bloque SIN ASIGNAR):** un área
  abierta al cielo dentro del complejo — un patio/hangar interior con
  niebla y un árbol muerto como hito central — que se cruza para pasar
  de una parte del edificio a la otra, y en la que se desarrolla **uno
  de los bloques**. Qué bloque será lo decide Sr. Stone cuando le toque
  su turno; queda en papel y no cambia el foco en el Bloque 001
  (`AREA-ABIERTA-PASAJE-2026-12-20.md`).

### Acto I — THE UNDERGROUND (Bloques 001–004)

El vientre inundado de la institución: mantenimiento, agua y oscuridad, lo que el
poder monumental de arriba esconde debajo. **Objetivo del acto: aprender a
sobrevivir.**

- **Bloque 001 — LA BÓVEDA DE LOS DEUDORES** (nombre decidido por Sr. Stone el 2026-12-19; THE UNDERGROUND queda como nombre del Acto I)**.** Zona: el nivel de mantenimiento inundado
  (el núcleo de zonas A–G del vertical slice, ampliado por cáscara a las
  12 zonas A–L, 10.012 m²). Novedad: tutorial de sigilo, hackeo y EMP;
  **sin drones** (son del Watcher, §3E); el Banco Central empieza a
  investigar; **MISS BUNNY** recibe en la entrada (Zona H) y está en la
  salida; **THE BANKER se manifiesta en persona** en la Zona J (§3K).
  Rompecabezas: las **cinco computadoras** con los cinco tipos del
  Sistema de Descripción (§3B) y la contraseña maestra de la Esclusa
  (§3H). Aquí se encuentran también las **5 piezas de LA HALVIN-GUN**
  (§3J).
- **Bloque 002 — THE FLOODGATES.** Zona: sala de bombas y canales de
  inundación. Novedad: el ruido de la maquinaria tapa tus pasos, pero chapotear
  te delata; el Banco patrulla con rutas variables. Rompecabezas dominante:
  **Block Sequence**.
- **Bloque 003 — THE PAPER ARCHIVES.** Zona: el archivo en papel anterior a la
  era digital, a oscuras. Novedad: primera búsqueda (SEARCH) prolongada del
  Banco; aparecen los señuelos como herramienta. Rompecabezas dominante:
  **Transaction Routing** (introducción). **Killer: THE BANKER** — dueño
  del tramo 001–003: su dominio de banca y archivo de la deuda tiñe los
  tres niveles, y su encuentro cierra el tramo en este bloque (§3K).
- **Bloque 004 — THE ASCENT.** Zona: pozos de ascensores y conductos verticales
  hacia el piso de red. Novedad: verticalidad — escaleras, conductos y ventanas
  como rutas de loop; **al final aparece el primer dron del juego, el
  Hunter**: es el territorio de THE WATCHER empezando (§3E). Rompecabezas
  dominante: **Nonce Challenge** (introducción).

### Acto II — THE NETWORK (Bloques 005–008)

El sistema nervioso de la institución: servidores, datos y comunicaciones.
**Objetivo del acto: aprender a administrar recursos.**

- **Bloque 005 — THE NETWORK.** Zona: granjas de servidores. Novedad: 4 nodos
  por nivel y drones Hunter como estándar; la administración de EMP y señuelos
  aprieta. Rompecabezas dominante: **Hash Puzzle** (con menos tiempo).
- **Bloque 006 — THE PACKET HALL.** Zona: el centro de enrutamiento de datos.
  Novedad: densidad de drones — cada EMP se vuelve una decisión. Rompecabezas
  dominante: **Transaction Routing** (ramificado). **Killer: THE
  WATCHER** — dueño del tramo 004–006; la mecánica construida del bloque
  es la interceptación de señal, y su encuentro cierra el tramo aquí
  (§3K).
- **Bloque 007 — THE WIRETAP.** Zona: el centro de escucha y vigilancia.
  Novedad: la capa digital del Banco (los **sensores**) entra en juego pleno,
  y el jugador puede alimentarla con señales falsas. Las cámaras de este
  tramo son **solo visuales** — el Presidente no es uno de los dos killers
  con cámaras funcionales (§3D). Rompecabezas dominante:
  **Block Sequence** bajo sensores.
- **Bloque 008 — THE UPLINK.** Zona: la torre interna de comunicaciones.
  Novedad: aparecen los primeros **secuaces** (Auditores) y se encuentra la
  **GHOST**: el combate silencioso se abre como opción. Rompecabezas dominante:
  **Nonce Challenge** bajo presión.

### Acto III — MONETARY CONTROL (Bloques 009–013)

El Banco deja de reaccionar y empieza a anticipar; aparece la cara humana del
poder. **Objetivo del acto: sobrevivir a la adaptación.**

- **Bloque 009 — MONETARY CONTROL.** Zona: la cámara de compensación. Novedad:
  comienzan los bloqueos dinámicos de zonas y el Threat Director se expresa
  completo. Rompecabezas dominantes: **combinados** (Hash + Routing).
  **Killer: THE PRESIDENT** — dueño del tramo 007–009; la mecánica
  construida del bloque es el **aparato de la casa de la energía** — los
  bloqueos dinámicos nacen como su arma, el racionamiento de sectores — y
  su encuentro cierra el tramo aquí (§3K).
- **Bloque 010 — THE SETTLEMENT VAULT.** Zona: bóvedas de liquidación.
  Novedad: los nodos bajo custodia reforzada del tramo del Technocrat.
  *(Armonización 2026-12-20: los componentes de LA HALVIN-GUN **ya no
  aparecen aquí** — se encuentran en el Bloque 001 (§3J); el contenido
  que hereda este bloque en su lugar se definirá en su capa de
  producción.)* Rompecabezas
  dominante: **Private Key Fragment** (introducción).
- **Bloque 011 — THE TRADING FLOOR.** Zona: el piso de operaciones algorítmicas
  abandonado, pantallas por todas partes. Novedad: caos sonoro — alarmas y
  timbres como eventos de ruido que el Banco escucha; se encuentra la
  **PEACEMAKER**. Rompecabezas dominante: **Block Sequence** a velocidad.
- **Bloque 012 — THE BOARDROOM.** Zona: las salas ceremoniales donde decide la
  cara humana del poder (línea de arte §12c). Novedad: secuaces en parejas y
  control ambiental (luces) como arma de sigilo. Rompecabezas dominante:
  **Transaction Routing** en varios pasos. **Killer: THE TECHNOCRAT** —
  dueño del tramo 010–012; la mecánica construida del bloque es el
  **aparato de la casa de las armas** — el expediente de autorización que
  crece con el ruido del nivel — y su encuentro cierra el tramo aquí
  (§3K).
- **Bloque 013 — THE FREEZE.** Zona: la reserva de liquidez. Novedad: oleadas
  de bloqueo recorren el nivel por sectores; hay un taller completo.
  *(Armonización 2026-12-20: su papel como sede del ensamblaje de LA
  HALVIN-GUN queda **SUPERADO** — los componentes se encuentran en el
  Bloque 001 y el ensamblaje sigue a los componentes (§3J); qué hereda
  el taller del 013 se definirá en su capa de producción.)*
  Rompecabezas dominante: **Nonce Challenge** (difícil).

### Acto IV — THE CORE (Bloques 014–018)

La infraestructura principal: máxima vigilancia y persecución constante.
**Objetivo del acto: intervenir la infraestructura principal.**

- **Bloque 014 — THE CORE.** Zona: el anillo exterior del núcleo. Novedad:
  todas las clases de secuaces de élite a la vez y nodos de **dos etapas**.
  *(Armonización 2026-12-20: los drones no son entorno de este bloque —
  son el poder del Watcher (§3E); su presencia fuera de su tramo solo
  ocurre como ayudantes desplegados por su dueño o por WHO KNOWS WHO.)*
  Rompecabezas
  dominantes: **combinados**.
- **Bloque 015 — THE LEDGER.** Zona: el archivo del gran libro contable.
  Novedad: custodia en pareja sobre los nodos clave. Rompecabezas dominante:
  **Private Key Fragment** (avanzado, en varias partes). **Killer: THE
  33RD DEGREE MASON** — dueño del tramo 013–015; la mecánica construida
  del bloque es el libro maestro de raciones y remedios — al arder, el
  Threat Director pierde su memoria de hábitos entre niveles desde el
  Bloque 016 — y su encuentro cierra el tramo aquí (§3K).
- **Bloque 016 — PROOF OF WORK.** Zona: las calderas de hash de la propia
  instalación. Novedad: ruido extremo y constante — cobertura sonora y peligro
  a la vez — con temporizadores al límite. Rompecabezas dominante: **Hash
  Puzzle** (máxima dificultad).
- **Bloque 017 — THE MIRROR VAULT.** Zona: el corazón de la vigilancia, donde
  el Banco se mira a sí mismo. Novedad: el jugador puede volver la capa digital
  contra los drones por ventanas breves; mejoras de LA HALVIN-GUN.
  *(Armonización 2026-12-20: la premisa de estas mejoras — componentes
  que aparecen a lo largo de la campaña — queda **superada** en ese
  punto por la cacería del Bloque 001 (§3J); el contenido de mejoras de
  este bloque se redefine en su capa de producción.)* Rompecabezas
  dominantes: **combinados** (Routing + Nonce).
- **Bloque 018 — THE DECISION CHAMBER.** Zona: la cámara ceremonial donde se
  fijan las tasas. Novedad: el cuerpo físico del Banco Central guarda en
  persona; guantelete de contención previo al acto final. Rompecabezas
  dominante: **Private Key Fragment** (forma final). **Killer: THE
  FAMILY, junta como un solo killer** — dueña del tramo 016–018; su
  encuentro conjunto cierra el tramo en este bloque (§3K). Las mecánicas
  construidas de la cámara (la reescritura de sistemas y la firma de
  medidas, diseñadas en su día para el poder visible) quedan en el bloque
  como los sistemas de la cámara. El cuerpo del Banco
  y su guardia de élite (clase THE SENTENCE) aportan la presión física de
  la cámara.

### Acto V — GENESIS (Bloques 019–021)

La misión final: descubrir la verdadera naturaleza del sistema y completar el
último protocolo. Los niveles más largos y densos de la campaña. **Objetivo del
acto: completar la misión.**

- **Bloque 019 — GENESIS.** Zona: la cámara de origen, donde nació el sistema:
  el primer servidor. Novedad: todas las mecánicas combinadas y el Banco usando
  todo lo que aprendió del jugador en la campaña. Rompecabezas dominantes:
  **combinados**.
- **Bloque 020 — BLOCK ZERO.** Zona: la bóveda del bloque génesis. Novedad: la
  cadena de rompecabezas más dura de la campaña — **los cinco tipos
  encadenados** — con el Threat Director al máximo. Rompecabezas dominante: la
  cadena completa. Está dentro del **tramo final (019–021), de WHO KNOWS
  WHO**: su encuentro de cierre es en el Bloque 021 (§3K).
- **Bloque 021 — THE LAST PROTOCOL.** Zona: la ruta de escape final. Novedad:
  la reconstrucción del código final (§3H) en su forma definitiva, bajo
  contención total. Rompecabezas dominante: **el código final**. **Killer:
  WHO KNOWS WHO, EL DUEÑO DEL MUNDO** — dueño del tramo final 019–021; su
  encuentro cierra el tramo y la campaña en este bloque (§3K).

**Nota — menú principal:** cuando se implemente, la cadena de bloques del menú
principal pasa de **5 a 21 bloques** (uno por nivel, en el orden de la campaña),
con los cinco actos como agrupaciones de la cadena. Los **bloques de cierre
de tramo (003, 006, 009, 012, 015, 018 y 021) se marcarán como bloques
sellados con jefe** dentro de esa misma cadena — sin rediseñar el menú aprobado: es una
marca sobre los bloques que ya existen en él.

### Progresión del jugador

Se desbloquea información y herramientas, no armas cada vez más poderosas: acceso a
nuevas instalaciones, nuevos tipos de rompecabezas, nuevas herramientas, nuevos peligros,
documentos y registros narrativos, fragmentos de información sobre el Banco Central.

### Dificultad híbrida

Dos variables combinadas:

- **Dificultad fija (progresiva):** cada nivel incorpora amenazas más difíciles.
- **Dificultad adaptativa:** el enemigo aprende del comportamiento del jugador.

Sistema interno: **Threat Director**. Recopila estadísticas (uso de escondites, tiempo
escondido, carreras, uso de EMP, explosiones provocadas, tiempo por rompecabezas),
genera un perfil de comportamiento y ajusta la respuesta del Banco Central:

| Comportamiento | Respuesta del sistema |
|---|---|
| Usa repetidamente armarios | Inspecciona más armarios. |
| Corre constantemente | Aumenta la vigilancia acústica. |
| Usa muchos EMP | Introduce más drones y mayor cobertura. |
| Hackea en orden predecible | Vigila las estaciones siguientes. |

Reglas: la adaptación crea variaciones, no un castigo automático; no aumenta la
dificultad indefinidamente — tiene límites, períodos de recuperación y una dificultad
máxima definida por nivel. La arquitectura separa las estadísticas del jugador de las
decisiones del enemigo para poder ajustar sin reescribir la IA.

Modos de dificultad seleccionables: **Normal** (adaptación moderada, recursos
equilibrados), **Hard** (mayor vigilancia, menos recursos), **Nightmare** (mayor
agresividad, errores más costosos, recursos escasos). La dificultad híbrida funciona
dentro de cada modalidad.

---

## 6. Interfaz del jugador (HUD)

Minimalista. Nada de llenar la pantalla con indicadores innecesarios:

- Objetivo actual: computadoras completadas.
- Indicador de detección: si el enemigo sospecha.
- Inventario: cargas EMP disponibles.
- Estado físico del jugador.
- Indicador de proximidad sonora del enemigo.
- Temporizador de las computadoras.
- Fragmentos del código de escape.

### El menú principal (diseño oficial, aprobado por Juan el 2026-12-17)

Referencia visual oficial: `assets/ui/menu-principal-oficial.png`. El menú no es
una pantalla muerta sobre el juego: es la instalación misma, vista antes de
entrar.

**Fondo vivo.** La bóveda inundada de LA BÓVEDA DE LOS DEUDORES, en movimiento lento:
el agua quieta con sus reflejos, la niebla entre las columnas, los drones
patrullando el salón. Al fondo, inmóvil bajo el haz de luz, el Banco Central
espera — nunca se mueve en el menú. En el primer plano, de espaldas al
jugador, el infiltrado con el parche ₿ en la mochila ancla la escena: ese es
el jugador antes de entrar.

**Panel izquierdo.** Panel oscuro con el logo BITCOIN PROTOCOL grabado en
oro y la lista de opciones:

- **CONTINUE CHAIN** — la opción seleccionada por defecto; es el único toque
  naranja del panel, junto al ₿ del logo.
- **NEW CHAIN**
- **CO-OP 1-4**
- **CIPHER**
- **SETTINGS**

**Actualización 2026-12-19:** la opción del panel lee «CO-OP 1-4»
porque forma parte de la imagen oficial aprobada, que **no se
altera**; el máximo cooperativo decidido por Sr. Stone es **5
jugadores** (§7), y el menú, cuando se construya dentro del juego, se
hará con «CO-OP 1-5».

**Capa cypher.** El menú respira criptografía: hashes SHA-256 y cadenas
hexadecimales en verde fósforo flotan en la niebla y se reflejan en el agua,
como transmisiones cifradas cruzando la instalación. Bloques de texto cifrado
enmarcan el panel izquierdo (arriba, el hash; abajo, el registro de terminal:
verificación de la cadena y estado del nodo). La opción seleccionada lleva el
prompt de terminal «> » con su cursor de bloque. El naranja Bitcoin sigue
siendo el único color cálido; el verde es el frío del subsuelo.

**Líneas de sistema.** Sobre el pie, la línea «THREAT DIRECTOR: ADAPTIVE».
El pie del panel lee: «v1.0 // BLOCK 840,000 // SHA-256 VERIFIED» — el
número de bloque es **vivo**: refleja la altura de bloque real de la red en
el momento de abrir el menú.

**Panel derecho — CAMPAIGN CHAIN.** La campaña entera como una cadena de
bloques: los 21 bloques numerados 001–021, agrupados por sus 5 actos
(I: 001–004 · II: 005–008 · III: 009–013 · IV: 014–018 · V: 019–021). El
bloque actual del jugador se enciende en naranja; los demás permanecen
sellados. Bajo la cadena, la regla madre del cooperativo, escrita en el
propio menú: **«SOLO: EVERY BLOCK COMPLETABLE»**.

---

## 7. Modos de juego

| Modo | Experiencia |
|---|---|
| Campaign | Historia principal con niveles progresivos. Jugable en solitario o en cooperativo de 1–5 jugadores (ver «Cooperativo 1–5 jugadores»). |
| Endless Protocol | Sobrevivir mientras las instalaciones se vuelven cada vez más difíciles. |
| Nightmare | Recursos extremadamente limitados y enemigo más inteligente. |
| Cooperative (1–5) | La misma campaña con hasta 5 jugadores: nodos en paralelo, Threat Director de equipo, contención y rescate entre jugadores. Se construye tras el núcleo en solitario. |

Se lanza inicialmente el modo principal; los demás se añaden posteriormente.

### Cooperativo 1–5 jugadores (diseño confirmado, 2026-12-17; máximo ampliado a 5 por Sr. Stone, 2026-12-19)

La campaña completa — los 21 niveles — se juega **en solitario o en
cooperativo de hasta 5 jugadores** (más el killer y sus secuaces en los
bloques de jefe). No son dos campañas: es la misma campaña,
los mismos niveles y la misma historia; lo que cambia es cuántos cuerpos hay
dentro de la instalación. **Estado: DISEÑADO — el diseño está cerrado; la
implementación en red es el Paso 6 del plan de cierre de brechas, tras
cerrar el Bloque 001 en solitario y antes del Bloque 002.** La regla
madre no cambia: en solitario se puede completar todo.

**Regla madre: el jugador en solitario puede completarlo todo.** Ningún
rompecabezas, nodo, puerta o rescate exige un segundo jugador. El cooperativo
añade paralelismo, opciones y presión compartida — nunca requisitos.

- **Nodos en paralelo:** cada jugador puede hackear un nodo distinto a la vez,
  dividiendo el trabajo y la atención del Banco. Hackear dos nodos a la vez es
  más rápido, pero el sistema nota la actividad simultánea antes: velocidad a
  cambio de exposición.
- **Escalado por número de jugadores:** los nodos base son los mismos para 1 o
  para 5 jugadores. Con más jugadores, el Threat Director responde más rápido
  y los temporizadores de nodo se ajustan levemente. Nunca aparecen nodos
  obligatorios extra: la dificultad escala por presión, no por contenido
  bloqueado.
- **Killers en equipo (§3K):** la resistencia base de cada killer es la misma
  para 1 o para 5 jugadores — sin barras de vida infladas. Lo que escala es
  su **presión**: secuaces de apoyo adicionales, ciclos más rápidos (el
  racionamiento del aparato del 009, las intercepciones construidas en el
  006) y el expediente del 012 creciendo con el ruido total del equipo.
  Cada killer se enfrenta por separado también en equipo. En solitario,
  todo killer se puede derrotar: la regla madre no se toca.
- **Threat Director de equipo:** perfila al equipo y a cada jugador. El cuerpo
  físico del Banco persigue a **un objetivo a la vez** — normalmente el más
  expuesto o el más ruidoso — mientras su capa digital (cámaras, puertas,
  sensores) hostiga a todos por zonas. Separarse diluye la persecución, pero un
  jugador aislado es más vulnerable; el Director aprende también los patrones
  del equipo (si siempre se dividen igual, pasa a vigilar varias estaciones a
  la vez).
- **Contención y rescate:** si el Banco captura a un jugador, va a la celda de
  contención (§3D), igual que en solitario. Sus compañeros pueden **liberarlo**
  llegando a la celda y hackeando su cerradura — con costo de tiempo y ruido —
  y el capturado también puede intentar **su propia secuencia de escape**:
  rescatar es una opción, nunca una obligación del diseño. Si un secuaz o un
  dron incapacita a un jugador, un compañero puede reanimarlo, también con
  tiempo y ruido. Si **todos** los jugadores activos están capturados a la
  vez, el nivel se reinicia, como la muerte en solitario.
- **Herramientas y arsenal en equipo:** el EMP es por jugador. El Flipper
  mantiene su cadencia por campaña: **1 uso cada dos niveles para el grupo**,
  no por jugador — su escasez es su identidad. LA HALVIN-GUN sigue siendo
  única: la construye y la porta un jugador.
- **Comunicación:** sistema de marcas (ping) sobre nodos, drones, escondites
  y rutas, para coordinarse sin voz obligatoria. Sin fuego amigo: las armas
  no incapacitan compañeros; el ruido que hacen, en cambio, lo escucha el
  Banco igual.
- **Roles emergentes, no clases:** uno hackea, otro distrae, otro busca
  recursos, otro vigila — el equipo lo decide en cada nivel; el juego no
  asigna roles.
- **Online / offline (aclarado el 2026-12-17):** el cooperativo es
  **online** — cada jugador entra desde su propia PC; el anfitrión crea la
  sesión e invita a sus amigos (en la versión de Steam, desde la lista de
  amigos de Steam), sin servidores dedicados en el diseño inicial. La
  campaña en solitario se juega **completa sin conexión**: lo online nunca
  bloquea jugar solo. Los únicos elementos que usan conexión fuera del
  cooperativo son opcionales — la altura de bloque viva del menú principal
  (§6) y los mensajes globales del Cipher Protocol (§9); sin conexión, el
  menú muestra la última altura verificada y el juego sigue igual.

**Orden de construcción (honesto):** (1) primero el **núcleo en solitario
probado** — la ruta actual del proyecto; (2) desde ya, **los niveles se
diseñan para 5 cuerpos**: anchos de paso, entradas múltiples, espacio para
nodos simultáneos y una celda de contención en cada nivel; (3) el
**cooperativo en red** llega como hito siguiente, sobre los mismos niveles y
con entrada al inicio de cada nivel — nunca como una campaña paralela.

---

## 8. Proof of Survival — el elemento especial

El jugador no solo trata de escapar: trata de demostrar que un sistema descentralizado
puede sobrevivir a una infraestructura centralizada que intenta controlarlo.

| Concepto Bitcoin | Traducción al videojuego |
|---|---|
| Descentralización | Varias estaciones independientes. |
| Proof of Work | Rompecabezas de procesamiento. |
| Hash | Desafíos criptográficos. |
| Blockchain | Secuencia de bloques y progresión. |
| Private Keys | Fragmentos de acceso ficticios. |
| Peer-to-peer | Comunicación entre nodos. |
| Censorship resistance | Evitar que el Banco Central bloquee tu progreso. |

No es necesario conocer Bitcoin para disfrutarlo; quien lo conoce encontrará referencias
y mecánicas con significado. **Regla creativa:** no convertir el juego en propaganda
financiera — debe funcionar como videojuego aunque el jugador no conozca Bitcoin.

---

## 9. Cipher Protocol — mensajes cifrados

La criptografía no es solo rompecabezas: es una forma de comunicación secreta. Decisión
confirmada: **ambos sistemas** (secretos de los desarrolladores + mensajes de jugadores)
y **ambos alcances** (global y privado).

### A. Transmisiones ocultas de los desarrolladores

Mensajes encriptados escondidos en paredes y grafitis, computadoras abandonadas,
documentos del Banco Central, archivos de audio, coordenadas dentro del mapa y servidores
secretos. El jugador los encuentra aparentemente incomprensibles y debe descifrarlos.
Pueden revelar información sobre Satoshi Nakamoto, la historia de Bitcoin y la verdadera
intención del Banco Central dentro de la narrativa ficticia.

### B. Mensajes creados por los jugadores (Player Cipher)

En una terminal, el jugador escribe un mensaje, selecciona un método de cifrado y
obtiene un código ilegible que puede guardarse como archivo en el juego, esconderse en
ubicaciones, compartirse con otros jugadores, usarse como pista o formar parte de una
comunidad de investigación. Tipos: mensajes públicos cifrados, mensajes privados entre
jugadores, mensajes en ubicaciones específicas, claves compartidas y mensajes que
requieren resolver acertijos.

**Seguridad:** los mensajes privados se cifran en el dispositivo del usuario; las claves
privadas nunca se envían al servidor. Se requieren límites de tamaño, moderación de
contenido y protección contra spam. No se almacenan mensajes privados en una blockchain
pública (expondría metadatos, sería costoso y complicaría su eliminación): Bitcoin
inspira la mecánica sin escribir cada mensaje en su red. Para cifrado moderno se usan
bibliotecas criptográficas confiables (AES-256-GCM simétrico, criptografía de clave
pública para intercambio), no algoritmos inventados.

### Niveles de cifrado

| Nivel | Método |
|---|---|
| 1 | Binary — texto a código binario. |
| 2 | Hexadecimal — representación en caracteres hexadecimales. |
| 3 | Cipher — sustitución y cifrados clásicos que requieren pistas. |
| 4 | Public Key Cryptography — clave pública / clave privada. |
| 5 | Hash Secrets — coincidencias entre datos y hashes (SHA-256, Proof of Work) para verificar autenticidad. |

### C. Satoshi Protocol — el Easter egg mayor

A lo largo de la campaña existen **cinco fragmentos** — uno escondido en cada
uno de los cinco actos — de una transmisión que
nadie ha podido descifrar. Los jugadores deben encontrar los cinco fragmentos, descubrir
el método de cifrado, reconstruir la secuencia, encontrar la clave y descifrar el mensaje
final — que cambia la interpretación de toda la historia. Puede existir además un Easter
egg global que requiera la colaboración de jugadores de todo el mundo. La meta: secretos
que tarden días, semanas o meses en ser descifrados por la comunidad.

---

## 10. Elementos personales (INTOCABLES)

> Esta sección es parte permanente del diseño. No se elimina ni se "optimiza" fuera.

Entre las transmisiones ocultas de los desarrolladores existen dos transmisiones
especiales que se mantienen en el diseño tal como fueron concebidas:

- **MOTITA** — transmisión oculta especial (homenaje del creador a su perrita fallecida).
- **RIAMAR** — transmisión oculta especial (homenaje del creador a su hermana gemela).

Son parte del corazón del juego: easter eggs personales del creador escondidos en el
universo de BITCOIN PROTOCOL, al mismo nivel de permanencia que el Satoshi Protocol.

---

## 11. THE FINAL DESKTOP (final secreto)

Un secreto completamente separado del resto del juego. Nada de explosiones,
persecuciones ni música épica. Después de sobrevivir a todo, el jugador encuentra algo
inesperadamente familiar.

### La llegada — FINAL SEQUENCE: THE BITCOIN MOBILE (diseño de Juan, 2026-12-17)

Después de completar la misión final, el jugador cree que ya terminó. De repente
aparece el **BITCOIN MÓVIL**, en medio de una situación de peligro: el jugador tiene
que abordarlo y escapar. Es un cambio radical de género, ejecutado como el último acto
de una película — no como otro juego dentro del juego.

- **Segmento de conducción y batalla (3–5 minutos):** la cámara pasa a **tercera
  persona**; el jugador conduce el BITCOIN MÓVIL; vehículos del Banco Central lo
  persiguen; **se puede disparar mientras se conduce**; hay obstáculos, explosiones y
  rutas alternativas. El objetivo es sobrevivir y llegar al destino.
- **Atravesar la computadora:** durante la huida aparece una estructura gigantesca que
  parece una computadora o una interfaz física. El BITCOIN MÓVIL acelera, la pantalla
  se llena de código, datos y elementos digitales, el vehículo la atraviesa y…
  **silencio absoluto.** El jugador sale disparado y cae en un lugar completamente
  distinto.

### La escena

Un paisaje idéntico al fondo de escritorio clásico de Windows XP: la colina verde, el
cielo azul y las nubes.

No hay enemigos. No hay persecuciones. No hay alarmas. No hay Banco Central. Después de
una campaña entera bajo vigilancia total, el jugador está por primera vez en un lugar
sin objetivos obligatorios: puede simplemente caminar.

En medio de esa tranquilidad encuentra una computadora antigua con un escritorio
minimalista. En el escritorio hay un solo archivo:

**BONO** — Archivo desconocido · Encriptado
*(opcional: ARCHIVO PROTEGIDO — SHA-256 · ENCRYPTED DATA)*

### Condiciones

- Desbloqueable **solamente después de completar la campaña**.
- **No aparece en ningún tráiler ni material promocional.** Nada de esta secuencia se
  revela fuera del juego.
- El jugador debe creer que el juego terminó. Y entonces descubre que todavía quedaba
  un último secreto.
- **BONO es opcional:** el jugador ya ganó al llegar a este lugar. Tiene dos
  posibilidades: **Salir** — termina el juego y recibe su victoria — o **Abrir BONO** —
  comienza el rompecabezas criptográfico más complejo de toda la campaña, que exige
  combinar conocimientos y pistas encontrados durante la campaña (no es
  introducir una contraseña: es el último gran desafío intelectual). Nadie lo obliga a
  abrirlo; si siente curiosidad y lo resuelve, descubre el Easter egg personal.
- **El contraste es el diseño** y debe protegerse:

| Etapa | Sensación |
|---|---|
| BITCOIN MÓVIL | Adrenalina y caos |
| Atravesar la computadora | Sorpresa y desconcierto |
| Colina de Windows XP | Paz, nostalgia y curiosidad |

### El Easter egg — "El corazón de la cadena"

*(Diseño original de Sr. Stone, 2026-12-12, proveniente de Hash Rush.)*

Es una prueba bono **doble** de descifrado, el acto final "El corazón de la cadena".

- **Prueba I:** descifrar **PRWLWD → MOTITA** (cifrado César). Al resolverla, la foto de
  Motita se revela letra a letra: comienza muy pixelada, con tinte verde y scanlines
  como una computadora retro, y se va aclarando hasta verse nítida.
- **Prueba II:** descifrar **ULDPDU → RIAMAR** (cifrado César). Al resolverla, se
  revela igual la foto de Riamar junto a Juan de niños, con el mismo efecto de
  despixelado retro.
- **Al completar ambas:** se liberan las dos imágenes nítidas y aparece la carta de Juan
  Stone (en español e inglés), firmada por él, agradeciendo por jugar y explicando que
  Motita, su amada cachorrita fallecida, y Riamar, su querida hermana gemela, formaron
  gran parte de su infancia; la carta conecta guardar recuerdos en bloques de Bitcoin
  con guardarlos en el corazón.

**Las fotos originales** las envió Sr. Stone el 2026-12-12 y están embebidas en el build
de Hash Rush (archivos del proyecto en
`~/workspace/goals/ingreso-de-300-mes-ejecutado-por-jarvis/hidden_files/opengame/`);
deben recuperarse de ahí cuando se implemente, **sin sustituirlas por ninguna otra
imagen**.

### Relación con la §10

Este final secreto es el **hogar definitivo** de MOTITA y RIAMAR en BITCOIN PROTOCOL
(además de cualquier transmisión oculta menor). No se elimina ni se rediseña sin
instrucción expresa de Sr. Stone.

---

## 12. Dirección de arte

Referencias visuales enviadas por Sr. Stone (2026-12-16), guardadas en
`assets/referencias/`. Portada oficial aprobada: `assets/ui/portada-oficial.jpg`.

### (a) Línea principal — brutalismo financiero monumental

Es la referencia dominante (estilo *Control*, de Remedy): atrios de hormigón de
escala imposible, geometrías invertidas que desafían la gravedad, alfombras rojas
institucionales, luz fría cenital y vegetación reclamando el interior. La
arquitectura misma es el sistema: enorme, fría, diseñada para hacer sentir
pequeño al infiltrado. El edificio del Banco Central no es un escenario — es el
antagonista hecho espacio.

Referencias: `brutalismo-atrio-vegetacion.jpg`, `brutalismo-atrio-piramide-rojo.jpg`,
`brutalismo-geometria-invertida.jpg`, `brutalismo-atrio-control.jpg`,
`brutalismo-atrio-arbol-central.jpg`.

### (b) Capa de decadencia — el vientre podrido

Los niveles inferiores de la institución están sumergidos e inundados: tonos
verde-teal, moho, vegetación acuática y luz roja de emergencia. Es la casa
natural de **LA BÓVEDA DE LOS DEUDORES** (Nivel 1): lo que el poder monumental de arriba
esconde debajo.

Referencias: `decadencia-inundado-verde.jpg`, `decadencia-tunel-sumergido.jpg`.

### (c) La cara humana del poder

El senado clásico dorado y la mesa redonda de trajes bajo el globo terráqueo:
así se ven las salas donde el Banco Central decide. Ornamentación clásica,
simetría ritual y escala ceremonial — el poder que se presenta como orden
eterno.

Referencias: `poder-senado-clasico.jpg`, `poder-mesa-redonda-globo.jpg`.

### (d) Acento único — el naranja Bitcoin

El naranja/dorado Bitcoin es el **único color cálido** del juego, igual que en
la portada oficial: aparece sobre el gris-verde frío del hormigón y la
decadencia. Todo lo que brille naranja importa: el ₿, los nodos, el objetivo.

### (e) Referencia alterna — NO es dirección

Una referencia (la ciudad neón "Cypherion City", `alterna-ciudad-neon-cypherion.jpg`)
no encaja con la línea brutalista. Queda guardada como referencia alterna
**pendiente de decisión de Sr. Stone**; no forma parte de la dirección de arte
hasta que él diga lo contrario.

### (f) El lenguaje del casino — la piel mediática del régimen

La premisa de la §1B añade una capa visual que convive con las anteriores sin
sustituirlas: la **economía del gambling** se representa en **neón de casino
— verde y dorado —**, pero solo donde vive el régimen mediático: pantallas,
tickers de meme coins, anuncios de apuestas, terminales estatales de juego y
propaganda de la prohibición. Es luz de pantalla, plana y estridente, pegada
sobre el hormigón frío: **no cambia la paleta arquitectónica** (gris-verde
frío, naranja Bitcoin como único color cálido del mundo físico, §12d). El
contraste es el mensaje: el casino brilla en las pantallas; Bitcoin brilla
en lo físico y escondido.

Y una precisión de capa *(corrección de Sr. Stone, 2026-12-17, 18:54 AST)*:
este lenguaje es **sobre todo de las cinemáticas** — ahí el casino es
escenario completo (la sala de ciudadanos del Beat 0 de «BLOQUE CERO», §1,
y las cinemáticas de la historia). En el juego es **rastro, no escenario**:
una pantalla con tickers, un cartel, un documento sobre el hormigón;
ningún nivel adopta el casino como espacio de juego.

### (g) Señalética y gradiente de materiales (directivas de Sr. Stone, 2026-12-20)

**(i) La cara pública de la institución es CENTRAL BANK + CBDC:** la placa
del banco dice «Central Bank»; las banderas, estandartes y pantallas
llevan **CBDC** (y el motivo de los tres bloques dorados ascendentes de
«la Ascensión de la economía»). **Lo único con marca Bitcoin es LA
BÓVEDA** — la cámara donde el régimen acumula el bitcoin confiscado: su
puerta en la Zona J lleva el ₿ porque es la puerta de la bóveda. Esto es
señalética y marca, no la regla de paleta: el naranja Bitcoin sigue
siendo la única luz cálida y la señal de juego (§12d). Un punto queda
**ABIERTO** para la Etapa 5: qué pasa con el panel ₿ de la Zona F bajo
esta regla.

**(ii) El gradiente deterioro/lujo:** la decadencia de (b) vive en las
**zonas de tránsito y del pueblo** (donde circula la gente: muelle,
pasillos, ductos, anillo de mantenimiento — grime, humedad, desgaste);
**donde están ELLOS, todo es lujo y mantenimiento**: las zonas del poder
— el despacho del Banker en la Zona J, la Tesorería y la Esclusa en la
Zona K — son **mármol, imponentes, cuidadas como un banco central real:
tenebrosas, pero nunca arruinadas**. El contraste entre ambos mundos es
deliberado y es parte del lenguaje del juego. Directivas íntegras:
`DIRECTIVA-SENALETICA-CENTRAL-BANK-CBDC-2026-12-20.md` y
`DIRECTIVA-CONTRASTE-DETERIORO-Y-LUJO-2026-12-20.md`.

---

## 13. Arquitectura técnica

Motor: **Godot 4.x con GDScript**. Gratuito y de código abierto, con herramientas de
navegación para enemigos, interfaces interactivas y prototipado rápido, sin costos de
licencia por éxito comercial. Para el primer prototipo: gráficos 3D sencillos — no se
necesitan modelos cinematográficos para demostrar que el juego funciona.

Sistemas independientes (el código del enemigo no se mezcla con el de las computadoras):

- **Controlador principal de la partida**
- **Player Controller** — movimiento y cámara.
- **Enemy AI** — percepción y persecución.
- **Computer System** — hackeo y temporizadores.
- **EMP System** — herramientas y cargas.
- **Sound Manager** — ruido y alertas.
- **Puzzle Manager** — desafíos criptográficos.
- **Threat Director** — adaptación del enemigo.
- **Level Manager** — objetivos y progresión.

### Controles iniciales

| Tecla | Acción |
|---|---|
| W, A, S, D (y flechas) | Movimiento |
| Mouse | Cámara |
| Shift | Correr |
| Ctrl | Agacharse |
| **Espacio** | **Brincar** (decisión 2026-12-20; en mando: **✕** PlayStation / **A** Xbox) |
| E | Interactuar (en mando: **□** PlayStation / **X** Xbox — separado del brinco por decisión de Sr. Stone, 2026-12-20) |
| F | Utilizar EMP |
| Tab | Inventario |
| Esc | Pausa |

### Qué NO se desarrolla todavía

El cooperativo en red (diseñado en §7; se construye tras el núcleo en
solitario), los 21 niveles completos, la cinemática de apertura producida,
sistema avanzado de
progresión, gran cantidad de personajes, gráficos de calidad cinematográfica,
inteligencia artificial predictiva extremadamente sofisticada. Primero hay que demostrar
que el Banco Central puede perseguirte de manera convincente mientras intentas completar
las computadoras.

### Primer entregable jugable: Vertical Slice — LA BÓVEDA DE LOS DEUDORES

*(Nota de armonización, 2026-12-20: esta especificación es histórica — el
slice ya creció. El Bloque 001 actual tiene **cinco computadoras** (§3B),
**ningún dron** (§3E), **tercera persona oficial** y las 12 zonas A–L
construidas; el texto de abajo se conserva como el registro del primer
entregable.)*

Un nivel funcional de ~10–15 minutos que demuestre todas las mecánicas esenciales:
1 mapa industrial, 3 computadoras, 2 drones, 2 cargas EMP, Banco Central con IA de
persecución, sistema de sonido y detección, 1 rompecabezas criptográfico y puerta de
escape con código final. Zonas: A — Entrance (tutorial), B — Server Room (1ª
computadora), C — Maintenance (1er dron y herramientas), D — Network Room (2ª
computadora), E — Security Wing (antagonista físico), F — Core Terminal (3ª computadora),
G — Exit (rompecabezas final y extracción).

**Criterios de aceptación del prototipo (13):** el jugador puede moverse en primera
persona; puede esconderse y salir de escondites; el Banco Central patrulla y detecta por
visión; escucha e investiga sonidos; persigue y pierde el rastro de forma justa; los
drones detectan y persiguen; el EMP desactiva drones por tiempo limitado; las
computadoras inician y completan hackeos; las computadoras explotan al agotarse el
temporizador; el sistema registra los tres nodos completados; el código final puede
resolverse; la puerta de extracción se abre al completar el objetivo; el jugador puede
morir, reiniciar y completar el nivel.

### Reglas creativas finales

1. No convertir el juego en propaganda financiera.
2. No hacer de los rompecabezas tareas aburridas de programación: deben generar tensión
   y satisfacción.
3. No hacer trampas con la IA: el jugador debe poder aprender las reglas del enemigo y
   superarlo.

**La característica que vende BITCOIN PROTOCOL no es Bitcoin: es el antagonista.** Un
enemigo que controla digitalmente el escenario mientras físicamente te persigue, aprende
tus hábitos y modifica sus estrategias puede convertirse en la identidad del juego.
Bitcoin aporta la temática, la filosofía y la identidad visual; la supervivencia es lo
que hará que la gente quiera jugarlo.
