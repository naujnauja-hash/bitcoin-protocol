# EVALUACIÓN — ¿Está BITCOIN PROTOCOL (Bloque 001) a la altura de un juego élite de hoy?

**Fecha:** 2026-12-20 · **Tipo:** auditoría de solo lectura (diseño + código + build publicado), sin cambios de código.
**Alcance:** el mapa del Bloque 001 — sus detalles, su estructura y cómo se experimenta — y todas las mecánicas, funciones y lógicas del juego, comparadas contra el estándar élite actual de sigilo/terror y supervivencia asimétrica: Dead by Daylight (nuestra base declarada), Alien: Isolation, Resident Evil 2 Remake, Dead Space Remake, Amnesia: The Bunker, The Last of Us Part II, Prey, Dishonored 2, Hitman 3 y Control.

**Método y regla de honestidad.** Cada veredicto distingue tres estados, sin mezclarlos:

- **DISEÑADO** — está en papel y aprobado (GDD, estudios, diseños de mapa y de sistemas).
- **CONSTRUIDO** — está en `main`, con prueba en la suite oficial en verde.
- **JUGABLE PUBLICADO** — está en la versión web viva (v9, exportada de `main` `a9874d7`).

El papel no cuenta como construido, y lo construido no cuenta como publicado. Fuentes internas: `GDD.md`, `DISENO-MAPA-BLOQUE-001-2026-12-19.md`, `ESTUDIO-DBD-NUMEROS-Y-SISTEMAS-2026-12-19.md`, `CATALOGO-MECANICAS-DBD-2026-12-19.md` (rama de diseño), `ESTUDIO-LOGICA-ESCONDITES-PIEZAS-2026-12-20.md`, el registro de construcción del `README.md` y el código de `scripts/` en `main` (verificado archivo por archivo el 2026-12-20).

**Escala de notas:** **A LA ALTURA** (el mecanismo, tal como existe hoy, es el que usaría un juego élite) · **CERCA** (la arquitectura es la correcta y funciona, pero falta una capa concreta) · **POR DEBAJO** (prototipo, ausencia o contradicción con el estándar).

---

## VEREDICTO GENERAL (en palabras llanas)

**Hoy, no: la jugabilidad del Bloque 001, como experiencia que un jugador toca, no está todavía a nivel élite. Pero varias de sus máquinas centrales sí lo están — y no en papel: en código probado.**

Lo que ya es de élite, con nombre propio: la **percepción unificada** (un solo modelo de visión para todos los enemigos, como hacen Alien: Isolation y DbD por dentro), la **persecución medida con telemetría** (el paquete de escape se ajustó midiendo los dos lados de la caza, no a ojo), la **topología del mapa** (bucles, doble ruta verificada par a par, geometría anti-acampe de nodos) y el **proceso de balance** (cada defecto de playtest se convierte en prueba antes de arreglarse; hay una banda de aceptación numérica para la duración de la persecución).

Lo que no es de élite hoy: **no hay cooperativo real** (ni una línea de código de red; el menú publicado anuncia «CO-OP 1-5»), **no hay cuerpos ni animación** (maniquí de primitivas animado por código; el Banker ataca sin animación), **la retroalimentación es texto en pantalla** donde el estándar élite es audio (el «radio de terror» de DbD es un latido sonoro; el nuestro es una etiqueta que dice «SEÑAL DE VIGILANCIA»), **el sonido real son tonos procedurales** (el modelo de propagación es excelente; el material sonoro, no), y **lo publicado se ve en cáscara gris**, con la zona vestida todavía en una rama sin unir. A eso se suma una deuda de disciplina: **las velocidades del jugador en el código no son las aprobadas** (ver §3 y §13).

En una frase: **los cimientos y varias máquinas centrales ya son de élite; el juego que el jugador toca, todavía no.**

---

## 1. Estructura y topología del mapa

**(a) Lo nuestro hoy.** CONSTRUIDO y probado: el mapa completo de 12 zonas y 10.012 m² exactos vive en `main` (Etapa 1 cerrada; pruebas de zonas H–L: 21+24+39+43+80 aserciones; navmesh de 767 polígonos; huella dorada 18/18). La regla madre es la de DbD traducida a geometría: **ningún par de zonas adyacentes depende de un único vano y ningún objetivo depende de un único camino** — verificada par a par en el diseño (cada trayecto importante tiene 2–3 rutas independientes) y con prueba de rodeo sobre la navmesh (`test_nav_detour`). Los 3 nodos están en 3 zonas distintas **por construcción** (la regla anti-3-gen de DbD hecha estructural: los dos últimos nodos nunca comparten zona patrullable), cada nodo tiene **≥3 vectores de aproximación** (frontal, lateral y trasero desde J), lo que hace el acampe inútil por geometría y no por medidores. Dos «autopistas» laterales (L y K) rompen el cuello de botella de la columnata. Presupuesto de cortadores de persecución por zona, con distancias mínimas entre ellos (14 m; análogo directo del espaciado de pallets de DbD) y la excepción heredada registrada con honestidad (las dos puertas del núcleo distan 8 m y se quedan).

