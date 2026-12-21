# BITCOIN PROTOCOL — AAA GAMEPLAY MECHANICS BIBLE

**Fecha:** 2026-12-20 · **Naturaleza:** documento de ESTUDIO y referencia. No es
código, no es producción y no cambia ningún diseño vigente: cuando algo de esta
Biblia contradiga al `GDD.md` o a una decisión registrada de Sr. Stone, manda el
GDD y la decisión, y la contradicción se lista en §7 en vez de resolverse aquí.

**Origen:** propuesta de la guía de Sr. Stone (2026-12-20) — estudiar los mejores
juegos por especialidad y extraer lo mejor de cada uno — adoptada con el
contraste de siempre: cada referente se mapea sobre lo que BITCOIN PROTOCOL ya
es (GDD armonizado, `CATALOGO-MECANICAS-DBD-2026-12-19.md`,
`ESTUDIO-DBD-NUMEROS-Y-SISTEMAS-2026-12-19.md`,
`EVALUACION-NIVEL-ELITE-2026-12-20.md` y el plan de cierre de brechas aprobado).

**Regla de honestidad (la de la evaluación, que aquí también manda):** cada
afirmación distingue **DISEÑADO** (en papel y aprobado), **CONSTRUIDO** (en
`main`, con prueba en la suite) y **PUBLICADO** (en la versión web viva). El
papel no cuenta como construido.

---

## 1. LOS PILARES DEL PROYECTO Y LA ARQUITECTURA DE LA GUÍA

Los tres pilares vigentes (GDD §1) no se tocan: **Supervivencia**,
**Criptografía** y **Persecución inteligente**. El protagonista no es un
soldado: su primera opción es siempre el sigilo, ninguna arma puede eliminar
permanentemente al Banco Central, y el Banco nunca conoce mágicamente la
posición del jugador.

La guía propuso organizar el gameplay en ocho pilares (Combat / Movement /
Stealth / Cryptographic / Threat Intelligence / Environmental Physics / Boss &
Encounter / Progression). En este proyecto esa arquitectura **ya existe con
otros nombres** y se mapea así — la Biblia no crea una estructura paralela:

| Pilar de la guía | Su casa en BITCOIN PROTOCOL |
|---|---|
| Combat System | §3J del GDD (arsenal) + constantes universales de ataque |
| Movement System | §3A del GDD + guía de locomoción AAA adoptada (plan interno del Paso 4) |
| Stealth System | §3A/§3F/§3G del GDD (sigilo, sonido, escondites) |
| Cryptographic System | §3B/§3C/§3H del GDD (computadoras, Sistema de Descripción, código final) |
| Threat Intelligence | Threat Director + percepción unificada (§3D) |
| Environmental Physics | Interacciones del escenario (racks, trampas, sensores, cadenas) — acotado, ver §7 |
| Boss & Encounter Design | LOS 7 y sus tramos (§3K); el encuentro cierra cada tramo |
| Progression System | Progresión por arsenal, hallazgos e información (§5) — sin árbol de habilidades, ver §7 |

Y las tres etapas de la guía (I. Fundación · II. Gameplay · III. Calidad AAA)
se mapean sobre el **orden de producción vigente**, que es el que manda: las
cinco etapas del Bloque 001 (mapa → Banker → jugador → hallazgos → aspecto
final) y, encima, los seis pasos del plan de cierre de brechas aprobado el
2026-12-20 (1 coherencia y sistemas · 2 retroalimentación · 3 audio real ·
4 cuerpos y animación · 5 aspecto final · 6 cooperativo). Nada de esta Biblia
reordena ese plan.

---

## 2. EL PRINCIPIO DE MOMENTOS (dictado de Sr. Stone, 2026-12-20)

> «De alguna manera en el futuro debemos de tener en alguna parte del juego
> algunas de estas mecánicas, no tienen que ser mecánicas constantes de todo
> el juego pero que tenga sus momentos» — Sr. Stone, 2026-12-20, 20:00 AST.

**La regla:** no toda mecánica de esta Biblia es un sistema de todo el juego.
Cada mecánica se clasifica en una de tres clases, y la clase decide cuánto se
construye y dónde vive:

- **SISTEMA CONSTANTE** — está en todo el juego, todo el tiempo (la percepción
  unificada, el sonido como canal, la escasez). Se construye una vez, con
  pruebas, y se hereda por bloque.
- **MECÁNICA DE MOMENTO** — existe para brillar en su momento: un bloque, un
  tramo, un encuentro, un solo uso. No se generaliza «por si acaso»; se
  construye acotada y se juzga en su escena. Ejemplos vivos ya dictados: **la
  bala dorada** (un hallazgo, un disparo, 7 segundos de ceguera al killer —
  2026-12-20) y **la cadena de derribo de drones** del tramo del Watcher
  (chispas → daño progresivo → fallo mecánico → caída, según
  `REFERENCIA-COMBATE-DRONES-2026-12-20.md`).
- **REFERENCIA DE SENSACIÓN** — no se construye como sistema: alimenta cómo se
  *siente* algo que ya existe (el peso de un impacto, la fluidez de una
  transición). Se estudia, se extrae el gesto y se aplica sobre lo nuestro.

La clasificación completa está en §6. Y los **momentos entre bloques** (§3)
son el hogar estructural donde varias mecánicas de momento viven por diseño.

---

## 3. LOS MOMENTOS ENTRE BLOQUES (principio dictado por Sr. Stone, 2026-12-20, 20:02 AST)

**El principio dictado:** entre bloque y bloque existe un **momento diseñado
de transición** — ni un corte seco ni un nivel completo — que regula el ritmo
de la campaña: **llegar al siguiente bloque no debe sentirse ni tan rápido ni
tan largo.**

Este principio **generaliza** una idea que Sr. Stone ya había registrado el
mismo día para un solo caso: el tramo de llegada previo al Bloque 001
(`DECISION-AGUA-Y-LLEGADA-BLOQUE-001-2026-12-20.md`) — «prácticamente es como
el bloque cero, pero realmente no es un nivel: es lo que vas a hacer para
llegar a ese primer nivel». Lo que hoy se dicta es que esa figura no es una
excepción del primer bloque: **es la costura estándar entre todos los
bloques de la campaña.**

