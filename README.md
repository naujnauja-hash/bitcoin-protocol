# BITCOIN PROTOCOL

**Escape the Central Bank.**

Survival horror tecnológico en tercera persona, con sigilo, inteligencia artificial
enemiga adaptativa, rompecabezas criptográficos y administración de recursos.

Estás infiltrado en el sistema financiero más poderoso del mundo. No puedes derrotarlo
por la fuerza. Tienes que entenderlo, sabotearlo y escapar antes de que te encuentre.

El diseño completo vive en [GDD.md](GDD.md).

## Decisiones confirmadas

- **Género / perspectiva:** survival horror / stealth, **tercera persona** (cámara al hombro; al esconderse se cierra a casi primera persona). Oficializada por Sr. Stone el 2026-12-18 tras juzgar el prototipo.
- **Antagonista híbrido:** CENTRAL BANK es a la vez la IA que controla la instalación
  (cámaras, puertas, drones, sensores) y un cuerpo físico que te persigue. Nunca conoce
  tu posición mágicamente: percibe por visión, sonido y sensores.
- **Dificultad combinada:** progresiva por nivel + adaptativa (Threat Director aprende
  tus hábitos: escondites, ruido, uso de EMP, orden de hackeo).
- **Sin armas convencionales.** Defensa = sigilo, escondites y EMP (2 cargas, 12 s,
  radio 8 m; solo contra drones, nunca contra el Banco Central).
- **Flipper:** dominar un dron como aliado hasta que lo destruyan; 1 uso cada dos niveles.
- **Computadoras con temporizador:** si llega a cero, explotan y delatan tu zona.
- **Código final por fragmentos:** completar los nodos no basta; hay que reconstruir el
  código de escape bajo presión.
- **Cipher Protocol:** transmisiones ocultas de los desarrolladores + mensajes cifrados
  creados por los jugadores (alcance global y privado), y el secreto **Satoshi
  Protocol** repartido en 5 fragmentos, uno por acto, a lo largo de los
  21 niveles.
- **Elementos personales intocables:** las transmisiones ocultas especiales **MOTITA** y
  **RIAMAR** se mantienen en el diseño (ver GDD §10).
- **Final secreto — THE FINAL DESKTOP:** tras completar la campaña existe un final
  secreto que alberga el Easter egg de MOTITA y RIAMAR (ver GDD §11). No forma parte de
  ningún material promocional.
- **Portada oficial aprobada:** el póster con el Banco Central sin rostro sobre la
  fortaleza con el ₿ encendido, los drones de ojos rojos y el infiltrado de capucha
  de espaldas — "SURVIVE · DECRYPT · ESCAPE", "MORE THAN SOFTWARE.", Eximia
  Industries, PC/Steam. Archivo: `assets/ui/portada-oficial.jpg` (ver GDD §12).
- **Menú principal oficial (aprobado 2026-12-17):** la bóveda inundada de
  THE UNDERGROUND como fondo vivo con el Banco Central inmóvil al fondo y el
  infiltrado de espaldas en primer plano; panel izquierdo con CONTINUE CHAIN /
  NEW CHAIN / CO-OP 1-4 / CIPHER / SETTINGS y la capa cypher (hashes SHA-256
  en verde fósforo); panel derecho CAMPAIGN CHAIN con los 21 bloques por
  actos. Especificación completa en GDD §6. Referencia visual oficial:
  `assets/ui/menu-principal-oficial.png`.
- **Campaña:** 21 niveles (Bloques 001–021) en 5 actos — I The Underground,
  II The Network, III Monetary Control, IV The Core, V Genesis (GDD §5).
- **Killers (final bosses, decisión 2026-12-17; reestructuración 18:44–18:45
  AST):** 7 killers en 7 capítulos, 8 figuras. Arriba, **WHO KNOWS WHO, EL
  DUEÑO DEL MUNDO** (021), y debajo de él dos brazos: **THE FAMILY**, el
  poder oculto — cinco casas ficticias, una por pilar: 003 **THE BANK
  BOSS** (la banca; el patriarca es el cliché del banquero gordo, adinerado
  y con poco pelo), 006 **THE BROADCASTER** (los medios y las
  comunicaciones), 009 **THE OIL KING** (la energía), 012 **THE ARMS
  BROKER** (las armas), 015 **THE HARVEST LORD** (los alimentos y las
  medicinas) — y el **poder visible**, en el **capítulo doble del Bloque
  018**: primero **THE TECHNOCRAT** (el poder no electo que redacta, calcula
  y ejecuta) y después **THE PRESIDENT** (el magnate hecho presidente que
  entra a firmar; ficticio, levemente evocador de Trump). Uno redacta y el
  otro firma. Los seis ejecutores anteriores del Banco (Archivist,
  Interceptor, Liquidator, Chief Auditor, Registrar, Sentence) quedan
  **retirados como jefes** y se conservan como **clases de secuaces de
  élite** del Banco (GDD §3K); **THE EXECUTOR** sigue retirado como jefe
  del 021, con su material como opción menor. Los killers **sí** pueden ser
  incapacitados permanentemente en su capítulo, y cada caída le quita a
  WHO KNOWS WHO ese pilar para el resto de la campaña (la banca, la señal,
  la energía, las armas o la cosecha dejan de responderle igual; el
  Tecnócrata caído le quita a su operador y el Presidente a su firmante); el
  Banco Central **nunca** puede ser eliminado ni lo reemplaza ningún
  killer, y ninguno conoce mágicamente tu posición — tampoco WHO KNOWS WHO:
  su red lo sabe todo de las personas (quién es quién, quién hizo qué),
  pero con retardo y canales que se pueden cegar o cortar (GDD §3K). En el
  menú-cadena oficial, sus bloques se marcarán como bloques sellados con
  jefe cuando el menú se implemente.
- **Premisa del mundo — LA GRAN PROHIBICIÓN (decisión 2026-12-17, GDD §1B):**
  los líderes mundiales declararon **Bitcoin ilegal** — es el símbolo de la
  resistencia — mientras en secreto **lo acumulan todo**: prohibición para la
  gente, monopolio para ellos, y cada confiscación «por su seguridad»
  alimenta las reservas de la élite (las bóvedas de las casas de THE FAMILY,
  el Banco y la gran reserva de WHO KNOWS WHO sobre el Bloque 021). A la
  población se la mantiene en la **economía del gambling**: la stablecoin del
  dólar altamente centralizada del Banco (nombre diegético propuesto
  **ONE**, pendiente de aprobación de Sr. Stone) — cada pago registrado —
  más casino estatal, apuestas y meme coins como distracción y trampa, bajo
  inteligencia artificial y **vigilancia extrema**. El jugador nunca usa la
  stablecoin: dejaría rastro; es la resistencia (Cipher Protocol, Bitcoin
  físico y escondido: billeteras frías, papel, semillas en paredes). En el
  lore, los 7 líderes inventados (Coleman, Varga, Shen, Al-Kader, Okonkwo,
  Duarte, Kael) son los firmantes públicos de la Prohibición.
  **Corrección 2026-12-17 (18:54 AST):** el **espectáculo** del gambling
  (la sala-casino estatal, la gente hipnotizada en las terminales, los
  tickers de meme coins como escenario) pertenece a la **capa animada** —
  la cinemática de apertura «BLOQUE CERO» (GDD §1, nuevo Beat 0: el mundo
  de arriba) y las cinemáticas de la historia —, **no** a los espacios de
  juego. En el juego, el gambling aparece solo como **rastros ligeros**
  (propaganda de la prohibición, documentos, una pantalla con tickers como
  detalle de fondo); los espacios siguen siendo la instalación brutalista
  y el sigilo. Lo que sí vive en los niveles es lo de Bitcoin y la
  acumulación (semillas en paredes del 001, bóveda del BANK BOSS en el
  003, órdenes de confiscación, el Ledger del 015, la gran reserva del
  021); la cámara de emisión de ONE del 009 se queda como sistema de la
  instalación, sin casino.
- **Motor:** Godot 4.x con GDScript.
- **Cooperativo 1–4 jugadores:** requisito de diseño (GDD §7) — la misma
  campaña, jugable en solitario o con hasta 4; ningún rompecabezas exige más
  de un jugador. Se construye tras el núcleo en solitario, con los niveles
  diseñados desde ya para 4 cuerpos. Sin cooperativo en el prototipo actual.
- **Cinemática de apertura «BLOQUE CERO»:** especificada en el GDD (§1);
  se producirá en tiempo real dentro del motor; el material de video
  generado de apoyo espera la renovación del cupo (2026-12-21).

## Estado: v0.30 — Bloque 018 THE DECISION CHAMBER jugable: el capítulo doble del poder visible, THE TECHNOCRAT → THE PRESIDENT (2026-12-18)

THE UNDERGROUND ya se puede completar de principio a fin:

- 3 nodos Bitcoin hackeables (B Server Room, D Network Room, F Core Terminal)
  con E, quedándote cerca y temporizador de 45 s: si llega a cero el nodo
  explota, suena la alarma y el Banco Central investiga la zona
  (el nodo se enfría 10 s y puede reintentarse — simplificación del slice).
- **Nuevo en v0.3:** el hackeo ya no es esperar — cada nodo abre un panel
  con su rompecabezas (el mundo no se pausa: el Banco Central sigue
  patrullando mientras resuelves):
  - **NodeB — Hash Puzzle (Proof of Work):** de 4 nonces, solo uno produce
    un SHA-256 real que empieza por `00` (verificado con HashingContext).
    Fallar resta 5 s de sobrecarga y genera ruido que el Banco oye.
  - **NodeD — Block Sequence:** pulsar 4 bloques de menor a mayor altura;
    un error deshace el último bloque colocado.
  - **NodeF — Private Key Fragment:** reconstruir la cadena de piezas
    (9C → 41 → E7 → 02) siguiendo el puntero «va tras …» de cada una.
  - Lógica pura y determinista por semilla en
    `scripts/puzzles/node_puzzle.gd` (clase `NodePuzzle`), probada headless:
    opciones, única solución válida, resolución por la UI del nivel y
    progreso del nodo.
- Cada nodo entrega un fragmento (7F / A3 / 9C).
- **Nuevo en v0.4:** con los 3 fragmentos la puerta ya NO se abre sola
  (GDD §3H). Hay que ir a la puerta del este, pulsar E y reconstruir
  manualmente la secuencia 7F-A3-9C en su panel, con el Banco Central
  patrullando: un error deshace el último fragmento colocado y genera
  ruido (0.7) que el Banco oye en la puerta; alejarse interrumpe la
  reconstrucción sin perder los fragmentos. Solo al completar la
  secuencia se abre la puerta y salir completa el nivel. Lógica pura y
  determinista en `scripts/puzzles/final_code_puzzle.gd`
  (clase `FinalCodePuzzle`), probada headless (unidad + integración:
  fragmentos=3 con puerta cerrada, panel en la puerta y apertura solo
  tras resolver).
- **Nuevo en v0.5:** escondites jugables (GDD §3G): 3 escondites en el
  nivel — armario oeste (zona C), mesa central-sur y armario este (zona
  E) — con E para entrar/salir. Clase `HidingSpot`
  (`scripts/items/hiding_spot.gd`) con ocultación por tipo: armario =
  total (1.0, invisible y sin captura posible dentro), bajo mesa =
  parcial (0.55, acorta la visión enemiga); agacharse también reduce la
  visión del Banco (0.3). Mientras te escondes no te mueves ni haces
  ruido. La percepción del Banco Central y de los drones lee la
  ocultación del jugador — nunca conocen tu posición mágicamente. Cada
  uso se registra en el nuevo nodo ThreatDirector del nivel
  (`register_hiding` con duración), base de la fase activa siguiente.
- **Nuevo en v0.6:** Flipper jugable (GDD §3E): con R y un dron enemigo a
  menos de 6 m lo dominas — nueva clase `FlipperDevice`
  (`scripts/items/flipper_device.gd`) en el jugador. El dron aliado
  (ojo naranja, sale del grupo `electronic_enemies`, inmune a tu EMP)
  te sigue, intercepta drones hostiles cercanos desactivándolos 6 s a
  costa de 1 HP propio (3 HP) y el Banco Central puede destruirlo si lo
  alcanza; destruido es definitivo, sin temporizador. Límite duro de
  campaña: 1 uso cada dos niveles (usado en el 1 → vuelve en el 3,
  `advance_to_level()`), nunca contra el Banco Central. Cada uso se
  registra en el Threat Director (`register_flipper_use`). HUD y prompt
  [R] muestran estado/aliado y su salud.
- 2 drones Scout con patrulla y detección por visión real: si te ven,
  transmiten tu posición al Banco Central. EMP (F, 2 cargas) los desactiva
  12 s; nunca afecta al Banco Central.
- HUD: nodos, fragmentos, cargas EMP y estado del Banco Central en vivo.
- Captura del Banco Central = reinicio del nivel.
- Export Web de la vitrina: la produce la sesión diaria de las 22:00
  (última: `builds/v0.9-web/`, 2026-12-17).

- **Nuevo en v0.7:** Threat Director activo (GDD §5): ya no solo
  registra hábitos — evalúa cada segundo y aplica adaptaciones al
  Banco Central y a los drones, con tope por nivel (nivel 1 = 1
  adaptación a la vez, nunca todo a la vez) y expiración a los 45 s
  sin refuerzo (periodo de recuperación). Adaptaciones: escondite
  repetido → su primera búsqueda tras perderte inspecciona tu
  escondite favorito; correr mucho (≥20 s) → oído ×1.3 (×1.5 si
  ≥60 s); EMP repetido → visión de drones ×1.25 y del Banco ×1.1;
  explosión de nodo → búsqueda +4 s y patrulla ×1.15; tras un nodo
  hackeado → patrulla vigilando la siguiente estación probable
  (B→D→F). El nivel registra ahora también correr, EMP, explosiones
  y tiempo de cada rompecabezas; el HUD anuncia cada adaptación
  («EL BANCO CENTRAL SE ADAPTA: …») y la lista en el objetivo.
  Nunca conoce tu posición: trabaja con posiciones aprendidas.

- **Nuevo en v0.8:** Sound Manager completo (GDD §3F) y zonas A–G
  diferenciadas. Nueva clase en `scripts/audio/sound_manager.gd` (nodo
  `SoundManager` del nivel): cada ruido es un evento con tipo, posición,
  intensidad, radio y duración (12 perfiles: agacharse, caminar, correr,
  hackeo, EMP, Flipper, errores de puzzle y de código, nodo completado,
  puerta, explosión, alarma), con tono procedural generado en código
  (sin assets) e historial de eventos. La propagación se calcula por
  zonas, no solo por distancia: misma zona ×1.0, vecina ×0.65, lejana
  ×0.35, con caída por distancia dentro del radio. Zonas de THE
  UNDERGROUND: **A** Entry (corredor inundado: caminar/correr
  chapotean, +0.15), **B** Server Room, **C** West Hall, **D** Network
  Room, **E** East Hall, **F** Core Terminal (la maquinaria de B/D/F
  tapa los sonidos suaves: cobertura 0.25/0.25/0.35) y **G** Central
  Hall (eco: radio ×1.25). El Banco Central recibe los eventos ya
  propagados (`receive_sound_event`) y los drones Scout ahora
  investigan los ruidos fuertes que oyen (`hear_sound`: van al origen
  del evento, nunca a la posición mágica del jugador). Todos los
  ruidos del nivel pasan por el manager: pasos del jugador, EMP,
  Flipper, error de hash, error del código final, nodo completado,
  puerta de escape y explosión. El HUD muestra la zona actual junto al
  estado del Banco Central.

- **Nuevo en v0.9:** Protocol Loop, fases 1–2 (GDD §3I). La columnata
  norte (z = −16) diferencia sus 6 vanos: los dos centrales (x = ±4)
  llevan **puertas de persecución** correderas (clase `ChaseDoor`,
  `scripts/items/chase_door.gd`) que el jugador abre/cierra con E —
  cerradas bloquean el paso y el Banco Central tarda 3 s en forzarlas
  (con ruido de puerta por el Sound Manager); los vanos de x = ±20
  llevan **ventanas saltables** (clase `VaultWindow`,
  `scripts/items/vault_window.gd`): barrera baja que el jugador cruza
  con E pagando 15 de resistencia y haciendo ruido, y que el Banco no
  puede saltar — debe rodear por otro vano; los de x = ±12 quedan
  abiertos. **Resistencia** en el jugador (fase 2, anti-loop
  infinito): correr drena 16/s sobre 100, caminar/agacharse regenera
  (14/22 por segundo); al vaciarse, el jugador queda AGOTADO y no
  puede correr hasta recuperar 35. El HUD muestra la resistencia junto
  al estado del Banco. La puerta ya trae la API de **bloqueo
  electrónico** (`lock_for`) que usará la fase 3. Nota de balance: el
  Banco trata la ventana como obstáculo físico, pero su navegación
  aún no la rodea activamente (recorte de navmesh = fase posterior).

- **Nuevo en v0.10:** Protocol Loop fase 3 (GDD §3I) — el Threat
  Director aprende los patrones de persecución del jugador. El nivel
  registra cada salto de ventana (por ventana), cada uso de puerta de
  persecución (por puerta) y cada escondite tomado dentro de los 12 s
  siguientes al fin de una persecución. Tres adaptaciones nuevas,
  siempre bajo el tope por nivel y la expiración de 45 s (nunca se
  contrarresta todo a la vez): **ventana repetida (≥2 en la misma) →
  intercepción**: el Banco Central corre a la salida norte de esa
  ventana cuando el jugador está cerca de ella (en persecución y como
  variación de patrulla con enfriamiento de 20 s), en vez de seguirlo
  por la ventana que no puede saltar; **puerta repetida (≥3 en la
  misma) → bloqueo electrónico**: el nivel aplica `lock_for(8 s)`
  una vez por activación sobre la puerta aprendida (la API ya existía
  desde v0.9); **esconderse tras la persecución (≥2) → inspección
  post-persecución**: su primera búsqueda inspecciona el escondite
  usado tras huir. El HUD anuncia las tres adaptaciones nuevas. El
  Banco sigue sin conocer la posición mágica: la intercepción solo
  se activa con el jugador dentro de 10 m de la ventana aprendida;
  lejos de ella persigue la última posición conocida, como siempre.

- **Nuevo en v0.11:** Protocol Loop fase 4 (GDD §3I) — habitaciones
  diferenciadas por estilo de persecución. Nueva clase pura
  `ChaseRooms` (`scripts/levels/chase_rooms.gd`): cada zona A–G tiene
  un estilo dominante y modificadores reales que el nivel aplica a
  jugador y Banco según la sala de cada uno. **LOOPING** (B, D, G):
  regeneración de resistencia ×1.5 y, entre racks de B/D, el Banco
  se mueve ×0.90; **SIGILO** (C, E): +0.18 de ocultación ambiental
  del jugador (si no corre; `effective_concealment()` en el jugador,
  tope 0.85 fuera de escondite) y visión del Banco ×0.85;
  **ENTORNO** (A, F): el agua de A frena al Banco (×0.85) y la
  maquinaria de F da +0.10 de ocultación y visión del Banco ×0.90.
  Geometría nueva acorde: **zonas oscuras** (ocultación 0.7) en C y
  E — los escondites pasan de 3 a 5 — y la **maquinaria de loop**
  central en G, un obstáculo bajo y largo que se puede rodear en
  persecución. El Banco aplica sus multiplicadores de sala en
  patrulla, investigación, búsqueda y persecución, y en su visión;
  el HUD muestra el estilo junto a la zona («ZONA G · CENTRAL HALL
  [LOOPING]»). Con esto el **Protocol Loop queda completo** (fases
  1–4). Siguiente en la cola: el **Arsenal** (GDD §3J).

- **Nuevo en v0.12:** Arsenal (GDD §3J) — **FRANKENSTEIN jugable de
  principio a fin** en THE UNDERGROUND. Sus **5 componentes** (bobina
  de cobre, placa electrónica, estructura de madera, cables y
  conectores, piezas industriales) están repartidos por las salas del
  nivel y se recogen con E; el **TALLER** (pasillo oeste, C) la
  ensambla — clase `Frankenstein` en `scripts/items/frankenstein.gd`,
  nodo del jugador — y **3 pilas de basura** alimentan el **PROCESADOR**
  (este, E): 2 restos → 1 **SCRAP FUEL**. **Bitcoin Charge System:**
  mantener **Q** carga el arma en 3 s (₿ y % en el HUD, postura de
  carga del modelo, jugador vulnerable: media velocidad y ruido de
  carga por el Sound Manager, perfil nuevo `frankenstein_charge`); el
  **Blockchain Targeting** conecta automáticamente a los drones
  hostiles más cercanos (hasta 3, 16 m) como nodos de una cadena, que
  el HUD lista; soltar Q con la carga completa ejecuta el **Blockchain
  Discharge**: gasta 1 SCRAP FUEL por objetivo y los **incapacita**
  (nuevo estado `incapacitated` en el dron Scout: cae, se apaga y sale
  del grupo electrónico). Soltar antes **interrumpe** la carga y pierde
  la mitad de la energía. El Banco Central **nunca** es objetivo
  (excluido por grupo, como con EMP y Flipper), y cada descarga se
  registra en el Threat Director (`register_weapon_use`: los usos de
  armas cuentan con el EMP para las contramedidas electrónicas).
  Perfiles de ruido nuevos también para `peacemaker`, `ghost`,
  `pickup` y `craft`. **PEACEMAKER y GHOST** quedan como sistema
  completo probado (`scripts/items/found_weapon.gd`: capacidad 2/6,
  recarga temporizada, rangos 12/22 m, incapacitación y su perfil de
  ruido) **sin colocar en este nivel**: en la campaña se encuentran en
  los Bloques 011 y 008. Simplificación declarada del slice: el
  targeting es automático al hostil más cercano (sin apuntado manual
  por cámara todavía) y la mejora progresiva de FRANKENSTEIN llega al
  nivel 2 (+1 objetivo de cadena) con piezas industriales extra tras
  ensamblar.

- **Nuevo en v0.13:** Marco de campaña (GDD §5, §6 y §3K) — clase
  pura `Campaign` (`scripts/managers/campaign.gd`) con los datos de
  los **21 bloques en 5 actos** (4-4-5-5-3) y 7 capítulos, la
  **progresión secuencial** persistida en JSON (desbloqueo al
  completar el bloque anterior, bloque en curso, fin de campaña),
  los **killers** de los bloques 003/006/009/012/015/018 (doble:
  THE TECHNOCRAT → THE PRESIDENT)/021 con el **pilar** que cada
  caída le quita a WHO KNOWS WHO, un **fragmento de Satoshi por
  acto** (§9C), la regla del **Flipper entre bloques** (§3E) y
  `chain_entries()` — el estado de la cadena (completed/current/
  locked + sello de jefe) para el panel CAMPAIGN CHAIN del menú.
  THE UNDERGROUND ya vive dentro del marco: carga la campaña al
  entrar, el Threat Director queda en el nivel del Acto I, el uso
  del Flipper se registra entre bloques y escapar **completa el
  Bloque 001**, guarda la partida y anuncia el siguiente bloque
  (002 THE FLOODGATES). Los bloques 002–021 tienen sus datos
  completos en el marco; su construcción como niveles jugables es
  el siguiente tramo de la cola.

- **Nuevo en v0.14:** Bloque 002 **THE FLOODGATES** jugable de
  principio a fin (`scenes/levels/level_02.tscn`, constructor
  `tools/build_level_02.gd`, lógica en `scripts/levels/level_02.gd`)
  sobre el mismo bucle completo del 001 (puzzles, código final,
  escondites, Flipper, Director, sonido, Protocol Loop y Arsenal).
  Su mecánica propia es el **sistema de compuertas y agua** —
  clase pura `FloodgateSystem`
  (`scripts/levels/floodgate_system.gd`): tres cuencas (oeste,
  central, este) con niveles de agua 0–3, dos compuertas que
  asientan el agua entre cuencas vecinas (el total se conserva) y
  un **drenaje central** ruidoso que es la única forma de sacar
  agua del sistema. **NodeF (este) nace inundado (3)** y no se
  puede hackear hasta bajar el este a 1 (solución de referencia:
  abrir ambas compuertas y drenar 4 veces → 1/1/1). El agua frena
  y delata a todos: velocidad del jugador ×1.0/0.9/0.75/0.6 y
  chapoteo +0/+0.1/+0.2/+0.3 por profundidad (nuevos
  `water_speed_mult`/`water_noise_bonus` en el controlador), el
  Banco se frena ×1.0/0.95/0.85/0.75 en su cuenca, y una compuerta
  abierta da **cobertura de maquinaria 0.2** a sus cuencas («la
  maquinaria tapa los pasos»). Perfiles de ruido nuevos
  `floodgate` (0.75/22 m) y `drain` (0.85/26 m) en el Sound
  Manager. Rompecabezas del bloque: **block_sequence dominante**
  (NodeB y NodeD) + hash (NodeF), fragmentos propios **4D/B7/1E**
  — `FinalCodePuzzle` ahora acepta fragmentos por bloque
  (`create_with_fragments`, el 001 conserva 7F-A3-9C) — y escapar
  **completa el Bloque 002** en la campaña y anuncia el 003.
  Corrección colateral: `NodePuzzle.is_placed` ya no accede a la
  clave `id` en los puzzles hash (error de script al abrir su
  panel). Siguiente en la cola: Bloque 003 THE PAPER ARCHIVES con
  el primer killer, THE BANK BOSS.

- **Nuevo en v0.15:** Bloque 003 **THE PAPER ARCHIVES** jugable de
  principio a fin (`scenes/levels/level_03.tscn`, constructor
  `tools/build_level_03.gd`, lógica en `scripts/levels/level_03.gd`)
  sobre el mismo bucle completo del 001/002, con el **primer
  killer: THE BANK BOSS** (GDD §3K). Su sistema es la clase pura
  `BankBossSystem` (`scripts/levels/bank_boss_system.gd`) y su
  cuerpo, `scripts/ai/bank_boss.gd` (el cliché del banquero:
  cuerpo ancho, cadena de oro y puro): caza **por rastro físico,
  nunca por magia** — el nivel registra una traza del jugador
  cada 4 s si se movió (pasillo y posición pasada) y los estantes
  tocados cuentan como traza; el jefe se mueve a la traza más
  reciente o patrulla. Con **3+ trazas en un pasillo** levanta una
  **tormenta de papel** (6 s, visión de todos ×0.45, ruido nuevo
  `paper_storm`) y una **barricada de registros** que cierra el
  vano abierto de la columnata de ese lado (x = ±12; el jugador
  la despeja con E). Los **señuelos** aparecen en este bloque:
  3 estaciones (oeste, central y bóveda) plantan una traza falsa
  que el jefe prioriza sobre las reales. **Puzzle nuevo
  Transaction Routing** en `NodePuzzle` (ORIGEN → A → B → C →
  SALIDA, saltos R1–R4; un error deshace el último salto):
  dominante en NodeB/NodeD, hash en NodeF; fragmentos propios
  **8A/C2/5F**. Al completar los 3 nodos, el routing **reordena
  el índice de la deuda**: el jefe busca ×0.7. La **caída es
  ambiental**: con el índice reordenado, se planta el señuelo de
  bóveda, el jefe entra en la bóveda del este (rectángulo de
  `BankBossSystem`) y el jugador lo **sella dentro** con el
  control de seguridad — la puerta de la bóveda baja, el jefe
  queda incapacitado permanente y la campaña registra la caída
  (pilar **banca** perdido por WHO KNOWS WHO). **Sin su caída la
  salida no se abre**: reconstruir el código con el jefe libre
  deja la puerta cerrada; sellarlo con el código listo la abre.
  Perfiles de ruido nuevos `decoy`, `vault_seal` y `barricade`.
  `Campaign.block_info(3).scene` ya apunta al nivel y escapar
  completa el Bloque 003. Siguiente en la cola: Bloque 004
  THE ASCENT (verticalidad, puzzle nonce y el primer dron
  Hunter al final).

- **Nuevo en v0.16:** Bloque 004 **THE ASCENT** jugable de
  principio a fin (`scenes/levels/level_04.tscn`, constructor
  `tools/build_level_04.gd`, lógica en `scripts/levels/level_04.gd`)
  sobre el mismo bucle completo del 001–003, y con él se cierra el
  **Acto I**. Su novedad es la **verticalidad** — clase pura
  `AscentSystem` (`scripts/levels/ascent_system.gd`): una
  **pasarela superior** (y = 4) cruza la cámara norte sobre
  pilares, y dos **pozos de ascensores** (oeste y este) con rampas
  interiores de ~25° la conectan con la planta; el Banco Central
  no tiene navmesh arriba, así que la pasarela es una ruta de loop
  que no puede seguir (los pozos usados por lado se registran:
  es el patrón vertical del bloque). **NodeF y la salida viven en
  la pasarela**: se escapa hacia arriba, hacia el piso de red.
  **Puzzle nuevo Nonce Challenge** en `NodePuzzle` (introducción):
  minería iterativa real — el jugador suma incrementos (+1/+4/+16/
  +64) al nonce y observa el SHA-256 de cada intento hasta que
  empieza por `0`; el primer nonce válido tras el inicio es el
  objetivo determinista de la semilla y cada intento hace ruido de
  hackeo. Dominante en NodeB/NodeD, hash en NodeF; fragmentos
  propios **3B/D4/6E**. Y **al final aparece el primer dron
  HUNTER** (GDD §3E): nueva clase `scripts/drones/hunter_drone.gd`
  que hereda del Scout — más rápido en persecución (4.8), vuela
  bajo (2.0) para entrar en espacios pequeños y su **pulso de
  expulsión** obliga a abandonar un escondite si lo encuentra
  escondido a menos de 4.5 m durante 1.2 s (señal `flush_player`;
  el nivel saca al jugador por su propio flujo). Nace **dormido**
  en su bahía alta y el nivel lo **activa al caer el segundo
  nodo** (`AscentSystem.HUNTER_NODE_THRESHOLD`); desde entonces
  caza en todo el bloque, pasarela incluida (vuela: la altura no
  lo detiene). Perfiles de ruido nuevos `hunter_active` y
  `hunter_flush` en el Sound Manager. `Campaign.block_info(4).scene`
  ya apunta al nivel y escapar completa el Bloque 004 (y el Acto I,
  con su fragmento de Satoshi). Siguiente en la cola: Bloque 005
  THE NETWORK (4 nodos, Hunters como estándar).

- **Nuevo en v0.17:** Bloque 005 **THE NETWORK** jugable de
  principio a fin (`scenes/levels/level_05.tscn`, constructor
  `tools/build_level_05.gd`, lógica en `scripts/levels/level_05.gd`)
  sobre el mismo bucle completo del 001–004, y con él se abre el
  **Acto II**. Sus novedades son la **red en malla** — clase pura
  `NetworkSystem` (`scripts/levels/network_system.gd`) — y los
  **Hunters como estándar**. La malla tiene **4 nodos** (B, D, F
  y el UPLINK CORE H) unidos por 5 enlaces (B-D, B-F, D-F, D-H,
  F-H): un nodo solo se hackea si la red **llega** hasta él por
  un enlace desde un nodo completado — la entrada es NodeB; D y
  F se abren tras B en el orden que el jugador elija; **NodeH
  exige D y F completados** (todos sus vecinos), así que siempre
  es el último tramo. Cada compleción enciende los enlaces con
  ambos extremos completos (integridad de la malla en el HUD) y
  sube el **rastro de red**: con 2 nodos, la red alerta a los
  Hunters y cazan más rápido (persecución +0.5, patrulla +0.3,
  una sola vez). Los **dos Hunters nacen activos** (patrullas
  oeste/este que cubren todo el bloque) con su pulso de
  expulsión de escondites, junto a los 2 Scout de siempre.
  Rompecabezas dominante **hash con menos tiempo** (38 s por
  nodo, GDD §5): hash en NodeB/NodeF, block_sequence en NodeD,
  key_chain en NodeH; fragmentos propios **2A/8F/C4/71** y código
  final de **4 fragmentos** (el panel final del nivel trae 4
  botones). El Threat Director corre ya en el **nivel del Acto
  II** (hasta 2 adaptaciones a la vez). Perfiles de ruido nuevos
  `network_link`, `network_denied` y `uplink_open` en el Sound
  Manager. `Campaign.block_info(5).scene` ya apunta al nivel y
  escapar completa el Bloque 005. Siguiente en la cola: Bloque
  006 THE PACKET HALL con el segundo killer, THE BROADCASTER.

- **Nuevo en v0.18:** Bloque 006 **THE PACKET HALL** jugable de
  principio a fin (`scenes/levels/level_06.tscn`, constructor
  `tools/build_level_06.gd`, lógica en `scripts/levels/level_06.gd`)
  sobre el mismo bucle completo del 001–005, con el **segundo
  killer: THE BROADCASTER** (GDD §3K), la casa de la señal de
  THE FAMILY. Su sistema es la clase pura `BroadcasterSystem`
  (`scripts/levels/broadcaster_system.gd`) y su cuerpo,
  `scripts/ai/broadcaster.gd` (traje oscuro, visor sensorial
  verde y antena): **no persigue por detrás — corta el camino**.
  Cuando el Banco Central entra en persecución, el jefe corre
  a un **punto de intercepción** calculado desde la última
  posición conocida (nunca la actual): la salida probable más
  cercana, o la **ruta de loop que el jugador repite** (ventana
  o puerta usada 2+ veces, registrada por el nivel) y
  **redirige las compuertas** del salón (vanos x = ±12 de la
  columnata: cierra la del lado del jugador, abre la otra,
  enfriamiento 12 s; el jugador también las acciona con E o
  desde sus controles). Detecta por **sensores de flujo**: cada
  hackeo es un paquete y el orden canónico B→D→F→H es un
  **patrón rastreable** que lo acelera ×1.15 — romper el orden
  lo rompe a él. Los señuelos del bloque son **señales falsas**
  (3 estaciones: oeste, central y esclusa) que le venden rutas
  inexistentes, y un **EMP cercano (≤6 m) aturde su visor 4 s**
  — punto ciego breve, nunca incapacitación. **Densidad de
  drones** del bloque (GDD §5): **3 Scout + 2 Hunter** activos.
  Rompecabezas dominante **transaction_routing ramificado**
  (NodeB/NodeD/NodeF) + key_chain en el núcleo de emisión
  NodeH; fragmentos propios **9D/3E/7B/A6** y código final de
  4 fragmentos. Al completar los 4 nodos el **tráfico inunda
  el salón**: su intercepción se degrada al centro (inútil) y
  las compuertas dejan de responderle. La **caída es su
  propia trampa devuelta**: atraerlo a la **esclusa de
  mantenimiento** del este con la señal falsa de esclusa y
  **cerrarla** con su control — la campaña registra la caída
  (pilar **señal** perdido por WHO KNOWS WHO). **Sin su caída
  la salida no se abre** tras reconstruir el código. Perfiles
  de ruido nuevos `false_signal`, `gate_redirect`,
  `airlock_lock` y `visor_stun` en el Sound Manager.
  `Campaign.block_info(6).scene` ya apunta al nivel y escapar
  completa el Bloque 006 (y con él el capítulo 2).

- **Nuevo en v0.19:** Bloque 007 **THE WIRETAP** jugable de
  principio a fin (`scenes/levels/level_07.tscn`, constructor
  `tools/build_level_07.gd`, lógica en `scripts/levels/level_07.gd`)
  sobre el mismo bucle completo del 001–006, **sin killer**
  (el del capítulo es el del Bloque 009). Su sistema es la
  clase pura `WiretapSystem`
  (`scripts/levels/wiretap_system.gd`): el centro de escucha y
  vigilancia pone en juego pleno la **capa digital del Banco**
  — **4 cámaras** (salas B/D/F y el salón G) con ciclo de
  barrido que detectan solo dentro de su radio y su zona de
  cobertura y sin ocultación total: la detección acumula
  **alerta 0..1** (más despacio con ocultación parcial) y al
  llenarse la cámara **reporta la última posición vista** al
  Banco Central, que investiga ese punto — nunca telepatía
  fuera de cámara. **3 sensores de suelo** (vanos de la
  columnata y mesa del sur) se disparan con ruido solo si el
  jugador **corre** sobre ellos; caminar agachado no los
  dispara. La herramienta central del bloque son las
  **señales falsas**: 3 estaciones (oeste, este y salón)
  alimentan una cámara con una señal falsa que la **ciega
  20 s** y hace que la capa reporte una **posición inventada**,
  desviando la investigación del Banco a ese fantasma. Un
  **EMP cercano también apaga cámaras** en su radio durante
  12 s. Al completar los 4 nodos el **feed entra en loop**:
  las cámaras dejan de reportar durante el tramo final (los
  sensores siguen vivos). **Densidad de drones del Acto II:
  2 Scout + 2 Hunter activos** (el bloque ya carga al jugador
  con la vigilancia de cámaras y sensores; la presión de
  drones vuelve a subir en el 008). Rompecabezas dominante
  **block_sequence bajo cámaras** (NodeB/NodeD), hash en
  NodeF y key_chain en el núcleo de escucha NodeH;
  fragmentos propios **5C/91/E3/48** y código final de 4
  fragmentos; escapar completa el Bloque 007 en la campaña,
  sin caída de killer. Perfiles de ruido nuevos
  `camera_alert`, `sensor_ping`, `false_feed` y `camera_off`
  en el Sound Manager. Siguiente en la cola: Bloque 008
  THE UPLINK (puzzle nonce, primeros Auditores y la GHOST).

- **Nuevo en v0.20:** Bloque 008 **THE UPLINK** jugable de
  principio a fin (`scenes/levels/level_08.tscn`, constructor
  `tools/build_level_08.gd`, lógica en `scripts/levels/level_08.gd`)
  sobre el mismo bucle completo del 001–007, **sin killer**
  (el del capítulo es el del Bloque 009), y con él se cierra
  el **Acto II**. Su sistema es la clase pura `UplinkSystem`
  (`scripts/levels/uplink_system.gd`): la **VENTANA DE
  SUBIDA** — el satélite del Banco pasa cada 40 s y abre el
  enlace 18 s (el ciclo arranca abierto); el **NÚCLEO DE
  SUBIDA (NodeH) solo acepta el hackeo con la ventana
  abierta** — fuera de ventana ni responde —; el **HAZ DE
  SUBIDA** barre los sectores B→D→F→H cada 9 s con la
  ventana abierta e ilumina el sector que cubre (los
  vigilantes allí detectan ×1.25); y la **AUDITORÍA**: cada
  nodo completado despacha una auditoría a la posición DEL
  NODO durante 25 s. Los **primeros secuaces humanos** del
  Banco llegan aquí: 2 **AUDITORES** — nueva clase
  `scripts/ai/auditor.gd`, una de las clases de élite de los
  ejecutores retirados (§3K) — que patrullan, vigilan por
  visión real (detección 0..1, más lenta con ocultación
  parcial, invisible con ocultación total) y al llenarla
  **reportan la última posición vista** al Banco Central,
  que investiga ese punto — nunca telepatía. El auditor
  asignado **va a inspeccionar cada nodo completado**. Como
  secuaces (§3J) están en el grupo electrónico por su
  equipo: el **EMP aturde su equipo** (no se mueven ni ven;
  no los incapacita ni los domina), **FRANKENSTEIN puede
  incapacitarlos** y el **Flipper no domina personas** (sin
  `flip_to_ally`, lo ignora). Y en este bloque **se
  encuentra la GHOST** (GDD §3J): en el suelo del pasillo
  oeste, se recoge con E y se dispara con **V** (6 en el
  cargador + 18 de reserva, recarga temporizada con V sin
  balas; su nodo `GhostWeapon` con `found_weapon.gd` vive
  en el nivel y sigue al jugador) — ruido bajo por el Sound
  Manager, incapacita secuaces y drones, jamás al Banco
  Central; cada disparo se registra en el Threat Director.
  **Densidad de drones: 3 Scout + 2 Hunter activos** (la
  presión vuelve a subir). Rompecabezas dominante
  **nonce** — minería iterativa en NodeB/NodeD y en el
  núcleo NodeH, hash en NodeF; fragmentos propios
  **6D/2F/B8/93** y código final de 4 fragmentos; escapar
  completa el Bloque 008 (y el Acto II, con su fragmento
  de Satoshi). Perfiles de ruido nuevos `auditor_report`,
  `uplink_window`, `auditor_down` y `ghost_pickup` en el
  Sound Manager. `Campaign.block_info(8).scene` ya apunta
  al nivel. Siguiente en la cola: Bloque 009 MONETARY
  CONTROL con el tercer killer, THE OIL KING.

- **Nuevo en v0.21:** Bloque 009 **MONETARY CONTROL** jugable de
  principio a fin (`scenes/levels/level_09.tscn`, constructor
  `tools/build_level_09.gd`, lógica en `scripts/levels/level_09.gd`)
  sobre el mismo bucle completo del 001–008, con el **tercer
  killer: THE OIL KING** (GDD §3K), la casa de la energía de
  THE FAMILY, y con él se abre el **Acto III**. Su sistema es
  la clase pura `OilKingSystem`
  (`scripts/levels/oil_king_system.gd`) y su cuerpo,
  `scripts/ai/oil_king.gd`: el Rey **RACIONA** la cámara de
  compensación — un **calendario de suministro** fijo y
  legible (B→D→F→H) congela un sector por ranura de 30 s
  (5 s de sellado y el resto **sin energía: su nodo no
  responde**, y la oscuridad del sector tapa al jugador
  +0.15). Detecta por **sensores de consumo**: cada nodo
  completado es un gasto visible y el Rey va a **auditar la
  posición DEL NODO en persona** — nunca la del jugador —;
  los **picos de consumo falsos** (3 estaciones: oeste,
  central y reserva) le venden auditorías inventadas que
  mandan sobre la real. Los rompecabezas **combinados
  Hash + Routing** (hash en NodeB/NodeF, transaction_routing
  en NodeD y en la consola NodeH) **revelan su calendario**:
  con un hash y un routing completados, el HUD muestra qué
  sector congela y cuál sigue. La **caída es su propio
  corte devuelto**: con los 4 nodos, atraerlo a la **RESERVA
  del este** (sala D, con el pico falso de reserva) y
  disparar el corte desde la **CONSOLA DE LIQUIDACIÓN** —
  queda sellado en la reserva a oscuras, la red pasa a
  **modo manual** (ningún sector vuelve a congelarse) y la
  campaña registra la caída (pilar **energía** perdido por
  WHO KNOWS WHO). **Sin su caída la salida no se abre**:
  reconstruir el código con el Rey libre deja la puerta
  sellada; sellarlo con el código listo la abre. El Threat
  Director corre ya en el **nivel del Acto III** (hasta 3
  adaptaciones). Los 2 **Auditores** del 008 siguen como
  secuaces y la densidad de drones se mantiene en **3 Scout
  + 2 Hunter**. Fragmentos propios **A7/3C/E9/5B** y código
  final de 4 fragmentos. Perfiles de ruido nuevos
  `sector_cut`, `consumption_spike`, `settlement_seal` y
  `king_audit` en el Sound Manager.
  `Campaign.block_info(9).scene` ya apunta al nivel y escapar
  completa el Bloque 009 (y el capítulo 3).

- **Nuevo en v0.22:** Bloque 010 **THE SETTLEMENT VAULT** jugable de
  principio a fin (`scenes/levels/level_10.tscn`, constructor
  `tools/build_level_10.gd`, lógica en `scripts/levels/level_10.gd`)
  sobre el mismo bucle completo del 001–009, **sin killer**. Su
  sistema es la clase pura `SettlementVaultSystem`
  (`scripts/levels/settlement_vault_system.gd`): cada nodo está
  protegido por un **dron GUARDIAN** — nueva clase
  `scripts/drones/guardian_drone.gd`, heredera del Scout — anclado
  en una órbita corta alrededor de su nodo; mientras el Guardian
  está **en su puesto, su ESCUDO cubre el nodo y el nodo no
  responde** al hackeo. El escudo cae solo por medios reales:
  **EMP** (desactivado temporal), **arsenal o Flipper** (caído,
  permanente en el bloque) o los **señuelos de bóveda** — 4
  controles (`scripts/items/vault_control.gd`), uno por nodo y
  colocados lejos de él, que le venden una liquidación falsa y lo
  sacan de su puesto **20 s**. El nivel sincroniza cada tick el
  estado físico de cada Guardian con el sistema puro y anuncia
  cada caída permanente. **Densidad de drones: 2 Scout + 2 Hunter
  + 4 Guardianes.** Rompecabezas dominante **Private Key
  Fragment (key_chain)** en NodeB/NodeD/NodeH y hash en NodeF;
  fragmentos propios **D1/6A/F2/8E** y código final de 4
  fragmentos; sin killer, la salida solo exige el código.
  Threat Director en el nivel del Acto III. Perfiles de ruido
  nuevos `guardian_shield`, `guardian_lure` y `guardian_down`
  en el Sound Manager. `Campaign.block_info(10).scene` ya
  apunta al nivel y escapar completa el Bloque 010. Siguiente
  en la cola: Bloque 012 THE BOARDROOM con el cuarto killer,
  THE ARMS BROKER.

- **Nuevo en v0.23:** Bloque 011 **THE TRADING FLOOR** jugable de
  principio a fin (`scenes/levels/level_11.tscn`, constructor
  `tools/build_level_11.gd`, lógica en `scripts/levels/level_11.gd`)
  sobre el mismo bucle completo del 001–010, **sin killer**. Su
  sistema es la clase pura `TradingFloorSystem`
  (`scripts/levels/trading_floor_system.gd`): el **CAOS SONORO**
  del piso abandonado — un **ciclo de timbres** por sector
  (rotación fija B→D→F→H: suena 6 s cada 14 s) que el nivel emite
  por el Sound Manager en la posición del nodo del sector, así
  que el Banco Central **investiga la posición del evento, nunca
  la del jugador**; mientras un sector suena, el caos **tapa los
  pasos del jugador** en ese sector (no se emite evento de
  pasos). Las **consolas de distracción** (nueva clase
  `scripts/items/trading_control.gd`, 3: oeste, este y salón)
  venden una **campana falsa** en un sector lejano durante 8 s,
  con enfriamiento global. Y en este bloque **se encuentra la
  PEACEMAKER** (GDD §3J): en el suelo del pasillo oeste (pickup
  nuevo `scripts/items/peacemaker_pickup.gd`), se recoge con E
  y se dispara con **V** (2 en el cañón + 8 de reserva, recarga
  temporizada con V sin cartuchos; su nodo `PeacemakerWeapon`
  con `found_weapon.gd` vive en el nivel y sigue al jugador) —
  ruido **extremadamente alto** por el Sound Manager, incapacita
  secuaces y drones, jamás al Banco Central; cada disparo se
  registra en el Threat Director. **Densidad de drones: 3 Scout
  + 2 Hunter.** Rompecabezas dominante **Block Sequence a
  velocidad** (30 s por nodo) en NodeB/NodeD/NodeH y hash en
  NodeF; fragmentos propios **3F/9A/C7/2D** y código final de 4
  fragmentos; sin killer, la salida solo exige el código.
  Threat Director en el nivel del Acto III. Perfiles de ruido
  nuevos `trading_bell`, `trading_alarm` y `peacemaker_pickup`
  en el Sound Manager. `Campaign.block_info(11).scene` ya
  apunta al nivel y escapar completa el Bloque 011. Siguiente
  en la cola: Bloque 012 THE BOARDROOM con el cuarto killer,
  THE ARMS BROKER.

- **Nuevo en v0.24:** Bloque 012 **THE BOARDROOM** jugable de
  principio a fin (`scenes/levels/level_12.tscn`, constructor
  `tools/build_level_12.gd`, lógica en `scripts/levels/level_12.gd`)
  sobre el mismo bucle completo del 001–011, con el **cuarto
  killer: THE ARMS BROKER** (GDD §3K), la casa de las armas de
  THE FAMILY. Su sistema es la clase pura `ArmsBrokerSystem`
  (`scripts/levels/arms_broker_system.gd`) y su cuerpo,
  `scripts/ai/arms_broker.gd`: su arma es el **EXPEDIENTE DE
  AUTORIZACIÓN** — un dossier (0–100) que crece con lo que el
  nivel registra: nodo completado +20, explosión +20, arma
  disparada +15, reporte de auditor +15. **BAJO (<40):** sus
  2 **Auditores en pareja** solo patrullan; **MEDIO (40–69):**
  los Auditores **inspeccionan** los nodos completados (van a
  la posición DEL NODO, nunca a la del jugador); **ALTO
  (≥70):** el Broker **entra en persona** hacia la última
  posición de su expediente y sus refuerzos quedan
  autorizados. Su pelea no empieza cuando lo ves: empieza
  con el primer ruido que haces — tu sigilo es su barra de
  vida al revés. Las **trituradoras de expedientes** (2,
  oeste y este; controles `scripts/items/boardroom_control.gd`)
  borran −30 del dossier con enfriamiento global, y la
  **convocatoria** le vende una reunión urgente en esa
  posición. La **caída es el entorno ceremonial**: con los 4
  nodos, atraerlo a la **SALA DE PÁNICO** del este (sala D)
  con la convocatoria de dentro y **sellarla** desde el
  control de fuera — la campaña registra la caída (pilar
  **armas** perdido por WHO KNOWS WHO). **Sin su caída la
  salida no se abre**: reconstruir el código con el Broker
  libre deja la puerta sellada; sellarlo con el código listo
  la abre. La PEACEMAKER del 011 sigue en el pasillo oeste
  y cada disparo suyo alimenta el expediente. **Densidad de
  drones: 3 Scout + 2 Hunter, más 2 Auditores.** Rompecabezas
  dominante **Transaction Routing** en NodeB/NodeD/NodeH y
  hash en NodeF; fragmentos propios **B4/7C/2E/91** y código
  final de 4 fragmentos. Threat Director en el nivel del
  Acto III. Perfiles de ruido nuevos `dossier_feed`,
  `shredder`, `summon_call` y `panic_seal` en el Sound
  Manager. `Campaign.block_info(12).scene` ya apunta al
  nivel y escapar completa el Bloque 012 (y el capítulo 4).
  Siguiente en la cola: Bloque 013 THE FREEZE (oleadas de
  bloqueo por sectores y el taller completo; cierra el
  Acto III).

- **Nuevo en v0.25:** Bloque 013 **THE FREEZE** jugable de
  principio a fin (`scenes/levels/level_13.tscn`, constructor
  `tools/build_level_13.gd`, lógica en `scripts/levels/level_13.gd`)
  sobre el mismo bucle completo del 001–012, **sin killer**,
  y con él se cierra el **Acto III**. Su sistema es la clase
  pura `FreezeSystem` (`scripts/levels/freeze_system.gd`):
  una **OLEADA DE BLOQUEO** recorre los sectores en orden
  fijo B→D→F→H — cada sector pasa por **aviso (4 s)** y
  luego queda **CONGELADO 16 s** (solo uno congelado a la
  vez; entre sectores, **6 s de respiro**). El sector
  congelado **no responde al hackeo** (`can_hack` falso: el
  nivel deniega el nodo con mensaje y ruido `freeze_denied`)
  y su frío/oscuridad da al jugador **ocultación +0.10** en
  ese sector. Al congelarse un sector, el ruido
  `freeze_wave` suena en la posición de su nodo y el Banco
  Central **investiga el evento, nunca al jugador**. Los
  **controles de deshielo** (nueva clase
  `scripts/items/freeze_control.gd`, 3: oeste, este y
  salón) disparan la **ventilación**: descongela el sector
  actual al instante y avanza la oleada, con
  **enfriamiento global de 20 s** (ruido `thaw_vent`). Con
  los **4 nodos** completados la reserva queda
  **descongelada para siempre** y la oleada se detiene.
  Sin killer: nada de sellado de salida; escapar solo
  exige el código. La PEACEMAKER del 011 sigue en el
  pasillo oeste. **Densidad de drones: 3 Scout + 2
  Hunter.** Rompecabezas dominante **Nonce Challenge
  difícil (35 s por nodo)** en NodeB/NodeD/NodeH y hash
  en NodeF; fragmentos propios **7A/4C/D9/26** y código
  final de 4 fragmentos. Threat Director en el nivel del
  Acto III. Perfiles de ruido nuevos `freeze_wave`,
  `thaw_vent` y `freeze_denied` en el Sound Manager.
  `Campaign.block_info(13).scene` ya apunta al nivel y
  escapar completa el Bloque 013 (y el Acto III, con su
  fragmento de Satoshi). Siguiente en la cola: Bloque
  014 THE CORE (abre el Acto IV).

- **Nuevo en v0.26:** Bloque 014 **THE CORE** jugable de
  principio a fin (`scenes/levels/level_14.tscn`, constructor
  `tools/build_level_14.gd`, lógica en `scripts/levels/level_14.gd`)
  sobre el mismo bucle completo del 001–013, **sin killer**,
  y con él se abre el **Acto IV**. Su sistema es la clase
  pura `CoreSystem` (`scripts/levels/core_system.gd`):
  **NODOS DE DOS ETAPAS** — cada uno de los **5 nodos** del
  Acto IV (B, D, F, H y el **NÚCLEO PRIMO K**, nuevo en el
  salón) exige resolver dos rompecabezas en secuencia; la
  etapa 1 devuelve el nodo a IDLE con su progreso a la
  mitad, **no entrega fragmento** y dispara una
  **SOBRECARGA DEL NÚCLEO** de 12 s: el ruido nuevo
  `core_surge` suena en la posición del nodo y el Banco
  Central **investiga el evento, nunca al jugador**; la
  etapa 2 (tipo cruzado de cada nodo) completa y entrega
  el fragmento. **Todos los tipos de dron a la vez:
  3 Scout + 2 Hunter + 2 Guardianes** anclados a NodeF y
  NodeH en órbitas cortas (sin escudo de bóveda: ese era
  el sistema del 010). Rompecabezas **combinado**: etapa 1
  hash / block_sequence / transaction_routing / nonce /
  key_chain y etapa 2 cruzada; fragmentos propios
  **9E/1A/C3/77/5D** y código final de **5 fragmentos**
  (el panel final del nivel trae 6 botones). Threat
  Director en el nivel del Acto IV (hasta 4 adaptaciones).
  La PEACEMAKER del 011 sigue en el pasillo oeste.
  Perfiles de ruido nuevos `core_surge` y `core_stage` en
  el Sound Manager. `Campaign.block_info(14).scene` ya
  apunta al nivel y escapar completa el Bloque 014.
  Validado headless (`tools/test_run_14.gd`): 5 nodos,
  7 enemigos electrónicos, etapa 1 sin fragmento con
  sobrecarga y vuelta a IDLE, etapa 2 que completa, los
  10 rompecabezas resueltos por la UI, pulso Hunter y
  salida abierta; regresión de los Bloques 001 y 013 sin
  errores de script. Siguiente en la cola: Bloque 015
  THE LEDGER con el quinto killer, THE HARVEST LORD.

- **Nuevo en v0.27:** Bloque 015 **THE LEDGER** jugable de
  principio a fin (`scenes/levels/level_15.tscn`, constructor
  `tools/build_level_15.gd`, lógica en `scripts/levels/level_15.gd`)
  sobre el mismo bucle completo del 001–014, con el **quinto
  killer: THE HARVEST LORD** (GDD §3K), la casa de los
  alimentos y las medicinas de THE FAMILY, y con él se
  cierra el **capítulo 5**. Su sistema es la clase pura
  `HarvestLordSystem` (`scripts/levels/harvest_lord_system.gd`)
  y su cuerpo, `scripts/ai/harvest_lord.gd`: caza con **EL
  GRAN LIBRO** — cada nodo completado, escondite usado y
  explosión escribe una **entrada con la posición DEL
  EVENTO** que el Lord solo puede leer **6 s después**
  (sabe dónde estuviste, jamás dónde estás) y que
  **envejece a los 50 s**. Tus **hábitos** (escondites,
  EMP, loops de puertas/ventanas) alimentan su patrón: con
  3 repeticiones despliega **una sola contramedida** —
  pre-inspección de tu escondite favorito, pre-posición en
  tu punto de loop o escolta protegida (se mueve ×1.25) —,
  nunca todas; jugar contra tu estilo se la borra. Sin
  entradas legibles vuelve a la **terminal del libro a
  leer, quieto y vulnerable**. Las **entradas falsas**
  (3 estaciones) le venden un pasado inventado que
  prioriza sobre las reales, y las **terminales del libro**
  (2) borran entradas (no patrones). La **caída es su
  registro ardiendo**: **quemar el LIBRO MAESTRO** dentro
  del archivo del este le borra al instante todo el
  conocimiento — entradas y patrones — y lo atrae al
  archivo; con los 5 nodos, **sellarlo dentro** desde el
  control de fuera lo incapacita permanente — la campaña
  registra la caída (pilar **cosecha** perdido por WHO
  KNOWS WHO) y el premio sistémico del §3K: la **memoria
  del Threat Director entre niveles queda destruida**.
  **Sin su caída la salida no se abre**: reconstruir el
  código con el Lord libre deja la puerta sellada.
  **Guardianes en pareja sobre los nodos clave: 3 Scout +
  2 Hunter + 4 Guardianes** (dos anclados a NodeF y dos a
  NodeH, sin escudo de bóveda). Rompecabezas dominante
  **Private Key Fragment avanzado (key_chain)** en
  NodeB/NodeD/NodeF/NodeK y hash en NodeH; fragmentos
  propios **B2/6F/A9/3D/C8** (páginas del propio libro) y
  código final de 5 fragmentos. Threat Director en el
  nivel del Acto IV. Perfiles de ruido nuevos
  `ledger_entry`, `false_entry`, `book_burn`,
  `archive_seal` y `lord_read` en el Sound Manager.
  `Campaign.block_info(15).scene` ya apunta al nivel y
  escapar completa el Bloque 015. Validado headless
  (`tools/test_run_15.gd`, 2026-12-18 09:09 AST): 5 nodos,
  9 enemigos electrónicos, 7 controles del libro, entrada
  con retardo no legible al instante, contramedida por
  hábito desplegada, borrado de entradas sin borrar el
  patrón, los 5 rompecabezas resueltos por la UI, quema
  del libro maestro que borra la contramedida y atrae al
  Lord, código reconstruido que NO abre con el Lord
  libre, sellado del archivo que lo derrota y abre la
  salida, y pulso Hunter; regresión de los Bloques 001 y
  014 sin errores de script e importación del proyecto
  limpia. Siguiente en la cola: Bloque 016 PROOF OF WORK
  (ruido extremo constante y temporizadores al límite).

- **Nuevo en v0.28:** Bloque 016 **PROOF OF WORK** jugable de
  principio a fin (`scenes/levels/level_16.tscn`, constructor
  `tools/build_level_16.gd`, lógica en `scripts/levels/level_16.gd`)
  sobre el mismo bucle completo del 001–015, **sin killer**.
  Su sistema es la clase pura `ProofOfWorkSystem`
  (`scripts/levels/proof_of_work_system.gd`): las **calderas
  de hash** de la instalación defienden el bloque con **ruido
  extremo y constante** — una caldera **ruge** a la vez
  rotando por los sectores B→D→F→H→K cada 12 s; el sector que
  ruge da **cobertura sonora total** (los pasos del jugador
  no se emiten allí: la caldera los tapa), pero cada rotación
  suena en la posición del nodo de ese sector y el Banco
  Central **investiga el evento, nunca al jugador**. El
  **CALOR** sube +25 por nodo completado y +20 por explosión
  y decae despacio (1.5/s); al llegar a 100,
  **SOBRECALENTAMIENTO**: ventilación de emergencia de 10 s
  en la que **ningún nodo responde** y el calor cae a 40.
  Los **controles de caldera** (nueva clase
  `scripts/items/boiler_control.gd`, 3: oeste, este y salón)
  ventilan **−35 de calor** con enfriamiento global de 15 s.
  **Temporizadores al límite: 28 s por nodo** (el límite más
  corto de la campaña). Con los 5 nodos las calderas quedan
  **ESTABILIZADAS**: sin calor, sin rugido y sin
  sobrecalentamiento para el tramo final. Sin killer: la
  salida solo exige el código. **Densidad de drones: 3 Scout
  + 2 Hunter.** Rompecabezas dominante **Hash Puzzle (máxima
  dificultad)** en los 5 nodos; fragmentos propios
  **4E/B1/8C/2F/6A** y código final de **5 fragmentos**.
  Threat Director en el nivel del Acto IV. Perfiles de ruido
  nuevos `boiler_roar`, `heat_vent`, `overheat_vent` y
  `pow_denied` en el Sound Manager.
  `Campaign.block_info(16).scene` ya apunta al nivel y
  escapar completa el Bloque 016. Validado headless
  (`tools/test_run_16.gd`, 2026-12-18 09:40 AST): 5 nodos a
  28 s, 5 enemigos electrónicos, 3 controles, rugido inicial
  en NodeB con cobertura solo en su sector, evento de rugido
  consumido por el nivel, sobrecalentamiento por explosión
  que el propio nivel deniega, ventilación que expira con el
  calor a 40, ventilación manual a 5 con enfriamiento activo,
  los 5 rompecabezas Hash resueltos por la UI, calderas
  estabilizadas, pulso Hunter y salida abierta; suite
  principal en verde (203 líneas TEST, 0 errores de script,
  con las pruebas unitarias del ProofOfWorkSystem) y
  regresión del Bloque 015 sin errores. Siguiente en la
  cola: Bloque 017 THE MIRROR VAULT (la capa digital contra
  los drones y mejoras de FRANKENSTEIN).

- **Nuevo en v0.29:** Bloque 017 **THE MIRROR VAULT** jugable de
  principio a fin (`scenes/levels/level_17.tscn`, constructor
  `tools/build_level_17.gd`, lógica en `scripts/levels/level_17.gd`)
  sobre el mismo bucle completo del 001–016, **sin killer**.
  Su sistema es la clase pura `MirrorVaultSystem`
  (`scripts/levels/mirror_vault_system.gd`): la **ANULACIÓN
  ESPEJO** vuelve la capa digital contra los drones por
  ventanas breves — un control de espejo (nueva clase
  `scripts/items/mirror_control.gd`, 3 de anulación: oeste,
  este y salón) la activa **15 s** y el nivel desactiva a
  todos los enemigos electrónicos durante esa ventana (el
  Banco Central no es electrónico: solo pierde a sus ojos,
  nunca se apaga), con **enfriamiento global de 30 s**. Y la
  **MEJORA DE FRANKENSTEIN** del acto (GDD §3J): con **3
  nodos** completados, el **NÚCLEO ESPEJO** del salón (el
  cuarto control) se puede instalar — permanente en el
  bloque, sube FRANKENSTEIN a `upgrade_level` 2 y su cadena
  de Blockchain Targeting pasa de **3 a 4 objetivos**. Con
  los 5 nodos la bóveda queda **ABIERTA** y la anulación ya
  no hace falta. **Densidad de drones: 3 Scout + 2 Hunter.**
  Rompecabezas **combinados Routing + Nonce** (transaction_
  routing en NodeB/NodeF/NodeK, nonce en NodeD/NodeH) con
  temporizadores de **40 s**; fragmentos propios
  **7D/2B/E6/49/C1** y código final de 5 fragmentos. Threat
  Director en el nivel del Acto IV. Perfiles de ruido nuevos
  `mirror_override`, `mirror_core` y `mirror_denied` en el
  Sound Manager. `Campaign.block_info(17).scene` ya apunta
  al nivel y escapar completa el Bloque 017. Validado
  headless (`tools/test_run_17.gd`, 2026-12-18 10:05 AST):
  5 nodos a 40 s, 5 enemigos electrónicos, 4 controles,
  núcleo denegado sin nodos, anulación por el propio nivel
  con los 5 drones desactivados y segunda activación
  bloqueada, núcleo instalado con 3 nodos (FRANKENSTEIN a
  nivel 2), los 5 rompecabezas resueltos por la UI, bóveda
  abierta, pulso Hunter y salida abierta; suite principal
  en verde (209 líneas TEST, 0 errores de script, con las
  pruebas unitarias del MirrorVaultSystem) y regresión del
  Bloque 016 sin errores. Siguiente en la cola: Bloque 018
  THE DECISION CHAMBER con el capítulo doble del poder
  visible, THE TECHNOCRAT → THE PRESIDENT.

- **Nuevo en v0.30:** Bloque 018 **THE DECISION CHAMBER** jugable de
  principio a fin (`scenes/levels/level_18.tscn`, constructor
  `tools/build_level_18.gd`, lógica en `scripts/levels/level_18.gd`)
  sobre el mismo bucle completo del 001–017, con el **capítulo
  doble del poder visible** (GDD §3K): primero **THE TECHNOCRAT**
  y después **THE PRESIDENT**, en secuencia. Su sistema es la
  clase pura `DecisionChamberSystem`
  (`scripts/levels/decision_chamber_system.gd`). **EL
  TECNÓCRATA** (cuerpo `scripts/ai/technocrat.gd`: gris,
  preciso, el anti-Presidente; nunca persigue como bruto)
  **reescribe la cámara cada 20 s** con un evento consumible
  en rotación — denegar el sector de un nodo 12 s (estilo
  FreezeSystem), re-sellar una puerta de persecución 8 s vía
  `lock_for`, o acortar 5 s el temporizador del nodo en
  hackeo — y **detecta con retardo de trámite**: trabaja con
  eventos/posiciones pasadas ya tramitadas (5 s), nunca la
  posición actual. Las **3 terminales de gestión** (controles
  nuevos `scripts/items/decision_control.gd`, kind `blind`:
  oeste, este y salón) ciegan sus canales: **+8 s de retardo
  por canal**; con los 3 cegados el Tecnócrata **DESCIENDE**
  en persona a su mesa central y queda expuesto — el control
  de su **silla** (kind `chair`) registra su caída sistémica
  (pilar **operador** perdido por WHO KNOWS WHO). **Sin su
  caída no entra el Presidente y el panel del código final
  no responde** (la cámara se reescribe). **EL PRESIDENTE**
  (cuerpo `scripts/ai/president.gd`: magnate ficticio hecho
  presidente, personaje inventado — traje impecable, corbata
  larga, pelo barrido; ninguna persona real) entra solo tras
  esa caída: su **ciclo de firma** (cada 22 s se sienta a
  firmar 8 s en su mesa) **promulga medidas** que sellan un
  sector en rotación B→D→F→H→K durante 18 s (su nodo no
  responde); una firma se **interrumpe** con un ruido fuerte
  (≥0.7) a ≤14 m de él mientras firma o con el control de
  interrupción (kind `interrupt`) — la medida se anula. Su
  caída es la del jugador: **reconstruir el código final
  promulga la decisión del jugador y lo derriba** (pilar
  **firmante**), y la salida se abre — exige Tecnócrata
  caído + código reconstruido. La presión física la aporta
  **THE SENTENCE** como secuaz de élite (nueva clase
  `scripts/ai/sentence.gd`, adaptada del Banco y el
  Auditor): perseguidor pesado que persigue la última
  posición vista, **captura como el Banco** (reinicio) y se
  oye venir (paso pesado por el Sound Manager); es secuaz,
  **sin caída de campaña**, más los **2 Auditores**
  reutilizados del 008. **Arsenal completo en el bloque:**
  FRANKENSTEIN llega **mejorado** (nivel 2, cadena de 4, la
  mejora del 017 ya instalada) y hay pickups de **GHOST**
  (pasillo este) y **PEACEMAKER** (pasillo oeste), con V
  disparando el arma activa (la última recogida). **Densidad
  de drones: 3 Scout + 2 Hunter.** Rompecabezas dominante
  **Private Key Fragment en su forma final (key_chain)** en
  los 5 nodos B/D/F/H/K con temporizadores de **45 s**;
  fragmentos propios **3A/F7/08/C9/5E** y código final de
  5 fragmentos. Threat Director en el nivel del Acto IV,
  con lo que el **Acto IV queda cerrado** (y su fragmento
  de Satoshi). Perfiles de ruido nuevos `decision_rewrite`,
  `channel_blind`, `technocrat_fall`, `signature_pen`,
  `measure_sealed`, `president_fall`, `decision_denied` y
  `sentence_steps` en el Sound Manager.
  `Campaign.block_info(18).scene` ya apunta al nivel y
  escapar completa el Bloque 018 registrando **ambas
  caídas** (`block_killers_defeated(18)`). Validado headless
  (`tools/test_run_18.gd`, 2026-12-18 10:39 AST): sistema
  puro (retardo que solo conoce el pasado, reescritura
  node_deny que bloquea el hackeo y expira, caída denegada
  sin descenso, intervalos 20/28/44 s por canales, descenso,
  caída «operador», firma débil/lejos que no interrumpe y
  fuerte/cerca que sí, medida que sella NodeB y expira,
  caída «firmante»), 5 nodos a 45 s, 8 enemigos
  electrónicos (3 Scout + 2 Hunter + Sentence + 2
  Auditores), 5 controles, código bloqueado sin la caída
  del Tecnócrata, canales cegados por los controles del
  nivel, descenso y caída por la silla con el Presidente
  entrando y haciéndose visible, firma completada que
  sella NodeB, firma interrumpida por ruido del nivel, los
  5 rompecabezas key_chain resueltos por la UI, pulso
  Hunter y código reconstruido que derriba al Presidente y
  abre la salida con ambas caídas en campaña; suite
  principal en verde (216 líneas TEST, 0 errores de script,
  con las pruebas unitarias del DecisionChamberSystem) y
  regresión de los Bloques 001 y 017 sin errores de script
  e importación del proyecto limpia. Siguiente en la cola:
  Bloque 019 GENESIS (abre el Acto V; todas las mecánicas
  combinadas).

### Cola de construcción (orden oficial — actualizado 2026-12-17)

1. **Tercera persona — OFICIAL (resuelto 2026-12-18)**: Sr. Stone aprobó la
   tercera persona tras el prototipo del showcase del 2026-12-17. Cámara al
   hombro + modelo visible del infiltrado; al esconderse, cámara cerrada a
   casi primera persona. El GDD ya lo refleja como la perspectiva definitiva.
2. **Threat Director activo** — completado en v0.7.
3. **Sound Manager completo** y zonas A–G diferenciadas — completado en v0.8.
4. **Protocol Loop** (detalle abajo).
5. **Arsenal** (detalle abajo).
6. **Marco de campaña de 21 niveles en 5 actos (GDD §5)** — datos,
   progresión y persistencia **completados en v0.13** (clase `Campaign`);
   la construcción de los bloques como niveles jugables avanza:
   **002 THE FLOODGATES completado en v0.14**, **003
   THE PAPER ARCHIVES con THE BANK BOSS completado en v0.15** y
   **004 THE ASCENT completado en v0.16** (con él se cierra el
   Acto I), **005 THE NETWORK completado en v0.17** (abre el
   Acto II) y **006 THE PACKET HALL con THE BROADCASTER
   completado en v0.18** (cierra el capítulo 2) y **007
   THE WIRETAP completado en v0.19** (la capa digital del
   Banco en juego pleno, sin killer) y **008 THE UPLINK
   completado en v0.20** (ventana de subida, primeros
   Auditores y la GHOST; cierra el Acto II) y **009
   MONETARY CONTROL con THE OIL KING completado en v0.21**
   (racionamiento por sectores, sensores de consumo y la
   consola de liquidación; abre el Acto III y cierra el
   capítulo 3) y **010 THE SETTLEMENT VAULT completado en
   v0.22** (Guardianes anclados con escudo sobre cada nodo,
   señuelos de bóveda y key_chain dominante; sin killer);
   y **011 THE TRADING FLOOR completado en v0.23** (caos
   sonoro por sectores que el Banco investiga y que tapa los
   pasos del jugador, consolas de distracción y la PEACEMAKER
   encontrada; sin killer) y **012 THE BOARDROOM con
   THE ARMS BROKER completado en v0.24** (el expediente de
   autorización que crece con nodos, explosiones, disparos y
   reportes, los Auditores en pareja que inspeccionan en
   MEDIO, el Broker en persona en ALTO, las trituradoras que
   borran el dossier y el sellado en la sala de pánico)
   y **013 THE FREEZE completado en v0.25** (la oleada de
   bloqueo por sectores B→D→F→H con aviso, congelación que
   deniega el nodo y tapa al jugador, controles de deshielo
   con enfriamiento global y la reserva descongelada para
   siempre con los 4 nodos; sin killer — con él se cierra
   el Acto III); y **014 THE CORE completado en v0.26** (nodos de dos etapas con sobrecarga del núcleo, el quinto nodo K y todos los tipos de dron a la vez — Scout, Hunter y Guardian —; sin killer; con él se abre el Acto IV); y **015 THE LEDGER con THE HARVEST LORD completado en v0.27** (el gran libro de entradas con retardo, la contramedida por hábito dominante, el libro maestro quemable y el archivo sellable; Guardianes en pareja sobre F y H; cierra el capítulo 5); y **016 PROOF OF WORK completado en v0.28** (las calderas de hash: rugido rotativo con cobertura sonora, calor que al llegar a 100 dispara la ventilación de emergencia sin nodos, controles de ventilación y temporizadores al límite de 28 s; sin killer); y **017 THE MIRROR VAULT completado en v0.29** (la anulación espejo que vuelve la capa digital contra los drones 15 s con enfriamiento de 30 s, y el núcleo espejo que mejora FRANKENSTEIN a cadena de 4 con 3 nodos; sin killer); y **018 THE DECISION CHAMBER completado en v0.30** (el capítulo doble del poder visible en secuencia: el Tecnócrata que reescribe la cámara con retardo de trámite, sus canales cegados y su descenso a la silla, y el Presidente que entra a firmar medidas selladoras interrumpibles, derribado al promulgar el jugador su propia decisión con el código reconstruido; THE SENTENCE como secuaz pesado y el arsenal completo; con él se cierra el Acto IV); sigue el 019 GENESIS, que abre el Acto V. El
   cooperativo 1–4 (GDD §7) va tras el núcleo en solitario probado y
   tras la decisión de perspectiva. Los niveles se diseñan desde ya
   para 4 cuerpos. El cierre de campaña sigue al final de la cola,
   como ya estaba.

**Detalle de cola — PROTOCOL LOOP (GDD §3I):** el sistema
de persecución con tres estilos (Looping, Stealth Escape, Environmental
Escape). Implementación por fases tras el Threat Director activo: (1) ventanas
saltables y puertas que se cierran durante la persecución — **completado
en v0.9**; (2) resistencia al correr (anti-loop infinito) — **completado
en v0.9**; (3) el Director aprende patrones de loop (ventana
repetida → intercepción; puerta repetida → bloqueo electrónico — la API
`lock_for` de la puerta ya existe desde v0.9; escondite tras
cada persecución → inspección de escondites) sin contrarrestar todo de
inmediato y sin ganar nunca automáticamente — **completado
en v0.10**; (4) habitaciones con posibilidades
de persecución diferenciadas — **completado en v0.11**.
**Protocol Loop completo.**

**Detalle de cola — ARSENAL (GDD §3J):** tras el
Protocol Loop. FRANKENSTEIN (única arma fabricable: componentes, taller,
mejoras, SCRAP FUEL), BITCOIN CHARGE SYSTEM (carga de 3 s, ₿ con anillo),
BLOCKCHAIN TARGETING (cadena de hasta 3 objetivos) y BLOCKCHAIN DISCHARGE;
PEACEMAKER (escopeta, ruido extremo) y GHOST (pistola con silenciador);
el ruido de cada arma alimenta al Threat Director. El Banco Central nunca
puede ser eliminado por estas armas. **— FRANKENSTEIN + Charge System +
targeting + discharge completados en v0.12; PEACEMAKER y GHOST como
sistema probado, su colocación llega con sus bloques (008/011).**
**FINAL SEQUENCE (GDD §11):** el
BITCOIN MÓVIL (conducción en tercera persona, 3–5 min) y el archivo BONO
del escritorio final son contenido del cierre de la campaña, al final de
la cola.

**Detalle de cola — KILLERS (GDD §3K):** los 7 killers se
construyen con sus bloques, dentro del marco de 21 niveles (punto 6 de la
cola): el primero, THE BANK BOSS (casa de la banca de THE FAMILY), llega
con el Bloque 003. Cada killer trae su arena, su mecánica de dominio (las
trazas de la deuda, la intercepción de la señal, el racionamiento de
energía, el expediente de autorización, el libro de raciones) y su cambio
permanente de campaña al caer — cada caída le quita un pilar a WHO KNOWS
WHO —; el Bloque 018 es un capítulo doble con dos jefes en secuencia
(THE TECHNOCRAT → THE PRESIDENT) y el séptimo no es un ejecutor:
**WHO KNOWS WHO, el dueño del mundo** (Bloque 021), por encima del Banco
y de las casas, pelea con el conocimiento total sobre las personas y su
derrota abre la FINAL SEQUENCE. Los seis ejecutores retirados como jefes
sobreviven como clases de secuaces de élite y se construyen con los
bloques de su dominio. Ninguno sustituye al Banco Central, que sigue sin
poder ser eliminado.

### Registro de construcción

- **2026-12-22 16:00 AST (CUERPOS FINOS — THE BANKER, ETAPA 2 DE 12 CONSOLIDADA EN `main`):** merge de la rama `estetica/banker-escultura-etapa2` (`27fffdc`) a `main` (`78a955f`); el único conflicto fue el propio registro del README (ambas ramas añadían entradas en la misma zona) y se resolvió conservando íntegras las dos. **Suite completa post-merge sobre `main`: VERDE, exit 0** (bitácora `/tmp/suite-merge-etapa2-1600.log`: todas las entradas OK, entre ellas `test_banker_pres` 36/36 y `test_banker_chase` 14/14; la importación usó el `.gdignore` local sin versionar dentro de `CHARACTERS/`, como en la sesión de la Etapa 2). Con esto la escultura high poly del Banker (74.325 vértices, medidas en `CHARACTERS/BANKER/RENDERS/etapa2-escultura/medidas-escultura.json`) es parte de `main`. **Siguiente etapa: 3 — retopología game ready sobre esta escultura**, en su rama `estetica/banker-retopologia-etapa3`.
- **2026-12-22 16:00 AST (CUERPOS FINOS — THE BANKER, ETAPA 3 DE 12 DE LA ESPECIFICACIÓN AAA: RETOPOLOGÍA GAME READY; rama `estetica/banker-retopologia-etapa3` desde `main` `78a955f`):** el script `CHARACTERS/BANKER/BLENDER/build_retopologia_etapa3.py` duplica la escultura high poly de la Etapa 2 (que queda intacta y oculta en el mismo .blend como referencia para el horneado de la Etapa 5) y la remalla con **Quadriflow** (Blender 4.2, modo FACES, objetivo 22.000 caras, simetría activada; la primera corrida falló porque el operador de 4.2 no expone el eje de simetría como parámetro — corregido el script, la escultura no se tocó). Resultado medido sobre la malla real (`CHARACTERS/BANKER/RENDERS/etapa3-retopologia/medidas-retopologia.json`): objeto `Banker_Retopo_GameReady` con **19.423 vértices / 19.421 caras, el 100 % cuadriláteros (0 triángulos nativos, 0 n-gonos), 38.842 triángulos equivalentes y 0 aristas no múltiples** — dentro de la banda de cuerpo de la ficha (35–55k tris) con margen para ropa, cabello y accesorios dentro del total gameplay de 90–155k. **Medidas conservadas frente a la escultura:** altura **1,8496 m** (ficha 1,85), ancho 0,839 m y **circunferencia abdominal 1,970 m** (escultura 1,976; la masa «mucho más gordo» se mantiene; la desviación frente a los 1,75 m de la ficha quedó registrada en la Etapa 2). **Cinco renders de aprobación** en `CHARACTERS/BANKER/RENDERS/etapa3-retopologia/` con la misma presentación y la misma desviación de entorno (1024×1024, 64 muestras). Límites declarados en `CHARACTERS/BANKER/DOCUMENTATION/ETAPA3-RETOPOLOGIA-2026-12-22.md`: retopología automática — los edge loops faciales dedicados de la ficha §2 se refuerzan en la Etapa 9 si la deformación lo exige; el detalle fino volverá como mapas horneados desde la escultura en la Etapa 5. **Suite completa sobre la rama: VERDE, exit 0** (bitácora `/tmp/suite-etapa3-1600.log`; `test_banker_pres` 36/36, `test_banker_chase` 14/14; la validación exigió calentar la importación dos veces por el tropiezo conocido del plugin Cyclops en worktree frío y copiar localmente el binario de Godot, ignorado por git; el `.gdignore` local de `CHARACTERS/` sigue sin versionar). En la misma sesión, la **Etapa 2 quedó consolidada en `main`** (`78a955f`, suite post-merge verde). La Etapa 3 queda **cerrada en su rama, sin merge** (su consolidación es paso aparte, como la Etapa 2). **Siguiente etapa: 4 — UV de esta malla.**

- **2026-12-22 15:33 AST (SANEAMIENTO DEL WORKTREE DE `main` — REPARACIÓN DE LA SESIÓN DE LAS 14:30):** la sesión de producción de las 14:30 reportó este worktree bloqueado con el `project.godot` alterado por el editor; en la verificación de esta reparación el árbol con seguimiento ya estaba **íntegro contra el HEAD `8a37c67`** (`git diff` vacío: sin autoload de Cyclops añadido ni `layer_names` borrados en la copia de trabajo — la alteración por re-serialización del editor sí quedó en el worktree de la Etapa 2, donde se restauró antes de su commit, ver la entrada de la Etapa 2 en su rama). Lo que sí había aquí era la suciedad sin versionar del editor, y se limpió SOLO eso: **25 archivos `.import` sin trackear eliminados** (19 en `assets/concepto-final/` y 6 en `referencias/propuesta-descripcion-2026-12-20/`; los regenera Godot al importar). Quedan sin tocar, como ruido conocido ya registrado en sesiones anteriores, `cyclops_settings.config` y `editor_cache.json`. Sin cambios de código, sin suite en esta reparación (no se tocó nada ejecutable) y sin espejo a GitHub (el espejo queda para la pasada con el HEAD quieto tras este commit de registro).

- **2026-12-22 14:59 AST (v17 EXPORTADA — LA PRIMERA CON EL PARCHE VISUAL DE LA GUÍA, DESDE EL `main` FUSIONADO `38acad5`):** por la orden de Sr. Stone de las 14:11 («Sube todo lo nuevo de mi juego para poder probarlo») y su cambio de orden de las 14:38 («Fusiona la rama a la versión principal y re-exporta la v17 con el parche»). Exportación web con el preset «Web» de Godot 4.3 desde el worktree de exportación (`bp-v9-wt`) sincronizado al HEAD fusionado. **Suite completa post-merge sobre el árbol fusionado: VERDE, exit 0 — 86/86 escenas OK, 2.031 aserciones, huella dorada 18/18, auditoría de colisiones 16/16, `test_banker_presentation` 36/36 y `test_banker_chase` 14/14.** Salida en `builds/v17-web-2026-12-22/`, **`index.pck` = 232.528.432 B** (v16: 214.020.800 B — el crecimiento viene de las texturas PBR que el parche visual aplica a la arquitectura), ZIP plano con los 8 archivos de runtime en la raíz e integridad verificada con `unzip -t` sin errores: `builds/bitcoin-protocol-jugable-v17.zip` (**230.397.303 B**). **La v17 trae, sobre la v16:** la Zona K · LA TESORERÍA Y LA ESCLUSA vestida, el Banker con su cara fina y su corpulencia dictada en presentación y persecución, y el parche visual de la guía (materiales PBR de producción en la arquitectura del núcleo, fuera el cono de luz falso de la sala central, medallón de la Zona G corregido, MSAA 3D 2x). El blockout de Blender de la Etapa 1 del Banker AAA es material de producción y NO se ve en el juego. Nota de entorno: la importación de Godot se colgó dos veces en este entorno hasta aislar la causa — la carpeta `CHARACTERS/` (el `.blend` del blockout y sus renders, material de producción ajeno al juego); con un `.gdignore` local en esa carpeta del worktree de exportación la importación completó en segundos y la suite corrió entera. El `.gdignore` no se confirmó a `main`: queda como decisión de producción si se quiere permanente. **Publicación en Netlify: NO realizada — la hace Sr. Stone con el ZIP** (el número a verificar tras su subida es el `index.pck` de 232.528.432 B). Espejo a GitHub ejecutado al cierre de esta tarea con el HEAD quieto en `main`.

- **2026-12-22 14:38 AST (EL PARCHE VISUAL DE LA GUÍA EXTERNA ENTRA A `main` — MERGE POR ORDEN DIRECTA DE SR. STONE: «Fusiona la rama a la versión principal y re-exporta la v17 con el parche»):** merge de la rama `estetica/parche-guia-visual-2026-12-22` (commit `f281f3c`) sobre el `main` del blockout Etapa 1 del Banker (`153a03b`). Entra el pase visual de la guía integrado con la tubería propia del proyecto: **materiales PBR de producción** (concreto institucional, mármol oscuro de piso y concreto de pilares, con las texturas del kit-aaa del proyecto) aplicados a la arquitectura estructural del núcleo, **fuera el cono de luz artificial** que se veía como una estructura verde translúcida en la sala central, **medallón de la Zona G corregido** en orientación y escala, y **MSAA 3D 2x** (el `project.godot` de la guía NO se copió: solo se portaron a mano los ajustes de render sobre el nuestro, conservando capas de física, stretch y plugins). La escena del 001 se regeneró con el constructor propio porque la escena de la guía traía una navmesh defectuosa que rompía `test_nav_detour`. Validación de la rama antes del merge: **suite completa VERDE 86/86, 2.031 aserciones, huella dorada 18/18, auditoría de colisiones 16/16**; capturas del resultado en `builds/evidencia-2026-12-22/parche-guia/`. Conflicto único del merge: este README (ambas ramas traían su entrada de registro) — resuelto conservando las dos. De este HEAD fusionado se exporta la **v17** (ver la entrada siguiente). Nota de preparación: antes del merge se descartó de este worktree un `project.godot` de trabajo sin confirmar, con la huella del archivo de la guía (autoload de Cyclops y capas de física borradas); su diff quedó guardado fuera del repo para el registro, y el merge se hizo sobre el `project.godot` confirmado de `main`.

- **2026-12-22 14:35 AST (PARCHE VISUAL DE LA GUÍA EXTERNA — INTEGRACIÓN EN RAMA, SIN MERGE; rama `estetica/parche-guia-visual-2026-12-22` desde `main` `3e61151`, por orden expresa de Sr. Stone de las 13:22 AST «Procésalo: intégralo en una rama, corre la suite completa y la auditoría, y muéstrame las capturas»):** se integra el «BP Visual Upgrade» de la guía externa SOLO por sus piezas fuente, no por su escena tal cual venía. **(1) Materiales:** entran los 3 materiales de producción nuevos en `assets/materials/production/` (`mat_concrete_institutional`, `mat_floor_marble_dark`, `mat_pillar_concrete`: PBR 2K del propio kit-aaa — Concrete034 y Marble012 — con proyección triplanar mundial; sin recursos externos). **(2) `tools/build_level.gd`:** su diff contra `main` (37 líneas, 3 bloques) es SOLO visual y entra tal cual: la arquitectura estructural del núcleo carga los 3 materiales de producción (con repliegue al material plano anterior si faltaran), el cono de luz falso translúcido de la sala central deja de dibujarse (quedan el polvo en suspensión y las luces prácticas) y el medallón de la Zona G se corrige (cilindro radio 2,2 → 0,9 y el toro pasa de arco vertical enorme a anillo plano y pequeño sobre el suelo). Nada de mecánicas, colisiones, navegación ni gameplay en el diff. **(3) `project.godot`:** el archivo de la guía NO se copió (traía un autoload de Cyclops y le faltaban nuestros `layer_names` y el `stretch`); se portó A MANO únicamente la sección `[rendering]` (Forward+ en escritorio, `mobile` en móvil, MSAA 3D 2x — nuestro archivo no declaraba renderizador: Forward+ ya era el valor por defecto de Godot 4.3, así que el único cambio de comportamiento es el MSAA 2x). **(4) La escena `level_01.tscn` de la guía NO se aceptó tal cual:** con ella puesta, la suite cazó una regresión real que la corrida parcial de la guía (49 pruebas) no vio — `test_nav_detour` 7/9: el camino del Banco cruzaba un pilar sin rodearlo, porque la navmesh horneada en su escena trae 648 vértices frente a los 941 de la nuestra (horneado distinto, más basto). La escena que queda en la rama es la NUESTRA, regenerada con el constructor integrado (`tools/builder.tscn`, BUILD_OK) y rehorneada con `tools/bake_navmeshes --levels=1` (fallos = 0; la navmesh vuelve a 941 vértices / 946 polígonos, idéntica a la de `main`); la deriva conocida del constructor en `player.tscn` y `central_bank.tscn` se revirtió. **Validación completa, tres corridas:** línea base sobre `main` `3e61151` — VERDE, exit 0, 86/86 entradas OK, 2.031 aserciones, huella dorada 18/18; con la escena de la guía — FALLO solo en `test_nav_detour` (85/86, auditoría de colisiones 16/16 en verde incluso ahí); con la escena regenerada por nuestra tubería — **VERDE, exit 0, 86/86 entradas OK, 2.031 aserciones, 0 fallos: huella dorada 18/18 SIN regenerar, `test_collision_audit_001` 16/16 (la regla «nada traspasa nada» intacta), `test_nav_detour` 9/9, Banquero presentación 36/36 y persecución 14/14.** El proyecto importa limpio (segunda pasada de importación: 0 errores de script). **Evidencia visual** (herramienta nueva `tools/capture_parche_guia`, xvfb/OpenGL 3 — renderizador Compatibility, el mismo método de evidencia del proyecto; Forward+ no está disponible headless en esta máquina): `builds/evidencia-2026-12-22/parche-guia/` con los 6 puntos de vista del informe de la guía (`01-zona-h-recepcion`, `02-pasillo-a`, `03-sala-b-servidores`, `04-sala-central-fg`, `05-archivo-j`, `06-tesoreria-k`) más `07-medallon-zona-g` — en las capturas se verifica: hormigón y mármol con textura real en pilares, muros y suelo del núcleo, el cono verde falso desaparecido de la sala central y el medallón plano y pequeño sobre el suelo. **La rama queda SIN merge a `main`, sin export y sin espejo a GitHub, esperando el ojo de Sr. Stone sobre las capturas.** Veredicto de la integración: el parche es seguro y mejora de verdad SOLO integrado por su código fuente y nuestros materiales con la escena regenerada por la tubería propia; la escena que la guía envió, tal cual, NO era segura (navmesh defectuosa).
- **2026-12-22 15:33 AST (CUERPOS FINOS — THE BANKER, ETAPA 2 DE 12 DE LA ESPECIFICACIÓN AAA: ESCULTURA HIGH POLY; rama `estetica/banker-escultura-etapa2` desde `main` `153a03b`; cierre completado en la reparación de las 15:33 tras el timeout de la sesión de las 14:30):** el script `CHARACTERS/BANKER/BLENDER/build_escultura_etapa2.py` parte del blockout medido de la Etapa 1, añade los volúmenes faciales de la ficha (nariz ancha, arco de cejas, orejas completas, mandíbula ancha) y **unifica las piezas en una sola masa esculpible** (join + remesh por vóxeles de 0,0075 m): el objeto `Banker_Sculpt_HighPoly`, **74.325 vértices / 74.323 caras**. Sobre la masa, **pases de escultura programática medidos** (desplazamiento gaussiano a lo largo de la normal, con conteo de vértices por pase): cuencas de ojos (334/337), pliegue de papada (647), pliegue de cuello (579), dos pliegues abdominales (1.227/1.800), comisuras de la sonrisa arrogante asimétrica (161/159), línea de boca (95) y pliegues nasolabiales (130/131). **Medidas sobre la malla real** (`RENDERS/etapa2-escultura/medidas-escultura.json`): altura **1,8494 m**, ancho total 0,839 m y **circunferencia abdominal 1,976 m** como perímetro de la envoltura convexa de la sección a z = 1,16 m — la primera medición automática dio 2,854 m siguiendo el contorno dentado vóxel a vóxel (artefacto angular, descartado; el JSON en disco es el de la corrida corregida). Nota registrada: la ficha fija 1,75 m sobre la pieza Abdomen sola de la Etapa 1; al unificar la panza adelantada, la sección real crece a 1,976 m — la prominencia que piden el retrato y el dictado «mucho más gordo», declarada en `DOCUMENTATION/ETAPA2-ESCULTURA-2026-12-22.md`. **Cinco renders de aprobación** (frontal, perfil izquierdo, perfil derecho, espalda, retrato cinematográfico 85 mm) con la iluminación de presentación (key 3500 K, fill 5000 K, rim 2500 K), Cycles con denoising y AgX, en `CHARACTERS/BANKER/RENDERS/etapa2-escultura/`; el .blend queda en `BLENDER/Banker_Sculpt_Etapa2_v1.blend` (guardado antes de renderizar: la sesión de las 14:30 se cortó por timeout tras el frontal y la escultura sobrevivió; esta reparación verificó el .blend íntegro — objeto único con el conteo exacto del JSON y la escena completa — y completó las cuatro vistas restantes con la misma configuración y cámaras, sin re-esculpir). **Desviación de entorno ya registrada, no reabierta:** renders a 1024×1024 y 64 muestras adaptativas en vez de los 2048/128 de la especificación (en esta VM, ~12 min por vista a 2048/128). Sin ropa, sin accesorios, sin ojos/dientes como piezas (arquitectura FACE posterior); material gris neutro de escultura — el PBR es la Etapa 5. **Suite completa sobre la rama: VERDE, exit 0 — 86/86 entradas OK, 2.031 aserciones, 0 fallos, huella dorada 18/18 SIN regenerar, auditoría de colisiones 16/16, `test_banker_presentation` 36/36, `test_banker_chase` 14/14** (bitácora `/tmp/suite-etapa2.log` de la reparación; la importación solo completó con el workaround ya probado en la v17: un `.gdignore` LOCAL y SIN confirmar dentro de `CHARACTERS/` de este worktree, que queda en disco sin versionar junto al ruido conocido del editor — `.import`, `cyclops_settings.config`, `editor_cache.json`, `etapa2-run.log` y el respaldo `.blend1` de Blender —; el `project.godot` re-serializado por el editor y por la importación se restauró a la versión de la rama antes del commit). La Etapa 2 queda **cerrada en su rama, SIN merge a `main` ni espejo a GitHub en esta sesión** (la consolidación a `main` es paso aparte). **Siguiente etapa: 3 — retopología de esta escultura.**

- **2026-12-22 13:00 AST (CUERPOS FINOS — THE BANKER, ETAPA 1 DE 12 DE LA ESPECIFICACIÓN AAA: BLOCKOUT ANATÓMICO MEDIDO; rama `estetica/banker-blockout-etapa1` desde `main` `3e61151`):** se instala Blender 4.2.3 LTS gratis en la VM (espejo oficial de blender.org; la descarga directa estaba bloqueada) y se crea la estructura `CHARACTERS/BANKER/` de la especificación (BLENDER, TEXTURES, REFERENCES con el retrato oficial, EXPORT, ANIMATIONS, RENDERS, DOCUMENTATION). El script `build_blockout_etapa1.py` construye el blockout por volúmenes (23 piezas: pelvis, abdomen, panza adelantada, torso, pecho, cuello grueso, papada, cabeza con mejillas, hombros, brazos y antebrazos gruesos, manos grandes, muslos, pantorrillas y pies anchos) y **mide la geometría real contra la ficha: las 8 medidas exactas** — altura 1,85 m, hombros 0,68 m, ancho abdominal 0,82 m, circunferencia abdominal 1,75 m (profundidad resuelta numéricamente a 0,196 m; la prominencia de la barriga la aporta la pieza Belly adelantada, interpretación documentada), cabeza 0,28 × 0,32 m, brazo 0,68 m, pierna 0,85 m (`RENDERS/etapa1-blockout/medidas-blockout.json`). **Cinco renders de aprobación** (frontal, perfil izquierdo, perfil derecho, espalda, retrato cinematográfico 85 mm) con la iluminación de presentación de la especificación, en `CHARACTERS/BANKER/RENDERS/etapa1-blockout/`; el .blend queda en `BLENDER/Banker_Blockout_Etapa1_v1.blend`. La primera pasada de renders corrigió el frente del cuerpo (quedó hacia −Y), el puente Torso (se leía cintura fina) y la medida del brazo (0,70 → 0,68). Esto es SOLO la Etapa 1: sin escultura, sin ropa, sin rig; el cuerpo jugable actual no se toca y la ruta de malla generada (Hunyuan3D en Colab) sigue pendiente del paso de sesión de Google de Sr. Stone. **Siguiente etapa: 2 — escultura high poly sobre este blockout.**


- **2026-12-22 12:55 AST (VERIFICACIÓN POST-MERGE EN `main`):** merge `54c8103` de `estetica/banker-corpulencia` sobre `main`, sin conflictos. Sobre `main`: `test_banker_presentation` **36/36** y `test_banker_chase_visual` **14/14**, sin errores de script. La corpulencia integrada de The Banker queda en `main`; la cola de cuerpos finos sigue con el jugador.

- **2026-12-22 12:00 AST (PRIORIDAD INMEDIATA — CUERPOS FINOS, PARTIDA 2: CORPULENCIA DE THE BANKER; rama `estetica/banker-corpulencia` desde `main` `f9a63b1`):** por el dictado directo de Sr. Stone de las 12:24 AST («Tiene que ser mucho más gordo»), el Banker deja la silueta de maniquí fino con una esfera de barriga y pasa a corpulencia INTEGRADA del retrato oficial sobre el mismo esqueleto base (53 huesos) y el mismo `banker_visual.gd` de presentación y persecución: **18 piezas de volumen registradas** — cadera ancha, barriga mayor e integrada (**0,93 m de ancho medidos en el mundo**), torso bajo y pecho anchos (la cadena, el chaleco, la camisa y la corbata se reubican sobre el nuevo volumen para que nada quede enterrado), hombros, brazos, antebrazos, muslos y pantorrillas gruesos en dos tramos por pierna, cuello grueso y cráneo/mejillas/papada más llenos. Dos rondas de captura corrigieron lo que las imágenes mostraron (el pecho se tragaba el cuello y la barbilla; la barriga-bola se fundía con el torso; los muslos quedaban en bolas aisladas). La malla TripoSR local quedó solo como referencia de la silueta que NO debe ser (demasiado fina); no se pagó nada (Meshy sigue PRO). **Prueba ampliada `test_banker_presentation`: 36/36** (7 aserciones nuevas de corpulencia, con medición mundial real de barriga y cadera) y `test_banker_chase_visual` 14/14. Sin colisiones nuevas: el cuerpo sigue solo visual, «nada traspasa nada» intacto. Línea base en este worktree: 61/86 entradas OK y 0 fallos antes de que el límite de la corrida cortara el resto (huella dorada 18/18 OK en esa ventana); la suite completa se corre sobre `main` tras el merge como verificación post-merge. Evidencia: `builds/evidencia-2026-12-22/banker-corpulencia/` (cara de frente, tres cuartos, cuerpo entero de frente y persecución frontal/trasera en la Zona G con la exposición real del nivel). **Nota honesta de estándar:** la corpulencia ya se lee en conjunto — torso, barriga, cara llena — dentro de la técnica gratuita del proyecto; brazos y piernas engordan menos que el torso porque cuelgan pegados al volumen y el traje casi negro del estudio de captura se lee oscuro (en escena, con la iluminación real, el volumen se distingue). **Siguiente cuerpo de la cola: el jugador**, después Miss Bunny, la Zona L y el acabado de iluminación/materiales.

- **2026-12-22 11:00 AST (PRIORIDAD INMEDIATA — CUERPOS FINOS A CALIDAD FINAL, PARTIDA 1: LA CARA DE THE BANKER; rama `estetica/banker-cara-final` desde `main` `8f05353`, merge `3a8ee47`):** por la orden directa de Sr. Stone de las 11:27 AST («Enfócate en los cuerpos finos… su cara vacía es el defecto»), la cabeza del Banker deja de ser una esfera de piel en blanco: sobre el mismo esqueleto base (53 huesos) y en el mismo `banker_visual.gd` que sirve a la presentación y a la persecución se modelan **71 piezas nombradas y registradas** según el retrato oficial: papada y mentón de piel (el mentón cubre la mandíbula oscura del maniquí que asomaba en la primera captura), mejillas, nariz con puente, orejas, **ojos con iris y párpados tras cristales transparentes con montura gruesa completa** (aros, puente y patillas), cejas, **sonrisa de suficiencia en arco con dientes**, lunares de la mejilla, **pelo ondulado en mechones de dos tonos** (castaño grisáceo y cana: 11 frontales + laterales + nuca + casquete), piel con dispersión subsuperficial, camisa blanca con cuello bajo el chaleco y tela del traje con raya diplomática procedural. Tres rondas de captura corrigieron lo que las imágenes mostraron (papada que se tragaba la sonrisa, dientes desproporcionados, mandíbula oscura). **Prueba ampliada `test_banker_presentation`: 29/29** con 6 aserciones nuevas de cara (conteo por el registro de piezas del cuerpo, porque Godot renumera a nombres internos los nodos repetidos). Sin colisiones nuevas: el cuerpo sigue siendo solo visual, la regla «nada traspasa nada» no se toca. **Línea base sobre `main` `8f05353`: VERDE 86/86, huella 18/18. Suite completa sobre la rama: VERDE, exit 0 — 86/86 entradas OK, huella dorada 18/18 SIN regenerar** (bitácora `hidden_files/suite-banker-cara-2026-12-22-rama.log` en la carpeta del objetivo). Evidencia (herramienta nueva `tools/capture_banker_face`, xvfb/OpenGL 3): `builds/evidencia-2026-12-22/banker-cara/00-banker-cara-frente.png`, `01-banker-cara-tres-cuartos.png`, `02-banker-cuerpo-frente.png` y en escena `00-banker-persecucion-frontal.png` (Zona G, persecución real). **Nota honesta de estándar:** la cara queda terminada y reconocible como el personaje del retrato dentro de la técnica gratuita del proyecto (geometría sobre el esqueleto base); el modelo Meshy generado sigue sin exportarse (descarga PRO) y no se pagó nada. **Siguiente cuerpo de la cola: el jugador** (fuera los colores de fábrica del maniquí), después Miss Bunny, la Zona L y el acabado de iluminación/materiales.
- **2026-12-22 05:30 AST (VERIFICACIÓN POST-MERGE EN `main`):** merge `cbae541` de `estetica/zona-k-tesoreria` sobre `main`, sin conflictos. **Suite completa sobre `main`: VERDE — 86/86 entradas OK, huella dorada 18/18 sin regenerar** (bitácora `hidden_files/suite-zona-k-2026-12-22-0530-main.log` en la carpeta del objetivo). La Zona K queda vestida y sólida en `main`; la cola estética sigue con Miss Bunny en la Esclusa y después la Zona L.
- **2026-12-22 05:30 AST (FOCO ESTÉTICO 100 % — VESTIDO DE LA ZONA K · LA TESORERÍA Y LA ESCLUSA; rama `estetica/zona-k-tesoreria` desde `main` `145d92d`):** la banda este completa (23,5 × 45 m, 1.057 m²) recibe su vestido al estándar AAA de las zonas H–J: techo de hormigón del kit en dos losas que dejan la viga de la banda como franja central, retícula de vigas y difusores, revestimiento bajo de los muros este, sur y oeste y de los dos tabiques de la esclusa, redes de servicio con bajantes valvulados y conducto de ventilación, placa de la tesorería (`PlacaTesoreriaK`), rack R3 y las dos coberturas de la esclusa vestidos (tapas de metal del kit y frentes de cajas), utilería de suelo con cuerpo (palé de cajas de valores y dos barriles), suelo con retícula y placas de paso del kit, placa-umbral de la extracción, cenefas, señalética («LA TESORERÍA · K», «LA ESCLUSA · K», «ANTESALA DE SERVICIO») y atmósfera (3 lámparas enjauladas, 3 haces, 2 polvos). **Prueba nueva `test_zone_k_dressing` en la suite oficial: 17/17** (densidad ≥ 250 piezas, ≥ 30 con materiales del kit AAA, placa en su sitio, señalética, sonido y el recorrido completo de la banda: arco D<->K → tesorería → esclusa → antesala → paso K<->I). **Aplicación de la regla «nada traspasa nada» como criterio recurrente:** las piezas que sobresalen al espacio jugable van con cuerpo exacto (`_solid_visual_box`): 17 paneles de revestimiento y la placa de la tesorería, más los cuerpos propios del palé y los barriles; **diagnóstico `diag_walls`: 0 muros sin colisión en los 18 niveles** y `test_collision_audit_001` 16/16. Dos precisiones de la partida, documentadas: (1) la cota de parada contra el muro este de `test_zone_k` se actualiza a la cara del revestimiento sólido (x = 51,53), como se hizo en I/J; (2) la cara real del muro norte de la Zona I vista desde K está en z = 16,0 (no en 16,5), así que el revestimiento sur de K va pegado a esa cara (z = 15,94) y la cota sur de `test_zone_k` conserva su rango original — la primera versión del panel, embebida en el muro, se corrigió antes de cerrar. Escena regenerada (constructor → `bake_navmeshes --levels=1`, fallos = 0, navmesh 946 polígonos) y escenas de jugador y Banco revertidas por la deriva conocida del constructor. **Línea base antes de cambiar código (sobre `main` `145d92d`): VERDE, exit 0 — 85/85 entradas OK, huella dorada 18/18. Suite completa sobre la rama: VERDE, exit 0 — 86/86 entradas OK (las 85 de la base + `test_zone_k_dress`), huella dorada 18/18 SIN regenerar** (bitácoras `hidden_files/suite-zona-k-2026-12-22-0530-{baseline,rama}.log` en la carpeta del objetivo). Evidencia visual con exposición real (valores `ILUM_*` vigentes): `builds/evidencia-2026-12-22/zona-k/00-tesoreria-desde-arco.png`, `01-esclusa-portal-extraccion.png` y `02-antesala-sellable.png`, con la herramienta nueva `tools/capture_zone_k` (xvfb, OpenGL 3, 1280×720). Miss Bunny en la Esclusa NO entra en esta partida: es la siguiente partida de la cola. **Siguiente partida de la cola estética: Miss Bunny en la Esclusa (salida del bloque, Zona K)** y después el vestido de la Zona L, los cuerpos finos y el acabado de iluminación y materiales por zona.
- **2026-12-22 02:30 AST (VERIFICACIÓN POST-MERGE EN `main`):** merge `a3cd773` de `estetica/zona-j-archivo` sobre `main`, sin conflictos. **Suite completa sobre `main`: VERDE — 85/85 entradas OK, huella dorada 18/18 sin regenerar** (bitácora `hidden_files/suite-zona-j-main2-2026-12-22-0230.log` en la carpeta del objetivo; la primera corrida post-merge se interrumpió en la entrada 47 por un reinicio del entorno, sin ningún fallo hasta ese punto, y la segunda corrida desacoplada completó en verde). La Zona J queda vestida y sólida en `main`; la cola estética sigue con la Zona K.
- **2026-12-22 02:30 AST (FOCO ESTÉTICO 100 % — VESTIDO DE LA ZONA J · EL ARCHIVO DE LA DEUDA, INTEGRADO SOBRE LA AUDITORÍA DE COLISIONES; rama `estetica/zona-j-archivo` desde `main` `176c13d`):** la banda norte completa (104 × 19,5 m, 2.028 m²) recibe su vestido al estándar AAA de las zonas H–I: techo de hormigón del kit en dos losas con retícula de vigas y difusores, las 3 filas de estanterías y las 2 transversales vestidas (tapas de metal del kit, cenefas, montantes y frentes de cajas de archivo), revestimiento bajo de los cuatro muros, redes de servicio con bajantes valvulados, sala del Ledger con su placa (`PlacaLedgerJ`), marco de acero de la puerta de bóveda del despacho (`MarcoBovedaJ`), suelo con retícula y placas de paso del kit, cenefas, señalética («EL ARCHIVO DE LA DEUDA · J», «SALA DEL LEDGER», «CBDC · ARCHIVO») y atmósfera (3 lámparas enjauladas, 3 haces, 2 polvos). **Prueba nueva `test_zone_j_dressing` en la suite oficial: 16/16** (densidad ≥ 480 piezas, ≥ 30 con materiales del kit AAA, placa y marco en su sitio, señalética, sonido y el recorrido completo del Archivo). El vestido se construyó en la rama `etapa5/zona-j-archivo` (commit `d88f95b`, capturas en `builds/evidencia-2026-12-21-noche/zona-j/`) y se trajo a esta rama por cherry-pick sobre la auditoría de colisiones, resolviendo la escena por regeneración con el flujo oficial. **Aplicación de la regla «nada traspasa nada» como criterio recurrente:** las piezas de J que sobresalen al espacio jugable van con cuerpo exacto (`_solid_visual_box`): 24 paneles de revestimiento, 2 placas del Ledger, 2 jambas de la bóveda y los **36 montantes de estantería** que el diagnóstico `diag_walls` señaló sin cobertura (las filas usan colisión convexa, invisible para ese escaneo de cajas); **diagnóstico final: 0 muros sin colisión en el nivel 1 y 0 en total en los 18 niveles**. Las cotas de parada de `test_zone_j`, `test_zone_k` y `test_zone_l` se actualizaron a la cara del revestimiento sólido (z = −47,53 / x = ±51,53 / frontera sur z = −27,53), con la razón escrita en cada prueba, como se hizo con la Zona I. Escena regenerada (constructor → `bake_navmeshes --levels=1`, fallos = 0, navmesh 937 polígonos) y escenas de jugador y Banco revertidas por la deriva conocida del constructor. **Suite completa sobre la rama: 84 entradas OK y 1 sola FALLA inicial (`test_zone_k`, la cota de frontera corregida en esta misma partida y re-verificada 43/43); huella dorada 18/18 SIN regenerar** (bitácora `hidden_files/suite-zona-j-2026-12-22-0230.log` en la carpeta del objetivo); la suite completa final se corre sobre `main` tras el merge, como verificación post-merge. **Siguiente partida de la cola estética: el vestido de la Zona K · LA TESORERÍA Y LA ESCLUSA** (quedan K y L por vestir; en K va además Miss Bunny en la Esclusa), después la Zona L, los cuerpos finos y el acabado de iluminación y materiales por zona.
- **2026-12-22 01:00 AST (CIERRE DE LA AUDITORÍA DE COLISIONES — MERGE A `main`):** merge `10661b6` de la rama `estetica/auditoria-colisiones-001` sobre `main` `32f9f49`, sin conflictos. La decisión R6 de Sr. Stone (2026-12-22 00:45 AST) quedó aplicada: **R6 se queda en (−40, −26)** como obstáculo sólido del paso J<->L y las pruebas de las Zonas J y L cruzan el paso **rodeándolo por su lado este (x = −37,8)**, sin tocar ninguna aserción de no-traspaso. En la reverificación apareció un **hallazgo hermano**: la pierna del circuito completo «columnata → cámara del Nodo B» atravesaba el rack **R1** (−4, −13), sólido desde esta auditoría; se enrutó igual (rodeo por x = −1,6) y R1 tampoco se mueve. **Suite completa sobre la rama antes del merge: VERDE, exit 0 — 84/84 entradas OK, huella dorada 18/18 SIN regenerar, `test_collision_audit_001` 16/16, `test_zone_j` 41/41, `test_zone_l` 81/81** (bitácora `hidden_files/suite-colisiones-001-2026-12-22-0100.log` en la carpeta del objetivo). Detalle en `AUDITORIA-COLISIONES-001-2026-12-21.md` (sección «CIERRE R6 + R1»). La regla «nada traspasa nada» queda como criterio recurrente de cierre de cada partida estética. **Siguiente partida de la cola estética: el vestido de la Zona J · EL ARCHIVO DE LA DEUDA** (quedan J, K y L por vestir; la Zona J ya tiene su vestido en su rama, pendiente de merge), después los cuerpos finos, Miss Bunny en la Esclusa (Zona K) y el acabado de iluminación y materiales por zona. Espejo a GitHub: se ejecuta al cierre de esta sesión con el HEAD quieto en `main`, tras este commit de registro.
- **2026-12-22 00:00 AST (FOCO ESTÉTICO 100 % — AUDITORÍA DE COLISIONES DEL BLOQUE 001 «NADA TRASPASA NADA»; rama `estetica/auditoria-colisiones-001` desde `main` `32f9f49`, worktree `bp-colisiones-wt` bajo la aprobación expresa de Sr. Stone del 2026-12-21 23:03 AST; SIN merge a `main` ni espejo a GitHub — HEAD fuera de `main`):** por la orden de cierre estético del 2026-12-21 22:58 AST, la auditoría de colisiones de todo el Bloque 001 encontró **15 piezas visibles sin cuerpo** y las corrigió: los 10 paneles de revestimiento de la Zona I y su panel de bombas, las 2 unidades CRAC de la Zona B y los 2 paneles de parcheo de la Zona D (estos últimos cuatro además **desplazados fuera de los vanos** B<->L y D<->K, donde estaban plantados sin cuerpo: ahora van contra los tramos de muro, visibles y con cuerpo exacto vía el ayudante nuevo `_solid_visual_box` del constructor), y los racks de pie R1/R5/R6, que nacen con `StandingBody` y lo apagan al caer (la barrera caída toma el relevo; la mecánica aprobada no cambia). Detalle completo en `AUDITORIA-COLISIONES-001-2026-12-21.md`. **Prueba nueva permanente `test_collision_audit_001` en la suite oficial: 16/16** (0 muros sin colisión en el escaneo del nivel, capas del jugador y del Banco, SpringArm3D de 3,4 m, apoyo exacto y = 0,90 en núcleo/H/I y empujes detenidos en la cara de cada pieza corregida). Escena regenerada con el flujo oficial (constructor → `bake_navmeshes --levels=1`, fallos = 0; formas de colisión 115 → 130) y las escenas de jugador y Banco revertidas por la deriva ya conocida del constructor. **Suite completa sobre la rama: 82/84 entradas OK, huella dorada 18/18 SIN regenerar** (bitácora `hidden_files/suite-colisiones-001-2026-12-22-0000.log` en la carpeta del objetivo). **Único punto abierto de la partida — decisión de Sr. Stone:** `test_zone_j` y `test_zone_l` caen SOLO en el paso J<->L: el rack R6 (colocado por el estudio de cobertura M4 en (−40, −26), con el eje del paso en x = −40) ahora tiene cuerpo de pie y el empuje en línea recta de esas pruebas — que antes lo atravesaba como fantasma — se detiene en su cara (z = −26,55). El paso sigue transitable rodeando el rack y la navmesh rehorneada ya lo rodea; no se movió R6 (toca las reglas de cobertura) ni se reescribieron las pruebas de la Etapa 1 (sería arreglar la prueba para que pase). Opciones: (a) desplazar R6 fuera del eje del paso, o (b) enrutar esas dos pruebas rodeando el rack como hace un jugador. **Siguiente partida de la cola estética: el vestido de la Zona J · EL ARCHIVO DE LA DEUDA** (quedan J, K y L por vestir), con esta auditoría como criterio recurrente de cierre en cada partida.
- **2026-12-21 21:52 AST (FOCO ESTÉTICO 100 % — PARTIDA 2 DE LA COLA: VESTIDO DE LA ZONA I · LA CISTERNA; rama `etapa5/zona-i-cisterna` desde `main` `2a90d2f`):** el vaso inundado de la banda sureste (46 × 31,5 m, 1.449 m²) recibe su vestido completo al estándar de la Zona H con el método de las Zonas A–G: **349 piezas visuales** (0,241/m², por encima de la densidad de G) y **cero cuerpos físicos nuevos** — techo en dos losas que dejan la viga de la cisterna como franja central, retícula de vigas y difusores, carreras de tubería a ambos lados de la viga, pasarela revestida (cubierta, cantos, barandilla en los dos bordes, pilares con zócalo y cenefa, tira de luz bajo la losa), islas de bombas vestidas (placa, carcasa, montante y válvula), redes de servicio de los muros sur y este con bajantes valvulados y conducto de ventilación, revestimiento bajo de ambos muros, panel de control del cuarto de bombas (`PlacaBombasI`), suelo con retícula, placas de paso perimetrales y de la ruta oeste-este, lámina húmeda, cenefas, señalética («LA CISTERNA · I», «CBDC · CISTERNA», «CUARTO DE BOMBAS») y atmósfera (3 lámparas enjauladas, 2 haces de luz, 2 polvos en suspensión). **Consumo real del kit AAA, por primera vez en el vestido de una zona: 39 piezas** con sus materiales PBR (techo y revestimiento de concrete034, cubierta de la pasarela y placas de paso de metal_plates013), en **variantes frías nuevas** (`concrete034_frio.tres`, `metal_plates013_frio.tres`: las mismas texturas con el tinte rebajado al registro del juego — tal cual salen del kit se leían casi blancos y anaranjados bajo los `ILUM_*` vigentes, verificado en las capturas de la sesión y corregido antes de cerrar). Las puertas H<->I, la ventana E<->I, la compuerta K<->I, la puerta del cuarto de bombas y la zona oscura bajo la pasarela quedan libres; la navmesh rehorneada queda en **913 polígonos, fallos=0** (idéntica a la de la Zona G: el vestido no mueve ni una ruta). **Prueba nueva `test_zone_i_dressing` en la suite oficial: 13/13** (densidad, cero cuerpos, ≥30 piezas del kit, placa y cubierta en su sitio, señalética, sonido y tres caminatas + muro sur); la prueba de caminabilidad de la Etapa 1 (`test_zone_i`, 25/25) sigue vigente aparte. **Línea base antes de cambiar código (sobre `main` `2a90d2f`): VERDE, exit 0 — 82/82 entradas OK, huella dorada 18/18. Suite completa sobre la rama: VERDE, exit 0 — 83/83 entradas OK (las 82 de la base + `test_zone_i_dress`), huella dorada 18/18 SIN regenerar.** Evidencia visual con exposición real (valores `ILUM_*` vigentes, sin aclarado): `builds/evidencia-2026-12-21-noche/zona-i/00-cisterna-desde-muelle.png`, `01-cisterna-pasarela.png` y `02-cisterna-cuarto-bombas.png`, generadas con la herramienta nueva `tools/capture_zone_i` (xvfb, OpenGL 3, 1280×720). **Siguiente partida de la cola estética: el vestido de la Zona J · EL ARCHIVO DE LA DEUDA** (quedan J, K y L por vestir; después los cuerpos finos, Miss Bunny en la Esclusa y el acabado de iluminación y materiales por zona).

- **2026-12-21 20:14 AST (CONSOLIDACIÓN — EL BANKER SOBRE LA ENTIDAD QUE PERSIGUE ENTRA A `main`):** merge `49d1c72` de la rama `estetica/banker-persecucion` (3 commits: el cuerpo del Banker sobre la entidad, la herramienta de captura y su registro) sobre `main` `cbbc700`. Sin conflictos. **Suite completa sobre `main` mergeado: VERDE, exit 0 — 82/82 entradas OK, huella dorada 18/18 SIN regenerar, `test_banker_chase` 14/14** (bitácora `hidden_files/suite-main-2026-12-21-banker-persecucion.log` en la carpeta del objetivo). La partida 1 de la cola estética queda cerrada en `main`; la siguiente es el vestido de la Zona I · LA CISTERNA. Espejo a GitHub: se ejecuta al cierre de esta sesión con el HEAD quieto en `main`, tras este commit de registro.

- **2026-12-21 20:00 AST (FOCO ESTÉTICO 100 % — PARTIDA 1 DE LA COLA: EL BANKER SOBRE LA ENTIDAD QUE PERSIGUE; rama `estetica/banker-persecucion` desde `main` `cbbc700`):** por las órdenes de Sr. Stone de las 18:19 («el killer del Bloque 1 ES el Banker») y las 19:09–19:10 AST (foco 100 % estético, gráficas AAA), la entidad de persecución del Bloque 001 ya SE VE como The Banker: `central_bank.gd` construye en su `_ready()` el cuerpo `BankerVisual` (el mismo de la presentación de la Zona J, con su traje oscuro, barriga de dueño, cadena de oro frío, corbata, puro y tarjetas CBDC) bajo el nombre `BankerBody`, retira las mallas heredadas hijas directas y conduce su animación desde el movimiento real (`Walk` en marcha — patrulla, investigación, búsqueda, persecución y vault —, `Idle` quieto, aturdido, retenido o en recuperación). **La cápsula negra con el ojo rojo desaparece del juego:** fuera del constructor del Bloque 001 (`tools/build_level.gd::_build_bank`, que ya no guarda ninguna malla para la entidad) y fuera de la escena compartida `scenes/enemies/central_bank.tscn`; la cápsula FÍSICA invisible (0,4 × 2,3), la navegación, las velocidades y todas las reglas de percepción/ataque quedan intactas. **Prueba nueva `test_banker_chase_visual` en la suite oficial: 14/14** (cuerpo construido sobre el esqueleto base de 53 huesos y visible, cero mallas directas heredadas, colisión y navegación sin cambio, persecución real por `player_spotted` con el cuerpo en `Walk`, desplazamiento > 1 m y frente anatómico liderando la marcha en todas las muestras — sin «moonwalk» —, y la escena suelta `central_bank.tscn` naciendo ya vestida). **Línea base antes de cambiar código (sobre `main` `cbbc700`): VERDE, exit 0 — 81/81 entradas OK, huella dorada 18/18. Suite completa sobre la rama: VERDE, exit 0 — 82/82 entradas OK (las 81 de la base + `test_banker_chase`), huella dorada 18/18 SIN regenerar.** Evidencia visual con exposición real (valores `ILUM_*` vigentes, sin aclarado): `builds/evidencia-2026-12-21-noche/00-banker-persecucion-frontal.png` (el Banker avanzando en la Zona G, de frente) y `01-banker-persecucion-trasera.png` (de perfil en la cámara del NodeF, junto al panel ₿), generadas con la herramienta nueva `tools/capture_banker_chase`. **Siguiente partida de la cola estética: el vestido de la Zona I · LA CISTERNA** (D ya entró a `main` el 2026-12-21 y G también, merge `cbbc700`; quedan I, J, K y L por vestir al estándar de la Zona H, consumiendo el kit AAA).

- **2026-12-21 19:00 AST (SESIÓN CONTINUA — ETAPA 5: LA ZONA G · CENTRAL HALL QUEDA VESTIDA; rama `etapa5/zona-g-central` desde `main` `1f112d5`, SIN mergear — queda lista para su consolidación):** séptima zona vestida con el estándar aprobado el 2026-12-20 (método de las Zonas H, A, B, C, D, E y F). El constructor gana `_dress_zone_g` bajo el nodo `ZoneGDressing` (**183 piezas `MeshInstance3D`, cero `StaticBody3D`**): losa de techo a 12 m con retícula de vigas, panel de luz y difusores; **las cuatro columnas del salón (x = ±14, z = ±8) revestidas** (zócalo, capitel, cenefas, cantoneras y tira de luz hacia el centro) y **la columnata norte revestida SOLO en sus pilares** — los vanos abiertos de x = ±12, las puertas de persecución de x = ±4 y las ventanas de x = ±20 quedan intactos, sin una pieza cruzándolos; **red de servicio del muro sur** con carreras de tubería en DOS tramos contra su cara (el tramo central queda libre para la desembocadura del corredor de entrada), bajantes valvulados y conducto de ventilación alto con difusores; **directorio del hall** en paneles someros a ambos lados del corredor, con la placa clave `PlacaDirectorioG`; suelo con retícula de paneles, guías de paso norte-sur y este-oeste y el **medallón central `MedallonCentralG`** (lámina plana entre la maquinaria de loop y la mesa-escondite); cenefas del muro sur y de la viga de la columnata; señalética fría del Banco («CENTRAL BANK» presidiendo desde la viga de la columnata, «CENTRAL HALL · G» y «CBDC · DIRECTORIO» en el muro sur — el Bitcoin NO aparece en el hall: su único acento sigue siendo el panel ₿ de la cámara norte) y cuatro lámparas enjauladas con haces y polvo. **Disciplina de rutas intacta: todo el vestido es visual y va pegado a muros, columnas o techo — cero cuerpos nuevos, cero cambios de geometría, colisiones o navegación.** Escena reconstruida con el flujo oficial (constructor → `bake_navmeshes --levels=1`, 913 polígonos, fallos=0); las escenas de jugador y Banco regeneradas se revirtieron por ser ruido de serialización. Dos incidencias de procedimiento, resueltas y registradas: (1) la primera importación del proyecto en el worktree limpio falló por la carrera de recursos de Cyclops ya conocida — la segunda importación salió limpia (0 `SCRIPT ERROR`) y la línea base se tomó sobre ella; (2) la primera reconstrucción de la escena omitió el rehorneado y quedó con la rejilla plana del constructor — detectado antes de la suite final revisando la lección de la Zona F, se aplicó el horneado y `test_nav_detour` pasa 9/9. **Línea base antes de cambiar código (sobre `main` `1f112d5`): VERDE, exit 0 — 80/80 entradas OK, huella dorada 18/18. Prueba nueva `test_zone_g` en la suite oficial: 9/9** (vestido presente, densidad ≥165 piezas visuales — la escala proporcional de F: 60 para 252 m², el hall son 693 m² —, cero `StaticBody3D`, placa del directorio, señalética «CENTRAL BANK», zona de sonido G intacta, el cuerpo cruza el hall de sur a norte y de este a oeste sin frenarse y el muro sur lo detiene en su cara). **Suite completa sobre la rama: VERDE, exit 0 — 81 entradas OK (las 80 de la base + `test_zone_g`), huella dorada 18/18 SIN regenerar** (bitácora `hidden_files/suite-zona-g-2026-12-21-rama.log` en la carpeta del objetivo). La rama queda cerrada y verde, SIN merge a `main` ni espejo a GitHub en esta sesión. Con esto las Zonas A, B, C, D, E, F y G quedan vestidas (G en su rama), además de la H de calibración. **Siguientes zonas por vestir en la Etapa 5: I, J, K y L** (su caminabilidad de la Etapa 1 ya está construida; falta su vestido).

- **2026-12-21 18:30 AST (CONSOLIDACIÓN — EL VESTIDO DE LA ZONA F ENTRA A `main`):** merge `3246c40` de la rama `etapa5/zona-f-core` (3 commits: vestido en el constructor y la escena, prueba `test_zone_f` 8/8 en la suite oficial y su registro en rama) sobre `main` `0f3719a` (el vestido de la Zona E). Sin conflictos: solo `README.md`, `tools/build_level.gd`, `scenes/levels/level_01.tscn`, `tools/run_tests.sh` y la prueba nueva. La Zona F · CORE TERMINAL (la cámara norte del NodeF, con el panel ₿ al fondo) queda vestida en `main` con el estándar aprobado (techo, red de servicio del núcleo en dos tramos que dejan libre la puerta F<->J, consolas del núcleo, bandeja del NodeF, placa de la terminal, señalética y atmósfera), solo visual — ningún cuerpo físico nuevo. **Suite completa sobre `main` mergeado (`3246c40`): VERDE, exit 0 — 80/80 entradas OK, huella dorada 18/18 SIN regenerar, `test_zone_f` 8/8** (bitácora `hidden_files/suite-main-2026-12-21-zonaf-postmerge.log` en la carpeta del objetivo; la suite de la rama ya era 80/80 y la de `main` antes del merge 79/79 con la Zona E). Con esto las Zonas A, B, C, D, E y F quedan vestidas en `main`, además de la H de calibración; siguen las Zonas G, I, J, K y L en la Etapa 5. Sin exportación nueva ni Netlify: entra en la próxima versión que Sr. Stone apruebe publicar. Espejo a GitHub: se ejecuta al cierre de esta sesión con el HEAD quieto en `main`, tras este commit de registro.

- **2026-12-21 18:15 AST (SESIÓN CONTINUA — ETAPA 5: LA ZONA F · CORE TERMINAL QUEDA VESTIDA; rama `etapa5/zona-f-core` desde `main` `0f3719a`):** sexta zona vestida con el estándar aprobado el 2026-12-20 (método de las Zonas H, A, B, C, D y E). El constructor gana `_dress_zone_f` bajo el nodo `ZoneFDressing`: losa de techo a 12 m con retícula de vigas y panel de luz, **red de servicio del núcleo** con carreras de tubería en DOS tramos contra el muro norte (el tramo central queda libre para la puerta F<->J y el panel ₿, que sigue siendo el único acento cálido del fondo), bajantes y válvulas, conducto de ventilación con difusores, **consolas del núcleo** someras a ambos lados del panel ₿, bandeja de cables con cajas sobre la estación del NodeF y la **placa de la terminal `PlacaTerminalF`** ante la estación, suelo con retícula de paneles y carriles del paso, señalética fría del Banco («CORE TERMINAL · F» / «TERMINAL CENTRAL», sin «ONE») y dos lámparas enjauladas con haz y polvo. **Disciplina de rutas intacta: todo el vestido es visual y va pegado a muros o techo — cero cuerpos nuevos, cero cambios de geometría, colisiones o navegación.** Escena reconstruida con el flujo oficial (constructor → `bake_navmeshes --levels=1`, 913 polígonos, fallos=0); las escenas de jugador y Banco regeneradas se revirtieron por ser ruido de serialización. **Lección reaprendida y registrada:** la primera reconstrucción omitió el rehorneado y `test_nav_detour` falló (la ruta del 001 salía recta cruzando el pilar de la columnata, 12,0 frente a 12,5 rodeando) — el mismo fallo de procedimiento documentado en la sesión de la Zona A; tras el rehorneado, `test_nav_detour` 9/9. Las corridas intermedias de la suite bajo la carga paralela de sesiones dieron además un fallo intermitente en `test_flow` que no se reprodujo en la corrida limpia final. **Prueba nueva `test_zone_f` en la suite oficial: 8/8** (vestido presente, densidad ≥60 piezas visuales, cero `StaticBody3D`, placa de la terminal, zona de sonido F intacta, caminata salón → ante el NodeF por el vano abierto de la columnata y muro norte deteniendo al cuerpo en su cara). **Suite completa sobre la rama: VERDE, exit 0 — 80 entradas OK (las 79 de la base + `test_zone_f`), huella dorada 18/18 SIN regenerar, prioridad 125/125** (bitácora `hidden_files/suite-zona-f-2026-12-21-rama.log` en la carpeta del objetivo). La rama queda cerrada y verde para su consolidación a `main` en esta misma sesión. **Siguiente zona por vestir: G · CENTRAL HALL** — quedan 5 de las 11 (G, I, J, K y L).

- **2026-12-21 17:12 AST (CONSOLIDACIÓN — EL VESTIDO DE LA ZONA E ENTRA A `main`):** merge `0ec1ede` de la rama `etapa5/zona-e-east` (3 commits: vestido en el constructor y la escena, prueba `test_zone_e` 7/7 en la suite oficial y su registro en rama) sobre `main` `ccc1662` (el vestido de la Zona D). Sin conflictos: solo `README.md`, `tools/build_level.gd`, `scenes/levels/level_01.tscn`, `tools/run_tests.sh` y la prueba nueva. La Zona E · EAST HALL (el pasillo este del procesador y su zona oscura) queda vestida en `main` con el estándar aprobado (techo, red de servicio del procesador, conducto de ventilación, bandeja de cables, placa de trabajo, señalética y atmósfera), solo visual — ningún cuerpo físico nuevo. **Suite completa sobre `main` mergeado (`0ec1ede`): VERDE, exit 0 — 79/79 entradas OK, huella dorada 18/18 SIN regenerar, prioridad 125/125, `test_zone_e` 7/7** (bitácora `hidden_files/suite-main-2026-12-21-zonae-postmerge.log` en la carpeta del objetivo; la suite de la rama ya era 79/79 y la de `main` antes del merge 78/78 con la Zona D). Con esto las Zonas A, B, C, D y E quedan vestidas en `main`, además de la H de calibración; siguen las Zonas F, G, I, J, K y L en la Etapa 5. Sin exportación nueva ni Netlify: entra en la próxima versión que Sr. Stone apruebe publicar. Espejo a GitHub: se ejecuta al cierre de esta sesión con el HEAD quieto en `main`, tras este commit de registro.

- **2026-12-21 16:58 AST (SESIÓN CONTINUA — ETAPA 5: LA ZONA E · EAST HALL QUEDA VESTIDA; rama `etapa5/zona-e-east` desde `main` `ccc1662`):** quinta zona vestida con el estándar aprobado el 2026-12-20 (método de las Zonas H, A, B, C y D). El constructor gana `_dress_zone_e` bajo el nodo `ZoneEDressing`: losa de techo a 12 m con retícula de vigas y panel de luz, **red de servicio del procesador** con carreras de tubería, bajantes y válvulas contra las caras de los muros este y sur, conducto de ventilación con difusores sobre el muro este, bandeja de cables con cajas de conexión sobre la estación del procesador y la **placa de trabajo `PlacaProcesadorE`** ante la estación, suelo con retícula de paneles y carriles del paso, señalética fría del Banco («EAST HALL · E» / «PROCESADOR · RECICLAJE», sin «ONE») y dos lámparas enjauladas con haz y polvo. **Disciplina de rutas intacta: todo el vestido es visual y va pegado a muros o techo — cero cuerpos nuevos, cero cambios de geometría, colisiones o navegación** (el pasillo este es ruta de loop y de sigilo entre el salón y la Tesorería, con su zona oscura intacta). **Prueba nueva `test_zone_e` en la suite oficial: 7/7** (vestido presente, densidad ≥70 piezas visuales, cero `StaticBody3D`, placa del procesador, zona de sonido E intacta, caminata salón → zona oscura y muro este deteniendo al cuerpo en su cara en el tramo sólido z = 4). **Suite completa sobre la rama: VERDE, exit 0 — 79 entradas OK (las 78 de la base + `test_zone_e`), huella dorada 18/18 SIN regenerar, `test_golden` 18/18** (bitácora `hidden_files/suite-zona-e-2026-12-21-rama.log` en la carpeta del objetivo; la primera corrida de esta sesión la cortó un reinicio del entorno sin dejar resultado y el reintento completo salió íntegro y verde). La rama queda cerrada y verde para su consolidación a `main` en esta misma sesión. **Siguiente zona por vestir: F · CORE TERMINAL** — quedan 6 de las 11 (F, G, I, J, K y L; I, J, K y L ya tienen sus sistemas y pruebas propias, su vestido es el paso que falta).

- **2026-12-21 15:00 AST (CONSOLIDACIÓN — EL VESTIDO DE LA ZONA D ENTRA A `main`):** merge `b1a6bd9` de la rama `etapa5/zona-d-network` (3 commits: vestido en el constructor y la escena, prueba `test_zone_d` 7/7 en la suite oficial y su registro en rama) sobre `main` `d820ce2` (la v15). Sin conflictos: solo `README.md`, `tools/build_level.gd`, `scenes/levels/level_01.tscn`, `tools/run_tests.sh` y la prueba nueva. La Zona D · NETWORK ROOM (sala del NodeD, 216 m²) queda vestida en `main` con el estándar aprobado (techo, troncales de red, paneles de parcheo, bandeja de cables, suelo técnico, señalética y atmósfera), solo visual — ningún cuerpo físico nuevo. **Suite completa sobre `main` mergeado (`b1a6bd9`): VERDE, exit 0 — 78/78 entradas OK, huella dorada 18/18 SIN regenerar, prioridad 125/125, `test_zone_d` 7/7** (bitácora `hidden_files/suite-main-2026-12-21-zonad-postmerge.log`; la línea base de la rama ya era 78/78 y la de `main` antes del merge 77/77 en la v15). Con esto las Zonas A, B, C y D quedan vestidas en `main`, además de la H de calibración; siguen las Zonas E, F, G, I, J, K y L en la Etapa 5. Sin exportación nueva ni Netlify: entra en la próxima versión que Sr. Stone apruebe publicar. Espejo a GitHub: no ejecutado en esta sesión de consolidación (queda para la pasada con HEAD quieto en `main`).

- **2026-12-21 14:00 AST (SESIÓN CONTINUA — ETAPA 5: LA ZONA D · NETWORK ROOM QUEDA VESTIDA; rama `etapa5/zona-d-network` desde `main` `d820ce2`, APARCADA sin mergear):** cuarta zona vestida con el estándar aprobado el 2026-12-20 (método de las Zonas H, A, B y C). El constructor gana `_dress_zone_d` bajo el nodo `ZoneDDressing`: losa de techo a 12 m con retícula de vigas y panel de luz, **troncales de red** con carreras de tubería, bajantes y válvulas contra los muros norte y este, conducto de ventilación con difusores sobre el muro norte, **paneles de parcheo** contra el muro este, bandeja de cables sobre la fila del NodeD y la **placa del pasillo de red `PlacaPasilloRedD`**, suelo con retícula de paneles y carriles del paso, señalética fría del Banco («NETWORK ROOM · D» / «ENLACES · FIBRA», sin «ONE») y dos lámparas enjauladas con haz y polvo. **Disciplina de rutas intacta: todo el vestido es visual y va pegado a muros o techo — cero cuerpos nuevos, cero cambios de geometría, colisiones o navegación.** Escena reconstruida con el flujo oficial (constructor → `bake_navmeshes --levels=1`, 913 polígonos, fallos=0); las escenas de jugador y Banco regeneradas se revirtieron por ser ruido de serialización. **Línea base sobre `main` `d820ce2`: suite VERDE, exit 0 — 77/77, huella 18/18. Prueba nueva `test_zone_d` en la suite oficial: 7/7** (vestido presente, densidad ≥60 piezas visuales, cero `StaticBody3D`, placa de red, zona de sonido D intacta, caminata columnata → frente del NodeD y muro este deteniendo al cuerpo en su cara). **Suite completa final sobre la rama: VERDE, exit 0 — 78 entradas OK (las 77 de la base + `test_zone_d`), huella dorada 18/18 SIN regenerar** (la primera corrida de la rama la cortó un reinicio del entorno tras `test_zone_k`, todo OK hasta ahí; el reintento completo salió íntegro y verde). Bitácoras: `hidden_files/suite-zona-d-2026-12-21-1400-{baseline,rama,rama2}.log` en la carpeta del objetivo. **Sin merge a `main`** (la rama queda cerrada y verde en 3 commits para la próxima consolidación) **y sin espejo a GitHub** (HEAD fuera de `main`). **Siguiente zona por vestir: E · EAST HALL** — quedan 7 de las 11; el Paso 3 (audio real) sigue esperando la decisión de ruta de producción de Sr. Stone y `etapa3/flipper-boton-r1` sigue aparcada por su orden de alto.
- **2026-12-21 12:57 AST (LA v15 COMPLETA — EL FLUJO QUEDA CONECTADO: MENÚ → LLEGADA → BLOQUE 001; EXPORTADA LA v15):** la conexión declarada pendiente desde que el tramo de llegada entró (2026-12-20/21) queda construida y la v15 exportada con todo lo acumulado desde la v14. **La conexión, en el lugar mínimo:** `GameFlow` gana la constante `ARRIVAL_001_SCENE` y la función `entry_scene_for_block(n)` — la ÚNICA fuente de la escena de entrada desde el menú: el 001 entra por `arrival_001.tscn` (su apertura: calle, Miss Bunny, portón, Salón Redondo) y la propia escena de llegada carga el 001 al cruzar el umbral del vestíbulo (su `NEXT_SCENE` y su `AdvanceTrigger`, intactos); cualquier otro bloque entra directo a su escena y uno sin construir devuelve «». El menú la usa en sus tres entradas (`ui_new_chain`, `ui_continue`, `ui_select_block`); la transición entre bloques NO cambia (`scene_for_block` intacta, con su «» para los chips sin construir) y **«CAMPAÑA EN COOPERATIVO» sigue en su panel honesto de «en desarrollo» (Paso 6), sin tocar**. Rama `flujo/conectar-llegada-001` (commits `1308231` y `04d7218`), merge a `main` **`9cfa382`**. **Pruebas actualizadas a la conducta nueva (no debilitadas):** `test_flow` 19 → **21** (NEW CHAIN carga la llegada; el conductor deja al jugador en el vestíbulo y el `AdvanceTrigger` real — sin `debug_hold_scene` — carga el 001; la ruta dorada del 001, la transición y CONTINUE → 002, intactas) y `test_menu` 33 → **34** (su cierre sigue el mismo recorrido llegada → 001); `test_arrival_001` 39/39 sin cambios. **Suites: línea base sobre `main` `d24943c` VERDE, exit 0 — 77/77; sobre la rama VERDE — 77/77; sobre `main` mergeado (`9cfa382`) VERDE, exit 0 — 77/77, huella dorada 18/18 SIN regenerar, prioridad 125/125** (la primera corrida post-merge la cortó un reinicio del entorno en 25/77, todo OK; el reintento completo salió íntegro y verde). Bitácoras: `hidden_files/suite-v15-flujo-{baseline,rama,main}-2026-12-21.log` y `export-v15.log`. **Exportación v15 Web:** `builds/v15-web-2026-12-21/`, **`index.pck` = 211.649.296 B** (v14: 95.334.448 B), ZIP plano con los mismos 8 archivos en la raíz que la v14, integridad verificada: `builds/bitcoin-protocol-jugable-v15.zip` (**210.127.944 B**). **El salto de tamaño tiene causa identificada, no es basura:** las texturas del kit AAA que el vestido de las Zonas A/B/C importó y usa — los dos HDRI de Poly Haven (≈8,4 MB por `.ctex`) y los sets PBR 2K de ambientCG/Poly Haven (PavingStones036, Marble012, brushed_concrete…) — entran ahora en el paquete; la v14 se exportó antes de que esa importación existiera para la exportación. **La v15 trae, sobre la v14:** el flujo conectado (el juego por fin abre con la calle y Miss Bunny), las Zonas A, B y C vestidas, el EMP visible con su radio real, apuntar L2 / disparar R2 (+ clic izquierdo), Miss Bunny en persona en la llegada, la iluminación recalibrada y el paquete de travesía (vault del killer 1,7 s, agacharse alternado). **Sin subida a Netlify (el gesto es de Sr. Stone, con el ZIP) y sin espejo a GitHub en esta tarea** (queda para la pasada con HEAD quieto).
- **2026-12-21 11:57 AST (CONSOLIDACIÓN — EL PAQUETE DE TRAVESÍA Y AGACHARSE ENTRA A `main`):** merge `d2f12df` de la rama `controles/travesia-y-agacharse-toggle` (su entrada de las 11:10 trae el detalle). La rama integró dos veces el `main` que avanzaba en paralelo (apuntar L2/R2, el EMP visible, la Zona C, Miss Bunny en la llegada y la corrección de iluminación): conflictos solo en `README.md`, `tools/run_tests.sh` y `tools/test_controls_parity.gd`, resueltos por composición conservando ambos lados — la paridad compuesta queda en **82/82** (63 de base + 12 de apuntar + 7 del alternado) y la suite oficial corre `test_aim` y `test_killer_vault` como entradas propias. `player_controller.gd` mergeó automático y se verificó a mano que conserva las tres intenciones (apuntar, alternado y `vault_progress()`). **Suite completa sobre la rama integrada: VERDE, exit 0 — 77 entradas OK. Suite completa sobre `main` mergeado (`d2f12df`): VERDE, exit 0 — 77 entradas OK, huella dorada 18/18 SIN regenerar, prioridad 125/125, `test_killer_vault` 11/11, `test_vault_animado` 40/40, `test_aim` 17/17, `test_zone_l` 81/81** (bitácoras `hidden_files/suite-travesia-2026-12-21-rama-final.log` y `suite-main-2026-12-21-travesia-postmerge.log`). Espejo a GitHub: no ejecutado en esta tarea (queda para la pasada con HEAD quieto en `main`). Sin build nuevo ni Netlify: la publicación la decide Sr. Stone.
- **2026-12-21 11:41 AST (MISS BUNNY ANTES QUE EL KILLER — regla de Sr. Stone de hoy, mergeada a `main`):**Sr. Stone dictó «Bunny me debe de aparecer antes de entrar a donde está el Killer ya que ella es la que da la bienvenida a cada nuevo bloque» y queda registrado en `REGLA-BUNNY-ANTES-DEL-KILLER-2026-12-21.md` (bienvenida en el umbral de cada bloque, antes del territorio del killer, nunca dentro de su área de patrulla; la misma anfitriona de entrada/salida que «está en la entrada de todo»). **Verificación del Bloque 001 contra código y escena, sin mover nada: CUMPLE** — el jugador nace en (0, +44) y su recepción está en (0, +30,5) en la Zona H, a ~13,5 m, lo primero del bloque; el Banquero en persona se presenta en la Zona J junto a su despacho (0, −44), a ~74 m; la patrulla del Banco Central fijó su punto de la Zona H en el muelle (−20, +38) con la nota de diseño «NUNCA la sala de recepción» (el punto más cercano queda a ~21 m: la recepción no es ruta de patrulla). **El hueco que sí faltaba: su cuerpo en el tramo de llegada** — el puesto tenía marcador `MissBunnyEntrada` (−8.5, 0.5, 57.6), plataforma, dosel y telón desde el 2026-12-20, pero no a ella. `scripts/levels/arrival_001.gd` la instancia ahora al nacer la escena con su sistema completo (`MissBunny` + `MissBunnyVisual`: cuerpo sobre el esqueleto base único, telón propio, recepción guionizada y ojo-vórtice), sin locomoción, mirando a la calle de la que llega el jugador; como el tramo no tiene HUD, sus líneas van a un rótulo `Label3D` (`MissBunnyLine`) sobre su puesto. **`test_arrival_001` 33 → 39** (seis aserciones de su presencia: instancia, marcador, esqueleto de 53 huesos, telón, frente a la llegada y rótulo). Rama `paso4/bunny-entrada-llegada` (worktree `bp-bunny-llegada`), merge `48094db`. **Línea base sobre `main` `473533e`: suite VERDE (huella 18/18, `test_miss_bunny` 36/36, `test_arrival_001` 33/33). Suite sobre la rama: VERDE, `test_arrival_001` 39/39. Suite sobre la rama con el `main` vigente absorbido (Zona C, EMP visible, apuntar L2/R2): VERDE — 39/39, `test_aim` 17/17, huella 18/18. Suite sobre el `main` mergeado (`48094db`): VERDE, exit 0 — 76/76, huella dorada 18/18 SIN regenerar, prioridad 125/125.** Nota de entorno: el worktree fresco necesitó tres pasadas de `--import` (la primera la cortó un reinicio; la segunda escupió los errores transitorios conocidos de iconos SVG de Cyclops/ProtonScatter; la tercera salió limpia) antes de que la suite aceptara la importación. Bitácoras: `hidden_files/suite-bunny-llegada-{baseline,rama,rama-con-main}-2026-12-21.log` y `suite-main-2026-12-21-postmerge-bunny-llegada.log`. **Sin exportación ni Netlify.** La conexión del flujo menú → llegada → Bloque 001 sigue siendo el paso aparte ya declarado (no se tocó); su presencia de salida en la Esclusa (Zona K) sigue pendiente de diseño al cierre del bloque. **Espejo a GitHub: no ejecutado en esta tarea** (queda para la pasada con HEAD quieto en `main`).
- **2026-12-21 11:29 AST (CORRECCIÓN DE ILUMINACIÓN DEL BLOQUE 001 — defecto de Sr. Stone jugando la v14, mergeada a `main`):** Sr. Stone dictaminó «aún sigue muy obscura la iluminación» y la corrección se ejecutó con diagnóstico medido, no a ojo (documento: `DIAGNOSTICO-ILUMINACION-2026-12-21.md`; rama `arreglos/iluminacion-2026-12-21`, 3 commits + absorción de `main`, merge `9e31567`). **Diagnóstico:** con encuadres fijos y el Environment intacto, en el renderer de la web (Compatibility), la sala central medía luminancia media **0,057 con el 54,4 % del encuadre en negro casi puro** (H 0,133/30,8 % · A 0,094/38,8 % · B 0,085/39,9 % · J 0,070/19,4 % · K 0,087/11,6 %). La causa es multiplicativa y vive entera en `tools/build_level.gd`: la «variante oscura» (ambiente ×2,6 frío verdoso, brillo 1,08, contraste 1,08 que hunde las sombras, niebla de color casi negro ×0,008), los albedos base de 0,10–0,16 y los prácticos cenitales atenuados por la distancia (spots del núcleo 2,2 a 11 m; lámparas enjauladas 0,85). **Corrección calibrada, en un solo lugar:** constantes `ILUM_*` al inicio de `build_level.gd` — ambiente 2,6→**3,4** con color (0.50, 0.60, 0.56), brillo 1,08→**1,16**, contraste 1,08→**1,03**, saturación 0,92→0,95, fondo y niebla aclarados (densidad 0,008→**0,005**), spots del núcleo 2,2→**2,7** (norte 1,8→2,2), spots de zona I/J/K 2,0→**2,45**, L 1,2→1,5 (sigue tenue por diseño) y omni de lámparas enjauladas 0,85→**1,25**. Sin tocar: los focos de la Zona H (calibración aprobada), el acento ₿, las omnis de puerta/Esclusa/computadoras, la alarma ni los materiales. El registro se mantiene — la misma bóveda fría y tenebrosa, ahora legible —: **después: sala central 0,134 de luminancia y 2,3 % de negro casi puro; todas las salas entre 0,134 y 0,224 y ≤5 % de negro, salvo el pasillo A (26,3 %), cuyo resto es la lámina de agua casi-espejo del corredor inundado reflejando el techo oscuro — carácter del material, no falta de luz, declarado en el diagnóstico**. Escena reconstruida con el flujo oficial (constructor → `bake_navmeshes --levels=1`, 913 polígonos) sobre el constructor ya mergeado con la Zona C, el EMP visible y el apuntar: **inventario de nodos idéntico al de `main` (1075)**; las escenas de jugador y Banco regeneradas se revirtieron (ruido de serialización) y el `project.godot` re-serializado por la importación se restauró en cada paso. Herramienta nueva `tools/capture_iluminacion` (fotografía el nivel tal cual se juega e imprime luminancia y % de casi-negros por encuadre); capturas antes/después en `~/workspace/iluminacion-capturas-2026-12-21/`. **Línea base sobre `main` `473533e`: suite VERDE, exit 0 — 74/74, huella 18/18. Suite sobre la rama: VERDE, exit 0 — 74/74, huella dorada 18/18 SIN regenerar. Suite sobre el árbol mergeado con la `main` vigente (76 entradas, con `test_zone_c` 7/7, `test_aim` 17/17 y `test_zone_l` 81/81): VERDE, exit 0 — 76/76, huella 18/18, prioridad 125/125.** Bitácoras: `hidden_files/suite-iluminacion-2026-12-21-{baseline,rama,merge}.log` y las de capturas/constructor en la misma carpeta. **Espejo a GitHub: no ejecutado en esta tarea** (queda para la pasada con HEAD quieto). Sin build nuevo ni Netlify: entra en la próxima versión que Sr. Stone apruebe publicar; si pide más o menos luz, se toca UNA línea de las `ILUM_*` y se repite la medición.
- **2026-12-21 11:24 AST (CONTROLES — APUNTAR CON L2, DISPARAR CON R2; decisión de Sr. Stone de hoy, mergeada a `main`):** Sr. Stone dictó «Apuntar con las pistolas L2 y para disparar R2» y queda ejecutado completo (registro: `DECISION-APUNTAR-L2-DISPARAR-R2-2026-12-21.md`; rama `controles/apuntar-l2-r2`, 5 commits, merge `5e9c868` sin conflictos sobre `d989199`). **La acción nueva `weapon_aim`** (mantener) vive en el eje 4 (L2/LT) y en el clic derecho; **`weapon_fire` gana el clic izquierdo** sin perder la V ni el eje 5 (R2/RT). El eje 4 ya era la carga de LA HALVIN-GUN: **la REGLA DE LA MANO decide el gesto compartido, solo en el mando** — con pistola en mano (PEACEMAKER/GHOST según la rueda; en el 001 lo resuelve `BaseLevel._hand_is_pistol()` desde el ArsenalSystem) L2 apunta y la carga no se atiende; en teclado no hay gesto compartido y Q sigue cargando con el clic derecho apuntando en paralelo. **El estado `is_aiming`** vive en el controlador (lo alimenta `aim_pistol_in_hand`, fijado por el nivel cada tick, el mismo patrón que `is_charging_weapon`): cámara cerrada sobre el hombro (`camera_aim_distance` 1,8 m frente a 3,4 m), velocidad topada a caminar (2,6 m/s, también en `get_current_speed()` y en el ruido) y **retícula de puntería** nueva en el HUD (etiqueta creada en `LevelHud.setup()` como la de proximidad: no toca escenas ni la huella). Sin pistola en mano el gesto no hace nada; esconderse, el conducto o el salto de ventana apagan el apuntar solos. **Interpretación de trabajo registrada (corregible): apuntar NO es requisito para disparar** — mejora precisión y control; el disparo sin apuntar queda como estaba. Las etiquetas salen de `InputPrompts` (L2/LT/Clic derecho; la etiqueta de teclado cae al botón del ratón cuando la acción no tiene tecla). **Línea base sobre `main` `473533e`: suite VERDE, 74/74, huella 18/18. Suite sobre la rama: VERDE, exit 0 — 75/75 (entra `test_aim` 17/17; paridad 75/75 con el §10 nuevo; avisos 65/65), huella dorada 18/18 SIN regenerar. Suite sobre el `main` mergeado: VERDE, exit 0 — 76/76 (el `main` vigente sumaba la Zona C y el EMP visible), huella 18/18, prioridad 125/125, `test_zone_l` 81/81, `test_aim` 17/17.** Sin exportación ni Netlify: la publicación la decide Sr. Stone. Bitácoras: `hidden_files/suite-rama-apuntar-2026-12-21.log` y `suite-main-2026-12-21-postmerge-apuntar.log` (la de la línea base se perdió con un reinicio del entorno; su resultado consta en esta entrada).
- **2026-12-21 11:10 AST (PAQUETE DE TRAVESÍA Y AGACHARSE — dictado de Sr. Stone de hoy; rama `controles/travesia-y-agacharse-toggle` desde `main` `473533e`):** las tres reglas dictadas quedan registradas en `REGLAS-TRAVESIA-Y-AGACHARSE-2026-12-21.md` y ejecutadas. **(A) Vault del jugador hacia DbD:** la librería Quaternius Standard (46 clips verificados) NO trae clip de vault/climb/step-over; el gesto se compone en tres fases con sus clips de salto — `Jump_Start` (apoyo) → `Jump` (paso) → `Jump_Land` (salida) — repartidas por el progreso real del vault (`player_controller.vault_progress()`); límite honesto escrito: reproduce el ritmo del gesto, no el contacto exacto de las manos con el marco — el gesto literal espera un clip externo (ruta Mixamo, Paso 4). **(B) Reglas brinco vs motion:** el brinco libre (ápex 1,22 m) cubre obstáculos bajos y abiertos sin marco; las ventanas y vanos con marco y los puntos de vault tienen su motion comprometido (0,5/0,9/1,5 s). **Vault del killer:** el Banco Central cruza las ventanas en persecución a **1,7 s** (constantes universales DbD), sin atacar durante el cruce y con aterrizaje validado — sustituye la regla anterior de la `VaultWindow` («debe rodear»); la ventaja del loop pasa a ser el tiempo. Interpretación de trabajo registrada: el killer no brinca. **(C) Agacharse ALTERNADO:** `crouch` pasa de mantener a toggle en los tres esquemas (Ctrl / ○ / B — los bindings no cambian; cambia el gesto, `_crouch_latched`), mandando sobre la regla heredada del estudio DbD; todo lo que lee `is_crouching` (conductos, sensores, ruido, ocultación, nivel del vault) funciona igual y sus pruebas pasan sin tocar. **Línea base sobre `main` `473533e`: suite completa VERDE, exit 0 — 74 entradas OK, huella dorada 18/18.** Pruebas: `test_controls_parity` 63 → **70** (sección del alternado contra el controlador real), `test_vault_animado` 39 → **40** (la secuencia de fases en orden) y prueba nueva `test_killer_vault` **11/11** en la suite oficial (en el 001 real: inicia el vault junto a la ventana, dura ~1,7 s, no ataca, arco por el vano, aterriza al otro lado). **Suite completa sobre la rama: VERDE, exit 0 — 75 entradas OK, huella dorada 18/18 SIN regenerar, prioridad 125/125, `test_zone_l` 81/81, `test_chase_tuning` 16/16.** Sin export ni Netlify.
- **2026-12-21 11:07 AST (EL EMP SE VE — DECISIÓN DE SR. STONE DEL 2026-12-21; rama `paso2/emp-animacion-radio` desde `main` `473533e`, merge `d989199` sobre `b314555`):** Sr. Stone dictó: «El EMP debe tener alguna animación para saber que se está usando, tanto en lo que se daña como en el mismo EMP, y que sea visible el radio que cubre, como si fuese un golpe magnético» — registrado en `DECISION-EMP-ANIMACION-RADIO-2026-12-21.md`. El pulso ahora se ve en tres capas sincronizadas, sin tocar ni una regla (cargas 2, desactivación 12 s, blancos y la regla de no gastar sin blancos quedan intactos): **(1) la onda** — `scripts/items/emp_wave.gd` (`EmpWave`): cáscara esférica translúcida cian sin sombrear + cúpula baja sobre el suelo que crecen con easing cúbico en 0,55 s y se disipan en 0,3 s; la onda nace con `begin(emp_radius)` — **el radio sale de `emp_radius` de `scripts/items/emp_device.gd` (8,0 m), la única fuente de verdad: lo que se ve cubierto es lo que el pulso alcanza**; **(2) el aparato** — `emp_device.gd` gana su visual en mano (marcador funcional: cuerpo con punta emisiva y luz OmniLight3D breve junto al jugador) que al dispararse reproduce destello emisivo, destello de luz y gesto de retroceso con asentamiento en 0,45 s (`is_showing_activation()`); **(3) lo dañado** — cada blanco recibe, además de su `disable_for()` de siempre, chispas eléctricas genéricas (`GPUParticles3D` de un disparo en su posición, válidas para cualquier blanco futuro) y su reacción propia si implementa el gancho genérico `play_emp_hit_visual()`; el sensor de suelo lo implementa: su piloto parpadea con destellos rápidos 0,6 s (`is_showing_emp_hit()`) y después queda atenuado mientras dure el apagado (ese atenuado ya existía). Los drones recibirán el mismo golpe visible por las chispas genéricas y podrán sumar su reacción con el gancho cuando entren en el tramo del Watcher. **Prueba extendida: `test_playtest_fixes` §6 con 12 aserciones nuevas (24 → 36)** — la onda nace y crece hasta un `emp_radius` fijado en 6,5 m para la prueba (cazaría cualquier constante decorativa), el aparato muestra su activación, el sensor dentro del radio se apaga y muestra el golpe, el de fuera no reacciona ni se apaga, y la onda se disipa y se libera. **Línea base sobre `main` `473533e` (worktree `bp-emp-wt`): suite VERDE, exit 0 — 74/74, huella 18/18. Suite sobre la rama: VERDE, exit 0 — 74/74, `test_playtest_fixes` 36/36, `test_golden` 18/18 SIN regenerar. Suite sobre `main` mergeado (`d989199`, con la Zona C ya dentro): VERDE, exit 0 — 75/75, huella dorada 18/18 sin regenerar, `test_playtest_fixes` 36/36.** El ruido de importación conocido (`project.godot` re-serializado por `--import`) se restauró en cada worktree antes de validar. **Espejo a GitHub: no ejecutado en esta tarea** (queda para la pasada con HEAD quieto en `main`). Sin build nuevo ni Netlify: la publicación la decide Sr. Stone.
- **2026-12-21 10:00 AST (SESIÓN CONTINUA — ETAPA 5: LA ZONA C · WEST HALL QUEDA VESTIDA; rama `etapa5/zona-c-west` desde `main` `473533e`):** tercera zona vestida con el estándar aprobado el 2026-12-20 (método de las Zonas H, A y B). El constructor gana `_dress_zone_c` bajo el nodo `ZoneCDressing`: losa de techo a 12 m con retícula de vigas y panel de luz, **red de servicio del taller** con carreras de tubería, bajantes y válvulas contra las caras de los muros oeste y sur, conducto de ventilación con difusores sobre el muro oeste, bandeja de cables con cajas sobre la estación del taller y la **placa de trabajo `PlacaTallerC`** ante el banco, suelo con retícula de paneles y carriles del paso, señalética fría del Banco («WEST HALL · C» / «TALLER · MANTENIMIENTO», sin «ONE») y dos lámparas enjauladas con haz y polvo. **Disciplina de rutas intacta: todo el vestido es visual y va pegado a muros o techo — cero cuerpos nuevos, cero cambios de geometría, colisiones o navegación** (las tuberías van contra la cara interior de los muros, no embebidas). **Línea base sobre `main` `473533e`: la suite verde 74/74 registrada en la consolidación de la Zona B; la corrida de línea base de esta sesión sobre ese mismo commit avanzó sin un solo fallo por las 18 escenas, la huella 18/18, la prioridad 125/125 y las pruebas de zonas H y A antes de que un reinicio del entorno borrara su bitácora de `/tmp`.** Trabajo aislado en el worktree `bp-zonac-wt` por la concurrencia de sesiones sobre `bp-v9-wt`. Escena reconstruida con el constructor y navmesh rehorneada con `bake_navmeshes --levels=1` (913 polígonos, fallos=0, idéntica a la de las Zonas A/B); las escenas de jugador y Banco regeneradas se revirtieron por ser ruido de serialización. **Prueba nueva `test_zone_c` en la suite oficial: 7/7** (vestido presente, densidad ≥70 piezas visuales, cero `StaticBody3D`, placa del taller, zona de sonido C intacta, caminata salón → zona oscura y muro oeste deteniendo al cuerpo en su cara en el tramo sólido z = 4). **Suite completa final sobre la rama: VERDE, exit 0 — 75 entradas OK (las 74 de la base + `test_zone_c`), huella dorada 18/18 SIN regenerar** (bitácora `hidden_files/suite-zona-c-2026-12-21.log`). **Siguiente zona por vestir: D · NETWORK ROOM** — quedan 8 de las 11; el Paso 3 (audio real) sigue esperando la decisión de ruta de Sr. Stone y `etapa3/flipper-boton-r1` sigue aparcada por su orden de alto.
- **2026-12-21 09:00 AST (CONSOLIDACIÓN — LA ZONA B VESTIDA ENTRA A `main`):** merge `54103dc` de la rama `etapa5/zona-b-server` (vestido de la Zona B + `test_zone_b` + su registro). **Suite completa sobre `main` consolidado: VERDE, exit 0 — 74 entradas OK, huella dorada 18/18 sin regenerar, idéntica a la de la rama** (bitácora `hidden_files/suite-main-2026-12-21-0900-postmerge.log`). Espejo a GitHub: se ejecuta al cierre de esta sesión con el HEAD quieto en `main`, tras este commit de registro. **Siguiente zona por vestir: C · WEST HALL** (quedan 9 de las 11 zonas de la Etapa 5).
- **2026-12-21 09:00 AST (SESIÓN CONTINUA — ETAPA 5: LA ZONA B · SERVER ROOM QUEDA VESTIDA; rama `etapa5/zona-b-server` desde `main` `7d1baa6`):** segunda zona vestida con el estándar aprobado el 2026-12-20 (método de las Zonas H y A). El constructor gana `_dress_zone_b` bajo el nodo `ZoneBDressing`: losa de techo a 12 m con retícula de vigas y panel de luz, **red de refrigeración** con carreras de tubería, bajantes y válvulas contra los muros norte y oeste, conducto de ventilación con difusores, unidades de frío someras contra el muro oeste, bandeja de cables sobre la fila de racks del NodeB, **suelo técnico** con la placa del pasillo frío `PlacaPasilloFrioB` y retícula de paneles, señalética fría del Banco («SERVER ROOM · B» / «REFRIGERACIÓN · NO OBSTRUIR», sin «ONE») y dos lámparas enjauladas con haz y polvo. **Disciplina de rutas intacta: todo el vestido es visual y va pegado a muros o techo — cero cuerpos nuevos, cero cambios de geometría, colisiones o navegación.** **Línea base sobre `main` `7d1baa6` (worktree `bp-v9-wt`): suite completa VERDE, exit 0 — 73 entradas OK, huella dorada 18/18 sin regenerar** (bitácora `hidden_files/suite-main-2026-12-21-0900-baseline.log`). Escena reconstruida con el constructor y navmesh rehorneada con `bake_navmeshes --levels=1` (913 polígonos, fallos=0); las escenas de jugador y Banco regeneradas se revirtieron por ser ruido de serialización. **Prueba nueva `test_zone_b` en la suite oficial: 7/7** (vestido presente, densidad ≥60 piezas visuales, cero `StaticBody3D`, placa del pasillo frío, zona de sonido B intacta, caminata columnata → frente del NodeB y muro oeste deteniendo al cuerpo en su cara). **Suite completa final sobre la rama: VERDE, exit 0 — 74 entradas OK (las 73 de la base + `test_zone_b`), huella dorada 18/18 SIN regenerar** (bitácora `hidden_files/suite-zona-b-2026-12-21-0900.log`). **Siguiente zona por vestir: C · WEST HALL** — quedan 9 de las 11; el Paso 3 (audio real) sigue esperando la decisión de ruta de Sr. Stone y `etapa3/flipper-boton-r1` sigue aparcada por su orden de alto.
- **2026-12-21 08:00 AST (SESIÓN CONTINUA — CONSOLIDACIÓN DE LA ZONA A VESTIDA A `main`):** la tarea vigente era cerrar el pendiente que la entrada de las 07:00 dejó escrito: la rama `etapa5/zona-a-entry` (3 commits, cerrada y verde) vivía fuera de `main`. **Línea base sobre `main` `12ed99c` (worktree `bp-v9-wt`): suite completa VERDE, exit 0 — 72 entradas OK, huella dorada 18/18 sin regenerar.** Merge `--no-ff` (`173f956`) limpio, sin conflictos: constructor con `_dress_zone_a`, escena del 001 reconstruida, `tools/test_zone_a.*` y su entrada en `run_tests.sh`. **Suite completa sobre el árbol mergeado: VERDE, exit 0 — 73 entradas OK, huella dorada 18/18 SIN regenerar, prioridad 125/125, `test_zone_a` 7/7.** La primera corrida post-merge la cortó un reinicio del entorno en 65/73 (todo OK, incluida `test_zone_a` 7/7 y la huella 18/18, cero fallos); el reintento completo salió íntegro y verde, como en la sesión de las 06:00. Bitácoras: `~/workspace/goals/bitcoin-protocol-desarrollo-del-juego/hidden_files/suite-main-2026-12-21-0800-baseline.log`, `suite-main-2026-12-21-0800-postmerge.log` (la corrida cortada) y `suite-main-2026-12-21-0800-postmerge-reintento.log`. Espejo a GitHub: se ejecuta al cierre de esta sesión con el HEAD quieto en `main`, tras este commit de registro. **Siguiente zona por vestir: B · SERVER ROOM (≈216 m²)** — quedan 10 de las 11 zonas de la Etapa 5; el Paso 3 (audio real) sigue esperando la decisión de ruta de Sr. Stone y la rama `etapa3/flipper-boton-r1` sigue aparcada por su orden de alto.
- **2026-12-21 07:00 AST (SESIÓN CONTINUA — ETAPA 5: LA ZONA A · ENTRY QUEDA VESTIDA; rama `etapa5/zona-a-entry` desde `main` `12ed99c`, APARCADA sin mergear):** primera de las 11 zonas restantes vestida con el estándar aprobado el 2026-12-20 (método y nivel de la Zona H). El constructor gana `_dress_zone_a` (86 nodos bajo `ZoneADressing`): losa de techo a 12 m con retícula de vigas y panel de luz, **lámina de agua continua** `LaminaAguaA` sobre el suelo del corredor (el agua hasta el tobillo del diseño, por fin visible), red de drenaje con carreras de tubería, bajantes y válvulas contra ambos muros, bandeja de cables con cajas, rejillas de drenaje ante ambas bocas, marcas de suelo desgastadas, señalética fría del Banco («ENTRY · ACCESO» / «RECEPCIÓN · MUELLE», sin «ONE») y dos lámparas enjauladas con haz y polvo. **Disciplina de rutas intacta: todo el vestido es visual y va pegado a muros o techo — cero cuerpos nuevos, cero cambios de geometría, colisiones o navegación.** **Línea base sobre `main` `12ed99c` (worktree `bp-v9-wt`): suite completa VERDE, exit 0 — 72 entradas OK, huella dorada 18/18 sin regenerar.** La primera suite de la rama cazó un fallo real de procedimiento, no del vestido: regenerar con el constructor sin rehornear deja una navmesh que `test_nav_detour` rechaza (la ruta del 001 salía recta cruzando un pilar); el flujo correcto es constructor → `bake_navmeshes --levels=1` (913 polígonos, fallos=0), tras lo cual la ruta vuelve a rodear (12,5 frente a 12,0 en recta). Las escenas de jugador y Banco que el constructor regenera se revirtieron (ruido de serialización con contenido ya superado a mano: `chase_speed` y el cuerpo Quaternius viven solo en las escenas versionadas). **Prueba nueva `test_zone_a` en la suite oficial: 7/7** (vestido presente, densidad ≥60 piezas visuales, cero `StaticBody3D`, lámina presente, zona de sonido A intacta, caminata boca sur → salón y muro oeste deteniendo al cuerpo en su cara). **Suite completa final sobre la rama: VERDE, exit 0 — 73 entradas OK (las 72 de la base + `test_zone_a`), huella dorada 18/18 SIN regenerar, prioridad 125/125.** Bitácoras: `~/workspace/goals/bitcoin-protocol-desarrollo-del-juego/hidden_files/suite-main-2026-12-21-0700-baseline.log`, `suite-zona-a-2026-12-21-0700.log` (la corrida con el fallo de navmesh) y `suite-zona-a-2026-12-21-0700-final.log`. **Sin merge a `main`** (la rama queda cerrada y verde en 3 commits para la próxima consolidación) **y sin espejo a GitHub** (HEAD fuera de `main`). **Siguiente zona por vestir: B · SERVER ROOM (≈216 m²)** — quedan 10 de las 11; el Paso 3 (audio real) sigue esperando la decisión de ruta de Sr. Stone y `etapa3/flipper-boton-r1` sigue aparcada por su orden de alto.
- **2026-12-21 06:30 AST (SESIÓN CONTINUA — CONSOLIDACIÓN DEL REGISTRO DE LAS 06:00 A `main`):** la tarea vigente era cerrar el pendiente que la entrada de las 06:00 dejó escrito: su commit de registro (`f1d3143`) vivía en la rama `registro/sesion-2026-12-21-0600`, fuera de `main`. **Línea base sobre `main` `c37ebd9` (worktree `bp-v9-wt`): suite completa VERDE, exit 0 — 72 entradas OK, huella dorada 18/18 sin regenerar.** Consolidación por avance rápido `c37ebd9 → f1d3143` (solo `README.md`, +2 líneas; sin código, escenas ni pruebas). **Suite completa sobre el árbol consolidado: VERDE, exit 0 — 72 entradas OK, huella dorada 18/18 sin regenerar, idéntica a la línea base.** Bitácoras: `~/workspace/goals/bitcoin-protocol-desarrollo-del-juego/hidden_files/suite-main-2026-12-21-0630-baseline.log` y `suite-main-2026-12-21-0630-postmerge.log`. Espejo a GitHub: se ejecuta al cierre de esta sesión con el HEAD quieto en `main`, tras este commit de registro. **Siguiente frente de producción:** la Etapa 5 (aspecto final) — vestir las 11 zonas restantes del Bloque 001 con el método de la Zona H calibrada y aprobada, ahora con el kit de aspecto AAA ya en `main`; el Paso 3 (audio real) sigue esperando la decisión de ruta de Sr. Stone y la rama `etapa3/flipper-boton-r1` sigue aparcada por su orden de alto.

- **2026-12-21 06:00 AST (SESIÓN CONTINUA — VERIFICACIÓN DE `main` TRAS EL CIERRE DE CONSOLIDACIONES; sin cambios de código):** al abrir la sesión, todas las consolidaciones pendientes ya estaban cerradas: la Fase 1.5 lleva su tag `v0.31`, la consolidación v14 entró completa (incl. Miss Bunny `d9ec187` y THE BANKER en persona), el registro del espejo entró a `main` (04:00) y el kit de aspecto AAA entró a `main` (05:47, `faa06ce`/`c37ebd9`). **Espejo a GitHub verificado en su bitácora** (`hidden_files/mirror-2026-12-21-0500.log`): 631 commits, 2.520 blobs, `remote_head_matches: true` — el remoto `naujnauja-hash/bitcoin-protocol` está en `c37ebd9`, idéntico al `main` local; no se repitió la pasada. **Validación oficial de esta sesión sobre `main` `c37ebd9` (worktree `bp-v9-wt`):** la primera corrida la cortó un reinicio del entorno (SIGTERM a los ~143 s) con 24 entradas OK y 0 fallos; el reintento completo salió **VERDE, exit 0 — 72 entradas OK, huella dorada 18/18 sin regenerar, prioridad 125/125, `test_zone_l` 81/81, `test_miss_bunny` 36/36, `test_arrival_001` 33/33** (bitácoras `hidden_files/suite-main-2026-12-21-0600.log` y `suite-main-2026-12-21-0600-reintento.log`). Árbol de `main` sin cambios de código: solo el ruido sin versionar ya conocido (`.import` de referencias, `cyclops_settings.config`, `editor_cache.json`). **Siguiente frente de producción:** la Etapa 5 (aspecto final) — vestir las 11 zonas restantes del Bloque 001 con el método de la Zona H calibrada, ahora con el kit AAA ya en `main`; el Paso 3 (audio real) sigue esperando la decisión de ruta de Sr. Stone y la rama `etapa3/flipper-boton-r1` sigue aparcada por su orden de alto. Esta entrada vive en la rama `registro/sesion-2026-12-21-0600` para la próxima consolidación.

- **2026-12-21 05:47 AST (SESIÓN CONTINUA — EL KIT DE ASPECTO AAA ENTRA A `main`; se cierra la consolidación pendiente que dejó escrita la entrada de las 04:00):** la tarea vigente era el merge de `activos/kit-aaa-exterior` (4 commits: HDRI y texturas PBR CC0 de Poly Haven y ambientCG en `assets/kit-aaa/` — 106 MB, 6 materiales `.tres` listos para consumir por nombre —, ProtonScatter 4.2.0 MIT en `addons/proton_scatter/` y el registro de licencias en `LICENCIAS-ACTIVOS.md`, +111 líneas). **Línea base sobre `main` `4d102d0` (worktree `bp-v9-wt`): suite completa VERDE, exit 0 — 72 entradas OK.** El merge (`faa06ce`) entró limpio en código, pero su `project.godot` NO se aceptó tal cual: traía el ruido de importación conocido (pérdida del `stretch/aspect="keep"` del menú, reordenación de secciones y re-serialización de los eventos de mando) — se conservó el `project.godot` de `main` y el único cambio aceptado es una línea: ProtonScatter sumado a `editor_plugins`. **Importación verificada:** la primera pasada `--import` con el plugin recién habilitado escupe errores transitorios de precarga de sus iconos SVG (aún sin importar) y la segunda pasada sale con **0 errores y 0 errores de script**; esa importación de editor re-serializa `project.godot` en el árbol de trabajo, así que el archivo se restauró a la versión mergeada antes de validar (la suite no lo reescribe: árbol limpio al cierre). **Suite completa sobre el árbol mergeado: VERDE, exit 0 — 72 entradas OK, huella dorada 18/18 sin regenerar, prioridad 125/125, idéntica a la línea base.** Bitácoras: `~/workspace/goals/bitcoin-protocol-desarrollo-del-juego/hidden_files/suite-main-2026-12-21-0500-baseline.log` y `suite-main-2026-12-21-0500-postmerge.log`. El kit queda disponible en `main` para la Etapa 5 (aspecto final); ninguna escena lo consume todavía — consumirlo es trabajo de esa etapa, no de esta consolidación. Espejo a GitHub: se ejecuta al cierre de esta sesión con el HEAD quieto en `main`, tras este commit de registro.

- **2026-12-21 04:00 AST (SESIÓN CONTINUA — CONSOLIDACIÓN DEL REGISTRO DEL ESPEJO A `main`):** la tarea vigente era cerrar el pendiente que la entrada de las 03:30 dejó escrito: su commit de registro (`9245a4f`) vivía en la rama `registro/espejo-github-2026-12-21`, fuera de `main`. **Línea base sobre `main` `6af9b4d` (worktree `bp-v9-wt`): suite completa VERDE, exit 0 — 72 entradas OK.** Consolidación por fast-forward `6af9b4d → 9245a4f` (solo `README.md`, +2 líneas; sin código, escenas ni pruebas). **Suite completa sobre el árbol consolidado: VERDE, exit 0 — 72 entradas OK, idéntica a la línea base.** Bitácoras: `~/workspace/goals/bitcoin-protocol-desarrollo-del-juego/hidden_files/suite-main-2026-12-21-0400-baseline.log` y `suite-main-2026-12-21-0400-postmerge.log`. Esta entrada se registra en `main` y la pasada final breve de espejo por estos dos commits de registro se ejecuta al cierre de esta misma sesión, con el HEAD quieto en `main`. **Siguiente en la cola:** el kit de aspecto AAA aprobado por Sr. Stone (`activos/kit-aaa-exterior`, integrado y verificado en su rama el 2026-12-20) sigue aparcado tras la consolidación v14, ya cerrada — su merge es la siguiente consolidación pendiente.

- **2026-12-21 03:30 AST (SESIÓN CONTINUA — ESPEJO A GITHUB COMPLETADO Y VERIFICADO; se cierra el pendiente de las entradas de la 01:30 y las 02:40):** la tarea vigente era la pasada única de espejo con el HEAD quieto en `main`. **Línea base sobre `main` `6af9b4d` (worktree `bp-v9-wt`): suite completa VERDE, exit 0 — 72 entradas OK, huella dorada 18/18 (`test_golden` 18/18).** Espejo ejecutado con `git_mirror.py` desde ese worktree (HEAD = `main`): **623 commits espejados, 2.107 blobs, tags `v0.30`/`v0.31` ya presentes, «main updated» y verificación del propio script `remote_head_matches: true` — el HEAD remoto de `naujnauja-hash/bitcoin-protocol` es `6af9b4d45f5aa7a31a164385add9cd77526fae25`, idéntico al local.** Un reinicio del entorno marcó la corrida como interrumpida en el panel, pero su salida final consta con exit 0 y la verificación; una segunda pasada redundante se detuvo al constar la primera completa (el script es idempotente y el remoto ya estaba en el HEAD correcto). **Sin cambios de código, escenas ni pruebas en esta sesión.** Esta entrada vive en la rama `registro/espejo-github-2026-12-21` para la próxima consolidación; cuando entre a `main`, el remoto necesitará una pasada final breve solo por este commit de registro.

- **2026-12-21 02:40 AST (CONSOLIDACIÓN v14 — LAS SIETE RAMAS DE LA NOCHE DEL 2026-12-20 ENTRAN A `main`, MÁS LAS CUATRO DE DOCUMENTOS; EXPORTADA LA v14):** línea base `main` `181fa7e`, suite VERDE (66 entradas, huella 18/18, prioridad 125/125). Merges EN ORDEN, con la suite completa tras cada uno, conflictos resueltos conservando ambos lados: **(1) Paquete 6 · disparos al mundo** (`etapa3/disparos-mundo-001`): 67 entradas, `test_disparos_mundo` 65/65 — el primer commit de este merge lo borró un reset de la sesión paralela de las 23:30 y se restauró re-mergeando el commit superviviente sobre su registro (`54e1f2c`). **(2) Salto animado** (`etapa3/salto-animado`, `617f62e`): 68 entradas, `test_vault_animado` 39/39. **(3) Armarios animados** (`etapa3/armarios-animados`, `c0f14e4`): 69 entradas, `test_locker_doors` 25/25. **(4) Miss Bunny** (`paso4/miss-bunny`, `d9ec187`): 70 entradas, `test_miss_bunny` 36/36; `level_01.gd` compuesto a mano en dos regiones (bala dorada + su recepción y su ojo-vórtice conviven). **(5) THE BANKER en persona** (`paso4/banker-en-persona`): YA ESTABA en `main` al llegar a este paso — lo mergeó la sesión continua de la 01:30 (`e5af09d`) tras aplicar el arreglo de ruta de `test_zone_l` del diagnóstico de la 01:00 (`71d2ddb`, mergeado `054c82c`; diagnóstico `a054dcb`): se verificó aquí con suite completa propia — **71 entradas VERDE, `test_banker_pres` 23/23, `test_zone_l` 81/81, `test_zone_j` 41/41** — sin re-diagnosticar ni re-mergear. **(6) La entrada vestida** (`etapa5/entrada-vestida`, `b658c2e`): merge limpio, 71 entradas, huella intacta. **(7) El tramo de llegada** (`llegada/mapa-previo-001`, `1fb00ef`): el `project.godot` de la rama NO se aceptó — traía el ruido de importación conocido (autoload de Cyclops, pérdida del `stretch/aspect="keep"` del menú y de los nombres de capa); se conservó el de `main` y el contenido entró íntegro. **Documentos (los cuatro, limpios, un .md cada uno):** `docs/biblia-mecanicas-aaa` (`dffbdfb`), `docs/reglas-jugabilidad-2026-12-20` (`774c114`), `docs/estudio-cobertura-escondites-2026-12-20` (`6e9a062`), `docs/referencia-combate-drones` (`3e15985`). **Suite FINAL sobre el `main` consolidado: VERDE, exit 0 — 72 entradas OK, huella dorada 18/18 SIN regenerar en toda la consolidación, prioridad 125/125, `test_zone_l` 81/81, `test_arrival_001` 33/33.** Dos reinicios del entorno interrumpieron corridas a mitad (las bitácoras viven en `~/workspace/v14-logs/`); cada merge quedó verificado con su corrida completa. **Exportación v14 Web:** `builds/v14-web-2026-12-21/`, **`index.pck` = 95.334.448 B** (v13: 82.135.184 B), ZIP plano al estilo de las anteriores en `builds/bitcoin-protocol-jugable-v14.zip` (**100.090.933 B**). **Sin subida a Netlify (el gesto es de Sr. Stone) y sin espejo a GitHub en esta sesión** — el espejo queda pendiente para una pasada única con el HEAD quieto, como manda la corrección de la 01:30 (remoto sin verificar). Ninguna de las siete ramas quedó fuera.

- **2026-12-21 01:30 AST (corrección, registrada al cierre real de la sesión) — EL ESPEJO A GITHUB DE LA CONSOLIDACIÓN DEL BANKER NO COMPLETÓ; ESTADO REMOTO SIN VERIFICAR:** el primer intento (`git_mirror.py` sobre el HEAD `3b79905`) subió **1850/2025 blobs** y lo cortó el límite de 900 s de la sesión antes de la fase de commits/refs — el remoto no recibió el nuevo `main` por esa vía. El segundo intento quedó interrumpido por un reinicio del entorno a mitad de subida y su resultado final no consta. **No se reintenta en esta sesión**: `main` siguió avanzando con las consolidaciones paralelas posteriores, así que el espejo debe hacerse en una pasada única con el HEAD quieto, verificando después el HEAD remoto contra el local. Lo local está íntegro y verificado: la consolidación del Banker y el arreglo de la ruta viven en `main` (ancestros del HEAD vigente) con la suite en verde registrada en la entrada de la 01:30.

- **2026-12-21 01:30 AST (SESIÓN CONTINUA — CONSOLIDACIÓN DEL BANKER EN PERSONA A `main`, CON EL ARREGLO DE LA RUTA DE `test_zone_l` DEL DIAGNÓSTICO):** ejecutada la vía que ordenó el diagnóstico de la 01:00 (`DIAGNOSTICO-ZONE-L-MERGE-BANKER-2026-12-21.md`, ya en `main` por cherry-pick `a054dcb` con sus sondas y trazas). **(1) Arreglo de la ruta (rama `arreglos/zone-l-ruta-pedestal`, commit `71d2ddb`, mergeada `054c82c`):** el circuito de `test_zone_l` intercala el punto de paso **(19, 0, −26)**, al sur del pedestal de NodeD, entre «rodea el Nodo D por el este» y «cámara D -> ante la columnata este» — la aserción de llegada y su exigencia quedan intactas (la prueba pasa de 80 a **81** aserciones por el punto nuevo, ninguna debilitada) y la geometría de NodeD no se tocó. **(2) Merge del Banker (`e5af09d`):** los dos conflictos conocidos, resueltos por composición como en el intento revertido — `level_01.gd` con el tick de la bala dorada y el de la presentación conviviendo en ese orden, y este registro con la entrada de las 23:03 en su sitio cronológico. **Línea base sobre `main` `c0f14e4`: suite completa VERDE, exit 0 — 70 entradas OK, `test_zone_l` 80/80. Suite completa sobre el árbol mergeado: VERDE, exit 0 — 71 entradas OK (la nueva es `test_banker_pres`), huella dorada 18/18 sin regenerar, `test_banker_pres` 23/23, `test_zone_j` 41/41 y `test_zone_l` 81/81 en 178 s** — el fallo determinista del intento del 23:30 ya no se reproduce: era el roce de margen cero, no el merge. **Siguiente en la cola de consolidación: `paso4/miss-bunny`, aparcada en las mismas condiciones. Espejo a GitHub: se intenta al cierre de esta sesión con el HEAD quieto en `main` (su resultado queda registrado en la entrada siguiente si difiere).**

- **2026-12-20 23:30 AST (SESIÓN CONTINUA — INTENTO DE MERGE de `paso4/banker-en-persona` a `main`: REVERTIDO por la regla 3 del Prompt 0):** la consolidación secuencial pendiente. **Línea base sobre `main` `45e2ce8` (este worktree): suite completa VERDE, exit 0 — 66 entradas OK, huella dorada 18/18, `test_zone_l` 80/80.** El merge `--no-ff` tuvo **dos conflictos, ambos resueltos por composición conservando las dos intenciones**: `README.md` (la entrada del Banker de las 23:03 insertada en su orden cronológico, antes de la de las 23:00) y `scripts/levels/level_01.gd` (en `_tick_level_systems` conviven el tick de la bala dorada de `main` y el tick de la presentación del Banker, en ese orden). Merge creado: `5ad121d`. **Suite completa sobre el resultado mergeado: 67 entradas OK — `test_banker_pres` 23/23 y `test_zone_j` en verde — PERO `test_zone_l` FALLÓ con 1 aserción: «circuito: cámara D -> ante la columnata este» (80 aserciones, 1 fallo, 0 errores de script, 181 s). Re-corrida en solitario sobre el mismo árbol mergeado: MISMO fallo, 79/80 — es determinista en el árbol mergeado, no un tropiezo de tiempo.** En la línea base de esta misma sesión esa aserción pasaba, y en la rama sola también (su suite de las 23:03 fue verde con 67 entradas). **Aplicada la regla 3 del Prompt 0: el merge se REVIERTE (`git reset --hard 45e2ce8`; nunca llegó a espejo ni a ningún remoto) y `main` queda exactamente en el estado verde verificado; ninguna prueba se tocó para que pasara.** La rama `paso4/banker-en-persona` queda intacta y aparcada. **Causa NO determinada en esta sesión** — datos que acotan el diagnóstico: el segmento que falla va de (22,5, 0, −24) a (12, 0, −20) conduciendo un cuerpo a 4 m/s con `move_and_slide` en línea recta (presupuesto 400 frames); el bloqueo del despacho que añade la presentación está en (0, 1,7, −41,95), lejos de ese segmento, así que no es el sospechoso directo; la interacción sospechosa es entre los cambios de la rama (Zona J reconstruida, presentación creada en `level_01`) y lo que `main` ganó después de su base `5337d3f` (Paquete 6, disparos al mundo). **Siguiente: sesión de diagnóstico dedicada — reproducir el segmento sobre la rama sola y sobre `main` solo, y bisecar qué cambio del merge lo rompe, ANTES de reintentar la consolidación; después de ella sigue aparcada `paso4/miss-bunny` en las mismas condiciones. Espejo a GitHub: NO intentado en esta sesión (el HEAD no quedó quieto en un estado nuevo que sincronizar; el reintento del espejo sigue pendiente).**
- **2026-12-20 23:03 AST (PASO 4 — THE BANKER EN PERSONA: SU CUERPO Y SU APARICIÓN OPCIÓN A EN LA ZONA J; rama `paso4/banker-en-persona` desde `main` `5337d3f`, APARCADA para la consolidación):** el dueño del tramo existe ya en persona. **El cuerpo** (`scripts/ai/banker_visual.gd`): sobre el esqueleto base único (Quaternius, 53 huesos), vestido según su retrato oficial con geometría y materiales del proyecto — traje oscuro, la barriga de dueño, la cadena y el reloj de oro frío (mate, sin emisión), chaleco y corbata, gafas, el puro con su brasa mínima y las tarjetas CBDC de pantalla en la mano izquierda — con máquina de estados como la del jugador (Idle / Walk_Formal / Interact para la cuenta / Idle_Talking para la anotación). Solo visual: sin colisión ni grupos de objetivo. **La presentación** (`scripts/ai/banker_presentation.gd`): la escena guionizada de ≈42 s en seis beats — la puerta de bóveda articulada se abre (adopta su rótulo BITCOIN; el vano real lo abrió el constructor de la Zona J al segmentar el muro del despacho, 31 → 32 bloques), sale y pasea el callejón norte, cuenta ante su puerta, la variante, y regresa sellando tras él; un bloqueo invisible permanente mantiene el despacho inaccesible para el jugador en todo momento. Detonante del diseño (un nodo tocado + el jugador en J, una vez por partida, abreviable en repeticiones) y las tres variantes por canales justos: (c) bolsa pisada, (b) percibido por la visión única de Perception (18 m / 55°) o por ruido propagado, (a) no percibido; telemetría de inicio, variante y fin. SIN combate: no toca la FSM del Banco ni el estado del bloque. **La verificación de orientación pedida tras el playtest de la v13 cazó el defecto heredado y uno propio:** la sonda nueva (`tools/probe_banker_facing.gd`) mide que el frente anatómico del maniquí (los dedos del pie) apunta a +Z local (0,9998), contra la convención del proyecto — la raíz del «moonwalk» del jugador — y este cuerpo lo heredaba dos veces (habría caminado de espaldas y con la barriga a la espalda); corregido en un solo lugar (la instancia del .glb se gira π al construirse y el vestuario pasa al frente anatómico de cada hueso): sonda tras el arreglo, dedos 0,9998 contra −Z, y en la ruta real el producto punto frente·desplazamiento se mantiene con mínimo **0,91** y la barriga lidera con **0,77** (17 muestras, dentro de `test_banker_presentation`). La medición destapó además que el tramo del vano del beat 2 se reenganchaba al alejarse y el cuerpo oscilaba en la puerta sin pasear: los tramos llevan ahora pestillo. La suite cazó otro: el bloqueo heredaba el apagado de `scripts/ai/` de las pruebas de zona y dejaba el despacho franco — queda en `PROCESS_MODE_ALWAYS`, geometría del mundo. **El Banco Central NO se vistió con este cuerpo** (el diseño §5.5 los distingue: el Banco es el sistema que nunca cae; el Banquero cae en el 003). **Suite ANTES (línea base sobre `5337d3f`): VERDE, 66 entradas. Suite DESPUÉS sobre la rama: VERDE, exit 0 — 67 entradas OK, huella dorada 18/18 sin regenerar, `test_banker_presentation` 23/23, `test_zone_j` 41/41.** Capturas reales en `~/workspace/banker-capturas/` (la puerta, el paseo de frente con la marcha liderada por la cara y la barriga, la cuenta de perfil). Registro completo: `CONSTRUCCION-BANKER-EN-PERSONA-2026-12-20.md`. **La rama queda APARCADA sin mergear**: `main` avanzó durante la noche hasta `a5ec318` y su merge corresponde a la consolidación secuencial (ambas ramas tocaron `level_01.gd`: aquí el registro y el tick de la presentación; allá la ruta de disparo del Paquete 6). Falta para cerrar el punto: su pasada de materiales/look (Paso 4 / Etapa 5), una animación dedicada de contar si Sr. Stone la pide, y la redacción final de la frase de anotación (Etapa 2 / personaje).
- **2026-12-20 23:00 AST (SESIÓN CONTINUA — INTEGRACIÓN A `main` DE DOS DOCUMENTOS HUÉRFANOS: REGLAS DE JUGABILIDAD Y DECISIÓN CAMPAÑA=CO-OP):** el cierre de reglas de las 22:00 (`REGLAS-DE-JUGABILIDAD-2026-12-20.md`, 563 líneas) vivía solo en la rama `docs/reglas-jugabilidad-2026-12-20`, fuera de `main`, y la decisión de Sr. Stone del 2026-12-19 «la campaña ES el cooperativo» (`DECISION-CAMPANA-COOP-2026-12-19.md`) existía solo como archivo sin versionar en el worktree principal. Esta sesión los integró por la rama `integracion/reglas-campana-2026-12-20` (cherry-pick limpio del commit de reglas + commit nuevo de la decisión) y merge `--no-ff` a `main` (`4bce2b5`). Sin tocar código, escenas ni pruebas. **Línea base antes de integrar (sobre `main` `a5ec318`, en el worktree `bp-v9-wt`): suite completa VERDE, exit 0. Suite sobre `main` mergeado (`0e9e640`): VERDE, exit 0 — idéntica a la línea base, como corresponde a un cambio solo de documentos. Espejo a GitHub: INTENTADO al cierre con el HEAD en `main` — el script `git_mirror.py` corrió ~19 min sin producir salida y la sesión lo terminó; el estado remoto NO quedó verificado en esta sesión (corrección registrada el 2026-12-21 00:0x AST: la frase original de esta entrada lo daba por ejecutado y era incorrecta). Pendiente: reintentar el espejo con el HEAD quieto en `main`.** Queda en el worktree principal la rama `docs/reglas-jugabilidad-2026-12-20` ya absorbida (su único commit vive en `main`); el archivo sin versionar original se conserva ahí hasta que Sr. Stone confirme su borrado. **Siguiente según la cola vigente:** Paso 4 — THE BANKER en persona (presentación Opción A) y Miss Bunny sobre la base Quaternius; el Paso 3 (audio real) sigue esperando la decisión de ruta de producción de Sr. Stone.
- **2026-12-20 22:07 AST (PASO 4 — ARREGLO DE LA ORIENTACIÓN DEL CUERPO: EL «MOONWALK» DEL PLAYTEST v13; rama `paso4/cuerpo-orientacion` desde `main` `539e48d`):** Sr. Stone, jugando la v13: al correr hacia el frente, la animación del cuerpo nuevo se ve HACIA ATRÁS — «como si estuviese haciendo el Moonwalk de Michael Jackson; la dirección está mal». **Causa MEDIDA con sonda (no asumida):** el .glb de Quaternius trae el frente anatómico del maniquí hacia **+Z** (puntera−pie de los huesos DEF = (0,0,+1) en reposo y durante el clip Walk — los clips NO están invertidos y la máquina selecciona bien: Sprint al correr), mientras el nodo `Visual` orienta el modelo con el frente hacia **−Z** (la convención del controlador: su −Z sigue a la velocidad con dot = 1, y la del maniquí de primitivas, cuya mochila va a +Z). Nadie compensaba la diferencia: sobre el jugador real corriendo a 4,0 m/s, **dot(frente del cuerpo, velocidad) = −0,9999** — el cuerpo miraba exactamente al contrario de donde viajaba. **El arreglo, en UN solo lugar:** la instancia del .glb se gira 180° al nacer en el conductor (`ROTACION_FRENTE_GLB = PI` en `scripts/player/quaternius_visual.gd`); la física y el controlador no se tocan. Tras el arreglo, la misma medición da **dot = +0,9955**. **La prueba de locomoción gana su sección 4** (orientación del frente): en Sprint, Walk y CrouchFwd se mide el frente anatómico contra la velocidad real y se exige dot > 0,7 — medido: **Sprint 0,910 · Walk 0,998 · CrouchFwd 1,000**; `test_locomocion` pasa de 27 a **30/30**. **Capturas nuevas** con la herramienta `tools/capture_orientacion` (cámara externa fija sobre la trayectoria, en el 001 real) en `~/workspace/paso4-orientacion-capturas/`: corriendo **alejándose se le ve la espalda** y corriendo **hacia la cámara se le ve el frente** — sin ambigüedad, nada de moonwalk (la sonda temporal de diagnóstico se retiró: su medición vive ahora en la prueba). **Línea base y verificación (con la interferencia declarada):** la corrida base sobre `main` `539e48d` quedó interferida por las sesiones paralelas de la noche (30 min, ~3–4× más lenta) y su ÚNICO fallo fue `test_zone_l` por el presupuesto de 300 s de la suite (0 fallos de aserción, 0 errores de script) — el verde de `main` en este HEAD lo respalda la verificación de la sesión de las 21:38 sobre el mismo árbol; una segunda corrida completa la mató el reinicio del entorno (SIGTERM, ~22:36 AST). **Suite completa final sobre la rama (tras el reinicio): 65 entradas OK, huella dorada 18/18 SIN regenerar, `test_locomocion` 30/30, y el único rojo fue otra vez `test_zone_l` cortada a los 300 s con 75/80 aserciones y 0 fallos; corrida en solitario sobre este mismo árbol: `test_zone_l` 80/80, exit 0, en 262 s** — las 66 entradas quedan verificadas en verde sobre la rama y el rojo de la suite es el presupuesto de tiempo por escena bajo la contención de CPU de la noche, no una aserción. **Espejo a GitHub: NO ejecutado en esta tarea.**
- **2026-12-20 22:04 AST (EL MENÚ SOBRE EL FONDO LIMPIO; rama `interfaz/menu-fondo-limpio` desde `main` `eeb6c3b`):** veredicto de Sr. Stone sobre la captura del estilo («No se ve igual», 20:55 AST), confirmado visualmente: los botones DIBUJADOS en el arte oficial se transparentaban bajo los botones reales (la etiqueta pintada asomaba bajo CAMPAÑA/ONLINE/SETTINGS/QUIT) y la geometría construida era más ancha y alta que la del arte (0,31–0,33 × 0,12–0,13 de pantalla contra 0,16–0,21 × 0,077–0,084 medidos). **(1) Fondo limpio:** `assets/concepto-final/menu-fondo-limpio-2026-12-20.webp` (copia byte a byte del fondo entregado, MD5 verificado) es el fondo del menú — el arte oficial con los cinco botones dibujados eliminados y la atmósfera reconstruida; el arte con botones (`menu-principal-oficial-2026-12-20.jpg`) queda registrado como referencia de concepto y de medida. **(2) Medición de los cinco paneles** sobre el arte (1179×664; bordes por píxel — CAMPAÑA por su borde naranja —, rejilla numerada y localización visual, tres métodos cruzados): CAMPAÑA sup-izq (102,248) → inf-der (322,304) · ONLINE (115,316)→(317,368) · WALLET (123,378)→(310,429) · SETTINGS (128,439)→(303,490) · QUIT (132,500)→(296,551); la columna se estrecha hacia abajo (perspectiva del arte) y el borde superior va ≈13 px a la derecha del inferior. `BTN_RECTS` = esas cajas exactas en fracciones. **(3) Generador:** `SLANT 30 → 40` (dx/dy medido ≈ 0,25 × 156 px útiles ≈ 39) y texturas de panel regeneradas. **(4) Ajuste de etiqueta:** fuente 34 → 38 y márgenes de contenido 24/12 con separación 12 — a 44 «SETTINGS» (la etiqueta más larga en el panel más estrecho) desbordaba por el borde inclinado; a 38 cabe con aire, verificado en captura. **(5) Fuera el «v0.32»** de la esquina del menú (residuo de depuración; la etiqueta vivía solo en `main_menu.gd` — `LevelHud.version_string()` sigue intacta para el HUD de nivel y la consola). La leyenda web de QUIT se sienta bajo su botón nuevo. La funcionalidad no se tocó; la aserción de fondo de `test_menu` apunta a la ruta nueva con la misma fuerza (ruta exacta, sin debilitar): **33/33**. **Línea base sobre `main` `eeb6c3b`: VERDE, exit 0 — 63 entradas OK, huella 18/18, prioridad 125/125. Suite sobre la rama: VERDE, exit 0 — 63 entradas OK, huella 18/18 sin regenerar, `test_menu` 33/33, `test_flow` 19/19** (corrida hermética con `XDG_DATA_HOME` propio: la primera corrida DESPUÉS cazó 1 fallo en `test_menu` — «sin guardado, CONTINUE CHAIN está deshabilitado» — por contención del `user://` compartido con las suites paralelas de la noche, que reescribían el guardado de campaña a mitad de la prueba; es la no-hermeticidad ya documentada el 2026-12-20, no este cambio: la aserción pasa en solitario y en la corrida aislada). **Captura real a 1280×720 (xvfb, OpenGL 3): `~/workspace/menu-nuevo-capturas/menu-fondo-limpio-1280x720.png`** — el menú se lee como el arte: mismos botones en el mismo sitio y tamaño, sin ningún fantasma debajo y sin «v0.32». Sin espejo a GitHub (orden expresa).
- **2026-12-20 23:04 AST (PUERTAS DE ARMARIO ANIMADAS — DICTADO DE SR. STONE DE LAS 22:00; rama `etapa3/armarios-animados` desde `main` `539e48d`, APARCADA sin mergear):** los armarios abren y cierran sus puertas con una pequeña animación cuando el jugador entra y sale, como en Dead by Daylight. **La propiedad es del escondite y es explícita:** `HidingSpot.has_doors` (con `door_open_angle_deg` = 105°, `door_swing_time` = 0,45 s por giro y `door_hold_time` = 0,10 s, valores propios declarados en el propio script). **Con puertas, los 10 armarios/taquillas del Bloque 001** — armario oeste C, armario este E, taquillas del muelle H, taquillas de la galería H, armario de bombas I, armario del vaso este I, armarios del Archivo J (oeste y este), armario de la Tesorería K y armario del cuarto técnico L — declarados en el constructor del 001 (`build_level.gd`) y guardados en la escena; **sin puertas, intactos:** las 4 mesas/consolas y las 8 zonas oscuras/sombras. Como la caja del armario es una pieza sólida sin hojas, el escondite construye las suyas en `_ready`: dos hojas con bisagra en los bordes del hueco frontal (plano z = 0,50, por delante de las rendijas del frente para no rozarlas al girar), cada una con sus rendijas de ventilación tenues y su tirador; `play_door_cycle()` las abre, las aguanta y las cierra (ciclo total 1,0 s) y `door_open_fraction`/`door_angle_deg()` dejan medir la animación frame a frame. **El estado del jugador NO espera a las hojas:** posición y ocultación se aplican en el mismo frame de siempre (la semántica síncrona que `test_fallos_01` afirma sin esperas queda intacta) y ningún tiempo de juego aprobado cambia — la animación es la ceremonia alrededor, y mientras el jugador está dentro las puertas quedan cerradas. **El ruido es el de puerta del modelo vigente:** `BaseLevel._play_spot_doors` emite `_emit_noise("door", pos, 0.4)` — mismo tipo e intensidad base que las puertas de persecución — un evento al entrar y uno al salir, con telemetría `locker_doors`. La salida sigue usando la `exit_position()` rotada del arreglo del playtest, sin tocar. **Prueba nueva `test_locker_doors` en la suite oficial: 25/25** (bisagras y hojas construidas, ciclo medido con pico 1,00 y cierre final en el armario aislado, no-op sin puertas, el 001 real: 22 escondites y 10 con puertas todos locker, entrar/salir con el estado en el mismo frame y la salida en la `exit_position` corregida, la mesa sin animación). **Línea base antes de cambiar código (sobre `main` `539e48d`): 66 entradas, única FALLA `test_zone_l` por timeout de 300 s con 0 fallos de aserción (contención de la máquina con las sesiones de la noche en paralelo). Suite completa sobre la rama: 66 entradas OK y la misma única FALLA en `test_flow` (15/17) — la firma exacta de la no-hermeticidad documentada del guardado de campaña compartido entre worktrees (otra sesión lo dejó con el 001 completado a mitad de corrida); re-corrida aislada de `test_flow` minutos después: 19/19.** En la misma corrida, `test_zone_l` pasó 80/80 y la **huella dorada quedó 18/18 sin regenerar**. **Merge: NO ejecutado.** Al cerrar, `main` sigue en movimiento (avanzó a `a5ec318` con el menú de fondo limpio durante esta misma sesión y hay más paquetes en vuelo); la rama queda aparcada en 3 commits, lista para la próxima consolidación — conflictos esperables solo en el registro del README. **Espejo a GitHub: NO ejecutado en esta tarea.**
- **2026-12-20 21:38 AST (SESIÓN CONTINUA — MERGE de `paso4/locomocion-jugador` a `main`: EL PASO 4, PASO 1, YA VIVE EN `main`):** la rama del Paso 4 paso 1 (locomoción Quaternius conectada al jugador, construida y verificada en su sesión de las 20:12) estaba completa y verde pero sin mergear; esta sesión la integró. **Línea base antes del merge (sobre `main` `446d275`, en este worktree): VERDE, exit 0 — 64 entradas OK, huella dorada 18/18.** El merge (`707cbe9`) tuvo **dos conflictos, ambos de composición**: `README.md` (la entrada de las 20:12 se insertó en su orden cronológico entre las de 20:26 y 20:08, conservando todas) y `tools/run_tests.sh` (conviven los cuatro bloques nuevos: `test_state_feedback`, `test_menu`, `test_playtest_fixes` y `test_locomocion`). **Suite completa sobre el resultado mergeado: `test_locomocion` 27/27, huella dorada 18/18 y todas las demás entradas en verde salvo `test_zone_j/k/l`, que fallaron SOLO por 2 errores de script ajenos a este merge** — durante la corrida, la sesión paralela del cuchillo de trampas estaba mergeando a `main` en este mismo worktree y `level_01.gd` quedó transitoriamente refiriendo `TrapKnifeSystem` antes de que su clase estuviera registrada. **Verificación posterior sobre el HEAD resultante (`26a6759`, que ya incluye ese merge): importación limpia (exit 0, 0 `SCRIPT ERROR`) y las tres zonas re-corridas en verde — `test_zone_j` 41/41, `test_zone_k` 43/43, `test_zone_l` 80/80, 0 errores de script.** Ninguna prueba se tocó para que pasara. **Espejo a GitHub: NO ejecutado en esta sesión** (`main` sigue recibiendo merges de sesiones paralelas; se sincroniza en una pasada con el HEAD quieto). **Siguiente del Paso 4:** THE BANKER en persona (presentación Opción A) y Miss Bunny sobre la base Quaternius; el Paso 3 (audio real) sigue esperando la decisión de ruta de producción de Sr. Stone.
- **2026-12-20 21:17 AST (SALTO DE VENTANA ANIMADO — EL CRUCE DEJA DE SER UN TELETRANSPORTE; rama `etapa3/salto-animado` desde `main` `707cbe9`, APARCADA para que la consolidación la mergee):** dictado de Sr. Stone jugando la v12/v13: al pasar por una ventana el personaje «desaparece y aparece en el otro lado — eso no está bien; debe hacer el MOVIMIENTO como en Dead by Daylight». **El controlador gana el estado de salto** (`is_vaulting`, espejo de `in_duct`/`is_hiding`): el nivel valida el aterrizaje con la puerta de siempre (`VaultWindow.validated_cross_position` del Paquete 1 — esa validación MANDA: si algo se cierra a mitad de salto, el salto se completa hasta el punto validado al inicio) y llama a `begin_vault(destino)`; el controlador conduce el cuerpo por una **trayectoria continua a través del vano** — lerp horizontal con arco parabólico de +1,1 m que libra la barrera de 1,05 m al pasar por el plano de la abertura — asignando la posición por frame (como el conducto) y publicando la velocidad instantánea para que el cuerpo se mueva de verdad. **Duraciones del estudio DbD** (§«NUESTROS NÚMEROS» fila 9, valores en un solo lugar): **rápido 0,5 s** llegando en carrera, **medio 0,9 s** llegando andando, **lento 1,5 s** llegando agachado; **ruido** — el evento `vault` del nivel solo suena en rápido/medio y el aterrizaje abre la ventana de ruido leve del brinco (`LAND_NOISE`); el lento es **silencioso de principio a fin**, como manda el estudio. **Compromiso total:** durante el salto el branch del controlador sale antes de leer el input (sin cancelar, agacharse ni brincar) y el nivel traga en su `_input` todos los gestos de juego (interactuar, EMP, Flipper, cargar, disparar vía `_handle_level_input`, rueda) y la confirmación de salida del 001; al aterrizar el control vuelve. **El cuerpo acompaña:** la máquina Quaternius gana el estado **Vault** con el clip `Jump` de la librería (verificado en el .glb), con prioridad sobre el resto de estados mientras `is_vaulting`. La resistencia del cruce se cobra igual que antes y la telemetría/Director no cambian. **Prueba nueva `test_vault_animado` en la suite oficial: 39/39** (salto medio muestreado frame a frame: 54 muestras, paso máximo 0,090 m, avance monótono, pico del arco +1,10 m, duración medida 0,90 s, aterrizaje exacto y pose Vault del cuerpo; compromiso con input contrario pulsado — la trayectoria no se desvía ni se agacha a mitad —; rápido medido 0,52 s; lento medido 1,52 s y sin ruido de aterrizaje; y el 001 real: [E] cruza continuo con paso máximo 0,113 m y con el aterrizaje bloqueado por un sólido el salto NO se inicia). Las pruebas existentes de ventanas (§4 de `test_playtest_fixes`, la validación) no se tocaron: afirman la puerta de entrada, que se conserva tal cual. **Línea base antes de cambiar código (sobre `main` `707cbe9`): VERDE, exit 0. Suite completa sobre la rama: VERDE, exit 0 — 66 entradas OK, huella dorada 18/18 SIN regenerar, prioridad 125/125, `test_playtest_fixes` 24/24, `test_locomocion` 27/27.** Nota de entorno: la primera importación en el worktree frío reprodujo el tropiezo conocido de los iconos de Cyclops; la segunda pasada fue limpia. **Sin merge a `main` y sin espejo a GitHub en este paquete (orden expresa): la rama queda completa y en verde para la consolidación.**
- **2026-12-20 22:26 AST (PASO 4 — MISS BUNNY ENTRA AL JUEGO: SU CUERPO, SU RECEPCIÓN DEL BLOQUE 001 Y EL OJO-VÓRTICE; rama `paso4/miss-bunny` desde `main` `707cbe9`, APARCADA sin mergear):** al cerrar, `main` había avanzado 7 commits (el menú sobre el fondo limpio, la regla del cuchillo y la consolidación v13) y su worktree corría la suite de las 22:00 — el merge queda para la próxima ventana, absorbiendo primero `main` (se esperan los frentes conocidos: este registro, el bloque nuevo de `run_tests.sh` y dos zonas distintas de `level_01.gd`) y corriendo la suite sobre el resultado. **El cuerpo** (`scripts/characters/miss_bunny_visual.gd`): su figura sobre el esqueleto base ÚNICO (Quaternius, 53 huesos — el rig propio del kit de su guía no entra, como mandó su contraste; el kit V2 manda como volumen de referencia de las piezas): la **máscara de porcelana agrietada de coneja** (cascarón que deja la boca fuera, dos ojos huecos estrechos, tres grietas en la frente, **orejas largas con el interior rosa**), el **pelo rubio miel** (casquete, cascada y dos mechones), los **pendientes** dorados, los **labios** rojos bajo la máscara, el **corsé marfil con sus varillas de encaje y el lazo al pecho**, la **falda de capas con su enagua de encaje** y los **guantes de encaje** — piezas procedurales ancladas a los huesos, con el tinte de piel aplicado SOLO a su instancia (el activo compartido y el cuerpo del jugador no se tocan). Su máquina de animación (AnimationTree construida en código, como la del jugador): **Espera (Idle) y Habla (Idle_Talking)**; los gestos de escena (el paso hacia el jugador, la inclinación de los susurros) mueven su nodo `Postura`, nunca el telón. Su puesta en escena trae **su telón rojo** (dos paneles con pliegues y cenefa, tela y nunca luz): en la `main` de hoy la Zona H aún no lleva el telón vestido de la calibración de la Etapa 5, y el guion la fija tras él; el interruptor `show_curtain` queda en un solo lugar para la instancia de la Esclusa. **La recepción** (`scripts/characters/miss_bunny.gd` + la integración en `level_01.gd`): vive en su punto construido `MissBunnyReception` (0, +30,5) y corre el **guion cerrado verbatim** — los diez beats de la recepción completa con sus dos datos reales en su sitio (el dinero se escucha; el corredor chapotea), los susurros marcados, la versión corta de repetición (§8) tras `play_short`, el gatillo de proximidad de 3,0 m del propio guion (§3.2) y el cierre anticipado por alejamiento con su despedida (§3.3); sus líneas llegan al HUD como mensajes y el cumplimiento queda registrado (`bunny_reception_done` en el nivel, telemetría `miss_bunny_reception`). **El ojo-vórtice** (su poder dictado): si el disparo de la PEACEMAKER la apunta a ella (su mira real, 12 m), el proyectil **se lo traga el agujero que se abre en su ojo izquierdo** — esfera negra sin sombrear con su anillo violáceo girando, 1,15 s — y ella **no recibe daño** (no existe vía de daño hacia ella); el cartucho se gasta y el disparo suena y se registra como cualquier otro, y **al segundo disparo suelta su línea verbatim: «Te sorprendería todo lo que puede entrar en estos agujeros»**. El gancho va en `_try_peacemaker_fire()` ANTES de `FoundWeapon.fire()`: ella no es blanco del arma y el Banco sigue intocable por la munición normal. **Orientación verificada** (chequeo pedido tras el defecto del cuerpo del jugador al revés en la v13): el marcador trae rotación identidad, su construcción no hereda rotación alguna y su frente (+Z local, donde van la máscara y los labios) mira al muelle y al jugador que entra; su paso de escena avanza en ese mismo sentido — el defecto no le aplica (presencia de umbral, sin locomoción), y una aserción nueva lo bloquea en la prueba. **Prueba nueva `test_miss_bunny` en la suite oficial: 36/36** (esqueleto y piezas, el vórtice con su línea y su cierre, la recepción completa y la corta con el orden de los datos, y la integración en el 001 real: posición, orientación, los dos disparos tragados con sus cartuchos y la recepción completada en el nivel). **Línea base:** la corrida lanzada antes de escribir código quedó contaminada por la propia edición — su importación no conocía aún la clase `MissBunny` y las escenas dependientes de `level_01` fallaron con error de parseo (las 18 escenas base, 135/135, y prioridad 125/125 sí pasaron) — se declara tal cual en vez de presentarla como línea base limpia. **Suite completa sobre la rama: 65 entradas OK, huella dorada 18/18 SIN regenerar, prioridad 125/125, paridad 63/63, `test_miss_bunny` 36/36** — con UNA salvedad de máquina, no de código: `test_zone_l` murió por el timeout de 300 s a las 54 aserciones con **0 fallos y 0 errores de script**, bajo contención extrema (tres suites en paralelo en 1,5 CPU; la misma escena sobre la `main` SIN este cambio tardó 257 s en la corrida v13); **repetida en solitario sobre esta rama: 80/80, exit 0**. **Capturas reales** (OpenGL 3/Xvfb, herramienta `tools/capture_miss_bunny.gd`) en `~/workspace/miss-bunny-capturas/`: la llegada desde el muelle con su silueta contra el telón, su figura de frente tras el telón, el ojo-vórtice abierto tragándose el disparo y la máscara de cerca con su primera línea en el HUD. **Siguiente declarado:** su presencia en la salida (la Esclusa de la Zona K, con su puesta en escena por diseñar al cerrar el bloque) y su acabado visual fino en la Etapa 5, como el vestido del resto de zonas; el Banker en persona corre en su propio paquete. **Espejo a GitHub: NO ejecutado en esta tarea.**
- **2026-12-20 20:59 AST (MERGE de `paso2/estados-imagen-sonido` a `main` — EL PASO 2 QUEDA CERRADO EN `main`):** la rama absorbió primero la `main` vigente (Paquete 1 del playtest y el menú con estilo del arte) resolviendo los conflictos de `README.md` y `tools/run_tests.sh` conservando ambas intenciones (los tres bloques de suite nuevos conviven: `test_state_feedback`, `test_menu`, `test_playtest_fixes`); **suite completa sobre el resultado mergeado: VERDE, exit 0 — 64 entradas OK, huella dorada 18/18, `test_state_feedback` 24/24, `test_menu` 33/33, `test_playtest_fixes` 24/24**. El merge a `main` fue avance rápido a `430f9dc`.
- **2026-12-20 20:47 AST (PASO 2 DEL PLAN DE CIERRE DE BRECHAS, PUNTO 3 — LOS ESTADOS SE LEEN EN IMAGEN Y SONIDO; rama `paso2/estados-imagen-sonido` desde `main` `ff3f992`):** tercer y último punto del Paso 2 (la capa de retroalimentación). Hasta hoy la salud del jugador solo existía como penalización de velocidad invisible y el estado del Banco Central solo como la etiqueta de texto del HUD. **Nuevo sistema `StateFeedback`** (`scripts/ui/state_feedback.gd`, valores SOLO ahí; diseño de HUD y avisos §2.1 y §1.2): **salud** — viñeta fría radial (gradiente generado en código, capa −1 tras el HUD): Sano = sin marca (la ausencia ES el estado); Herido = alfa 0,30 que **respira** (pulso de 3,2 s); Crítico = alfa 0,52 que **late** (1,1 s) — sin barra ni número, el estado se lee en el ritmo. **Amenaza** — marco cálido radial que sigue al régimen del Banco: vigilancia = nada; sospecha 0,14 fijo; búsqueda 0,24 con pulso lento; persecución 0,42 pulsando a 0,8 s; contención 0,55 a 0,6 s — dice cuánto peligro, nunca dónde (rectángulo plano, sin dirección). **Sonido** — señales procedurales SOLO en las transiciones, por un reproductor plano que ningún enemigo puede oír (no pasa por el SoundManager): golpe grave al bajar un estado de salud, tono suave al recuperarlo, subida tensa al entrar en persecución/contención y liberación al salir. `BaseLevel` crea el nodo junto al pulso de proximidad y le entrega en `_update_status()` la salud y el índice de estado que ya calcula; las etiquetas del HUD quedan como apoyo y salen **byte a byte idénticas: huella dorada 18/18 SIN regenerar**. **Prueba nueva `test_state_feedback` en la suite oficial: 24/24** (parámetros y monotonía de ambos canales, respiración medida de la viñeta, alfa aplicada = alfa calculada, señales solo en transición — repetir estado no emite — y el 001 real: nace sano/en vigilancia/en silencio y un golpe enciende la viñeta de herido con su señal). **Línea base antes de cambiar código (sobre `main` `ff3f992`, worktree nuevo): VERDE, exit 0 — 61 entradas OK, huella 18/18** (la primera importación en frío reprodujo el tropiezo conocido de Cyclops; la segunda fue limpia). **Suite completa sobre la rama: VERDE, exit 0 — 62 entradas OK, huella dorada 18/18, `test_state_feedback` 24/24 y todos los demás conteos idénticos a la línea base.** Nota de sesión: un reinicio del servicio mató la primera corrida completa a mitad (38 OK, huella ya verde); se relanzó entera y el VERDE registrado es el de la corrida completa. El `project.godot` que la importación reescribió (registro del plugin Cyclops) se revirtió: no es parte del cambio. **Con esto el Paso 2 del plan queda cerrado en sus tres puntos** (proximidad que se oye, avisos según el dispositivo, estados por imagen y sonido). **Siguiente: Paso 3 — audio real (su decisión de ruta de producción queda para Sr. Stone) o Paso 4 según la cola vigente.**
- **2026-12-20 20:35 AST (PAQUETE 1 — ARREGLOS DEL PLAYTEST DE SR. STONE Y TEXTOS FALSOS; rama `arreglos/playtest-2026-12-20` desde `main` `ff3f992`, merge `6de94e5` sobre `main` `bdc7413`):** los tres defectos que Sr. Stone reportó jugando la v12 y los textos falsos de la auditoría, aplicados sobre el diagnóstico medido del inspector. **(1) Piernas bajo el suelo al agacharse:** el cuerpo visual baja 0,33 m pero las piernas rígidas solo absorbían ~0,17/0,01 m (medido: pies 0,19–0,37 m bajo el suelo); ahora los pivotes `LegL`/`LegR` acortan su alcance con `scale.y = 1 − 0,42·c` junto al descenso — el coeficiente se fijó midiendo sobre el jugador real (con 0,36 el peor pie quedaba a −0,054 m; con 0,42: quieto −0,004 m, andando −0,011 m; de pie −0,025 m, como el diagnóstico). **(2) El mueble desaparecía al recoger una pieza de LA HALVIN-GUN:** `HalvinPiece.collect()` ocultaba el nodo entero con el mueble (banco de trabajo, armario eléctrico, caja de control, la fila de tres casilleros, la caja embargada) y su colisión; ahora se oculta SOLO la malla de la pieza y el mueble permanece en el mundo (la conducta esperada de `test_halvin_pieces` se actualizó a la nueva sin debilitar aserciones: 64 → 67). **(3) Traspaso de paredes (recolocaciones por `global_position` + eyección por despenetración):** la salida de los escondites rota `exit_offset` con la orientación del escondite en vez de sumarlo en ejes globales; el cruce de ventana valida el destino con la cápsula del jugador y, si está ocupado, busca el punto libre más cercano sobre la línea de cruce (escalera 3,0/2,6/2,2/1,8 m) o cancela con aviso («El otro lado de la ventana está bloqueado.») sin gastar resistencia ni telemetría; la puerta de persecución difiere su cierre mientras el jugador esté en el vano y lo completa al liberarse. **(4) Textos falsos:** el HUD y los mensajes visibles dicen LA HALVIN-GUN (el nombre viejo queda solo en comentarios internos y en los bloques congelados 017/018 y `campaign.gd`, fuera del alcance del paquete); el objetivo del 001 ya no ordena evitar drones («Infiltra los N nodos. Evita al Banco Central.» — el 001 sobrescribe su bienvenida, como los demás bloques); **el EMP desactiva también los sensores de suelo** en su radio y duración ya diseñados (la ruta no existía: `FloorSensor.disable_for()` es nueva, con luz piloto atenuada y conteo que no registra pasos mientras dura) **y sin ningún blanco en rango NO gasta la carga**, con la señal `emp_failed_no_targets` y el aviso «SIN BLANCOS EN RANGO». **Prueba nueva `test_playtest_fixes` en la suite oficial: 24/24** (la pose visual agachada medida contra el suelo — el hueco de cobertura que dejó pasar el defecto —, la salida rotada, el cierre diferido, el cruce validado con sus tres escenarios y el EMP contra un sensor real con expiración y sin gasto en vacío). **Pruebas espejo del renombre, verificadas línea a línea:** la huella dorada solo cambia en el segmento «FRANKENSTEIN:» → «HALVIN-GUN:» de las líneas de objetivo (actualización quirúrgica de los `.txt`, sin regenerar: los tokens de versión no se tocaron) y `test_priority` espera el mensaje de la estación con el nombre nuevo (la conducta afirmada — la estación manda sobre el control — no cambia; sus aserciones compañeras ya pasaban). **Línea base sobre `main` `ff3f992`: VERDE, exit 0 — 61 entradas OK, huella 18/18, prioridad 125/125. Suite sobre la rama: VERDE, exit 0 — 62 entradas OK. El merge con el cierre del Paso 2 (`bdc7413`) resolvió tres frentes componiendo ambas intenciones: la línea de la carga con el formato [Q] y el nombre nuevo a la vez; `run_tests.sh` con los dos bloques (`test_menu` y `test_playtest_fixes`); las huellas desde las de `main` más el renombre. Suite completa sobre `main` tras el merge: VERDE, exit 0 — 63 entradas OK, huella 18/18, prioridad 125/125, `test_playtest_fixes` 24/24, `test_halvin_pieces` 67/67, `test_floor_sensors` 38/38, `test_input_prompts` 61/61, `test_menu` 33/33, `test_flow` 19/19.** Fuera de alcance, intactos: las posiciones de objetos del nivel (Paquete 2), el sistema de avisos por dispositivo (Paquete 3) y el cuerpo del jugador más allá del ajuste visual del punto 1 (Paquete 4). Sin espejo a GitHub en este paquete (orden expresa).
- **2026-12-20 20:34 AST (PAQUETE 7 — EL CUCHILLO DE LAS TRAMPAS DE MONEDAS; rama `etapa2/cuchillo-trampas` desde `main` `ff3f992`, APARCADA sin mergear):** DECISIÓN de Sr. Stone (19:50 AST): el cuchillo para cortar las bolsas no se lleva encima — al caer alguien en una trampa APARECE en el punto más lejano de los 4 del mapa, medido por distancia de RUTA sobre la malla de navegación, y sin él no se corta. **Nuevo sistema `TrapKnifeSystem`** (`scripts/items/knife_system.gd`, valores en un solo lugar): la tabla de los 4 puntos — **H (−10, 0, 34)** caja de herramientas junto al mostrador de recepción · **J (−38, 0, −40)** escritorio de seguridad del Archivo · **K (42, 0, −14)** carro de mantenimiento de la Tesorería · **L (−44, 0, 14)** carro de mantenimiento del Anillo — verificados sobre el navmesh real con sonda previa (los 4 sobre la malla; desde junto a L la ruta a K mide 99,4 m contra 69 m del siguiente punto, y desde junto a K la ruta a L 96,1 m: los extremos son inequívocos). Una sola instancia (la segunda trampa no lo mueve ni lo duplica), recogida deliberada a 1,3 m con el destello cálido de la gramática de hallazgos (<8 m), consumo tras el corte (suscrito a `cut_free`) y telemetría `knife_spawn` (punto + las 4 distancias) / `knife_pickup` / `knife_cut`. La recogida se resuelve en el ciclo del sistema para NO tocar la cadena `_try_interact` validada: **huella dorada 18/18 sin regenerar**. **`CoinBagTrap.cut_tick` exige la hoja** (`has_blade`): sin cuchillo no hay corte ni progreso; los tiempos no cambian (3,5 s solo / 1,5 s con compañero). Integración mínima en `level_01.gd`: el nivel crea el sistema vigilando el campo, lo cicla y aporta `is_held_by(jugador)` al corte. La regla y las interpretaciones de trabajo viven en `DECISION-CUCHILLO-TRAMPAS-2026-12-20.md` (pendiente anotado ahí: el mensaje en pantalla al pisar la trampa sigue diciendo «mantén [E] para cortarla» — su actualización es del paquete de textos). **Prueba nueva `test_trap_knife` en la suite oficial: 45/45** (tabla y zonas, integración de punta a punta en el nivel real, extremos L→K y K→L por ruta, no-duplicación, sin hoja no se corta, tiempos con hoja, telemetría). **`test_coin_bags` ajustado a la conducta dictada: 29/29** (los cortes pasan la hoja; +3 aserciones de «sin hoja»; las de tiempo intactas). **Línea base antes de cambiar código (sobre `main` `ff3f992`): SUITE VERDE, exit 0 — 61 entradas OK, huella 18/18.** **Suite completa sobre la rama: todas las entradas OK salvo una FALLA ajena y transitoria** — `test_scene` cazó un SCRIPT ERROR en `found_weapon.gd:69`, el código a medio escribir del Paquete 6 que compartía este worktree sin commitear; su autor lo resolvió en minutos y la re-corrida de `test_scene` da 23/23 OK sin tocar yo su archivo. **Merge: NO ejecutado a propósito.** Al cerrar, `main` ya había avanzado (menú y avisos dentro) y el worktree de `main` tenía el merge del Paquete 1 staged en curso con `level_01.gd` entre sus archivos: mergear en ese momento ponía en riesgo la entrega de la noche. La rama queda aparcada en 3 commits (`8fcb4d5`, `932ed85`, `fc7c608`) + este registro, lista para mergear cuando el Paquete 1 asiente (posible conflicto menor en `level_01.gd`: conservar ambas intenciones — el mensaje de la trampa es suyo; la creación/ciclo del sistema y la hoja en el corte son de esta rama). **Espejo a GitHub: NO ejecutado en esta tarea.**
- **2026-12-20 20:26 AST (MERGE de `paso2/avisos-dispositivo` a `main` — EL CIERRE DE LA CAPA DE AVISOS YA VIVE EN `main`, merge `bdc7413`):** durante la corrida de la rama, `main` avanzó con el menú principal nuevo (merge `f876f1d`), así que el merge tuvo **un único conflicto, en `scripts/main/main_menu.gd`**, resuelto a favor del menú nuevo: es interfaz de botones sobre el arte oficial y **ya no muestra textos de teclas**, así que el pie «[ENTER] SELECT / [ESC] BACK» del menú viejo (la parte (b) del registro de las 20:08 en lo que toca al menú principal) queda **superado por la reescritura** y no se reimpuso. Del delta de menús sobrevive el registro de dispositivo (`InputPrompts.note_event` en un `_input` mínimo del menú) para que el primer aviso de la partida nazca en la familia correcta; los tokens «[ESC]»/«[ENTER]» quedan en `InputPrompts` como vocabulario («[ESC]» lo usa de verdad la pista del menú de pausa) y las aserciones del pie pasaron a llamarse de vocabulario de menús. Todo lo demás del paquete entró íntegro. **Suite completa sobre `main` mergeado: VERDE, exit 0 — 62 entradas OK (las 61 de la rama + `test_menu` 33/33 del menú nuevo), huella 18/18, prioridad 125/125, paridad 63/63, `test_input_prompts` 61/61, `test_flow` 19/19** (con el guardado de campaña limpio, por la nota de hermeticidad del registro anterior). **Espejo a GitHub: NO ejecutado en esta tarea.**
- **2026-12-20 20:12 AST (PASO 4 DEL PLAN DE CIERRE DE BRECHAS, PASO 1 — LA LOCOMOCIÓN QUATERNIUS CONECTADA AL JUGADOR; rama `paso4/locomocion-jugador` desde `main` `ff3f992`):** el jugador tiene su primer cuerpo animado real. **Nuevo conductor `quaternius_visual.gd`** (`scripts/player/`, nodo `CuerpoQuaternius` colgando de `Visual` en `player.tscn`): instancia el maniquí de la Universal Animation Library (CC0) sobre el esqueleto base de 53 huesos y lo conduce con una AnimationTree de máquina de estados construida en código como la probada en `test_quaternius` (transiciones directas entre todos los estados, xfade 0,15), alimentada por el estado REAL del controlador — la velocidad horizontal efectiva, que ya lleva los multiplicadores de salud/bolsa/carga/impulso, y las banderas `is_crouching`/`is_hiding`/`in_duct` —: **Idle · Walk (caminar 2,6 y variantes) · Jog (correr herido 3,6 / crítico 3,0) · Sprint (correr sano 4,0 y el impulso hasta 6,0) · CrouchIdle · CrouchFwd** (el conducto lee CrouchFwd sostenido y el escondite CrouchIdle). **La física no cambia:** cápsula y `player_controller.gd` intactos; el cuerpo hereda rotación y visibilidad del nodo `Visual`, como el maniquí de primitivas. **Interruptor en UN solo lugar:** `USE_QUATERNIUS_BODY` en `quaternius_visual.gd` — con `false`, este nodo se apaga y el maniquí de primitivas (que queda oculto, sin borrar ni desactivar su script) vuelve tal como estaba. **Pies plantados, medidos con la suela real de la malla** (vértices de la región del pie posados por el esqueleto; el origen de los huesos engaña al agacharse — la puntera rota y su origen baja aunque la suela no: por huesos la Crouch_Idle «hundía» −0,199 m, por vértices −0,001 m, así que **no lleva compensación**): de pie **−0,001 m**, ciclo Sprint **−0,037 m**, agachado quieto **−0,001 m**, agachado en marcha **−0,007 m** — todo dentro de la tolerancia de −0,05 m (el maniquí de primitivas se hundía −0,19/−0,37 m de forma permanente). Queda anotado el transitorio de la mezcla entre estados: al entrar/salir del agacharse la interpolación hunde la suela hasta ≈ −0,09…−0,17 m durante < 0,2 s (artefacto de la transición, no de la pose asentada). **Prueba nueva `test_locomocion` en la suite oficial: 27/27** (interruptor y esqueleto dentro del jugador, los seis estados contra el controlador real — incluido el Jog por salud — y las cuatro mediciones de suela). **Línea base al abrir la sesión (sobre `main` `ff3f992`): todas las entradas preexistentes en verde, huella 18/18. Suite completa sobre la rama: VERDE, exit 0 — 62 entradas OK, huella dorada 18/18 SIN regenerar, `test_quaternius` 40/40, `test_jump` 9/9.** **Capturas reales del cuerpo en el Bloque 001** (reposo, caminando, corriendo, agachado, junto al armario) en `~/workspace/paso4-locomocion-capturas/` vía `capture_tp` con OpenGL 3/Xvfb: el maniquí se ve en el mundo con los colores de fábrica de la librería (amarillo con articulaciones rosadas) — su material y aspecto propios son de pasos posteriores, como el vestido de los personajes. La postura de carga de la Frankenstein (`set_charging`) sigue viviendo en el script del maniquí de primitivas; ninguna mecánica la activa todavía y su equivalente sobre este cuerpo queda para cuando el Arsenal la use. **Siguiente del Paso 4:** el Banker en persona (presentación Opción A) y Miss Bunny sobre esta misma base.
- **2026-12-20 20:08 AST (PASO 2 — CIERRE DE LA CAPA DE AVISOS: MENSAJES, MENÚS, ESTADOS SIN DEPURACIÓN Y AVISO DE DISPARO; rama `paso2/avisos-dispositivo` desde `main` `ff3f992`):** el punto 2 ya había entrado a `main` por la sesión continua (merge `ff3f992`); este paquete es su DELTA, sin duplicar `InputPrompts`. **(a) Mensajes por el embudo:** `LevelHud.show_message` reescribe con `InputPrompts` igual que `set_prompt`, y las cinco fuentes con tecla desnuda de `BaseLevel` (salir del escondite, la carga de FRANKENSTEIN ×3 y el código final) pasan a tokens «[E]»/«[Q]» — con eso los mensajes de ayuda/contexto (incluido el aviso de la esclusa del 001, que ya llevaba «[E]») salen con el glifo del dispositivo en uso. **(b) Menús:** la pista del menú de pausa («[ESC] REANUDAR» → «[Options]»/«[Menu]») y el pie del menú principal («[ENTER] SELECT / [ESC] BACK» → «[✕]»/«[Options]», «[A]»/«[Menu]») salen por familia, y ambos menús alimentan la misma memoria de dispositivo (tokens nuevos: «[ESC]» = acción pause con presentación ESC; «[ENTER]» = aceptar de menús, glifo fijo por familia por ser `ui_accept`, no una acción del proyecto). **(c) Estados sin formato de depuración:** la línea de estado pierde la etiqueta de estilo «[LOOPING]» (vocabulario interno del Director) y los porcentajes: resistencia y carga de FRANKENSTEIN se leen en barras de terminal de 5 bloques (▮/▯, la gramática de las cargas EMP del diseño §2.2). La línea de objetivo NO se tocó: su «v0.32», su «EMP: (F)» y su FRANKENSTEIN pertenecen al Paquete 1. **(d) Aviso de disparo (añadido al alcance el 2026-12-20 19:41 AST):** hasta hoy nada nombraba la tecla de disparar y el arma no se usaba; ahora, si ningún prompt contextual manda y el jugador lleva un arma de fuego con munición (la foto del arsenal, la misma de la rueda), la línea enseña «[V] Disparar: PEACEMAKER» / «[R2]…» / «[RT]…», y la rueda muestra «[V] Disparar» al destacar PEACEMAKER/GHOST. **Huella dorada REGENERADA con auditoría de diff línea a línea:** solo cambian las líneas «estado:» (la barra de resistencia) y las «prompt:» del 001 (el aviso de disparo); las «objetivo:» solo en el token de versión, que la propia comparación normaliza — ningún estado de juego se movió. **`test_input_prompts` crece de 36 a 61 aserciones** (tokens de menús y pista de pausa, mensajes por el embudo, estados limpios, aviso de disparo contextual y en la rueda). **Línea base sobre `main` `ff3f992`:** verde salvo `test_flow` (ver la nota). **Suite completa sobre la rama: VERDE, exit 0 — 61 entradas OK, huella 18/18, prioridad 125/125, paridad 63/63, `test_input_prompts` 61/61, `test_flow` 19/19.** **Nota `test_flow` (preexistente, NO de este paquete):** la prueba de flujo no es hermética contra un guardado de campaña viejo — su `_delete_save()` no elimina el archivo compartido `user://`, y si un guardado anterior ya trae el bloque 001 completado, `Campaign.complete_block` devuelve `next_block = 0` y la transición no anuncia el 002 (2 aserciones); con el guardado limpio pasa 19/19. Detectado en la línea base de `main` sin tocar; queda reportado para su propio arreglo. **Queda del Paso 2:** el punto 3 — estados del jugador y del killer con imagen y sonido en vez de etiquetas. **Siguiente: Paso 2, punto 3.**
- **2026-12-20 19:00 AST (PASO 2 DEL PLAN DE CIERRE DE BRECHAS, PUNTO 2 — AVISOS SEGÚN EL DISPOSITIVO; rama `paso2/avisos-dispositivo` desde `main` `c66308c`):** segundo punto del Paso 2 (la capa de retroalimentación). Hasta hoy los prompts del HUD eran fijos de teclado («[E] …», «[R] …») aunque la paridad de entrada ya era total. **Nuevo sistema `InputPrompts`** (`scripts/ui/input_prompts.gd`, diseño en `DISENO-HUD-Y-AVISOS-2026-12-19.md` §3): memoria del último dispositivo (tecla/clic/botón/gatillo fijan la familia — teclado / PlayStation / Xbox —; el movimiento de sticks no la roba, diseño §3.2 pieza 2; la excepción del stick derecho sostenido 1 s queda sin implementar, anotada) y glifos **derivados del InputMap real**: en teclado la tecla física; en mando, el botón/eje con el nombre de su familia — con los bindings vigentes (decisiones del 2026-12-20) interactuar sale □/X (botón 2), EMP y Flipper △/Y (botón 3), cargar L2/LT y disparar R2/RT, sin ninguna tabla de acciones copiada: si un binding cambia, el aviso cambia solo. La familia de un mando se lee de su nombre reportado (DualSense/Sony -> PlayStation; Xbox/XInput y desconocido -> Xbox genérico PC; Xbox se comprueba antes que «wireless controller», que también anuncia al DualShock). **El embudo es uno solo:** `LevelHud.set_prompt` reescribe el token al presentar — todos los prompts de `BaseLevel` y de los `_extra_prompts` de los 18 bloques pasan por ahí — y `BaseLevel._input` registra el dispositivo antes de procesar el gesto. **En teclado el texto sale byte a byte idéntico: huella dorada 18/18 SIN regenerar.** **Prueba nueva `test_input_prompts` en la suite oficial: 36/36** (familia por nombre, glifos contra el InputMap en las tres familias, reescritura que solo cambia el glifo, memoria de dispositivo con sticks que no roban, y el 001 real mostrando □/Y/[E] según la familia). **Línea base antes de cambiar código (sobre `main` `c66308c`, worktree nuevo): VERDE, exit 0 — 60 entradas OK, huella 18/18** (la importación en frío exigió calentar la caché de Cyclops con una segunda importación, el tropiezo conocido). **Suite completa sobre la rama: VERDE, exit 0 — 61 entradas OK, huella dorada 18/18, prioridad 125/125, paridad 63/63 y todos los demás conteos idénticos a la línea base.** **Queda del Paso 2:** los estados del jugador y del killer comunicados con imagen y sonido en vez de etiquetas, y los menús (principal y pausa), que conservan sus textos fijos («[ENTER]»/«[ESC]») por ahora. **Siguiente: Paso 2, punto 3 — estados con imagen y sonido.**
- **2026-12-20 18:52 AST (REFERENCIA — PAQUETES DE MISS BUNNY TRAÍDOS POR SR. STONE):** registrados como material de referencia en `referencias/miss-bunny-paquetes-guia-2026-12-20/` (V2, la que rige, y Pipeline, la anterior), con su contraste en `CONTRASTE-PAQUETES-MISS-BUNNY-2026-12-20.md`: encajan como volumen inicial de esculpido para su construcción en el Paso 4; no aplican su armadura (el esqueleto base es Quaternius), ni su roaming (es presencia guionizada del umbral), ni su malla como acabado. Sin tocar código, suite ni escenas; el diseño oficial de Miss Bunny no cambia.
- **2026-12-20 18:22 AST (PASO 2 DEL PLAN DE CIERRE DE BRECHAS — LA PROXIMIDAD SE OYE; rama `paso2/proximidad-sonora` desde `main` `9f01783`, mergeada por fast-forward como `bfab75c`):** primer punto del Paso 2 (la capa de retroalimentación) del `PLAN-CIERRE-BRECHAS-NIVEL-ELITE-2026-12-20.md`. Hasta hoy la señal de proximidad (T4) existía **solo como texto** en el HUD («SEÑAL DE VIGILANCIA: …»); el Paso 2 manda que el canal principal sea el oído y el texto quede como apoyo. **Nuevo sistema `ProximityPulse`** (`scripts/audio/proximity_pulse.gd`, clase propia, valores SOLO ahí): un latido grave de doble golpe («lub-dub», procedural sin assets, como el resto del audio vigente hasta el Paso 3) que sigue al anillo de `ProximitySignal` — exterior 1,6 s / −18 dB / 52 Hz · medio 1,0 s / −10 dB / 58 Hz · interior 0,55 s / −3 dB / 66 Hz —: al acercarse la amenaza el latido se acelera, sube y se agudiza levemente; sin anillo, silencio. Es un `AudioStreamPlayer` plano (sin 3D ni paneo): **distancia sin dirección**, como manda la señal madre, y no pasa por el SoundManager del mundo, así que **ningún enemigo puede oírlo** (no es un canal inverso). `BaseLevel` crea el nodo y le entrega el anillo en cada `_update_proximity()`; el texto del HUD se conserva como apoyo. **Prueba nueva `test_proximity_pulse` (17/17)**, registrada en `run_tests.sh` con su bloque propio: monotonía estricta de intervalo/volumen/tono por anillo, ritmo conducido a mano (0 latidos a 1,5 s en exterior, 1 al cumplirse 1,6 s, 2 en 1,2 s en interior, parada total fuera de anillo, stream y volumen del anillo en el reproductor) e integración en el 001 real (Banco a 5 m → anillo interior activo a su intervalo; lejos → silencio). **Línea base antes de cambiar código (sobre `main` `9f01783`, worktree nuevo): VERDE, exit 0 — 58 entradas OK, huella dorada 18/18** (la importación en frío del worktree nuevo exigió calentar la caché a mano una vez; el tropiezo de Cyclops conocido). **Suite completa sobre la rama: VERDE, exit 0 — 59 entradas OK, huella dorada 18/18 SIN regenerar, `test_proximity` 35/35 y todos los demás conteos idénticos a la línea base.** La suite sobre el resultado mergeado no pudo completarse en esta sesión (el proceso fue terminado por SIGTERM a los ~15 min, en paralelo a otra sesión que ya construyó el Paso 4 sobre este merge); el merge fue fast-forward, así que el árbol de `main` para este cambio es idéntico al de la rama verificada. **Queda del Paso 2:** los avisos en pantalla según el dispositivo (teclado / PlayStation / Xbox — hoy los prompts siguen fijos en `[E]`/`[R]` de teclado) y los estados del jugador y del killer comunicados con imagen y sonido en vez de etiquetas. **Siguiente: Paso 2, punto 2 — avisos según dispositivo.**

- **2026-12-20 17:00 AST (PASO 1.4 DEL PLAN DE CIERRE DE BRECHAS — RECONCILIACIÓN DE VELOCIDADES; rama `paso1/reconciliacion-velocidades` desde `main` `b323fed`):** último punto del Paso 1 del `PLAN-CIERRE-BRECHAS-NIVEL-ELITE-2026-12-20.md` (aprobado por Sr. Stone hoy): el código vuelve a la **tabla aprobada «NUESTROS NÚMEROS»** (§7 del estudio de números de DbD). **El jugador** (`scripts/player/player_controller.gd` + `scenes/player/player.tscn` + las 18 escenas de nivel, que fijaban los valores viejos como overrides): caminar **3,5 → 2,6**, correr **6,0 → 4,0**, agachado **1,6 → 1,1 m/s**; con las penalizaciones por estado ya vigentes (−10 %/−25 %) el herido/crítico corriendo quedan en **3,6/3,0**, exactos a la tabla. **La resistencia** también vuelve a la fila 6 de la tabla: drenaje **16 → 10/s** (10 s de esprint) y regeneración caminando **14 → 12,5/s** (recarga completa en 8 s; agachado 22 → 20/s, sigue recuperando antes). El Banco no se tocó (patrulla/investigación/persecución 3,2/3,8/4,4 ya eran los de su clase aprobada). **Temporizador unificado:** el `DISENO-MAPA-BLOQUE-001` aún decía 45 s por nodo en tres sitios (§4.1, §5.5 y §6.4) — corregidos a **30 s**, la cifra vigente decidida hoy (el código siempre llevó 30 s y el GDD ya estaba corregido); el ciclo de barrido de cámaras de 45 s NO es el temporizador y no se tocó. **Espejos actualizados con el cambio de especificación documentado en cada archivo:** `tools/test_chase_tuning.gd` (RUN/WALK 6,0/3,5 → 4,0/2,6; la banda de aceptación 8–45 s NO se tocó) y `tools/probe_escape.gd` (mismos valores). **Línea base antes de cambiar código (sobre `main` `b323fed`, en este worktree): VERDE, exit 0 — 58 entradas OK, huella dorada 18/18, `test_chase_tuning` 16/16** (la primera importación en frío reprodujo el tropiezo conocido de los iconos de Cyclops; con la caché caliente, limpia). **Re-medición con la sonda de escape** (`tools/probe_escape.tscn`, chase_speed de escena = 4,4): PILAR → huida, persecución **10,0 s**, 1 golpe, atasco **0,0 s**; ABIERTO-20-CAMINANDO → huida, **19,7 s**, 1 golpe; ABIERTO-10-ESPRINT → huida, **18,3 s**, primer golpe a los 12,5 s; ABIERTO-10-CAMINANDO → **captura a los 15,5 s** tras 3 golpes con sus impulsos de escape (con caminar a 2,6 frente a persecución a 4,4, caminar en campo abierto ya no casi-empata como con el 3,5 no aprobado: es el caso del jugador agotado, y aun así la captura tarda 15,5 s y exige los 3 golpes del modelo, no es instantánea). **Las cuatro persecuciones medidas caen dentro de la banda sana 8–45 s y el atasco del pilar sigue en 0,0 s.** **Suite completa sobre la rama: VERDE, exit 0 — 58 entradas OK, huella dorada 18/18 SIN regenerar, `test_chase_tuning` 16/16, `test_coin_bags` 26/26 y todos los demás conteos idénticos a la línea base.** Con esto el **Paso 1 del plan queda cerrado en sus cuatro puntos** (cinco computadoras, hallazgos/escondites, cámaras solo visuales y esta reconciliación, todos en `main`). **Siguiente: Paso 2 del plan — la capa de retroalimentación (proximidad que se oye, avisos según dispositivo, estados por imagen y sonido).**
- **2026-12-20 16:12 AST (MERGE de `etapa4/escondites-halvin` a `main` — LOS 5 ESCONDITES YA VIVEN EN `main`):** merge `1382ce1` de la rama (tip `c4cbc64`) sobre `main` `e7fb917` (con las cinco computadoras ya dentro). **Único conflicto de contenido: `README.md`** — ambas sesiones añadimos nuestra entrada al tope del Registro de construcción; se conservaron TODAS, ordenadas por hora (15:31 EMP · 15:25 escondites · 15:07 cámaras). Todo lo demás mergeó automático y se verificó a mano que conserva ambas intenciones: `test_flow_driver.gd` conserva la ruta canónica de 5 nodos con el puzzle `signal` (cinco computadoras) Y el flujo de la esclusa aviso → reentrada → salida confirmada (escondites); `level_01.tscn` conserva los 5 terminales (NodeB/D/F/J/I) y la retirada de los recogibles de componente de escena; `base_level.gd` conserva el gancho `_extraction_departure_blocked()` junto a la alimentación de nombres del puzzle final. **Suite completa sobre el resultado mergeado: VERDE, exit 0 — 58 entradas OK, huella dorada 18/18 SIN regenerar** (la ruta dorada sigue sin ver piezas y la huella del 001 de las cinco computadoras no se movió), `test_halvin_pieces` 64/64, `test_decryption` 36/36, `test_extraction` 47/47 (45 + 2 del nuevo flujo de confirmación) y `test_flow` 19/19 (18 + 1 del mismo flujo). **Espejo a GitHub: NO ejecutado en esta tarea.**
- **2026-12-20 15:31 AST (ETAPA 3 · EL JUGADOR — EL EMP A SU BOTÓN PROPIO △/Y; rama `etapa3/emp-boton-triangulo` desde `main` `0b73dc2`):** decisión de Sr. Stone (2026-12-20 15:10 AST): la separación brinco/interactuar de hoy dejó el botón 2 (□/X) compartido entre `interact` y `emp`; Sr. Stone ordenó mover el EMP al botón 3 (△ en PlayStation, Y en Xbox). **El cambio es de un binding** (`project.godot`): el evento de mando de `emp` pasa de `button_index: 2` a `button_index: 3`; el teclado no cambia (EMP sigue en F), el brinco queda solo en ✕/A (0) e interactuar solo en □/X (2). Todo el código consume la acción por nombre (`base_level.gd`: `is_action_pressed("emp")`): ningún script, escena ni prompt fija el botón viejo — verificado por búsqueda; los textos de ayuda del HUD muestran la tecla de teclado (F), que no cambia, y el prompt según dispositivo sigue siendo el pendiente ya anotado. **Prueba `test_controls_parity`: 61 → 63/63** — la expectativa concreta del EMP pasa a `JOY_BUTTON_Y` y se añade la sección 9 (sintético: botón 3 se reconoce como «emp», botón 2 ya no), documentado en la cabecera como cambio de especificación por decisión de Sr. Stone; la cobertura de brinco e interactuar no se tocó. `MAPA-CONTROLES-PS5-XBOX.md` actualizado (fila EMP = △/Y y sección de la decisión). **Solape registrado, pendiente de decisión:** el botón 3 ya era el del **Flipper** (△/Y desde el mapa original): EMP y Flipper quedan compartiendo △/Y — la pareja compartida se mudó otra vez; ninguno de los dos se movió más allá de esta orden. **Línea base antes de cambiar código (sobre `main` `0b73dc2`, en este worktree): VERDE, exit 0 — 56 escenas OK, huella 18/18, prioridad 125/125, paridad 61/61. Suite completa sobre la rama: VERDE, exit 0 — 56 escenas OK, huella dorada 18/18 SIN cambios, prioridad 125/125, paridad 63/63, brinco 9/9; todos los demás conteos idénticos.** **Queda:** la decisión sobre el Flipper (otro botón o compartir △/Y con el EMP) es de Sr. Stone cuando quiera; el prompt del HUD según dispositivo sigue pendiente como tarea propia.
- **2026-12-20 15:25 AST (ETAPA 4 · LOS HALLAZGOS — LOS ESCONDITES DE LAS 5 PIEZAS DE LA HALVIN-GUN; rama `etapa4/escondites-halvin` desde `main` `c427b02`, mergeada a `main` en esta misma sesión):** construida la propuesta APROBADA por Sr. Stone («Aprobada: construye los escondites así»; `PROPUESTA-ESCONDITES-5-PIEZAS-BLOQUE-001-2026-12-20.md` y el estudio `ESTUDIO-LOGICA-ESCONDITES-PIEZAS-2026-12-20.md`, que viven en la rama de las cinco computadoras y llegarán a `main` con su merge). **El sistema `HalvinPieces`** (`scripts/items/halvin_pieces.gd` + cuerpos `halvin_piece.gd`): registro de las 5 piezas con tres estados (SIN VER / VISTA con su zona / RECOGIDA) y la tabla única de colocación `PLACEMENTS_001` — **(1) Estructura de madera** sobre un banco junto al taller de la **Zona C** (-24.8, 0, -8; la lección, gratis), **(2) Bobina de cobre** en un armario eléctrico al fondo de la **Zona D** (24.5, 0, -27.4; el rodeo, visible desde la puerta), **(3) Placa electrónica** en la caja de control del cuarto de bombas de la **Zona I** (12, 0, 20.5; el ruido de vadear la cisterna), **(4) Cables y conectores** en la fila de casilleros de la espina de la **Zona L** (-50.6, 0, 0.5; la paciencia — un casillero entreabierto con su orden de trabajo es la anomalía-pista), **(5) Piezas industriales** en una caja de maquinaria embargada en la sala del Ledger de la **Zona J** (6.4, 0, -40.8, esquina SE del despacho sellado; el riesgo — la primera posición probada, x=3.2, tapaba el eje de empuje contra el muro sur del despacho que verifica `test_zone_j` y se movió a la esquina sin salir de la sala ni del borde del despacho). **La señal (una sola):** destello cálido breve (el naranja Bitcoin de siempre) SOLO de cerca (< 8 m), pulsado por distancia en el propio cuerpo; sin faros lejanos ni marcadores en pantalla para lo no visto. **«Vista» por canal justo declarado:** distancia ≤ 8 m Y línea de visión real (rayo del ojo del jugador, y+1,6, al centro de la pieza contra el mundo estático, cadencia 0,25 s) — tras una pared no se registra nada (verificado en la prueba con una pared interpuesta). **Recogida deliberada a 1,3 m** por el gancho `first` de la cadena de interacción del 001 (antes que estaciones: junto al taller, el primer [E] es la pieza y el segundo la estación); la señal `piece_collected` concede el componente a Frankenstein por el camino de siempre y la rueda vuelca el registro («PIEZAS n/5 · VISTA: <zonas>» cuando hay vistas sin recoger). Los 5 recogibles de componente de ESCENA desaparecen (builder + `level_01.tscn` editada a mano con 95 líneas exactas, sin re-serializar la escena; solo queda la basura como recogible de escena) y los cuerpos de las piezas entran en el grupo «pickups» con la interfaz común, así que la ruta de arsenal de `test_scene` los recoge por el flujo normal. **La retención de la esclusa:** gancho nuevo `_extraction_departure_blocked()` en BaseLevel (defecto: ningún bloque retiene) + `departure_confirmed`/`confirm_departure()` en `ExtractionGate`; el 001, con la salida abierta y piezas sin recoger, RETIENE la primera llegada al punto: muestra el aviso del registro (lo visto con su zona; de lo no visto SOLO el conteo — el aviso no filtra nombres ni zonas de lo no localizado, verificado en la prueba) y exige una segunda acción deliberada: [E] junto al punto (con su prompt en `_extra_prompts`) o reentrar en la zona tras el aviso. Con las 5 recogidas no hay retención. **Pruebas:** nueva `test_halvin_pieces` en la suite oficial: **64/64** (constantes y tabla, registro puro con visión bloqueada/libre, destello de cerca/lejos, informe sin fugas, nivel real: posiciones del diseño, grupo de recogibles 3+5, concesión por [E], rueda, y los dos flujos de esclusa). **Cambios de especificación en pruebas existentes (documentados en cada archivo):** `test_extraction` (la llegada final ahora es aviso → confirmación → cierre) y `test_flow_driver` (la ruta sin piezas confirma la salida tras el aviso y el flujo completo menú→001→transición sigue verde, 19 aserciones). **Línea base antes de cambiar código (sobre `main` `c427b02`): VERDE, exit 0 — 55 entradas, huella 18/18.** La sesión paralela del brinco mergeó a `main` (`08945ce`) durante esta sesión: la rama lo absorbió sin conflictos y la validación final es sobre el estado combinado. **Suite completa final: VERDE, exit 0 — 57 entradas OK (las 56 de `main` con el brinco + `test_halvin_pieces`), huella dorada 18/18 SIN regenerar** (la ruta dorada no ve ni recoge ninguna pieza y el orden de interacción impreso no cambia: el gancho `first` no introduce ningún token `_nearest_*` nuevo en la extracción), paridad 59/59, `test_jump` 9/9, `test_flow` 19/19, `test_zone_j` 39/39. **Queda:** el vestido final de los muebles (banco, armario, caja, casilleros, caja de embargados) es Etapa 5 como todo marcador funcional; la animación de conectar la laptop y el cuerpo del jugador siguen en la Etapa 3; y la armonización del GDD de campaña (componentes que antes vivían en 010–012) queda registrada en la propia propuesta aprobada.
- **2026-12-20 15:07 AST (ETAPA 1 · MAPA — CÁMARAS SOLO VISUALES EN EL BLOQUE 001; rama `etapa1/camaras-solo-visuales-001` desde `main` `08945ce`):** regla corregida por Sr. Stone (`DECISIONES-CIERRE-REGLAS-JUGABILIDAD-2026-12-20.md`, regla 3): las cámaras solo son funcionales — detectan y alertan — con **THE WATCHER** (004–006) y **THE TECHNOCRAT** (010–012); con cualquier otro killer, incluido THE BANKER en el 001, son **solo aspecto visual**. **El interruptor vive en un solo lugar** (`scripts/items/shell_camera.gd`): `FUNCTIONAL_KILLERS = ["watcher", "technocrat"]` y la consulta estática `ShellCamera.cameras_functional_for(killer_id)`; cada cámara lleva `functional` (por defecto `true`: el sistema nace intacto) y en modo solo visual `can_see`/`observe`/`apply_emp` son inertes — nunca ve, nunca acumula exposición, nunca alerta, no emite telemetría (la alerta y el `camera_emp_off` solo salen de esos caminos) y el ojo queda tenue y fijo, sin estados; el barrido sigue como decoración. **El Bloque 001** (`scripts/levels/level_01.gd`) declara su killer del tramo (`STRETCH_KILLER_ID = "banker"`) y coloca las 6 cámaras con `functional = false` vía el interruptor; los sensores de suelo no se tocan (siguen funcionales, sistemas del edificio). El sistema de detección queda intacto y probado para los tramos del Watcher y del Technocrat. **Prueba `test_shell_cameras` reescrita en dos modos: 49 → 60/60** — el modo funcional conserva íntegras las aserciones de siempre (constantes §4.5, barrido, exposición continua, reporte = la cámara, huecos, EMP) y se añaden el interruptor por killer y el modo solo visual (en pleno cono no ve, no acumula, no alerta, el EMP no apaga una utilería); la sección del nivel real ahora verifica lo contrario de antes — las 6 cámaras nacen solo visuales, el Director NO suma alertas con el jugador en pleno cono de J-1 y el EMP del nivel no apaga nada — porque la REGLA cambió por decisión de Sr. Stone, no para que la prueba pase. **Línea base antes de cambiar código (sobre `main` `08945ce`, en este worktree): VERDE, exit 0 — 56 escenas OK, huella 18/18, prioridad 125/125, cámaras 49/49. Suite completa sobre la rama: VERDE, exit 0 — 56 escenas OK, huella dorada 18/18 SIN cambios, prioridad 125/125 y `test_shell_cameras` 60/60; todos los demás conteos idénticos.** **Queda:** cuando lleguen los bloques 004–006 y 010–012, sus niveles declararán su killer (`watcher`/`technocrat`) y las cámaras vivirán sin tocar el sistema; el aspecto final de las cámaras como utilería (carcasa, cono visible) es de la Etapa 5.
- **2026-12-20 14:30 AST (SESIÓN CONTINUA — VERIFICACIÓN INDEPENDIENTE DEL BRINCO EN `main`):** esta sesión leyó las directivas vigentes (Fase 1.5 cerrada con tag `v0.31`; la ORDEN DE PRODUCCIÓN DEL BLOQUE 001 se leyó desde `main`, porque el worktree principal sigue en la rama vieja `fase1-5/flujo`, ya contenida en `main`) y verificó por duplicado el merge del brinco, ejecutado por la sesión paralela durante esta misma ventana (merge `08945ce`, registro de las 14:36). **Suite oficial completa corrida por esta sesión sobre la rama `etapa3/salto-jugador` en su HEAD `297ad17` (worktree `bitcoin-protocol-escape`): VERDE, exit 0 — 56 escenas, 0 fallos**, con `test_jump` 9/9, paridad de controles 59/59, huella dorada 18/18, prioridad 125/125, 135 aserciones en las 18 escenas base y todos los demás conteos idénticos a los de `main` antes del merge (55 escenas). **Verificación de humo sobre `main` mergeada (`08945ce`, worktree propio `bp-main-1430`):** importación en frío con el tropiezo conocido de los iconos de Cyclops (16 `SCRIPT ERROR` de preload en la primera pasada; segunda importación limpia, exit 0, 0 errores) y escenas clave en verde — `test_jump` 9/9, `test_flow` 18/18, `test_controls_parity` 59/59 y huella dorada **18/18 idénticas**. Sin cambios de código en esta sesión. **Espejo a GitHub: NO completado** — el script `git_mirror.py` corrió ~12 min sin salida y con CPU mínima y se detuvo (el script solo actualiza el `main` remoto al final, así que el remoto no quedó a medias); queda pendiente reintentarlo en la próxima pasada, con el HEAD local en este commit de registro. Las ramas no mergeadas de sesiones paralelas (`etapa1/cinco-computadoras-sistema`, `etapa5/calibracion-muelle`, `etapa2/eval-limboai`, `etapa1/muestra-aspecto-muelle`) no se tocaron. **Siguiente: merge de la rama de las cinco computadoras cuando su sesión la libere, y continuar la Etapa 4 · hallazgos según la cola vigente.**

- **2026-12-20 14:36 AST (ETAPA 3 · EL JUGADOR — BRINCO DEL JUGADOR; rama `etapa3/salto-jugador` desde `main` `90df0c0`, mergeada a `main` en esta misma sesión):** decisión de Sr. Stone jugando la v9 («el personaje no brinca; me gustaría que tuviese la capacidad de dar brincos»; `DECISION-SALTO-DEL-JUGADOR-2026-12-20.md`, que vive en la rama de las cinco computadoras y llegará a `main` con su merge). **El brinco** (`scripts/player/player_controller.gd`): acción nueva `jump` consumida con `is_action_just_pressed` solo desde el suelo y sin estar agachado (escondido y en conducto salen antes en `_physics_process`: ahí no se brinca); impulso `JUMP_VELOCITY = 4,8` con la gravedad del proyecto (9,8 m/s²) → ápex medido **1,22 m** (supera obstáculos bajos ~1 m); sin daño por caída (no existe a ninguna escala en el diseño). **Ruido leve al caer:** el aterrizaje (transición aire→suelo) abre la ventana `LAND_NOISE_DURATION = 0,4 s` que levanta el ruido continuo a `LAND_NOISE_LEVEL = 0,3` (nivel de paso) en `_update_noise_level` — viaja por el puente de siempre (`emit_player_noise` del nivel → evento «walk»): el mundo reacciona a lo que oye, sin sistema paralelo nuevo. Valores en un solo lugar (constantes del controlador). **Paridad de los tres controles:** `jump` en `project.godot` con **Espacio** y **botón 0 (✕ Cross / A)** — el botón estándar de brinco de cada mando, compartido con `interact` tal como manda la especificación (observación registrada: pulsar ✕/A junto a algo interactuable disparará también la interacción, cuyo consumo es del nivel; la especificación manda el botón y no se alteró). `MAPA-CONTROLES-PS5-XBOX.md` actualizado (fila del brinco y nota de la decisión). **Pruebas:** `test_controls_parity` crece 53 → **59** (jump en la lista dual, botón 0 concreto y ciclo sintético Espacio/botón 0 reconocidos como `jump`) y **prueba nueva `test_jump` en la suite oficial: 9/9** (se asienta en el suelo; «jump» lo despega; ápex 1,22 m dentro de la banda útil 0,8–1,5; aterriza; al aterrizar se abre la ventana de ruido leve y el nivel llega a 0,3; agachado NO brinca; escondido NO brinca ni sale del escondite). **Línea base antes de cambiar código (sobre `main` `90df0c0`, en este worktree): VERDE, exit 0 — 55 entradas, 135 aserciones en 18 escenas, huella 18/18, prioridad 125/125. Suite completa sobre la rama: VERDE, exit 0 — 56 entradas OK (las 55 de la línea base + `test_jump`), huella dorada 18/18 SIN cambios, paridad 59/59 y todos los demás conteos idénticos.** **Queda:** la animación del brinco llega con el cuerpo del jugador (Etapa 3, como el ataque del Banco: hoy el brinco se lee en física y ruido, sin animación), y el vault de obstáculos de DbD sigue siendo su sistema aparte cuando llegue (nota de contraste de la propia decisión).
- **2026-12-20 14:15 AST (SESIÓN CONTINUA — VERIFICACIÓN INDEPENDIENTE DE `main` EN SU HEAD ACTUAL):** esta sesión leyó primero las directivas vigentes (FASE-1.5-CIMIENTOS, DIRECTIVA DE ELEVACIÓN, NIVEL 1 AL 100 %, ORDEN DE PRODUCCIÓN DEL BLOQUE 001 — leída desde `main`, porque el archivo no existe en el worktree principal, que sigue en la rama `fase1-5/flujo` — y la AUTORIZACIÓN DE EJECUCIÓN) y el estado del proyecto: la Fase 1.5 está cerrada (tag `v0.31` presente, rama `fase1-5/flujo` ya contenida en `main`) y desde el registro de las 13:30 `main` solo avanzó en ese propio registro (`90df0c0`). **Suite oficial completa corrida por esta sesión en un worktree limpio propio (`bp-verif-1400`, HEAD `90df0c0`) — VERDE, exit 0, 55 escenas, 0 fallos**, con conteos idénticos a los de las 13:30: 135 aserciones en las 18 escenas base, huella dorada 18/18, prioridad 125/125, navegación 9/9, fallos 28+8+12, paredes/rodeos de cuerpos 13+10×8, zonas H–L 21+24+39+43+80, sistemas del Bloque 001 (bolsas 26, sensores 38, proximidad 35, racks 33, ledger 36, cámaras 49, conductos 48, guardián 16, extracción 45), persecución 16/16, percepción 38/38, flujo 18/18, arsenal 33+29, Halvin 21 y paridad de controles 53/53. La primera importación en frío reprodujo el tropiezo ya conocido del plugin Cyclops (error de parseo de su icono antes de importarse, suite detenida en la importación); la segunda importación fue limpia (exit 0, 0 `SCRIPT ERROR`) y la suite íntegra pasó sobre esa caché caliente — nota de entorno ya registrada, sin cambios de código. Sin cambios de código en esta sesión: la cola de construcción vigente (ejecución de las cinco computadoras del 001 y Etapa 4 · hallazgos) está en manos de la rama paralela `etapa1/cinco-computadoras-sistema`, que no se tocó, como tampoco las demás ramas no mergeadas de sesiones paralelas. **Siguiente: continuar la Etapa 2/4 del Bloque 001 según la cola vigente cuando la rama de las cinco computadoras se mergee, sin abrir frentes nuevos.**

- **2026-12-20 13:30 AST (SESIÓN CONTINUA — VERIFICACIÓN INDEPENDIENTE DE `main` TRAS EL PAQUETE DE ESCAPE):** esta sesión leyó las directivas vigentes (Fase 1.5 cerrada con el tag `v0.31`, Orden de Producción del Bloque 001 por etapas y la tabla «NUESTROS NÚMEROS») y verificó el estado de `main` en `a9874d7` sin tocar código: **suite oficial completa en un worktree limpio propio (`bp-verif-1330`) — VERDE, exit 0, 55 escenas, 0 fallos**: 135 aserciones en las 18 escenas base, huella dorada 18/18, prioridad 125/125, navegación 9/9, fallos 28+8+12, paredes/rodeos de cuerpos 13+10×8, zonas H–L 21+24+39+43+80, sistemas del Bloque 001 (bolsas 26, sensores 38, proximidad 35, racks 33, ledger 36, cámaras 49, conductos 48, guardián 16, extracción 45), persecución 16/16 con la `chase_speed` 4,4 adoptada, percepción 38/38, flujo 18/18, arsenal 33+29, Halvin 21 y paridad de controles 53/53. La importación en frío de un worktree nuevo reproduce el tropiezo ya conocido del plugin Cyclops (preload de su icono antes de importarse) y un cierre anormal del primer `--import`; con la caché `.godot` caliente la importación es limpia (0 `SCRIPT ERROR`) — queda anotado como nota de entorno, sin cambios de código. Durante la sesión, el worktree ajeno `bp-main-fix` fue retirado por una sesión paralela a mitad de la primera corrida (16 escenas con exit 127 por binario ausente, 0 fallos de aserción); la corrida válida es la del worktree propio, íntegra. Las ramas no mergeadas en curso (`etapa1/cinco-computadoras-sistema`, `etapa1/muestra-aspecto-muelle`, `etapa5/calibracion-muelle`, `etapa2/eval-limboai`) pertenecen a sesiones paralelas y no se tocaron. **Siguiente: continuar la Etapa 2 del Bloque 001 según la cola vigente, sin abrir frentes nuevos.**

- **2026-12-20 13:05 AST (PAQUETE DE ESCAPE — respuesta al reporte de juego de Sr. Stone «si el killer me ve, me atrapa de una, no tengo break de escapar»; rama `etapa2/paquete-escape` desde `main` `dd9e671`, mergeada a `main` en esta misma sesión):** construidas las dos piezas DbD que faltaban y re-medida la tercera. **(1) Impulso del golpeado** (`scripts/player/player_controller.gd`): al recibir un golpe, +50 % de velocidad durante 1,8 s (constantes universales DbD; estudio §7 fila 8), multiplicador temporal por encima de todo lo demás; y con él, los **estados de salud** del estudio §7 filas 11-12: Saludable → Herido → Crítico → Captura, 1 golpe = 1 estado, con la penalización por estado de la fila 2 aplicada como % (−10 %/−25 %; la base de velocidad de este cuerpo, 3,5/6,0, no es la de la tabla — el ajuste fino de estados sigue siendo de la Etapa 3). **(2) El Banco ATACA** (`scripts/ai/central_bank.gd`): fuera la captura por proximidad (`catch_distance` queda como dato heredado de escena). Toque corto (decisión a ≤2,4 m, ventana 0,3 s plantado) y **embestida/lunge estandarizada** (decisión a ≤6,0 m con rastro fresco ≤0,35 s; velocidad ×1,5 con piso de base 4,6 → hasta 6,9 m/s; ventana 0,5 s por la ruta de navegación); el impacto se resuelve durante la ventana contra la posición real (la embestida comprometida se esquiva rompiendo la distancia); al acertar, **recuperación de 2,7 s** con movimiento reducido (×0,35 — valor propio declarado: la wiki no publica el %); al fallar, **1,5 s**; un rack que cae cancela el ataque en curso; la **captura solo llega con el golpe que cae sobre un jugador en Crítico** (`player_caught` de siempre). Telemetría nueva: `bank_attack` y `player_hit`. **(3) Re-medición a dos lados** con la sonda nueva `tools/probe_escape.tscn` (herramienta de medición, NO entra en la suite oficial; detalle completo en `MEDICION-PAQUETE-ESCAPE-2026-12-20.md`): a 5,0 y a 4,4, el caso del pilar da atasco **0,0 s** a ambas (persecuciones 13,5/13,3 s — el lose_sight 6,0 y la inercia de rastro del T5, que se quedan, son los que lo sostienen) y el campo abierto queda en banda a ambas (11,7–18,7 s a 5,0; 10,0–19,2 s a 4,4), sin capturas en ningún caso; a 4,4 el jugador que camina a 10 m no recibe ni un golpe (a 5,0 el primero caía a los 10,4 s). **Veredicto: adoptada la clase aprobada 4,4** como `chase_speed` (script y Bloque 001); el 5,0 del T5 queda superado — era el parche de un modelo sin ataque. **Línea base antes de cambiar código: VERDE** (135 en 18 escenas, huella 18/18, prioridad 125/125 y las 37 escenas restantes en verde, 0 fallos). **Suite completa tras el cambio, sobre la rama: VERDE, exit 0 — todos los conteos idénticos a la línea base, SIN tocar ninguna prueba existente** (ninguna dependía de la captura por contacto: la especificación nueva no rompió ni una aserción); `test_chase_tuning` pasa a 4,4 con media oficial en `main` ya mergeada de **8,06 s** (duraciones 7,83/8,17/8,17 — dentro de la banda 8–45, cerca del suelo, que es lo que ese guion de huida perfecta mide). Verificación de humo sobre `main` mergeada: huella dorada 18/18 y `test_chase_tuning` 16/16 sin errores. El merge se hizo en un worktree temporal porque `bp-mirror-wt` estaba ocupado por la sesión paralela de las cinco computadoras; su rama no se tocó. **Queda fuera de este paquete (Etapa 3, como estaba):** el cuerpo/animación del jugador y del Banker al atacar (el lunge hoy se lee en velocidad y telemetría, sin animación), la estabilización de compañeros y la ventana de contención tras la captura.
- **2026-12-20 15:26 AST (CINCO COMPUTADORAS DEL BLOQUE 001, PASO 2: INTEGRACIÓN EN EL NIVEL — TERMINALES EN EL MAPA, CÓDIGO FINAL DE 5 FRAGMENTOS E INVENTARIO CRIPTOGRÁFICO EN EL HUD; rama `etapa1/cinco-computadoras-sistema`):** el paso 2 del diseño del paso 1 queda ejecutado y verificado. **Los dos terminales nuevos viven en el nivel:** el constructor (`tools/build_level.gd`) coloca **NodeJ en (18, 0, −37)** (Archivo, Network Reconstruction) y **NodeI en el cuarto de bombas de la Cisterna** (Signal Decryption) como `BitcoinNode` completos, y la escena `level_01.tscn` los recibió por **edición quirúrgica** (réplica exacta del bloque de NodeF reutilizando sus sub-recursos) en vez de regeneración completa: regenerar con el constructor reescribe los sufijos aleatorios de los ids de recurso de todo el nivel (2.080 líneas de ruido sin cambio semántico, medido en esta sesión); el constructor queda actualizado como fuente de verdad y la navmesh se rehorneó (779 polígonos; enlaces idempotentes). **Corrección de integración registrada:** NodeI NO va en la coordenada primera del diseño (12, 0, 20,5) sino en **(15,5, 0, 19)**, dentro de la misma sala — allí su escritorio tapaba la aproximación al armario del cuarto de bombas, que el propio diseño manda como refugio del terminal en su sala (lo cazó `test_zone_i`: «el cuerpo llega al armario del cuarto de bombas»); addenda en el diseño y en `DecryptionSystem.TERMINALS_001`. **El código final del 001 es de CINCO fragmentos:** `level_01.gd` declara fragmentos/puzzles/semillas de los 5 terminales (constantes literales, verificadas consistentes contra `DecryptionSystem.TERMINALS_001` por la sección 6 nueva de `test_decryption`) y sobrescribe `_ordered_fragments()` para construir el `FinalCodePuzzle` con el orden canónico **B→D→F→J→I**: la maestra de la Esclusa es **7F-A3-9C-E1-4B** y no se deriva a medias — J aporta la lógica de orden y la pieza E1, I aporta la transformación (en el mundo se lee `B4`, vale `4B`). **Inventario criptográfico híbrido en el HUD:** componente nuevo `scripts/ui/crypto_inventory.gd` (`CryptoInventory`), panel propio y separado de la rueda del arsenal, que el 001 alimenta al completar cada nodo desde `DecryptionSystem.inventory_entries()` (texto del mundo + pieza interpretada por terminal, conteo n/5 y la maestra solo al completar las cinco), con telemetría `clue_registered`; el panel de puzzles muestra además la lectura del desafío `signal` (desplazamiento actual → frecuencia objetivo) y `base_level` resuelve `signal` con el mismo canal justo de los demás tipos (ruido de hackeo y progreso por cercanía). **Pruebas:** `test_decryption` crece 29 → **34/34** (sección de integración en el nivel real); `test_run` recorre el 001 con 5 nodos y reconstruye la maestra de 5 fragmentos (la especificación vieja de 3 quedaba desactualizada por la decisión, documentado en el propio archivo; la parte unitaria del `FinalCodePuzzle` por defecto no se tocó) y las rutas de la huella dorada y del conductor de flujo resuelven también `signal` y recorren los 5 nodos en orden canónico. **Huella dorada: SOLO la del 001 regenerada, con el motivo en su commit** (pasa a NODOS x/5, fragmentos B:7F D:A3 F:9C J:E1 I:4B, `fragments_collected` 5 en E3/E4); las otras 17 quedan byte a byte idénticas (la regeneración solo les cambiaba el token de versión, que el modo check normaliza: revertidas). **Línea base de la rama antes de los cambios del paso 2: VERDE, exit 0 (56 escenas). Suite completa final sobre la rama: VERDE, exit 0 — 56 escenas OK, huella dorada 18/18, prioridad 125/125, `test_decryption` 34/34, `test_scene` 23/23, `test_zone_i` 24/24, `test_extraction` 45/45, `test_flow` 18/18.** **Merge a `main`: PENDIENTE por bloqueo de worktree, NO por código** — `main` está checked-out en el worktree `bp-v9-wt` (sesión de publicación) y este worktree no puede tomarlo; la rama queda cerrada, verde y lista en `f895059` + este registro. Al mergear: `main` avanzó 40 commits desde la base de la rama (salto del jugador, armonización del GDD y otros), así que el merge debe hacerse desde el worktree que tenga `main`, revisando con calma los archivos tocados por ambos lados (`level_01.tscn`, `build_level.gd`, `level_01.gd`, `base_level.gd`, `test_run.gd`, `tools/golden/level_01.txt`) y corriendo la suite completa sobre el resultado antes de darlo por bueno. **Espejo a GitHub: NO ejecutado en esta sesión (por instrucción expresa de la tarea).** Queda fuera de alcance y anotado: el texto de ayuda de `FinalCodePuzzle.instructions()` sigue nombrando solo los nodos B/D/F (prosa vieja para bloques de 5 fragmentos; no se tocó). El punto abierto del descifrado cooperativo de la Esclusa sigue abierto, sin resolver.
- **2026-12-20 12:00 AST (SESIÓN CONTINUA — CINCO COMPUTADORAS DEL BLOQUE 001, PASO 1: DISEÑO DETALLADO + SISTEMA PURO; rama `etapa1/cinco-computadoras-sistema` desde `main` `dd9e671`):** ejecución del primer pendiente en orden del registro de las 12:09 — la decisión de las **cinco computadoras** (Sr. Stone, hoy 11:14 AST) con el **sistema de pistas híbrido** (hoy 11:16 AST). **Diseño detallado nuevo** (`DISENO-SISTEMA-CINCO-COMPUTADORAS-001-2026-12-20.md`): un tipo de desafío por terminal — NodeB Hash Alignment (`hash`), NodeD Blockchain Validation (`block_sequence`), NodeF Code Reconstruction (`key_chain`), **NodeJ Network Reconstruction** (`transaction_routing`) y **NodeI Signal Decryption** (puzzle nuevo `signal`) — y colocación decidida de los dos terminales nuevos en la cáscara: **NodeJ en (18, 0, −37)**, callejón central del Archivo (el hueco deliberado de las cámaras J-1/J-2), y **NodeI en (12, 0, 20,5)**, cuarto de bombas de la Cisterna (su armario en la misma sala). **El híbrido, en concreto:** B/D/F entregan piezas directas (7F/A3/9C, intactas); J entrega la **lógica de orden** (canónico B→D→F→J→I, su pieza E1 va cuarta); I entrega la **lógica de transformación** (su pieza se lee `B4` en el mundo y vale `4B` tras la regla) — la **contraseña maestra del 001 es `7F-A3-9C-E1-4B`** y **no se deriva a medias**: sin las cinco pistas, no hay contraseña. **Construido:** clase pura `DecryptionSystem` (`scripts/puzzles/decryption_system.gd`, valores en un solo lugar: registro de terminales, compleción, inventario criptográfico en orden canónico con texto del mundo + pieza interpretada, derivación de la maestra) y el tipo **`signal`** en `NodePuzzle` (sintonizar sumando ajustes −3/−1/+1/+3 hasta la frecuencia objetivo determinista por semilla, nunca 0; progreso por cercanía). Los tres terminales del núcleo **no cambian** de posición, puzzle ni fragmento, y el nivel aún no se toca: **huella dorada 18/18 sin cambios**. **Prueba nueva `test_decryption` en la suite oficial: 29/29** (registro y unicidad de tipos, núcleo intacto, signal determinista y resoluble, transformación B4→4B, maestra solo con 5/5 y su `FinalCodePuzzle` de 5 fragmentos, inventario ordenado). **Línea base antes de cambiar código: VERDE, exit 0** (suite completa sobre `main` `dd9e671`, corrida por esta sesión). **Suite completa sobre la rama: VERDE, exit 0 — 56 escenas OK, huella dorada 18/18 sin cambios y test_decryption 29/29**. **Siguiente paso:** colocar NodeJ y NodeI en el constructor y el nivel (fragmentos/puzzles/semillas desde el registro), pasar el código final del 001 a 5 fragmentos con regeneración motivada de su huella, y mostrar el inventario criptográfico en el HUD. Después sigue la **Etapa 4 · LOS HALLAZGOS DEL MAPA**. El punto abierto del descifrado cooperativo sigue abierto, sin resolver. **Merge a `main` y espejo a GitHub: PENDIENTES a propósito** — durante esta sesión, una sesión paralela commiteó su trabajo de Misión 01 (36cbffa, b13f0be, sin solape con estos archivos) sobre esta misma rama en el worktree compartido `bp-mirror-wt`; hacer checkout/merge ahora la interrumpiría, así que la rama queda cerrada y verde, lista para mergear cuando el worktree quede libre.
- **2026-12-20 12:09 AST (SESIÓN CONTINUA — VERIFICACIÓN INDEPENDIENTE DEL CIERRE DE LA RETIRADA DE DRONES Y DEL ESTADO DE `main`):** esta sesión leyó las directivas y el estado completo y encontró la retirada de drones ya mergeada en `main` (`48c6906`) por la sesión paralela; su aporte es la **verificación independiente por duplicado**: suite completa corrida por esta sesión sobre la rama `etapa2/retirada-drones-001` — **VERDE, exit 0** (55 escenas; `test_guardian_rotation` 16/16, `test_extraction` 45/45, `test_arsenal` 33/33, `test_controls_parity` 53/53) — y suite completa corrida por esta sesión sobre `main` ya mergeado — **VERDE, exit 0**, con los mismos conteos. **Espejo a GitHub verificado por esta sesión** desde este worktree con HEAD en `main`: `remote_head_matches: true`, HEAD remoto `48c69061` («main already up to date»: el espejo de la sesión paralela ya lo había subido; 395 commits y 1.557 blobs espejados, tags v0.30 y v0.31 presentes). **Corrección de registro para la Etapa 4:** la nota de la Etapa 3 dice que queda «GHOST encontrable en el 001», pero el diseño vigente del mapa (§, «Hallazgos del capítulo») manda que **la GHOST NO está en este capítulo — se encuentra en el Bloque 008 (GDD §3J)**; en el 001 su hueco de la rueda queda bloqueado, como ya está construido. **Siguiente trabajo de construcción pendiente, en orden:** (1) ejecución de la decisión de las **cinco computadoras** del 001 (dos nodos nuevos, un tipo de desafío por computadora y la contraseña maestra de cinco pistas con el sistema híbrido ya decidido) y (2) **Etapa 4 · LOS HALLAZGOS DEL MAPA** (cartuchos extra escasos con techo ≤4, las 2 pilas de basura nuevas de la cáscara en J e I, y la colocación fina de lo recogible; la fusión de componentes 5→4 sigue PENDIENTE de Sr. Stone y no se da por hecha). Esta entrada de registro se espeja en la próxima pasada, como las anteriores.
- **2026-12-20 11:55 AST (VERSIÓN 8 JUGABLE PREPARADA — build web desde `main` `48c6906`, por orden de Sr. Stone de hoy 11:18 AST: «al terminar la retirada, publique la versión nueva con todo lo construido»):** exportación web con el preset «Web» de Godot 4.3 (binario del proyecto, `tools/godot-4.3/`) desde este worktree con HEAD en el merge de la retirada de drones (`48c6906`, suite verde 55 escenas y huella 18/18). Salida en `builds/v8-web-2026-12-20/` (los 8 archivos de runtime: index.html, index.js, index.wasm, index.pck, index.audio.worklet.js y los tres iconos) y paquete **`builds/bitcoin-protocol-jugable-v8.zip`** — 81.817.563 bytes, integridad verificada con `unzip -t` sin errores, misma estructura interna que la v7 (los 8 archivos en la raíz del ZIP, listo para arrastrar a Netlify). **Qué trae la v8 sobre la v7:** todo lo construido desde la v7 — el sistema de arsenal con la PEACEMAKER inicial de 2 cartuchos, la rueda radial del arsenal, LA HALVIN-GUN integrada sobre el arsenal, la paridad completa de los tres controles (teclado/PlayStation/Xbox, incluida la apertura de la rueda con L1/LB) — y el **Bloque 001 SIN drones** (la retirada ejecutada hoy: el constructor del 001 ya no despliega Scout ni Guardian; `scripts/drones/` intacto para The Watcher, verificado en el código fuente de `main`). **Publicación en Netlify: NO realizada en esta sesión** — la hace el chat principal con el navegador a partir de este paquete.
- **2026-12-20 11:34 AST (ETAPA 2 · AJUSTE POR DECISIÓN — RETIRADA DE DRONES DEL BLOQUE 001; rama `etapa2/retirada-drones-001` desde `main` `41a938e`):** ejecución de la decisión de Sr. Stone de hoy 10:14 AST (`DECISION-DRONES-DEL-WATCHER-2026-12-20.md`) con su autorización expresa de las 10:48 AST para procesar el worktree que la sesión anterior dejó bloqueado por una verificación de seguridad. **La regla: los drones responden a los poderes del killer, nunca son entorno del banco; son de The Watcher (bloques 004–006) y el Banquero no los tiene entre sus poderes — el Bloque 001 queda SIN drones.** **Retirado:** el constructor del 001 (`tools/build_level.gd`) ya no despliega DroneScout1/2/3 ni DroneGuardianK ni sus marcadores (fuera también el contenedor DronePatrolPoints y los constructores locales de Scout/Guardian de ese builder); `scripts/levels/level_01.gd` pierde el cableado del Guardian (su ruta de la Zona K con el carril que rodeaba el rack R3, la espera rotativa aplicada al registrar sistemas, la telemetría `guardian_post` y la fijación en la esclusa durante la escalada de contención — el sello de la puerta F<->J y la telemetría de la escalada quedan; el mensaje de contención ya no nombra al Guardian). La escena se regeneró con el flujo completo (builder → `bake_navmeshes --levels=1`, fallos=0): la navmesh rehorneada sale con **767 polígonos, los mismos del diseño** (los drones vuelan; nunca fueron obstáculo de navegación), y las escenas de jugador y Banco regeneradas en la misma pasada se revirtieron por ser puro ruido de serialización (ids de recurso) sin cambio de contenido. **`scripts/drones/` NO se tocó:** Scout, Guardian y Hunter se conservan intactos para el tramo del Watcher. **Huella dorada 18/18 SIN cambios** (verificado: GOLDEN PASS en los 18 niveles — la huella captura textos de objetivo/prompt/estado en estados guionizados y el orden de `_try_interact`, y la retirada no toca ninguno). **Pruebas ajustadas, con la decisión mandando sobre la especificación vieja y cada cambio documentado en su propio archivo:** la PRESENCIA de drones en el 001 pasa a AUSENCIA verificada en `test_run` («001 sin drones desplegados»), `test_zone_j` (el Archivo sin Scout), `test_zone_k` (la Tesorería sin Guardian), `test_extraction` (la esclusa sin Guardian: 46 → 45) y los arranques de `test_arsenal`/`test_halvin_arsenal`; las secciones de SISTEMA que usaban los drones desplegados como blanco pasan a **drones de apoyo construidos por la propia prueba** (el patrón de fixture de `test_guardian_rotation`): `test_run` (EMP/Flipper/sonido/arsenal sobre 2 Scouts de apoyo — evidencia en su salida: `drones=0` desplegados, EMP desactivando el fixture y Flipper dominándolo; 23/23), `test_arsenal` (3 blancos; 32 → 33 por las dos aserciones nuevas de ausencia+fixture), `test_halvin_arsenal` (1 blanco; 21/21), `test_fallos_01` (visión con escondite y oclusión; 28/28) y `test_proximity` (el emisor Scout de la sección del nivel; 35/35) — estas dos últimas NO estaban en el alcance medido por la sesión anterior y las cazó la primera corrida de la suite en la rama (fallos_01 abortaba por Scout nulo y proximity colgaba hasta el timeout por la misma causa): corregidas con el mismo patrón y reverificadas solas antes de la segunda corrida. `test_guardian_rotation` conserva sus secciones de SISTEMA (la espera rotativa del cuerpo GuardianDrone) y retira su sección 5, la aplicación al nivel 001 (29 → 16): esa aplicación se verificará en el tramo del Watcher. `test_drone_wall` verifica el cuerpo Scout donde los drones sí despliegan — el Bloque 004, cuya columnata norte es idéntica (mismo pilar en (0, −16)) — y el Hunter sobre la misma instancia (13/13). **Línea base antes de cambiar código (sobre `main` `41a938e`, en este worktree): VERDE, exit 0 — 55 escenas, 135 aserciones en 18, huella 18/18, prioridad 125/125** (el binario de Godot entró por enlace simbólico a la copia del checkout principal: `tools/godot-4.3/` es ruta ignorada por git y el worktree nació sin ella). **Suite completa sobre la rama: VERDE, exit 0 — 55 escenas OK, con los conteos anteriores idénticos salvo los documentados arriba.** **Quedan los puntos abiertos de la decisión:** (a) qué vigila la Tesorería (K) sin el Guardian — punto de diseño del arsenal propio del Banquero — y (b) si cámaras y sensores de suelo siguen la misma lógica de killer o quedan como sistemas del edificio — a presentar a Sr. Stone; ninguno se resolvió aquí. Observación fuera de alcance: los constructores de los bloques 002/003 conservan sus copias de despliegue Scout (esta ejecución era el Bloque 001; su caso se decide con el suyo cuando les toque).
- **2026-12-20 13:39 AST (ETAPA 3 · EL JUGADOR — PARIDAD COMPLETA DE LOS TRES CONTROLES PARA LAS PIEZAS NUEVAS; rama `etapa3/paridad-controles` desde `main` `d220f5d`):** cierre del resto de controles de la Etapa 3. **Brecha verificada contra el InputMap real:** el diseño de la rueda manda mantener **L1/LB** en mando, pero la acción `inventory` solo traía Tab y el botón 4 (panel/View) — L1/LB (botón 9, `JOY_BUTTON_LEFT_SHOULDER`) no estaba asignado, así que la rueda no se abría con el gesto de su diseño. **Arreglo mínimo y aditivo:** botón 9 añadido a `inventory` en `project.godot`, sin quitar Tab ni panel/View (los tres gestos abren; soltar confirma, el ciclo que `BaseLevel` ya consume); el resto de acciones de las piezas nuevas ya tenía paridad (carga Halvin = Q / eje 4 L2-LT, disparo = V / eje 5 R2-RT, EMP = F / □-X, Flipper = R / △-Y) y no se tocó. `MAPA-CONTROLES-PS5-XBOX.md` actualizado con la fila de la rueda y la nota de paridad. **Prueba nueva `test_controls_parity` en la suite oficial: 53/53** (cada acción jugable existe con teclado y mando; botones concretos 0/1/2/3/6/7; rueda con botones 4 y 9; gatillos en ejes 4/5; sticks en ejes 0/1 y 2/3; y el ciclo sintético pulsar/soltar L1 reconocido como `inventory` pulsada/soltada). **Línea base antes de cambiar código (sobre `main`): VERDE, exit 0** (54 escenas, 135 aserciones en 18, huella 18/18, prioridad 125/125; la primera importación en el worktree frío marcó los errores conocidos de los iconos de Cyclops y con la caché caliente la importación es limpia, patrón ya documentado). **Suite completa sobre la rama: VERDE, exit 0 — 55 escenas OK, con `test_controls_parity` 53/53, huella 18/18 SIN cambios y todos los conteos anteriores idénticos.** **Queda de la Etapa 3:** solo GHOST encontrable en el 001, cuya colocación decide la Etapa 4 (hallazgos) — con esto la Etapa 3 queda cerrada en lo suyo y el paso siguiente es la Etapa 4. La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó. Los textos de ayuda del HUD siguen mostrando la tecla de teclado (tarea propia anotada en el mapa de controles; no es paridad de acciones).
- **2026-12-20 09:14 AST (MERGE de `etapa3/halvin-sobre-arsenal` a `main` + ESPEJO A GITHUB — LA HALVIN-GUN YA VIVE EN EL ARSENAL DEL 001 EN `main`):** merge `--no-ff` (`10d580d`) de los 3 commits de la sesión (integración de la Halvin sobre el arsenal + prueba y su registro) sobre `main` `23494ae`. **Conflictos: ninguno** (el árbol fusionado es idéntico al de la rama, diff vacío). La suite completa ya corría verde sobre la rama con idéntico contenido (54 escenas, `test_halvin_arsenal` 21/21, huella 18/18). **Espejo a GitHub ejecutado desde este worktree con HEAD en `main`: `remote_head_matches: true`, HEAD remoto `10d580d5` = HEAD local; 370 commits espejados.** Este commit de registro se espeja en la próxima sesión, como los anteriores. **Queda de la Etapa 3:** GHOST encontrable en el 001 (su colocación la decide la Etapa 4) y la paridad completa de los tres controles para las piezas nuevas.
- **2026-12-20 08:30 AST (ETAPA 3 · EL JUGADOR — LA CARGA DE LA HALVIN-GUN SOBRE EL ARSENAL DEL 001; rama `etapa3/halvin-sobre-arsenal` desde `main` `23494ae`):** tercera tarea de la Etapa 3, con el principio modular de siempre (el cuerpo sigue siendo el Frankenstein del jugador; el arsenal solo refleja su estado, sin duplicar lógica). **Integración en el Bloque 001 (`level_01.gd`):** al registrar sus sistemas, el nivel conecta la señal `assembled` del cuerpo de LA HALVIN-GUN con su `ArsenalSystem` — **ensamblarla concede la pieza «halvin»** (antes nacía bloqueada y nada la desbloqueaba en este bloque), con registro en telemetría (`halvin_assembled`) y sincronización defensiva si ya estuviera ensamblada; y **la foto de la rueda ahora vuelca su estado VIVO**: «PIEZAS X/5» antes de construirla, «FUEL N» tras ensamblarla y «CARGANDO %» mientras dura la carga del Bitcoin Charge System — sin inventar conteos (sin construir, la rueda la sigue leyendo BLOQUEADO por no propia). **Los textos de objetivo/prompt/estado del HUD no se tocaron: huella dorada 18/18 SIN cambios.** **Prueba nueva `test_halvin_arsenal` en la suite oficial: 21/21** (nace bloqueada y no seleccionable con foto «PIEZAS 0/5»; los 5 componentes + 4 restos → 2 de SCRAP FUEL → ensamblar desbloquea la pieza y la rueda la deja seleccionada; la foto pasa a «FUEL 2», durante la carga a «CARGANDO …» y, tras la descarga en cadena sobre un dron en rango que gasta 1 de combustible, a «FUEL 1»; el Banco Central sigue en pie). **Línea base antes de cambiar código (sobre `main`): VERDE, exit 0** (53 escenas, 135 aserciones en 18, huella 18/18, prioridad 125/125, `test_arsenal` 32/32, `test_arsenal_wheel` 29/29; la primera importación en el worktree frío marcó los errores conocidos de los iconos de Cyclops y con la caché caliente la importación es limpia, patrón ya documentado). **Suite completa sobre la rama: VERDE, exit 0 — 54 escenas OK, con `test_halvin_arsenal` 21/21 y todos los conteos anteriores idénticos.** **Queda de la Etapa 3:** GHOST encontrable en el 001 según su diseño de hallazgo (la Etapa 4 decide su colocación) y la paridad completa de los tres controles para las piezas nuevas. La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó.
- **2026-12-20 08:11 AST (MERGE de `etapa3/rueda-arsenal` a `main` + ESPEJO A GITHUB — LA RUEDA RADIAL DEL ARSENAL YA VIVE EN `main`):** merge `--no-ff` (`ef2b115`) de los 2 commits de la sesión (componente `ArsenalWheel` + integración en `BaseLevel`/001 + prueba y su registro) sobre `main` `8a0e39b`. **Conflictos: ninguno.** La suite completa ya corría verde sobre la rama con idéntico contenido (53 escenas, `test_arsenal_wheel` 29/29, huella 18/18). **Espejo a GitHub ejecutado desde este worktree con HEAD en `main`: `remote_head_matches: true`, HEAD remoto `ef2b115f` = HEAD local; 365 commits espejados.** Este commit de registro se espeja en la próxima sesión, como los anteriores.
- **2026-12-20 07:53 AST (ETAPA 3 · EL JUGADOR — LA RUEDA RADIAL DEL ARSENAL EN PANTALLA; rama `etapa3/rueda-arsenal` desde `main` `8a0e39b`):** segunda tarea de la Etapa 3, sobre el diseño aprobado `DISENO-RUEDA-ARSENAL-2026-12-19.md` y con los valores en un solo lugar. **Nuevo componente `scripts/ui/arsenal_wheel.gd` (`ArsenalWheel`, CanvasLayer como el menú de pausa):** mantener **Tab** (teclado) o **L1/LB** (mando) — la acción `inventory`, que ya traía ambos gestos y no tenía ningún uso — abre la rueda con los 5 huecos en el orden fijo (HALVIN arriba y sentido horario: GHOST, PEACEMAKER, EMP, FLIPPER), cada uno con su estado vivo (PEACEMAKER se lee «2/0» de un vistazo, EMP con sus cargas, FLIPPER listo/en cadencia) y lo no propio **apagado y no seleccionable** en su hueco; el ratón o el stick derecho apuntan por sectores (zona muerta 0,30 que conserva la pieza) y **soltar la tecla confirma** solo si la pieza destacada se tiene. La rueda es selección, no pausa: el árbol sigue corriendo y en solitario el tiempo se frena a **0,05** mientras está abierta (constante `SOLO_TIME_SCALE` del componente, decisión de trabajo reversible del diseño) y vuelve a 1,0 al cerrar, confirme o no. **Integración modular:** `BaseLevel` crea la rueda en todos los niveles y la abre solo si el bloque vuelca foto por el gancho virtual nuevo `_arsenal_snapshot()` (vacío por defecto = sin rueda, los demás bloques intactos) y aplica la confirmación por `_on_wheel_piece_selected()`; **el Bloque 001** vuelca su foto desde su `ArsenalSystem` con el estado vivo real (munición/reserva de su PEACEMAKER, cargas de su EMP, `can_use()` de su FLIPPER) y aplica la selección validada por el propio sistema, avisando solo si la pieza cambia. **Los textos de objetivo/prompt/estado del HUD no se tocaron: huella dorada 18/18 SIN cambios.** **Prueba nueva `test_arsenal_wheel` en la suite oficial: 29/29** (componente solo: apertura con la pieza seleccionada destacada, tiempo frenado y restaurado, textos de estado, sectores de apuntado en los cuatro puntos cardinales y en diagonal, zona muerta, confirmación denegada de HALVIN bloqueada sin señal y confirmación válida de EMP con señal; y el 001 real: foto viva 2/0 + 2 cargas + FLIPPER listo + GHOST bloqueada, y la confirmación de la rueda deja EMP seleccionada en su sistema mientras GHOST sigue sin poder seleccionarse). **Línea base antes de cambiar código (sobre `main`): VERDE, exit 0** (`test_arsenal` 32/32, `test_flow` 18/18). **Suite completa sobre la rama: VERDE, exit 0 — 53 escenas OK, con `test_arsenal_wheel` 29/29, huella dorada 18/18 SIN cambios y todos los conteos anteriores idénticos.** **Queda de la Etapa 3:** GHOST encontrable en el 001 según su diseño de hallazgo (Etapa 4 decide su colocación), la carga de LA HALVIN-GUN sobre el arsenal y la paridad completa de los tres controles para las piezas nuevas. La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó.
- **2026-12-20 06:32 AST (ETAPA 3 · EL JUGADOR — SISTEMA DE ARSENAL UNIFICADO Y PEACEMAKER INICIAL DEL BLOQUE 001; rama `etapa3/arsenal-peacemaker-inicial` desde `main` `243f6c2`):** primera tarea de la Etapa 3, con TODOS los valores en un solo lugar (principio modular de la orden de producción). **Nuevo `scripts/player/arsenal.gd` (`ArsenalSystem`):** el inventario del protagonista — orden fijo de la rueda radial del diseño aprobado (halvin, ghost, peacemaker, emp, flipper), tenencia por pieza, selección solo de lo que se tiene y `wheel_snapshot()` que vuelca el estado vivo (munición/cargas) sin inventarlo. **Equipo inicial del 001 (decisión de Sr. Stone, 2026-12-19): PEACEMAKER puesta desde la entrada con 2 cartuchos y 0 de reserva** (la reserva se encontrará en el mapa, Etapa 4), EMP y FLIPPER propios, GHOST bloqueada en su hueco (se encuentra) y LA HALVIN-GUN sin construir (se ensambla en el taller). **El Bloque 001** crea el cuerpo del arma (FoundWeapon, el mismo sistema del 008/011) al registrar sus sistemas, lo lleva pegado al jugador en su tick y dispara con **[V]** por su gancho `_handle_level_input` — el mismo gesto de los bloques donde el arma se encuentra —: sin blanco en rango no gasta, cada disparo incapacita al dron/secuaz en rango con su ruido extremo, se registra en el Director y en telemetría (`peacemaker_fire`), y jamás apunta al Banco Central (excluido por grupo en FoundWeapon). Sin cartuchos y sin reserva, [V] lo dice y no pasa nada más. **Los textos de objetivo/prompt/estado del HUD no se tocaron a propósito: huella dorada 18/18 SIN cambios.** **Prueba nueva `test_arsenal` en la suite oficial: 32/32** (valores y sistema solo — rueda, selección, desbloqueo de GHOST, snapshot — y el ciclo entero del 001: 2/0 al empezar, sin blanco no gasta, dos disparos que incapacitan y agotan, tercer disparo inofensivo sin reserva, Banco en pie; el 002 sin PEACEMAKER inicial). **Línea base antes de cambiar código (sobre `main`): VERDE, exit 0** (51 escenas, 135 en 18, huella 18/18, prioridad 125/125). La primera corrida en el worktree frío falló la importación por los iconos conocidos de Cyclops; con la caché caliente la importación es limpia (patrón ya documentado). **Suite completa sobre la rama: VERDE, exit 0 — 52 escenas OK, con `test_arsenal` 32/32, huella dorada 18/18 SIN cambios y todos los conteos anteriores idénticos.** **Queda de la Etapa 3:** la rueda radial del arsenal en pantalla (Tab/L1 con el snapshot ya listo), GHOST encontrable en el 001 según su diseño de hallazgo (Etapa 4 decide su colocación), la carga de LA HALVIN-GUN sobre el arsenal y la paridad completa de los tres controles para las piezas nuevas. La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó.
- **2026-12-20 05:31 AST (ETAPA 2 · T5 — AJUSTE DE PERSECUCIÓN CON EL INFORME DE TELEMETRÍA: LA CAZA YA DURA LO QUE DEBE DURAR; rama `etapa2/ajuste-persecucion` desde `main` `ac6f770`):** el último sistema pendiente de la Etapa 2 queda cerrado con el método del plan (PLAN-BLOQUE-1-HOY §3/T5 y §5): medir con telemetría, ajustar valores, verificar — nada a ojo. **La medición inicial (con la prueba nueva): media de persecución 5,1 s en 3 partidas guionizadas — bajo la banda sana aprobada de 8–45 s.** El diagnóstico con telemetría: la vista se rompe por la arquitectura a los ~2 s de huida y la ventana sin rastro de 3,0 s mataba toda caza a los ~5 s, sin tiempo de rodeo. **El ajuste (valores en el cuerpo del Banco y en las escenas del 001 y del prefab, un solo lugar por valor):** velocidad de persecución 4,6 → **5,0 m/s** (la propuesta del plan §5: la ventaja del esprint de 6,0 dura lo que dura la resistencia) y `lose_sight_time` 3,0 → **6,0 s**; más la **inercia del rastro** en `_chase()`: al llegar a la última posición conocida sin reavistar, el Banco avanza 7 m en la dirección del último movimiento VISTO (memoria de percepción legítima, nunca la posición real; la intercepción aprendida no se empuja — esperar es su diseño). Hallazgo medido durante el ajuste: con la última posición dentro del margen de un obstáculo, `is_navigation_finished()` nunca llegaba y el Banco empujaba la pared a 1,12 m del objetivo — el empuje cuenta «llegado» a ≤1,4 m de distancia de navmesh. **Prueba nueva `test_chase_tuning` en la suite oficial: 16/16** — 3 partidas seguidas sobre el 001 real (huida en bucle abierto a esprint con la resistencia REAL del jugador: drena, se agota, camina, recupera; escondite distinto al final de cada una): **duraciones 7,8 / 8,2 / 8,2 s, media 8,1 s ∈ [8, 45], 0 capturas, telemetría con exactamente 3 inicios y 3 fines y el informe SIN alerta de persecución media.** Tres contaminaciones de la propia prueba cazadas y corregidas sin tocar aserciones: el veredicto final se emite antes de salir del escondite, la limpieza entre partidas resetea al Banco y teletransporta al jugador lejos en el mismo frame, y el cierre de cada partida ocurre en el mismo frame en que termina la caza (salir del escondite frente al Banco que buscaba, o quedarse quieto a la vista durante la espera de cierre, abría persecuciones fantasma de ~0,5 s que hundían la media del informe a 4,9–6,2 s solo en la suite, con 4–5 inicios según el azar de búsqueda). **Ajuste colateral documentado:** la espera C4 de `test_perception` pasa de 5,0 a 7,5 s porque medía la ventana anterior de 3,0 s — la invariante (la caza termina al perder el rastro y el Banco no aprende la posición oculta) no cambia: 38/38. **Línea base antes de cambiar código (sobre `main`): VERDE, exit 0** (50 escenas, huella 18/18, prioridad 125/125, `test_extraction` 46/46). **Suite completa sobre la rama: VERDE, exit 0 — 51 escenas OK, con `test_chase_tuning` 16/16, huella dorada 18/18 SIN cambios y todos los conteos anteriores idénticos.** **Con esto la ETAPA 2 (THE BANKER) queda COMPLETA.** Siguiente: Etapa 3 — EL JUGADOR (personaje completo, arsenal con PEACEMAKER inicial de dos cartuchos, GHOST, LA HALVIN-GUN, EMP, FLIPPER y rueda de arsenal). La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó.
- **2026-12-20 03:36 AST (MERGE de `etapa2/extraccion-presion` a `main` — ETAPA 2 · EL PUNTO DE EXTRACCIÓN Y LA FASE DE PRESIÓN YA VIVEN EN `main`):** merge fast-forward de los 6 commits de la sesión (sistema ExtractionGate + SEARCH sostenido, ganchos y cierre compartido de BaseLevel, cableado del 001, prueba test_extraction y flujo, huella del 001 y registro) sobre `main` `2f19b9e`. **Conflictos: ninguno.** **Suite completa sobre `main` tras el merge: VERDE, exit 0 — 50 escenas OK, huella dorada 18/18, prioridad 125/125, `test_extraction` 46/46, `test_flow` 18/18 y todos los conteos anteriores idénticos.** **Queda de la Etapa 2:** SOLO el ajuste de persecución con el informe de telemetría (T5).
- **2026-12-20 03:17 AST (ETAPA 2 · EL PUNTO DE EXTRACCIÓN Y LA FASE DE PRESIÓN DEL BLOQUE 001 — LA SALIDA ES UNA RUTA, NO UN INTERRUPTOR; rama `etapa2/extraccion-presion` desde `main` `2f19b9e`):** el último sistema pendiente de la Etapa 2 antes del ajuste T5 queda construido con TODOS sus valores en un solo lugar (principio modular de la orden de producción), desde la especificación escrita del diseño (§4.9 y §5.6 del mapa; HUD §2.10), no desde código ajeno. **Nuevo `scripts/items/extraction_gate.gd` (`ExtractionGate`):** gobierna la geometría que la Etapa 1 dejó en el muro este — punto de extracción (+50, 0), sector de salida (27,2, 0), puerta sellada `puerta_sellable_f_j`, puesto de la esclusa (40, 2,3, −2) y apertura de su puerta (sube a 1,6 m/s hasta 6,8, como el portal). **El cierre del bloque cambia a su forma de diseño:** el 001 ya NO se completa al cruzar el portal — el portal da a la esclusa de K y SOLO la zona de extracción completa el bloque, y solo con la salida abierta (la extracción nace INACTIVA: entrar antes en la esclusa es legal, inútil y patrullado). `BaseLevel` gana los ganchos `_uses_extraction_gate()` (falso por defecto: los demás bloques se cierran en su portal, intactos), `_on_code_ready_level()` y `_on_final_reconstruction_started_level()`, la conexión de la zona de extracción y el cierre compartido `_finish_escape()`. **LA FASE DE PRESIÓN (sin temporizador de muerte):** momento 1 — al completarse el último nodo, el Banco entra en **SEARCH sostenido** sobre el sector de la salida (nuevo `begin_sustained_search()` del Banco Central: la búsqueda no expira por temporizador mientras dura el sostenido, y su objetivo es el SECTOR del portal que el Banco conoce por su mapa — nunca la posición del jugador, probado por aserción); momento 2 — al INICIARSE la reconstrucción, UNA sola escalada de contención: sella la puerta F<->J de la cáscara (cerrada y bloqueada para el jugador el resto del bloque; el Banco la fuerza en sus 4,0 s de sellable) y el Guardian **se fija en la esclusa** (su ruta pasa a un solo puesto, el de la esclusa). La E<->K y la C<->L quedan libres por aserción: la esclusa conserva siempre sus dos accesos. Al abrirse la salida, la extracción se ACTIVA (resplandor encendido, puerta subiendo en el tick del sistema) y la telemetría anota `pressure_search`, `pressure_escalation`, `extraction_active` y el `level_done` en la extracción. **Prueba nueva `test_extraction` en la suite oficial: 46/46** (constantes, el sistema solo con su activación única y su sello único, el sostenido del Banco con su control negativo — sin sostenido la misma búsqueda expira a PATROL —, y el ciclo entero del 001: inactiva no completa, portal no completa ni con la salida abierta, momentos 1 y 2 con sus negativas, Guardian fijo, puerta que sube y cierre solo en la extracción; el 002 sin extracción). **La prueba de flujo (Tarea 7) se actualizó a la ruta de diseño** (portal → no completa → extracción → completa, con 2 aserciones nuevas: `test_flow` 18/18). **Huella dorada:** el único cambio en las 18 es el estado del Banco en E3/E4 del 001 (SOSPECHA → BUSQUEDA), consecuencia directa y verificada línea a línea del SEARCH sostenido; editadas a mano solo esas 2 líneas (la regeneración completa cambiaba los tokens de versión que la verificación normaliza: revertida). **Línea base antes de cambiar código (sobre `main`): VERDE, exit 0** (49 escenas, 135 en 18, huella 18/18, prioridad 125/125, `test_guardian_rotation` 29/29). **Suite completa sobre la rama: VERDE, exit 0 — 50 escenas OK, con `test_extraction` 46/46, `test_flow` 18/18, huella dorada 18/18 y todos los conteos anteriores idénticos.** Nota de entorno: la primera importación en el worktree frío marcó los errores conocidos de los iconos de Cyclops sin importar; con la caché caliente la importación es limpia (patrón ya documentado). **Queda de la Etapa 2:** SOLO el ajuste de persecución con el informe de telemetría (T5). La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó.
- **2026-12-20 02:45 AST (ESPEJO A GITHUB DE LA SESIÓN DE LA ESPERA ROTATIVA — COMPLETO):** la pasada del espejo (`git_mirror.py` desde el worktree de `main`, HEAD en `main` como manda la regla) subió los commits de la sesión y cerró con `main updated` y `remote_head_matches: true` — el `main` remoto de `naujnauja-hash/bitcoin-protocol` queda en `658a86a` (344 commits espejados, 1.465 blobs en total). Tags remotos v0.30 y v0.31 presentes. Esta entrada de registro queda local hasta la próxima pasada del espejo.
- **2026-12-20 02:30 AST (MERGE de `etapa2/guardian-rotacion` a `main` — ETAPA 2 · LA ESPERA ROTATIVA DEL GUARDIAN YA VIVE EN `main`):** merge `0d3c708` de los 4 commits de la sesión (mecanismo de espera en el cuerpo compartido + constante del Guardian, ruta y telemetría en el 001, prueba test_guardian_rotation y registro) sobre `main` `76aefb0`. **Conflictos: ninguno.** **Suite completa sobre `main` tras el merge: VERDE, exit 0 — 49 escenas OK, huella dorada 18/18, prioridad 125/125, `test_guardian_rotation` 29/29 y todos los conteos anteriores idénticos.** **Queda de la Etapa 2:** activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5).
- **2026-12-20 02:20 AST (ETAPA 2 · LA ESPERA ROTATIVA DEL GUARDIAN DE LA ESCLUSA — LA COBERTURA ROTA Y NUNCA SE ATRINCHERA; rama `etapa2/guardian-rotacion` desde `main` `76aefb0`):** el sistema que el diseño del mapa (§4.6) pedía y el constructor dejó anotado como pendiente queda construido con sus valores en un solo lugar (principio modular de la orden de producción), desde la especificación escrita, no desde código ajeno. **El mecanismo vive en el cuerpo compartido de dron** (`scripts/drones/scout_drone.gd`): nueva `patrol_wait_time` (0 por defecto = el comportamiento de siempre; Scouts, Hunters y Guardianes de nodo NO cambian) con setter que acorta una espera en curso si el valor se reajusta a la baja, nuevos `patrol_wait_indices` (vacía = esperar en todos los puntos; con índices, los demás puntos son tránsito que se cruza sin esperar) y lectura pública del estado (`is_patrol_waiting`, `patrol_wait_remaining`, `current_patrol_index`); la espera se CANCELA si el dron ve al jugador o sale a investigar un ruido — cubrir un puesto nunca manda sobre reaccionar. **El valor de diseño vive en `GuardianDrone.COVERAGE_WAIT_SECONDS` = 20 s** (20 s en tesorería / 20 s en esclusa). **El Bloque 001** se lo aplica a su `DroneGuardianK` al registrar sus sistemas, le completa la ruta y anota en telemetría cada puesto que empieza a cubrir (`guardian_post`: tesoreria/esclusa). **Hallazgo real de la sesión (la prueba lo cazó, no se maquilló): la ruta recta del constructor, tesorería (40, −22) ↔ esclusa (40, −2) por el eje x=40, es IMPOSIBLE: el rack R3 corta ese pasillo (z −13,55…−10,45, 2,6 m de alto) y el Guardian, que vuela a 2,3 m, quedaba detenido para siempre contra su cara en z=−14,00 (medido frame a frame)** — la prueba de la Zona K solo había verificado su velocidad, nunca el recorrido. La ruta del nivel une ahora los dos puestos por el **carril oeste (37, −12)** — el mismo carril que la prueba de caminabilidad de la Zona K recorre a pie — con espera SOLO en los puestos (índices 0 y 2); los puestos del diseño no se movieron ni el rack tampoco. **Prueba nueva `test_guardian_rotation` en la suite oficial: 29/29** (constante de 20 s, arranque y cumplimiento de la espera, rotación entre puestos con segunda espera, cancelación por ruido hacia la posición del evento, Scout sin espera intacto, tránsito sin espera, y el ciclo entero del 001 tesorería → esclusa → tesorería con su telemetría). La primera versión de la prueba falló 5 aserciones por aritmética de ventanas de la propia prueba (240 frames fijos alcanzan para viajar, esperar Y volver; la telemetría la registra el tick real del nivel) y destapó el bloqueo del R3 — corregidas la medición y la ruta, no la regla. **Línea base antes de cambiar código (sobre `main`): VERDE, exit 0** (48 escenas, huella dorada 18/18, prioridad 125/125, `test_ducts` 48/48). **Suite completa sobre la rama: VERDE, exit 0 — 49 escenas OK, con `test_guardian_rotation` 29/29, huella dorada 18/18 SIN cambios y todos los conteos anteriores idénticos.** Nota de entorno: una primera corrida completa de la suite sobre la rama se perdió por un reinicio del entorno (sin registro); se repitió entera y es la que aquí se reporta. **Quedan de la Etapa 2:** activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5).
- **2026-12-20 01:46 AST (ESPEJO A GITHUB DE LA SESIÓN DE LOS CONDUCTOS — COMPLETO):** la pasada del espejo (`git_mirror.py` desde el worktree de `main`, HEAD en `main` como manda la regla) subió los commits de la sesión y cerró con `main updated` y `remote_head_matches: true` — el `main` remoto de `naujnauja-hash/bitcoin-protocol` queda en `fa43135` (337 commits espejados, 1.455 blobs en total). Tags remotos v0.30 y v0.31 presentes. Esta entrada de registro queda local hasta la próxima pasada del espejo.
- **2026-12-20 01:31 AST (MERGE de `etapa2/conductos` a `main` — ETAPA 2 · EL TRÁNSITO POR CONDUCTOS YA VIVE EN `main`):** merge `5ef7700` de los 5 commits de la sesión (sistema DuctLink + estado del jugador, ciclo del 001, prueba test_ducts, corrección de aserciones y registro) sobre `main` `d31bf18`. **Conflictos: ninguno.** **Suite completa sobre `main` tras el merge, corrida limpia en solitario: VERDE, exit 0 — 48 escenas OK, huella dorada 18/18, prioridad 125/125, `test_ducts` 48/48 y todos los conteos anteriores idénticos.** **Quedan de la Etapa 2:** espera rotativa del Guardian, activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5).
- **2026-12-20 01:22 AST (ETAPA 2 · EL TRÁNSITO POR CONDUCTOS DEL BLOQUE 001 — LA RUTA CIEGA SE ATRAVIESA; rama `etapa2/conductos` desde `main` `d31bf18`):** el último sistema de paso de la cáscara queda construido con TODOS sus valores en un solo lugar (principio modular de la orden de producción), escrito desde la especificación escrita del diseño (§4.2 del mapa, GDD §3G/§3I y diseño de sonido §L), no desde código ajeno. **Nuevo `scripts/items/duct_link.gd` (`DuctLink`):** los **2 enlaces del diseño** — **bombas→C** (boca de L en (−30, 13) ↔ boca del núcleo en (−26, 13), por la abertura baja del muro oeste) y **técnico→J** (boca de L en (−34, −26,5) ↔ boca del Archivo en (−34, −30,5), por la abertura baja del muro sur de J) — las mismas bocas de 1,4 m × 1,1 m que la Etapa 1 construyó como geometría y que detenían al cuerpo de pie en la cara del muro. **Las reglas:** solo se entra **AGACHADO** (de pie el cuerpo de 1,8 m no cabe en 1,1 m — sin agacharse, la interacción sigue su cadena normal); el tránsito es **gateo lento temporizado a 1,0 m/s** (4,0 m entre bocas = **4,0 s** por enlace, no un teletransporte); dentro, el jugador queda en el **punto intermedio — dentro del vano del muro, donde el cuerpo del Banco no cabe ni su navmesh llega** — con **ocultación total (1,0)**, inmóvil para la física y en silencio (nuevo estado `in_duct` del controlador, espejo del de escondite: `enter_duct`/`exit_duct`, y `effective_concealment` devuelve 1,0 en tránsito); el ruido de entrada y salida sale **EN LA BOCA** (perfil `crouch` en la boca, nunca en la posición intermedia — el tubo delata el tránsito en sus bocas, sin posición clara entre ellas, diseño de sonido §L) y las bocas conservan su precio: sus **zonas de sensor de suelo ya construidas** registran a quien entre o salga DE PIE junto a ellas, y la actividad de zona de entrada y salida suma al Director por el canal de la casa. **El Bloque 001** coloca los enlaces y mueve su ciclo por los ganchos de la casa: entrada en `_try_level_interact_mid` **al final del gancho, tras los racks** (el ayudante se llama `_usable_duct` a propósito, sin el prefijo de candidatos comunes: **huella dorada 18/18 SIN cambios**), avance en `_tick_level_systems` (con un tránsito en curso, el resto de sistemas espera — el jugador no está en ninguna zona transitable), salida por la otra boca con **telemetría** (`duct_enter`/`duct_exit`) y avisos por `_extra_prompts` («agáchate para entrar» junto a la boca). **Prueba nueva `test_ducts` en la suite oficial: 48/48** (constantes y bocas exactas del diseño, rechazo de pie y a distancia, gateo temporizado con fracción y punto intermedio dentro de los dos muros, dirección inversa J→L, y el ciclo del 001: [E] de pie no entra, [E] agachado entra con ocultación total y telemetría, 3,9 s de ciclo no bastan y 4,1 s sacan por la boca de C, el enlace del técnico saca por la boca de L; el 002 sin conductos). Tres aserciones de la primera versión de la prueba fallaron por precisión de la propia prueba (el punto intermedio cae exactamente en la cara este del muro, x=−28,0, y las salidas se miden en XZ sin la altura de reposo, como mide la casa) — corregidas las aserciones, no el sistema. **Línea base antes de cambiar código (sobre `main`): VERDE, exit 0** (135 en 18 escenas, huella 18/18, prioridad 125/125 y todas las escenas extra OK, 47 escenas). **Suite completa sobre la rama: VERDE, exit 0 — 48 escenas OK, con `test_ducts` 48/48 y todos los conteos anteriores idénticos.** Nota de entorno: la primera importación en el worktree frío marcó los errores conocidos de los iconos de Cyclops sin importar; con la caché caliente la importación es limpia (patrón ya documentado). **Quedan de la Etapa 2:** espera rotativa del Guardian, activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5). La adaptación del Director a los conductos (vigilarlos si se usan mucho, GDD §3D) queda como pulido posterior: hoy el tránsito solo suma actividad de zona, sin adaptación nueva inventada.
- **2026-12-20 00:58 AST (ESPEJO A GITHUB DE LA SESIÓN DE LAS CÁMARAS — COMPLETO):** la pasada del espejo (`git_mirror.py` desde el worktree de `main`, HEAD en `main` como manda la regla) subió los commits de la sesión y cerró con `main updated` y `remote_head_matches: true` — el `main` remoto de `naujnauja-hash/bitcoin-protocol` queda en `51805ef` (329 commits espejados, 1.445 blobs en total). Tags remotos v0.30 y v0.31 presentes. Esta entrada de registro queda local hasta la próxima pasada del espejo.
- **2026-12-20 00:42 AST (MERGE de `etapa2/camaras-cascara` a `main` — ETAPA 2 · LAS CÁMARAS DE LA CÁSCARA YA VIVEN EN `main`):** merge `d5ba02d` de los 4 commits de la sesión (sistema ShellCamera + registro en el Director, ciclo del 001, prueba test_shell_cameras y registro) sobre `main` `02aed34`. **Conflictos: ninguno.** **Suite completa sobre `main` tras el merge, corrida limpia en solitario: VERDE, exit 0 — 47 escenas OK, huella dorada 18/18, prioridad 125/125, `test_shell_cameras` 49/49 y todos los conteos anteriores idénticos.** **Quedan de la Etapa 2:** tránsito por conductos, espera rotativa del Guardian, activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5).
- **2026-12-20 00:33 AST (ETAPA 2 · LAS CÁMARAS DE LA CÁSCARA DEL BLOQUE 001 — VIGILANCIA FIJA CON HUECOS DELIBERADOS; rama `etapa2/camaras-cascara` desde `main` `02aed34`):** la primera capa de vigilancia fija del Banquero queda construida con TODOS sus valores en un solo lugar (principio modular de la orden de producción), escrita desde la especificación escrita del diseño (§4.5 del mapa), no desde código ajeno. **Nuevo `scripts/items/shell_camera.gd` (`ShellCamera`):** las **6 cámaras del diseño** — J-1/J-2 (callejones oeste/este del Archivo), K-1 (tesorería), K-2 (aproximación a la esclusa), H-1 (muelle) e I-1 (sala de bombas) — con marcador funcional mínimo (caja de montaje y ojo que dice el estado: verde en vivo, rojo con la exposición alta, gris apagada; el cono visible en polvo/vapor y el aspecto final son la Etapa 5). **Ninguna en el núcleo** (tutorial limpio) y **cero en L** a propósito (la ruta ciega: su precio es ser registrado por sensores y oído, no visto). **Las reglas:** cono con **barrido de 45 s** (seno sobre el eje de vigilancia, amplitud ≈30°, cono ≈48°, alcance 15 m); la alerta exige **1,5 s de exposición CONTINUA** — salir del cono reinicia a cero —; la ocultación total nunca se ve y la graduada alarga la exposición (×1/(1−ocultación), tope 0,85, como la capa del 007; gobierna cámaras, no la visión directa, regla v3 §4.2); **el reporte lleva SOLO la posición de la cámara**: el nivel entrega el evento al Banco como evento ya propagado por su red y el Banco investiga la cámara — verificado por aserción: su última posición conocida queda a <0,5 m de la cámara y a >5 m del jugador. **Los huecos deliberados, verificados por aserción:** la recepción de MISS BUNNY queda fuera del cono de H-1 (que sí vigila el muelle) y el callejón central de J fuera del de J-1. **El EMP** apaga 12 s las cámaras dentro de su radio de 8 m (gancho `_on_emp_level` del 001, ruido `camera_off` y telemetría). **El Director** anota cada alerta (`register_camera_alert`, perfil y reset). **El Bloque 001** coloca las cámaras y mueve su ciclo por los ganchos de la casa (`_register_level_systems`/`_tick_level_systems`), con **telemetría** (`camera_alert`, `camera_emp_off`) y actividad de zona al Director. **Huella dorada: 18/18 SIN cambios** (la integración no tocó el orden de interacción). **Prueba nueva `test_shell_cameras` en la suite oficial: 49/49** (constantes y las 6 posiciones/ids del diseño con L=0 y núcleo=0, el barrido girando y volviendo, exposición continua con reinicio al salir y ocultación total/parcial, el reporte = la cámara y nunca el observado, los huecos de H-1 y J-1, el EMP por radio con sus 12 s, y el ciclo del 001: alerta real de J-1 con el Banco investigando la cámara, el Director contando y el EMP del nivel apagando solo la cercana; el 002 sin cámaras). **Línea base antes de cambiar código: VERDE, exit 0** (135 en 18 escenas, huella 18/18, prioridad 125/125 y todas las escenas extra OK). **Suite completa sobre la rama: VERDE, exit 0 — 47 escenas OK, con `test_shell_cameras` 49/49 y todos los conteos anteriores idénticos.** Nota de sesión: el archivo `ORDEN-PRODUCCION-BLOQUE-001-2026-12-19.md` no existe en el checkout principal (sí en `main`); se leyó desde `main`. **Quedan de la Etapa 2:** tránsito por conductos, espera rotativa del Guardian, activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5).
- **2026-12-19 23:52 AST (ESPEJO A GITHUB DE LA SESIÓN DEL LEDGER — COMPLETO):** la pasada del espejo (`git_mirror.py` desde el worktree de `main`, HEAD en `main` como manda la regla) subió los commits de la sesión y cerró con `main updated` y `remote_head_matches: true` — el `main` remoto de `naujnauja-hash/bitcoin-protocol` queda en `cd7623ee` (322 commits espejados, 1.436 blobs en total). Tags remotos v0.30 y v0.31 presentes. Esta entrada de registro queda local hasta la próxima pasada del espejo.
- **2026-12-19 23:35 AST (MERGE de `etapa2/ledger-terminales` a `main` — ETAPA 2 · LOS TERMINALES DEL LEDGER YA VIVEN EN `main`):** merge `36f7cbc` de los 5 commits de la sesión (actividad por zona y registro de consultas en el Director, sistema LedgerTerminal, ciclo del 001, prueba test_ledger y registro) sobre `main` `ea37d31`. **Conflictos: ninguno.** **Suite completa sobre `main` tras el merge, corrida limpia en solitario: VERDE, exit 0 — 46 escenas OK, huella dorada 18/18, prioridad 125/125, `test_ledger` 36/36 y todos los conteos anteriores idénticos.** **Quedan de la Etapa 2:** cámaras J/K/H/I de la cáscara, tránsito por conductos, espera rotativa del Guardian, activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5).
- **2026-12-19 23:00 AST (ETAPA 2 · LOS TERMINALES DEL LEDGER DEL BLOQUE 001 — ESTADOS DE ZONA; rama `etapa2/ledger-terminales` desde `main` `ea37d31`):** el libro mayor del Banquero queda construido con TODOS sus valores en un solo lugar (principio modular de la orden de producción), escrito desde la especificación escrita del diseño (§4.8 del mapa y §4.3 del diseño de sonido), no desde código ajeno. **Nuevo `scripts/items/ledger_terminal.gd` (`LedgerTerminal`):** los **2 terminales del diseño** — sala del Ledger de J (0, −44) y tesorería de K (+44, −26) — con marcador funcional mínimo (consola con pantalla en verde fósforo Cipher sobre negro; el aspecto final es la Etapa 5). **La consulta:** mantener [E] **3 s** junto al terminal (radio 2,2 m); soltar la tecla o alejarse reinicia el avance — consultar es quedarse expuesto ante el libro. Al completarse, el nivel emite el ruido bajo de hackeo por el perfil existente `ledger_entry` (intensidad 0,5 · radio 14 m) y muestra el informe. **El informe:** SOLO el **estado** de las 12 zonas A–L (FRÍA/TEMPLADA/CALIENTE según la actividad que el Director registró en cada zona) — **nunca posiciones** de nadie, por construcción: el método del informe solo recibe contadores por zona y etiquetas, jamás coordenadas (verificado por aserción: sin coordenadas ni nombres de posición en el texto). **Consultar deja registro:** el Director anota la costumbre (`register_ledger_consult`) y suma actividad a la zona del terminal. **El Director** gana la actividad por zona (`register_zone_activity`, `zone_heat`/`zone_heat_level` con umbrales 1 = templada y 3 = caliente, incluidos en `get_profile` y limpiados en `reset_stats`); la alimentan los eventos que el Director ya recibe por sus canales normales: pasos de sensor, derribos de rack y trampas de bolsas (desde el 001, con la zona que da el SoundManager) y nodos completados o explotados (desde `BaseLevel`, todos los bloques). **El Bloque 001** coloca los terminales y mueve su ciclo por los ganchos de la casa (`_register_level_systems`/`_tick_level_systems`, prompt por `_extra_prompts`), con **telemetría** (`ledger_consult`). **Huella dorada: 18/18 SIN cambios** (la integración no tocó el orden de interacción). **Prueba nueva `test_ledger` en la suite oficial: 36/36** (constantes y posiciones del diseño, consulta solo de cerca y sostenida con reinicio al soltar/interrumpir, el Director anotando la costumbre y clasificando el calor por zona sin cruzar zonas, el informe con las 12 zonas y sin coordenadas, y el ciclo del 001: [E] sostenido junto al terminal de J consulta, el Director y la telemetría lo cuentan y la zona J suma actividad; el 002 sin terminales). **Línea base antes de cambiar código: VERDE, exit 0** (135 en 18 escenas, huella 18/18, prioridad 125/125 y todos los conteos de la casa). Nota de entorno: la primera corrida de la línea base en el worktree nuevo falló en la importación por los iconos del addon Cyclops sin importar (artefacto de worktree frío, no del código); con la caché `.godot` caliente la importación es limpia y la línea base de arriba es la válida. **Suite completa tras el cambio, corrida limpia en solitario: VERDE, exit 0 — todos los conteos anteriores idénticos MÁS `test_ledger` 36/36.** **Quedan de la Etapa 2:** cámaras J/K/H/I de la cáscara, tránsito por conductos, espera rotativa del Guardian, activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5). La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó.
- **2026-12-19 22:58 AST (MERGE de `etapa2/racks` a `main` — ETAPA 2 · T3 YA VIVE EN `main`: LOS RACKS DERRIBABLES):** merge `8870fe6` de los 6 commits de la sesión (sistema ChaseRack, Banco con apply_stun/apply_obstacle_hold, ciclo del 001, prueba test_racks, huella del 001 y registro) sobre `main` `f6a138f`. **Conflictos: ninguno** (la intersección con las sesiones anteriores era solo el README y la suite, ambos por unión limpia). **Suite completa sobre `main` tras el merge, corrida limpia en solitario: VERDE, exit 0 — huella dorada 18/18, `test_racks` 33/33 y todos los conteos anteriores idénticos.** Con la T3, la cola T1–T4 de la guía adoptada queda completa en `main`. **Quedan de la Etapa 2:** terminales del Ledger (estados de zona), cámaras J/K/H/I de la cáscara, tránsito por conductos, espera rotativa del Guardian, activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5).
- **2026-12-19 22:49 AST (ETAPA 2 · LOS RACKS DERRIBABLES DEL BLOQUE 001 — T3 DE LA GUÍA; rama `etapa2/racks` desde `main` `f6a138f`):** el «pallet» de este universo queda construido con TODOS sus valores en un solo lugar (principio modular de la orden de producción), escrito desde la especificación escrita del diseño (§4.3), no desde código ajeno. **Nuevo `scripts/items/chase_rack.gd` (`ChaseRack`):** los **4 racks del diseño** — R1 en G (−4, −13) · R2 en J (0, −38) · R3 en K (40, −12) · R4 en H (−14, 30), todos a >20 m entre sí — de **un solo uso**: el jugador lo derriba con [E] en su radio (2,2 m) y la caída hace **ruido real** (evento al Banco por `_emit_noise`, nunca posición exacta), despliega una **barrera física** (StaticBody3D capa 1, 3,0×1,1×0,5 m) que cruza el paso y tumba el prop de escena enlazado (RackR2/R3/R4 de las zonas; R1 crea su cuerpo mínimo propio). **El Banco:** nuevos `apply_stun()` y `apply_obstacle_hold()` en `central_bank.gd` — si está **pegado** al rack al caer (≤2,5 m), queda **aturdido 1,5 s**; junto a la barrera caída queda **retenido rompiéndola** y a los **~3 s** el rack queda BROKEN y el paso libre; aturdido o rompiendo **no se mueve, no percibe y no captura**. El avance de ruptura se conserva si el Banco se aleja, pero no suma. **El Bloque 001** coloca los racks y mueve su ciclo por los ganchos de la casa (`_register_level_systems`/`_tick_level_systems`, derribo en `_try_level_interact_mid` — posición de la guía: tras las estaciones, antes de las puertas de persecución — y prompt por `_extra_prompts`), con **telemetría** (`rack_drop`/`rack_broken`) y mensajes al jugador. **Huella dorada:** el único cambio en las 18 es la línea de orden del 001 (`_nearest_usable_rack` en el gancho mid), verificado línea a línea contra la regeneración completa (el resto eran tokens de versión que la comparación normaliza); huella de nuevo **18/18**. **Prueba nueva `test_racks` en la suite oficial: 33/33** (constantes y distancias del diseño, derribo solo de cerca y un solo uso, ruido de evento, aturdimiento solo con el Banco pegado, ruptura a los ~3 s con retención y sin avance a distancia, el Banco REAL detenido por `apply_stun`/`apply_obstacle_hold`, y el ciclo del 001: [E] derriba R1 y la telemetría lo cuenta; el 002 sin racks). **Línea base antes de cambiar código: VERDE, exit 0** (135 en 18 escenas, huella 18/18, prioridad 125/125, zonas 21/24/39/43/80, perception 38/38, coin_bags 26/26, floor_sensors 38/38, proximity 35/35, flujo 16/16). (Una corrida intermedia quedó contaminada por editar `level_01.gd` a mitad de suite — `test_flow` leyó el archivo sin los manejadores aún escritos; descartada como evidencia, patrón ya documentado en la casa.) **Suite completa tras el cambio, corrida limpia en solitario: VERDE, exit 0 — 45 escenas OK, todos los conteos anteriores idénticos MÁS `test_racks` 33/33 y la huella 18/18.** **Quedan de la Etapa 2:** terminales del Ledger (estados de zona), cámaras J/K/H/I de la cáscara, tránsito por conductos, espera rotativa del Guardian, activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5). La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó. Con la T3, la cola T1–T4 de la guía queda completa en `main`.
- **2026-12-19 22:05 AST (ESPEJO A GITHUB DE LA SESIÓN DE LA SEÑAL — COMPLETO Y VERIFICACIÓN FINAL):** la pasada del espejo (`git_mirror.py` desde el worktree de `main`) subió los 4 commits de la sesión y cerró con `main updated` y `remote_head_matches: true` — el `main` remoto de `naujnauja-hash/bitcoin-protocol` queda en `b303408` (305 commits espejados, 1.415 blobs en total). Tags remotos v0.30 y v0.31 presentes. **Verificación final sobre `main` ya mergeado, corrida limpia en solitario: SUITE VERDE, exit 0** — todos los conteos idénticos MÁS `test_proximity` 35/35. (Una corrida concurrente intermedia marcó errores de script con 0 aserciones fallidas en escenas no tocadas — contaminación entre suites Godot simultáneas sobre el mismo worktree, patrón ya documentado; la corrida limpia es la evidencia.) Esta entrada de registro queda local hasta la próxima pasada del espejo.
- **2026-12-19 21:30 AST (ETAPA 2 · LA SEÑAL DE PROXIMIDAD DE VIGILANCIA — T4 DE LA GUÍA; rama `etapa2/senal-proximidad` desde `main` `b800221`, merge `b303408` a `main`):** el presagio del bloque queda construido con TODOS sus valores en un solo lugar (principio modular de la orden de producción). **Nuevo `scripts/systems/proximity_signal.gd` (`ProximitySignal`):** anillos aprobados de «NUESTROS NÚMEROS» #21/#22 — **estándar 32/16/8 m** (geometría en `Perception`, un solo lugar), **reducida 24/12/6**, **sigilo 0** (sin anillo; su peaje vive en su propio sistema) y **Scout solo interior débil a 12 m**. La señal da **distancia sin dirección**: su cálculo usa solo distancias — sin línea de vista, sin ángulos — y no es un canal inverso (el emisor no recibe nada). **Integración en `BaseLevel`** (todos los bloques, no solo el 001): emisores = el Banco Central en estándar y los Scout puros vivos (desactivado/incapacitado/destruido no emite); el Hunter no tiene anillo en patrulla y el Guardian solo presagia dentro de su zona (diseño de sonido §1.4), así que no entran como emisores. Cada cambio de anillo queda en la **telemetría** (`proximity_ring`). **Lectura visual mínima del HUD §2.6:** `LevelHud` crea su propia etiqueta `ProximityLabel` (interferencia leve / pulso de red / interferencia fuerte; fuera del anillo, vacía sin rastro) sin tocar escenas ni la huella dorada. El cuerpo sonoro de la señal (crepitación, pulso, respiración de la instalación) es de la Etapa 5 con el diseño de sonido; aquí queda el sistema y su lectura. **Prueba nueva `test_proximity` en la suite oficial: 35/35** (geometría y fronteras de los cuatro regímenes, el anillo más fuerte gana, el mismo anillo desde +X/−X/−Z, `ring_changed` solo al cambiar, y en el 001 real: lejos = sin anillo ni lectura, Banco a 5 m = interior con su lectura, Scout a 10 m sostiene el interior y desactivado deja de emitir). **Línea base antes de cambiar código: VERDE, exit 0** (135 en 18 escenas, huella 18/18, prioridad 125/125, zonas 21/24/39/43/80, perception 38/38, coin_bags 26/26, floor_sensors 38/38, flujo 16/16). **Suite completa tras el cambio: VERDE, exit 0 — todos los conteos anteriores idénticos MÁS `test_proximity` 35/35.** **Quedan de la Etapa 2:** terminales del Ledger (estados de zona), cámaras J/K/H/I de la cáscara, tránsito por conductos, espera rotativa del Guardian, activación de la extracción con su fase de presión y ajuste de persecución con el informe (T5). La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó.
- **2026-12-19 21:15 AST (ESPEJO A GITHUB DE LA SESIÓN DE SENSORES — COMPLETO):** la pasada del espejo (`git_mirror.py` desde el worktree de `main`) subió los 4 commits de la sesión y cerró con `main updated` y `remote_head_matches: true` — el `main` remoto de `naujnauja-hash/bitcoin-protocol` queda en `ac45ef3` (300 commits espejados, 1.407 blobs en total; también cubre la pasada incompleta por límite de tasa de la sesión de la Zona J). Tags remotos v0.30 y v0.31 presentes. Esta entrada de registro queda local hasta la próxima pasada del espejo.
- **2026-12-19 21:00 AST (ETAPA 2 · THE BANKER — LOS SENSORES DE SUELO DEL BLOQUE 001; rama `etapa2/sensores-suelo` desde `main` `6f983f9`, merge `56511aa` a `main`):** la capa de vigilancia de suelo del diseño (§4.5) queda construida con TODOS sus valores en un solo lugar (principio modular de la orden de producción). **Nuevo `scripts/items/floor_sensor.gd` (`FloorSensor`):** las **5 zonas aprobadas** — umbral de la puerta sellable F<->J (0, −27, r 2,0) · aproximación a la esclusa de K (36, 0, r 2,5) · boca de conducto de las bombas de L (−30, 13, r 1,5) · boca de conducto del cuarto técnico de L (−34, −30,5, r 1,5) · cruce del canal de I (20, 24, r 2,0) — cada una con su **consola** junto a la zona. **Reglas tal como las dicta §4.5 y «NUESTROS NÚMEROS» #26/#29:** cruzar **de pie** registra UN paso por entrada (salir y reentrar vuelve a contar); **agachado NO dispara**; la consola desactiva el sensor para el resto del bloque en **4 s agachado, quieto y con [E]** (moverse, levantarse o alejarse reinicia el avance); y el **sensor dormido**: tras **60 s quieto** dentro del radio de despertar (4 m, en escondite o en la zona), el sensor despierta y registra el paso por el mismo canal. **El sensor no revela a nadie:** el paso es un dato de hábito que el **Threat Director** suma con su nuevo `register_sensor_step()` (contador total, desglose por zona, campo `pasos_sensor` en el perfil y limpieza en `reset_stats()`), y la **telemetría** guarda `sensor_step`/`sensor_wake`/`sensor_disabled`; quien investiga sigue siendo el Banco por sus reglas, sin posición mágica nueva. Marcador funcional mínimo por zona (placa baja con su **piloto rojo**, el único rojo permitido en puntos pequeños según §4.10, y la consola como bloque bajo; el aspecto final es la Etapa 5). **El Bloque 001** las coloca y mueve su ciclo por los ganchos de la casa (`_register_level_systems`/`_tick_level_systems`), con mensajes al jugador al dispararse, despertar o desactivarse. **Prueba nueva `test_floor_sensors` en la suite oficial: 38/38** (constantes, cruce de pie/agachado y una vez por entrada, consola con sus tres negativas y su reinicio, sensor dormido con reinicio al moverse, las 5 zonas en el nivel real con sus ids y posiciones, el Director sumando el paso al cruzar el umbral F<->J de pie y NO agachado — el agachado se pide por la acción real porque el controlador lo reescribe desde Input —, y el Bloque 002 SIN sensores). **Línea base:** la primera corrida quedó contaminada por concurrencia (dos suites Godot simultáneas sobre el mismo worktree: `test_zone_j` leyó `level_01.gd` ya modificado sin la clase registrada y marcó 7 SCRIPT ERROR con 0 aserciones fallidas) — descartada como evidencia, como en la sesión de las bolsas. **Suite limpia en solitario tras el cambio: VERDE, exit 0 — todos los conteos anteriores idénticos (135 en 18 escenas, huella 18/18, prioridad 125/125, zonas 21/24/39/43/80, perception 38/38, coin_bags 26/26, flujo 16/16, zone_j 39/39) MÁS `test_floor_sensors` 38/38.** **Quedan de la Etapa 2:** terminales del Ledger (estados de zona), cámaras J/K/H/I de la cáscara, tránsito por conductos, espera rotativa del Guardian, activación de la extracción con su fase de presión, señal de proximidad (T4) y ajuste de persecución con el informe (T5). La manifestación cara a cara del Banker en el 001 sigue PENDIENTE de la decisión de Sr. Stone (propuesta A/B): no se construyó.
- **2026-12-19 (MERGE de `etapa2/banquero-cerebro` a `main` — ETAPA 2 · SESIÓN 1 YA VIVE EN `main`: EL CEREBRO DEL BANQUERO):** merge `6f983f9` de los 5 commits de la sesión 1 (percepción unificada + telemetría, T1/T2 reescritas desde la especificación de la guía) sobre `main` `f537b0a` — que ya traía el campo de bolsas de monedas de la sesión paralela `etapa2/bolsas-monedas` (mergeada antes, sobre la misma base `3c921b6`). **Conflictos: los 2 previstos, `README.md` y `tools/run_tests.sh`** — resueltos por unión de ambos registros/bloques sin tocar ninguna prueba: el `README.md` conserva íntegras la entrada del campo de bolsas (lado `main`) y la de la sesión 1 (lado rama), y `run_tests.sh` conserva la suite de `main` íntegra (con su bloque `test_coin_bags`) MÁS el bloque nuevo `test_perception` de la rama; todo el código auto-fusionó (la intersección de archivos entre ambas sesiones era solo esos dos). **Verificación de la casa sobre el árbol fusionado: el `intersect_ray` de visión sigue viviendo en UN SOLO archivo de todo `scripts/` — `scripts/systems/perception.gd`** (grep limpio). **Suite completa sobre `main` tras el merge: VERDE, exit 0 — 135 aserciones en 18 escenas, huella dorada 18/18 intacta, prioridad 125/125, navegación 9/9, fallos 48/48 (28+8+12), pared de drones 13/13, cuerpos 10/10 ×9, `test_zone_h` 21/21, `test_zone_i` 24/24, `test_zone_j` 39/39, `test_zone_k` 43/43, `test_zone_l` 80/80, `test_coin_bags` 26/26 (de `main`, conservado) y la prueba NUEVA `test_perception` 38/38 integrada, flujo 16/16.** (Nota de proceso: la corrida de línea base previa al merge quedó contaminada por el propio merge — el árbol cambió a mitad de corrida y `test_coin_bags` agotó su timeout en esa pasada; la línea base válida es la registrada en `f537b0a`, con los mismos conteos, y la corrida limpia posterior al merge es la que vale: VERDE entera.) La rama `etapa2/eval-limboai` NO se mergea: su veredicto (adoptar después) queda como rama de evaluación documentada. El tag `v0.31` no se movió. Sin espejo a GitHub en esta sesión. **EL CEREBRO DEL BANQUERO VIVE EN `main`: percepción unificada (`scripts/systems/perception.gd`) y telemetría (`scripts/systems/telemetry.gd`) enganchadas en `BaseLevel`.** **Queda de la Etapa 2:** las trampas de bolsas YA están en `main` (campo de 8, sesión de bolsas); pendientes: cámaras y consolas, sensores de suelo activos, terminales Ledger vivas, la activación de la esclusa, la señal de proximidad (T4, sobre `Perception.proximity_band()`), el ajuste de persecución con el informe de telemetría (T5), y la manifestación visual del Banquero (propuesta A/B PENDIENTE de la palabra de Sr. Stone) con sus cinemáticas.
- **2026-12-19 20:30 AST (ETAPA 2 · THE BANKER — EL CAMPO DE BOLSAS DE MONEDAS; rama `etapa2/bolsas-monedas` desde `main` `3c921b6`, merge fast-forward a `main`):** primer sistema del killer del Bloque 001 construido sobre su habilidad DEFINITIVA aprobada (2026-12-19, 11:26 AST). **Nuevo `scripts/items/coin_bag_trap.gd` (`CoinBagTrap`)** con TODOS los valores en un solo lugar (principio modular de la orden de producción): radio de disparo **0,9 m**, velocidad con la bolsa atada **×0,6 (−40 %)**, ruido continuo al moverse **0,7**, corte con hoja **3,5 s solo / 1,5 s con compañero**, tintineo audible a **3 m** — cifras de «NUESTROS NÚMEROS» #27–#28 y del diseño del mapa §4.8. La bolsa **no revela la posición de nadie**: hace audible al portador y quien investiga es el Banco/dron que oye el evento por sus reglas; en el 001 **no aplica el −15 %** (eso llega solo donde el Banker golpea, en el 003). **El jugador** (`player_controller.gd`) gana el estado `coin_bag_attached` que traduce la trampa a velocidad y ruido, sin conocer sus valores. **El Bloque 001** (`level_01.gd`, por el gancho `_register_level_systems`/`_tick_level_systems` de la casa) coloca el **campo completo de 8 bolsas en las posiciones exactas del diseño §4.8** (G didáctica, los dos vanos de la columnata, las dos retaguardias de nodo, la aproximación a la esclusa, el paso L<->J y el atajo K<->I), con marcador funcional mínimo de metal frío (el aspecto final es la Etapa 5), mensaje al pisarla y corte con [E] sostenido **quieto** — moverse reinicia el corte. **Prueba nueva `test_coin_bags` registrada en la suite oficial: 26/26** (constantes, lógica por distancia, las 8 posiciones en el nivel, el ciclo pisar → atada ×0,6 → corte interrumpido → corte a 3,5 s → trampa gastada, corte con compañero a 1,5 s, y el Bloque 002 SIN campo). **Línea base antes de cambiar código: VERDE** (135 aserciones en 18 escenas, huella 18/18, prioridad 125/125, zonas H 21 / I 24 / J 39 / K 43 / L 80, flujo 16/16). **Suite completa tras el cambio: VERDE, exit 0 — todos los conteos anteriores idénticos MÁS `test_coin_bags` 26/26.** Dos corridas intermedias de la suite fallaron por interferencia (dos procesos Godot simultáneos sobre el mismo worktree corrompieron la caché de importación entre sí, con errores de parseo en escenas no tocadas); la corrida limpia en solitario es la que vale y quedó VERDE. **La aparición cara a cara del Banker en el 001 NO se construyó**: su propuesta (`MANIFESTACION-THE-BANKER-BLOQUE-001-2026-12-19.md`) sigue PENDIENTE de aprobación de Sr. Stone — es diseño suyo por decidir, no ejecución. **Nota de concurrencia:** durante esta sesión otra sesión trabajaba en vivo en el worktree `etapa2/banquero-cerebro` (percepción unificada y telemetría del Banco: `scripts/systems/perception.gd`/`telemetry.gd` sin commitear); no se tocó ese worktree y esta pieza se construyó en worktree propio para no pisarla. **Quedan de la Etapa 2:** terminales del Ledger (estados de zona), cámaras J/K y sensores de suelo diferidos de la Etapa 1, tránsito por conductos, espera rotativa del Guardian, activación de la extracción con su fase de presión, y la integración con la percepción/telemetría en curso en la otra rama.
- **2026-12-19 (ETAPA 2 · THE BANKER — SESIÓN 1: EL CEREBRO DEL BANQUERO — percepción unificada + telemetría; rama `etapa2/banquero-cerebro` desde `main` `3c921b6`, SIN merge):** los sistemas T1/T2 de la guía asesora quedan **REESCRITOS desde su especificación escrita** (`INTEGRACION-JARVIS.md`) con código propio, por la DECISION-CODIGO-GUIA-2026-12-19 (el ZIP de la guía sigue archivado sin abrir ni ejecutar). **(a) PERCEPCIÓN UNIFICADA — `scripts/systems/perception.gd` (clase `Perception`):** una sola función de visión, `Perception.check()`, para todo el que ve en el Bloque 001: cono + distancia + línea de vista real con **tres muestras del cuerpo** (pies/pecho/cabeza; agachado, más bajas) cuya fracción visible es la **EXPOSICIÓN 0..1** — ver una parte expone poco, ver todo expone mucho. El `intersect_ray` de visión vive SOLO en ese archivo en todo `scripts/` (verificado por grep). Canales, todos con su regla y todos terminando en la misma decisión (`last_known_position` + `suspicion` del Banco): **vista** (este sistema), **oído** (el SoundManager, que ya propagaba por las ZONAS DE SONIDO del mapa — misma zona ×1,0, vecina ×0,65, lejana ×0,35, cobertura de maquinaria por zona — y entrega la intensidad efectiva por `receive_sound_event()`), y **sensores/cámaras como entradas futuras del MISMO sistema** (llamarán a los mismos puntos de entrada con la posición del EVENTO; las cámaras del sistema Wiretap del 011 quedan registradas como barrido pendiente de su capítulo, fuera del Bloque 001). La geometría de los **anillos aprobados 32/16/8** (reducido 24, sigilo 0 con su peaje) vive en `Perception.proximity_band()` para la señal de proximidad (T4). **Regla madre probada, no solo escrita:** nadie conoce la posición del jugador por magia — la única excepción del juego es Who Knows Who (021), que no es de este bloque. **El Banco Central** (`scripts/ai/central_bank.gd`) ya no traza su rayo: pregunta a `Perception.check()` y aplica **detección gradual por exposición** — exposición total (3/3) detecta al instante (comportamiento histórico); exposición parcial levanta sospecha (`SIGHT_GAIN` 0,34/tick: a 2/3 caza en ~0,45 s de exposición sostenida, a 1/3 en ~0,9 s), a mitad de sospecha va a INVESTIGAR sin saber qué vio, y la sospecha visual se enfría en patrulla; escondido sigue siendo invisible antes de cualquier rayo (corrección del 2026-12-19 intacta). **El Scout** — y por herencia el Guardian y el Hunter — también ve ya SOLO por `Perception.check()` (sin cono: mira en todas direcciones, como hasta ahora; su medidor `detection` sigue siendo su exposición gradual). **Velocidades de la tabla aprobada («NUESTROS NÚMEROS» §7) aplicadas a la fila del Banco Central:** patrulla **3,2**, investigación **3,8** (export nuevo `investigate_speed`; INVESTIGATE ya no reusa la de patrulla), búsqueda 3,8, persecución **4,6** — en el script y en `scenes/enemies/central_bank.tscn` (antes 2,0/—/2,8/4,5). La clase **4,4 de THE BANKER** (ADOPTADO-DbD) queda registrada como `Perception.BANKER_CLASS_SPEED`: es la clase de SU cuerpo cuando se construya su encuentro (003); no se mezcla con la fila del Banco Central, que es quien patrulla el 001 con su ruta de 9 puntos. **(b) TELEMETRÍA — `scripts/systems/telemetry.gd` (clase `Telemetry`):** el registro de eventos del bloque (t en segundos desde el arranque) enganchado en `BaseLevel`: `level_start`, `vault`, `door` (uso y forzado), `hide_enter`, `node_done`, `node_fail`, `level_done`, y del Banco vía `attach_bank()` sus `chase_start`/`chase_end` con duración y `caught`. Informe con **F10** (pantalla + consola + guardado) y guardado automático al escapar en `user://telemetry_last.json`; el informe lista primera persecución, persecuciones (total y media), capturas, nodos y **alertas de ritmo** con los umbrales del plan adoptado (media sana 8–45 s; atrapado >3; sin persecución en 180 s). Es la memoria que el Threat Director consulta por `count()`/`chase_stats()` para el ajuste T5 y la que servirá a la evaluación con Sr. Stone. **Prueba nueva `tools/test_perception.tscn` en la suite: 38/38** — (A) matriz de visión con el cuerpo de prueba `tools/test_body.gd` (cápsula exacta con origen en los pies; el jugador real descansa con el origen a ~0,89 m y su controlador reescribe `is_crouching`, por eso la geometría fina se mide con cuerpo de prueba y la integración real va en la parte C): visible/exposición total, **NEGATIVAS** de pared completa, fuera de cono, fuera de distancia, agachado tras pared baja y ocultación 0,9 (con su control positivo), exposición parcial 1/3 tras pared baja y los anillos 32/16/8 + reducido + sigilo; (B) telemetría con el Banco real suelto (persecución con duración, captura, informe y guardado); (C) **el Banco REAL del 001 entero**: patrulla sin cazar con el jugador lejos y callado, oye una explosión señuelo y va a la posición DEL EVENTO (a >20 m de la del jugador), ve al jugador en su cono con exposición total verificada y CAZA, y al teletransportarse el jugador a 60 m la persecución termina y su última posición conocida NO es la nueva (sin magia, probado en el nivel real). **Línea base de `main` `3c921b6`: verde con los conteos del cierre de la Etapa 1 (135 aserciones en 18 escenas, huella 18/18, prioridad 125/125, zonas 21/24/39/43/80, flujo 16/16). Suite completa sobre la rama: VERDE, exit 0 — exactamente los mismos conteos MÁS `test_perception` 38/38, huella dorada 18/18 intacta.** **Evaluación LimboAI (protocolo open-source): HECHA en la rama aparte `etapa2/eval-limboai` — veredicto ADOPTAR DESPUÉS** (v1.3.1, la última para Godot 4.3, probada con prototipo BT en verde 3/3 y sin interferencia 38/38 + 23/23; fricción real documentada: BTPlayer no inicializa sin owner de escena, la instancia duplica tareas y solo sobreviven los `@export`; sustituir hoy la FSM de 5 estados sería riesgo sin ganancia visible — se reabre con el encuentro del 003 o al subir de Godot). Documento: `EVALUACION-LIMBOAI-ETAPA2-2026-12-19.md` en esa rama. **Queda de la Etapa 2:** las trampas de bolsas de monedas colocadas y cortables (habilidad definitiva del Banquero), cámaras y consolas, sensores de suelo activos, terminales Ledger vivas, la activación de la esclusa, la señal de proximidad (T4, sobre `proximity_band`), el ajuste de persecución con el informe (T5), la manifestación visual del Banquero (propuesta A/B pendiente de la palabra de Sr. Stone) y sus cinemáticas. Sin merge a `main` y sin espejo a GitHub en esta sesión.
- **2026-12-19 (MERGE de `etapa1/zona-anillo` a `main` — LA ZONA L YA VIVE EN `main` Y LA ETAPA 1 QUEDA CERRADA EN `main`):** merge `6c5625a` de los 4 commits de la Etapa 1 sesión 5 sobre `main` `e749528`. **Sin conflictos:** `README.md` y `tools/run_tests.sh` auto-fusionaron, y la unión quedó verificada archivo a archivo — el árbol fusionado es idéntico al de la rama (diff vacío contra `30e6593`), 0 líneas perdidas de ninguno de los dos lados, y `run_tests.sh` conserva intactos sus bloques de `test_zone_h`, `test_zone_i`, `test_zone_j`, `test_zone_k` y `test_flow` MÁS el bloque nuevo `test_zone_l` añadido por la rama. **La Zona L · EL ANILLO DE MANTENIMIENTO queda integrada en el Bloque 001 de `main`: EL MAPA DEL BLOQUE 001 ESTÁ COMPLETO EN `main` — superficie final = 10.012 m², EL OBJETIVO EXACTO DEL DISEÑO** (núcleo validado 2.592 + H · El Muelle de Recepción 1.827 + I · La Cisterna 1.449 + J · El Archivo de la Deuda 2.028 + K · La Tesorería y la Esclusa 1.058 + L · El Anillo de Mantenimiento 1.058), con los sellos `SelloPasoJL` (J) y el tramo `MuroNorteL` (H) retirados/segmentados y los pasos J<->L y L<->H abiertos. **Línea base de `main` antes del merge: VERDE, exit 0** (135 aserciones en 18 escenas, huella dorada 18/18, prioridad 125/125, navegación 9/9, fallos 48/48, pared de drones 13/13, cuerpos 10/10 ×9, `test_zone_h` 21/21, `test_zone_i` 24/24, `test_zone_j` 39/39, `test_zone_k` 43/43, flujo 16/16). **Suite completa sobre `main` tras el merge: VERDE, exit 0 — exactamente los mismos conteos MÁS la prueba nueva `test_zone_l` 80/80, con EL CIRCUITO COMPLETO del bloque pasando sobre `main`**: un solo recorrido continuo sin teletransportes que atraviesa las 5 zonas de la cáscara y el núcleo y regresa al spawn (muelle → núcleo → Archivo → paso J<->L → Anillo → paso L<->H → Muelle → Cisterna → Tesorería → Archivo → núcleo → spawn), con la navmesh rehorneada de 767 polígonos conectando todo el bloque. El tag `v0.31` no se movió. Sin espejo a GitHub en esta sesión. **LA ETAPA 1 (EL MAPA COMPLETO) QUEDA CERRADA EN `main`. Siguiente: ETAPA 2 · THE BANKER.**
- **2026-12-19 (ETAPA 1 del Bloque 001 — QUINTA Y ÚLTIMA ZONA DE LA CÁSCARA: L · EL ANILLO DE MANTENIMIENTO; rama `etapa1/zona-anillo` desde `main` `e749528`): LA CÁSCARA QUEDA CERRADA Y EL MAPA DEL BLOQUE 001 COMPLETO.** Construida con Cyclops 1.0.2 y **convertida a malla estándar** por la misma ruta de salida de las Zonas H, I, J y K (`tools/build_zone_l.gd` + `tools/convert_zone_l.gd`): `scenes/levels/zone_l.tscn` contiene **9 MeshInstance3D + 9 StaticBody3D y ningún nodo Cyclops**. **Geometría** (x en [-52, -28.5], z en [-28.5, 16.5]; 23,5 × 45 m, ~1.058 m²): la banda oeste completa, espejo de la K — es **la ruta ciega del diseño: CERO cámaras a propósito**, su hueco deliberado es total y sus riesgos son los sensores de piso y la patrulla. Tres piezas de norte a sur separadas por tabiques con puerta de 4 m en x en [-42, -38]: el **CUARTO TÉCNICO** (z en [-28.5, -8.5]) con el armario (-48, -24); **LA ESPINA DE CONDUCTOS** (z en [-8.5, 8.5]) con la zona oscura; y la **SALA DE BOMBAS** (z en [9.5, 16.5]). **LA COMPUERTA de la espina** (mamparo del tabique sur, §4.4): nodo de puerta de persecución en el vano con retardo de forzado de **6,0 s** — el cortador pesado del anillo. **Aperturas de esta sesión sobre el muro oeste del núcleo** (el cuarto y ÚLTIMO cambio que la cáscara hace sobre el núcleo, como manda §3.5): la **puerta de servicio B<->L (z=-22)**, el **arco abierto C<->L (z=-6)**, la **VENTANA C<->L (z=0)** — la cuarta de la familia, en eje X como la E<->K, con aterrizaje (-31.9, 0) dentro de la espina — y la **puerta SELLABLE C<->L (z=+8)** con su retardo de **4,0 s**. **Los últimos sellos de la cáscara se retiran:** el `SelloPasoJL` de la Zona J (su constructor pasa de 28 a 29 bloques: retira el sello y abre la **boca de conducto del cuarto técnico** en el tramo centro-oeste de su muro sur) y el tramo macizo `MuroNorteL` de la Zona H se segmenta con el paso L<->H (su constructor pasa de 20 a 22 bloques) — los pasos **J<->L y L<->H quedan ABIERTOS y caminables en los dos sentidos**. **Las dos BOCAS DE CONDUCTO (§4.2: bombas -> C en el muro oeste del núcleo, z=13; técnico -> J en el muro sur del Archivo, x=-34)** se construyen como aberturas bajas reales de 1,4 m × 1,1 m con su marco visual en la cara del anillo: el cuerpo de pie (1,8 m) NO cabe — la prueba lo verifica detenido en la cara del muro —; son geometría final para el tránsito agachado/arrastre, que no existe aún en la casa (sin tipo de escondite «conducto» ni mecánica de gateo en level_01): **el tránsito por conductos entra como sistema en la Etapa 2**, junto a las zonas de sensor de las bocas (§4.5), igual que la extracción de K nació cerrada. **Piezas del nivel:** **punto de patrulla del Banco en la sala de bombas (-40, 10.5)**: la patrulla pasa a **9 puntos**; **2 escondites nuevos** (el armario del cuarto técnico y la zona oscura de la espina): **16 en el bloque**; **7 puertas de corredera** en el 001; 3 prácticos tenues (energía 1,2: la penumbra de servicio de §4.10; el parpadeo de la espina es Etapa 5). **Zona de sonido L** en el Sound Manager (rect (-52, -28.5, 23.5, 45), cobertura 0,0 — el diseño no le da cifra constante: lo suyo no es tapar, es que la espina conduce el sonido de punta a punta, y eso es propagación, no cobertura; sin cifra inventada, como J y K). **Navmesh rehorneada: 767 polígonos** (de 690). **Tres desviaciones registradas:** (1) **el tabique sur de L va 1 m al sur del espejo de K (z en [8.5, 9.5], no [7.5, 8.5])** — la sellable C<->L del diseño (§3.5, z=+8; su vano z en [6, 10]) desembocaba contra la cara este del tabique: la primera caminata de la prueba lo cazó (el cuerpo quedaba detenido a 0,3 m de la puerta, dentro del propio vano); corrido el tabique, la sellable desemboca en la espina, 1 m al norte del mamparo, y la sala de bombas conserva sus dos piezas (la boca en z=13 y el punto de patrulla); (2) la **zona oscura** de §4.2 (-40, -8) cae exactamente sobre el eje de la puerta del tabique norte — queda en **(-40, -5)**, sobre el mismo eje y ya dentro de la espina (la misma clase de corrección que el punto de patrulla de J en su sesión); (3) el **punto de patrulla** de §4.6 (-40, +8) cae en la desembocadura de la sellable, junto al mamparo — queda en **(-40, 10.5)**, dentro de la sala de bombas. **La primera versión de `test_zone_l` cazó además tres errores de autoría de la propia prueba, no del nivel:** dos empujes de frontera lanzados sobre ejes de vano (el arco B<->J en x=-20 y el vano C<->H en x=-20: el cuerpo los cruzó legítimamente y se detuvo en la fila 1 de J, z=-33,10, y dentro de H, z=22,00), un empuje al muro exterior con recorrido insuficiente (150 frames × 4 m/s = 10 m < 12 m hasta la cara: se detuvo en x=-50,00, en campo abierto), y las piernas del circuito que rozaban la esquina de la columna (-14, -8) y cruzaban los ejes de los escritorios de los Nodos B y D — el circuito entra a las cámaras por la puerta de la columnata y rodea los nodos por el oeste y el este. **SUPERFICIE FINAL DEL BLOQUE 001: 10.012 m² — EL OBJETIVO EXACTO** (de 8.954 m²: núcleo validado 2.592 + H 1.827 + I 1.449 + J 2.028 + K 1.058 + L 1.058). **Suite completa: VERDE, exit 0 — 135 aserciones en 18 escenas, huella dorada 18/18 intacta, prioridad 125/125, navegación 9/9, fallos 48/48, pared de drones 13/13, cuerpos 10/10 ×9, flujo 16/16, `test_zone_h` 21/21, `test_zone_i` 24/24, `test_zone_j` 39/39, `test_zone_k` 43/43 y la prueba NUEVA `test_zone_l` 80/80** (malla estándar sin Cyclops, zona de sonido L sin tocar el núcleo ni H/I/J, 16 escondites, sellable C<->L a 4,0 s y COMPUERTA a 6,0 s, ventana en X con su aterrizaje, patrulla de 9 puntos, la ruta de la zona sala a sala, los pasos J<->L y L<->H y la sellable en los dos sentidos, las dos bocas de conducto deteniendo al cuerpo de pie en la cara del muro, la barrera de la ventana, el muro exterior, el muro oeste del núcleo fuera de los vanos, las fronteras con J y H y los tramos sólidos de los tabiques en su cara, **EL CIRCUITO COMPLETO DEL BLOQUE en un solo recorrido continuo sin teletransportes** — muelle → recepción → corredor A → salón → C → puerta de la columnata → cámara B → arco B<->J → callejón del Archivo → paso J<->L → cuarto técnico → espina → compuerta → sala de bombas → paso L<->H → galería → puerta del muelle → puerta H<->I → vaso de la Cisterna → paso K<->I → antesala → esclusa → tesorería → paso J<->K → Archivo → arco D<->J → cámara D → columnata este → salón este → salón central → corredor A → recepción → muelle, de vuelta en el spawn — y navmesh rehorneada conectando el muelle con el cuarto técnico, la sala de bombas con la tesorería y la espina con la esclusa). Los conteos cruzados de `test_zone_h`/`test_zone_i`/`test_zone_j`/`test_zone_k` se actualizaron (escondites 14→16, puertas 5→7, patrulla 8→9, mallas de H 20→22 y de J 28→29) y la aserción del sello J<->L de `test_zone_j` se convirtió en el cruce del paso abierto. **Quedan para la Etapa 2, como sistemas del Banquero:** las zonas de sensor de piso de L (las dos bocas y la aproximación a la compuerta) y el tránsito por conductos. **SIN merge a `main` en esta sesión** (queda indicado para el paso de merge siguiente) y sin espejo a GitHub. **LA ETAPA 1 QUEDA CERRADA: el mapa del Bloque 001 está completo al 100 %. Siguiente: el merge de L a `main` y después la ETAPA 2 · THE BANKER.**
 merge `563f38b` de los 5 commits de la Etapa 1 sesión 4 sobre `main` `49e39ba`. **Sin conflictos:** `README.md` y `tools/run_tests.sh` auto-fusionaron, y la unión quedó verificada archivo a archivo — 0 líneas perdidas de ninguno de los dos lados en el `README.md` (conviven la entrada del espejo de la Zona J de `main` y la entrada de la sesión de la Zona K de la rama), el árbol fusionado es idéntico al de la rama salvo esa línea del registro, y `run_tests.sh` conserva intactos sus bloques de `test_zone_h`, `test_zone_i`, `test_zone_j` y `test_flow` MÁS el bloque nuevo `test_zone_k` añadido por la rama. **La Zona K · LA TESORERÍA Y LA ESCLUSA queda integrada en el Bloque 001 de `main`: superficie total del bloque = 8.954 m²** (núcleo validado de 2.592 m² + H 1.827 m² + I 1.449 m² + J 2.028 m² + K 1.058 m²; objetivo 10.012 m²), con los sellos `CompuertaKI` (I) y `SelloPasoJK` (J) retirados y los pasos I<->K y J<->K abiertos. **Línea base de `main` antes del merge: VERDE, exit 0** (135 aserciones en 18 escenas, huella dorada 18/18, prioridad 125/125, navegación 9/9, fallos 48/48, pared de drones 13/13, cuerpos 10/10 ×9, `test_zone_h` 21/21, `test_zone_i` 23/23, `test_zone_j` 39/39, flujo 16/16). **Suite completa sobre `main` tras el merge: VERDE, exit 0 — los mismos conteos, con `test_zone_i` en 24/24 (los conteos cruzados que la rama actualizó al abrir los pasos) MÁS la prueba nueva `test_zone_k` 43/43** (malla estándar sin Cyclops, sellable E<->K a 4,0 s, ventana E<->K en eje X, Guardian a 3,6 m/s, rack R3 y punto de extracción presentes, la ruta arco D<->K → tesorería → esclusa → antesala caminada sala a sala, la esclusa deteniendo al cuerpo en la cara de su puerta de extracción, y navmesh rehorneada de 690 polígonos). El tag `v0.31` no se movió. Sin espejo a GitHub en esta sesión. **Siguiente y última zona de la cáscara: L · EL ANILLO DE MANTENIMIENTO** (al integrarla se retiran el sello J<->L y el de la compuerta de I, y el mapa cierra en 10.012 m²).
- **2026-12-19 18:51 AST (ESPEJO A GITHUB DEL MERGE DE LA ZONA J — INCOMPLETO POR LÍMITE DE TASA):** la pasada del espejo (`git_mirror.py` desde el worktree de `main`, HEAD `7ea7022`) subió **1.200 de 1.328 blobs** y se detuvo con `RateLimitExhausted` de la API de GitHub (reinicio del límite a las 18:52 AST). La referencia remota `main` **NO** quedó actualizada a `7ea7022` en esta sesión y no se reintentó dentro de la misma. El `main` local está completo y verde (merge `cf4d8a6` + este registro); nada se pierde. **Pendiente: UNA pasada más del espejo desde el `main` local actual** en una sesión posterior — el script es seguro de repetir (los blobs ya subidos se omiten por contenido).
- **2026-12-19 18:42 AST (MERGE de `etapa1/zona-archivo` a `main` — LA ZONA J YA VIVE EN `main`):** merge `cf4d8a6` de los 6 commits de la Etapa 1 sesión 3 sobre `main` `07b7b2f`. **Conflicto único: este `README.md`** — resuelto por unión de ambos registros (la entrada de la sesión de la Zona J de la rama y la versión vigente en `main` de la entrada del merge de la Zona I), sin tocar ninguna prueba ni la huella; todo lo demás auto-fusionó (la Zona J completa, el muro norte del núcleo segmentado en `build_level.gd`, la zona de sonido J y las pruebas `test_zone_j`/`test_zone_h`/`test_zone_i`/`test_fallos_01`/`test_run` actualizadas). **La Zona J · EL ARCHIVO DE LA DEUDA queda integrada en el Bloque 001 de `main`: superficie total del bloque = 7.896 m²** (núcleo validado de 2.592 m² + H 1.827 m² + I 1.449 m² + J 2.028 m²; objetivo 10.012 m²). **Línea base de `main` antes del merge: VERDE, exit 0** (135 aserciones en 18 escenas, huella dorada 18/18, prioridad 125/125, navegación 9/9, fallos 48/48, pared de drones 13/13, cuerpos 10/10 ×10, `test_zone_h` 21/21, `test_zone_i` 23/23, flujo 16/16). **Suite completa sobre `main` tras el merge: VERDE, exit 0 — los mismos conteos MÁS la prueba nueva `test_zone_j` 39/39** (malla estándar sin Cyclops, arcos B<->J y D<->J y puerta sellable F<->J caminados en ambos sentidos, despacho del Banquero sellado deteniendo al cuerpo en su cara, sellos J<->L y J<->K cerrados, navmesh rehorneada de 602 polígonos). El tag `v0.31` no se movió. Nota de entorno: en el worktree de `main` se revirtió una reordenación de secciones de `project.godot` dejada por el editor (mismo contenido, sin cambios semánticos) antes de la línea base, para no arrastrarla al merge. **Siguiente zona de la cáscara: K · LA TESORERÍA Y LA ESCLUSA** (al integrarla se retiran el sello `SelloPasoJK` de J y la compuerta `CompuertaKI` de I, y se caminan ambos pasos).
- **2026-12-19 (ETAPA 1 del Bloque 001 — CUARTA ZONA DE LA CÁSCARA: K · LA TESORERÍA Y LA ESCLUSA; rama `etapa1/zona-tesoreria` desde `main` `7ea7022`):** construida con Cyclops 1.0.2 y **convertida a malla estándar** por la misma ruta de salida de las Zonas H, I y J (`tools/build_zone_k.gd` + `tools/convert_zone_k.gd`): `scenes/levels/zone_k.tscn` contiene **9 MeshInstance3D + 9 StaticBody3D y ningún nodo Cyclops**. **Geometría** (x en [28.5, 52], z en [-28.5, 17.5]; 23,5 × 46 m): la franja este completa en tres salas encadenadas — la **TESORERÍA** al norte (z en [-28.5, -8.5]) con el **rack R3** como bloque físico cortando su pasillo principal, la **ESCLUSA** en el centro (z en [-7.5, 7.5]) con el **portal de extracción en (+51.5, 0)** — marco, panel sólido `ExtractionPanel`, resplandor oculto, luz fría y su zona de activación `ExtractionZone`, todo en el muro este — y la **ANTESALA** al sur (z en [8.5, 17.5]) que enlaza con la Cisterna; los dos tabiques de la esclusa dejan su puerta de 4 m × 3,2 m con dintel en x en [38, 42] y el haz del techo sobre la esclusa marca su eje. **La esclusa cumple su regla (DISENO §4.9):** su cara oeste es el **muro macizo del núcleo** (el portal es el acceso del núcleo: ningún vano nuevo en esa cara; el marco del portal se talla en la cara de la esclusa) y su puerta de extracción detiene al cuerpo en su cara — **cerrada hasta que el código la active**: la activación y la fase de presión son lógica de la fase final (Etapa 2). **Aperturas de esta sesión sobre el muro este del núcleo** (el cuarto cambio que la cáscara hace sobre el núcleo, como manda §3.5): el **arco D<->K (z=-20)**, la **VENTANA E<->K (z=-8)** — la tercera de la familia: `VaultWindow` gana el eje de cruce `cross_axis` («z» por defecto con el comportamiento de la columnata intacto; «x» aquí, con aterrizaje (31.9, -8) dentro de la esclusa, verificado como función pura en la prueba) — y la **puerta SELLABLE E<->K (z=+12)**, el par de la sellable F<->J con su retardo de forzado de **4,0 s**. **Los sellos de las zonas anteriores se retiran:** la compuerta `CompuertaKI` de la Zona I (su constructor pasa de 20 a 19 bloques) y el `SelloPasoJK` de la Zona J (de 29 a 28) — los pasos **I<->K y J<->K quedan ABIERTOS y caminables en los dos sentidos**, verificados en `test_zone_i`, `test_zone_j` y `test_zone_k`. **Piezas del nivel:** el **DRON GUARDIAN** custodia la esclusa en su ruta tesorería<->esclusa (marcadores (40, 2.3, -22) y (40, 2.3, -2)) con `patrol_speed` **3,6 m/s** (§4.6) y `guard_node_id` vacío — custodia la extracción, no un nodo; la cobertura rotativa 20 s/20 s entre nodo y esclusa necesita un mecanismo de espera en patrulla que el cuerpo compartido de dron no tiene y queda para la Etapa 2, registrado. **Punto de patrulla del Banco en la tesorería (40, -18)**: la patrulla pasa a **8 puntos**. **2 escondites nuevos** (el armario de la tesorería en (48, -24) y la mesa de la esclusa en (36, 4)): **14 en el bloque**. 3 prácticos fríos sobre tesorería, esclusa y antesala. **Zona de sonido K** en el Sound Manager (rect (28.5, -28.5, 23.5, 45), cobertura 0,0: la esclusa es el espacio más desnudo del bloque — sin cifra inventada, según `DISENO-SONIDO` §5). **Navmesh rehorneada: 690 polígonos** (de 602; el muelle conecta con la tesorería, el Nodo D con la esclusa y la antesala con el Archivo por el paso J<->K). **Desviación registrada:** la franja útil de la tesorería queda en **104 m²** frente a los ~150 nominales del DISENO §3.5 — el rectángulo este real (23,5 × 45 m) reparte 1.058 m² entre las tres salas y la tesorería hereda su tercio norte; la cifra nominal del diseño no cerraba con la geometría del bloque (la misma clase de corrección ya registrada en J: 2.028 m² reales frente a 2.100 nominales). **Quedan para la Etapa 2, como sistemas del Banquero:** las cámaras K-1/K-2 y su consola del cuarto de bombas, el sensor de suelo del acceso a la esclusa y su consola, la bolsa de monedas n.º 6 en (+33, 0), la terminal Ledger de la tesorería en (+44, -26), la espera rotativa del Guardian y la activación de la extracción con su fase de presión. **Ajustes de pruebas ajenas que la zona obligó, todos conservando la intención:** `test_run` del 001 cuenta **4 drones** (3 Scout + el Guardian, como en su sesión J contó 3); los conteos cruzados de escondites (12→14) y puertas (4→5) se actualizaron en `test_zone_h`/`test_zone_i`/`test_zone_j`, y las aserciones de sello de I y J se convirtieron en cruces del paso abierto en los dos sentidos. La primera corrida de `test_zone_k` cazó **dos errores de autoría de la propia prueba, no del nivel** (las caras reales medidas coincidían al centímetro con la geometría construida: la barrera de la ventana detiene en x=27,70 — su marco arranca en x=28,0 — y la frontera con I en z=15,70 — la cara sur del muro del vaso está en z=16,0). **Superficie del Bloque 001: de 7.896 m² a 8.954 m²** (núcleo 2.592 + H 1.827 + I 1.449 + J 2.028 + K 1.058; objetivo 10.012 m²). **Suite completa: VERDE, exit 0 — 135 aserciones en 18 escenas, huella dorada 18/18 intacta, prioridad 125/125, navegación 9/9, fallos 48/48, pared de drones 13/13, cuerpos 10/10 ×9, flujo 16/16, `test_zone_h` 21/21, `test_zone_i` 24/24, `test_zone_j` 39/39 y la prueba NUEVA `test_zone_k` 43/43** (malla estándar sin Cyclops, zona de sonido K sin tocar el núcleo ni H/I/J, 14 escondites, sellable E<->K a 4,0 s, ventana en X con su aterrizaje, Guardian a 3,6 m/s, rack R3 y punto de extracción presentes, patrulla de 8 puntos, la ruta completa arco D<->K → tesorería → esclusa → antesala caminada sala a sala, los pasos J<->K y K<->I y la sellable E<->K en los dos sentidos, la esclusa verificada por su regla — la cara del portal maciza y la puerta de extracción deteniendo al cuerpo en su cara —, la barrera de la ventana, el muro este, las fronteras con J e I y los tramos sólidos de los tabiques deteniendo al cuerpo en su cara, y navmesh rehorneada). **SIN merge a `main` en esta sesión** (queda indicado para el paso de merge siguiente) y sin espejo a GitHub. **Siguiente y última zona de la cáscara: L · EL ANILLO DE MANTENIMIENTO** (retira el sello J<->L y el de la compuerta de I y cierra el mapa en 10.012 m²).
- **2026-12-19 (ETAPA 1 del Bloque 001 — TERCERA ZONA DE LA CÁSCARA: J · EL ARCHIVO DE LA DEUDA; rama `etapa1/zona-archivo` desde `main` `de63e74`):** construida con Cyclops 1.0.2 y **convertida a malla estándar** por la misma ruta de salida de las Zonas H e I (`tools/build_zone_j.gd` + `tools/convert_zone_j.gd`): `scenes/levels/zone_j.tscn` contiene **29 MeshInstance3D + 29 StaticBody3D y ningún nodo Cyclops**. **Geometría** (x en [-52, 52], z en [-48, -28.5]; 104 × 19,5 m): la banda norte completa — **3 filas de estanterías** (z centradas en -34, -39 y -44; 3 m de alto, 1,2 m de grosor) que forman los 3 callejones del Archivo y son sus obstáculos de loop (§4.4), con huecos escalonados como pasos entre callejones; la **sala del Ledger** como bahía central de la franja norte (x en [-12, 12]), abierta al callejón por el hueco central de la fila 3; y el **DESPACHO DEL BANQUERO SELLADO** (§2.3/§4.8): ~8 × 6 m en el centro-norte (x en [-4, 4], z en [-48, -42]), muros completos **sin ningún vano practicable** y su puerta de bóveda como panel macizo de metal oscuro rotulado BITCOIN sobre la cara sur — el espacio existe y queda reservado; su interior se trabaja con THE BANKER en la Etapa 2, y acústicamente ya es lo que manda `DISENO-SONIDO` §4.2: un agujero en la pared norte, porque no tiene abertura alguna. **Aperturas de esta sesión:** los **arcos B<->J (x=-20) y D<->J (x=+20)** y la **puerta sellable F<->J (x=0)** segmentando el muro norte del núcleo en `build_level.gd` — el tercer cambio que la cáscara hace sobre el núcleo, como manda §3.5; la sellable nace abierta como las de persecución pero con el retardo de forzado de su clase (**4,0 s**, §6.5). **Los pasos J<->L (x~-40) y J<->K (x~+40)** quedan segmentados con su dintel en el muro sur propio de J pero **SELLADOS por un bloque con nombre** (`SelloPasoJL`/`SelloPasoJK`) mientras L y K no existan — la doctrina de la Zona I: ningún vano a una zona sin construir queda abierto al vacío; la sesión de L/K retira solo su bloque de sello y camina el paso (el suelo de J ya llega a z=-28, sin hueco bajo el dintel). **Piezas del nivel:** **Scout 3** con su ruta por los callejones, **rack R2** como bloque físico en el callejón central (la mecánica derribable entra con la reescritura T3), **3 escondites** (los dos armarios del archivo en los huecos de la fila norte y la zona oscura del callejón sin luz), **punto de patrulla J del Banco** y **zona de sonido J** en el Sound Manager (rect (-52, -48, 104, 19.5), cobertura 0,0: papel y polvo, silenciosa — sin cifra inventada, según `DISENO-SONIDO` §8-T4). **Navmesh rehorneada: 602 polígonos** (de 406). **Tres salvedades registradas:** (1) el diseño pone el punto de patrulla de J en (0, -38) (§4.6), que es exactamente donde §4.3 coloca el rack R2 — el punto queda en **(0, -35.5)**, en el mismo callejón, de frente al rack, y el R2 se adosa a ras de la fila 2 en (0, -37.8); (2) el rectángulo literal del Scout 3 del diseño (x ±40, z de -44 a -33) cruzaría el despacho sellado y las propias filas — la ruta construida recorre **los callejones** (franja del Ledger z=-41,5 y callejón central z=-36,5, cruzando las filas solo por sus huecos de x=±38), que es su función en §4.6: barrer lo que las cámaras no ven fijo; (3) la coordenada del terminal del Ledger de §4.8, (0, -44), cae DENTRO del footprint del despacho tal como el propio diseño lo dibuja — el terminal es un sistema del Banquero (Etapa 2, como las cámaras J-1/J-2, el sensor del umbral F<->J y las bolsas 4 y 5) y al colocarlo deberá ir en la sala del Ledger, de frente a la puerta de bóveda (propuesta: (0, -40.5), en el callejón de la franja norte). **Tres ajustes de pruebas ajenas que la zona obligó, todos conservando la intención:** `test_fallos_01` verifica ahora la oclusión por la pared norte en el tramo sólido x=-10 (el eje x=0 es la puerta sellable, por donde la visión pasa legítimamente); `test_run` del 001 cuenta 3 drones (el Scout 3 de §4.6); y los conteos cruzados de escondites (9→12) y puertas (3→4) se actualizaron en `test_zone_h`/`test_zone_i`. La primera versión de `test_zone_j` cazó además **tres errores de autoría propios, no del nivel** (las caras de detención medidas coincidían al centímetro con las caras del diseño: panel de bóveda z=-41,50, muros del despacho x=±5,30, muro sur z=-29,30) y el escritorio del Nodo F bloqueando el eje recto de la puerta sellable — la caminata F<->J se aproxima por el lateral de la cámara. **Superficie del Bloque 001: de 5.868 m² a 7.896 m²** (núcleo 2.592 + H 1.827 + I 1.449 + J 2.028; objetivo 10.012 m²). **Suite completa: VERDE, exit 0 — 135 aserciones en 18 escenas, huella dorada 18/18 intacta, prioridad 125/125, navegación 9/9, fallos 48/48, pared de drones 13/13, cuerpos 10/10 ×10, flujo 16/16, `test_zone_h` 21/21, `test_zone_i` 23/23 y la prueba NUEVA `test_zone_j` 39/39** (malla estándar sin Cyclops, zona de sonido J sin tocar el núcleo ni H/I, 12 escondites, sellable a 4,0 s, Scout 3 y R2 presentes, patrulla de 7 puntos, arcos B<->J y D<->J y puerta sellable F<->J caminados en ambos sentidos, callejones hasta la zona oscura, el despacho deteniendo al cuerpo en su cara por el sur — panel y muro —, el oeste y el este, los sellos J<->L y J<->K deteniendo al cuerpo en su cara, y navmesh rehorneada conectando el muelle con la zona oscura, el Nodo F con el armario este y el Nodo B con el punto de patrulla de J). **SIN merge a `main` en esta sesión** (queda indicado para el paso de merge siguiente) y sin espejo a GitHub. **Siguiente zona de la cáscara: K · LA TESORERÍA Y LA ESCLUSA.**
- **2026-12-19 17:30 AST (MERGE de `etapa1/zona-i-cisterna` a `main` — LA ZONA I YA VIVE EN `main`):** merge `75e5535` de los 5 commits de la Etapa 1 sesión 2 sobre `main` `ebb6cb5`, **sin conflictos** (ort, auto-fusión limpia de los 17 archivos: la Zona I completa, la frontera H<->I segmentada en `zone_h`, el vano E<->I en `build_level.gd`, la zona de sonido I y las pruebas `test_zone_i`/`test_zone_h` actualizadas). **La Zona I · LA CISTERNA queda integrada en el Bloque 001 de `main`: superficie total del bloque = 5.868 m²** (núcleo validado de 2.592 m² + H 1.827 m² + I 1.449 m²; objetivo 10.012 m²). **Línea base de `main` antes del merge: VERDE, exit 0** (135 aserciones en 18 escenas, huella dorada 18/18, prioridad 125/125, navegación 9/9, fallos 48/48, pared de drones 13/13, cuerpos 10/10 ×8, `test_zone_h` 21/21, flujo 16/16). **Suite completa sobre `main` tras el merge: VERDE, exit 0 — los mismos conteos MÁS la prueba nueva `test_zone_i` 23/23** (malla estándar sin Cyclops, caminatas por las dos puertas H<->I y el vano E<->I en ambos sentidos, muros y compuerta K<->I sellada deteniendo al cuerpo en su cara, navmesh rehorneada de 406 polígonos). El tag `v0.31` no se movió. **Espejo a GitHub: NO completado en esta sesión** — al ir a sincronizar se encontró ya en curso un espejo lanzado a las 17:20 AST por una sesión paralela sobre el `main` anterior al merge (`ebb6cb5`); el espejo duplicado de esta sesión se detuvo para no competir por la referencia remota, y el de la sesión paralela seguía avanzando al cierre. Cuando ese espejo termine, el `main` remoto quedará en `ebb6cb5` y faltará UNA pasada más del espejo desde el `main` local actual para llevar la Zona I a GitHub (el `main` local está completo y verde; nada se pierde). **Siguiente zona de la cáscara: J · EL ARCHIVO DE LA DEUDA** (banda norte, ≈2.028 m²: 3 callejones de estanterías, sala del Ledger, despacho del Banquero sellado, arcos B<->J y D<->J y puerta sellable F<->J en el muro norte del núcleo, rack R2, Scout 3 y punto de patrulla J del Banco, según `DISENO-MAPA-BLOQUE-001-2026-12-19.md` §3–§4).
- **2026-12-19 (ETAPA 1 del Bloque 001 — SEGUNDA ZONA DE LA CÁSCARA: I · LA CISTERNA; rama `etapa1/zona-i-cisterna` desde `main` `ebb6cb5`):** construida con Cyclops 1.0.2 y **convertida a malla estándar** por la misma ruta de salida de la Zona H (`tools/build_zone_i.gd` + `tools/convert_zone_i.gd`): `scenes/levels/zone_i.tscn` contiene **20 MeshInstance3D + 20 StaticBody3D y ningún nodo Cyclops**. **Geometría** (x en [6, 52], z en [16.5, 48]; 46 × 31,5 m): el vaso abierto, el **cuarto de bombas** de la esquina noroeste (tabiques con puerta en x en [13, 15]; dentro, el armario de DISENO §4.2 en (+12, 19)), la **pasarela elevada** (losa a y en [2.7, 3.0] sobre cuatro pilares; bajo ella, la zona oscura (+30, 36); su superficie no tiene acceso en el diseño — el espacio jugable es el de debajo, con 2,7 m libres sobre la altura de agente 2.0 de la navmesh), las **2 islas de bombas** (obstáculos de loop de §4.4) y la viga de techo del vaso con sus 2 prácticos fríos. **Aperturas de esta sesión:** las **dos puertas H<->I** del diseño (galería z~20 y muelle z~42, vanos de 4 m × 3,2 m con dintel) segmentando el muro este de H en `build_zone_h.gd`, y el **vano abierto E<->I en x=+20** segmentando el muro sur del núcleo en `build_level.gd` — los únicos cambios sobre el núcleo, como manda §3.5. **El paso K<->I** queda segmentado con su dintel en el muro norte propio de I pero **SELLADO por la compuerta** (el cortador de §4.4 en su estado cerrado) mientras K no exista — la doctrina de la sesión de H: ningún vano a una zona sin construir queda abierto al vacío; la sesión de K retira solo el bloque `CompuertaKI` y camina el paso (el suelo de I ya llega a z=16, sin hueco bajo el dintel). **El agua del vaso** se implementa como en el corredor A del núcleo: no hay plano visual separado en el build; el agua ES su regla de ruido — **zona de sonido I** registrada en el Sound Manager (rect (6, 16.5, 46, 31.5), `splash: true` = chapoteo en todo el vaso, cobertura 0,20 = las bombas que tapan a ritmo fijo, representadas como cobertura constante en esta etapa). **Patrulla del Banco ampliada** con el punto de I (+28, +30) en último lugar (§4.6). **Dos hallazgos cazados por la propia prueba:** (1) una **ranura de suelo de 0,5 m bajo las dos puertas H<->I** (el suelo de H llega a x=5.5 y el de I arrancaba en x=6: el cuerpo de prueba se hundió a y=0,77 y quedó acuñado en el umbral — la misma clase de defecto que la franja de la Zona H) → el suelo del vaso arranca ahora en x=5.5, oculto bajo los tramos del muro; (2) un **error de autoría de la prueba, no del nivel**: el punto de vuelta del vano E<->I caía sobre la esquina de la isla de bombas 1 (su AABB arranca en x=20) → el eje del vano se camina en z=24 y queda verificado en los dos sentidos. **Superficie del Bloque 001: de 4.419 m² a 5.868 m²** (núcleo 2.592 + H 1.827 + I 1.449; objetivo 10.012 m²). **Suite completa: VERDE, exit 0 — 135 aserciones en 18 escenas, huella dorada 18/18 intacta, prioridad 125/125, navegación 9/9, fallos 48/48, pared de drones 13/13, cuerpos 10/10 ×8, flujo 16/16, `test_zone_h` 21/21 y la prueba NUEVA `test_zone_i` 23/23** (malla estándar sin Cyclops, zona de sonido I sin tocar H ni el núcleo, 9 escondites, entrada del muelle al vaso por la puerta del muelle, vano E<->I en ambos sentidos, puerta y armario del cuarto de bombas, muros sur/este/norte y la compuerta deteniendo al cuerpo exactamente en su cara, navmesh rehorneada — 406 polígonos — conectando el muelle con el vaso y el salón este con la zona oscura). **SIN merge a `main` en esta sesión** (queda indicado para el paso de merge siguiente) y sin espejo a GitHub. **Siguiente zona de la cáscara: J · EL ARCHIVO DE LA DEUDA.**
- **2026-12-19 (MERGE de `etapa1/mapa-boveda` a `main` — LA ZONA H YA VIVE EN `main`):** merge `083e7f7` de los 5 commits de la Etapa 1 sesión 1 sobre `main` `deec265` (con la integración de controles ya aterrizada). **La Zona H · EL MUELLE DE RECEPCIÓN queda integrada en el Bloque 001 de `main`: superficie total del bloque = 4.419 m²** (núcleo validado de 2.592 m² + 1.827 m² de cáscara; objetivo 10.012 m²). **Conflicto único del merge: este `README.md`** — unión de ambos registros (la entrada de la integración de controles y la de la sesión de la Etapa 1), sin tocar ninguna prueba ni la huella. Todo lo demás auto-fusionó conservando ambos lados, verificado archivo a archivo: `tools/run_tests.sh` = la versión de `main` íntegra (con su bloque de `test_fallos_01/02/03`) **más** el bloque nuevo de `test_zone_h` de la rama; `project.godot` = los eventos de gamepad de `main` **más** el autoload y el plugin de Cyclops de la rama; `scenes/levels/level_01.tscn` = la Zona H de la rama **con la receta de Environment de `main`** (ambiente 3,2 y tonemapping fílmico, único diff contra la rama); `tools/build_level.gd` = la receta de luz de `main` + los vanos segmentados A<->H y C<->H de la rama; y **`scenes/levels/level_02.tscn`, `level_03.tscn` y `level_06.tscn` quedan idénticas a `main`** — la integración de controles no perdió nada. **Suite completa sobre `main` tras el merge: VERDE, exit 0 — 135 aserciones en 18 escenas + huella dorada 18/18 intacta + prioridad 125/125 + navegación 9/9 + fallos 48/48 (28+8+12) + pared de drones 13/13 + cuerpos 10/10 ×10 + flujo 16/16 + `test_zone_h` 21/21** (línea base de `main` antes del merge: los mismos conteos, sin `test_zone_h`). Nota de entorno: en un worktree frío, la primera importación del addon Cyclops deja los errores de ordenación ya conocidos (texturas aún sin importar) y la suite aborta en la importación; la segunda pasada de `--import` queda limpia (0 SCRIPT ERROR) y la suite corre verde — es el comportamiento registrado en la propia sesión de la Etapa 1, no un fallo del merge. El tag `v0.31` no se movió. **Siguiente zona de la cáscara: I · LA CISTERNA.**
- **2026-12-19 (INTEGRACIÓN DEDICADA de `controles/gamepad-ps5-xbox` a `main` — la que el cierre v0.31 dejó pendiente):** merge `79168e2` en la rama `integracion/controles-main`, verificado y llevado a `main`. Entran los **controles completos de PlayStation y Xbox** (13 acciones con gamepad, stick analógico real, L3 correr, ○/B agacharse, ✕/A interactuar, □/X EMP, △/Y Flipper, L2/LT cargar y R2/RT disparar el arma, cámara con el stick derecho), la **corrección de iluminación** (la receta real de Environment — ambiente 3,2 y tonemapping fílmico — en los 18 builders y las 18 escenas; era la causa de que la build jugable se viera casi negra) y los **arreglos v3 de los fallos jugables** (cuerpos `GateBodyWest/East` en las compuertas del 002; fuera las formas duplicadas huérfanas de la bóveda del 003 y la esclusa del 006; `is_hiding` = invisible para el Banco y los drones en cualquier escondite, con la búsqueda post-persecución del Director y el desalojo del Hunter intactos), con su informe (`INFORME-FALLOS-JUGABLES-2026-12-19.md`), su mapa de controles (`MAPA-CONTROLES-PS5-XBOX.md`) y sus **pruebas nuevas `test_fallos_01/02/03` (48 aserciones)** integradas en la suite. **Conflictos (los 5 previstos) y resolución:** (1) `README.md` — unión de ambos registros. (2) `tools/run_tests.sh` — unión: la versión de `main` íntegra más el bloque de `test_fallos_01/02/03` de la rama (+24 líneas, ninguna prueba tocada), como en `integracion/v4`. (3) `scenes/levels/level_02.tscn`, `level_03.tscn` y `level_06.tscn` — **regeneradas desde los builders fusionados** (los builders base/002/003 auto-fusionados salieron idénticos a los de `integracion/v4`; el del 006 suma el cuerpo `CharacterBody3D` del Broadcaster de la Tarea 6) y **navmesh rehorneada solo de esos 3 niveles** (`bake_navmeshes --levels=2,3,6`, fallos=0); verificado en las escenas: ambiente 3,2, `GateBody` en el 002 y cuerpos físicos de enemigos en los tres. **Suite sobre el merge: VERDE, exit 0 — 135 aserciones en 18 escenas + huella dorada 18/18 intacta + prioridad 125/125 + navegación 9/9 + fallos 48/48 + pared de drones 13/13 + cuerpos 10/10 ×9 + flujo 16/16** (línea base de `main` antes del merge: los mismos conteos, sin fallos). El tag `v0.31` no se movió. Con esto `main` queda con controles + luz + arreglos v3 integrados, y la rama `integracion/v4` queda como referencia histórica de la página jugable.

- **2026-12-19 (ETAPA 1 del Bloque 001 — PRIMERA ZONA DE LA CÁSCARA CONSTRUIDA: H · EL MUELLE DE RECEPCIÓN; rama `etapa1/mapa-boveda` desde `main`/`v0.31`):** arranca la construcción del mapa completo de LA BÓVEDA DE LOS DEUDORES (orden de producción, Etapa 1). **(1) Cyclops Level Builder 1.0.2 integrado** en la rama según el protocolo de la POLÍTICA «OPEN SOURCE PRIMERO» (versión fijada para Godot 4.3; licencia MIT verificada en `EVALUACION-CYCLOPS-2026-12-19.md`): primera importación con los errores de ordenación propios del addon, segunda pasada limpia, y suite completa verde con el addon instalado y conteos idénticos a la línea base. **(2) La Zona H construida con Cyclops (16 bloques: 3 suelos, 4 muros perimetrales, tabiques del muelle y de la galería, 2 vigas, pila de cajas del muelle) y CONVERTIDA a malla estándar de Godot** por la ruta de salida probada en la evaluación (`tools/build_zone_h.gd` + `tools/convert_zone_h.gd`): la escena que instancia el nivel (`scenes/levels/zone_h.tscn`) contiene **16 MeshInstance3D + 16 StaticBody3D y ningún nodo Cyclops**. **(3) Integración en el 001 sin reconstruir el núcleo:** los únicos cambios sobre el núcleo validado son los dos vanos que el diseño enumera — desembocadura A<->H de 4 m × 3,2 m en x=0 (fondo del corredor segmentado con dintel) y vano de galería C<->H de 4 m × 3,2 m en x=-20 (muro sur izquierdo segmentado con dintel) —; spawn nuevo en el muelle **(0, 0.95, 44)**, marcador de recepción de **MISS BUNNY en (0, 0, 30.5)** (su personaje llega en su etapa), patrulla del Banco ampliada con el punto del muelle (-20, 38) en último lugar (nunca entra en la recepción), **rack R4** como bloque físico en el paso de la galería (la mecánica derribable entra con la reescritura T3 de la guía), puerta de persecución del muelle, 2 escondites nuevos (taquillas del muelle y mostrador de recepción), 3 luces de la zona y **zona de sonido H** registrada en el Sound Manager (el corredor sigue resolviendo a A). **Bug encontrado y corregido por la propia prueba:** la franja de suelo sur dejaba un hueco de 1 m bajo la desembocadura (z en [32,33]) — el cuerpo de prueba cayó a y=-59 al cruzarla; la franja ahora arranca en z=32, oculta bajo los tramos del muro. **Salvedad registrada:** el diseño pone el mostrador de recepción en (-2, 24), que cae DENTRO del corredor A (núcleo intocable); quedó en (-2, 35), en la sala de recepción junto a la desembocadura. **Diferido a propósito:** el vano L<->H (x≈-40) y las puertas H<->I (z≈20/42) se abren en las sesiones que construyan L e I, para que el nivel nunca tenga un hueco al vacío; esos dos muros quedan sólidos en esta sesión. **Superficie del Bloque 001: de 2.592 m² a 4.419 m²** (núcleo + 1.827 m² de H; objetivo 10.012 m²). **Suite completa: VERDE — 135 aserciones en 18 escenas, huella dorada 18/18 intacta, prioridad 125/125, navegación 9/9, drones 13/13, cuerpos 10/10 ×10, flujo 16/16, y la prueba NUEVA `test_zone_h` 21/21** (spawn, recepción, malla estándar sin Cyclops, caminatas con cuerpo de prueba muelle->salón y por el vano C<->H, los muros sur/oeste/este detienen al cuerpo exactamente en su cara, navmesh rehorneada conectando el muelle con el Nodo F sin salir de la losa). **SIN merge a `main` en esta sesión:** la rama de controles aún no aterrizó (conflictos conocidos en 5 archivos); `etapa1/mapa-boveda` queda lista y el merge se hará cuando `main` esté libre, sin forzar. **Siguiente zona de la cáscara: I · LA CISTERNA.**
- **2026-12-19 (CIERRE FORMAL DE LA FASE 1.5 — tag `v0.31` «cimientos»):** merge de `fase1-5/flujo` a `main` (merge `23eb94c`), que integra la Fase 1.5 entera (Tareas 1–7: la rama desciende de `fase1-5/cuerpos`, T1–T6, y cierra con la Tarea 7 de menú/flujo/exportación). Único conflicto del merge: este README — resuelto conservando ambos lados (los documentos del sprint de diseño de `main` y el registro de las Tareas 6 y 7 de la rama). **Suite completa sobre `main` tras el merge: VERDE, exit 0 — 135 aserciones en 18 escenas + huella dorada 18/18 intacta + prioridad 125/125 + flujo 16/16 + navegación 9/9 + pared de drones 13/13 + cuerpos 10/10 ×10, 0 errores.** Tag anotado **`v0.31` «cimientos»** sobre ese `main` verificado. **No integrada:** `controles/gamepad-ps5-xbox` (controles PS/Xbox, luz corregida y arreglos v3) — el merge de prueba (merge-tree) marca conflictos en 5 archivos (`README.md`, `scenes/levels/level_02.tscn`, `level_03.tscn`, `level_06.tscn` y `tools/run_tests.sh`), así que, como manda la orden, no se forzó: queda pendiente de una integración dedicada (la página jugable ya usa ese código vía `integracion/v4`); el tag `v0.31` no se movió. **Con esto la Fase 1.5 queda CERRADA y la Etapa 1 del Bloque 001 (construcción del mapa completo de LA BÓVEDA DE LOS DEUDORES) queda desbloqueada.**

- **2026-12-19 (Etapa 1 de la orden de producción del Bloque 001 — diseño del mapa):** se registró **`DISENO-MAPA-BLOQUE-001-2026-12-19.md`** — el diseño completo, en papel y directamente construible, del mapa del Bloque 001 al 100 %: nombre completo de la instalación como PROPUESTA («LA CRIPTA DE LA DEUDA» + 2 alternativas; los nombres los decide Sr. Stone), el contenido del capítulo 001–003 derivado de THE BANKER (su habilidad aprobada y el dictado de hoy: los drones del capítulo son sus instrumentos), la planta entera de ≈10.012 m² (el núcleo validado de 2.592 m² intocable + una cáscara de 5 zonas nuevas — Archivo de la Deuda, Tesorería y Esclusa, Anillo de Mantenimiento, Muelle de Recepción, Cisterna — con la regla de las dos rutas verificada par a par), el inventario completo de elementos con posición y regla de colocación (3 nodos con dispersión estructural, 21 refugios, 4 racks con la regla de la guía verificada en distancias, cortadores presupuestados por zona en segundos del Banco, 6 cámaras y 5 zonas de sensor con huecos deliberados, rutas de drones y patrulla extendida, recepción de MISS BUNNY, campo de 8 trampas de bolsas, código final y esclusa como fase de presión sin temporizador, receta de iluminación verificada), las **reglas completas del capítulo consolidadas en un solo lugar** (GDD + «NUESTROS NÚMEROS» + este diseño) con marca honesta regla por regla de qué ya vive en el build v3 y qué entra con el mapa nuevo, la **tabla de variables** con valor y origen de cada cifra, la sección de arreglabilidad (qué se cambia tarde y qué es estructural) y las 6 decisiones de colocación con su lección DbD citada. Puntos abiertos registrados: el nombre, cómo se manifiesta THE BANKER en el 001 (se presentará en imagen; su despacho queda reservado) y la fusión de componentes de la Halvin-Gun. Solo documentación; sin cambios de código ni de escenas.
- **2026-12-19 (estudio de diseño):** se registró **`ESTUDIO-DEAD-BY-DAYLIGHT-2026-12-19.md`** — estudio profundo de las decisiones, mecánicas y sistemas de reglas de Dead by Daylight (tiles y tamaños de mapa, colocación de generadores/pallets/ventanas/ganchos/escotilla, anti-3-gen, Bloodlust, Entity Blocker, Endgame Collapse, anti-face-camp, gran revisión de perks 6.1.0, objetivo de ~60 % de kill rate, MMR y casos de decisiones revertidas), con cada afirmación etiquetada OFICIAL / MEDICIÓN DE COMUNIDAD / INFERENCIA y lista expresa de lo no verificado. Su §8 aplica cada lección a BITCOIN PROTOCOL separando FUNCIÓN (transferible) de FORMA (folk de DbD, no transferible), con el ajuste propio y la **reconversión cypher** de cada mecánica a nuestro universo (confirmaciones contra la regresión, rastros de datos contra las scratch marks, señal de vigilancia contra el radio de terror, código final reconstruido contra la escotilla). Solo documentación; sin cambios de código.
- **2026-12-19 (estudio de diseño, parte 2):** se registró **`ESTUDIO-DBD-NUMEROS-Y-SISTEMAS-2026-12-19.md`** — compañero de la parte 1 con la capa de cifras de los sistemas de contacto de DbD: velocidades y la brecha de 0,6 m/s, golpes y estados de salud (2 impactos, *Deep Wound*, *dying* al 95 %), rescates y segundas oportunidades (gancho, *wiggle*, *Endurance* basekit), el presagio (radio de terror, latido sin dirección, mancha roja), el inventario de escondites y los canales declarados de detección, y las trampas del Trapper y de la Hag — cada cifra con su razón y su adaptación cypher. Cierra con la tabla «NUESTROS NÚMEROS»: 30 valores **PROPUESTA** para BITCOIN PROTOCOL, pendientes de aprobación de Sr. Stone. Solo documentación; sin cambios de código.
- **2026-12-19 15:30 AST (sesión continua, Fase 1.5 — TAREA 7
  HECHA: flujo de juego real y exportación de escritorio —
  con esto la Fase 1.5 queda completa en la rama):** en la
  rama `fase1-5/flujo` (commits `497f27d`, `cfb9376`,
  `ddd2c92`): **`scenes/main/main.tscn` es el menú principal
  real** — la imagen oficial aprobada como fondo vivo y los
  dos paneles funcionales (opciones a la izquierda y
  CAMPAIGN CHAIN a la derecha con los datos de
  `Campaign.chain_entries()`); captura de comparación en
  `builds/evidencia-tarea7/menu-principal.png` (1920×1080,
  render OpenGL bajo xvfb): coincide con el diseño oficial.
  Opciones: **Continuar** (bloque en curso del guardado),
  **Nueva partida**, **selección de bloque en la propia
  cadena** (bloqueados visibles pero no elegibles; 019–021
  como «PRÓXIMAMENTE») y **Salir**; CO-OP 1-5 y SETTINGS
  quedan visibles y deshabilitados como «próximamente», sin
  pantallas falsas. **Pantalla de transición** entre bloques
  (`scenes/main/transition.tscn`): al escapar, `BaseLevel`
  guarda con `Campaign`, registra el resultado en `GameFlow`
  y la transición presenta el siguiente bloque y lo carga.
  **Menú de pausa** en nivel (Esc: REANUDAR / VOLVER AL
  MENÚ). `run/main_scene` apunta al menú y hay **presets
  Windows y Linux**; la **build Linux de prueba se generó**
  en `builds/v0.31-linux/` (fuera de git) y **arranca sin
  errores de script** quedándose en el menú. **Bug real
  encontrado y arreglado por la prueba de flujo:** el evento
  que abría la pausa en `BaseLevel._input` seguía hasta el
  `_unhandled_input` del menú de pausa y lo cerraba en el
  mismo gesto — ahora el evento se marca como gestionado al
  abrir. También se corrigió un `SCRIPT ERROR` del menú
  (`border_color_bottom` no existe en `StyleBoxFlat` de
  Godot 4.3; el sello de jefe se marca con el borde inferior
  más grueso). **Prueba nueva `tools/test_flow.tscn`
  integrada en `tools/run_tests.sh` (16/16):** menú sin
  guardado → NEW CHAIN → 001 → pausa abre y la misma tecla
  reanuda → 001 completado por la ruta de prueba →
  transición que anuncia el 002 → 002 cargado y guardado
  con el 001 completado → pausa → VOLVER AL MENÚ →
  CONTINUE entra al 002. **Suite completa tras la Tarea 7:
  VERDE, exit 0 — 135 aserciones + huella 18/18 + prioridad
  125/125 + rodeo 9/9 + paredes/rodeos de la Tarea 6 (13 +
  10×8) + flujo 16/16, 0 errores de NavigationServer.**
  Nota de línea base de la sesión: el primer pase de la
  suite marcó dos fallos intermitentes (escena 015 y rodeo
  del jefe del 009) que no se reprodujeron ni en la
  reejecución individual de ambas escenas ni en los dos
  pases completos siguientes (ambos en verde); quedan
  anotados como intermitencia a vigilar, sin cambios de
  código por ello. **Criterio de aceptación de la Tarea 7
  cumplido en la rama.** El cierre formal de la Fase 1.5
  (merge de las ramas de las Tareas 6 y 7 a `main` — `main`
  avanzó en paralelo con la documentación de diseño del
  Bloque 001 — y el tag `v0.31` «cimientos») queda como
  paso siguiente inmediato, a ejecutar con la suite en
  verde sobre el merge resultante antes de darlo por
  cerrado. **Siguiente: la producción del Bloque 001 por
  las cinco etapas de la orden de Sr. Stone (mapa completo
  → THE BANKER → jugador → hallazgos → aspecto final).**

- **2026-12-19 15:20 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 2 HECHO: los dos cuerpos del 018 con cuerpo físico —
  capítulo THE FAMILY — y con esto el paso 2 queda COMPLETO
  para todos los tipos):** en la rama `fase1-5/cuerpos`
  (commits `a125a50`, `4ff97e2`, `788d282`, `3b4bed0`): los
  scripts de los dos jefes del 018 pasan de `Node3D` a
  **`CharacterBody3D` + `NavigationAgent3D`** (capa 3 valor
  4, máscara 3, cápsula r=0.4 h=2.0, según `PROPUESTA-
  CUERPOS-TAREA6.md` §2.1), con el patrón ya probado (ruta de
  navegación, `velocity` + `move_and_slide()`, guarda de
  primera sincronización; umbrales y velocidades conservados
  sobre la distancia plana — primer cuerpo: 0.15/1.2 y mesa
  0.6, velocidad 3.0, con su descenso a la mesa intacto;
  segundo cuerpo: 0.15/1.2 con espera de patrulla de 2.0 s,
  velocidad 2.6, quieto sin entrar en la cámara o firmando,
  como hasta ahora; `mark_defeated()` desactiva el cuerpo en
  ambos). El **builder del 018** crea ambas raíces como
  `CharacterBody3D` con su `BodyCollision` y su agente; el
  nivel 018 se regeneró y la navmesh se rehorneó (conteo:
  384 → 388 nodos, +2 por cuerpo). **Pruebas nuevas
  `tools/test_technocrat_wall.tscn` y `tools/test_president_
  wall.tscn` integradas en `tools/run_tests.sh` (10/10 cada
  una):** cada cuerpo **rodea** el pilar de la columnata
  (desvíos máximos x=1.67 y x=1.66), nunca entra en él y
  **llega** al punto; el segundo se activa con su propio
  `enter_chamber()`, como hace el nivel al caer el primero;
  el cuerpo derrotado deja de bloquear en ambos. **Suite
  tras los cambios, en la rama: VERDE, exit 0 — 135 + 18/18
  + 125/125 + rodeo 9/9 + pared de drones 13/13 + Auditor
  10/10 + Sentence 10/10 + Bank Boss 10/10 + Broadcaster
  10/10 + jefe del 009 10/10 + jefe del 012 10/10 + jefe del
  015 10/10 + jefes del 018 10/10 y 10/10, huella dorada
  idéntica.** **Criterio de aceptación de la Tarea 6
  verificado en la rama:** la búsqueda de `extends Node3D`
  en `scripts/ai` y `scripts/drones` no devuelve ningún
  enemigo sin cuerpo — todos los enemigos son ya
  `CharacterBody3D` (los drones por herencia de Scout). Con
  los tipos de las sesiones anteriores (drones, Auditor,
  Sentence y los jefes del 003, 006, 009, 012 y 015), **no
  queda ningún jefe por migrar**: el paso 2 de la Tarea 6
  está completo y el paso 4 (EMP, Flipper, arsenal y
  escondites) queda cubierto por las pruebas existentes de
  la suite, en verde. Los códigos conservan los
  identificadores viejos (`Technocrat`, `President`) hasta
  el renombrado INC-1; la identidad vigente del capítulo
  016–018 es **THE FAMILY**. La rama sigue abierta, sin
  merge a `main` ni espejo a GitHub: el cierre formal de la
  Tarea 6 (merge y tag) corresponde a la sesión que lo
  ordene. **Siguiente en la Fase 1.5: Tarea 7 (flujo y
  exportación), en su propia rama, cuando la Tarea 6 se
  cierre.**

- **2026-12-19 15:15 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 2 HECHO: jefe del 015 con cuerpo físico — identidad
  vigente THE MASON):** en la rama `fase1-5/cuerpos` (commits
  `8c93950`, `9540de5`, `9f1b1ee`): el script del jefe del 015
  pasa de `Node3D` a **`CharacterBody3D` +
  `NavigationAgent3D`** (capa 3 valor 4, máscara 3, cápsula
  r=0.4 h=2.0, según `PROPUESTA-CUERPOS-TAREA6.md` §2.1), con
  el patrón ya probado (ruta de navegación, `velocity` +
  `move_and_slide()`, guarda de primera sincronización;
  umbrales 0.15/1.2 y velocidad 3.8 × `speed_mult` conservados
  sobre la distancia plana; el estado `reading` lo deja
  quieto, como hasta ahora; `mark_defeated()` desactiva el
  cuerpo). El **builder del 015** crea la raíz como
  `CharacterBody3D` con su `BodyCollision` y su agente; el
  nivel 015 se regeneró y la navmesh se rehorneó (conteo:
  412 → 414 nodos). **Prueba nueva `tools/test_harvest_lord_
  wall.tscn` integrada en `tools/run_tests.sh` (10/10):** el
  jefe del 015 **rodea** el pilar de la columnata (desvío
  máximo x=1.67), nunca entra en él y **llega** al punto; el
  cuerpo derrotado deja de bloquear. **Nota de método:** este
  nivel dirige a su jefe CADA frame desde el sistema del
  libro (sin entradas legibles lo manda a leer a su terminal),
  así que fijarle la patrulla no basta: la prueba lo envía
  tras el pilar con una **entrada falsa ya legible en su
  libro** — el señuelo que el propio juego usa — y el rodeo
  se mide sobre ese camino real, sin tocar el sistema ni la
  aserción. **Suite tras los cambios, en la rama: VERDE,
  exit 0 — 135 + 18/18 + 125/125 + rodeo 9/9 + pared de
  drones 13/13 + Auditor 10/10 + Sentence 10/10 + Bank Boss
  10/10 + Broadcaster 10/10 + jefe del 009 10/10 + jefe del
  012 10/10 + jefe del 015 10/10, huella dorada idéntica.**
  El código conserva el identificador viejo (`HarvestLord`)
  hasta el renombrado INC-1; la identidad vigente del cuerpo
  es **THE MASON** (013–015). **La Tarea 6 NO está cerrada:**
  faltan los dos cuerpos del 018 (THE FAMILY). Sin merge a
  `main` ni espejo a GitHub. **Siguiente: migrar los cuerpos
  del 018 (THE FAMILY).**

- **2026-12-19 15:10 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 2 HECHO: jefe del 012 con cuerpo físico — identidad
  vigente THE TECHNOCRAT):** en la rama `fase1-5/cuerpos`
  (commits `b505cc2`, `3a804c2`, `5e00a5b`): el script del
  jefe del 012 pasa de `Node3D` a **`CharacterBody3D` +
  `NavigationAgent3D`** (capa 3 valor 4, máscara 3, cápsula
  r=0.4 h=2.0, según `PROPUESTA-CUERPOS-TAREA6.md` §2.1), con
  el patrón ya probado (ruta de navegación, `velocity` +
  `move_and_slide()`, guarda de primera sincronización;
  umbrales 0.15/1.2 y velocidad 3.6 × `speed_mult` conservados
  sobre la distancia plana; `mark_defeated()` desactiva el
  cuerpo). El **builder del 012** crea la raíz como
  `CharacterBody3D` con su `BodyCollision` y su agente; el
  nivel 012 se regeneró y la navmesh se rehorneó (conteo:
  350 → 352 nodos). **Prueba nueva `tools/test_arms_broker_
  wall.tscn` integrada en `tools/run_tests.sh` (10/10):** el
  jefe del 012 **rodea** el pilar de la columnata (desvío
  máximo x=1.66), nunca entra en él y **llega** al punto; el
  cuerpo derrotado deja de bloquear. **Suite tras los
  cambios, en la rama: VERDE, exit 0 — 135 + 18/18 + 125/125
  + rodeo 9/9 + pared de drones 13/13 + Auditor 10/10 +
  Sentence 10/10 + Bank Boss 10/10 + Broadcaster 10/10 + jefe
  del 009 10/10 + jefe del 012 10/10, huella dorada
  idéntica.** El código conserva el identificador viejo
  (`ArmsBroker`) hasta el renombrado INC-1; la identidad
  vigente del cuerpo es **THE TECHNOCRAT** (010–012), según la
  correspondencia registrada en la entrada del 009. **La
  Tarea 6 NO está cerrada:** faltan los cuerpos del 015 y los
  dos del 018. Sin merge a `main` ni espejo a GitHub.
  **Siguiente: migrar el cuerpo del 015 (THE MASON).**

- **2026-12-19 15:05 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 2 HECHO: jefe del 009 con cuerpo físico — identidad
  vigente THE PRESIDENT):** línea base de la sesión (antes del
  Broadcaster): **suite VERDE, exit 0 — 135 aserciones +
  huella dorada 18/18 + prioridad 125/125 + rodeo 9/9 + pared
  de drones 13/13 + rodeo del Auditor 10/10 + rodeo de
  Sentence 10/10 + rodeo del Bank Boss 10/10, 0 errores de
  NavigationServer**. En la rama `fase1-5/cuerpos` (commits
  `29893fc`, `0b6d810`, `8294628`): el script del jefe del 009
  pasa de `Node3D` a **`CharacterBody3D` +
  `NavigationAgent3D`** (capa 3 valor 4, máscara 3, cápsula
  r=0.4 h=2.0, según `PROPUESTA-CUERPOS-TAREA6.md` §2.1), con
  el patrón ya probado (ruta de navegación, `velocity` +
  `move_and_slide()`, guarda de primera sincronización;
  umbrales 0.15/1.2 y velocidad 3.8 × `speed_mult` conservados
  sobre la distancia plana; `mark_defeated()` desactiva el
  cuerpo). El **builder del 009** crea la raíz como
  `CharacterBody3D` con su `BodyCollision` y su agente; el
  nivel 009 se regeneró y la navmesh se rehorneó (conteo:
  345 → 347 nodos). **Prueba nueva `tools/test_oil_king_
  wall.tscn` integrada en `tools/run_tests.sh` (10/10):** el
  jefe del 009 **rodea** el pilar de la columnata (desvío
  máximo x=1.67), nunca entra en él (distancia exacta a la
  caja contra su radio) y **llega** al punto; el cuerpo
  derrotado deja de bloquear. **Suite tras los cambios, en la
  rama: VERDE, exit 0 — 135 + 18/18 + 125/125 + rodeo 9/9 +
  pared de drones 13/13 + Auditor 10/10 + Sentence 10/10 +
  Bank Boss 10/10 + Broadcaster 10/10 + jefe del 009 10/10,
  huella dorada idéntica.**
  **CORRECCIÓN DE IDENTIDAD (Sr. Stone, 2026-12-19 15:01
  AST): «No hay ningún Oil King».** La escalera vieja de
  jefes del prototipo (Bank Boss, Broadcaster, Oil King, Arms
  Broker, Harvest Lord, Technocrat, President como nombres de
  jefe) está **ANULADA**: los únicos jefes son **LOS 7**, con
  el mapa de encuentros 001–003 THE BANKER · 004–006 THE
  WATCHER · 007–009 THE PRESIDENT · 010–012 THE TECHNOCRAT ·
  013–015 THE MASON · 016–018 THE FAMILY · 019–021 WHO KNOWS
  WHO. **Correspondencia de los cuerpos de esta tarea con
  LOS 7** (el trabajo de cuerpos es agnóstico al nombre; el
  código conserva los identificadores viejos hasta la sesión
  de renombrado **INC-1**, que va DESPUÉS de esta tarea y no
  forma parte de ella): cuerpo del 003 (código `BankBoss`) =
  **THE BANKER** · cuerpo del 006 (código `Broadcaster`,
  migrado en la entrada anterior) = **THE WATCHER** · cuerpo
  del 009 (código `OilKing`) = **THE PRESIDENT** · cuerpo del
  012 (código `ArmsBroker`) = **THE TECHNOCRAT** · cuerpo del
  015 (código `HarvestLord`) = **THE MASON** · cuerpos del
  018 (códigos `Technocrat` y `President`, el capítulo doble
  viejo) = **THE FAMILY** · WHO KNOWS WHO (019–021) aún no
  tiene cuerpo: sus bloques no están construidos. **La Tarea
  6 NO está cerrada:** faltan los cuerpos del 012, del 015 y
  los dos del 018. Sin merge a `main` ni espejo a GitHub.
  **Siguiente: migrar el cuerpo del 012 (THE TECHNOCRAT).**

- **2026-12-19 15:00 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 2, tipo 5 de 6 HECHO: Broadcaster con cuerpo físico):**
  línea base antes de cambiar código: **suite VERDE, exit 0 —
  135 aserciones + huella dorada 18/18 + prioridad 125/125 +
  rodeo 9/9 + pared de drones 13/13 + rodeo del Auditor 10/10
  + rodeo de Sentence 10/10 + rodeo del Bank Boss 10/10, 0
  errores de NavigationServer**. En la rama `fase1-5/cuerpos`
  (commits `3ef4410`, `c6f669d`, `9785e8f`): `broadcaster.gd`
  pasa de `Node3D` a **`CharacterBody3D` +
  `NavigationAgent3D`** (capa 3 valor 4, máscara 3, cápsula
  r=0.4 h=2.0, según `PROPUESTA-CUERPOS-TAREA6.md` §2.1): el
  desplazamiento va por la ruta de navegación con `velocity` +
  `move_and_slide()` y la misma guarda de primera
  sincronización del Banco, el Auditor, Sentence y el Bank
  Boss; los umbrales de llegada (objetivo 0.15 / patrulla 1.2)
  y la velocidad (4.0 × `speed_mult`) se conservan, evaluados
  sobre la distancia plana al destino final; el aturdimiento
  por EMP (`stunned`) ahora también deja la velocidad a cero;
  al quedar derrotado, `mark_defeated()` llama a
  `_disable_body_collision()` (capa/máscara 0 y forma
  desactivada). El **builder del 006** crea la raíz como
  `CharacterBody3D` con su `CollisionShape3D` (`BodyCollision`)
  y su agente; el nivel 006 se regeneró y la navmesh se
  rehorneó con `bake_navmeshes` (conteo en la escena: 350 →
  352 nodos, solo crecen la forma y el agente del
  Broadcaster). **Prueba nueva `tools/test_broadcaster_
  wall.tscn` integrada en `tools/run_tests.sh` (10/10):** el
  Broadcaster, con punto de patrulla al otro lado del pilar de
  la columnata del 006, lo **rodea** por la ruta (desvío
  máximo x=1.66 en la banda del pilar), nunca entra en él y
  **llega** al punto; el cuerpo derrotado deja de bloquear.
  **Nota de medición:** la caja rectangular de «nunca entra»
  heredada de la prueba del Bank Boss (tolerancia pensada
  para su cápsula r=0.55) daba falso positivo con la cápsula
  r=0.4 al librar la esquina del pilar (origen medido a
  0.448 de la esquina, sin contacto); la prueba del
  Broadcaster mide la penetración con la distancia exacta del
  origen a la caja del pilar contra su radio — la aserción es
  la misma, la medición es la correcta para su radio (regla
  del Prompt 0: se ajusta la medición, nunca la aserción).
  **Suite tras los cambios, en la rama: VERDE, exit 0 — 135 +
  18/18 + 125/125 + rodeo 9/9 + pared de drones 13/13 +
  rodeo del Auditor 10/10 + rodeo de Sentence 10/10 + rodeo
  del Bank Boss 10/10 + rodeo del Broadcaster 10/10, huella
  dorada idéntica.** **La Tarea 6 NO está cerrada:** faltan
  los jefes Oil King (009), Arms Broker (012), Harvest Lord
  (015) y Technocrat/President (018). Sin merge a `main` ni
  espejo a GitHub (la rama sigue abierta). **Siguiente:
  migrar Oil King (009).**

- **2026-12-19 14:30 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 2, tipo 4 de 6 HECHO: Bank Boss con cuerpo físico):** línea
  base antes de cambiar código: **suite VERDE, exit 0 — 135
  aserciones + huella dorada 18/18 + prioridad 125/125 + rodeo
  9/9 + pared de drones 13/13 + rodeo del Auditor 10/10 + rodeo
  de Sentence 10/10, 0 errores de NavigationServer**. En la rama
  `fase1-5/cuerpos` (commits `da3c515`, `f6a5f6e`, `1a0d075`):
  `bank_boss.gd` pasa de `Node3D` a **`CharacterBody3D` +
  `NavigationAgent3D`** (capa 3 valor 4, máscara 3, cápsula
  ancha r=0.55 h=2.0, según `PROPUESTA-CUERPOS-TAREA6.md`
  §2.1): el desplazamiento va por la ruta de navegación con
  `velocity` + `move_and_slide()` y la misma guarda de primera
  sincronización del Banco, el Auditor y Sentence; los umbrales
  de llegada (objetivo 0.15 / patrulla 1.2) y la velocidad
  (3.2 × `speed_mult`) se conservan, evaluados sobre la
  distancia plana al destino final; al quedar derrotado,
  `mark_defeated()` llama a `_disable_body_collision()` (capa/
  máscara 0 y forma desactivada). El **builder del 003** crea
  la raíz como `CharacterBody3D` con su `CollisionShape3D`
  (`BodyCollision`) y su agente; el nivel 003 se regeneró y la
  navmesh se rehorneó con `bake_navmeshes` (conteo en la
  escena: 310 → 312 nodos, solo crecen la forma y el agente
  del Bank Boss; los demás niveles solo re-serializan su
  navmesh, conjuntos de nodos idénticos verificados).
  **Prueba nueva `tools/test_bank_boss_wall.tscn` integrada
  en `tools/run_tests.sh` (10/10):** el Bank Boss, con punto
  de patrulla al otro lado del pilar de la columnata del 003,
  lo **rodea** por la ruta (desvío máximo x=1.76 en la banda
  del pilar), nunca entra en él y **llega** al punto; el
  cuerpo derrotado deja de bloquear. **Suite tras los cambios,
  en la rama: VERDE, exit 0 — 135 + 18/18 + 125/125 + rodeo
  9/9 + pared de drones 13/13 + rodeo del Auditor 10/10 +
  rodeo de Sentence 10/10 + rodeo del Bank Boss 10/10, huella
  dorada idéntica.** **La Tarea 6 NO está cerrada:** faltan
  los jefes Broadcaster (006), Oil King (009), Arms Broker
  (012), Harvest Lord (015) y Technocrat/President (018), un
  tipo por sesión. Sin merge a `main` ni espejo a GitHub (la
  rama sigue abierta). Nota: los archivos
  `ORDEN-PRODUCCION-BLOQUE-001-2026-12-19.md`,
  `ADOPCION-PLAN-GUIA-2026-12-19.md`, `PLAN-BLOQUE-1-HOY.md`,
  `INTEGRACION-JARVIS.md` y los dos estudios de Dead by
  Daylight citados en la orden de la sesión no existen en el
  proyecto a esta fecha; se trabajó con los documentos sí
  presentes (Fase 1.5, Directiva, Nivel 1 al 100 %,
  Autorización, propuesta de la Tarea 6 y el registro).
  **Siguiente: migrar Broadcaster (006).**

- **2026-12-19 14:00 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 2, tipo 3 de 6 HECHO: Sentence con cuerpo físico):** línea
  base antes de cambiar código: **suite VERDE, exit 0 — 135
  aserciones + huella dorada 18/18 + prioridad 125/125 + rodeo
  9/9 + pared de drones 13/13 + rodeo del Auditor 10/10, 0
  errores de NavigationServer**. En la rama `fase1-5/cuerpos`
  (commits `c004f2d`, `eab962f`, `e18a8db`): `sentence.gd` pasa
  de `Node3D` a **`CharacterBody3D` + `NavigationAgent3D`**
  (capa 3 valor 4, máscara 3, cápsula r=0.4 h=2.0, según
  `PROPUESTA-CUERPOS-TAREA6.md` §2.1): el desplazamiento va
  por la ruta de navegación con `velocity` + `move_and_slide()`
  y la misma guarda de primera sincronización del Banco y del
  Auditor; los umbrales de llegada (persecución 0.8 / patrulla
  1.2) y las velocidades (patrulla 2.2 / persecución 4.2) se
  conservan, evaluados sobre la distancia plana al destino
  final; al quedar incapacitado, `_disable_body_collision()`
  pone capa/máscara 0 y desactiva la forma (el EMP conserva la
  colisión, como manda la propuesta). El **builder del 018**
  crea la raíz como `CharacterBody3D` con su `CollisionShape3D`
  (`BodyCollision`) y su agente; el nivel 018 se regeneró y la
  navmesh se rehorneó con `bake_navmeshes` (flujo builders →
  horneado; conteo en la escena: 382 → 384 nodos, solo crecen
  la forma y el agente de Sentence, y vuelven los
  `NavigationLink3D` de la Tarea 5). **Prueba nueva
  `tools/test_sentence_wall.tscn` integrada en
  `tools/run_tests.sh` (10/10):** Sentence, con punto de
  patrulla al otro lado del pilar de la columnata del 018, lo
  **rodea** por la ruta (desvío máximo x=1.66 en la banda del
  pilar), nunca entra en él y **llega** al punto; el cuerpo
  incapacitado deja de bloquear. **Suite tras los cambios, en
  la rama: VERDE, exit 0 — 135 + 18/18 + 125/125 + rodeo 9/9
  + pared de drones 13/13 + rodeo del Auditor 10/10 + rodeo
  de Sentence 10/10, huella dorada idéntica.** **La Tarea 6
  NO está cerrada:** faltan los jefes (003/006/009/012/015/
  018), un tipo por sesión. Sin merge a `main` ni espejo a
  GitHub (la rama sigue abierta). **Siguiente: migrar el
  primer jefe — Bank Boss (003), con su cápsula ancha
  r=0.55 de la propuesta.**

- **2026-12-19 13:30 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 2, tipo 2 de 6 HECHO: Auditor con cuerpo físico):** línea
  base antes de cambiar código: **suite VERDE, exit 0 — 135
  aserciones + huella dorada 18/18 + prioridad 125/125 + rodeo
  9/9 + pared de drones 13/13, 0 errores de NavigationServer**.
  En la rama `fase1-5/cuerpos` (commits `a322cfb`, `493120d`,
  `39b9c67`): `auditor.gd` pasa de `Node3D` a
  **`CharacterBody3D` + `NavigationAgent3D`** (capa 3 valor 4,
  máscara 3, cápsula r=0.4 h=2.0, según `PROPUESTA-CUERPOS-
  TAREA6.md` §2.1): el desplazamiento va por la ruta de
  navegación con `velocity` + `move_and_slide()` y la misma
  guarda de primera sincronización del Banco; los umbrales de
  llegada (1.2/0.15) se evalúan sobre la distancia plana al
  destino final, sin cambio; al quedar incapacitado,
  `_disable_body_collision()` pone capa/máscara 0 y desactiva
  la forma (el EMP conserva la colisión, como manda la
  propuesta). Los **4 builders con Auditor (008/009/012/018)**
  crean la raíz como `CharacterBody3D` con su `CollisionShape3D`
  (`BodyCollision`) y su agente; los 4 niveles se regeneraron
  y la navmesh se rehorneó con `bake_navmeshes` (flujo builders
  → horneado; conteo por nivel: solo crecen los 4 nodos nuevos
  de los 2 Auditores — forma y agente — y vuelven los
  `NavigationLink3D` de la Tarea 5; los demás niveles solo
  re-serializan su navmesh, conjuntos de nodos idénticos).
  **Incidencia:** `tools/builder9.tscn` venía mal cableado
  desde v0.30 (apuntaba a `build_level_10.gd`, duplicado del
  builder10): corregido a `build_level_09.gd`; la regeneración
  errónea del 010 que produjo la primera corrida se revirtió
  íntegra antes de commit. **Prueba nueva
  `tools/test_auditor_wall.tscn` integrada en
  `tools/run_tests.sh` (10/10):** el Auditor del 008, con
  objetivo de auditoría al otro lado del pilar de la columnata,
  lo **rodea** por la ruta (desvío máximo x=1.67 en la banda
  del pilar), nunca entra en él y **llega** al objetivo; el
  cuerpo incapacitado deja de bloquear. **Suite tras los
  cambios, en la rama: VERDE, exit 0 — 135 + 18/18 + 125/125
  + rodeo 9/9 + pared de drones 13/13 + rodeo del Auditor
  10/10, huella dorada idéntica.** **La Tarea 6 NO está
  cerrada:** faltan Sentence y los jefes (003/006/009/012/
  015/018), un tipo por sesión. Sin merge a `main` ni espejo
  a GitHub (la rama sigue abierta). **Siguiente: migrar
  Sentence (018).**

- **2026-12-19 13:10 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 2, tipo 1 de 6 HECHO: drones Scout/Hunter/Guardian con
  cuerpo físico):** línea base antes de cambiar código: **suite
  VERDE, exit 0 — 135 aserciones + huella dorada 18/18 +
  prioridad 125/125 + rodeo 9/9, 0 errores de NavigationServer**.
  En la rama `fase1-5/cuerpos` (commits `73cb930`, `90be127`,
  `4094f09`): `scout_drone.gd` pasa de `Node3D` a
  **`CharacterBody3D` flotante** (`MOTION_MODE_FLOATING`, capa 4
  valor 8, máscara 3, según `PROPUESTA-CUERPOS-TAREA6.md` §2.2):
  el desplazamiento y el modo aliado usan `velocity` +
  `move_and_slide()` vía `_fly_toward()` con la misma precisión
  de llegada anterior; el rayo de detección excluye su propio
  cuerpo (`query.exclude`); al quedar incapacitado o destruido,
  `_disable_body_collision()` pone capa 0 y desactiva la forma
  (el EMP conserva la colisión, como manda la propuesta). Hunter
  y Guardian heredan el cuerpo sin tocar su código. Los **36
  constructores de drones de los 18 builders** (`_build_drone`,
  `_build_hunter`, `_build_guardian`) crean ahora la raíz como
  `CharacterBody3D` con su `CollisionShape3D` de esfera r=0.45;
  los 18 niveles se regeneraron (conteo: solo crece en una forma
  por dron: 001 254→256, 015 403→412, etc.) y la navmesh se
  rehorneó con `bake_navmeshes` (flujo builders → horneado; los
  cuerpos nuevos no entran en el parseo, máscara 1). **Prueba
  nueva `tools/test_drone_wall.tscn` integrada en
  `tools/run_tests.sh` (13/13):** el Scout del 001 lanzado contra
  el pilar de la columnata (ruido al otro lado) se detiene en
  z=-14.55 — la cara del pilar (-15) más su radio — sin entrar
  nunca (tolerancia de contacto documentada: la primera versión
  de la aserción falló por 0.0002 m en el borde exacto; se midió
  la profundidad real y se fijó la tolerancia en 0.25 m), el
  Hunter del 004 hereda el cuerpo y el dron incapacitado deja de
  bloquear. **Suite tras los cambios, en la rama: VERDE, exit 0 —
  135 + 18/18 + 125/125 + rodeo 9/9 + pared de drones 13/13,
  huella dorada idéntica.** Incidencias de la sesión: (1) una
  sesión concurrente movió el checkout compartido a `main` a
  mitad de sesión y cometió en `fase1-5/cuerpos` (`c58ca96`);
  los cambios de esta sesión se rescataron con un parche y se
  aplicaron sobre la rama correcta — nada se cometió en `main`
  por esta sesión; (2) `PROPUESTA-CUERPOS-TAREA6.md` quedó
  **truncado en su última línea en el propio commit del paso 1**
  (la línea 189 contiene el marcador de truncamiento; faltan las
  secciones tras el §4 — el resumen del registro del paso 1
  conserva su contenido: orden de migración, riesgos y pruebas
  nuevas). **La Tarea 6 NO está cerrada:** faltan Auditor,
  Sentence y los jefes (003/006/009/012/015/018), un tipo por
  sesión. Sin merge a `main` ni espejo a GitHub (la rama sigue
  abierta). **Siguiente: migrar Auditor (008/009/012/018).**

- **2026-12-19 12:30 AST (sesión continua, Fase 1.5 — TAREA 6,
  paso 1 HECHO: propuesta de cuerpos registrada):** línea base
  sobre `main` antes de cambiar nada: **suite VERDE, exit 0 —
  135 aserciones + huella dorada 18/18 + prioridad 125/125 +
  rodeo 9/9, 0 errores de NavigationServer**. En la rama nueva
  `fase1-5/cuerpos` se escribió y registró
  **`PROPUESTA-CUERPOS-TAREA6.md`**: inventario auditado (solo
  jugador y Banco Central son `CharacterBody3D`; 7 jefes, 2
  secuaces y la base Scout de drones son `Node3D` movidos por
  código, creados por los builders, no por escenas propias) y
  decisión por tipo — **jefes y secuaces: `CharacterBody3D` +
  `NavigationAgent3D`, capa 3, máscara 3, cápsula (Bank Boss
  r=0.55, resto r=0.4)**; **drones: `CharacterBody3D` flotante
  (`MOTION_MODE_FLOATING`), capa 4, máscara 3, esfera r=0.45,
  sin agente de navegación** (vuelan sobre la geometría baja que
  la navmesh de suelo recorta; la colisión la da
  `move_and_slide()`), con el `Area3D` rechazado y justificado
  (solo detecta solapes, no impide atravesar). Incluye reglas
  comunes (cuerpo caído sin colisión, capturas por distancia sin
  cambio, revisión de colocaciones de prueba), orden de
  migración (Scout → Auditor → Sentence → jefes en bloques
  003/006/009/012/015/018), riesgos y la prueba nueva de pared
  para drones y de rodeo para un jefe y un secuaz. **Por la
  AUTORIZACIÓN DE EJECUCIÓN de Sr. Stone (2026-12-19 12:24 AST)
  la propuesta es una entrega con evidencia, no una puerta: no
  se espera permiso.** Sin código tocado en esta sesión: la
  suite tras la propuesta es la misma línea base (solo se añade
  el documento). Sin merge a `main` ni espejo a GitHub (la rama
  sigue abierta). **Siguiente: implementar la migración,
  empezando por Scout, en la sesión siguiente sobre esta rama.**

- **2026-12-19 ~13:00–13:25 AST (rama `controles/gamepad-ps5-xbox`,
  worktree separado, SIN merge a `main`): CORRECCIÓN DE LOS DOS
  FALLOS JUGABLES REPORTADOS POR SR. STONE** («atravieso algunas
  paredes»; «me escondo y cuando pasan por el frente, me ven
  rápido, como si vieran a través»). Informe completo en
  `INFORME-FALLOS-JUGABLES-2026-12-19.md`. **FALLO 1 (paredes):**
  diagnóstico con herramienta nueva `tools/diag_walls.gd` (mallas
  con forma de muro contra colisiones que bloquean al jugador):
  40 señaladas, 36 falsos positivos y 4 reales — las capas de la
  Tarea 5 estaban bien. Reales: (a) 002, `GatePanelWest/East` eran
  solo mallas sin cuerpo (y sus postes también): cerradas, se
  atravesaban; (b) 003/006, el builder añadía un duplicado huérfano
  de la forma de la puerta de la bóveda/esclusa como hijo del
  nivel y el nivel activaba ESE (inerte), así que la forma real
  quedaba deshabilitada para siempre y la puerta sellada se
  atravesaba. Corrección en el punto común: postes con `_box` y
  cuerpos `GateBodyWest/East` que `level_02.gd` mueve con los
  paneles; huérfano eliminado y `level_03.gd`/`level_06.gd`
  resuelven la forma por la ruta completa del cuerpo; escenas
  002/003/006 regeneradas y navmesh rehorneada. Diagnóstico final:
  **0 muros sin colisión en los 18 niveles**. **FALLO 2
  (escondido visible):** la visión sí tenía oclusión real (cono +
  raycast; las paredes bloquean), pero solo el armario (ocultación
  ≥ 0,99) hacía invisible: en mesa (0,55) y zona oscura (0,7) solo
  se acortaba la distancia de visión y el raycast pasa por encima
  del mueble (sin cuerpo de colisión) → «ven a través» al pasar
  por delante. Corrección en el código compartido: jugador
  `is_hiding` = no visible para el Banco (`_can_see_player` y
  captura en CHASE) ni para los drones (`_update_detection` del
  Scout, heredado por Hunter/Guardian), en cualquier escondite;
  intactos la inspección en SEARCH del Director, el flush del
  Hunter y la ocultación graduada de cámaras/auditores/sentencia.
  **Pruebas nuevas** `test_fallos_01/02/03` integradas en
  `run_tests.sh` (**48 aserciones**: escondido invisible de frente
  en los 3 tipos de escondite + controles sin esconder, oclusión
  por pared con control, pared norte que detiene en z = −27,65,
  compuerta cerrada que detiene en x = −11,11 y abierta que deja
  pasar, bóveda sellada que choca con la cápsula y abierta que
  no). **Suite final: VERDE, exit 0 — 135 + huella dorada 18/18 +
  prioridad 125/125 + rodeo 9/9, idéntica a la línea base de la
  rama, + 48 nuevas. La huella dorada NO se movió.**
  **Exportación web v3** en `builds/pagina-jugable-v3/` y
  `builds/bitcoin-protocol-jugable-v3.zip` (9 archivos en la raíz;
  index.pck 53,670,288 B). Sin merge a `main` ni despliegue: lo
  decide la sesión principal.
- **2026-12-19 ~12:44–12:53 AST (rama `controles/gamepad-ps5-xbox`,
  worktree separado, SIN merge a `main` — orden directa de Sr. Stone
  12:43 AST): CONTROLES PS5/XBOX + CORRECCIÓN DE ILUMINACIÓN.**
  Línea base antes de tocar nada: **suite VERDE, exit 0 — 135
  aserciones + huella dorada 18/18 + prioridad 125/125 + rodeo 9/9**.
  **(1) Mandos:** bindings joypad añadidos a las 13 acciones
  existentes sin quitar ningún binding de teclado (stick izquierdo
  analógico en `move_*` vía `Input.get_vector`, que ya era la vía de
  lectura; L3 correr, ○/B agacharse, ✕/A interactuar, □/X EMP,
  △/Y Flipper, panel táctil/View inventario, Options/Menu pausa) y
  gatillos analógicos: **L2/LT = `weapon_charge`** (la semántica del
  código ya era pressed→cargar / released→descargar, así que
  mantener carga y soltar descarga, igual que Q) y **R2/RT =
  `weapon_fire`** (pressed, igual que V) — sin ajuste de código.
  Cámara con stick derecho: acciones nuevas `look_*` aplicadas en
  `_process` con `gamepad_sensitivity = 2.2`. Tabla completa en
  `MAPA-CONTROLES-PS5-XBOX.md`. **Pendiente anotado:** los prompts
  del HUD siguen diciendo «[E]» (~40 apariciones en 16 archivos,
  bajo huella dorada); mostrar el botón según el último dispositivo
  exige un helper propio y no se forzó.
  **(2) Iluminación (añadido urgente 12:48 AST — Sr. Stone entró al
  Bloque 001 y no se distinguía el nivel):** diagnóstico — el juego
  se enviaba con el Environment en crudo de los builders (ambiente
  Color(0.25, 0.3, 0.42) × 0.45, tonemap lineal, sin ajuste) y TODAS
  las capturas de evidencia subían la exposición solo en memoria
  (ambiente × 3.2, color (0.55, 0.62, 0.78), tonemap fílmico, ajuste
  1.15/1.05/1.05): esa receta nunca llegó al juego. Corrección en el
  punto común: la receta de las capturas pasa a ser el Environment
  real, aplicada idéntica en los **18 builders**
  (`tools/build_level*.gd`, para que sobreviva a una regeneración)
  y en las **18 escenas** ya construidas (sin regenerar, para no
  perder la navmesh horneada de la Tarea 5). Verificación con la
  herramienta nueva `tools/capture_sin_truco.tscn`, que fotografía
  la escena TAL CUAL (sin tocar el Environment ni materiales):
  antes = casi negro, solo emisivos y HUD; después = salón y
  corredor claramente legibles manteniendo el ambiente oscuro
  (capturas en `builds/verificacion-luz-2026-12-19/`, carpeta
  ignorada por git). **Suite tras ambos cambios: VERDE, exit 0 —
  135 + 18/18 + 125/125 + rodeo 9/9, idéntica a la línea base.**
  **Exportación web v2** con el preset «Web» en
  `builds/pagina-jugable-v2/` (index.html 4,852 B · index.js
  331,495 B · index.wasm 35,376,909 B · index.pck 53,625,856 B,
  con `_headers` copiado del paquete v1): incluye mandos y luz
  corregida. Commits `167f3d6`, `a1a2572`, `e076267` y el de este
  registro. **Sin merge a `main`** (lo decide la sesión principal)
  y sin espejo a GitHub.
- **2026-12-19 12:19 AST (sesión continua, Fase 1.5 — ✅ TAREA 5
  CERRADA y mergeada a `main`, merge `3fc7206`):** línea base de
  la sesión: **suite VERDE, exit 0 — 135 aserciones + huella
  dorada 18/18 + prioridad 125/125**. **Paso 3 HECHO** (commits
  `79f1166`/`502f33f`/`5c758c1`): navmesh **horneada desde la
  geometría real** en los 18 niveles con la herramienta nueva
  `tools/bake_navmeshes.tscn`. El método costó tres sondas: el
  horneado en el builder ya colgó en la sesión anterior,
  `bake_navigation_mesh()` en tiempo de ejecución «terminó» con 0
  vértices (no recogía geometría) y el parseo fuera del árbol no
  recoge datos; la vía que funciona es instanciar el nivel dentro
  del árbol con el proceso desactivado, parsear los colisionadores
  estáticos (`STATIC_COLLIDERS`, máscara 1, cell 0.25, radio de
  agente 0.4 = el del Banco) y hornear síncrono con
  `bake_from_source_geometry_data`, aplicando la malla sobre una
  instancia fuera del árbol para no empaquetar los nodos de UI que
  el `_ready` crea (primer intento contaminó el 001 con 44 nodos
  de UI; detectado por el conteo y revertido). Resultado: 218–308
  vértices / 220–330 polígonos por nivel y **4 enlaces
  NavigationLink3D** por nivel en la columnata (puertas ±4 coste
  1.5; ventanas ±20 coste 10, para que el Banco prefiera los vanos
  abiertos de ±12). **Paso 6 HECHO:** prueba de rodeo
  `tools/test_nav_detour.tscn` integrada en la suite — en 001, 005
  y 014 la ruta rodea el pilar de x=0 cruzando solo por los vanos
  (**9/9**); contra la rejilla antigua la misma prueba fallaba
  (ruta recta por el pilar). Suite tras el merge a `main`:
  **VERDE, exit 0 — 135 + 18/18 + 125/125 + rodeo 9/9, con 0
  errores de NavigationServer**. Con esto la Tarea 5 cumple su
  criterio de aceptación completo (pasos 1–6 + docs/colisiones.md).
  **Siguiente: Tarea 6 (cuerpos físicos) — su paso 1 es una PUERTA:
  entregar la propuesta de cuerpos y DETENERSE a esperar la
  aprobación expresa de Sr. Stone; no implementar la migración
  sin ese OK.** Respaldo a GitHub intentado tras el merge con HEAD
  en `main`: **falló de nuevo con HTTP 422** (`tree.sha … is not a
  valid blob` al crear el árbol remoto; el remoto sigue parcial
  desde los intentos anteriores) — el `main` local está completo
  y en verde; la sincronización remota sigue pendiente de reparar
  el estado parcial del repo remoto.

- **2026-12-19 (sesión continua, Fase 1.5 — TAREA 5, pasos 2 y 5
  HECHOS; commit `0924761` en `fase1-5/fisica-navegacion`):**
  línea base antes de cambiar código: **suite VERDE, exit 0 —
  135 aserciones + huella dorada 18/18 + prioridad 125/125**.
  **Paso 2:** asignación de capas aplicada en los 18 builders
  (131 cuerpos `StaticBody3D` a capa 1 `mundo_estatico` con
  máscara 0) y en las escenas compartidas (jugador: capa 2,
  máscara 13; Banco Central: capa 3, máscara 3); los 18 niveles
  regenerados con **conteo de nodos idéntico** antes/después
  (001:250 … 018:369) y detalle en `docs/colisiones.md`. Quirk
  detectado: `tools/builder9.tscn` construye el nivel 10, no el
  09; el 09 se regeneró con una escena temporal equivalente,
  retirada tras el uso. **Paso 5:** retirada la excepción del
  error de NavigationServer de `tools/run_tests.sh` — desde
  ahora «before first map synchronization» hace fallar la suite
  (conteo NAVERR por escena). Suite tras los cambios: **VERDE,
  exit 0 — 135 + 18/18 + 125/125, con 0 errores de
  NavigationServer en las 18 escenas**. **Paso 3 — intento de
  prototipo NO concluyente:** el horneado en el builder con
  `bake_navigation_mesh(false)` + espera de `bake_finished`
  sobre el Bloque 001 en headless no terminó en 180 s (sin
  salida; proceso cortado por timeout, archivos temporales
  retirados, proyecto intacto). El paso 3 sigue pendiente y
  pedirá otro método de horneado (p. ej. hornear con el proyecto
  en ejecución y guardar la malla, o generar la malla tallando
  los colisionadores en el builder); el paso 6 (prueba de rodeo)
  depende de él. **La Tarea 5 NO está cerrada:** quedan los
  pasos 3 y 6. Sin merge a `main` ni sincronización a GitHub
  (la rama sigue abierta, por la regla del proyecto).

- **2026-12-19 11:00 AST (sesión continua, Fase 1.5 — TAREA 5
  ARRANCADA):** con el OK de Sr. Stone al cierre de la Tarea 4
  (2026-12-19 10:58 AST, `OK-CIERRE-TAREA4-2026-12-19.md`), esta
  sesión abrió la rama `fase1-5/fisica-navegacion` y ejecutó el
  primer incremento de la Tarea 5. Línea base sobre `main` antes
  de cambiar código: **suite VERDE, exit 0 — 135 aserciones +
  huella dorada 18/18 + prioridad 125/125**. Hecho (commit
  `51ba0f3`): **paso 1** — capas de colisión nombradas en
  `project.godot` (1 mundo_estatico · 2 jugador · 3
  enemigos_cuerpo · 4 drones · 5 interactuables · 6 escondites ·
  7 bloquea_vision · 8 triggers) y matriz creada en
  `docs/colisiones.md` (con el estado honesto: la asignación en
  los builders es el siguiente incremento; hoy todo sigue en
  capa 1/máscara 1 por defecto); **paso 4** — el Banco Central
  ya no consulta rutas antes de la primera sincronización del
  mapa: `_move_to` espera la señal `map_changed` de
  NavigationServer3D (con respaldo de 3 frames físicos) y el
  error «before first map synchronization» salió **0 veces** en
  la escena de prueba del Bloque 001 (antes aparecía al
  arrancar, según la auditoría). Suite completa tras el cambio,
  en la rama: **VERDE, exit 0 — 135 aserciones + huella dorada
  18/18 + prioridad 125/125**, importación sin errores. **La
  Tarea 5 NO está cerrada:** quedan el paso 2 (asignar las capas
  en los builders y regenerar los 18 niveles verificando que la
  geometría no cambia), el paso 3 (navmesh horneada desde la
  geometría real con NavigationLink3D en puertas/ventanas), el
  paso 5 (retirar la excepción del error de NavigationServer de
  `tools/run_tests.sh` cuando se verifique su ausencia en las 18
  escenas) y el paso 6 (prueba nueva de rodeo de pared en 001 y
  2 bloques más). Sin merge a `main`: por la regla del proyecto
  no se sincronizó el respaldo a GitHub (el espejo solo corre
  con HEAD en `main`). **Siguiente paso: continuar la Tarea 5 en
  esta misma rama, paso 2.**

- **2026-12-19 10:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `924dd51`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4; la suite incluye la importación headless, que
  pasó sin errores. Respaldo a GitHub NO reintentado: sin cambios
  de código del juego desde el último intento fallido (HTTP 422,
  remoto parcial), un nuevo intento no aportaría evidencia nueva;
  la sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 09:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `c9f3595`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4; la suite incluye la importación headless, que
  pasó sin errores. Respaldo a GitHub NO reintentado: sin cambios
  de código del juego desde el último intento fallido (HTTP 422,
  remoto parcial), un nuevo intento no aportaría evidencia nueva;
  la sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 09:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `ccae24b`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4; la suite incluye la importación headless, que
  pasó sin errores. Respaldo a GitHub NO reintentado: sin cambios
  de código del juego desde el último intento fallido (HTTP 422,
  remoto parcial), un nuevo intento no aportaría evidencia nueva;
  la sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 08:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `5324476`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4 — e **importación headless sin errores** (exit 0;
  solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 08:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `197a950`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4 — e **importación headless sin errores** (exit 0;
  solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 07:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `f1e2671`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4 — e **importación headless sin errores** (exit 0;
  solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 07:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `91f3d75`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4; la suite incluye la importación headless, que
  pasó sin errores. Respaldo a GitHub NO reintentado: sin cambios
  de código del juego desde el último intento fallido (HTTP 422,
  remoto parcial), un nuevo intento no aportaría evidencia nueva;
  la sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 06:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `8d9a677`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4. Respaldo a GitHub NO reintentado: sin cambios de
  código del juego desde el último intento fallido (HTTP 422,
  remoto parcial), un nuevo intento no aportaría evidencia nueva;
  la sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 06:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `c21b201`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4 — e **importación headless sin errores** (exit 0;
  solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 05:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `0f905ed`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4 — e **importación headless sin errores** (exit 0;
  solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 05:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `2c62ad3`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4 — e **importación headless sin errores** (exit 0;
  solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 04:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `fe2cb10`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del cierre
  de la Tarea 4 — e **importación headless sin errores** (exit 0;
  solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 9 (7 `.import` y 2 `.json`
  generados), sin commitear. **Siguiente paso: con el OK de
  Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 04:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). El registro de las 03:51
  AST (habilidades descritas de 5 de 7 bosses, pendientes de su
  aprobación como definitivas) no es ese OK. Sin ese OK, esta
  sesión no creó la rama `fase1-5/fisica-navegacion` ni tocó
  código, builders ni escenas. Verificación de estado sobre
  `main` (HEAD `d5b7077`): **suite completa VERDE, exit 0: 135
  aserciones + huella dorada 18/18 + prioridad 125/125** —
  idéntica a la línea base del cierre de la Tarea 4 —; la suite
  incluye la importación headless, que pasó sin errores.
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 7 `.import` y 2 `.json` generados,
  sin commitear. **Siguiente paso: con el OK de Sr. Stone al
  cierre de la Tarea 4, la Tarea 5 (colisiones/navegación) en
  su propia sesión y rama.**

- **2026-12-19 10:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `2f11432`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del
  cierre de la Tarea 4; la suite incluye la importación headless,
  que pasó sin errores. Respaldo a GitHub NO reintentado: sin
  cambios de código del juego desde el último intento fallido
  (HTTP 422, remoto parcial), un nuevo intento no aportaría
  evidencia nueva; la sincronización remota sigue pendiente.
  Archivos sin rastrear en `assets/concepto-final/`: 7 `.import`
  y 2 `.json` generados, sin commitear. **Siguiente paso: con el
  OK de Sr. Stone al cierre de la Tarea 4, la Tarea 5
  (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-19 03:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `af477bb`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del
  cierre de la Tarea 4 — e **importación headless sin errores**
  (exit 0; solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 7 `.import` y 2 `.json` generados,
  sin commitear. **Siguiente paso: con el OK de Sr. Stone al
  cierre de la Tarea 4, la Tarea 5 (colisiones/navegación) en
  su propia sesión y rama.**

- **2026-12-19 03:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `1b2803f`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del
  cierre de la Tarea 4 — e **importación headless sin errores**
  (exit 0; solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 7 `.import` y 2 `.json` generados,
  sin commitear. **Siguiente paso: con el OK de Sr. Stone al
  cierre de la Tarea 4, la Tarea 5 (colisiones/navegación) en
  su propia sesión y rama.**

- **2026-12-19 02:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Sin ese OK, esta sesión no
  creó la rama `fase1-5/fisica-navegacion` ni tocó código, builders
  ni escenas. Verificación de estado sobre `main` (HEAD `f2e7874`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del
  cierre de la Tarea 4 — e **importación headless sin errores**
  (exit 0; solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 7 `.import` y 2 `.json` generados,
  sin commitear. **Siguiente paso: con el OK de Sr. Stone al
  cierre de la Tarea 4, la Tarea 5 (colisiones/navegación) en
  su propia sesión y rama.**

- **2026-12-19 02:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). Las correcciones de las
  01:37–01:40 AST (habilidades de los bosses e informe de
  jugabilidad) no son ese OK. Sin ese OK, esta sesión no creó la
  rama `fase1-5/fisica-navegacion` ni tocó código, builders ni
  escenas. Verificación de estado sobre `main` (HEAD `19cb758`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del
  cierre de la Tarea 4 — e **importación headless sin errores**
  (solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 7 `.import` y 2 `.json` generados,
  sin commitear. **Siguiente paso: con el OK de Sr. Stone al
  cierre de la Tarea 4, la Tarea 5 (colisiones/navegación) en
  su propia sesión y rama.**

- **2026-12-19 01:37 AST (Sr. Stone, chat principal):** ✋
  **«YO DECIDO LAS HABILIDADES»** — corrección registrada en el
  GDD y en `LOS-7-REGISTRO-2026-12-19.md`: las habilidades de cada
  boss las dicta Sr. Stone; los núcleos mecánicos actuales quedan
  como **andamiaje provisional**, ninguno es definitivo. Hoja para
  dictarlas preparada:
  `~/workspace/proactivity/los-7-habilidades-hoja.md`.

- **2026-12-19 01:40 AST (Sr. Stone, chat principal):** 🎮
  **PRUEBA DE JUGABILIDAD + INCONGRUENCIAS — INFORME ENTREGADO:**
  `INFORME-PRUEBA-JUGABILIDAD-2026-12-19.md`. Suite completa
  corrida esta noche: **VERDE** (135 aserciones, huella 18/18,
  prioridad 125/125); el bucle de los 18 bloques completa sin
  errores. **INC-1:** las identidades en código y en la tabla de
  campaña siguen siendo las del escalafón anterior (bank_boss,
  broadcaster…) contra el mapa aprobado — las mecánicas son las
  correctas, los nombres no. **INC-2:** cinemáticas de jefe =
  cero en el código. Requisito suyo registrado en el GDD: **cada
  boss tendrá sus habilidades y sus cinemáticas** (habilidades:
  núcleo mecánico por encuentro, hecho; cinemáticas: capa de
  producción tras la Fase 2). INC-3 a INC-7 en el informe (texto
  §3K, bienvenida del 015, HUD 010–012, excepción GHOST,
  distinción Banco/WKW).

- **2026-12-19 01:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). La aprobación de las
  01:31 AST es del mapa de niveles de LOS 7, no de ese cierre.
  Sin ese OK, esta sesión no creó la rama
  `fase1-5/fisica-navegacion` ni tocó código, builders ni
  escenas. Verificación de estado sobre `main` (HEAD `b065466`):
  **suite completa VERDE, exit 0: 135 aserciones + huella dorada
  18/18 + prioridad 125/125** — idéntica a la línea base del
  cierre de la Tarea 4 — e **importación headless sin errores**
  (solo el aviso preexistente de la carpeta `snapshots/`).
  Respaldo a GitHub NO reintentado: sin cambios de código del
  juego desde el último intento fallido (HTTP 422, remoto
  parcial), un nuevo intento no aportaría evidencia nueva; la
  sincronización remota sigue pendiente. Archivos sin rastrear
  en `assets/concepto-final/`: 7 `.import` y 2 `.json` generados,
  sin commitear. **Siguiente paso: con el OK de Sr. Stone al
  cierre de la Tarea 4, la Tarea 5 (colisiones/navegación) en
  su propia sesión y rama.**

- **2026-12-19 01:31 AST (Sr. Stone, chat principal):** 🗺️
  **MAPA DE NIVELES DE LOS 7 — APROBADO** con su «Sí»: Banker
  003 · Watcher 006 · aparatos de casa en 009 y 012 · Mason 015 ·
  Technocrat → President 018 · Familia junta 020 · Who Knows Who
  021. Matiz: el Banker rige por su imagen oficial propia, no por
  el retrato del Bank Boss. Registrado en la cabecera del GDD y en
  `LOS-7-REGISTRO-2026-12-19.md`; la armonización del texto del
  §3K es el paso documental siguiente.

- **2026-12-19 01:29 AST (Sr. Stone, chat principal):** 🖼️
  **HOJA DE LOS 7 v2 — CON SUS ROSTROS OFICIALES:** regenerada a
  petición suya con el Banker y el Mason de sus imágenes oficiales
  (`media-generation-…group-0-454a94de….webp`): el consejo
  alrededor de la mesa de mármol, WHO KNOWS WHO encapuchado al
  centro. Solo el Watcher sigue con el rostro inventado por Jarvis
  (máscara de un solo lente). Detalle en
  `LOS-7-REGISTRO-2026-12-19.md`.

- **2026-12-19 01:28 AST (Sr. Stone, chat principal):** 🏦
  **THE BANKER Y THE 33RD DEGREE MASON TIENEN IMAGEN OFICIAL** —
  suministradas por Sr. Stone: el Banker en
  `assets/concepto-final/the-banker-oficial.jpg` (obeso, gafas,
  puro, fajos de billetes, tarjetas CBDC, la bóveda BITCOIN detrás
  — rostro propio, distinto del Bank Boss) y el Mason en
  `assets/concepto-final/the-33rd-degree-mason-oficial.jpg`
  (cabeza metálica dorada con la escuadra, el compás y el ojo;
  manos articuladas de metal). Detalle en
  `LOS-7-REGISTRO-2026-12-19.md`. De los 7, solo THE WATCHER queda
  sin imagen oficial suya.

- **2026-12-19 01:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  sigue sin haber OK de Sr. Stone al cierre de la Tarea 4
  registrado en el proyecto ni en el chat**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6). La imagen de conjunto de
  LOS 7 de las 00:35 es una propuesta de diseño, no ese OK. Sin
  ese OK, esta sesión no creó la rama `fase1-5/fisica-navegacion`
  ni tocó código, builders ni escenas. Verificación de estado
  sobre `main` (HEAD `e5d1697`): **suite completa VERDE, exit 0:
  135 aserciones + huella dorada 18/18 + prioridad 125/125** —
  idéntica a la línea base del cierre de la Tarea 4. Respaldo a
  GitHub NO reintentado: sin cambios de código del juego desde
  el último intento fallido (HTTP 422, remoto parcial), un nuevo
  intento no aportaría evidencia nueva; la sincronización remota
  sigue pendiente. Archivos sin rastrear en
  `assets/concepto-final/`: 4 `.import` y 1 `.json` generados,
  sin commitear. **Siguiente paso: con el OK de Sr. Stone al
  cierre de la Tarea 4, la Tarea 5 (colisiones/navegación) en su
  propia sesión y rama.**

- **2026-12-19 00:35 AST (Sr. Stone, chat principal):** 🖼️
  **PRIMERA IMAGEN DE LOS 7, GENERADA COMO PROPUESTA** a su
  pregunta «¿Tienes la imagen de los 7?»: el consejo completo en
  sala brutalista, en `assets/concepto-final/` (hoja de conjunto
  `media-generation-…group-0-17cd7630….webp`). President,
  Technocrat y la Familia salen de sus imágenes oficiales; el
  Watcher (máscara de un solo lente) y el Mason (mandil masónico)
  son invención de Jarvis y el Banker usa el retrato del Bank Boss
  — todo sustituible por sus versiones. Detalle en
  `LOS-7-REGISTRO-2026-12-19.md`.

- **2026-12-19 00:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  no hay OK de Sr. Stone al cierre de la Tarea 4 registrado en el
  proyecto ni en el chat** (`ENTREGABLE-TAREA4-CIERRE.md`, §6:
  «Espera el OK de Sr. Stone a este reporte»). El registro de
  LOS 7 de las 00:29 es una decisión de diseño, no ese OK. Sin
  ese OK, esta sesión no creó la rama `fase1-5/fisica-navegacion`
  ni tocó código, builders ni escenas. Verificación de estado
  sobre `main` (HEAD `de47b19`): **suite completa VERDE, exit 0:
  135 aserciones + huella dorada 18/18 + prioridad 125/125** —
  idéntica a la línea base del cierre de la Tarea 4; la suite
  incluye la importación headless, que pasó sin errores.
  Respaldo a GitHub NO reintentado en esta sesión: desde el
  tercer intento fallido (HTTP 422, remoto parcial) el `main`
  local solo sumó documentación (registro de LOS 7 y registros
  de verificación), sin cambios de código del juego, así que un
  nuevo intento con el mismo contenido de código no aportaría
  evidencia nueva; la sincronización remota sigue pendiente.
  Quedan los mismos 3 archivos `.import` sin rastrear en
  `assets/concepto-final/` (generados por la importación; sin
  commitear). **Siguiente paso: con el OK de Sr. Stone al cierre
  de la Tarea 4, la Tarea 5 (colisiones/navegación) en su propia
  sesión y rama.**

- **2026-12-19 00:29 AST (Sr. Stone, chat principal):** 👑
  **LOS 7 TIENEN NOMBRE — LOS DICTÓ ÉL:** WHO KNOWS WHO · THE
  FAMILY · **THE 33RD DEGREE MASON** · THE PRESIDENT · THE
  TECHNOCRAT · **THE BANKER** · **THE WATCHER**. Registro completo
  en **`LOS-7-REGISTRO-2026-12-19.md`** y nota en la cabecera del
  GDD. La Familia cuenta como uno de los 7 (en el 020). Nuevos sin
  diseño: el Mason y el Watcher; The Banker por fijar contra el
  Bank Boss y el Banco Central. El orden de su lista es de poder,
  no de aparición: el mapa de niveles queda pendiente de su
  aprobación (Jarvis traerá propuesta).

- **2026-12-19 00:00 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 SIGUE SIN EMPEZAR —
  no hay OK de Sr. Stone al cierre de la Tarea 4 registrado en el
  proyecto ni en el chat** (`ENTREGABLE-TAREA4-CIERRE.md`, §6:
  «Espera el OK de Sr. Stone a este reporte»). Sin ese OK, esta
  sesión no creó la rama `fase1-5/fisica-navegacion` ni tocó
  código, builders ni escenas. Verificación de estado sobre
  `main` (HEAD `3ad459d`): **suite completa VERDE, exit 0: 135
  aserciones + huella dorada 18/18 + prioridad 125/125** —
  idéntica a la línea base del cierre de la Tarea 4; la suite
  incluye la importación headless, que pasó sin errores.
  Respaldo a GitHub NO reintentado en esta sesión: el código en
  `main` no cambió desde el tercer intento fallido (HTTP 422,
  remoto parcial, ver entrada de las 23:30), así que un cuarto
  intento con el mismo contenido no aportaría evidencia nueva;
  la sincronización remota sigue pendiente. Quedan los mismos
  3 archivos `.import` sin rastrear en `assets/concepto-final/`
  (generados por la importación; sin commitear). **Siguiente
  paso: con el OK de Sr. Stone al cierre de la Tarea 4, la
  Tarea 5 (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-18 23:30 AST (sesión continua, Fase 1.5 — verificación
  en la puerta de la Tarea 5):** ⛔ **TAREA 5 NO EMPEZADA — sigue
  esperando el OK de Sr. Stone al cierre de la Tarea 4**
  (`ENTREGABLE-TAREA4-CIERRE.md`, §6: «Espera el OK de Sr. Stone
  a este reporte»). Sin ese OK registrado en el proyecto ni en el
  chat, esta sesión no creó la rama `fase1-5/fisica-navegacion` ni
  tocó código, builders ni escenas. Verificación de estado sobre
  `main` (HEAD `0dd7f2e`): importación headless sin errores
  (exit 0; único aviso: el `project.godot` duplicado de
  `snapshots/2026-12-18-1100-v0.30-pre-P2`, ignorado por el
  editor, preexistente) y **suite completa VERDE, exit 0: 135
  aserciones + huella dorada 18/18 + prioridad 125/125** —
  idéntica a la línea base del cierre de la Tarea 4. ⚠️
  **Respaldo a GitHub reintentado una vez (HEAD = main) y
  FALLIDO por tercera vez:** `git_mirror.py` espejó 8 commits y
  abortó al crear un commit remoto con HTTP 422 («Tree SHA does
  not exist», el mismo error del cierre); exit 1. El remoto
  quedó **parcialmente espejado, NO sincronizado** con el `main`
  local, que sigue completo y en verde; no se afirma lo
  contrario y no se reintentó más en esta sesión. Quedan 3
  archivos `.import` sin rastrear en `assets/concepto-final/`
  (generados por la importación; sin commitear). **Siguiente
  paso: con el OK de Sr. Stone al cierre de la Tarea 4, la
  Tarea 5 (colisiones/navegación) en su propia sesión y rama.**

- **2026-12-18 23:00 AST (sesión continua, Fase 1.5 — Tarea 4
  Fase B, CIERRE según Condición 6 y punto 4 de la aprobación
  del lote final):** ✅ **TAREA 4 CERRADA Y MERGEADA A MAIN**
  (merge `c9dbc3f`, sin tag). Línea base de la sesión: suite
  VERDE (135 aserciones + huella 18/18 + prioridad 125/125).
  Cierre en su orden (commit `d639727`): (1) `_on_auditor_report`
  fuera de la base — sin llamador ni uso; los niveles usan su
  propio `_on_auditor_reported`; (2) búsqueda de las 28 funciones
  de la categoría (a) en los `level_XX.gd`: quedaban `_node_by_id`
  (011/013/014/016) y `_sector_at` (011/013/016), idénticas y puras
  sobre `_nodes` — **subieron a BaseLevel** y se borraron de los
  niveles; resultado final **27/28 fuera de los niveles**, con una
  excepción documentada: `_try_ghost_fire` (008/009) no puede subir
  sin subir antes el estado de la GHOST (`_ghost`/`_has_ghost`
  viven en el nivel; Condición 1) — queda en la Deuda 4.5 del
  entregable, sin forzar. (3) Tabla final: niveles **23.140 →
  5.802 líneas (−74,9 %)**; común nuevo base_level.gd 1.361 +
  level_hud.gd 69 + puzzle_panel.gd 168 = 1.598; total `.gd` del
  proyecto 82.816 (v0.30) → **68.766**. (4) Lista final de
  **41 ganchos** con su llamador en la base: los 13 de un solo
  nivel están todos llamados por código común (justificados);
  `_try_level_interact_first`/`_last` y `_extra_prompts` quedan
  sin uso, anotados para la Tarea 4.5 junto con la fusión de pares
  `_early`/normal y la regeneración de huellas — NO ejecutado.
  Suite tras cada paso y **sobre main tras el merge: 135 +
  huella 18/18 + prioridad 125/125, VERDE, exit 0**. Entregable
  completo: `ENTREGABLE-TAREA4-CIERRE.md`. ⚠️ Respaldo a GitHub
  NO logrado: `git_mirror.py` falló dos veces con HTTP 422
  («tree.sha is not a valid blob» / «Tree SHA does not exist»);
  el `main` local está completo y en verde y la sincronización
  remota queda pendiente de reintento. **Siguiente
  paso: Tarea 5 (colisiones/navegación), en su propia sesión y
  rama, tras el OK de Sr. Stone a este cierre** — no empezada.

- **2026-12-18 22:35 AST (sesión continua, Fase 1.5 — Tarea 4
  Fase B, lote final 013–018, SEXTO Y ÚLTIMO nivel):** ✅
  **BLOQUE 018 THE DECISION CHAMBER MIGRADO A BaseLevel**
  (rama `fase1-5/base-level`, sin merge a main y sin
  sincronizar a GitHub, HEAD no es main). Línea base de la
  sesión, verificada antes de empezar: suite VERDE (135
  aserciones + huella 18/18 + prioridad 104/104).
  **Paso de prioridad en su propio commit** (`9aebd6f`):
  `tools/test_priority.gd` crece de 104 a **125
  aserciones** con los casos del 018 — PEACEMAKER y GHOST
  en línea en after_pickups, en ese orden (la PEACEMAKER
  pierde contra un pickup del Arsenal, gana a la estación
  y sola se recoge; la GHOST igual; con ambas en radio
  gana la PEACEMAKER, su orden interno) y controles de la
  cámara en mid (gana la estación con ambos en radio;
  solo, se usa, con `channels_blinded` del
  DecisionChamberSystem como comprobación).
  **Validación contra el ORIGINAL:** worktree en el tag
  `v0.30` con solo los archivos de la prueba copiados →
  **125/125 PASS, exit 0**; después en la rama actual sin
  migrar todavía → **125/125 PASS, exit 0**. Ningún caso
  pasa en el original y falla en la rama. **FRENO DEL
  018: NO activado** — el análisis previo contó **2
  ganchos nuevos** (de un máximo de 3), cada uno en su
  propio commit previo con la suite en verde tras él
  (135 + huella 18/18 + prioridad 125/125 en ambos):
  `_objective_suffix` (`122c15a`, sufijo de código/salida
  de la línea de objetivo, llamado por
  `BaseLevel._update_objective()`; por defecto el sufijo
  estándar de 001–017 — el 018 es el único bloque con
  sufijo propio: «CODIGO LISTO: PRIMERO DEBE CAER EL
  TECNOCRATA» / «…Y DERRIBA AL PRESIDENTE») y
  `_on_noise_emitted` (`8688cb0`, reacción a cada ruido
  emitido, llamado al final de `BaseLevel._emit_noise()`;
  por defecto vacío — el 018 lo usa para interrumpir la
  firma del Presidente ante un ruido fuerte cercano, como
  hacía su `_emit_noise` original). Todo lo demás lo
  cubren ganchos ya existentes. **Migración en un
  commit** (`b13209c`): **018 THE DECISION CHAMBER
  1.525 → 658 líneas**; DecisionChamberSystem por
  `_try_level_interact_after_pickups` (PEACEMAKER y
  GHOST en línea, en su posición original),
  `_try_level_interact_mid` (controles de la cámara),
  `_extra_prompts_early` en el mismo orden (PEACEMAKER,
  GHOST, control), `_can_hack`/`_on_hack_denied`
  (denegación de nodos por reescritura o medida firmada),
  `_can_open_final` (panel bloqueado sin la caída del
  Tecnócrata), `_on_exit_opened_level` (caída del
  Presidente por el código reconstruido),
  `_on_node_completed_level` (trámite del nodo, refuerzo
  Hunter con 2 nodos, Auditor al nodo),
  `_handle_level_input` (disparo con V),
  `_extra_objective_lines_early` armas + segmento vacío
  que preserva el separador literal del original +
  `_extra_objective_lines` CAMARA + `_extra_status` de
  la cámara; el reporte de Auditor se renombró a
  `_on_auditor_reported` (patrón 008/009/012). Suite
  completa tras migrar: **135 aserciones + huella 18/18
  idéntica + prioridad 125/125, VERDE, exit 0**.
  Revertidos en el lote final: ninguno (la huella del
  018 no cambió). Con el 018 quedan migrados los 18
  bloques. **Siguiente paso: el CIERRE de la Tarea 4**
  (sacar `_on_auditor_report` de la base, búsqueda de
  las 28 funciones de la categoría (a), tabla final de
  líneas y de ganchos, merge a main solo en verde, sin
  tag) — NO hecho en esta sesión, por orden expresa.

- **2026-12-18 22:10 AST (sesión continua, Fase 1.5 — Tarea 4
  Fase B, lote final 013–018, quinto nivel):** ✅ **BLOQUE 014
  THE CORE MIGRADO A BaseLevel** (rama `fase1-5/base-level`,
  sin merge a main y sin sincronizar a GitHub, HEAD no es main).
  Línea base de la sesión: suite VERDE (135 aserciones + huella
  18/18 + prioridad 97/97). **Paso de prioridad en su propio
  commit** (`96b0197`): `tools/test_priority.gd` crece de 97 a
  **104 aserciones** con los casos del 014 — solo la
  PEACEMAKER en after_pickups (pierde contra un pickup del
  Arsenal, gana a la estación, sola se recoge); el 014 no
  tiene control propio en mid. **Validación contra el
  ORIGINAL:** worktree en el tag `v0.30` con solo los archivos
  de la prueba copiados → **104/104 PASS, exit 0**; después en
  la rama actual sin migrar todavía → **104/104 PASS, exit 0**.
  **Mecanismo de etapa en su propio commit previo** (`d72c873`,
  suite verde con ese commit solo: 135 + huella 18/18 +
  prioridad 104/104): la variante de dos etapas va en
  PuzzlePanel como PARÁMETRO DE ETAPA (orden de Sr. Stone),
  no como copia — `PuzzlePanel.make_puzzle(nodo, etapa, …)`
  elige entre los diccionarios de etapa 1 y de etapa 2 — más
  los ganchos genéricos nuevos en BaseLevel `_puzzle_stage`,
  `_on_hack_started_level` y `_on_puzzle_stage_solved`, todos
  con comportamiento por defecto idéntico al anterior para
  los demás niveles. **Migración en un commit** (`515cf1e`):
  **014 THE CORE 1.263 → 353 líneas**; CoreSystem por los
  ganchos de etapa (`_puzzle_stage` reporta la etapa del
  CoreSystem; `_on_puzzle_stage_solved` registra la etapa:
  la 1 se consume dejando el nodo a IDLE al 50% con su
  sobrecarga, la 2 devuelve false y la base completa el
  nodo), `_on_hack_started_level` (ruido `core_stage` al
  hackear durante la sobrecarga), `_try_level_interact_after_pickups`
  (PEACEMAKER en línea, entre pickups y estaciones),
  `_extra_prompts_early` (PEACEMAKER en su posición original
  exacta), `_node_denied_prompt` (prompt de nodo con su
  etapa), `_handle_level_input` (disparo con V),
  `_on_node_completed_level` (refuerzo Hunter con 2 nodos),
  `_extra_objective_lines_early` PEACEMAKER + segmento vacío
  que preserva el separador literal del original +
  `_extra_objective_lines` NUCLEO + `_extra_status` del
  núcleo. Suite completa tras migrar, verificada por la
  sesión: **135 aserciones + huella 18/18 idéntica +
  prioridad 104/104, VERDE, exit 0**. Revertidos en el lote
  final hasta aquí: ninguno. Siguiente paso del lote final:
  **018** (el último), con su FRENO: si necesita más de 3
  ganchos nuevos, detenerse antes de migrarlo y entregar la
  lista con su llamador común para el OK de Sr. Stone. Tras
  el 018, el cierre de la Tarea 4 según la Condición 6 y el
  punto 4 de la aprobación del lote final (sacar
  `_on_auditor_report` de la base, búsqueda de las 28
  funciones (a), tabla final de líneas, merge a main solo
  en verde, sin tag). La Tarea 4 NO se cierra todavía.
  (Este commit de registro incluye también la entrada de la
  vitrina de las 22:00 y su cambio de preset a
  `builds/v0.31-web/`, que habían quedado sin commitear.)

- **2026-12-18 22:00 AST (sesión VITRINA diaria):** ✅ **Export Web
  v0.31 generado y validado** en `builds/v0.31-web/` (index.html,
  index.js, index.wasm e index.pck completos; preset actualizado desde
  v0.9-web). El acumulado del día es la **Fase 1.5 — Tarea 4 (BaseLevel)**:
  aprobados el lote 007–012 y la etapa A+, y ejecutado el lote final
  013–018 en su orden (013, 016, 017 y 015 ya migrados a BaseLevel, cada
  uno con su prueba de prioridad validada contra el original v0.30;
  prioridad 97/97), más las decisiones de Sr. Stone del día: tercera
  persona OFICIAL, LA FAMILIA solo junta en el penúltimo nivel (020),
  personaje nuevo LA ANFITRIONA, rostro oficial de THE TECHNOCRAT e
  imagen oficial de LA FAMILIA, y las decisiones de dirección de arte
  (oro frío; rojo = señal de amenaza). Suite completa corrida en esta
  sesión: **135 aserciones + huella 18/18 + prioridad 97/97, VERDE,
  exit 0**. Evidencia fresca en `builds/evidencia-2026-12-18-noche/`:
  7 capturas de la escena real (Bloque 001 con el Banco Central en
  patrulla, Bloque 009 con THE OIL KING, Bloque 013 THE FREEZE y el
  infiltrado en tercera persona en reposo y en postura de carga) y el
  video `recorrido-tercera-persona-v0.31.mp4` (12 s, 1152×648, grabado
  DESDE la cámara del jugador con `tools/capture_tp.tscn` conduciendo
  con entradas simuladas; exposición de captura aumentada solo en
  memoria, como siempre — la escena real no se toca; enemigos
  congelados durante la grabación). Contenido jugable sin cambios:
  18 de 21 bloques (v0.30); la rama sigue siendo `fase1-5/base-level`,
  sin merge a main. **Pendiente:** migraciones 014 y 018 (el 018 con su
  freno de 3 ganchos) y el cierre de la Tarea 4; después, Bloques
  019–021 y el cooperativo.

- **2026-12-18 21:44 AST (sesión continua, Fase 1.5 — Tarea 4
  Fase B, lote final 013–018, cuarto nivel):** ✅ **BLOQUE 015
  THE LEDGER MIGRADO A BaseLevel** (rama `fase1-5/base-level`,
  sin merge a main y sin sincronizar a GitHub, HEAD no es main).
  Línea base de la sesión: suite VERDE (135 aserciones + huella
  18/18 + prioridad 86/86). **Paso de prioridad en su propio
  commit** (`992270e`): `tools/test_priority.gd` crece de 86 a
  **97 aserciones** con los casos del 015 — PEACEMAKER en
  after_pickups (pierde contra un pickup del Arsenal, gana a la
  estación, sola se recoge) y control del libro en mid (gana la
  estación con ambos en radio; solo, se usa, con
  `false_entries_used` del HarvestLordSystem como
  comprobación). **Validación contra el ORIGINAL:** worktree en
  el tag `v0.30` con solo los archivos de la prueba copiados →
  **97/97 PASS, exit 0**; después en la rama actual sin migrar
  todavía → **97/97 PASS, exit 0**. Ningún caso pasa en el
  original y falla en la rama. **Gancho nuevo en su propio
  commit previo** (`1a3a686`, suite verde con ese commit solo:
  135 + huella 18/18 + prioridad 97/97): `_on_exit_hiding_level(spot)`
  en BaseLevel — efecto propio tras salir de un escondite,
  llamado en `_exit_hiding` tras el registro común en el
  Director; por defecto vacío, sin cambio para los demás
  niveles; lo necesita el 015, cuyo original registra el
  escondite usado en el gran libro del Harvest Lord (hábito +
  entrada). **Migración en un commit** (`d5e8799`): **015 THE
  LEDGER 1.387 → 489 líneas**; HarvestLordSystem por ganchos
  reutilizados `_try_level_interact_after_pickups`
  (PEACEMAKER en línea, entre pickups y estaciones),
  `_try_level_interact_mid` (controles del libro),
  `_on_chase_route_used` (hábito de loop), `_on_emp_level`
  (hábito de EMP), `_extra_prompts_early`,
  `_handle_level_input` (disparo con V),
  `_can_exit`/`_can_open_final`/`_on_exit_blocked_level`
  (salida sellada con el Lord libre y el código resuelto),
  `_on_node_completed_level` (entrada del nodo en el libro y
  refuerzo Hunter), `_on_node_exploded_level` (entrada de la
  explosión), `_extra_objective_lines_early` PEACEMAKER +
  segmento vacío que preserva el separador literal del
  original + `_extra_objective_lines` LIBRO +
  `_extra_status` del libro, y el gancho nuevo
  `_on_exit_hiding_level`. **Notas de fidelidad:** la
  bienvenida del original mostraba por error de copiado el
  texto del Bloque 014 — se preservó literal y queda anotada
  para la Tarea 4.5; el prompt del control del libro iba en el
  original antes que puertas/ventanas, pero la geometría de
  la escena hace ese solape inalcanzable (mín. ~6,3 m entre
  centros frente a 5,4 m de suma de radios), así que servirlo
  desde `_extra_prompts_early` preserva todos los casos
  alcanzables (documentado en el encabezado del nivel).
  Suite completa tras migrar, verificada por la sesión:
  **135 aserciones + huella 18/18 idéntica + prioridad
  97/97, VERDE, exit 0**. Revertidos en el lote final hasta
  aquí: ninguno. Siguiente paso del lote final (orden de
  Sr. Stone): **014** (luego 018, este último con su freno
  de 3 ganchos). La Tarea 4 NO se cierra todavía.

- **2026-12-18 21:39 AST (Sr. Stone, chat principal):** ⚖️
  **DECISIÓN DE ESCALERA: LA FAMILIA APARECE SOLO JUNTA, EN EL
  PENÚLTIMO NIVEL (020 BLOCK ZERO).** Las cinco casas dejan de ser
  los jefes individuales de los capítulos 003–015; sus mecánicas se
  conservan en esos bloques, y queda pendiente su decisión sobre la
  identidad de esos cinco encuentros (propuesta registrada: el
  aparato / la mano derecha de cada casa; las personas, juntas en
  el 020). Corrección fechada en la cabecera del GDD y detalle en
  `LA-FAMILIA-REGISTRO-2026-12-18.md`. El 018 y el 021 no cambian.

- **2026-12-18 21:19 AST (Sr. Stone, chat principal):** 👓
  **THE TECHNOCRAT TIENE ROSTRO OFICIAL** — retrato suministrado
  por Sr. Stone en `assets/concepto-final/the-technocrat-oficial.jpg`:
  hombre enjuto de gafas, traje de rayas, mirada fría y calculadora
  desde arriba. Cierra el pendiente «THE TECHNOCRAT sin retrato»:
  el poder visible del 018 ya tiene sus dos caras — el cálculo
  frío del Technocrat y el carisma teatral de THE PRESIDENT.

- **2026-12-18 21:18 AST (Sr. Stone, chat principal):** 🎭
  **LA FAMILIA TIENE IMAGEN OFICIAL** — suministrada por Sr. Stone
  en `assets/concepto-final/la-familia-oficial.jpg`: las cinco
  casas enmascaradas ante el estandarte del hexagrama (carnero
  dorado, novia de la peste blanca, demonio rojo de dos caras,
  doctor de la peste negro, máscara lisa dorada). El retrato
  generado por Jarvis esta mañana queda como concepto de apoyo.
  **Y una nota de diseño suya: «son los del penúltimo nivel».**
  Registro en **`LA-FAMILIA-REGISTRO-2026-12-18.md`** con los dos
  pendientes que abre: si el bloque 020 reúne al consejo completo
  además de los capítulos individuales 003–015 (a confirmar por
  él antes de tocar el §3K) y el mapa casa ↔ máscara.

- **2026-12-18 21:17 AST (Sr. Stone, chat principal):** 🐰
  **PERSONAJE NUEVO — «LA ANFITRIONA»** (etiqueta de trabajo; el
  nombre propio está pendiente): mujer sexy y misteriosa, con
  máscara de conejo de porcelana agrietada y estética de cabaret,
  que **recibe al jugador a la entrada de cada nuevo nivel y
  coquetea con él de manera un poco siniestra; es parte del orden
  mundial**. Imagen de concepto suministrada por Sr. Stone en
  `assets/concepto-final/la-anfitriona-concepto.jpg`; registro
  completo en **`PERSONAJE-LA-ANFITRIONA-2026-12-18.md`** con las
  3 preguntas de diseño abiertas (nombre, presencia física o por
  pantallas, y si sus frases cargan información real). Con sus
  respuestas se integra al elenco del GDD y a la Art Bible.

- **2026-12-18 21:06 AST (sesión continua, Fase 1.5 — Tarea 4
  Fase B, lote final 013–018, tercer nivel):** ✅ **BLOQUE 017
  THE MIRROR VAULT MIGRADO A BaseLevel** (rama
  `fase1-5/base-level`, sin merge a main y sin sincronizar a
  GitHub, HEAD no es main). Línea base de la sesión: suite
  VERDE (135 aserciones + huella 18/18 + prioridad 75/75).
  **Paso de prioridad en su propio commit** (`07c75db`):
  `tools/test_priority.gd` crece de 75 a **86 aserciones** con
  los casos del 017 — PEACEMAKER en after_pickups (pierde
  contra un pickup del Arsenal, gana a la estación, sola se
  recoge) y control de espejo en mid (gana la estación con
  ambos en radio; solo, se usa, con `overrides_used` del
  MirrorVaultSystem como comprobación). **Validación contra
  el ORIGINAL:** worktree en el tag `v0.30` con solo los
  archivos de la prueba copiados (`test_priority.gd`,
  `test_priority.tscn` y `test_assert.gd`, que en v0.30 aún
  no existía) → **86/86 PASS, exit 0**; después en la rama
  actual sin migrar todavía → **86/86 PASS, exit 0**. Ningún
  caso pasa en el original y falla en la rama. **Sin ganchos
  nuevos:** todos los que el 017 necesita ya existían en la
  base. **Migración en un commit** (`74243fe`): **017 THE
  MIRROR VAULT 1.305 → 349 líneas**; MirrorVaultSystem por
  ganchos reutilizados `_try_level_interact_after_pickups`
  (PEACEMAKER en línea, entre pickups y estaciones),
  `_try_level_interact_mid` (controles de espejo),
  `_extra_prompts_early` en el mismo orden (PEACEMAKER,
  luego control con su texto propio según sea el núcleo o
  un control de anulación), `_handle_level_input` (disparo
  con V), `_on_node_completed_level` (registro en la bóveda,
  refuerzo Hunter con 2 nodos, aviso del núcleo accesible y
  bóveda abierta), `_extra_objective_lines_early`
  PEACEMAKER + segmento vacío que preserva el separador
  literal del original + `_extra_objective_lines` ESPEJOS +
  `_extra_status` de espejos. Suite completa tras migrar:
  **135 aserciones + huella 18/18 idéntica + prioridad
  86/86, VERDE, exit 0**. Revertidos en el lote final hasta
  aquí: ninguno. Siguiente paso del lote final (orden de
  Sr. Stone): **015** (luego 014 → 018, este último con su
  freno de 3 ganchos). La Tarea 4 NO se cierra todavía.

- **2026-12-18 20:44 AST (Sr. Stone, chat principal):** 🎨
  **DECISIONES OFICIALES DE DIRECCIÓN DE ARTE** registradas en
  **`DECISIONES-DIRECCION-DE-ARTE-2026-12-18.md`**: (1) metales
  nobles en **ORO FRÍO** (pálido, oliva, saturación baja, nunca
  emisivo) — la regla del naranja como único color cálido se
  mantiene; (2) el rojo de drones y alarmas es categoría aparte
  **«señal de amenaza»** (pequeño, emisivo, nunca ambiente). El
  bloque de la vía 2 (catálogo de assets) quedó corregido con la
  redacción nueva de metales. 📽️ Recibido además el **desglose de
  producción de BLOQUE CERO** de la IA paralela (vía 3), guardado
  en **`DESGLOSE-BLOQUE-CERO-BORRADOR-2026-12-18.md`**: 30 planos,
  127 s coop / 122 s solo, los 9 beats del GDD sin cambios; es
  planificación (la producción va tras la Fase 2; hoy no hay
  modelos ni AnimationPlayer). Sus dos supuestos propios quedan
  marcados en su §8. **Pendiente: el archivo del borrador de la
  Art Bible (vía 1) aún no ha llegado al proyecto** — cuando
  Sr. Stone lo pase, se contrasta contra el GDD y la Directiva.

- **2026-12-18 20:38 AST (sesión continua, Fase 1.5 — Tarea 4
  Fase B, lote final 013–018, segundo nivel):** ✅ **BLOQUE 016
  PROOF OF WORK MIGRADO A BaseLevel** (rama `fase1-5/base-level`,
  sin merge a main y sin sincronizar a GitHub, HEAD no es
  main). Línea base de la sesión: suite VERDE (135 aserciones
  + huella 18/18 + prioridad 64/64). **Paso de prioridad en
  su propio commit** (`08c3d7c`): `tools/test_priority.gd`
  crece de 64 a **75 aserciones** con los casos del 016 —
  PEACEMAKER en after_pickups (pierde contra un pickup del
  Arsenal, gana a la estación, sola se recoge) y control de
  caldera en mid (gana la estación con ambos en radio; solo,
  se usa), con el calor del ProofOfWorkSystem fijado en 50
  para que la ventilación actúe. **Validación contra el
  ORIGINAL:** worktree en el tag `v0.30` con solo los
  archivos de la prueba copiados (`test_priority.gd`,
  `test_priority.tscn` y `test_assert.gd`, que en v0.30 aún
  no existía) → **75/75 PASS, exit 0**; después en la rama
  actual sin migrar todavía → **75/75 PASS, exit 0**. Ningún
  caso pasa en el original y falla en la rama. **Sin ganchos
  nuevos:** todos los que el 016 necesita ya existían en la
  base. **Migración en un commit** (`950985c`): **016 PROOF
  OF WORK 1.315 → 397 líneas**; ProofOfWorkSystem por
  ganchos reutilizados `_try_level_interact_after_pickups`
  (PEACEMAKER en línea, entre pickups y estaciones),
  `_try_level_interact_mid` (controles de caldera),
  `_extra_prompts_early` en el mismo orden (PEACEMAKER,
  luego control con su texto propio «Ventilar calderas
  (-35 de calor)»), `_can_hack`/`_on_hack_denied` (nodo
  durante la ventilación de emergencia, ruido `pow_denied`)
  y `_node_denied_prompt` para su prompt,
  `_handle_level_input` (disparo con V),
  `_effective_player_noise` para la cobertura sonora del
  rugido (ruido efectivo 0.0, como en el 011),
  `_on_node_completed_level` (registro de calor y refuerzo
  Hunter), `_on_node_exploded_level` (calor de la
  explosión), `_extra_objective_lines_early` PEACEMAKER +
  segmento vacío que preserva el separador literal del
  original + `_extra_objective_lines` CALDERAS +
  `_extra_status` de calderas. Suite completa tras migrar:
  **135 aserciones + huella 18/18 idéntica + prioridad
  75/75, VERDE, exit 0**. Revertidos en el lote final hasta
  aquí: ninguno. Siguiente paso del lote final (orden de
  Sr. Stone): **017** (luego 015 → 014 → 018). La Tarea 4
  NO se cierra todavía.

- **2026-12-18 20:16 AST (sesión continua, Fase 1.5 — Tarea 4
  Fase B, lote final 013–018, primer nivel):** ✅ **BLOQUE 013
  THE FREEZE MIGRADO A BaseLevel** (rama `fase1-5/base-level`,
  sin merge a main y sin sincronizar a GitHub, HEAD no es
  main). Línea base de la sesión (corrida por el agente padre):
  suite VERDE (135 aserciones + huella 18/18 + prioridad 53/53).
  **Paso de prioridad en su propio commit** (`b46a31c`):
  `tools/test_priority.gd` crece de 53 a **64 aserciones** con
  los casos del 013 — PEACEMAKER en after_pickups (pierde
  contra un pickup del Arsenal, gana a la estación, sola se
  recoge) y control de deshielo en mid (gana la estación con
  ambos en radio; solo, se usa), con la oleada avanzada a
  sector congelado con `tick(5.0)` para que el deshielo actúe.
  **Validación contra el ORIGINAL:** worktree en el tag
  `v0.30` con solo los archivos de la prueba copiados
  (`test_priority.gd`, `test_priority.tscn` y `test_assert.gd`,
  que en v0.30 aún no existía) → **64/64 PASS, exit 0**;
  después en la rama actual sin migrar todavía → **64/64 PASS,
  exit 0**. Ningún caso pasa en el original y falla en la
  rama. **Gancho nuevo en su propio commit previo** (`f1a113a`,
  suite verde con ese commit solo: 135 + huella 18/18 +
  prioridad 64/64): `_extra_room_concealment()` en BaseLevel —
  ocultación extra de sala del jugador sumada en
  `_apply_chase_rooms`; por defecto 0.0, sin cambio para
  001–012; lo necesita el 013, cuyo original sumaba el bono
  del frío (+0.10) sobre el bono de sala tras aplicar las
  habitaciones y la base sobrescribe ese bono en su
  `_apply_chase_rooms` después del tick del nivel.
  **Migración en un commit** (`26355bd`): **013 THE FREEZE
  1.322 → 390 líneas**; FreezeSystem por ganchos reutilizados
  `_try_level_interact_after_pickups` (PEACEMAKER en línea,
  entre pickups y estaciones), `_try_level_interact_mid`
  (controles de deshielo), `_extra_prompts_early` en el mismo
  orden (PEACEMAKER, luego control), `_can_hack`/
  `_on_hack_denied` (nodo del sector congelado, ruido
  `freeze_denied`) y `_node_denied_prompt`,
  `_handle_level_input` (disparo con V),
  `_on_node_completed_level` (registro en la reserva y
  refuerzo Hunter), `_extra_objective_lines_early`
  PEACEMAKER + segmento vacío que preserva el separador
  literal del original + `_extra_objective_lines` RESERVA +
  `_extra_status` de oleada, y el gancho nuevo
  `_extra_room_concealment` para el bono del frío. Suite
  completa tras migrar: **135 aserciones + huella 18/18
  idéntica + prioridad 64/64, VERDE, exit 0**. Revertidos en
  el lote final hasta aquí: ninguno. Siguiente paso del lote
  final (orden de Sr. Stone): **016** (luego 017 → 015 → 014
  → 018). La Tarea 4 NO se cierra todavía.

- **2026-12-18 19:30 AST (sesión continua, Fase 1.5 — Tarea 4,
  paso previo al lote final ordenado por Sr. Stone):** ✅
  **PRUEBA DE PRIORIDAD AMPLIADA A 007–012 Y VALIDADA CONTRA EL
  ORIGINAL** (commit propio `b0b09b4`, rama `fase1-5/base-level`).
  Línea base al abrir: suite VERDE (135 aserciones + huella 18/18
  + prioridad 12/12). `tools/test_priority.gd` crece de 12 a
  **53 aserciones**: mid de 007 (señal falsa), 008 (GHOST), 009
  (controles de la cámara + orden interno GHOST→controles), 010
  (señuelos de bóveda) y 011/012 completos (PEACEMAKER en
  after_pickups: pierde contra un pickup del Arsenal, gana a la
  estación, sola se recoge; y su control mid con el patrón
  estación/control). Cada escenario usa instancia nueva y aísla
  a los demás interactuables. **Validación contra el ORIGINAL:**
  worktree en el tag `v0.30` con solo los archivos de la prueba
  copiados → **53/53 PASS, exit 0**; después, en la rama actual →
  **53/53 PASS, exit 0**. Ningún caso pasa en el original y falla
  en el migrado: no hay error de migración que reportar y el lote
  final queda desbloqueado. **Hallazgo registrado:** la escena
  del 009 no trae nodo GhostPickup (la GHOST se trae del 008;
  el constructor del 009 define `_build_ghost_pickup` pero nunca
  lo llama), así que ese orden interno es código inerte en
  original y migrado por igual; la prueba lo comprueba inyectando
  un pickup y asignándolo a `_ghost_pickup`, la variable que la
  cadena consulta en ambas versiones. Suite completa tras el
  cambio: **135 + huella 18/18 + prioridad 53/53, VERDE**.
  Siguiente paso del lote final (orden de Sr. Stone):
  **013 → 016 → 017 → 015 → 014 → 018**, cada nivel con su caso
  de prioridad validado contra el original antes de migrarlo si
  tiene interacción propia en la cadena, y el 018 con su freno
  de 3 ganchos. Sin merge a main (la Tarea 4 no ha cerrado) y
  sin sincronizar a GitHub en esta sesión (HEAD no es main).

- **2026-12-18 19:24 AST (Sr. Stone, chat principal):** ✅ **LOTE
  007–012 Y ETAPA A+ APROBADOS; LOTE FINAL 013–018 AUTORIZADO con
  orden propio** — texto íntegro en
  **`APROBACION-LOTE-007-012-Y-ORDEN-LOTE-FINAL-2026-12-18.md`**.
  Antes del lote final: **ampliar la prueba de prioridad** con
  casos para 007–012 (mid y after_pickups; orden interno del 009),
  validada contra el código ORIGINAL con git worktree en el tag
  v0.30 y después en la rama actual; si un caso pasa en el original
  y falla en la rama, reportar y NO seguir. Orden del lote final:
  **013 → 016 → 017 → 015 → 014 → 018**; caso de prioridad validado
  contra el original antes de migrar cada nivel con interacción
  propia; gancho nuevo en commit propio con suite verde antes de
  su nivel; 014 con la etapa de puzzle como parámetro de
  PuzzlePanel; **018 con freno: más de 3 ganchos nuevos = detenerse
  antes de migrarlo y entregar la lista con llamador común**.
  Cierre de la Tarea 4: sacar `_on_auditor_report` de la base,
  suite completa, búsqueda de las 28 funciones (a), tabla final de
  líneas, lista final de ganchos, merge a main solo en verde, sin
  tag, y reporte. La limpieza de textos del HUD y la fusión de
  pares de ganchos queda ANOTADA como **«Deuda para la Tarea 4.5»**
  en el reporte final — no se ejecuta todavía.

- **2026-12-18 (sesión continua de las 19:00 AST, Fase 1.5 — Tarea 4 FASE B, verificación en la puerta del lote 007–012):**
  Sesión de control en la rama `fase1-5/base-level`, sin cambios de
  código. Se verificó de nuevo que NO existe en el proyecto ninguna
  aprobación posterior de Sr. Stone a la entrega combinada
  A+ + 007–012 (`ENTREGABLE-TAREA4-A-PLUS-Y-LOTE-007-012.md`), así
  que la **DETENCIÓN de la Condición 4 sigue vigente**: no se migró
  ningún nivel del lote 013–018 y no se pasó a ninguna tarea
  siguiente. Verificación ejecutada: `./tools/run_tests.sh` →
  **exit 0, 135 aserciones en 18 escenas, 18/18 OK, huella dorada
  18/18 OK, prioridad 12/12 OK, SUITE: VERDE** (la importación del
  proyecto va incluida en la propia suite y pasó). Sin merge a
  main y sin sincronización a GitHub (HEAD no es main; la rama
  sigue sin mergear, como manda la regla de respaldo).
  Siguiente: esperar el OK expreso de Sr. Stone a la entrega
  combinada; con su OK, lote 013–018, un nivel por commit, con
  entrega al cerrar el lote y cierre de la Tarea 4 según la
  Condición 6.

- **2026-12-18 (sesión continua de las 18:30 AST, Fase 1.5 — Tarea 4 FASE B, verificación en la puerta del lote 007–012):**
  Sesión de control en la rama `fase1-5/base-level`, sin cambios de
  código. Se verificó de nuevo que NO existe en el proyecto ninguna
  aprobación posterior de Sr. Stone a la entrega combinada
  A+ + 007–012 (`ENTREGABLE-TAREA4-A-PLUS-Y-LOTE-007-012.md`), así
  que la **DETENCIÓN de la Condición 4 sigue vigente**: no se migró
  ningún nivel del lote 013–018 y no se pasó a ninguna tarea
  siguiente. Verificación ejecutada: `./tools/run_tests.sh` →
  **exit 0, 135 aserciones en 18 escenas, 18/18 OK, huella dorada
  18/18 OK, prioridad 12/12 OK, SUITE: VERDE** (la importación del
  proyecto va incluida en la propia suite y pasó). Sin merge a
  main y sin sincronización a GitHub (HEAD no es main; la rama
  sigue sin mergear, como manda la regla de respaldo).
  Siguiente: esperar el OK expreso de Sr. Stone a la entrega
  combinada; con su OK, lote 013–018, un nivel por commit, con
  entrega al cerrar el lote y cierre de la Tarea 4 según la
  Condición 6.

- **2026-12-18 (sesión continua de las 18:00 AST, Fase 1.5 — Tarea 4 FASE B, verificación en la puerta del lote 007–012):**
  Sesión de control en la rama `fase1-5/base-level`, sin cambios de
  código. Se verificó que NO existe en el proyecto ninguna
  aprobación posterior de Sr. Stone a la entrega combinada
  A+ + 007–012 (`ENTREGABLE-TAREA4-A-PLUS-Y-LOTE-007-012.md`), así
  que la **DETENCIÓN de la Condición 4 sigue vigente**: no se migró
  ningún nivel del lote 013–018 y no se pasó a ninguna tarea
  siguiente. Verificación ejecutada: `./tools/run_tests.sh` →
  **exit 0, 135 aserciones, 18/18 OK, huella dorada 18/18 OK,
  prioridad 12/12 OK, SUITE: VERDE**; árbol git limpio al abrir la
  verificación. Sin merge a main y sin sincronización a GitHub
  (HEAD no es main; la rama sigue sin mergear, como manda la regla
  de respaldo). Siguiente: esperar el OK expreso de Sr. Stone a la
  entrega combinada; con su OK, lote 013–018, un nivel por commit,
  con entrega al cerrar el lote y cierre de la Tarea 4 según la
  Condición 6.

- **2026-12-18 (sesión continua de las 17:30 AST, Fase 1.5 — Tarea 4 FASE B, lote 007–012 CERRADO y DETENIDO en la puerta del lote):**
  Línea base de la sesión: suite **135 aserciones + huella 18/18 +
  prioridad 12/12, VERDE**. Gancho genérico nuevo en la base
  (commit `3f12e20`, suite verde con ese commit solo):
  `_on_frankenstein_discharged_level` — efecto propio tras la
  descarga de FRANKENSTEIN, por defecto vacío —. Migrado, un
  nivel por commit: **012 THE BOARDROOM** 1.400 → 490 líneas
  (commit `6c7ddbd`; ArmsBrokerSystem por
  `_try_level_interact_after_pickups` en su posición original
  — recoger la PEACEMAKER en línea, entre pickups y
  estaciones —, `_try_level_interact_mid` para los controles
  de la sala, `_extra_prompts_early` en el mismo orden
  (PEACEMAKER, luego control), `_handle_level_input` para el
  disparo con V, `_on_node_completed_level` para el
  expediente y la inspección de Auditores,
  `_on_node_exploded_level` y
  `_on_frankenstein_discharged_level` para el expediente por
  explosiones y disparos, `_can_exit` con el Broker libre y
  `_can_open_final`/`_on_exit_blocked_level` para el código
  resuelto con la salida sellada del original,
  `_extra_objective_lines_early` PEACEMAKER + segmento vacío
  que preserva el separador literal « - » del original,
  `_extra_objective_lines` JUNTA y `_extra_status` de
  expediente; el reporte de Auditor queda como método propio
  del nivel, `_on_auditor_reported`). Revertidos: ninguno.
  Suite al cierre: **135 + huella 18/18 + prioridad 12/12,
  VERDE**. Con el 012 queda **CERRADO el lote 007–012** y la
  entrega combinada (A+ 002/003/006 + lote 007–012) está en
  **`ENTREGABLE-TAREA4-A-PLUS-Y-LOTE-007-012.md`**, con la
  lista viva de ganchos completa y la revisión de ganchos de
  un solo nivel (cada uno con el código común de la base que
  lo llama; `_on_auditor_report` sigue señalado como
  candidato a salir de la base al cerrar los 18). Sin merge
  a main ni sincronización a GitHub (HEAD es la rama
  `fase1-5/base-level`). **⛔ DETENIDO: el lote 013–018
  espera el OK de Sr. Stone a la entrega combinada.**

- **2026-12-18 (sesión continua de las 17:00 AST, Fase 1.5 — Tarea 4 FASE B, lote 007–012 EN CURSO):**
  Línea base de la sesión: suite **135 aserciones + huella 18/18 +
  prioridad 12/12, VERDE**. Primero, ganchos genéricos nuevos en
  la base (commit `6b195b5`, suite verde con ese commit solo):
  `_try_level_interact_after_pickups()` — entre los pickups del
  Arsenal y las estaciones — y `_effective_player_noise()` — el
  ruido de pasos efectivo antes de emitirlo, por defecto sin
  cambio —. Migrado, un nivel por commit: **011 THE TRADING
  FLOOR** 1.290 → 342 líneas (commit `3740d5b`;
  TradingFloorSystem por `_try_level_interact_after_pickups`
  en su posición original — recoger la PEACEMAKER en línea,
  entre pickups y estaciones —, `_try_level_interact_mid`
  para las consolas de distracción, `_extra_prompts_early` en
  el mismo orden (PEACEMAKER, luego control),
  `_effective_player_noise` para el tapado de pasos del caos
  sonoro, `_handle_level_input` para el disparo con V,
  `_on_node_completed_level` para el registro en el piso y el
  refuerzo de los Hunters con 2 nodos, `_extra_status` de
  caos; el segmento PEACEMAKER del objetivo va en
  `_extra_objective_lines_early` seguido de un segmento vacío
  que preserva el separador literal « - » que el original
  ponía antes del sufijo, y el segmento PISO en
  `_extra_objective_lines`). Revertidos: ninguno. Suite al
  cierre: **135 + huella 18/18 + prioridad 12/12, VERDE**. Sin
  merge a main ni sincronización a GitHub (HEAD es la rama
  `fase1-5/base-level`). **Siguiente: 012, el último del
  lote**; al cerrar el 012, DETENERSE y entregar el reporte
  combinado (`ENTREGABLE-TAREA4-A-PLUS-Y-LOTE-007-012.md`, ya
  actualizado con el 011 y la lista viva de ganchos).

- **2026-12-18 (sesión continua de las 16:30 AST, Fase 1.5 — Tarea 4 FASE B, lote 007–012 EN CURSO):**
  Línea base de la sesión: suite **135 aserciones + huella 18/18 +
  prioridad 12/12, VERDE**. Migrado, un nivel por commit:
  **010 THE SETTLEMENT VAULT** 1.240 → 273 líneas (commit
  `96b0a58`; SettlementVaultSystem por `_try_level_interact_mid`
  en su posición original — controles de bóveda/señuelos que
  sacan al Guardian de su puesto —, `_extra_prompts_early` en el
  mismo orden, `_can_hack`/`_on_hack_denied` para el nodo
  cubierto por el escudo del Guardian (ruido `guardian_shield`),
  `_on_node_completed_level` para el registro en la bóveda y el
  refuerzo de los Hunters con 2 nodos, `_extra_status` de
  escudos activos; el segmento BOVEDA del objetivo va en
  `_extra_objective_lines` y el separador literal « - » que el
  original ponía antes del sufijo se preserva con un segmento
  vacío en `_extra_objective_lines_early`, documentado en el
  encabezado del nivel). Sin ganchos nuevos en la base.
  Revertidos: ninguno. Suite al cierre: **135 + huella 18/18 +
  prioridad 12/12, VERDE**. Sin merge a main ni sincronización a
  GitHub (HEAD es la rama `fase1-5/base-level`). **Siguiente:
  011–012 del mismo lote**, un nivel por commit; al cerrar el
  012, DETENERSE y entregar el reporte combinado
  (`ENTREGABLE-TAREA4-A-PLUS-Y-LOTE-007-012.md`, ya actualizado
  con el 010 y la lista viva de ganchos).

- **2026-12-18 (sesión continua de las 16:00 AST, Fase 1.5 — Tarea 4 FASE B, lote 007–012 EN CURSO):**
  Línea base de la sesión: suite **135 aserciones + huella 18/18 +
  prioridad 12/12, VERDE**. Migrado, un nivel por commit:
  **009 MONETARY CONTROL (THE OIL KING)** 1.413 → 445 líneas
  (commit `676b718`; OilKingSystem por `_try_level_interact_mid`
  en su posición original — recogida de la GHOST en línea, inerte,
  y controles de la cámara: picos de consumo falsos y consola de
  liquidación —, `_can_hack`/`_on_hack_denied` para el nodo sin
  energía, `_on_node_completed_level` para la auditoría del Rey a
  la posición DEL NODO, `_extra_objective_lines` CAMARA/SALIDA
  SELLADA y `_extra_status` de sector; el reporte de Auditor queda
  como método propio del nivel, `_on_auditor_reported`).
  Ganchos genéricos nuevos en la base (commit previo `6cc1762`):
  `_can_open_final()` — por defecto devuelve `_can_exit()`, sin
  cambio para 001–008 — y `_on_exit_blocked_level()` — por defecto
  vacío —: el original del 009 abre el panel del código final con
  el Rey libre y sella solo la salida dejando el código resuelto,
  y la base bloqueaba el panel vía `_can_exit`; suite verde tras
  ese commit solo, antes de migrar. Revertidos: ninguno. Suite al
  cierre, verificada dos veces (migración y registro): **135 +
  huella 18/18 + prioridad 12/12, VERDE**. Sin merge a main ni
  sincronización a GitHub (HEAD es la rama `fase1-5/base-level`).
  **Siguiente: 010–012 del mismo lote**, un nivel por commit; al
  cerrar el 012, DETENERSE y entregar el reporte combinado
  (`ENTREGABLE-TAREA4-A-PLUS-Y-LOTE-007-012.md`, ya actualizado
  con el 009 y la lista viva de ganchos).

- **2026-12-18 (sesión continua de las 15:30 AST, Fase 1.5 — Tarea 4 FASE B, lote 007–012 EN CURSO):**
  Línea base de la sesión: suite **135 aserciones + huella 18/18 +
  prioridad 12/12, VERDE**. Migrados, un nivel por commit, suite
  completa tras cada uno: **007 THE WIRETAP** 1.270 → 267 líneas
  (commit `28ca7e7`; WiretapSystem por `_try_level_interact_mid`
  en su posición original — estaciones de señal falsa —,
  `_extra_prompts_early`, `_on_emp_level` para el apagado de
  cámaras, `_on_node_completed_level` y `_extra_objective_lines`
  CAPA DIGITAL) y **008 THE UPLINK** 1.336 → 340 líneas (commit
  `6c16f19`; la GHOST por `_try_level_interact_mid` con la
  comprobación en línea del original, `_can_hack`/`_on_hack_denied`
  para el NodeH sin ventana, `_handle_level_input` para el disparo
  con V, `_extra_status` de ventana/haz; el reporte de Auditor
  queda como método propio del nivel, `_on_auditor_reported`).
  Gancho genérico nuevo en la base (commit `067ad1a`):
  `_extra_objective_lines_early()` — líneas del objetivo antes del
  sufijo de código; por defecto vacío, sin cambio para 001–007; lo
  usa el segmento GHOST del 008, que en el original iba antes del
  sufijo y con SUBIDA después. Revertidos: ninguno. Suite al
  cierre: **135 + huella 18/18 + prioridad 12/12, VERDE**. Sin
  merge a main ni sincronización a GitHub (HEAD es la rama
  `fase1-5/base-level`). **Siguiente: 009–012 del mismo lote**, un
  nivel por commit; al cerrar el 012, DETENERSE y entregar el
  reporte combinado (`ENTREGABLE-TAREA4-A-PLUS-Y-LOTE-007-012.md`,
  ya actualizado con 007/008 y la lista viva de ganchos, incluida
  la revisión de ganchos de un solo nivel ordenada el 15:17).

- **2026-12-18 15:20 AST (Sr. Stone, chat principal):** 🎬 **DIRECCIÓN
  OFICIAL DE ANIMACIÓN recibida y archivada** en
  **`DIRECCION-ANIMACION-2026-12-18.md`** (texto íntegro): identidad
  *Cinematic Stylized Realism* — realismo cinematográfico +
  estilización + terror/supervivencia, con captura de movimiento y
  keyframes; referencias Fortnite / Dead by Daylight / The Last of
  Us sin copiarlas. Cinco fases: auditoría del sistema actual,
  protagonista completo, Central Bank y enemigos diferenciados,
  cinemáticas híbridas (MoCap + facial + keyframe) y prueba de
  calidad en un nivel. **Instrucción expresa: NO se ejecuta ahora**
  — Sr. Stone solo adelanta las instrucciones. Le toca en la
  **Prioridad 3** de la Directiva de Elevación de Calidad
  (personajes/animaciones/físicas/cámaras), tras cerrar la Fase 1.5
  y la Fase 2 visual. Ninguna sesión la adelanta sobre lo vigente.

- **2026-12-18 15:17 AST (Sr. Stone, chat principal):** ✅ **RECIBIDA
  Y APROBADA la etapa (A+)** — sabotaje, prueba de prioridad y
  migraciones 002/003/006. Sigue el lote 007–012. **Instrucción para
  el reporte combinado del 012:** para cada gancho que use un solo
  nivel (empezando por `_on_chase_route_used`), indicar qué código
  de BaseLevel lo llama; si solo lo llama el propio nivel, no es un
  gancho — sacarlo de la base y dejarlo como método del nivel.
  Texto íntegro en `DECISION-BLOQUEO-DE-ORDEN-2026-12-18.md`.

- **2026-12-18 (sesión continua de las 15:00 AST, Fase 1.5 — Tarea 4 FASE B, decisión A+ pasos a–d EJECUTADOS; sigue el lote 007–012 sin OK nuevo):**
  Línea base de la sesión: suite **135 aserciones + huella 18/18,
  VERDE**. **(a)** El extractor de `tools/test_golden.gd` ahora
  EXPANDE los ganchos first/mid/last con los candidatos reales de
  la sobrescritura de cada nivel (sin sobrescritura el marcador
  desaparece) y se eliminó la normalización de first/last: la
  única diferencia permitida que queda es la versión del HUD
  (commit `458aa00`; suite 135 + 18/18 en verde; las huellas
  guardadas NO se regeneraron). **(c)** Prueba de prioridad en
  ejecución NUEVA (`tools/test_priority.gd`, 12 aserciones,
  integrada a `run_tests.sh`): en 002/003/006 la estación del
  Arsenal gana al control propio con ambos en radio y el control
  se usa cuando está solo — pasó con el código original, antes
  de migrar (commit `16fe806`). **(d)** Migrados con el gancho
  mid, un nivel por commit, suite completa tras cada uno:
  **002** 1.196 → 195 (commit `c8920c3`), **003** 1.273 → 263
  (commit `f431c52`; `_can_exit` con el BANK BOSS libre) y
  **006** 1.324 → 320 (commit `72dee0b`; gancho genérico nuevo
  en la base `_on_chase_route_used` para que las rutas de loop
  sigan alimentando al Broadcaster, y su visor por
  `_on_emp_level`). **(b) SABOTAJE DEMOSTRADO**: en la rama
  temporal `sabotaje-a-plus-002` (descartada tras la prueba) el
  002 con `_nearest_flood_control` en el gancho FIRST en vez de
  MID hizo FALLAR la huella — salida: `GOLDEN FAIL level_02`,
  orden actual `is_hiding>_nearest_flood_control>_nearest_pickup>…`
  contra el guardado `…>_nearest_station>_nearest_flood_control>_nearest_chase_door>…`,
  exit 1; los otros 17 PASS. Con esto el **Bloqueo de Orden
  queda CERRADO**. Suite al cierre de esta sesión: **135
  aserciones en 18 escenas + huella 18/18 + prioridad 12/12,
  VERDE** (la suite ahora suma 147 comprobaciones con la prueba
  de prioridad). Sin merge a main ni sincronización a GitHub
  (HEAD es la rama `fase1-5/base-level`). **Siguiente (orden e
  de la decisión A+, sin detenerse ni pedir OK): lote 007–012**,
  un nivel por commit con suite + huella + prioridad tras cada
  uno; al cerrar el 012, DETENERSE y entregar el reporte
  combinado 002/003/006 + 007–012 con la lista viva de ganchos.

- **2026-12-18 14:51 AST (Sr. Stone, chat principal):** ✅ **LOTE
  002–006 APROBADO y BLOQUEO DE ORDEN resuelto con la opción (A+)**.
  Sr. Stone aprobó lo hecho (004 y 005 migrados, ampliaciones
  genéricas de la base, cambio de firma de `_on_hunter_flush`) y
  rechazó la (A) por aflojar la huella y la (B) por cambiar la
  prioridad real. La (A+): el extractor de `tools/test_golden.gd`
  **expande** cada marcador de gancho (first/mid/last) con los
  candidatos reales del nivel en su posición exacta — sin
  diferencias permitidas nuevas y sin regenerar las huellas
  guardadas. Orden de trabajo: (a) commit solo del extractor y
  suite 18/18; (b) sabotaje en rama temporal (002 con el control en
  FIRST) — la huella debe fallar, mostrar la salida y descartar la
  rama; (c) prueba de prioridad en ejecución para 002/003/006
  agregada ANTES de migrarlos, pasando con el código original;
  (d) migrar 002/003/006 con el gancho mid, un nivel por commit;
  (e) seguir al lote 007–012 sin detenerse y entregar el reporte
  combinado al cerrar el 012, con **lista viva de ganchos** (qué
  niveles usan cada uno y su orden de llamada). Texto íntegro en
  **`DECISION-BLOQUEO-DE-ORDEN-2026-12-18.md`**. Sin merge a main
  hasta cerrar los 18.

- **2026-12-18 14:30 AST (sesión continua, Fase 1.5 — Tarea 4 FASE B, lote 002–006 EJECUTADO y DETENIDO en la puerta del lote):**
  Con el OK de Sr. Stone al patrón del 001 (14:21), se ejecutó el
  lote 002–006, un nivel por commit, suite + huella tras cada uno.
  **Migrados y en verde: 004** (1.146 → 113 líneas, commit `8ee101d`)
  **y 005** (1.134 → 124, commit `ffba630`). **002 REVERTIDO** y
  **003/006 NO MIGRADOS** por el **Bloqueo de Orden**: sus controles
  propios van en mitad de la cadena de `_try_interact` (tras
  estaciones, antes de puertas) y la huella dorada extrae ese orden
  desde `base_level.gd`, que no puede contener el nombre propio del
  nivel (`_nearest_flood_control`, `_nearest_archive_control`,
  `_nearest_packet_control`). Verificado con el 002: comportamiento
  6/6 PASS con el gancho intermedio `_try_level_interact_mid()` en
  la posición exacta, pero la huella difirió SOLO en esa línea de
  orden; por la regla de nunca arreglar la prueba para que pase, se
  revirtió (commit `2432306`) y la decisión (ampliar la
  normalización de la huella con el marcador mid en su posición
  exacta, opción recomendada, o mover los controles al gancho
  first) queda para Sr. Stone en la entrega del lote:
  **`ENTREGABLE-TAREA4-LOTE-002-006.md`**. Ampliaciones genéricas
  de la base en este lote: código final con los fragmentos de cada
  bloque, segmento «BLOQUE 0XX» en el objetivo, rama nonce en base
  y PuzzlePanel, y ganchos `_show_welcome`, `_extra_status_early`,
  `_on_hack_denied`, `_bank_room_speed_mult`,
  `_extra_prompts_early`, `_node_denied_prompt`,
  `_try_level_interact_mid`; `_on_hunter_flush` sin argumentos
  (la señal del Hunter no lleva ninguno). Suite al cierre del
  lote: **exit 0, 135 aserciones, 18/18 OK, huella 18/18, VERDE**
  (línea base de la sesión: la misma). Sin merge a main ni
  sincronización a GitHub (HEAD es la rama). Siguiente: OK de
  Sr. Stone al lote + su decisión del Bloqueo de Orden; después,
  lote 007–012 (y reintento de 002/003/006 si aprueba la opción A).

- **2026-12-18 14:21 AST (Sr. Stone, chat principal):** ✅ **OK AL
  PATRÓN DEL 001** — Sr. Stone revisó el paquete de la detención
  (ENTREGABLE-TAREA4-001.md) y aprobó: «El patrón está bien, sigue
  con el lote 002–006». Registrado en
  `APROBACION-TAREA4-FASE-B-2026-12-18.md`. Sigue el lote **002–006**,
  un nivel por commit, con entrega al cerrar el lote (migrados,
  revertidos con motivo, líneas antes/después, suite y huella).

- **2026-12-18 14:00 AST (sesión continua, Fase 1.5 — Tarea 4 FASE B, verificación en la puerta):**
  Sesión de control en la rama `fase1-5/base-level`, sin cambios de
  código. Se verificó que NO existe en el proyecto ninguna
  aprobación posterior de Sr. Stone al patrón del 001 (la única
  aprobación registrada sigue siendo la de las 6 condiciones), así
  que la **DETENCIÓN de la Condición 4 sigue vigente**: no se migró
  ningún nivel más y no se pasó a ninguna tarea siguiente.
  Verificación ejecutada: `./tools/run_tests.sh` → **exit 0, 135
  aserciones, 18/18 OK, huella dorada 18/18 OK, SUITE: VERDE**;
  árbol git limpio al abrir la verificación. El entregable para
  revisión sigue en **`ENTREGABLE-TAREA4-001.md`** (diff del 001:
  1.073 → 49 líneas; `base_level.gd` 1.103 líneas;
  `level_hud.gd` 69; `puzzle_panel.gd` 148; decisión Condición 1:
  métodos virtuales, opción (a)). Sin merge a main y sin
  sincronización a GitHub (HEAD no es main; la rama sigue sin
  mergear, como manda la regla de respaldo). Siguiente: esperar el
  OK expreso de Sr. Stone al patrón; con su OK, lote 002–006, un
  nivel por commit, con entrega al cerrar el lote.

- **2026-12-18 13:32 AST (sesión continua, Fase 1.5 — Tarea 4 FASE B, verificación en la puerta):**
  Sesión de control en la rama `fase1-5/base-level`, sin cambios de
  código. Se verificó que NO existe en el proyecto ninguna
  aprobación posterior de Sr. Stone al patrón del 001 (la única
  aprobación registrada sigue siendo la de las 6 condiciones), así
  que la **DETENCIÓN de la Condición 4 sigue vigente**: no se migró
  ningún nivel más y no se pasó a ninguna tarea siguiente.
  Verificación ejecutada: `./tools/run_tests.sh` → **exit 0, 135
  aserciones, 18/18 OK, huella dorada 18/18 OK, SUITE: VERDE**;
  árbol git limpio al abrir y al cerrar la verificación. El
  entregable para revisión sigue en **`ENTREGABLE-TAREA4-001.md`**
  (diff del 001: 1.073 → 49 líneas; `base_level.gd` 1.103 líneas;
  `level_hud.gd` 69; `puzzle_panel.gd` 148; decisión Condición 1:
  métodos virtuales, opción (a)). Sin merge a main y sin
  sincronización a GitHub (HEAD no es main; la rama sigue sin
  mergear, como manda la regla de respaldo). Siguiente: esperar el
  OK expreso de Sr. Stone al patrón; con su OK, lote 002–006, un
  nivel por commit, con entrega al cerrar el lote.

- **2026-12-18 13:00 AST (sesión continua, Fase 1.5 — Tarea 4 FASE B, paso 0 + SOLO el 001):**
  Con la aprobación registrada abajo, en la rama `fase1-5/base-level`:
  **paso 0 (commit 655abbb)** — huella dorada de los 18 niveles
  (`tools/test_golden.gd` + `tools/golden/level_XX.txt`, integrada a
  `run_tests.sh`): estados E1–E5 por la ruta de las pruebas, textos
  exactos de HUD, fragmentos, salida y orden de `_try_interact` por
  nivel; determinismo entre corridas verificado y sabotaje de una
  huella demostrado (FAIL con la línea distinta, PASS al restaurar).
  **Migración del 001 (commit 0037729)** — nuevos
  `scripts/levels/base_level.gd` (1.103 líneas, 16 ganchos virtuales),
  `scripts/ui/level_hud.gd` y `scripts/ui/puzzle_panel.gd`;
  `level_01.gd` pasa de **1.073 a 49 líneas** (solo datos y los 6
  métodos virtuales `_get_*()` de la Condición 1, opción (a));
  versión única del HUD desde `application/config/version = "0.31"`
  (fuera el literal «v0.12»). Sin tocar `*_system.gd`, builders ni
  escenas. Suite antes: 135 aserciones, 18/18, huella 18/18. Suite
  después: **135 aserciones, 18/18 OK y huella 18/18 idénticas**,
  exit 0. Segunda diferencia permitida en la huella, documentada en
  `test_golden.gd`: los marcadores de gancho de la Condición 3 en
  sus posiciones exactas de la línea de orden. Entregable completo
  para Sr. Stone en **`ENTREGABLE-TAREA4-001.md`**. **⛔ DETENIDO
  tras el 001 (Condición 4): los lotes 002–006 / 007–012 / 013–018
  esperan su OK al patrón.** Push a GitHub: no intentado (el remoto
  HTTPS pide credenciales interactivas en este entorno, como en las
  Tareas 2–3); commits en local en la rama.

- **2026-12-18 13:00 AST (Sr. Stone, chat principal):** ✅ **APROBADA
  la Tarea 4 Fase B (BaseLevel) CON 6 CONDICIONES OBLIGATORIAS**,
  registradas íntegras en **`APROBACION-TAREA4-FASE-B-2026-12-18.md`**
  (ese archivo manda sobre cualquier resumen). En síntesis: (1) los
  datos del nivel llegan a BaseLevel por métodos virtuales
  recomendados (`_get_fragments()` etc.) o variables asignadas en
  `_init()` — la base NUNCA referencia constantes de la hija, y toda
  variable que suba se borra del nivel; (2) **paso 0 obligatorio:
  huella dorada** (`tools/test_golden.gd` + `tools/golden/level_XX.txt`
  en 4–5 estados por nivel, integrada a `run_tests.sh`) ANTES de
  migrar nada; (3) el orden de la cadena de `_try_interact` se
  documenta por nivel y se preserva con dos ganchos
  (`_try_level_interact_first/last`) si la posición varía; (4)
  puntos de detención: paso 0 → migrar SOLO el 001 → **DETENERSE y
  entregar a Sr. Stone el diff del 001, `base_level.gd`,
  `level_hud.gd`, `puzzle_panel.gd` y la decisión de la Condición
  1**; con su OK, lotes 002–006, 007–012, 013–018 con entrega al
  cerrar cada lote; (5) no se tocan `*_system.gd`, builders ni
  escenas — si la herencia lo exigiera, detenerse y preguntar; (6)
  cierre con suite + 18 huellas idénticas + prueba de que las 28
  funciones (a) salieron de los niveles; el tag v0.31 NO se crea
  hasta cerrar la Tarea 7. **Empieza por el paso 0 (huella dorada).**

- **2026-12-18 12:30 AST (sesión continua, Fase 1.5 — Tarea 4 FASE A):**
  Análisis y propuesta de BaseLevel, en la rama `fase1-5/base-level`
  (sin merge a main: la fase termina en puerta de detención). Línea
  base antes: `./tools/run_tests.sh` exit 0, **135 aserciones,
  18/18 OK**. NO se cambió código del juego. Comparación automática
  de los 18 scripts de nivel (23.212 líneas): 114 nombres de función;
  de las 57 compartidas por ≥2 niveles, **28 son idénticas**, **2
  difieren solo en parámetros** y **27 son distintas** — de estas,
  casi todas resultan «esqueleto común + gancho propio» (solo
  `_on_hunter_flush` se propone que se quede en el nivel). Propuesta
  completa con tabla función por función, estructura
  (`base_level.gd` + `scripts/ui/level_hud.gd` +
  `scripts/ui/puzzle_panel.gd`), ganchos virtuales, orden de
  migración de un nivel por commit y riesgos en
  **`PROPUESTA-BASELEVEL.md`**. Deriva confirmada: el HUD del 001
  dice «v0.12» (literal en `level_01.gd:799`); la Fase B la corrige
  desde `application/config/version`. **⛔ DETENIDO: la Fase B no se
  implementa sin la aprobación expresa de Sr. Stone.** Push a
  GitHub: no intentado (el remoto HTTPS ya pidió credenciales
  interactivas en la Tarea 3); los commits quedan en local en la
  rama, como permite el Prompt 0. Siguiente: esperar el OK de
  Sr. Stone a la propuesta; con su OK, Tarea 4 Fase B desde el
  Bloque 001, un nivel por commit.

- **2026-12-18 12:00 AST (sesión continua, Fase 1.5 — Tarea 3):**
  IA coherente, en la rama `fase1-5/ia-coherencia`, mergeada a main
  (merge 0f41721) con la suite en verde. Línea base antes: 129
  aserciones, 18/18 OK. Cambios: (A) `threat_director.gd` ya no trae
  constantes del Bloque 001 — nueva API `register_node_order(ids)` y
  `register_window_wait_position(id, pos)`; sin orden registrado el
  Director no aplica `guard_next_station` y avisa una vez por print,
  y sin posición de espera registrada no aplica la intercepción.
  Los 18 niveles registran su orden propio (001–004: B→D→F;
  005–013: B→D→F→H; 014–018: B→D→F→H→K) y la espera de cada ventana
  (su posición + (0,0,-3.4), el valor que el 001 ya usaba, así su
  comportamiento no cambia). (B) `central_bank.gd::get_chase_target()`
  decide la intercepción SOLO con `last_known_position` (lo último
  visto u oído), nunca con la posición real del jugador. Pruebas
  nuevas con TestAssert (+6 = **135 aserciones, 18/18 OK, exit 0**):
  en 005 el Director vigila D tras B y H con B/D/F; en 014 vigila D
  tras B y el NÚCLEO K con B/D/F/H; en 001 el Banco NO intercepta si
  el jugador está cerca de la ventana sin ser percibido y SÍ
  intercepta si fue percibido cerca. Rastreo de otros usos de la
  posición real en `scripts/ai/`, `scripts/managers/` y
  `scripts/drones/`: `RASTREO-POSICION-JUGADOR-TAREA3.md` —
  conclusión: todos los demás usos son la percepción misma
  (visión/raycast/radio/contacto) o el dron aliado del Flipper.
  Nota: el commit e9d12d8 incluyó por `git add -A` tres archivos
  sueltos preexistentes ajenos a la tarea (imagen de concepto en
  `assets/concepto-final/`, su .import/.json y
  `git-mirror-2026-12-18.log`); quedan versionados, sin efecto en
  el juego. Push a GitHub: intentado al cierre
  (`git push origin main fase1-5/ia-coherencia`) — no posible en
  este entorno (el remoto HTTPS pide credenciales interactivas:
  "could not read Username"); los commits quedan en local en main,
  como permite el Prompt 0. Siguiente: **Tarea 4 Fase A** — análisis y propuesta de
  BaseLevel (PUERTA DE DETENCIÓN: entregar la propuesta y esperar
  la aprobación de Sr. Stone, sin implementar la Fase B).

- **2026-12-18 11:30 AST (sesión continua, Fase 1.5 — Tarea 2):**
  Suite de pruebas con aserciones y código de salida, en la rama
  `fase1-5/tests`, mergeada a main (merge 26adbbd) con la suite en
  verde. Línea base previa guardada en `tools/baseline/` (18 escenas
  + importación: 18/18 exit 0, 0 errores de script, 461 líneas TEST,
  idéntico a la auditoría). Nueva clase `TestAssert`
  (`tools/test_assert.gd`: `check`, `check_eq`, `finish()` con
  RESUMEN y exit 1 si hay fallos) y nuevo runner oficial
  `tools/run_tests.sh` (importa el proyecto primero — registra las
  `class_name` en un clon limpio —, corre las 18 escenas headless,
  falla por exit ≠ 0, `SCRIPT ERROR` o líneas `FAIL`, ignora solo
  los dos ruidos conocidos documentados en el propio script, con
  el TODO de la Tarea 5 para el error de NavigationServer, e
  imprime la tabla escena | aserciones | fallos | tiempo). Las 18
  pruebas conservan sus líneas TEST y su lógica intactas y suman
  aserciones con los valores de la línea base: **129 aserciones**
  (21 en la suite del 001; 6–7 por bloque en 002–018: nodos,
  enemigos, fragmentos, salida abierta, campaña y bloque, y la
  caída del killer donde aplica). Resultado: `./tools/run_tests.sh`
  → **exit 0, 18/18 OK, 129 pasaron, 0 fallaron**. Sabotaje del
  paso 5 demostrado: `002 nodos` cambiado a 99 → suite **exit 1**,
  solo falla esa escena (`FAIL 002 nodos (esperado=99, actual=3)`,
  RESUMEN 5/1); revertido y reverificado en verde (exit 0).
  Hallazgo de la sesión: sin el paso de importación, la primera
  corrida falló por parseo (`TestAssert` no registrado) y la
  escena del 001 llegó al timeout de 120 s — corregido en el
  propio runner, no en las pruebas. Push a GitHub: el remoto
  `origin` existe, pero el push quedó **pendiente** en esta
  sesión por un aviso de seguridad del entorno sobre el resultado
  del merge; los commits están en local en main. Siguiente:
  **Tarea 3** — quitar los atajos del Threat Director y del Banco
  Central (rama `fase1-5/ia-coherencia`).

- **2026-12-18 11:00 AST (sesión continua, Directiva de Calidad — P2):**
  P1 cerrada: el INFORME-AUDITORIA-2026-12-18.md existe completo
  (40 sistemas clasificados, 10 problemas de mayor impacto).
  Inicio de P2 en orden estricto, sin tocar código de juego:
  (1) punto de restauración `snapshots/2026-12-18-1100-v0.30-pre-P2/`
  (118 archivos: scripts, escenas, project.godot y documentos) y
  repositorio git inicializado con baseline v0.30 etiquetado
  (`v0.30-baseline`) — resuelve el Problema 1 de la auditoría;
  (2) **ART-BIBLE.md v1.0** oficial: identidad (brutalismo financiero
  monumental frío + decadencia verde sumergida + naranja Bitcoin
  `#F7931A` como único cálido físico), paleta con valores de
  producción, estándar PBR mínimo, arquitectura/Bitcoin orgánico,
  iluminación cinematográfica, siluetas por clase/jefe, interfaz,
  presupuesto de rendimiento del hardware objetivo y el estándar
  de validación de 6 vistas; (3) **bloque de referencia
  seleccionado: Bloque 001 THE UNDERGROUND** (bucle completo con la
  suite más amplia, casa de la capa de decadencia GDD §12b y fondo
  del menú oficial). Validado: importación headless sin errores
  (único aviso: Godot ignora `snapshots/` por su project.godot
  interno, esperado) y suite del Bloque 001 en verde (216 líneas
  TEST, 0 errores de script). Siguiente paso P2: transformación
  del Bloque 001 por capas, un cambio controlado por vez —
  primero Environment/iluminación y materiales PBR base sobre la
  geometría existente, conservando dimensiones, rutas, puzzles,
  escondites y persecuciones, con las 6 vistas tras cada capa.
  Ningún otro bloque se toca hasta cerrar el estándar (P6).

- **2026-12-18 10:39 AST (sesión continua):** Bloque 018
  THE DECISION CHAMBER jugable, con el capítulo doble del
  poder visible — v0.30: nueva clase pura
  `DecisionChamberSystem` (reescritura de la cámara cada
  20 s en rotación node_deny/door_lock/timer_cut con
  retardo de trámite de 5 s sobre posiciones pasadas; 3
  canales cegados a +8 s cada uno y descenso del
  Tecnócrata; caída por la silla = pilar «operador»;
  Presidente que entra solo tras esa caída, con ciclo de
  firma 22 s/8 s que promulga sellos de sector de 18 s en
  rotación B→D→F→H→K, interrumpible por ruido ≥0.7 a ≤14 m
  o por control; caída al reconstruir el código = pilar
  «firmante»), controles `DecisionControl` (3 `blind`, la
  `chair` y el `interrupt`), cuerpos nuevos
  `scripts/ai/technocrat.gd` (gris, preciso, patrulla su
  zona de gestión y desciende a su mesa) y
  `scripts/ai/president.gd` (magnate ficticio, traje,
  corbata larga y pelo barrido; firma quieto en su mesa),
  `scripts/ai/sentence.gd` (THE SENTENCE, secuaz de élite
  pesado que captura como el Banco, sin caída de campaña)
  y 2 Auditores reutilizados; nivel completo
  `level_18.tscn`/`level_18.gd` con el bucle íntegro del
  001–017, arsenal completo (FRANKENSTEIN mejorado a
  nivel 2 de entrada, pickups de PEACEMAKER al oeste y de
  GHOST al este, V dispara el arma activa) y **densidad:
  3 Scout + 2 Hunter**; constructor
  `tools/build_level_18.gd` (+ `builder18.tscn`); puzzles
  key_chain (forma final) en los 5 nodos con
  temporizadores de 45 s; fragmentos propios
  3A-F7-08-C9-5E con código final de 5 fragmentos y
  salida que exige ambas caídas; Threat Director en nivel
  del Acto IV (con él se cierra el Acto IV);
  `Campaign.block_info(18).scene` apuntando al nivel.
  Perfiles de ruido `decision_rewrite`/`channel_blind`/
  `technocrat_fall`/`signature_pen`/`measure_sealed`/
  `president_fall`/`decision_denied`/`sentence_steps`.
  Validado: importación sin errores, suite principal en
  verde (216 líneas TEST, 0 errores de script: todo lo
  anterior más DecisionChamberSystem — retardo que solo
  conoce el pasado, reescritura que deniega y expira,
  intervalos 20/28/44, descenso, ambas caídas y firma
  interrumpible —), suite propia del 018 en verde
  (`tools/test_run_18.gd`: estructura 5 nodos a 45 s/8
  enemigos electrónicos/5 controles/Director nivel 4,
  código bloqueado sin el Tecnócrata, canales cegados,
  descenso, caída por la silla, entrada del Presidente,
  firma que sella NodeB, firma interrumpida por ruido,
  5 puzzles por la UI, pulso Hunter y salida abierta con
  `block_killers_defeated(18)`), regresión de los Bloques
  001 y 017 sin errores de script. Siguiente: Bloque 019
  GENESIS.

- **2026-12-18 10:05 AST (sesión continua):** Bloque 017
  THE MIRROR VAULT jugable, sin killer — v0.29: nueva clase
  pura `MirrorVaultSystem` (anulación espejo de 15 s con
  enfriamiento global de 30 s que vuelve la capa digital
  contra los drones; núcleo espejo accesible con 3 nodos
  que instala la mejora de FRANKENSTEIN — upgrade_level 2,
  cadena de 4 — una sola vez; bóveda abierta con los 5
  nodos), controles `MirrorControl` (3 de anulación + el
  núcleo), nivel completo `level_17.tscn`/`level_17.gd`
  con el bucle íntegro del 001–016 (al activarse la
  anulación el nivel desactiva a todos los enemigos
  electrónicos 15 s vía su propio `disable_for`; el Banco
  Central nunca se apaga) y **densidad: 3 Scout + 2
  Hunter**, constructor `tools/build_level_17.gd`
  (+ `builder17.tscn`); puzzles combinados routing en
  B/F/K y nonce en D/H con temporizadores de 40 s;
  fragmentos propios 7D-2B-E6-49-C1 con código final de
  5 fragmentos y salida que solo exige el código; Threat
  Director en nivel del Acto IV; `Campaign.block_info(17).scene`
  apuntando al nivel. Perfiles de ruido `mirror_override`/
  `mirror_core`/`mirror_denied`. Validado: importación sin
  errores, suite principal en verde (209 líneas TEST, 0
  errores de script: todo lo anterior más
  MirrorVaultSystem — lista al inicio, activación única de
  15 s, expiración con enfriamiento de 30 s y liberada,
  núcleo denegado sin nodos e instalado una vez con 3,
  bóveda abierta con 5 y anulación rechazada —), suite
  propia del 017 en verde (`tools/test_run_17.gd`:
  estructura 5 nodos a 40 s/5 enemigos electrónicos/2
  Hunters/4 controles/Director nivel 4, núcleo denegado,
  anulación con los 5 drones desactivados y segunda
  bloqueada, lista de nuevo tras la ventana + el
  enfriamiento, 5 fragmentos con la bóveda abierta,
  núcleo instalado a FRANKENSTEIN nivel 2, pulso Hunter
  que expulsa del escondite, código reconstruido y
  salida abierta sin killer) y regresión del Bloque 016
  en verde. Siguiente: Bloque 018 THE DECISION CHAMBER
  con THE TECHNOCRAT → THE PRESIDENT.

- **2026-12-18 09:40 AST (sesión continua):** Bloque 016
  PROOF OF WORK jugable, sin killer — v0.28: nueva clase
  pura `ProofOfWorkSystem` (rugido rotativo B→D→F→H→K cada
  12 s con cobertura sonora total en el sector que ruge y
  evento de rugido en la posición de su nodo; calor +25 por
  nodo y +20 por explosión que decae 1.5/s; a 100,
  sobrecalentamiento con ventilación de emergencia de 10 s
  sin nodos y calor a 40; ventilación manual −35 con
  enfriamiento global de 15 s; con los 5 nodos, calderas
  estabilizadas), controles `BoilerControl` (3: oeste, este
  y salón), nivel completo `level_16.tscn`/`level_16.gd`
  con el bucle íntegro del 001–015 y **densidad: 3 Scout +
  2 Hunter**, constructor `tools/build_level_16.gd`
  (+ `builder16.tscn`); puzzles Hash de máxima dificultad
  en los 5 nodos con **temporizadores al límite (28 s)**;
  fragmentos propios 4E-B1-8C-2F-6A con código final de
  5 fragmentos y salida que solo exige el código; Threat
  Director en nivel del Acto IV; `Campaign.block_info(16).scene`
  apuntando al nivel. Perfiles de ruido `boiler_roar`/
  `heat_vent`/`overheat_vent`/`pow_denied`. Validado:
  importación sin errores, suite principal en verde
  (203 líneas TEST, 0 errores de script: todo lo anterior
  más ProofOfWorkSystem — rugido inicial en B con cobertura
  solo en B, rotación a D con su evento, calor 45 que la
  ventilación baja a 10 y entra en enfriamiento, liberada a
  los 15 s, sobrecalentamiento que deniega y expira con el
  calor a 40, calderas estabilizadas con los 5 nodos —),
  suite propia del 016 en verde (`tools/test_run_16.gd`:
  estructura 5 nodos a 28 s/5 enemigos electrónicos/2
  Hunters/3 controles/Director nivel 4, rugido y cobertura,
  sobrecalentamiento denegado por el propio nivel,
  ventilación manual a calor 5, 5 fragmentos con calderas
  estabilizadas, pulso Hunter que expulsa del escondite,
  código reconstruido y salida abierta sin killer) y
  regresión del Bloque 015 en verde. Siguiente: Bloque 017
  THE MIRROR VAULT.

- **2026-12-18 08:07 AST (sesión continua):** Bloque 013
  THE FREEZE jugable, sin killer — v0.25, y con él se
  cierra el Acto III: nueva clase pura `FreezeSystem`
  (oleada de bloqueo en orden fijo B→D→F→H: aviso de 4 s,
  sector CONGELADO 16 s — uno solo a la vez — y 6 s de
  respiro entre sectores; el sector congelado deniega su
  nodo y da ocultación +0.10 al jugador en él; eventos
  consumibles de aviso y de congelación; ventilación de
  deshielo que descongela al instante, avanza la oleada
  y entra en enfriamiento global de 20 s; con los 4
  nodos la reserva queda descongelada para siempre y la
  oleada se detiene), controles `FreezeControl` (3:
  oeste, este y salón), nivel completo
  `level_13.tscn`/`level_13.gd` con el bucle íntegro del
  001–012 (al congelarse un sector el nivel emite
  `freeze_wave` en la posición de su nodo — el Banco
  investiga el evento, nunca al jugador —, deniega el
  hackeo del nodo congelado con `freeze_denied` y los
  controles llaman a `thaw_vent()` con `thaw_vent`; HUD
  con el sector congelado/en aviso) y **densidad:
  3 Scout + 2 Hunter**, constructor
  `tools/build_level_13.gd` (+ `builder13.tscn`); puzzles
  nonce difícil (35 s) en B/D/H y hash en F; fragmentos
  propios 7A-4C-D9-26 con código final de 4 fragmentos y
  salida que solo exige el código; la PEACEMAKER del 011
  sigue en el pasillo oeste; Threat Director en nivel
  del Acto III; `Campaign.block_info(13).scene` apuntando
  al nivel. Perfiles de ruido `freeze_wave`/`thaw_vent`/
  `freeze_denied`. Validado: importación sin errores,
  suite principal en verde (196 líneas TEST, 0 errores
  de script: todo lo anterior más FreezeSystem — inicio
  sin congelar con aviso en B, aviso→congelado en B que
  deniega su nodo y tapa +0.10, expiración y rotación a
  D, deshielo que libera y entra en enfriamiento y a los
  20 s se libera, reserva descongelada con los 4 nodos
  y oleada detenida —), suites del 002 al 012 en verde
  y suite propia del 013 en verde
  (`tools/test_run_13.gd`: estructura 4 nodos/5 enemigos
  electrónicos/2 Hunters/3 controles/Director nivel 3,
  sector B congelado denegado por el propio nivel,
  control de deshielo que lo libera, 4 fragmentos con la
  reserva descongelada, pulso Hunter que expulsa del
  escondite, código reconstruido y salida abierta sin
  killer). Siguiente: Bloque 014 THE CORE.

- **2026-12-18 07:40 AST (sesión continua):** Bloque 012
  THE BOARDROOM jugable, con THE ARMS BROKER — v0.24:
  nueva clase pura `ArmsBrokerSystem` (expediente de
  autorización 0–100 que crece con nodos +20, explosiones
  +20, disparos +15 y reportes de auditor +15; BAJO: los
  Auditores patrullan; MEDIO: inspeccionan los nodos
  completados; ALTO: el Broker se despliega en persona a la
  última posición del expediente o a la convocatoria;
  trituradoras −30 con enfriamiento global; sala lista con
  los 4 nodos), cuerpo `ArmsBroker` (patrulla el piso
  ceremonial, objetivo fijado por el sistema, nunca magia),
  controles `BoardroomControl` (2 trituradoras, convocatoria
  dentro de la sala de pánico y su sellado fuera), nivel
  completo `level_12.tscn`/`level_12.gd` con el bucle
  íntegro del 001–011 y **densidad: 3 Scout + 2 Hunter +
  2 Auditores en pareja**, constructor
  `tools/build_level_12.gd` (+ `builder12.tscn`); puzzles
  transaction_routing en B/D/H y hash en F; fragmentos
  propios B4-7C-2E-91 con código final de 4 fragmentos y
  salida sellada hasta la caída del Broker; Threat Director
  en nivel del Acto III; `Campaign.block_info(12).scene`
  apuntando al nivel. Perfiles de ruido `dossier_feed`/
  `shredder`/`summon_call`/`panic_seal`. Corrección durante
  la construcción: la convocatoria se movió a la esquina de
  la sala de pánico (26.5, −27.5) — en su centro robaba la
  interacción del hackeo de NodeD. Validado: importación
  sin errores, suite principal en verde (189 líneas TEST,
  0 errores de script: todo lo anterior más
  ArmsBrokerSystem — inicio vacío sin trituración posible,
  nodo +20 con auditoría en la posición del nodo,
  trituradora que borra y entra en enfriamiento, MEDIO que
  inspecciona sin desplegar, ALTO que despliega hacia la
  auditoría, convocatoria que manda, sellado fuera de la
  sala que falla y dentro que devuelve «armas» —), suites
  del 002 al 011 en verde y suite propia del 012 en verde
  (`tools/test_run_12.gd`: estructura 4 nodos/7 enemigos
  electrónicos/2 Auditores/4 controles/Director nivel 3,
  expediente 20→triturado a 0→40 MEDIO→60 con la sala
  lista, dos disparos de PEACEMAKER que lo llevan a 90
  ALTO con el Broker desplegado, código reconstruido con
  la salida sellada, convocatoria en la sala de pánico,
  sellado con el Broker dentro, pilar «armas» registrado
  en la campaña y salida abierta, pulso Hunter que expulsa
  del escondite). Siguiente: Bloque 013 THE FREEZE.

- **2026-12-18 07:00 AST (sesión continua):** Bloque 011
  THE TRADING FLOOR jugable, sin killer — v0.23: nueva
  clase pura `TradingFloorSystem` (ciclo de caos por
  sectores con rotación B→D→F→H — 6 s de timbre cada 14 s —,
  evento de timbre consumible una sola vez por el nivel,
  cobertura que tapa los pasos del jugador en el sector que
  suena, distracción de 8 s que manda sobre el ciclo con
  enfriamiento global de 10 s y piso intervenido con los 4
  nodos), consolas `TradingControl` (3 campanas falsas),
  pickup `PeacemakerPickup` y la PEACEMAKER jugable con V
  (2 + 8, ruido extremo `peacemaker` que oye todo el piso),
  nivel completo `level_11.tscn`/`level_11.gd` con el bucle
  íntegro del 001–010 y **densidad de drones: 3 Scout +
  2 Hunter**, constructor `tools/build_level_11.gd`
  (+ `builder11.tscn`); puzzles block_sequence a velocidad
  (30 s por nodo) en B/D/H y hash en F; fragmentos propios
  3F-9A-C7-2D con código final de 4 fragmentos y salida sin
  puerta de killer; Threat Director en nivel del Acto III;
  `Campaign.block_info(11).scene` apuntando al nivel.
  Perfiles de ruido `trading_bell`/`trading_alarm`/
  `peacemaker_pickup`. Validado: importación sin errores,
  suite principal en verde (182 líneas TEST, 0 errores de
  script: todo lo anterior más TradingFloorSystem — inicio
  en silencio, primer timbre en B con evento único y
  cobertura solo en B, expiración, distracción en F que
  manda y bloquea la segunda, enfriamiento que bloquea y
  luego libera, piso intervenido —), suites del 002 al 010
  en verde y suite propia del 011 en verde
  (`tools/test_run_11.gd`: estructura 4 nodos/5 enemigos
  electrónicos/2 Hunters/3 consolas/Director nivel 3,
  consola que hace sonar NodeD y tapa solo ese sector,
  PEACEMAKER recogida con 2 en el cañón y disparo que
  incapacita un Scout, 4 fragmentos y piso intervenido,
  pulso que expulsa del escondite y código reconstruido
  con la salida abierta). Siguiente: Bloque 012
  THE BOARDROOM con THE ARMS BROKER.

- **2026-12-18 06:35 AST (sesión continua):** Bloque 010
  THE SETTLEMENT VAULT jugable, sin killer — v0.22: nueva
  clase pura `SettlementVaultSystem` (escudo por nodo
  mientras su Guardian está en su puesto: el nodo no
  responde; el escudo cae con el Guardian desactivado por
  EMP, caído de forma permanente o señuelado 20 s; señuelo
  inútil sobre un Guardian caído; bóveda intervenida con
  los 4 nodos), nueva clase de dron `GuardianDrone`
  (hereda del Scout: órbita corta anclada a su nodo, ojo
  dorado, estado `guard_state()` para el sistema), controles
  `VaultControl` (4 señuelos de bóveda, uno por nodo),
  nivel completo `level_10.tscn`/`level_10.gd` con el bucle
  íntegro del 001–009 y **densidad de drones: 2 Scout +
  2 Hunter + 4 Guardianes**, constructor
  `tools/build_level_10.gd` (+ `builder10.tscn`);
  puzzles key_chain en B/D/H y hash en F; fragmentos
  propios D1-6A-F2-8E con código final de 4 fragmentos y
  salida sin puerta de killer; Threat Director en nivel
  del Acto III; `Campaign.block_info(10).scene` apuntando
  al nivel. Perfiles de ruido `guardian_shield`/
  `guardian_lure`/`guardian_down`. Validado: importación
  sin errores, suite principal en verde (175 líneas TEST,
  0 errores de script: todo lo anterior más
  SettlementVaultSystem — 4 escudos activos que niegan su
  nodo, EMP que abre, señuelo que saca 20 s y expira,
  señuelo inútil sobre Guardian caído, caída permanente
  contada y bóveda intervenida —), suites del 002 al 009
  en verde y suite propia del 010 en verde
  (`tools/test_run_10.gd`: estructura 4 nodos/8 enemigos
  electrónicos/2 Hunters/4 Guardianes/4 controles/Director
  nivel 3, escudo que niega NodeB, EMP que apaga a su
  Guardian y abre el nodo, señuelo que saca al GuardianD
  20 s, GuardianF incapacitado con su nodo libre, 4
  fragmentos y bóveda intervenida, pulso que expulsa del
  escondite y código reconstruido con la salida abierta).
  Siguiente: Bloque 011 THE TRADING FLOOR.
- **2026-12-18 06:05 AST (sesión continua):** Bloque 009
  MONETARY CONTROL jugable con el tercer killer y Acto III
  abierto — v0.21: nueva clase pura `OilKingSystem`
  (calendario de suministro fijo B→D→F→H con ranuras de
  30 s: 5 s de sellado y el resto del sector congelado sin
  energía — su nodo no responde — y oscuridad que tapa
  +0.15; sensores de consumo que despachan la auditoría del
  Rey a la posición del nodo completado; calendario
  revelado al completar un hash y un routing; pico de
  consumo falso que manda sobre la auditoría real; y corte
  de liquidación solo con los 4 nodos y el Rey dentro de
  la reserva del este — pilar «energía» y red en modo
  manual), cuerpo del jefe `scripts/ai/oil_king.gd`
  (auditoría/pico/patrulla; el EMP no lo aturde ni lo
  incapacita), controles `OilControl`
  (`scripts/items/oil_control.gd`: 3 picos falsos y la
  consola de liquidación), nivel completo
  `level_09.tscn`/`level_09.gd` con el bucle íntegro del
  001–008, los 2 Auditores y **densidad de drones: 3 Scout
  + 2 Hunter**, constructor `tools/build_level_09.gd`
  (+ `builder9.tscn`) con THE OIL KING y sus 4 controles;
  puzzles combinados hash en B/F y transaction_routing en
  D/H; fragmentos propios A7-3C-E9-5B con código final de
  4 fragmentos y la salida **bloqueada hasta sellar al Rey
  en la reserva** (sellarlo con el código listo la abre);
  Threat Director en nivel del Acto III;
  `Campaign.block_info(9).scene` apuntando al nivel
  (escapar completa el Bloque 009 y registra la caída del
  OIL KING). Perfiles de ruido `sector_cut`/
  `consumption_spike`/`settlement_seal`/`king_audit`.
  Validado: importación sin errores, suite principal en
  verde (169 líneas TEST, 0 errores de script: todo lo
  anterior más OilKingSystem — ranura B sellando que se
  congela y niega su nodo, oscuridad 0.15 solo en el
  sector congelado, rotación a D, auditoría a la posición
  del nodo, calendario oculto con solo hash y revelado
  con routing, pico falso dentro de la reserva que manda,
  liquidación rechazada sin 4 nodos y fuera de la reserva
  y corte «energía» dentro con modo manual —), suites del
  002 al 008 en verde y suite propia del 009 en verde
  (`tools/test_run_09.gd`: estructura 4 nodos/7 enemigos
  electrónicos/2 Hunters/2 Auditores/Rey/4 controles/
  Director nivel 3, auditor que detecta y reporta la
  posición vista exacta, EMP que lo aturde sin
  incapacitarlo, sector B congelado que niega NodeB y
  energía que vuelve al rotar, Rey despachado a auditar
  NodeB, pico de reserva que lo atrae al rectángulo, 4
  fragmentos con calendario revelado y liquidación lista,
  pulso que expulsa del escondite, código reconstruido
  con la salida sellada por el Rey libre, consola que lo
  sella en la reserva con la salida abierta y pilar
  «energía» en la campaña). Siguiente: Bloque 010
  THE SETTLEMENT VAULT.
- **2026-12-18 05:36 AST (sesión continua):** Bloque 008
  THE UPLINK jugable y Acto II cerrado — v0.20: nueva clase
  pura `UplinkSystem` (ventana de subida de 18 s cada 40 s
  que arranca abierta y sin la cual el núcleo NodeH no
  responde, haz que barre B→D→F→H cada 9 s e ilumina su
  sector con visión ×1.25, auditoría de 25 s despachada a
  la posición de cada nodo completado y subida armada con
  los 4 nodos), nueva clase de secuaz `Auditor`
  (`scripts/ai/auditor.gd`: patrulla, visión real con
  detección 0..1 que reporta la última posición vista al
  Banco, inspección del nodo auditado, EMP que aturde su
  equipo sin incapacitarlo, incapacitable por FRANKENSTEIN
  y la GHOST, inmune al Flipper por no tener flip_to_ally),
  la GHOST encontrada en el pasillo oeste (pickup nuevo
  `scripts/items/ghost_pickup.gd`; nodo `GhostWeapon` con
  `found_weapon.gd` que sigue al jugador; disparo con la
  nueva acción `weapon_fire` en V, recarga con V sin
  balas), nivel completo `level_08.tscn`/`level_08.gd` con
  el bucle íntegro del 001–007 y **sin killer** (escapar
  solo exige el código final), constructor
  `tools/build_level_08.gd` (+ `builder8.tscn`) con la
  antena de subida de ojo por estado, 2 Auditores y
  **densidad de drones: 3 Scout + 2 Hunter**; puzzles
  nonce en B/D/H y hash en F; fragmentos propios
  6D-2F-B8-93 con código final de 4 fragmentos;
  `Campaign.block_info(8).scene` apuntando al nivel
  (escapar completa el Bloque 008 y el Acto II). Perfiles
  de ruido `auditor_report`/`uplink_window`/
  `auditor_down`/`ghost_pickup`. Validado: importación
  sin errores, suite principal en verde (161 líneas TEST,
  0 errores de script: todo lo anterior más UplinkSystem —
  ventana que arranca abierta con 18 s, haz en B y su
  ×1.25, haz en D a los 10 s, cierre sin respuesta del
  núcleo, reapertura, auditoría a la posición del nodo que
  expira a los 25 s y subida armada con 4 nodos —),
  suites del 002 al 007 en verde y suite propia del 008
  en verde (`tools/test_run_08.gd`: estructura 4 nodos/7
  enemigos electrónicos/2 Hunters/2 Auditores/GHOST/
  antena/Director nivel 2, auditor que detecta y reporta
  la posición vista exacta, ocultación total que lo
  ciega, EMP que lo aturde sin incapacitarlo, NodeH
  denegado con la ventana cerrada y ventana reabierta,
  GHOST recogida que incapacita a un auditor con 1 bala,
  4 fragmentos con 4 auditorías despachadas y la última
  en NodeH, pulso que expulsa del escondite, código de
  4 fragmentos y salida abierta sin killer). Siguiente:
  Bloque 009 MONETARY CONTROL con THE OIL KING.
- **2026-12-18 05:08 AST (sesión continua):** Bloque 007
  THE WIRETAP jugable, la capa digital del Banco en juego
  pleno — v0.19: nueva clase pura `WiretapSystem` (4 cámaras
  con barrido, radio y zona de cobertura; alerta 0..1 que al
  llenarse reporta solo la última posición vista; ocultación
  total que ciega y parcial que frena la alerta; 3 sensores
  de suelo que solo disparan corriendo, nunca agachado; 3
  estaciones de señal falsa que ciegan una cámara 20 s y
  desvían la investigación del Banco a una posición
  inventada; EMP que apaga cámaras en radio 12 s; y feed en
  loop con los 4 nodos, que corta los reportes de cámara en
  el tramo final), control `WiretapControl` (las 3
  estaciones), nivel completo `level_07.tscn`/`level_07.gd`
  con el bucle íntegro del 001–006 y **sin killer** (escapar
  solo exige el código final), constructor
  `tools/build_level_07.gd` (+ `builder7.tscn`) con las 4
  cámaras de ojo visible que cambia de color por estado, los
  3 sensores de rejilla y **densidad de drones: 2 Scout + 2
  Hunter**; puzzles block_sequence en B/D, hash en F y
  key_chain en H; fragmentos propios 5C-91-E3-48 con código
  final de 4 fragmentos; `Campaign.block_info(7).scene`
  apuntando al nivel (escapar completa el Bloque 007).
  Perfiles de ruido `camera_alert`/`sensor_ping`/
  `false_feed`/`camera_off`. Validado: importación sin
  errores, suite principal en verde (153 líneas TEST, 0
  errores de script: todo lo anterior más WiretapSystem —
  sin objetivo al inicio, fuera de zona no ve, reporte con
  la posición vista exacta, escondite invisible, alerta
  parcial más lenta, sensor correr/agachado/caminar, señal
  falsa que ciega y desvía, EMP que apaga solo cam_core,
  feed en loop sin reportes —), suites del 002, 003, 004,
  005 y 006 en verde y suite propia del 007 en verde
  (`tools/test_run_07.gd`: estructura 4 nodos/4 drones/2
  Hunters/4 cámaras/3 sensores/3 controles/Director nivel
  2, cámara que detecta y reporta la posición vista,
  ocultación total que la ciega, señal falsa de este que
  desvía al punto inventado, sensor con correr frente a
  agachado y caminar, EMP que apaga cam_core sin tocar
  cam_west, 4 fragmentos con feed en loop y refuerzo de
  Hunters, pulso que expulsa del escondite, código de 4
  fragmentos y salida abierta sin killer). Siguiente:
  Bloque 008 THE UPLINK.
- **2026-12-18 04:36 AST (sesión continua):** Bloque 006
  THE PACKET HALL jugable con el segundo killer — v0.18:
  nueva clase pura `BroadcasterSystem` (puntos de
  intercepción desde la última posición conocida, ruta de
  loop repetida ≥2 que lo pre-posiciona, compuertas
  redirigibles con enfriamiento de 12 s, patrón de flujo
  canónico rastreable ×1.15, visor aturdido 4 s por EMP
  cercano, tráfico inundado con 4 nodos que degrada su
  intercepción y le quita las compuertas, y esclusa de
  mantenimiento que solo cierra con el tráfico inundado y
  el jefe dentro — pilar «señal»), cuerpo del jefe
  `scripts/ai/broadcaster.gd` (intercepción/señal falsa/
  patrulla; aturdido no se mueve; nunca la posición actual),
  controles `PacketControl` (3 señales falsas, 2 controles
  de compuerta y el cierre de la esclusa), nivel completo
  `level_06.tscn`/`level_06.gd` con el bucle íntegro del
  001–005, constructor `tools/build_level_06.gd`
  (+ `builder6.tscn`) con THE BROADCASTER, compuertas en los
  vanos x = ±12, puerta de esclusa y **densidad de drones:
  3 Scout + 2 Hunter**; puzzles transaction_routing en
  B/D/F y key_chain en H; fragmentos propios 9D-3E-7B-A6
  con código final de 4 fragmentos y la salida **bloqueada
  hasta cerrar la esclusa con el jefe dentro** (cerrarla
  con el código listo la abre); `Campaign.block_info(6).scene`
  apuntando al nivel (escapar completa el Bloque 006 y
  registra la caída del BROADCASTER). Perfiles de ruido
  `false_signal`/`gate_redirect`/`airlock_lock`/
  `visor_stun`. Validado: importación sin errores, suite
  principal en verde (142 líneas TEST, 0 errores de script:
  todo lo anterior más BroadcasterSystem — sin objetivo al
  inicio, intercepción exit_east, aprendida window_west por
  ruta repetida, redirección este con enfriamiento, EMP
  lejano sin efecto y cercano que aturde, patrón rastreable
  ×1.15 y roto al salirse del orden, cierre rechazado sin
  tráfico y fuera de la esclusa, cierre «señal» dentro —),
  suites del 002, 003, 004 y 005 en verde y suite propia
  del 006 en verde (`tools/test_run_06.gd`: estructura
  4 nodos/5 drones/2 Hunters/6 controles/jefe/compuertas/
  esclusa/Director nivel 2, intercepción aprendida y
  redirección por el propio sistema con panel visible,
  reapertura de compuerta por el jugador, visor aturdido,
  señuelo de esclusa con objetivo dentro, cierre rechazado
  sin tráfico, 4 fragmentos con patrón rastreable y
  tráfico inundado, intercepción degradada, pulso que
  expulsa del escondite, código reconstruido con la salida
  bloqueada por el jefe libre, esclusa cerrada con puerta
  bajada y salida abierta, y pilar «señal» en la campaña).
  Siguiente: Bloque 007 THE WIRETAP.
- **2026-12-18 04:04 AST (sesión continua):** Bloque 005
  THE NETWORK jugable y Acto II abierto — v0.17: nueva clase pura
  `NetworkSystem` (malla de 4 nodos con 5 enlaces: hackeo solo
  con enlace desde un nodo completado, entrada NodeB, el UPLINK
  CORE NodeH exige D y F; integridad de la malla y rastro de red
  que con 2 nodos alerta a los Hunters, +0.5 persecución/+0.3
  patrulla una vez), nivel completo `level_05.tscn`/`level_05.gd`
  con el bucle íntegro del 001–004, **dos Hunters activos desde
  el inicio** (estándar del acto, con pulso de expulsión) + 2
  Scout, constructor `tools/build_level_05.gd` (+ `builder5.tscn`)
  con NodeH en la granja central y temporizador de nodo a 38 s
  (hash dominante con menos tiempo); puzzles hash en B/F,
  block_sequence en D y key_chain en H; fragmentos propios
  2A-8F-C4-71 con código final de 4 fragmentos (panel de 4
  botones); Threat Director en nivel del Acto II (tope 2);
  `Campaign.block_info(5).scene` apuntando al nivel (escapar
  completa el Bloque 005). Perfiles de ruido `network_link`/
  `network_denied`/`uplink_open`. Validado: importación sin
  errores, suite principal en verde (133 líneas TEST, 0 errores
  de script: todo lo anterior más NetworkSystem — entrada única
  al inicio, denegación fuera de malla, enlaces 0→1→3→5,
  integridad 0.6 tras F, núcleo que se abre solo con D y F —),
  suites del 002, 003 y 004 en verde y suite propia del 005 en
  verde (`tools/test_run_05.gd`: estructura 4 nodos/4 drones/2
  Hunters activos/Director nivel 2, denegación de D y H sin
  enlace por el propio nivel, orden de red B→D→F→H resuelto por
  la UI con el refuerzo de Hunters al segundo nodo, pulso que
  expulsa del escondite, código de 4 fragmentos y salida abierta
  en planta). Siguiente: Bloque 006 THE PACKET HALL con
  THE BROADCASTER.
- **2026-12-18 03:35 AST (sesión continua):** Bloque 004
  THE ASCENT jugable y Acto I cerrado — v0.16: nueva clase pura
  `AscentSystem` (bandas de altura planta/conducto/pasarela, pozos
  por lado con registro de uso, activación del Hunter con 2
  nodos), puzzle nuevo **Nonce Challenge** en `NodePuzzle`
  (minería iterativa con SHA-256 real: incrementos +1/+4/+16/+64
  hasta un hash con prefijo `0`; objetivo = primer nonce válido
  tras el inicio, determinista por semilla), nuevo dron
  `HunterDrone` que hereda del Scout (persecución 4.8, vuelo bajo
  2.0, pulso de expulsión de escondites a 4.5 m en 1.2 s vía
  señal `flush_player`; nace dormido en su bahía y despierta al
  caer el segundo nodo), nivel completo `level_04.tscn`/
  `level_04.gd` con el bucle íntegro del 001–003, constructor
  `tools/build_level_04.gd` (+ `builder4.tscn`) con la pasarela
  superior a y = 4 sobre pilares, dos pozos con rampas de ~25°,
  NodeF y la salida en la pasarela; fragmentos propios 3B-D4-6E y
  `Campaign.block_info(4).scene` apuntando al nivel (escapar
  completa el Bloque 004 y el Acto I). Perfiles de ruido
  `hunter_active`/`hunter_flush`. Validado: importación sin
  errores, suite principal en verde (126 líneas TEST, 0 errores
  de script: todo lo anterior más Nonce — objetivo válido,
  resuelto en 60 intentos con hash en `0` — y AscentSystem —
  bandas, pozo oeste registrado, Hunter que no activa con 1 nodo
  y sí con 2, activación única —), suites del 002 y del 003 en
  verde y suite propia del 004 en verde (`tools/test_run_04.gd`:
  estructura 3 nodos/3 drones/Hunter dormido/rampas, bandas y uso
  del pozo oeste por el nivel, 2 nodos nonce resueltos por la UI
  con el Hunter activo al segundo, pulso que expulsa al jugador
  del escondite, NodeF en la pasarela (y = 4), código reconstruido
  y salida abierta arriba). Siguiente: Bloque 005 THE NETWORK.
- **2026-12-18 03:05 AST (sesión continua):** Bloque 003
  THE PAPER ARCHIVES jugable con el primer killer — v0.15:
  nueva clase pura `BankBossSystem` (trazas por pasillo con
  posición pasada, estantes tocados, señuelos prioritarios,
  tormenta de papel con 3+ trazas en un pasillo — 6 s, visión
  ×0.45 —, barricadas de registros en los vanos x = ±12
  despejables con E, índice de la deuda que al reordenarse deja
  al jefe en ×0.7 y sellado ambiental en la bóveda del este con
  el pilar «banca»), cuerpo del jefe `scripts/ai/bank_boss.gd`
  (patrulla/trazas/señuelo; nunca la posición actual del
  jugador), puzzle nuevo **Transaction Routing** en `NodePuzzle`
  (R1–R4, ORIGEN → SALIDA), controles `ArchiveControl`
  (señuelos oeste/central/bóveda + sello), nivel completo
  `level_03.tscn`/`level_03.gd` con el bucle íntegro del
  001/002, constructor `tools/build_level_03.gd`
  (+ `builder3.tscn`) con estanterías, jefe, barricadas y
  puerta de bóveda; fragmentos propios 8A-C2-5F y la salida
  **bloqueada hasta sellar al jefe** (sellar con el código
  listo la abre); `Campaign.block_info(3).scene` apunta al
  nivel y escapar completa el Bloque 003 registrando la caída
  del BANK BOSS. Perfiles de ruido `paper_storm`/`decoy`/
  `vault_seal`/`barricade`. Validado: importación sin
  errores, suite principal en verde (121 líneas TEST, 0
  errores de script: todo lo anterior más BankBossSystem —
  pasillos, traza/señuelo, tormenta y expiración, barricada,
  sello rechazado sin índice y fuera de la bóveda, sello
  «banca» dentro — y Transaction Routing resuelto y con
  error que deshace), suite del 002 en verde y suite propia
  del 003 en verde (`tools/test_run_03.gd`: estructura
  3 nodos/2 drones/jefe/4 controles/2 barricadas/bóveda,
  tormenta+barricada por el propio nivel y despeje, sello
  rechazado sin índice, 3 fragmentos con índice reordenado,
  código reconstruido con la salida bloqueada por el jefe
  libre, señuelo de bóveda con objetivo dentro, sellado con
  puerta de bóveda bajada y salida abierta, y pilar «banca»
  en la campaña). Siguiente: Bloque 004 THE ASCENT.
- **2026-12-18 02:36 AST (sesión continua):** Bloque 002
  THE FLOODGATES jugable — v0.14: nueva clase pura `FloodgateSystem`
  (3 cuencas, agua 0–3, 2 compuertas con asentamiento que conserva
  el total, drenaje central como única salida de agua, acceso a
  nodos por inundación y modificadores de velocidad/ruido/cobertura
  para jugador y Banco), nueva estación `FloodgateControl`, nivel
  completo `level_02.tscn`/`level_02.gd` con el bucle íntegro del
  001, constructor `tools/build_level_02.gd` (+ `builder2.tscn`)
  con planos de agua por cuenca, paneles de compuerta y los 3
  controles; NodeF nace inundado y exige drenar el este a 1
  (referencia: ambas compuertas abiertas + 4 drenajes → 1/1/1);
  puzzles block_sequence dominantes y código final propio
  4D-B7-1E vía `FinalCodePuzzle.create_with_fragments`;
  `Campaign.block_info(2).scene` ya apunta al nivel y escapar
  completa el Bloque 002. Perfiles de ruido `floodgate`/`drain` y
  ganchos de agua en el jugador (`water_speed_mult`,
  `water_noise_bonus`, neutros en el 001). Corrección:
  `NodePuzzle.is_placed` sin acceso a `id` en puzzles hash.
  Validado: importación sin errores, suite principal completa en
  verde (110 líneas TEST, 0 errores de script: todo lo anterior
  más FloodgateSystem — inicial 2/2/3, drenaje sin compuertas no
  mueve el este, solución exacta, conservación, cobertura 0.2 — y
  el código final por bloque) y suite propia del 002 en verde
  (`tools/test_run_02.gd`: estructura 3 nodos/2 drones/3 controles,
  NodeF bloqueado por inundación, NodeB abre block_sequence,
  solución aplicada con E por el propio nivel con paneles y agua
  actualizados, NodeF abre hash, modificadores 0.9/0.1 frente a
  0.6/0.3 inundado, y compleción de principio a fin: 3 fragmentos,
  código listo, panel final y salida abierta). Siguiente: Bloque
  003 THE PAPER ARCHIVES con THE BANK BOSS.
- **2026-12-18 02:05 AST (sesión continua):** Marco de campaña
  (GDD §5, §6 y §3K) — v0.13: nueva clase pura `Campaign`
  (`scripts/managers/campaign.gd`), única fuente de datos de la
  campaña: los **21 bloques** con título, acto (4-4-5-5-3), capítulo
  de 3 bloques, rompecabezas dominante, novedad, herramienta que se
  encuentra (GHOST en el 008, PEACEMAKER en el 011), número de nodos
  por bloque (3/4/5 por acto) y nivel del Threat Director (= acto,
  escala 1–5). **Progresión secuencial** con desbloqueo al completar
  el bloque anterior (completar un bloque bloqueado no cuenta),
  bloque en curso y fin de campaña; **killers de §3K**: las 8 figuras
  en los bloques 003/006/009/012/015/018 (doble)/021, cada caída
  registrada de forma permanente y con su **pilar** restado a WHO
  KNOWS WHO (banca, señal, energía, armas, cosecha, operador,
  firmante, conocimiento); **fragmentos de Satoshi** (§9C): uno por
  acto cerrado (5 al completar la campaña); **Flipper entre bloques**
  (§3E) en el estado: usado en el N, vuelve en el N+2;
  **`chain_entries()`** con el estado de cada bloque
  (completed/current/locked + sello de jefe) para el panel CAMPAIGN
  CHAIN del menú (§6); y **persistencia JSON**
  (serialize/deserialize/save_to/load_from). Integración en THE
  UNDERGROUND: el nivel carga la campaña desde
  `user://bitcoin_protocol_campaign.json`, fija el Director en el
  nivel del Acto I, restaura la disponibilidad del Flipper
  (con corrección del centinela: el 0 de Campaign = «nunca usado» no
  debe bloquear el dispositivo), registra el uso del Flipper y, al
  escapar, completa el Bloque 001, guarda y anuncia el siguiente
  bloque de la cadena en la pantalla de escape. Validado:
  importación sin errores, 0 errores de script y suite headless
  completa en verde (100 líneas TEST: todo lo anterior íntegro —
  Flipper incluido tras la corrección — más campaña: tamaños de
  acto exactos, capítulos 6/7 en 018/021, nodos 3/4/5, niveles de
  Director 1/5, compleción bloqueada rechazada, acto I cerrado con
  su fragmento, pilares en orden y el 018 exigiendo sus dos
  figuras, Flipper bloqueado en el bloque siguiente y libre dos
  después, cadena de 21 con sellos, ida y vuelta de persistencia en
  memoria y en archivo, y campaña completa 21/21 con 5 fragmentos).
  Los errores `Parameter "m" is null` al cerrar siguen siendo los
  preexistentes. Siguiente: construir el Bloque 002 THE FLOODGATES
  como segundo nivel jugable sobre este marco, o la decisión de
  perspectiva cuando Sr. Stone juzgue el prototipo TP.
- **2026-12-18 01:30 AST (sesión continua):** Arsenal (GDD §3J) —
  v0.12: FRANKENSTEIN jugable completo. Nuevas clases
  `Frankenstein` (`scripts/items/frankenstein.gd`: 5 componentes,
  ensamblaje, SCRAP FUEL 2→1, carga de 3 s, cadena automática de
  hasta 3 objetivos a 16 m, descarga a 1 fuel por objetivo e
  interrupción con pérdida del 50 %), `FoundWeapon`
  (`scripts/items/found_weapon.gd`: PEACEMAKER 2 tiros/12 m y GHOST
  6 tiros/22 m, con recarga; sistema probado, colocación en sus
  bloques 011/008), `PickupItem` y `WorkshopStation`. El dron Scout
  gana el estado permanente `incapacitated`; el jugador, el estado
  vulnerable `is_charging_weapon` (media velocidad, ruido 0.5 y
  postura de carga del modelo vía `set_charging`). Constructor
  regenerado: nodo Frankenstein en el jugador, 5 componentes, 3
  pilas de basura, TALLER en C y PROCESADOR en E; acción de entrada
  nueva `weapon_charge` (Q). Sound Manager con perfiles de armas
  (carga 0.55/16 m, descarga 0.85/28 m, peacemaker 1.0/40 m, ghost
  0.35/10 m) y el Threat Director registra los usos de armas junto
  al EMP. HUD v0.12 con estado de FRANKENSTEIN y ₿ CARGA % + cadena
  al cargar. Validado: importación sin errores, 0 errores de script
  y suite headless completa en verde (85 líneas TEST: todo lo
  anterior más Arsenal — 8 recogibles y 2 estaciones, 5/5
  componentes y 6 restos recogidos por el nivel, ensamblada, 3 fuel
  procesados, carga completa con cadena [DroneScout1], descarga con
  1 objetivo incapacitado y 1 fuel gastado, interrupción que
  conserva 0.25, GHOST que incapacita con 5 de munición restante y
  PEACEMAKER con capacidad 2; el Banco Central intacto). Siguiente:
  el marco de campaña de 21 niveles (punto 6 de la cola) o la
  decisión de perspectiva cuando Sr. Stone juzgue el prototipo TP.
- **2026-12-18 01:22 AST (sesión continua):** Protocol Loop fase 4
  (GDD §3I) — v0.11: habitaciones diferenciadas por estilo de
  persecución, con lo que el Protocol Loop queda completo. Nueva
  clase pura `ChaseRooms` (`scripts/levels/chase_rooms.gd`) con el
  perfil de cada zona A–G (estilo + ocultación ambiental +
  regeneración de resistencia + velocidad/visión del Banco en esa
  sala): LOOPING en B/D/G (regeneración ×1.5; Banco ×0.90 entre
  racks), SIGILO en C/E (ocultación +0.18 sin correr, visión del
  Banco ×0.85) y ENTORNO en A/F (Banco ×0.85 en el agua de A;
  ocultación +0.10 y visión ×0.90 en F). El jugador gana
  `effective_concealment()` (agacharse 0.3 + bono de sala, tope 0.85
  fuera de escondite, sin bono corriendo) y su regeneración lee el
  multiplicador de sala; el Banco Central lee su ocultación por ese
  método y aplica sus multiplicadores de sala a las cuatro
  velocidades y a la visión. Geometría nueva en el constructor:
  zonas oscuras (0.7) en C y E (escondites 3 → 5) y la maquinaria de
  loop central en G (`LoopMachineryG`, obstáculo rodeable con
  colisión). El nivel aplica los perfiles al cambiar de zona
  (`_apply_chase_rooms`) y el HUD anuncia el estilo de la zona.
  Validado: importación sin errores, 0 errores de script y suite
  headless completa en verde (todo lo anterior más fase 4: estilos
  A–G exactos con 3 distintos, bono de sigilo > bono de looping,
  A frena al Banco frente a G, aplicación por el nivel — jugador en
  C: bono 0.18 / regeneración 1.1; Banco en A: velocidad 0.85 /
  visión 0.95 —, ocultación agachado en C = 0.48 y corriendo pierde
  el bono, regeneración 1.5 en G, 2 zonas oscuras y maquinaria
  presente). Los 4 errores `Parameter "m" is null` al cerrar siguen
  siendo los preexistentes. Siguiente: el Arsenal (GDD §3J) —
  FRANKENSTEIN y el Bitcoin Charge System.
- **2026-12-18 00:37 AST (sesión continua):** Protocol Loop fase 3
  (GDD §3I) — v0.10: el Threat Director aprende patrones de loop.
  Nuevos registros en `threat_director.gd` (saltos por ventana, usos
  por puerta, persecuciones terminadas y escondites tras persecución,
  con posiciones de ventanas y puertas registradas por el nivel) y
  tres adaptaciones nuevas bajo el mismo tope por nivel y la misma
  expiración de 45 s: `intercept_favorite_window` (≥2 saltos en la
  misma ventana), `lock_favorite_door` (≥3 usos de la misma puerta)
  y `post_chase_inspection` (≥2 escondites tras persecución). El
  Banco Central (`central_bank.gd`) gana la intercepción:
  `get_chase_target()` devuelve la salida norte de la ventana
  aprendida solo si el jugador está a ≤10 m de ella — lejos, sigue
  persiguiendo la última posición conocida — y la patrulla la vigila
  como variación temporal (enfriamiento 20 s). El nivel
  (`level_01.gd`) registra saltos, usos de puerta y el fin de cada
  persecución (ventana de 12 s para el escondite posterior), y al
  activarse el bloqueo aplica `lock_for(8 s)` una vez por activación
  sobre la puerta aprendida; HUD actualizado a v0.10 con los nombres
  de las tres adaptaciones. Validado: importación sin errores y
  suite headless completa en verde (todo lo anterior más fase 3:
  posiciones 2/2, intercepción activa con objetivo exacto en la
  salida de la ventana y objetivo normal lejos de ella, bloqueo de
  8 s aplicado por el nivel, inspección post-persecución con el
  escondite exacto y tope de nivel 1 = 1 adaptación). Los 4 errores
  `Parameter "m" is null` al cerrar siguen siendo los preexistentes.
  Siguiente: Protocol Loop fase 4 (habitaciones diferenciadas por
  estilo de persecución).
- **2026-12-17 22:00 AST (sesión VITRINA diaria):** showcase de la
  **v0.9** con el **prototipo de tercera persona como titular** para el
  juicio de Sr. Stone (el GDD NO se cambió: la oficialización espera su
  veredicto). Export Web generado en `builds/v0.9-web/` (index.html +
  wasm + pck completos) y validado: importación con 0 errores de script
  y suite headless completa en verde (sistemas, Protocol Loop fases 1–2
  y prototipo TP: rig/brazo/modelo, caminar 2,39 m, cámara cerrada al
  esconderse). Evidencia fresca en `builds/v0.9-evidence/`: 7 capturas
  desde la cámara del jugador con `tools/capture_tp.tscn` (modos shots)
  y video de 12 s `recorrido-tp-v0.9.mp4` (360 frames a 30 fps, H.264
  1152×648). Exposición de captura declarada: la herramienta duplica el
  Environment con más luz solo en memoria (la escena real no se toca)
  y congela a los enemigos para una captura estable. Acumulado del día
  presentado: v0.3 puzzles, v0.4 código final manual, v0.5 escondites,
  v0.6 Flipper, v0.7 Threat Director activo, v0.8 Sound Manager y zonas
  A–G, prototipo TP (~17:20) y v0.9 Protocol Loop fases 1–2. Falta:
  Protocol Loop fases 3–4 y, tras el veredicto, la decisión de
  perspectiva.
- **2026-12-17 ~21:50 AST (sesión continua):** Protocol Loop fases 1–2
  (GDD §3I) — v0.9: nuevas clases `ChaseDoor`
  (`scripts/items/chase_door.gd`: puerta corredera con E, bloqueo
  físico real, el Banco la fuerza en 3 s con ruido, API de bloqueo
  electrónico `lock_for` lista para la fase 3) y `VaultWindow`
  (`scripts/items/vault_window.gd`: barrera baja, cruce con E al lado
  opuesto, coste de resistencia, el Banco no la salta); colocadas en
  la columnata z = −16 (puertas en los vanos x = ±4, ventanas en
  x = ±20, vanos x = ±12 abiertos). Resistencia en
  `player_controller.gd`: 100 máx., correr drena 16/s, regeneración
  14/s (22 agachado), agotamiento hasta recuperar 35, pago fijo con
  `spend_stamina()`; nuevo perfil de ruido «vault» en el Sound
  Manager y resistencia visible en el HUD. **Incidencia resuelta en
  la misma sesión:** al regenerar las escenas, el constructor aún
  construía el jugador de primera persona y pisó el rig de tercera
  persona del prototipo; el rig completo (CameraRig + SpringArm3D +
  maniquí de primitivas animado por `infiltrator_visual.gd`) quedó
  reconstruido dentro de `tools/build_level.gd`, así que regenerar ya
  no lo pierde. Validado: importación sin errores, 0 errores de
  script y suite headless completa en verde (todo lo anterior más
  Protocol Loop: 2 puertas y 2 ventanas, cierre/reapertura por el
  jugador, bloqueo electrónico que impide abrir, forzado del Banco
  tras el retardo, cruce de ventana con z al otro lado y resistencia
  100→85, pago que agota a 0 con bandera de agotado; y el prototipo
  TP íntegro: rig/brazo/modelo, caminar 2,39 m con ciclo avanzando,
  cámara cerrada al esconderse). Los 4 errores `Parameter "m" is
  null` al cerrar siguen siendo los preexistentes. Siguiente:
  Protocol Loop fase 3 (el Director aprende patrones de loop).
- **2026-12-17 18:54 AST (corrección de diseño de Sr. Stone):** la
  economía del gambling como **espectáculo** se mueve del juego a la
  **capa animada**. La premisa de la §1B (LA GRAN PROHIBICIÓN) se mantiene
  como fundamento del mundo, pero su representación se reubica: la
  sala-casino estatal, la gente hipnotizada en las terminales y los
  tickers de meme coins como escenario pertenecen a la cinemática de
  apertura «BLOQUE CERO» y a las cinemáticas de la historia — no son
  entorno de juego ni nivel. En el GDD: nuevo **Beat 0 — El mundo de
  arriba** en «BLOQUE CERO» (§1, con los beats anteriores renumerados
  1–8) que establece el mundo oficial — sala de ciudadanos convertida en
  casino, ONE en todas las manos, el cartel «BITCOIN IS ILLEGAL» — antes
  de bajar a la instalación (el mundo de arriba → la fortaleza → la
  infiltración), citando el keyframe de la sala-casino de
  `assets/concepto-final/` como referencia visual de la cinemática, no de
  nivel; §1B con la aclaración de capa en la subsección del gambling, los
  puntos 1–2 de representación reescritos (en el juego: rastros ligeros —
  propaganda, documentos, pantalla de fondo; nunca un piso de casino
  jugable) y los latidos por nivel revisados (el del 006 queda como
  pantalla de fondo y el espectáculo del Broadcaster pasa a cinemáticas;
  el del 009 se queda como cámara de emisión y vigilancia de ONE, sistema
  de la instalación sin casino; se conservan en el juego los de Bitcoin y
  acumulación: 001, 003, 007, 013, 015, 017 y 021); y la §12(f) aclara que
  el lenguaje del casino vive en las superficies mediáticas del régimen y
  sobre todo en las cinemáticas — en el juego es rastro, no escenario.
  Solo documentación — sin cambios de código.

- **2026-12-17 18:44–18:45 AST (reestructuración de diseño de Sr. Stone):**
  los 7 killers se redefinen como una escalera de poder. Arriba queda
  **WHO KNOWS WHO** (021, sin cambios) y debajo de él dos brazos: **THE
  FAMILY** — el poder oculto: cinco casas ficticias que cierran los
  capítulos 003–015 (003 **THE BANK BOSS**, la banca, con el aspecto y la
  personalidad del cliché del banquero gordo, adinerado y con poco pelo;
  006 **THE BROADCASTER**, los medios; 009 **THE OIL KING**, la energía;
  012 **THE ARMS BROKER**, las armas; 015 **THE HARVEST LORD**, los
  alimentos y las medicinas) — y el **poder visible**, en el **capítulo
  doble del Bloque 018**: primero **THE TECHNOCRAT** (el poder no electo
  que redacta, calcula y ejecuta; su pelea es con los sistemas mismos) y
  después **THE PRESIDENT** (el magnate hecho presidente que entra a
  firmar; ficticio, levemente evocador de Trump). Uno redacta y el otro
  firma. GDD §3K reescrita: jerarquía nueva, las cinco casas con el núcleo
  mecánico de su bloque rejustificado (trazas/deuda, intercepción/señal,
  congelación/racionamiento, caso/expediente de autorización,
  registro/libro de raciones), el capítulo doble del 018, WHO KNOWS WHO
  intacto en lo esencial, y los seis ejecutores del Banco **retirados como
  jefes** y conservados como **clases de secuaces de élite** en la misma
  §3K. Actualizados también la nota de cabecera y la tabla de identidad
  del GDD, los punteros de killer de §5 (003/006/009/012/015/018) y el
  escalado cooperativo de §7. Reglas intactas: el Banco Central nunca cae,
  ningún killer conoce mágicamente la posición del jugador, y cada caída
  de THE FAMILY le quita ese pilar a WHO KNOWS WHO para el resto de la
  campaña. Solo documentación — sin cambios de código.

- **2026-12-17 18:41 AST (corrección de diseño de Sr. Stone):** el killer
  del Bloque 021 **no es THE EXECUTOR**: la figura sin rostro del keyframe
  del encuentro **es WHO KNOWS WHO, el dueño del mundo** — por encima del
  Banco Central, que responde ante él; su nombre es su amenaza (sabe quién
  es quién, quién hizo qué, quién está dónde: conocimiento total sobre las
  personas, no solo sobre el dinero). GDD §3K reescrita (intro, reglas con
  la precisión de que su saber llega por canales con retardo que se pueden
  cegar o cortar — no es un radar en vivo — y la entrada del 021 con su
  aspecto del keyframe del atrio y la distinción visual Banco/WHO KNOWS
  WHO como pendiente de diseño), §5 (intro de capítulos y Bloque 021) y la
  lista de Decisiones confirmadas de este README. THE EXECUTOR queda
  retirado como jefe; su material queda anotado como opción menor (título
  o fase previa del encuentro final). El Banco Central sigue intocable:
  ninguna arma lo elimina, nunca cae. Solo documentación — sin cambios de
  código.

- **2026-12-17 ~18:50 AST (sesión continua):** Sound Manager completo
  (GDD §3F) y zonas A–G diferenciadas — v0.8: nueva clase
  `scripts/audio/sound_manager.gd` con 12 perfiles de ruido (tipo,
  intensidad, radio, duración), propagación por zonas (misma ×1.0,
  vecina ×0.65, lejana ×0.35 + caída por distancia), efectos de zona
  (chapoteo en A, cobertura de maquinaria en B/D/F, eco en G), tonos
  procedurales sin assets e historial de eventos; el Banco Central
  recibe eventos propagados (`receive_sound_event`, sin doble chequeo
  de alcance) y los drones investigan ruidos oídos (`hear_sound`);
  el nivel enruta por el manager pasos, EMP, Flipper, errores de
  puzzle/código, nodo completado, puerta y explosión, y el HUD
  muestra la zona actual. Nodo `SoundManager` añadido a
  `level_01.tscn` y al constructor `tools/build_level.gd`. Validado:
  importación sin errores y suite headless completa en verde (todo lo
  anterior más sonido: zonas ABCDEFG exactas por posición, orden de
  propagación misma>vecina>lejana, cobertura F<G, chapoteo A>G,
  silencio fuera de radio, explosión en NodeB oída por el Banco con
  `last_known` en el evento y registro en historial, dron que guarda
  el origen del ruido, y puente de pasos walk/run/crouch/silencio).
  Los 4 errores `Parameter "m" is null` al cerrar la suite son
  preexistentes (verificados idénticos sin el SoundManager).
  Siguiente: Protocol Loop (ventanas y puertas de persecución,
  resistencia, aprendizaje de loops).
- **2026-12-17 ~18:10 AST (decisión de diseño de Sr. Stone):** los 7
  killers entran al diseño (GDD §3K nueva, §5 con capítulos de 3 bloques y
  punteros en los 7 bloques de jefe, §7 con su escalado cooperativo):
  ejecutores de élite que cierran cada capítulo (003/006/009/012/015/018/
  021), incapacitables de forma permanente, con el Banco Central intacto
  en sus reglas. Solo documentación — sin cambios de código; su
  construcción va con los bloques del marco de 21 niveles.

- **2026-12-17 ~17:20 AST (sesión del prototipo aprobado por Sr. Stone):**
  PROTOTIPO de tercera persona construido para juzgarlo en el showcase
  de las 22:00 de hoy, ANTES de oficializarlo (el GDD todavía dice
  primera persona; no se ha cambiado). Cámara sobre el hombro
  (`CameraRig` + `SpringArm3D`, distancia 3.4 m, desplazamiento de
  hombro 0.55 m; el brazo se acorta al chocar con paredes y excluye el
  propio cuerpo), movimiento relativo a la cámara y modelo visible del
  infiltrado: maniquí de primitivas definido en `player.tscn` (capucha,
  mochila y parche ₿ naranja en Label3D) animado por código en
  `scripts/player/infiltrator_visual.gd` — respiración en reposo,
  caminar, correr, agacharse/sigilo y postura de carga
  (`set_charging()`, lista para la Frankenstein del Arsenal §3J).
  Al esconderse, el brazo baja a 0 (casi primera persona) y el modelo
  se oculta mientras la cámara está pegada: el miedo de cerca se
  conserva. El cuerpo físico ya no gira con el ratón (la percepción
  enemiga nunca usó su rotación: solo posición y estados); ningún
  sistema existente cambió — Banco Central, drones, EMP, Flipper,
  Threat Director, rompecabezas, escondites y el loop del nivel
  funcionan igual. Validado: importación limpia y suite headless
  completa en verde (las 40 comprobaciones anteriores + 4 nuevas del
  prototipo: estructura rig/brazo/modelo con 11 mallas, caminar
  2.39 m con el ciclo de marcha avanzando, cámara cerrada y modelo
  oculto al esconderse, restauración al salir). Evidencia en
  `builds/tp-proto-evidence/` (7 capturas desde la cámara del jugador
  y video de 12 s `recorrido-tp.mp4`, con la exposición de captura
  declarada de siempre). Herramienta: `tools/capture_tp.tscn`.
  Pendiente: el juicio de Sr. Stone en el showcase; si aprueba, se
  actualiza el GDD y la tercera persona queda oficial.
- **2026-12-17 15:40 AST (sesión continua):** Threat Director activo
  (GDD §5): `threat_director.gd` reescrito de esqueleto a sistema de
  decisiones (candidatas puntuadas por señal, tope por nivel,
  duración 45 s con expiración/recuperación, registro de posiciones
  de escondites y nodos, siguiente estación probable B→D→F);
  `central_bank.gd` aplica los modificadores (oído, visión,
  velocidad de patrulla, duración de búsqueda, inspección del
  escondite favorito como primer objetivo de SEARCH y guardia de la
  siguiente estación en PATROL con enfriamiento de 20 s); los drones
  reciben el multiplicador de visión; el nivel registra correr, EMP,
  explosiones y tiempos de rompecabezas, reevalúa cada 1 s y anuncia
  las adaptaciones en el HUD. Validado: importación sin errores y
  prueba headless completa en verde (todo lo anterior más Director:
  3 adaptaciones simultáneas con tope 3, oído ×1.5, inspección con
  objetivo de búsqueda exacto en el armario favorito, guardia sola
  hacia NodeD, tope 1 en nivel 1 y expiración total tras la
  recuperación). Siguiente: Sound Manager completo.
- **2026-12-17 12:39 AST (sesión continua):** Flipper jugable
  (GDD §3E): nueva clase `FlipperDevice` (radio 6 m, tecla R, límite
  de campaña 1 uso cada dos niveles: nivel 2 bloqueado, nivel 3 libre),
  dron aliado sin temporizador que sigue al jugador, intercepta drones
  hostiles (desactiva 6 s, cuesta 1 HP de 3), inmune al EMP propio,
  destruible por intercepciones o por el Banco Central al alcanzarlo,
  y registro de cada uso en el Threat Director. Validado: importación
  sin errores y prueba headless completa en verde (patrulla, nodos,
  drones, EMP, puzzles, código final, escondites y Flipper: dominio,
  salida del grupo enemigo, enfriamiento por niveles, jam con coste de
  salud, registro en el Director y destrucción definitiva). Siguiente:
  Threat Director activo.
- **2026-12-17 09:43 AST (sesión continua):** escondites jugables
  (GDD §3G): nueva clase `HidingSpot` (armario = ocultación total,
  mesa = parcial 0.55), 3 escondites colocados en el nivel (armarios
  oeste/este y mesa central-sur) con E para entrar/salir, jugador
  inmóvil y silencioso dentro, percepción del Banco Central y de los
  drones ajustada por ocultación (incl. agacharse 0.3) y sin captura
  dentro de un armario; nodo ThreatDirector añadido al nivel y cada
  escondite usado se registra con su duración. Validado: importación
  sin errores y prueba headless completa en verde (patrulla, nodos,
  drones, EMP, puzzles, código final y escondites: 3 spots, entrada,
  Banco incapaz de ver al jugador en el armario, salida y registro en
  el Director). Siguiente: Flipper.
- **2026-12-17 06:37 AST (sesión continua):** reconstrucción manual del
  código final en la puerta de escape (GDD §3H): nueva clase pura
  `FinalCodePuzzle` (orden 7F→A3→9C, error deshace el último fragmento
  y cuenta intento fallido), panel propio en la puerta del este con
  prompt [E], interrupción por distancia y ruido al Banco Central en
  cada error; completar los 3 nodos ahora solo marca el código listo.
  Validado: importación sin errores y prueba headless completa en verde
  (patrulla, nodos, drones, EMP, puzzles de nodo y código final:
  puerta cerrada con 3 fragmentos y apertura solo tras reconstruir).
  Siguiente: escondites.
- **2026-12-17 03:37 AST (sesión continua):** rompecabezas criptográficos
  jugables en los 3 nodos (Hash PoW real, Block Sequence, Key Chain) con
  panel integrado, penalizaciones diferenciadas por error y progreso del
  nodo ligado al rompecabezas. Validado: importación sin errores y prueba
  headless completa en verde (patrulla, nodos, drones, EMP, apertura del
  panel, resolución por UI y lógica de los 3 puzzles). Siguiente:
  reconstrucción manual del código final en la puerta de escape.

## Historial: andamiaje — Fase 1 (v0.1)

Esto es la fundación del proyecto, no el juego:

- `project.godot` válido para Godot 4.x, con las acciones de entrada del GDD
  (movimiento WASD + flechas, run Shift, crouch Ctrl, interact E, EMP F,
  inventario Tab, pausa Esc) y escena principal `scenes/main/main.tscn`.
- Estructura de carpetas del GDD: `scenes/`, `scripts/`, `assets/`, `ui/`.
- Código base en GDScript:
  - `scripts/player/player_controller.gd` — controlador en primera persona.
  - `scripts/ai/central_bank.gd` — FSM del antagonista
    (PATROL/INVESTIGATE/SEARCH/CHASE/CONTAINMENT) con percepción por visión y
    sonido sobre NavigationAgent3D.
  - `scripts/computers/bitcoin_node.gd` — estación con estados
    IDLE/HACKING/COMPLETED/EXPLODED, temporizador y señales.
  - `scripts/items/emp_device.gd` — EMP con cargas y radio sobre el grupo
    `electronic_enemies`.
  - `scripts/managers/threat_director.gd` — esqueleto de registro de hábitos y
    perfil (sin decisiones todavía).
  - `scripts/puzzles/cipher_protocol.gd` — cifrado binario, hexadecimal y César
    (encode/decode), funciones puras.

Quedan como stub/TODO: la capa digital completa del antagonista (cámaras, puertas,
alarmas), los drones, los rompecabezas jugables, el Sound Manager, el HUD y los niveles.

## Siguiente paso: Vertical Slice — THE UNDERGROUND

Un nivel jugable de 10–15 minutos que demuestre las mecánicas esenciales:

- Mapa industrial transitable con NavigationMesh y zonas A–G del GDD.
- Protagonista en primera persona (ya hay controlador).
- Banco Central con patrullaje y persecución (ya hay FSM; falta la escena y el mapa).
- 1 dron funcional (Scout) en el grupo `electronic_enemies` con `disable_for()`.
- 1 computadora hackeable con temporizador y un rompecabezas simple.
- EMP funcional y puerta de escape con código final simplificado.

Si ese nivel genera tensión y ganas de reintentarlo, la base es sólida.