**(b) El referente élite.** DbD construye con tiles modulares y estructuras ancla reconocibles; Alien: Isolation y Prey usan espacios interconectados con múltiples rutas y atajos que se abren; RE2 Remake encadena salas con llaves que recontextualizan zonas ya visitadas. La constante élite no es el tamaño: es que **el mapa es un sistema de decisiones** (qué ruta, qué recurso gasto, qué riesgo acepto), no un contenedor.

**(c) Veredicto: A LA ALTURA.** La topología es genuinamente de ese nivel: bucles en cada zona, doble ruta verificada, dispersión estructural de objetivos y cortadores presupuestados en segundos del perseguidor. Es, junto con la percepción, lo mejor construido del proyecto.

**(d) Para cerrar la brecha.** No es topología lo que falta: es que la experiencia de recorrerlo (§2) y su lectura visual (§14) estén a la misma altura. Nada estructural que rehacer.

## 2. Cómo se experimenta el mapa (navegación, legibilidad, ritmo)

**(a) Lo nuestro hoy.** DISEÑADO con criterio: cada zona tiene identidad funcional y acústica (la Cisterna se juega al ritmo de sus bombas; el Anillo L es la ruta ciega sin cámaras cuyo precio es ser registrado, no visto; la recepción de H es zona segura por diseño, sin cámaras ni patrulla). Hay un faro compositivo: el panel ₿ de la sala F, único color cálido del mundo, visible como referencia. Sin minimapa — decisión correcta para el género. CONSTRUIDO: la identidad **acústica** sí vive (el Sound Manager diferencia las 12 zonas: chapoteo, cobertura de maquinaria, eco). NO CONSTRUIDO: la recepción de Miss Bunny (existe solo su marcador; la escena que enseña los dos datos accionables del bloque — «se escucha el dinero» y «el corredor chapotea» — no ocurre en el juego), y la identidad **visual** de las zonas es hoy geometría gris (§14): en el build publicado, Archivo, Tesorería y Cisterna se distinguen por la forma, no por el lugar que son.

**(b) El referente élite.** Alien: Isolation enseña Sevastopol por señalética diegética y sonido; Control convierte la arquitectura en brújula (espacios imposibles pero siempre legibles); DbD usa «weenies» (la choza, el edificio principal) como referencias constantes. La incorporación del jugador (onboarding) élite es ambiental y breve: RE2 y Dead Space enseñan sus reglas dentro de la primera sala, jugando.

**(c) Veredicto: CERCA.** La estructura de experiencia está diseñada al nivel (identidad por zona, faro único, respiro seguro inicial, ritmo por zonas), y la mitad acústica está construida. Falta la mitad que el jugador ve: vestido, señalética y la escena de recepción que hace de tutorial encubierto.

**(d) Para cerrar la brecha.** Construcción y arte, no diseño: aplicar el estándar de vestido de la Zona H a las 12 zonas, construir a Miss Bunny con su recepción, y unificar la receta de iluminación en `main` (§14). Es trabajo de semanas, ya ordenado en la Etapa 5 y en la Etapa 3.

## 3. Movimiento y sensación de juego (game feel)

**(a) Lo nuestro hoy.** CONSTRUIDO: caminar/correr/agacharse con resistencia (sprint 10 s, recarga 8 s — el sustituto declarado del Bloodlust), estados de salud con penalización de velocidad, brinco (mergeado hoy a `main`: impulso 4,8, ápex medido 1,22 m, sin daño por caída, ruido leve al caer, prohibido agachado o escondido; prueba 9/9 y paridad de controles 59/59), cámara al hombro con brazo que se acorta al chocar y se cierra a casi primera persona al esconderse. **Pero las cifras en código no son las aprobadas:** el controlador corre con caminar 3,5 / correr 6,0 / agachado 1,6 m/s frente a los 2,6 / 4,0 / 1,1 aprobados en «NUESTROS NÚMEROS» — el propio diseño del mapa lo registra como deuda («el build usa los valores del prototipo — se iguala al construir») y esa igualación no ha ocurrido; la relación se sostiene porque el sprint está limitado por resistencia y el Banco caza a 4,4 con embestida (§6), no por la brecha de velocidad aprobada. Y la capa que convierte movimiento en sensación **no existe**: el cuerpo es un maniquí de primitivas animado por código (respiración, ciclo de marcha por fase), sin esqueleto, sin animación de ataque, de brinco, de esconderse o de ser golpeado; la guía de locomoción AAA adoptada (fases 0–10) no ha pasado de plan interno.

**(b) El referente élite.** En TLOU Part II y Dead Space Remake el movimiento «pesa»: aceleraciones, anticipación, reacciones al impacto, animación que comunica estado (herido = cojera visible). DbD, más modesto, aun así tiene ciclos completos por acción y el vault como verbo animado. El estándar no es realismo: es que **cada estado del sistema se lea en el cuerpo**.

**(c) Veredicto: POR DEBAJO.** Los sistemas de movimiento funcionan y están probados; la sensación es de prototipo, y hay una divergencia spec/código sin resolver en la cifra más básica del juego: cuánto corre el jugador.