**Notas de trabajo** *(interpretaciones de Jarvis a partir del dictado, NO
dictado literal; Sr. Stone las corrige cuando diseñe cada momento)*:

- **No son bloques:** no tienen killer propio ni cuota de computadoras; no
  compiten con los 21 bloques ni alteran la cadena campaña = cooperativo.
- **Cargan atmósfera, historia y preparación:** son el sitio natural de la
  llegada (el agua vive en el camino, no en el banco — decisión del mismo
  día), de la información que el siguiente bloque va a exigir y del respiro
  medido entre dos presiones.
- **Miss Bunny es su anfitriona natural:** ella es el umbral en la salida y
  en la entrada de cada bloque (registro `MISS-BUNNY-ENTRADA-Y-SALIDA`), así
  que el momento entre bloques ocurre en su territorio: se sale por su
  puerta y se llega a su recepción.
- **Misión 01 «Infiltration» es la candidata registrada** para dar contenido
  a la llegada al Bloque 001 (propuesta de la guía registrada «para luego» el
  2026-12-20); sus conflictos abiertos (combate primero contra sigilo
  primero; guardias humanos contra la ley de escala) se deciden cuando Sr.
  Stone diseñe ese momento, no antes.
- **La duración se diseña bloque a bloque:** no hay una cifra única; cada
  momento se mide contra su función (qué prepara, qué cuenta, cuánto respiro
  debe la campaña en ese punto).

**Clasificación dentro del principio de momentos:** los momentos entre
bloques son **el hogar estructural de las mecánicas de momento** — el lugar
de la campaña donde una mecánica puede existir una sola vez, con todo su
peso, sin convertirse en sistema: una llegada inundada, una recepción, una
persecución de tránsito, una herramienta que solo existe ahí. Cuando una
mecánica de esta Biblia no tenga casa constante, su primera candidata a casa
es un momento entre bloques.

**Relación con «BLOQUE CERO»:** la pregunta registrada en la decisión de
llegada sigue abierta — si el momento de llegada al 001 absorbe la
cinemática de apertura, la acompaña o va aparte, lo decide Sr. Stone cuando
lo diseñe. Este principio no la resuelve.

---

## 4. LAS 15 CATEGORÍAS DE LA GUÍA

Para cada categoría: cómo funciona la mecánica en el referente (concreto),
qué transfiere, qué no transfiere y por qué, a qué momento pertenece y un
criterio de prueba verificable.

### 4.1 Disparos y combate con armas — The Last of Us Part II

**Cómo funciona allí:** las armas pesan (retroceso, dispersión, tiempo de
apuntado), cada impacto tiene reacción física (el enemigo se tambalea, cae,
grita información a los suyos), y la cadena apuntar–disparar–recargar–cubrirse
no se interrumpe: recargar es una ventana de vulnerabilidad que el enemigo
castiga, y el combate se lee por sonido tanto como por vista.

**Qué transfiere:** la gramática del feedback de disparo — chispa, reacción,
consecuencia legible sin interfaz — y el precio legible de cada arma. Ya es
nuestra en diseño: cada arma tiene identidad sonora propia (regla del
arsenal), la PEACEMAKER paga su potencia con ruido extremo que el Director
registra, y los usos del arma sobre el mundo dictados el 2026-12-20
(disparar a cámaras, romper cadenas, detonar trampas de monedas) son verbos
de esta gramática.

**Qué no transfiere:** el tiroteo sostenido como bucle central ni los
enfrentamientos contra humanos armados. El protagonista no es un soldado
(GDD §1), el combate es una alternativa y nunca el núcleo (regla 5 del
arsenal), y no existen enemigos humanos de relleno (ley de escala: cada
enemigo tiene nombre y función o no entra).

**Su momento:** sistema constante (el arsenal vive toda la campaña) cuyo
*uso* es de momento: cada disparo es un evento caro y raro, no el verbo por
defecto.

**Criterio de prueba:** se considera logrado cuando un disparo cualquiera se
puede auditar sin interfaz: el evento de ruido se propagó por zonas, el
Director registró el uso del arma, el estado del blanco cambió de forma
visible, y la telemetría lo cuenta — y cuando la PEACEMAKER incapacita a un
secuaz a ≤12 m y jamás al Banco Central.

### 4.2 Movimiento y animaciones corporales — Red Dead Redemption 2

**Cómo funciona allí:** el cuerpo tiene inercia y peso; cada interacción con
el mundo es una animación contextual (abrir, recoger, apoyarse), las
transiciones entre estados se mezclan con anticipación, y el estado del
personaje se lee en su postura antes que en cualquier indicador.

**Qué transfiere:** el principio rector del Paso 4 del plan — **cada estado
del sistema se lee en el cuerpo** — y su lista de verbos: caminar, correr,
agacharse, brincar, esconderse y la animación de conectar la laptop en cada
terminal (ya diseñada en el GDD §3B). La guía de locomoción AAA adoptada
(fases 0–10) es el plan interno; la base de animación abierta (Quaternius,
CC0) ya está importada y probada sobre el esqueleto base único.

**Qué no transfiere:** la lentitud deliberada de RDR2 (su latencia de
entrada es una elección de tono que aquí rompería las cifras medidas de
persecución: jugador 2,6/4,0/1,1 m/s contra killer de tramo 4,4 m/s), ni su
densidad contextual de mundo abierto. Nuestro presupuesto es un portátil de
gama de entrada actual a 1080p/60.

**Su momento:** Paso 4 del plan (cuerpos y animación), empezando por JUAN
STONE; la decisión de ruta (captura de movimiento o trabajo artesanal sobre
referencias abiertas, con costos) es de Sr. Stone en ese paso.

**Criterio de prueba:** el de aceptación del Paso 4 — cada verbo del jugador
y del killer se lee en el cuerpo, sin telemetría ni etiquetas, y Sr. Stone lo
juega y lo aprueba.

### 4.3 Movilidad y desplazamiento — Marvel's Spider-Man 2

**Cómo funciona allí:** el desplazamiento es un flujo continuo — balanceo,
carrera, pared y vuelo se encadenan sin costuras, con curvas de aceleración
que dan sensación de control permanente; el jugador nunca «espera» a la
animación.

**Qué transfiere:** la fluidez de las transiciones como vara de calidad para
nuestros verbos de ruta: el salto de ventana con su presupuesto anti-abuso
(3 saltos → sellado 30 s), los conductos, las puertas de persecución y el
brinco libre (decisión del 2026-12-20, con su refinamiento en cola: tiempo
coyote, registro anticipado y altura variable). En una persecución, la ruta
debe fluir como en el referente aunque la velocidad sea otra.

**Qué no transfiere:** el traversal aéreo ni el parkour (carrera por paredes
y deslizamiento agachado quedaron listados como conflicto abierto en el
contraste de la guía, sin resolver). Nuestro mundo es un interior bancario;
la **verticalidad es la novedad diseñada del Bloque 004 — THE ASCENT**
(pozos de ascensores, escaleras y ventanas como rutas de loop), no un sistema
de todos los bloques.

**Su momento:** pulido constante de transiciones; la verticalidad, en el 004.

**Criterio de prueba:** se considera logrado cuando una persecución completa
por ventanas, conductos y puertas no contiene ni una detención que no sea un
coste diseñado (forzar una puerta 3 s es coste; quedarse enganchado en un
vano es fricción y es defecto).

### 4.4 Sigilo e infiltración — Metal Gear Solid V: The Phantom Pain

**Cómo funciona allí:** los enemigos investigan sonidos y estados de alerta
escalonados, las distracciones son herramientas físicas (cargadores vacíos,
señuelos), toda base se infiltra por varias rutas, y el enemigo **se adapta**
a tus hábitos (cascos si abusas del disparo a la cabeza, visión nocturna si
operas de noche).

**Qué transfiere:** ya es en gran parte nuestra arquitectura: el Banco
investiga ruidos propagados por zonas con coberturas acústicas, el Threat
Director aprende hábitos (escondites, rutas, orden de hackeo) como la
adaptación de MGSV — con nuestros topes: nunca contrarresta todo a la vez y
nunca gana automáticamente — y la topología del mapa garantiza ≥2 rutas por
objetivo. La distracción como verbo también: el disparo-señuelo (el ruido
nace donde impacta, no donde está el jugador) es diseño derivado registrado.

**Qué no transfiere:** el mundo abierto ni el sistema de derribos sobre
guardias humanos (no hay humanos de relleno), ni el marcado de enemigos a
través de paredes — las auras de posición son el conflicto **C-2** del
catálogo DbD: aquí solo se lee ESTADO, nunca posición (los terminales del
Ledger informan estados de zona; jamás dónde está nadie).

**Su momento:** sistema constante; es el bucle central del juego.

**Criterio de prueba:** todo objetivo del Bloque 001 es alcanzable por al
menos dos rutas independientes, y toda detección del Banco se puede rastrear
en telemetría hasta un canal justo declarado (visión, sonido, sensor, o
cámara solo donde es funcional: tramos del Watcher y del Technocrat).

### 4.5 Libertad de interacción — Dishonored 2

**Cómo funciona allí:** el immersive sim — cada objetivo admite varias
soluciones encadenando sistemas (el entorno es arma, las rutas se solapan,
los poderes se combinan) y el mundo registra el estilo del jugador.

**Qué transfiere:** la filosofía, acotada a nuestros sistemas: que cada
barrera tenga más de un verbo con costes distintos. Ya ocurre en diseño:
un sensor de suelo se desarma agachado (lento y silencioso), se apaga con
EMP (una carga) o se rompe de un disparo (ruido extremo); el tercer estilo
de persecución del Protocol Loop es el escape ambiental (luces, maquinaria,
compuertas). Los espacios opcionales con hallazgos son la otra cara de esta
libertad.

**Qué no transfiere:** el abanico de poderes sobrenaturales — nuestras
herramientas son tecnología diegética (EMP, FLIPPER) — ni un sistema de
caos/moralidad, que no está diseñado. Las transformaciones mecánicas a
escala de nivel (la mansión relojera) no son sistema: como mucho, mecánica
de momento en un bloque puntual, y solo si Sr. Stone la diseña.

**Su momento:** filosofía constante; los set-pieces sistémicos, de momento.

**Criterio de prueba:** para cada sistema de cierre del juego (puertas,
cadenas, sensores, trampas) existen al menos dos verbos distintos de
derrotarlo, con costes diferentes y verificables en la suite o en pasada
real.

### 4.6 Inteligencia artificial de persecución — Alien: Isolation

**Cómo funciona allí:** dos cerebros — un Director que conoce la posición
del jugador y administra la tensión (su «menace gauge») y un alien corporal
que solo sabe lo que sus sentidos detectan, con comportamientos de búsqueda
que se desbloquean con el tiempo. El cuerpo nunca hace trampa; el Director
solo acerca la amenaza, nunca la regala.

**Qué transfiere:** es **ya nuestra base construida** — ver §5. La
percepción unificada y justa (`Perception.check()`, una sola función de
visión para todos los enemigos, exposición gradual por postura, alertas que
entregan eventos y nunca posiciones) es la arquitectura de Isolation
trasladada, y la evaluación de élite la calificó A LA ALTURA.

**Qué no transfiere — y es una calibración declarada:** el Director de
Isolation *sí* orienta al cuerpo hacia la zona aproximada del jugador;
nuestro Threat Director **no**: el Banco solo recibe eventos de canales
justos. Adoptamos la arquitectura de dos capas, no la muleta de las pistas
de posición. Tampoco transfiere el teletransporte entre bastidores: nuestro
killer se mueve por el mundo o no está.

**Su momento:** sistema constante de toda la campaña; cada tramo de killer
lo afina (el Banker en el 001 es su primera encarnación).

**Criterio de prueba:** el de la evaluación — el 100 % de las investigaciones
y persecuciones nacen de un evento justo registrado en telemetría, y la
duración de la persecución se mantiene en su banda de aceptación medida
(8–45 s) bajo la sonda oficial.

**Referencias verificadas:** el análisis de la IA del alien (AI and Games)
en https://www.gamedeveloper.com/design/revisiting-the-ai-of-alien-isolation
y el desglose técnico en
https://gamedev.intelligentartifact.com/posts/alien-isolation-perfect-organism-ai/

### 4.7 Combate cuerpo a cuerpo — Batman: Arkham Knight