**(d) Para cerrar la brecha.** Primero una decisión de dirección (adoptar formalmente las cifras del código y re-derivar la tabla aprobada, o llevar el código a la tabla y re-medir la banda de persecución). Después, construcción larga: cuerpos con esqueleto y set de animación por verbo (la Etapa 3 lo sabe; es su parte mayor). Nada de esto es rápido y no debe disfrazarse de rápido.

## 4. Sigilo y percepción

**(a) Lo nuestro hoy.** CONSTRUIDO y probado (38/38): **una sola función de visión**, `Perception.check()`, decide lo que ve cualquier enemigo — el Banco y los drones la comparten (T1 de la guía, verificado en código: `central_bank.gd` y `scout_drone.gd` llaman a la misma función). La exposición es gradual (0..1, con muestras por postura: de pie/agachado) y la sospecha se acumula; hay oclusión física real (la pared bloquea la vista; arreglo verificado con test en su día). Canales justos, sin excepción construida: visión, sonido propagado por zonas con coberturas acústicas, sensores y cámaras — el Banco **nunca** recibe la posición del jugador, recibe eventos (la alerta de cámara lo manda a la posición *de la cámara*). Esconderse gradúa: armario 1,0 / zona oscura 0,7 / mesa 0,55, y escondido el jugador no es visible para Banco ni drones. Señal de proximidad por anillos 32/16/8 m sin dirección (el análogo del radio de terror). En el Bloque 001, tras la retirada de drones, el sistema lo ejercen el Banco, las cámaras de la cáscara y los sensores.

**(b) El referente élite.** Alien: Isolation es el patrón oro: dos cerebros (el director y el alien) y percepción por vista/oído con «menace gauge» interno — el jugador nunca es localizado sin canal. Dishonored 2 y TLOU II usan acumulación gradual por distancia/luz/postura (el «rayo» sobre la cabeza). Hitman 3 hace legible el estado de sospecha de cada guardia. La constante: **un modelo de percepción, compartido, con acumulación y con canales auditables**.

**(c) Veredicto: A LA ALTURA.** Es el sistema mejor pensado y mejor construido del proyecto: misma arquitectura que el referente (un modelo único, acumulación, canales declarados) y con una virtud que ni DbD tiene: la propagación del sonido por zonas con coberturas distintas es un modelo acústico de sigilo más fino que el de la mayoría de juegos comerciales.

**(d) Para cerrar la brecha.** Poco: que la señal de proximidad se exprese en audio y no solo en texto (§11), y que la regla de cámaras de hoy (solo funcionales con Watcher y Technocrat; en el 001, visuales) termine de construirse — está en curso en su rama. El sistema no necesita rediseño.

## 5. El killer — THE BANKER (IA del Banco en el 001)

**(a) Lo nuestro hoy.** CONSTRUIDO: máquina de estados patrulla/investiga/persecución/búsqueda sobre la percepción unificada, con última posición conocida, inercia de rastro, `lose_sight` de 6 s y telemetría (F10). Su dominio en el 001 es sistémico y está construido y probado pieza a pieza: campo de 8 trampas de bolsas de monedas (26/26), sensores de suelo ×5 (38/38), racks derribables ×4 (33/33), terminales del Ledger ×2 que informan de **estados** de zona y nunca de posiciones (36/36), cámaras de la cáscara (49/49), conductos (48/48), espera rotativa del Guardian en la esclusa (sistema probado; su aplicación en el 001 quedó retirada con la decisión de drones — el sistema vive, el puesto está vacante por decisión de Sr. Stone, con la Tesorería cubierta por sensores, cámaras y su ruta), extracción con fase de presión (45 aserciones). Su ataque es, desde hoy, el del estándar DbD (§6). NO CONSTRUIDO: su **aparición en persona** aprobada (la presentación de ~42 s en el Archivo, Opción A) — no tiene cuerpo ni escena; su efecto insignia de golpear (−15 % a la velocidad de reparación por impacto) pertenece por diseño a su encuentro del 003, no al 001; y no tiene identidad sonora ni de presencia (sin voz, sin tema, sin animación).

**(b) El referente élite.** El xenomorfo de Isolation es presencia: se le oye, se le teme fuera de pantalla, su IA tiene memoria de hábitos. Los killers de DbD son, cada uno, una regla que reescribe la partida (el poder define el mapa). Mr. X (RE2) es un reloj corporal que atraviesa el edificio. La constante: **el killer es una persona-mecánica, no una patrulla con estadísticas**.

**(c) Veredicto: CERCA.** Como sistema de presión territorial, el Banker del 001 ya funciona como un killer de DbD «de sistemas»: su poder está en el mapa (trampas, libro, sensores) y eso es una lectura inteligente del personaje. Como **presencia**, todavía no existe: falta el cuerpo, la escena y el sonido que lo convierten en alguien.