**Cómo funciona allí:** combate de flujo libre — contraataques telegrafiados,
esquivas, encadenamiento de golpes — donde la legibilidad del ataque enemigo
(los avisos, las ventanas) es lo que hace justo el sistema.

**Qué transfiere:** **solo la sensación, y del lado del defensor.** La
lección de Arkham que aquí vive es la telegrafía: nuestro ataque universal
del killer (constantes adoptadas de DbD) distingue toque rápido y embestida
comprometida — velocidad ×1,5, ventana de 0,5 s, impacto resuelto contra la
posición real — precisamente para que la embestida **se pueda esquivar**
rompiendo la distancia, con recuperaciones de 2,7/1,5 s que son la ventana
del jugador. El jugador «contesta» con ruta, rack y puerta, no con puños.

**Qué no transfiere:** un sistema de pelea del jugador. **No existe, no está
diseñado y no está aprobado:** ni combos, ni contraataques, ni derribos. El
protagonista no es un combatiente (GDD §1) y el cuchillo dictado el
2026-12-20 es la herramienta de las trampas de monedas, no un arma de
combate. Esta categoría queda clasificada como REFERENCIA DE SENSACIÓN y su
conflicto con cualquier lectura de «sistema de combate» se lista en §7.

**Su momento:** la animación del ataque del Banker (Paso 4) y el pulido de
feedback (Paso 2).

**Criterio de prueba:** un jugador que ve venir la embestida la esquiva por
reacción en la pasada de prueba — la sonda de escape y los casos de la suite
de afinado de persecución lo verifican hoy en números; falta su lectura en
el cuerpo, que es del Paso 4.

### 4.8 Combate pesado y sensación de impacto — God of War Ragnarök

**Cómo funciona allí:** cada arma es una identidad (el hacha que vuelve, la
cadena que arrastra), el impacto se construye por capas (sonido, partículas,
cámara, reacción del enemigo) y las habilidades especiales coronan
encuentros diseñados alrededor del arma.

**Qué transfiere:** la identidad de arma como principio — LA HALVIN-GUN es
nuestra arma-identidad (la única fabricable, con su sistema de carga y su
cadena de ≤3 objetivos) — y la construcción del impacto por capas para dos
momentos concretos: los golpes del Banker sobre el jugador (cuyo lado
mecánico ya existe: impulso del golpeado +50 % durante 1,8 s) y la cadena de
derribo de drones del tramo del Watcher.

**Qué no transfiere:** combos, habilidades especiales ni estructura de
jefes-espectáculo. La escala manda: presupuesto de hardware de entrada y ley
de escala (cada enemigo con nombre y función); el espectáculo aquí es la
tensión, no la pirotecnia.

**Su momento:** referencia de sensación constante; su escena es el tramo
del Watcher y los encuentros de tramo.

**Criterio de prueba:** cada arma se distingue a ciegas por su sonido
(identidad sonora del arsenal) y el disparo cargado de la HALVIN-GUN se lee
en pantalla y sonido sin etiquetas de texto.

### 4.9 IA social y comportamiento de NPC — Hitman: World of Assassination

**Cómo funciona allí:** NPC con rutinas, estados de sospecha legibles,
testigos y «enforcers», y oportunidades ambientales que nacen de observar la
rutina: la información social es el sistema.

**Qué transfiere:** la legibilidad de la rutina y del estado. Nuestros NPC
son pocos y con nombre (ley de escala): los killers y Miss Bunny. Del
referente se toma que la patrulla del Banker se pueda *aprender* mirándola,
que sus estados (Vigilancia / Sospecha / Búsqueda / Persecución /
Contención) se comuniquen por imagen y sonido y no por etiquetas (tarea del
Paso 2), y que la presentación en persona del Banker (Opción A aprobada:
~42 s en el Archivo, sin combate) es exactamente una rutina hecha visible.
Miss Bunny es el ancla social del umbral: su recepción enseña, entre el
coqueteo, los datos accionables del bloque.

**Qué no transfiere:** disfraces, multitudes y sigilo social entre civiles.
La instalación es un mundo sellado de figuras con nombre; no hay población
que simular ni presupuesto para ella.

**Su momento:** Bloque 001 (presentación del Banker y recepción de Miss
Bunny, Paso 4) y el dominio de cada killer en su tramo.

**Criterio de prueba:** un jugador puede anticipar la siguiente pierna de la
patrulla del Banker solo observándola, y la recepción de Miss Bunny le deja
los dos datos accionables del bloque (la evaluación §2 los fija: «se escucha
el dinero» y «el corredor chapotea»).

### 4.10 Destrucción del entorno — Control

**Cómo funciona allí:** el entorno se rompe de verdad — escombros, objetos
que vuelan, la oficina destruida como registro del combate — y la
telequinesis convierte cualquier resto en arma.

**Qué transfiere:** la destrucción **como mecánica de momento, nunca como
sistema total**: la estantería que cae cancela el ataque en curso del killer
(ya construido), las cadenas y cámaras que se rompen de un disparo
(dictadas el 2026-12-20), y la caída del dron con fragmentos físicos en el
tramo del Watcher. En Control la destrucción es el clima; aquí es un verbo
con función.

**Qué no transfiere:** la destrucción sistémica universal ni la
telequinesis: fuera del presupuesto de rendimiento (gama de entrada,
1080p/60, VRAM ≤5,5 GB) y fuera de la ficción (el protagonista no tiene
poderes).

**Su momento:** momentos puntuales por bloque; las estanterías, constante
menor.

**Criterio de prueba:** todo elemento destructible del juego declara una
función jugable (cancelar, abrir, distraer, dañar) antes de construirse;
destrucción sin función no entra.

### 4.11 Física e interacción sistémica — Zelda: Tears of the Kingdom

**Cómo funciona allí:** los objetos reaccionan entre sí con reglas
consistentes (fuego, electricidad, construcción libre) y el jugador resuelve
problemas combinando sistemas que los diseñadores no guionizaron uno a uno:
la creatividad es el sistema.

**Qué transfiere:** la aspiración, a nuestra escala: que los sistemas
construidos **compongan** entre sí. Ya componen en lo esencial — el ruido
alimenta la percepción, el EMP apaga sensores y drones, la estantería
cancela el ataque, la explosión de una terminal revela una zona — y la
gramática de hallazgos (cada pieza cuesta una decisión distinta) es
pensamiento sistémico aplicado a la exploración.