**(d) Para cerrar la brecha.** Construcción de personaje (Etapa 3): cuerpo, presentación Opción A, animación de ataque, identidad sonora. La decisión pendiente de qué guarda la Tesorería quedó resuelta hoy por Sr. Stone (sensores + cámaras + su ruta; sin enemigo de relleno) — eso ya es regla cerrada, falta solo su reflejo final en el balance.

## 6. Persecución y escape

**(a) Lo nuestro hoy.** CONSTRUIDO y **medido**: el paquete de escape (en `main` y en la v9 publicada) eliminó la captura por contacto — la captura exige un golpe sobre un jugador ya en Crítico — e instaló el ataque del estándar universal DbD: toque rápido a ≤2,4 m, **embestida estandarizada** a ≤6 m con rastro fresco (velocidad ×1,5 con suelo 4,6 → hasta 6,9 m/s, ventana 0,5 s, impacto resuelto contra la posición real: la embestida comprometida se puede esquivar rompiendo distancia), recuperación 2,7 s tras acierto / 1,5 s tras fallo con movimiento ×0,35, impulso del golpeado +50 % durante 1,8 s, y un rack que cae cancela el ataque en curso. La velocidad de persecución (4,4) se eligió **midiendo los dos lados** con una sonda: a 5,0 el jugador que camina recibía el primer golpe a los 10,4 s en campo abierto; a 4,4 no lo recibe, y el caso del pilar (el atasco que la telemetría cazó en T5) no vuelve a ninguna de las dos velocidades porque lo sostienen el `lose_sight` y la inercia de rastro. La comprobación oficial de afinado corre en la suite con banda de aceptación 8–45 s (media medida 8,06 s). Alrededor: puertas de persecución (3 s de forzado), ventanas con presupuesto anti-abuso (3 saltos → sellado 30 s, la reconversión del Entity Blocker), puertas sellables (4 s), compuertas (6 s), rastros de 10 s, y el Director que aprende la ventana/puerta/escondite favoritos y los contrarresta **de uno en uno**, sin ganar automáticamente.

**(b) El referente élite.** DbD vive de exactamente esto: brecha pequeña, golpe con recuperación, impulso del superviviente, pallets como moneda de tiempo y Bloodlust como garantía anti-bucle. Isolation resuelve la persecución por ruptura de línea de vista y amenaza creíble, no por velocidad. La constante élite: **la persecución es un intercambio de recursos con reloj interno, no una carrera**.

**(c) Veredicto: A LA ALTURA.** Es el sistema más fiel a su referente y el único ajustado con evidencia de los dos lados de la caza. La sustitución del Bloodlust por Director + resistencia (el loop se acaba porque el jugador se cansa y el entorno se cierra, no porque el enemigo acelere por decreto) es una evolución defendible y coherente con la regla madre del proyecto.

**(d) Para cerrar la brecha.** La animación del ataque (hoy la embestida se lee en velocidad y estados, no en el cuerpo) y más playtest humano: la banda 8–45 s está verificada por sonda y suite, pero solo un jugador humano (Sr. Stone) ha perseguido/sido perseguido de verdad; su propio reporte («me atrapa de una») es el que originó el paquete — el ciclo funciona, falta volumen de manos.

## 7. Objetivos y puzzles

**(a) Lo nuestro hoy.** CONSTRUIDO: el bucle explorar → nodos → reconstruir el código a mano en la puerta → esclusa con fase de presión. La lógica de presión de los terminales es exactamente la correcta y está en código (`bitcoin_node.gd`): progreso 0–1 que **se conserva** al desconectar, temporizador que se reinicia al reconectar, y explosión al agotarse que es **alarma y revelación de zona, no pantalla de fracaso** — inteligencia bajo persecución, con la interrupción como verbo central. La reconstrucción del código final a mano, en la puerta, con el Banco pudiendo acercarse, es un set-piece de cierre mejor que el «canaliza 20 s» de DbD. El sistema de puzzles tiene tipos (hash, secuencia de bloques, fragmento de clave privada, enrutamiento, nonce) repartidos por la campaña. DISCREPANCIAS Y ESTADO REAL: (1) el temporizador construido es de **30 s** por intento y el diseño del mapa lo registra como **45 s** — una de las dos cifras sobra y nadie lo ha unificado; (2) el **Sistema de Descripción** adoptado (cinco tipos de desafío distintos, uno por terminal, cada uno rindiendo una pista, y la contraseña maestra de la Esclusa derivable solo con las cinco) tiene su **paso 1 construido y probado en una rama sin unir** (sistema puro + diseño detallado + prueba 29/29): en `main` y en lo publicado, el Bloque 001 sigue con 3 computadoras y el código de 3 fragmentos, no con las 5 y la contraseña maestra `7F-A3-9C-E1-4B`.

**(b) El referente élite.** RE2 Remake encadena objeto-llave-puzzle con backtracking que recontextualiza; Dead Space integra los puzzles en la ficción de ingeniería; The Bunker hace del único objetivo una cadena de sistemas emergentes. La constante: **el objetivo se resuelve bajo presión con información parcial**, y cada sub-objetivo enseña algo del siguiente.

**(c) Veredicto: CERCA.** El esqueleto (presión, interrupción, progreso persistente, cierre manual bajo amenaza) es de nivel élite y está construido. Lo que separa: la capa de «inteligencia» completa (5 desafíos + pistas + contraseña maestra) está a un merge y una colocación de distancia, y hay una cifra contradictoria (30/45) sin dirimir en el corazón del sistema.

**(d) Para cerrar la brecha.** Construcción corta y ya especificada: unir el paso 1 del Sistema de Descripción, colocar NodeJ/NodeI, pasar el código final a 5 fragmentos con regeneración motivada de la huella, mostrar el inventario criptográfico en el HUD, y decidir el temporizador (30 o 45) dejándolo en un solo lugar. Es el gap con mejor relación esfuerzo/impacto de todo el informe.

## 8. Arsenal y fabricación

**(a) Lo nuestro hoy.** CONSTRUIDO y probado: sistema de arsenal con **rueda radial** (anillo de nodos; en solitario el tiempo se ralentiza al abrirla, en cooperativo no — regla ya fijada), **PEACEMAKER como equipo inicial con 2 cartuchos** (decisión de Sr. Stone implementada; ruido extremo como precio), la **Halvin-Gun** sobre el arsenal (la rueda muestra piezas y combustible; carga sostenida con cadena de ≤3 objetivos; su combustible es SCRAP FUEL procesado de la basura del nivel), **EMP** (2 cargas, 12 s, solo drones y sensores — jamás el Banco) y **FLIPPER** (domina un dron hasta que cae; un uso cada dos bloques). Dos rebajas honestas: (1) **FLIPPER no tiene objetivo válido en el Bloque 001** desde la retirada de drones — es un sistema construido y probado que en este bloque es peso muerto (su debut real llega con el Watcher); (2) el código y parte de los textos internos siguen llamando **«Frankenstein»** a la Halvin-Gun (la clase y la variable `_frank` persisten; la línea superior del HUD del nivel base aún imprime el nombre viejo) — deuda de armonización registrada, visible para quien lea el código, no para el jugador en la rueda. La fusión de componentes 5→4 sigue **pendiente de decisión** de Sr. Stone: el diseño en vigor cuenta 5.

**(b) El referente élite.** Dead Space convierte el banco de trabajo en el corazón de la progresión; RE2 dosifica el arsenal como economía de miedo (cada bala es una decisión); DbD no tiene armas — su «arsenal» son perks y objetos con cargas contadas. La constante: **cada herramienta tiene un precio legible y un momento**.

**(c) Veredicto: CERCA.** La arquitectura (rueda, precios en ruido/rareza, fabricación con combustible-basura, herramientas con reglas duras anti-abuso) es la correcta y está construida. Lo que falta es acabado: un sistema sin uso en este bloque, una decisión de componentes abierta y un nombre viejo por armonizar.

**(d) Para cerrar la brecha.** Decisión de Sr. Stone (fusión 5→4) y armonización de nombres en código; aceptar FLIPPER como inversión para el 004–006 o darle un uso menor en el 001 (p. ej., dominar una cámara — no decidido; no se propone como hecho). Nada estructural.

## 9. Hallazgos y economía de exploración (Etapa 4)

**(a) Lo nuestro hoy.** Es la etapa **menos avanzada** del bloque. DISEÑADO a nivel alto: el estudio de lógica de escondites (Subnautica, RE2, Dead Space 3, TLOU, Prey, Hollow Knight) fijó la gramática — señal única aprendida una vez, dificultad que escala por **coste** y no por oscuridad, una pieza por zona con registro, nada obligatorio perdible — y la propuesta de escondites de las 5 piezas sobre el mapa real (taller de C, armario eléctrico de D, caja de bombas de I, casilleros de L, sala del Ledger de J) fue **aprobada por Sr. Stone hoy**. CONSTRUIDO en `main`: el bucle de basura → SCRAP FUEL y las estaciones (taller/procesador) existen desde el núcleo validado, y hay recogibles heredados. NO CONSTRUIDO: la colocación aprobada de las piezas (en construcción en su rama), los cartuchos extra de PEACEMAKER (≤4) y las 2 pilas de basura nuevas de J/I que el diseño del mapa reserva. En lo publicado (v9) la economía de exploración es la del núcleo, sin la lógica nueva.

**(b) El referente élite.** RE2 Remake es el patrón: cada sala recompensa el registro completo y el mapa marca salas «limpias»; Subnautica convierte fragmentos duplicados en recurso para que buscar nunca sea inútil; TLOU esconde sus partes tras puertas que cuestan un recurso (shiv). La constante: **explorar es un verbo con coste, registro y recompensa legible**.

**(c) Veredicto: POR DEBAJO** (hoy). No por diseño — el diseño es de los mejores documentos del proyecto — sino por estado: es la única etapa del bloque cuya parte aprobada aún no existe en el juego.

**(d) Para cerrar la brecha.** Construcción acotada y ya especificada al detalle (la propuesta aprobada trae zona, escondite, coste y señal por pieza): terminar la rama de escondites, unirla, y colocar cartuchos y pilas según el mapa. Cuando eso aterrice, esta área sube a CERCA o A LA ALTURA sin tocar diseño.