**Qué no transfiere:** un sistema físico total de construcción y materiales.
Está fuera de presupuesto y fuera de género; queda listado como calibración
en §7, no como plan.

**Su momento:** aspiración constante y acotada; nunca un proyecto dentro
del proyecto.

**Criterio de prueba:** la matriz de interacciones declaradas (sonido↔IA,
EMP↔sensores/drones, estantería↔ataque, trampa↔cuchillo, disparo↔mundo)
funciona y está cubierta por la suite; ninguna interacción sistémica nueva
se anuncia sin su prueba.

### 4.12 Diseño de acertijos — Portal 2

**Cómo funciona allí:** un currículo disfrazado de juego — cada cámara
enseña un verbo, lo combina con el anterior y lo examina — de modo que la
solución se *descubre* y nunca se dicta; el fracaso enseña, no castiga.

**Qué transfiere:** ya es nuestra gramática declarada — **enseñar una vez y
respetar siempre**: el Sistema de Descripción da a cada terminal del 001 un
tipo de desafío distinto y una pista, y la contraseña maestra solo se deriva
con las cinco (inteligencia bajo persecución); la lógica de escondites usa
una única gramática de señal aprendida una vez; la recepción de Miss Bunny
hace de tutorial encubierto. La dificultad crece por pasos, tiempo y
complejidad lógica, no por velocidad de tecleo (GDD §3C).

**Qué no transfiere:** la cámara de pruebas aislada. Nuestros acertijos
ocurren **bajo persecución** y son interrumpibles por diseño: el progreso se
conserva al desconectar y el temporizador (30 s por intento) se reinicia al
reconectar; fallar el rompecabezas y dejar explotar la computadora son
errores distintos con penalizaciones distintas.

**Su momento:** sistema constante; cada bloque rota su tipo de desafío
dominante según el diseño de campaña.

**Criterio de prueba:** un jugador nuevo completa la primera terminal sin
ayuda externa, y sus intentos fallidos lo son por interrupción o por
agotamiento del temporizador — nunca por no haber entendido el verbo.

### 4.13 Desmembramiento y daño localizado — Dead Space Remake

**Cómo funciona allí:** el daño por extremidades cambia el comportamiento
del enemigo (cortar la pierna lo hace arrastrarse), el deterioro visual es
progresivo y cada impacto se lee en el cuerpo: el feedback *es* la
información de combate.

**Qué transfiere:** la lógica de daño progresivo con cambio de capacidad —
aplicada donde sí puede aplicarse: **los drones del tramo del Watcher**
(cadena de la referencia registrada: impacto con chispas → pérdida de
piezas, estabilidad y capacidad de ataque → fallo mecánico con humo y
pérdida de altitud → derribo con fragmentos), con variedad por clase (Scout
frágil, Hunter de combate, Guardian blindado) y puntos débiles y
componentes destructibles.

**Qué no transfiere:** el daño localizado sobre los killers. El Banco
Central no puede ser dañado ni eliminado por ninguna arma (regla 7 del
arsenal); la única excepción dictada es de momento y no letal: **la bala
dorada ciega al killer 7 segundos** (solo la vista; el oído queda — amenaza
justa). Tampoco transfiere el gore como identidad: la mezcla tonal del
proyecto (zombie + DbD + cyberpunk, lo más sano de cada una) no lo pide.

**Su momento:** el tramo del Watcher (004–006); la bala dorada, en el 001.

**Criterio de prueba:** cada estado de daño del dron se ve en su cuerpo y
cambia su capacidad en ese estado (vuela peor, ataca menos, cae), verificado
en el tramo cuando entre en producción, contra la referencia registrada.

### 4.14 Gestión de recursos y supervivencia — Resident Evil 2 Remake

**Cómo funciona allí:** la escasez administra el miedo — munición contada,
inventario que obliga a elegir, salas que se marcan como registradas — y
cada decisión de gastar es una decisión de riesgo.

**Qué transfiere:** ya es nuestra economía construida: la PEACEMAKER entra
al Bloque 001 con **2 cartuchos y 0 de reserva** (decisión de Sr. Stone), los
cartuchos extra (≤4) son hallazgos, el EMP lleva 2 cargas con enfriamiento
de 12 s, el FLIPPER se usa una vez cada dos bloques, el combustible de la
HALVIN-GUN es basura procesada del propio nivel (SCRAP FUEL), la salud son
3 estados sin barra y se guarda solo entre bloques.

**Qué no transfiere:** la gestión de inventario como rejilla espacial —
nuestra rueda de arsenal y el inventario criptográfico son deliberadamente
más ligeros — ni la escasez como castigo de guardado: guardar entre bloques
ya es la regla y no se raciona más.

**Su momento:** sistema constante de toda la campaña.

**Criterio de prueba:** el Bloque 001 se completa gastando todos los
recursos y también sin gastar ninguno (en solitario siempre completable:
los recursos compran margen, no paso), verificable por las rutas de la
suite.

### 4.15 Cinemáticas interactivas y secuencias de acción — Uncharted 4

**Cómo funciona allí:** el escenario se transforma durante la acción, la
exploración y el combate se cosen sin cortes, y los grandes momentos son
jugables, no solo mirados.

**Qué transfiere:** la costura, no el espectáculo: la cinemática de
apertura «BLOQUE CERO» (diseñada, ~34 planos, saltable tras la primera
visualización completa), la presentación en persona del Banker como
secuencia guionizada dentro del mundo, los umbrales de Miss Bunny en cada
bloque y — la pieza estructural — **los momentos entre bloques** (§3) como
el dispositivo de ritmo de la campaña.

**Qué no transfiere:** el set-piece espectacular como constante ni el cine
con botones: presupuesto de entrada y género de sigilo lo prohíben; aquí lo
cinematográfico vive en los umbrales y en las presentaciones, no en cada
sala.

**Su momento:** los umbrales — apertura, presentaciones y momentos entre
bloques.

**Criterio de prueba:** ninguna entrada o salida de bloque es un corte
seco: cada una pasa por su momento o presentación diseñados, y BLOQUE CERO
se puede saltar solo tras haberse visto entera una vez, como manda su
diseño.