## 10. Cooperativo (1–5)

**(a) Lo nuestro hoy.** DISEÑADO por completo y con decisiones cerradas de Sr. Stone: **la campaña ES el cooperativo** (una sola cadena, en solitario o en grupo, sin modos ni progresos separados), solo siempre completable, registro de pistas compartido (decidido hoy: cualquiera introduce la contraseña maestra mientras los demás cubren), rueda sin ralentí en grupo, escalado por número de cuerpos en el diseño de niveles. CONSTRUIDO: la cadena de campaña en solitario, el estado compartido como estructura de datos y el menú que lo anuncia («CO-OP 1-5» en la v9 publicada). **NO EXISTE: ni una línea de código de red en `main`** (verificado: sin peers, sin réplica, sin sincronización). Ningún segundo jugador puede entrar en el juego hoy.

**(b) El referente élite.** DbD es cooperativo asimétrico por nacimiento; los referentes de terror cooperativo (Phasmophobia, GTFO, Left 4 Dead como patrón de dirección) demuestran que el co-op no es una capa: es **la** arquitectura (autoridad, réplica, IA que reparte atención, rescate como verbo social). Nuestro propio diseño de rescate/contención (estabilizar 16 s, liberar 6 s, reanimar 12 s, firma fantasma) está copiado de esa tradición — y ninguno de esos verbos puede ejecutarse hoy porque no hay un segundo cuerpo en el mundo.

**(c) Veredicto: POR DEBAJO.** Es la brecha diseño/realidad más ancha del proyecto: el juego se presenta — en su menú publicado — como cooperativo 1–5, y el cooperativo no está construido en absoluto.

**(d) Para cerrar la brecha.** Es el proyecto dentro del proyecto: elegir e integrar la capa de red (la política de código abierto primero ya evaluó Netfox), replicar jugador/Banco/objetivos, y probar con 2 antes que con 5. Hasta entonces, la honestidad mínima es tratar «CO-OP 1-5» del menú como promesa en construcción, no como función. Nada de esto es rápido; es la decisión de alcance más importante que el proyecto tiene abierta.

## 11. Retroalimentación: HUD, avisos, información al jugador

**(a) Lo nuestro hoy.** CONSTRUIDO: un HUD de etiquetas de texto (`level_hud.gd`, 89 líneas: objetivo, aviso, estado, hackeo, proximidad, mensajes) y un panel de puzzles; la telemetría de desarrollo (F10) es rica — pero es herramienta de construcción, no del jugador. La **señal de proximidad se muestra como texto** («SEÑAL DE VIGILANCIA: …»): el análogo del radio de terror de DbD, que en DbD es **audio** (latido y capa musical por distancia), aquí es una línea que hay que leer. Los avisos de interacción **no distinguen el dispositivo** (la paridad de entrada es total — 13 acciones en los tres mandos, prueba 59/59 — pero el texto del aviso no cambia entre teclado, PlayStation y Xbox; el diseño que lo fija existe, `DISENO-HUD-Y-AVISOS`, sin construir). La salud por estados sin barra es decisión correcta de diseño, pero su lenguaje visual es mínimo: el jugador sabe su estado más por las consecuencias (velocidad) que por una señal dedicada. Los terminales del Ledger como información de estado (nunca de posición) son, en cambio, un acierto de diseño de información ya construido.

**(b) El referente élite.** DbD comunica casi todo sin texto: latido, iconos de estado, auras con reglas. Isolation reduce el HUD al detector de movimiento diegético. Dead Space pone la salud en la espalda del traje. La constante: **la información crítica llega por el canal que no exige dejar de mirar el mundo** — audio primero, diegético después, texto al final.

**(c) Veredicto: POR DEBAJO.** Es la capa más pobre en relación con la riqueza de los sistemas que hay debajo: el juego sabe mucho (proximidad, calor de zona, estado del Banco: VIGILANCIA/SOSPECHA/BÚSQUEDA/PERSECUCIÓN/CONTENCIÓN) y se lo cuenta al jugador como si fuera un terminal de texto.

**(d) Para cerrar la brecha.** Construcción de capa, no de sistemas: señal de proximidad **sonora** (latido/pulso por anillos, con la clase sigilo en silencio a cambio de su peaje, como ya fijan los números aprobados), avisos según dispositivo (la librería candidata ya está identificada en la política de código abierto), y un lenguaje visual de estados (jugador y Banco) que no sea texto. Impacto alto en cómo se *siente* todo lo demás.

## 12. Diseño de sonido

**(a) Lo nuestro hoy.** Hay que partirlo en dos, porque las dos mitades están en extremos opuestos. **El modelo** está CONSTRUIDO y es sobresaliente: Sound Manager con perfiles de ruido por tipo (intensidad, radio, duración), propagación por zonas (misma ×1,0 · vecina ×0,65 · lejana ×0,35, con caída por distancia), coberturas y efectos por zona (chapoteo en A e I, maquinaria que tapa en B/D/F, eco ×1,25 en G), historial de eventos, y el Banco y los drones **reaccionando a eventos sonoros propagados** — el sonido es un sistema de juego, no un adorno; hay además un diseño de sonido del bloque escrito (`DISENO-SONIDO-BLOQUE-001`). **El material** es placeholder: los sonidos son **tonos procedurales generados por código**, sin assets de foley, sin capa musical dinámica, sin voces (Miss Bunny y el Banker no suenan a nadie), y la tensión no tiene la capa continua (latido/música por proximidad) que el estándar usa como termómetro.

**(b) El referente élite.** Alien: Isolation construye el terror con el sistema de audio (el alien se oye antes de verse; la música reacciona a la «menace»). DbD: el radio de terror ES una capa musical. Amnesia: The Bunker vive de foley y silencio administrado. La constante: **el modelo acústico y el material acústico son el mismo presupuesto** — de nada sirve propagación perfecta si lo que se propaga es un pitido.

**(c) Veredicto: CERCA** — con la división declarada: modelo A LA ALTURA, material POR DEBAJO. La nota es el promedio honesto de un sistema que ya «piensa» como un juego élite y aún no «suena» como uno.

**(d) Para cerrar la brecha.** Producción de audio (no código): librería de foley con licencia verificada según la política de código abierto primero, capa de tensión por anillos de proximidad (sustituye/complementa el texto de §11), y voces para los dos personajes del bloque. El motor de propagación no necesita tocarse.

## 13. Dirección de dificultad y proceso de balance

**(a) Lo nuestro hoy.** CONSTRUIDO como proceso, y es inusualmente riguroso para el tamaño del equipo: telemetría integrada desde la Etapa 2; sonda de medición dedicada (`probe_escape`) que mide los dos lados de una persecución antes de fijar una cifra; banda de aceptación escrita para la duración de la caza (8–45 s) verificada por la suite (`test_chase_tuning`); cada defecto encontrado jugando se convierte en prueba **antes** de arreglarse (el atasco del pilar de T5 y el «me atrapa de una» de Sr. Stone son hoy tests permanentes); huella dorada que congela la estructura del nivel contra regresiones; y el Threat Director como dificultad adaptativa con topes declarados (nunca contrarresta todo a la vez, nunca gana automáticamente) y niveles por acto. Tres rebajas: (1) **un solo jugador humano** ha probado el juego — todo el «playtest» es Sr. Stone más sondas; (2) no hay opciones de dificultad ni accesibilidad; (3) la divergencia de velocidades de §3 demuestra que la disciplina «los valores viven en un solo lugar» se ha roto al menos una vez entre la tabla aprobada y el código.

**(b) El referente élite.** Los estudios élite balancean con telemetría masiva y playtests externos continuos; DbD ajusta por parche con datos de millones de partidas (y aun así discute cada cifra con su comunidad). Lo transferible a nuestra escala no es el volumen: es el **ciclo** — medir, fijar banda, convertir el fallo en prueba, no tocar dos variables a la vez.

**(c) Veredicto: A LA ALTURA** (como proceso). El ciclo de balance de este proyecto es, proporcionalmente, el de un estudio serio; sus límites son de volumen de jugadores, no de método.

**(d) Para cerrar la brecha.** Reconciliar la tabla de velocidades (una decisión y una re-medición), y conseguir manos externas en cuanto exista una versión presentable del bloque cerrado: dos o tres jugadores que no sean Sr. Stone dirían más que cien sondas sobre legibilidad y miedo.

## 14. Presentación en lo que afecta a la jugabilidad (legibilidad)

**(a) Lo nuestro hoy.** PUBLICADO en cáscara: la v9 viva es el mapa completo en gris («shell»), con la receta de iluminación cruda conviviendo con una deuda registrada — la receta **verificada** (ambiente frío ×3,2, tonemapper fílmico) vive en la página publicada por un ajuste de despliegue, mientras el constructor de `main` aún escribe la receta cruda (ambiente ×0,45, lineal): página y código no dicen lo mismo. La **Zona H vestida** (~300 piezas funcionales, telón rojo, techo, tuberías, haces) existe y fue aprobada por Sr. Stone como estándar de método — **en una rama sin unir**: ninguna zona del juego publicado tiene ese nivel de lectura. El propio diseño del mapa registra dos contradicciones vivas: la alarma del build tiñe la cámara norte con un omni rojo que la Biblia de Arte prohíbe («el rojo solo señala amenaza en puntos pequeños»), y las cámaras de la v9 **siguen detectando** en el Bloque 001 contra la regla dictada hoy (solo visuales salvo con Watcher/Technocrat) — el ajuste está en construcción en su rama. Donde la legibilidad sí funciona hoy: el ₿ naranja como único cálido y faro, las zonas oscuras con su parche de emisión reconocible, y la silueta por geometría en las zonas de estanterías.

**(b) El referente élite.** En RE2 y Dead Space la iluminación es gameplay: decide qué se ve, cuándo y con qué riesgo (la linterna como recurso de atención). Control hace legible lo imposible con contraste y señalética interna coherente. La constante: **el vestido no es decoración tardía; es el sistema de información del jugador**.