---

## 5. LA TABLA ESPECÍFICA DEL JUEGO (los referentes de la guía para este concepto)

| Referente | Qué se aprovecha | Qué no / calibración | Su momento · Criterio |
|---|---|---|---|
| **Pragmata** — hackeo bajo presión | El hackeo y la acción comparten los mismos segundos: en Pragmata se resuelve la rejilla de hackeo mientras el combate sigue, y el enemigo hackeado queda OPEN y recibe mucho más daño. Nuestra versión es de sigilo: el hackeo ocurre bajo persecución, en sesiones cortas interrumpibles — te acercas, conectas, avanzas, huyes, vuelves — y el progreso se conserva. | No hay doble control simultáneo (dos personajes a la vez) ni el hackeo como llave de daño en combate: nuestras terminales son el objetivo, no un multiplicador. | Constante (es el pilar Criptografía). **Criterio:** una terminal se puede completar en ≥2 sesiones interrumpidas mientras el Banco investiga el ruido de la primera. |
| **Alien: Isolation** — sonido y persecución | Tratado a fondo en §4.6 y §4.12 del sonido: el modelo de propagación por zonas con coberturas acústicas es nuestro y es más fino que el de la mayoría de juegos comerciales (evaluación §12: modelo A LA ALTURA). | El material sonoro hoy es procedural; la referencia manda en el Paso 3 (audio real). | Constante. **Criterio:** el de aceptación del Paso 3 — la pasada de sigilo se entiende con los ojos cerrados. |
| **Sekiro** — jefes: patrones y ventanas | El encuentro de cada killer de tramo como examen de aprendizaje: patrones legibles, ventanas de castigo (nuestras recuperaciones de 2,7/1,5 s), y progreso por lectura, no por estadísticas. El encuentro del Banker cierra su tramo en el Bloque 003 por diseño. | No hay sistema de parada/desvío ni duelo de posturas: no existe combate cuerpo a cuerpo del jugador (§4.7). La «ventana» aquí es de ruta y de herramientas. | Momento: el encuentro que cierra cada tramo (001–003 Banker, y así por tramo). **Criterio:** el encuentro se supera aprendiendo las señales; la telemetría de intentos muestra la curva de aprendizaje cuando esté construido. |
| **Escape from Tarkov** — componentes de armas | La arma como suma de componentes con identidad: LA HALVIN-GUN se fabrica con **5 componentes en vigor** (Bobina, Placa, Estructura, Cables y conectores, Piezas industriales), cada uno un hallazgo con su coste. | Sin la profundidad de armero ni balística realista de Tarkov. La fusión 5→4 sigue **pendiente de la palabra de Sr. Stone** (§7): en vigor mandan los 5. | Constante como arco de campaña (la caza vive en el Bloque 001 según la propuesta de escondites aprobada). **Criterio:** cada componente es un hallazgo distinto con un coste distinto (regla de oro del estudio de escondites). |
| **The Last of Us Part II** — exploración y secretos | Los espacios opcionales que recompensan el registro completo y el descubrimiento fuera de la ruta: nuestras zonas opcionales (la ruta ciega del Anillo L), los hallazgos con registro por zona y la señal discreta aprendida una vez. | Sin su escala de producción ni sus coleccionables narrativos en cadena; nuestros secretos se rigen por las reglas propias del proyecto y no se detallan en esta Biblia. | Constante. **Criterio:** ninguna pieza obligatoria es perdible para siempre, y toda zona declara qué guarda (registro de hallazgos por zona). |
| **Cyberpunk 2077** — progresión | Solo la pregunta: ¿hacen falta estilos de juego diferenciados por construcción de personaje? | **No está diseñado ni aprobado un árbol de habilidades.** La progresión vigente (§5 del GDD) es por información, herramientas, arsenal y hallazgos — «se desbloquea información y herramientas, no armas cada vez más poderosas». Queda como **pregunta abierta para Sr. Stone** en §7, no como plan. | Sin momento asignado. **Criterio:** ninguno — no se construye nada de esta fila sin su palabra. |
| **Left 4 Dead 2** — cooperación y presión al equipo | El antepasado directo de nuestro Threat Director: un director que administra presión sobre el grupo. En el Paso 6 (campaña = cooperativo) transfiere su lección central: la presión se reparte y el rescate es el verbo social — nuestros números aprobados: estabilizar 16 s, liberar de la contención 6 s, reanimar 12 s, registro de pistas compartido y contraseña de la Esclusa en equipo. | El cooperativo aún no tiene ni una línea de código de red (evaluación §10): esto es diseño cerrado, no sistema. Su orden está fijado: tras cerrar el 001 en solitario y antes del Bloque 002. | Paso 6 del plan. **Criterio:** el de aceptación del Paso 6 — dos jugadores completan el Bloque 001 en la misma cadena, con rescate y Esclusa en equipo, sin romper la pasada en solitario. |
| **Dead Space** — terror ambiental | El terror como administración de audio, luz y tensión: la capa de tensión por anillos de proximidad (el latido que sustituye a la etiqueta de texto, Paso 2), la iluminación como sistema de lectura (la luz guía, la sombra esconde — Paso 5) y el rojo reservado a señal de amenaza. | Sin su gore ni su desmembramiento (§4.13). | Pasos 2, 3 y 5. **Criterio:** las capturas por zona contra las imágenes objetivo aprobadas y la pasada de Sr. Stone sin perderse por ilegibilidad (aceptación del Paso 5). |
| **Hitman** — múltiples soluciones | Tratado en §4.5 y §4.9: varios verbos por barrera y la rutina como información. | Sin oportunidades guionizadas con disfraz ni población social. | Constante. **Criterio:** el de §4.5 — ≥2 verbos por sistema de cierre, con costes distintos. |

**Referencias verificadas de esta tabla:** el diseño de hackeo simultáneo de
Pragmata, contado por su equipo —
https://www.gamedeveloper.com/design/how-capcom-s-pragmata-blends-puzzle-solving-with-sci-fi-combat
y su presentación oficial de sistemas —
https://www.gematsu.com/2025/06/pragmata-details-story-puzzle-and-action-combat

---

## 6. MAPA DE LO YA NUESTRO Y CLASIFICACIÓN POR EL PRINCIPIO DE MOMENTOS