**(c) Veredicto: POR DEBAJO.** No como juicio gráfico (fuera de alcance) sino de lectura: hoy el jugador navega un prototipo gris donde las zonas se distinguen por la planta y el sonido, no por el lugar; y hay dos contradicciones regla/build (luz de alarma, cámaras) que el propio proyecto ya tiene diagnosticadas.

**(d) Para cerrar la brecha.** Etapa 5 con el método ya aprobado (vestir zona a zona desde la calibración de H), unir la receta de iluminación a `main` como única fuente, corregir el omni de alarma y aterrizar el ajuste de cámaras. Todo especificado; es volumen de construcción, no decisiones.

---

## LAS TRES FORTALEZAS (con evidencia)

1. **La percepción unificada y los canales justos (§4).** Una sola función de visión para todos los enemigos (`Perception.check()`, llamada por Banco y drones), exposición gradual por postura, sonido propagado por zonas con coberturas, alertas que dan eventos y nunca posiciones. Probada 38/38. Es la arquitectura de Alien: Isolation, construida de verdad.
2. **La persecución medida (§6).** Ataque con los constantes universales de DbD (embestida ×1,5, recuperaciones 2,7/1,5, impulso 1,8 s), captura solo por golpe en Crítico, y la velocidad de caza fijada midiendo ambos lados con sonda, con banda de aceptación 8–45 s dentro de la suite oficial. Ningún defecto de playtest se arregló sin convertirse antes en prueba.
3. **La topología del mapa (§1).** 10.012 m² con doble ruta verificada par a par, nodos dispersos por construcción (anti-3-gen estructural), triple acceso por nodo contra el acampe, cortadores presupuestados en segundos y con distancias mínimas. El mapa ya es un sistema de decisiones, no un contenedor.

## LAS TRES DEBILIDADES (con evidencia)

1. **El cooperativo no existe (§10).** Cero código de red en `main`; el menú publicado anuncia «CO-OP 1-5». Es la promesa pública más grande del juego y su mayor distancia entre diseño y realidad — y arrastra con ella todos los verbos de rescate ya diseñados (estabilizar, liberar, reanimar) que hoy no pueden ocurrir.
2. **El cuerpo y la sensación (§3, §5, §14).** Maniquí de primitivas animado por código, sin animación de ataque/brinco/escondite, Banker sin presencia construida, Miss Bunny sin construir, y las velocidades del jugador fuera de la tabla aprobada (3,5/6,0/1,6 en código contra 2,6/4,0/1,1 aprobadas). Los sistemas funcionan; el juego aún no se *siente*.
3. **La capa de información y sonido real (§11, §12).** Proximidad como texto en vez de latido sonoro, avisos que no distinguen el mando, estados comunicados como etiquetas, y audio de tonos procedurales sin foley ni capa de tensión. Los sistemas de debajo son ricos; lo que llega al jugador es pobre.

## LISTA DE BRECHAS, EN ORDEN DE CIERRE RECOMENDADO

1. **Sistema de Descripción completo en `main`** (§7): unir el paso 1, colocar las 2 computadoras, código de 5 fragmentos y contraseña maestra, inventario en el HUD, y unificar el temporizador (30 vs 45). *Esfuerzo corto, impacto directo en el objetivo central del juego.*
2. **Etapa 4 aterrizada** (§9): los escondites aprobados hoy, cartuchos y pilas según el mapa. *Esfuerzo corto y ya especificado al metro.*
3. **Reglas ya dictadas, reflejadas en el build** (§5, §14): cámaras solo visuales en el 001 (en curso), omni rojo de alarma corregido, receta de iluminación única en `main`. *Coherencia entre lo que el juego promete y lo que hace.*
4. **Reconciliación de velocidades** (§3, §13): decidir tabla o código, y re-medir la banda de persecución con la sonda. *Una decisión y una tarde de medición; cierra la única divergencia spec/código en el núcleo.*
5. **Capa de retroalimentación** (§11): proximidad sonora por anillos, avisos según dispositivo, lenguaje visual de estados. *Convierte sistemas ya buenos en experiencia legible.*
6. **Audio real** (§12): foley con licencia verificada y capa de tensión dinámica sobre el motor de propagación existente. *El motor ya está; falta el material.*
7. **Cuerpos y animación** (§3, §5): jugador y Banker con esqueleto y set por verbo; presentación del Banker; Miss Bunny construida. *La Etapa 3 en su parte mayor: semanas, y es lo que separa «sistemas de élite» de «juego de élite» al tacto.*
8. **Vestido del mapa** (§2, §14): Etapa 5 zona a zona desde la calibración aprobada de H. *Semanas; cierra la legibilidad y la identidad.*
9. **Cooperativo real** (§10): capa de red, réplica y prueba con 2 jugadores antes que con 5. *El proyecto dentro del proyecto: se decide como alcance, no como tarea suelta. Hasta empezarlo, es la brecha que define el techo del juego.*

---

*Fin de la evaluación. Sin cambios de código: este documento es el único archivo producido por la auditoría.*