### 6.1 Lo que ya es base construida (honestidad ante todo)

Esta Biblia no importa un juego nuevo: varios de sus referentes **ya son** la
base de BITCOIN PROTOCOL, con nombre y archivo:

- **Alien: Isolation → la percepción unificada y justa.** `Perception.check()`
  es la única función de visión de todos los enemigos; exposición gradual por
  postura, sonido propagado por zonas con coberturas, alertas que entregan
  eventos y nunca posiciones. CONSTRUIDO y probado (38/38); evaluación:
  A LA ALTURA.
- **Dead by Daylight → el referente rector ya adoptado.** Por la regla «DbD
  por defecto» (2026-12-19): el catálogo completo de sus 54 sistemas con su
  forma cypher (`CATALOGO-MECANICAS-DBD-2026-12-19.md`), la tabla de números
  aprobada (§7 del estudio de números) y las constantes universales del
  killer (embestida ×1,5, recuperaciones 2,7/1,5 s, aturdimiento por
  estantería 2,0 s). La wiki oficial del referente:
  https://deadbydaylight.wiki.gg/wiki/Dead_by_Daylight_Wiki
- **Portal 2 → la gramática de enseñar una vez.** Vive en el Sistema de
  Descripción (un verbo por terminal, pistas que componen la contraseña
  maestra) y en la lógica de escondites (una sola gramática de señal,
  aprendida una vez y respetada siempre). DISEÑADO y, en el 001, CONSTRUIDO.
- **Resident Evil 2 → la escasez de la PEACEMAKER.** Equipo inicial con
  2 cartuchos y 0 de reserva por decisión de Sr. Stone; lo demás de la
  economía (§4.14) sigue la misma doctrina. CONSTRUIDO.
- **Escape from Tarkov → los componentes de LA HALVIN-GUN.** Los 5
  componentes en vigor como estructura de fabricación; su caza en el Bloque
  001 según la propuesta de escondites aprobada. DISEÑADO y en construcción
  sobre `main`.
- **Left 4 Dead → la estirpe del Threat Director.** El director que aprende
  hábitos con topes declarados es descendiente directo del AI Director;
  nuestra evolución es que aprende del jugador concreto y nunca gana
  automáticamente. CONSTRUIDO como sistema; su expresión cooperativa espera
  al Paso 6.
- **Metal Gear Solid V → la adaptación del enemigo.** El Director que
  inspecciona más los armarios que usas y vigila las estaciones que hackeas
  en orden predecible es la adaptación de MGSV con canales justos.
  CONSTRUIDO.

### 6.2 Clasificación de cada mecánica (principio de momentos, §2)

| # | Categoría / fila | Clase | Su casa |
|---|---|---|---|
| 1 | Disparos (TLOU2) | Sistema constante de uso-momento | Arsenal §3J; cada disparo es un evento |
| 2 | Movimiento y cuerpo (RDR2) | Sistema constante | Paso 4 |
| 3 | Movilidad (Spider-Man 2) | Referencia de sensación (+ momento: verticalidad) | Transiciones siempre; verticalidad en el 004 |
| 4 | Sigilo (MGSV) | Sistema constante | Bucle central |
| 5 | Libertad de interacción (Dishonored 2) | Sistema constante (filosofía) | Verbos por barrera; set-pieces de momento |
| 6 | IA de persecución (Alien) | Sistema constante | §3D + Director |
| 7 | Cuerpo a cuerpo (Arkham) | **Referencia de sensación** | Telegrafía del ataque del killer |
| 8 | Impacto pesado (God of War) | Referencia de sensación | Identidad de la HALVIN-GUN; derribo de drones |
| 9 | IA social / NPC (Hitman) | Sistema constante acotado | Killers y Miss Bunny, sin población |
| 10 | Destrucción (Control) | **Mecánica de momento** | Racks constantes menores; roturas puntuales |
| 11 | Física sistémica (Zelda) | Referencia de sensación (aspiración) | Matriz de interacciones declaradas |
| 12 | Acertijos (Portal 2) | Sistema constante | Sistema de Descripción |
| 13 | Daño localizado (Dead Space) | **Mecánica de momento** | Drones del Watcher (004–006); bala dorada en el 001 |
| 14 | Escasez (RE2) | Sistema constante | Economía del arsenal |
| 15 | Cinemáticas (Uncharted 4) | **Mecánica de momento** | Umbrales: BLOQUE CERO, presentaciones, **momentos entre bloques** |
| T1 | Pragmata — hackeo bajo presión | Sistema constante | Pilar Criptografía |
| T2 | Sekiro — encuentros de tramo | Mecánica de momento | El encuentro que cierra cada tramo |
| T3 | Tarkov — componentes | Sistema constante | LA HALVIN-GUN |
| T4 | Cyberpunk — progresión | **Sin clasificar: pregunta abierta** | Ninguna (§7) |
| T5 | L4D2 — cooperación | Sistema constante (cuando exista) | Paso 6 |
| T6 | Dead Space — terror ambiental | Sistema constante (capa) | Pasos 2, 3 y 5 |
| — | **Momentos entre bloques** | **Hogar estructural de mecánicas de momento** | Entre cada par de bloques (§3) |

---

## 7. CALIBRACIONES Y CONFLICTOS (se listan; ninguno se resuelve en silencio)

1. **Cuerpo a cuerpo (Arkham / God of War) contra el núcleo de sigilo.** No
   hay ni habrá por esta Biblia un sistema de pelea constante del jugador: el
   combate es alternativo, nunca el núcleo (regla 5 del arsenal), el
   protagonista no es un combatiente y no existen enemigos humanos de
   relleno (ley de escala). Esos referentes alimentan la **sensación de
   impacto** y la **presencia del killer** — telegrafía, ventanas,
   recuperación —, no un sistema de combos. Quien lea en esta Biblia un
   «sistema de combate cuerpo a cuerpo» está leyendo mal: está clasificado
   REFERENCIA DE SENSACIÓN (§6.2, fila 7).
2. **Física sistémica (Zelda) fuera de presupuesto como sistema total.** La
   construcción libre y la reacción universal de materiales no caben en el
   hardware objetivo ni en el género. Lo que entra de ese impulso es la
   **destrucción como mecánica de momento** en bloques puntuales (referente
   Control, §4.10) y la matriz de interacciones ya declaradas (§4.11).
3. **Movilidad (Spider-Man) sin traversal aéreo.** Transfiere fluidez de
   transiciones, no vuelo ni parkour: la carrera por paredes y el
   deslizamiento agachado quedaron listados como conflicto abierto en el
   contraste de la guía (sin resolver). La verticalidad es la novedad del
   **Bloque 004 — THE ASCENT**, no un sistema general.
4. **Progresión (Cyberpunk) — pregunta abierta, no plan.** El proyecto
   progresa por arsenal, hallazgos e información (GDD §5). Un **árbol de
   habilidades no está diseñado ni aprobado**: queda registrado como
   pregunta para Sr. Stone. Nada de esta Biblia autoriza a construirlo.
5. **Las etapas de la guía no reordenan la producción.** Fundación /
   Gameplay / Calidad AAA se mapean (§1) sobre las cinco etapas del Bloque
   001 y los seis pasos del plan de cierre de brechas. **El orden vigente
   manda**; esta Biblia es referencia de estudio para cuando cada paso
   entre, no un plan rival.
6. **C-1 del catálogo DbD — Bloodlust contra Threat Director.** DbD acelera
   al killer por tiempo de persecución; nuestra regla madre lo prohíbe (el
   sistema nunca gana automáticamente). En vigor rige el Director topado más
   la resistencia del jugador; el conflicto sigue **listado y sin resolver**
   en el catálogo, a la espera de la palabra de Sr. Stone.
7. **C-2 del catálogo — auras de posición.** Varios referentes (y perks de
   DbD) leen posiciones a través de paredes. Aquí solo se lee **estado**
   (Ledger), nunca posición. Las auras de posición quedan fuera mientras
   Sr. Stone no dicte otra cosa.
8. **El Director no da pistas de posición (calibración frente a Alien:
   Isolation).** Nuestro Director es más estricto que el del referente
   (§4.6): administra presión por eventos justos, sin orientar al cuerpo
   hacia la zona del jugador. Es una divergencia deliberada y declarada, no
   una carencia.
9. **LA HALVIN-GUN: 5 componentes en vigor.** La fusión a 4 componentes
   sigue pendiente de aprobación de Sr. Stone; mientras tanto mandan los 5
   y cualquier texto que diga 4 es propuesta, no diseño.
10. **Subida de motor (Godot 4.6 / Jolt / Motion Matching).** Evaluada en
    rama separada el 2026-12-20: funciona y su recomendación es ejecutarla
    como paso propio y verificado **al cerrar el Bloque 001**, no ahora. La
    base vigente sigue siendo Godot 4.3 con la animación abierta adoptada.
    La decisión formal es de Sr. Stone con esa evidencia.
11. **El menú promete cooperativo que aún no existe.** «CO-OP 1-5» es
    diseño cerrado con cero código de red (evaluación §10); hasta el Paso 6
    es una promesa en construcción y debe presentarse como tal (el menú
    nuevo aprobado hoy trata ONLINE y el cooperativo con panel honesto de
    «en desarrollo»).
12. **Decisiones con costo que llegan con su paso.** La ruta de audio
    (Paso 3) y la ruta de animación — captura de movimiento o trabajo
    artesanal sobre referencias abiertas — (Paso 4) se deciden con sus
    costos reales sobre la mesa cuando cada paso entre. Esta Biblia no las
    prejuzga.
13. **INC-6 (punto abierto registrado).** La excepción de `_try_ghost_fire`
    en los bloques 008/009 sigue como punto abierto del registro del
    proyecto; la GHOST es el arma encontrada del Bloque 008 y su tratamiento
    fino espera su momento, sin que esta Biblia lo altere.

---

## 8. LOS CINCO ESTUDIOS PRIORITARIOS (primera ola, según la guía)

Cuando cada paso del plan entre, estos cinco referentes se estudian primero
y a fondo; el resto de la Biblia es consulta.

| Estudio | Para qué paso entra primero | Qué se le extrae |
|---|---|---|
| **Alien: Isolation** | Ya es base; se re-estudia en los Pasos 2 y 3 | La capa de tensión sonora por proximidad y la disciplina de canales justos |
| **Red Dead Redemption 2** | Paso 4 — cuerpos y animación | El cuerpo que comunica estado: peso, postura, transición |
| **The Last of Us Part II** | Paso 4, con el feedback del Paso 2 | Reacción al impacto y lectura corporal del combate raro y caro |
| **Metal Gear Solid V** | Refinamiento del núcleo de sigilo; profundidad de adaptación para los tramos nuevos | Investigación, distracción y adaptación con topes justos |
| **Dishonored 2** | Diseño de los bloques siguientes y de las mecánicas de momento | Varios verbos por barrera y el momento entre bloques como pieza de diseño |

---

## 9. REFERENCIAS PÚBLICAS VERIFICADAS

Solo se enlaza lo verificado en la sesión de estudio del 2026-12-20:

- La IA de Alien: Isolation (dos cerebros, menace gauge, el cuerpo que no
  hace trampa) — Game Developer:
  https://www.gamedeveloper.com/design/revisiting-the-ai-of-alien-isolation
- El mismo sistema, desglose técnico de AI and Games:
  https://gamedev.intelligentartifact.com/posts/alien-isolation-perfect-organism-ai/
- El hackeo simultáneo de Pragmata, contado por su equipo — Game Developer:
  https://www.gamedeveloper.com/design/how-capcom-s-pragmata-blends-puzzle-solving-with-sci-fi-combat
- Pragmata: historia, acertijos y combate — Gematsu:
  https://www.gematsu.com/2025/06/pragmata-details-story-puzzle-and-action-combat
- Wiki oficial de Dead by Daylight (fuente de cifras del catálogo y del
  estudio de números del proyecto):
  https://deadbydaylight.wiki.gg/wiki/Dead_by_Daylight_Wiki ·
  https://deadbydaylight.wiki.gg/wiki/Killers

---

*Fin de la Biblia v1 (2026-12-20). Documento de estudio: no construye nada,
no reordena nada y no decide nada. Lo que aquí se clasifica como pregunta
abierta o conflicto listado espera la palabra de Sr. Stone; lo demás es
referencia para cuando cada paso entre.*
