# ESTUDIO DEAD BY DAYLIGHT — decisiones de diseño y su porqué

**Fecha:** 2026-12-19 · **Orden de:** Sr. Stone (12:51 AST, con refinamiento cypher de las 12:53 AST)
**Objeto:** estudiar cómo Dead by Daylight (Behaviour Interactive) posiciona sus elementos y por qué toma sus decisiones, para extraer **decisiones transferibles** a BITCOIN PROTOCOL — nunca contenido, nombres, assets ni texto de DbD.

## Método y etiquetas de fuente

Cada afirmación importante lleva su tipo de fuente:

- **OFICIAL** — notas de parche, *developer updates* y artículos de soporte de Behaviour, o la wiki oficial (deadbydaylight.wiki.gg) cuando documenta texto de parche.
- **MEDICIÓN DE COMUNIDAD** — mediciones manuales, datamines, trackers (NightLight, Vortex) y guías de la comunidad. Útiles, pero no son palabra del desarrollador.
- **INFERENCIA** — lectura de diseño nuestra a partir de los datos anteriores; se marca como tal y no se presenta como hecho.

Lo que no se pudo sostener con una fuente queda **fuera** del estudio o marcado expresamente como **NO VERIFICADO** (lista al final, §9).

---

## 0. Resumen ejecutivo — las 10 decisiones más importantes

| # | Decisión de DbD | Su porqué (en una línea) |
|---|---|---|
| 1 | Mapas construidos con **tiles modulares** (16×16, 16×32, 32×32 m) y medidos en tiles | Permite generar variedad sin perder control de balance: cada tile es una unidad de diseño probada (MEDICIÓN DE COMUNIDAD) |
| 2 | Una **estructura ancla** por mapa (la *Killer Shack*) con un loop fuerte garantizado | Todo mapa necesita al menos un recurso de persecución fiable y conocido por ambos lados (MEDICIÓN DE COMUNIDAD / INFERENCIA) |
| 3 | **Más generadores de los necesarios** (aparecen 7, se exigen 5) | Crea elección, dispersa a los jugadores y evita que defender pocos puntos lo decida todo (OFICIAL, reglas del juego) |
| 4 | **Tope de eventos de regresión** por generador (máx. 8, parche 7.5.0) | Mata el estancamiento del «3-gen» sin tocar el juego normal: el límite solo se alcanza en partidas patológicas (OFICIAL) |
| 5 | **Pallets con distancia mínima entre sí** (14/16/18/20 m según mapa) y densidad revisada por telemetría | Los recursos de persecución demasiado juntos crean loops sin contrajuego; la densidad se calibra con datos, no con intuición (OFICIAL) |
| 6 | **Entity Window Blocker**: la 3.ª vez que un superviviente salta la misma ventana en una persecución, se bloquea 30 s **solo para él** | Castiga el loop infinito de una sola ventana sin eliminar la ventana para los demás (OFICIAL, desde el parche 1.1.2) |
| 7 | **Bloodlust**: bonificación de velocidad al killer que escala con el tiempo de persecución continua (niveles a los 15/25/35 s) | Garantiza que toda persecución prolongada **termina**: el sistema, no la habilidad, cierra el loop infinito (OFICIAL, parche 6.1.0) |
| 8 | **Información asimétrica por regla**: el killer ve siempre las auras de los generadores incompletos; el radio de terror informa distancia, **nunca dirección** | Cada lado sabe exactamente lo que necesita para su rol, y nada más; la incertidumbre direccional es el motor del miedo (OFICIAL / INFERENCIA) |
| 9 | **Endgame Collapse**: al abrirse una puerta de salida o cerrarse la escotilla, un temporizador de 2 min fuerza el final | Ninguna partida puede quedar en tablas eternas: el sistema impone un desenlace (OFICIAL, parche 2.7.0) |
| 10 | **Balance por telemetría con objetivo declarado**: Behaviour persigue ~60 % de *kill rate* medio y publica sus estadísticas | Las decisiones de balance se defienden con datos medibles, no con percepción de foro (OFICIAL, *Developer Update — Stats*) |

> **Nota de universo (principio rector de este estudio, orden de Sr. Stone 2026-12-19 12:53 AST).** Dead by Daylight es **terror folk**: una Entidad cósmica, rituales, ganchos de sacrificio, folklore. BITCOIN PROTOCOL es **terror cypherpunk financiero**: criptografía, vigilancia total, el Banco Central, brutalismo financiero. De DbD se estudian la **tensión y las decisiones**; la **piel se reinventa**. En todo el estudio se separa **FUNCIÓN** (transferible: qué problema resuelve la mecánica) de **FORMA** (no transferible: cómo se viste en el universo folk de DbD). La §8 aplica esta separación a cada lección con su **reconversión cypher**.

---

## 1. Mapas: el sistema de tiles

### 1.1 Tiles y generación

- Los mapas se componen de **tiles** (piezas) de **16×16 m, 16×32 m y 32×32 m**; un segmento de muro fronterizo mide exactamente **8 m**, de modo que 1 tile cuadrado (sqT) = 64 m². Las medidas existen porque los *Wiki Guardians* las midieron a mano: **Behaviour no publica medidas oficiales de mapas** (MEDICIÓN DE COMUNIDAD).
- Las **piezas mayores** (edificio principal, shack) ocupan posiciones relativamente fijas; las **piezas menores rotan y se sortean** dentro de su hueco en cada partida. La proceduralidad es **acotada**: varía el relleno, no la identidad del mapa (MEDICIÓN DE COMUNIDAD / INFERENCIA).
- Tamaño medio de mapa ≈ **145 sqT ≈ 9.282 m²** (MEDICIÓN DE COMUNIDAD). Ejemplos medidos: *Lampkin Lane* 132 sqT; *Treatment Theatre* 98 sqT (el más pequeño); *Rotten Fields* bajó de 176 a 160 sqT en el parche 3.7.0; la variante 2v8 de *Suffocation Pit* llega a 184 sqT.

**Porqué:** el tamaño es una variable de balance, no de espectáculo. *Lampkin Lane* se redujo dos veces (168 → 152 sqT en 5.7.0 → 132 sqT en 7.7.0) declarando el objetivo de «más loops»: un mapa demasiado grande diluye los encuentros y regala tiempo al lado que hace objetivos; uno demasiado pequeño asfixia (OFICIAL en los parches citados / MEDICIÓN DE COMUNIDAD en las cifras).

### 1.2 Densidad de recursos por mapa

Cada mapa define en sus datos **mínimos y máximos** de recursos (en un ejemplo de tabla de datos: ganchos entre 6 y 11, pallets entre 8 y 20). Es decir: la densidad no emerge del azar de la generación, está **acotada por diseño** y el generador sortea dentro de la banda (MEDICIÓN DE COMUNIDAD, datamine de tablas).

### 1.3 La estructura ancla: la Killer Shack

- Presente en la mayoría de mapas (excepciones documentadas: *Treatment Theatre*, *The Game*, *Underground Complex*, *Midwich*, *RCPD*, *Nostromo*, *Lampkin Lane*) (MEDICIÓN DE COMUNIDAD).
- Contenido típico: **1 pallet garantizado, 1 ventana de salto, 2 casilleros**, y con frecuencia el sótano debajo (MEDICIÓN DE COMUNIDAD).
- Es deliberadamente el **loop más fuerte y más legible** del mapa: ambos lados saben que existe, dónde está y qué ofrece.

**Porqué (INFERENCIA sostenida por el comportamiento del sistema):** un ancla conocida convierte el mapa en un espacio *aprendible*. El jugador nuevo tiene un refugio conceptual; el veterano, un recurso que debe decidir cuándo gastar (el pallet de la shack solo cae una vez). Sin ancla, cada mapa sería ruido procedural sin memoria.

### 1.4 Tipos de estructuras de loop

| Estructura | Composición típica | Función |
|---|---|---|
| **Jungle gym** (variantes *Long Wall*, *Short Wall*, *C-Wall*) | 1 pallet, 1 ventana, 1 casillero | Loop estándar de fuerza media: dos recursos que se gastan o se rotan (MEDICIÓN DE COMUNIDAD) |
| **LT Wall** (muros en L y T) | 0 pallets, 2 ventanas, 1 casillero | Loop fuerte **sin pallet**: se sostiene saltando; la dirección de giro importa (en sentido horario se obtienen los saltos rápidos) — es un loop de *habilidad y ruta*, no de recurso consumible (MEDICIÓN DE COMUNIDAD) |
| **Main Building** (edificio principal) | Tile central único por mapa; suele albergar un generador fijo | Identidad del mapa y punto de referencia espacial permanente (MEDICIÓN DE COMUNIDAD) |
| **Killer Shack** | Ver §1.3 | Ancla de máxima fiabilidad (MEDICIÓN DE COMUNIDAD) |

**Lección estructural:** DbD clasifica sus estructuras por **qué recurso consumen** (pallet = consumible único; ventana = reutilizable pero bloqueable; casillero = refugio con riesgo). La variedad de loops nace de mezclar tipos de coste, no de dibujar formas distintas (INFERENCIA).

---

## 2. Colocación de elementos, uno por uno

Para cada elemento: **regla de colocación → problema que resuelve → qué pasaba cuando la regla no existía o se rompía.**

### 2.1 Generadores

- **Regla:** aparecen **7** y se exigen **5** (la escala baja en personalizadas: 3 supervivientes → 6/4; 2 → 5/3; 1 → 4/2; modo 2v8 → 13/8). Cada uno necesita **90 cargas a 1 carga/s en solitario = 90 s** (eran 80 s hasta el parche 6.1.0). Reparar en grupo tiene **penalización de eficiencia del 15 % por superviviente extra** (2 personas ≈ 53 s; 4 ≈ 41 s): cooperar acelera, pero con rendimiento decreciente (OFICIAL).
- **Dispersión:** un generador es **fijo en el edificio principal**; los demás se sortean entre puntos de aparición predeterminados. Una **distancia mínima numérica entre generadores no pudo verificarse** en fuentes oficiales: **NO VERIFICADO** — no se afirma ninguna cifra.
- **El problema del «3-gen»:** si los últimos 3 generadores quedan **agrupados**, el killer puede patrullar un solo territorio pequeño, patear regresión sin fin y convertir la partida en un asedio de una hora. Era la estrategia dominante de ciertos killers de zona (ver §7, caso Skull Merchant).
- **Cómo lo atacaron (por capas, OFICIAL):**
  1. **Regresión con coste y fricción:** patear un generador le quita **5 % instantáneo** (era 2,5 % antes del 7.5.0) y luego regresa a 0,25 cargas/s (≈360 s hasta vaciarlo); para detener la regresión hay que repararle un 5 % — se acabó el «toque» gratis que anulaba la patada (*anti gen-tapping*).
  2. **Tope de eventos de regresión (parche 7.5.0):** máximo **8 eventos de regresión por generador** en toda la partida (evento = pérdida instantánea ≥2,5 % causada por el killer o sus perks; los fallos de *skill check* no cuentan). Desde el 4.º evento el generador muestra púas visuales; al 8.º, **ya no puede regresar nunca más**. Behaviour declaró el objetivo literal: acabar con las partidas de 3-gen excesivamente largas **sin afectar al juego normal**, porque en una partida normal jamás se alcanzan 8 eventos en un mismo generador.
  3. **Ajustes de mapa:** reducir tamaños y recolocar puntos de aparición para que los tríos finales sean menos probables (ver §1.1).
- **Información:** el killer ve **en todo momento** las auras de los generadores incompletos; los supervivientes, no (ver §5).

### 2.2 Pallets

- **Regla de colocación:** distancia de aparición entre pallets de **14/16/18/20 m según el mapa**, con un **mínimo global de 8 pallets** por mapa. Historia de la distancia: 8 m en origen → 10 m (1.9.0) → 14–20 m (2.3.0) (OFICIAL, notas de parche recogidas en la wiki).
- **Pallet seguro vs. inseguro (INFERENCIA de diseño, terminología de comunidad):** un pallet es «seguro» si tirarlo garantiza distancia (el killer debe romperlo o dar un rodeo largo); es «inseguro» si el killer puede cruzarlo o rodearlo tan rápido que tirarlo apenas compra tiempo. La distancia mínima entre pallets existe para que dos pallets cercanos no se encadenen en un loop sin coste.
- **Rotura:** romper un pallet cuesta **2,34 s** al killer (3 s en origen → 2,6 s en 1.7.0 → 2,34 s): el tiempo de rotura es el «precio» que el superviviente compra al tirarlo (OFICIAL).
- **El «pallet vacuum»:** antes del parche 2.0.0, el juego «aspiraba» al superviviente hacia el pallet al tirarlo, con una caja de aturdimiento generosa; el 2.0.0 lo eliminó y redujo el aturdimiento a la zona del pallet ya caído (~50 % de la caída). **Qué pasaba antes:** aturdimientos que se sentían injustos a distancia, y persecuciones decididas por una asistencia invisible (OFICIAL).
- **Densidad 2025 (parches 9.3.x):** Behaviour aumentó la densidad de pallets; la primera versión se pasó, la segunda también en dirección contraria, y la **9.3.2 fue el punto medio**, con nota de desarrollador de que seguirían monitorizando los datos hasta encontrar el «punto dulce» para ambos roles. Datos de comunidad (NightLight/Vortex) asociaron el cambio a una caída del *kill rate*; la atribución causal está **en debate** (OFICIAL el proceso de ajuste; MEDICIÓN DE COMUNIDAD la correlación).

### 2.3 Ventanas de salto (vaults)

- **Regla:** el killer salta una ventana en **1,7 s** por defecto; el superviviente tiene saltos rápido/medio/lento según su velocidad de llegada y ángulo (OFICIAL, wiki).
- **Entity Window Blocker (desde 1.1.2):** si un superviviente salta **la misma ventana 3 veces dentro de una misma persecución**, la Entidad la bloquea **30 s solo para ese superviviente**; hay 5 s de gracia tras perder al killer, y si vuelve a saltarla dentro de los 30 s posteriores al desbloqueo, se re-bloquea tras 1 solo salto (OFICIAL).
- **Problema que resuelve:** la ventana es reutilizable — sin bloqueador, una ventana bien puesta es un loop infinito de coste cero. El bloqueador convierte la ventana en un recurso con **presupuesto por persecución y por jugador**, sin quitársela a los demás. Perks como *Bamboozle* (el killer bloquea la ventana para todos 8/12/16 s al saltarla) son la versión «de pago» del mismo principio (OFICIAL).

### 2.4 Ganchos y sótano

- **Regla de colocación (parche 2.0.0):** número de ganchos = **tiles totales del mapa ÷ 3**; distancia mínima entre ganchos de **20 m** (24 m en el PTB del 2.3.0) (OFICIAL).
- **Porqué:** el killer debe tener un gancho alcanzable desde cualquier punto de captura sin que el mapa esté alfombrado de ganchos; la fórmula ata la densidad al tamaño, igual que los pallets.
- **Etapas:** cada etapa de gancho dura ~**70 s** (140 s totales) según trackers actuales (MEDICIÓN DE COMUNIDAD).
- **Sótano (*basement*):** bloque fijo de **4 ganchos** bajo la shack o el edificio principal (MEDICIÓN DE COMUNIDAD); es el punto de máxima presión del mapa: rescatar ahí es lo más caro y lo más peligroso.
- **Anti-face-camp (parche 7.3.0, OFICIAL):** el superviviente colgado tiene un **medidor de campamento** interno que se llena si el killer permanece cerca (más rápido cuanto más cerca; más lento si hay otros supervivientes cerca; con 7 s de gracia para que el killer se aleje; no progresa mientras el killer carga a otro superviviente). Al llenarse, el colgado puede **descolgarse con 100 % de probabilidad** y gana Endurance 15 s. El sistema se apaga cuando las puertas de salida tienen energía. **Qué pasaba antes:** quedarse pegado al gancho («face-camping») era óptimo y no tenía contrajuego sistémico: el rescate era suicida y la partida del colgado terminaba sin jugar. La lección: una conducta degenerada no se corrige pidiendo deportividad; se le construye un **medidor con consecuencia**.
- Complemento base: **Borrowed Time de serie** (ver §4.3) protege al rescatado de la caída instantánea tras el descuelgue.

### 2.5 Escotilla (hatch)

- **Regla actual (rework del parche 5.3.0):** la escotilla solo se hace **visible y se abre automáticamente cuando queda un único superviviente**. Si el killer la cierra, alimenta ambas puertas de salida y **arranca el Endgame Collapse**. Abrirla con llave cuesta 2,5 s (OFICIAL, wiki).
- **Regla anterior:** aparecía cuando generadores completados = supervivientes vivos + 1.
- **Qué pasaba antes:** el último tramo se convertía en un **duelo de espera** por la escotilla: el killer la custodiaba, el superviviente se escondía sin hacer nada, y ninguno jugaba. Las *offerings* de plano (desde 4.2.0) sesgan su aparición hacia la shack o el edificio principal — es decir, hacia el territorio más patrullado: incluso la salida secreta nace en terreno disputado (OFICIAL / INFERENCIA).

### 2.6 Casilleros y cofres

- **Casilleros:** vienen **emparejados con las estructuras** (shack, jungle gyms, LT): el refugio está donde está el loop, para que esconderse y correr sean dos lecturas del mismo espacio. Sirven para esconderse, rompen la línea de visión y ciertos objetos/perks interactúan con ellos; el killer puede abrirlos y sacar a quien esté dentro — esconderse es una apuesta, no un estado seguro (OFICIAL en mecánica; MEDICIÓN DE COMUNIDAD en la distribución).
- **Cofres:** contienen objetos de partida media. **El conteo exacto por mapa (cifra de 3 por prueba, 1 garantizado en el sótano) circula en la comunidad pero NO se verificó en fuente primaria durante este estudio: NO VERIFICADO** — se registra la función (recurso de recuperación distribuido), no la cifra.

### 2.7 Puertas de salida y Endgame Collapse

- **Regla:** **2 puertas** en el muro exterior, en posiciones sorteadas — **no está garantizado que queden opuestas** (OFICIAL, wiki). Abrir una cuesta **20 s** en el interruptor, el progreso **se guarda**, y 3 luces marcan 25/50/75 %. Desde el 7.4.0 el killer puede abrir una puerta ya alimentada en 0,75 s para **forzar** el final (OFICIAL).
- **Endgame Collapse (parche 2.7.0):** se introduce para matar los *hatch standoffs*. Arranca cuando se abre una puerta o el killer cierra la escotilla: **2 min** de temporizador (3 min en su PTB), que corre a **mitad de velocidad** mientras haya un superviviente derribado o colgado (máximo efectivo 4 min); los generadores restantes quedan bloqueados (OFICIAL).
- **Porqué:** el final de partida es un recurso de diseño en sí mismo: sin temporizador, el jugador que va perdiendo el intercambio final prefiere **no jugar** a perder. El Collapse convierte «esperar» en una estrategia perdedora por construcción.

---

## 3. Persecución y anti-loop

### 3.1 Bloodlust — el reloj que cierra las persecuciones

- **Qué es (OFICIAL):** durante una persecución continua, el killer gana niveles de velocidad: **+0,2 / +0,4 / +0,6 m/s a los 15 / 25 / 35 s** (antes 15/30/45; el parche 6.1.0 lo aceleró). La persecución se considera iniciada cuando un superviviente que corre entra en el campo de visión del killer a ≤12 m. Se reinicia con un golpe, una rotura de pallet o aturdimiento, o al terminar la persecución; decae un 10 %/s tras 5 s fuera de persecución.
- **Contexto de velocidades:** killer base 4,6 m/s (algunos 4,4) frente a superviviente 4,0 m/s (OFICIAL, wiki). Sin Bloodlust, un loop bien ejecutado alrededor de una estructura equilibrada puede durar **para siempre**: el superviviente no comete errores y el killer no progresa.
- **Porqué existe:** Bloodlust es la declaración de que **ninguna persecución es infinita por diseño**. No castiga un loop concreto: castiga la *duración*. Su efecto más importante no es la velocidad, es psicológico — el superviviente sabe que el reloj corre en su contra y debe **cambiar de recurso o de zona**, que es donde ocurren los errores y las decisiones interesantes (INFERENCIA a partir de su diseño).

### 3.2 Entity Blocker y el presupuesto por ventana

Ver §2.3. El principio general: **todo recurso reutilizable de persecución tiene un contador**; cuando el contador se agota, el recurso se cierra temporalmente **para quien lo abusó**. El castigo es individual (no arruina la ventana al resto del equipo) y temporal (no elimina contenido del mapa).

### 3.3 Respeto de pallets y aturdimiento

- Tirar un pallet **obliga a una decisión** al killer: romperlo (2,34 s), rodearlo, o abandonar. El aturdimiento solo ocurre con el pallet ya caído sobre la zona del killer (post-2.0.0, §2.2): la regla protege al que corre de asistencias invisibles y protege al killer de castigos que no pudo ver venir.
- La lección de fondo: en persecución, **cada interacción debe ser legible por ambos lados** — quién gastó qué, cuánto costó, qué queda (INFERENCIA).

### 3.4 Contra el «hold W»

«Hold W» (correr en línea recta de recurso en recurso sin mirar atrás) se combate con la combinación, no con una sola pieza: velocidades base favorables al killer a la larga, Bloodlust (§3.1), ventanas que se bloquean (§3.2), pallets que se **gastan** (un pallet tirado no vuelve), y mapas cuyo tamaño se recorta cuando los datos muestran que correr sale demasiado barato (§1.1). Ninguna pieza lo prohíbe; juntas hacen que correr sin pensar sea una estrategia con fecha de caducidad (INFERENCIA sobre piezas OFICIALES).

---

## 4. Diseño de killers y supervivientes

### 4.1 Filosofía de poder con contrajuego

El patrón observable en los poderes de DbD: **todo poder fuerte lleva una ventana de contrajuego legible**. Ejemplo documentado: *The Spirit* no puede ver a los supervivientes mientras usa su fase, pero **oye sus sonidos** — el contrajuego del superviviente es moverse sin hacer ruido o no moverse, y el del killer es escuchar; la información de ambos es parcial y simétrica en su parcialidad (OFICIAL, descripción del poder en la wiki). *The Nurse* paga sus teletransportes con fatiga. El patrón se repite: **potencia ↔ coste temporal o sensorial** (INFERENCIA sobre descripciones OFICIALES de poderes).

El contraejemplo es tan instructivo como el patrón: **The Skull Merchant** (§7, caso 2) se diseñó con drones de zona cuyo uso óptimo era **no perseguir**: plantar drones sobre 3 generadores y no moverse. El poder funcionaba «bien» en números y era tóxico en experiencia, porque eliminaba la interacción que el juego promete. Behaviour la reworkó en 7.3.0 (drones con hackeo y medidor *Lock On*, distancia mínima entre drones de 16 m, radio 10 m) y ha anunciado reworks mayores después (OFICIAL el rework 7.3.0; la recepción, MEDICIÓN DE COMUNIDAD).

### 4.2 Objetivo de balance: el kill rate

- Behaviour declara: **«tratamos de mantener a los killers cerca de un 60 % de kill rate medio»** (50 % = 2 muertes por partida). En su *Developer Update* de estadísticas, la media global publicada era **58,5 %** (OFICIAL).
- Estadísticas oficiales 2025: **60 %** en el tramo amplio de MMR y **63 %** en MMR alto; escapes 41 %/42 %. La media anual comunicada en el DbD Day 2026 fue **59,7 %** frente al objetivo del 60 % (OFICIAL, artículo de soporte japonés según recopilación secundaria).
- Las tasas **excluyen partidas con desconexiones** (OFICIAL).
- Los trackers de comunidad (NightLight) dan medias notablemente más bajas (≈49,9 % en un parche reciente, muestra pequeña y autoseleccionada): **las dos cifras no se contradicen; miden poblaciones distintas** — telemetría total vs. muestra voluntaria. Confundirlas es el error clásico al discutir balance (MEDICIÓN DE COMUNIDAD + INFERENCIA).

**Porqué un objetivo >50 %:** en un 1 contra 4, el «equilibrio» percibido no es el 50 %: el killer es un jugador solo contra un equipo, y la fantasía de poder del rol exige ganar la mayoría de partidas *parcialmente* (matar a 2–3 de 4). El objetivo se define sobre la **experiencia de rol**, no sobre simetría matemática (INFERENCIA).

### 4.3 Perks: teachables, la gran revisión y decisiones revertidas

- **Sistema original:** cada personaje tenía perks *teachables* que, al desbloquearse, podían aparecer para los demás en la *Bloodweb*. La progresión era una lotería de niveles y el prestigio **borraba el inventario**.
- **La gran revisión (parche 6.1.0, julio 2022, OFICIAL):**
  - Los *teachables* desaparecen de la Bloodweb: al llegar a **Prestigio 1/2/3** con un personaje, sus perks se desbloquean para **todos** los personajes del mismo bando en nivel I/II/III. El prestigio **ya no borra** el inventario.
  - Los perks funcionan con sus **valores de nivel máximo** en las descripciones de referencia.
  - **Borrowed Time pasa a ser basekit**: el superviviente descolgado recibe Endurance 5 s y +7 % de velocidad, cancelado por acciones conspicuas. Lo que era un perk casi obligatorio se convierte en **regla del juego** — la señal clásica de que un perk ha dejado de ser una elección para ser un parche del sistema.
  - **Dead Hard pierde su dash**: pasa a dar Endurance 0,5–1 s al activarse. El dash era una segunda oportunidad de distancia que rompía el cálculo de persecución (§7, caso 5).
  - Generadores 80 → 90 s y Bloodlust 15/30/45 → 15/25/35 en el mismo parche: la revisión fue **sistémica**, no perk a perk.
  - Economía asociada: tope blando de Bloodpoints 1M → 2M; topes por categoría 8.000 → 10.000; a *Barbacoa y Chile* se le retira la lectura de auras porque, en palabras del equipo, **una bonificación de Bloodpoints no debería decidir qué perks se equipan** (OFICIAL).
- **Principio extraíble:** cuando una opción se vuelve obligatoria, o se convierte en regla base o se le quita lo que la hacía obligatoria. Dejarla como «elección» es fingir variedad (INFERENCIA).

### 4.4 Add-ons como capa de ajuste

Los add-ons modifican el poder de cada killer en una escala de rareza; los más fuertes (*iridiscentes*) suelen llevar **contrapartida** (más potencia a cambio de una limitación). Su función de diseño es ser la **capa fina de ajuste**: permiten mover la potencia de un killer concreto sin tocar el sistema global ni el perk meta. En este estudio no se verificó en fuente primaria una pasada concreta de ajuste de add-ons con cifras; se registra el principio, no un caso numérico (principio: INFERENCIA sobre el sistema documentado en la wiki).

---

## 5. Información al jugador

### 5.1 Radio de terror y capas de música

- **Regla:** el radio de terror es de **32 m** para killers de 4,6 m/s y **24 m** para los de 4,4 m/s. El latido crece en volumen y ritmo con la proximidad. Es **no direccional por diseño**: informa *distancia*, nunca *dirección* (OFICIAL, wiki).
- **Música en 4 capas** según tercios del radio; la 4.ª capa sustituye a la 3.ª en persecución — la «música de persecución» que también oye el killer (OFICIAL, wiki).
- **Porqué:** el sistema convierte la pregunta «¿dónde está el killer?» en dos preguntas separadas: *¿a qué distancia?* (respondida por audio) y *¿desde dónde viene?* (respondida solo por visión y conocimiento del mapa). Dar la primera y negar la segunda es la fórmula exacta del suspense: información suficiente para actuar, insuficiente para relajarse (INFERENCIA).

### 5.2 Scratch marks y rastros

- Correr deja **marcas de arañazo** visibles **solo para el killer**, que duran **10 s** (brillan tras 1 s, se mantienen 8 s, se desvanecen en 1 s). Los charcos de sangre permiten seguir a un superviviente herido (OFICIAL, wiki).
- **Porqué:** el rastro es la **moneda de información de la persecución**: correr es más rápido pero escribe tu ruta en el suelo durante 10 s. Caminar o agacharse no deja marcas. Cada modo de movimiento tiene así un precio de información, no solo de velocidad y ruido (INFERENCIA sobre reglas OFICIALES).

### 5.3 Lectura de auras: quién ve qué, y por qué

- **Base del killer:** auras de generadores incompletos, ganchos, puertas y escotilla — es decir, el estado de **sus objetivos**, no la posición de los jugadores (OFICIAL).
- **Base del superviviente:** sin auras de jugadores por defecto; el acceso a auras llega por perks, objetos o poderes, caso por caso (OFICIAL).
- **Porqué:** el killer necesita saber *hacia dónde patrullar* (objetivos), pero si viera jugadores, el sigilo moriría; el superviviente necesita ignorancia para que el terror exista, pero herramientas de información **ganadas** (perks) para planificar. La regla es: **la información de estado es gratis; la información de posición se paga** (INFERENCIA sobre reglas OFICIALES).

### 5.4 HUD

El HUD muestra retratos y estado de los compañeros (herido, derribado, colgado, etapa) para que el equipo coordine sin voz. Detalles de su historial de cambios (p. ej., la revisión de retratos del 4.5.0) **no se verificaron en fuente primaria en este estudio: NO VERIFICADO** — se registra el principio: el HUD comunica **estado del equipo y de los objetivos**, nunca posiciones enemigas.

---

## 6. Datos y balance en vivo

### 6.1 Telemetría como órgano de decisión

Behaviour publica *developer updates* de estadísticas con kill rates por killer y por tramo de MMR, y justifica cambios con esas cifras (el ajuste de densidad de pallets de 9.3.x se comunicó explícitamente como un proceso de monitorización hasta el «punto dulce», §2.2). El ciclo observable es: **medir → ajustar en una dirección → medir la reacción → corregir el sobreimpulso** (9.3.0 → 9.3.2) en vez de buscar el número perfecto a la primera (OFICIAL el proceso; INFERENCIA la lectura).

### 6.2 Map offerings

Las *offerings* permiten a los jugadores sesgar qué mapa se juega (y los planos, dónde nace la escotilla, §2.5). Su función de diseño es dar agencia sobre el escenario a cambio de moneda; su riesgo, que el emparejamiento se concentre en los mapas favorables a un rol. **Los detalles de su revisión histórica no se verificaron en fuente primaria en este estudio: NO VERIFICADO** — se registra la función, no la cronología.

### 6.3 SBMM / MMR y sus controversias

- **Sistema (OFICIAL, artículo de soporte):** SBMM activo desde 2021, con **valoración oculta**; los supervivientes comparten **un** MMR y **cada killer tiene el suyo propio** (un jugador puede ser killer temible y superviviente novato: son habilidades distintas).
- **Grados ≠ MMR:** los grados son una escalera de recompensas mensual (se reinicia el día 13) que **no** decide el emparejamiento. Confundirlos es la fuente de la mitad de las quejas (OFICIAL).
- **Cifras de comunidad (datamine, MEDICIÓN DE COMUNIDAD):** inicio en 650, tope blando ~1.600, tope duro ~2.100, con «goma elástica» en el MMR de killer. No son cifras oficiales.
- **Controversias:** opacidad de los valores, tramos anchos que mezclan niveles, ventaja de los grupos de voz (SWF) frente a solitarios, *smurfing* (INFERENCIA / discusión de comunidad).
- **Rework de agosto de 2026 (parche 10.1.0, OFICIAL según recapitulación secundaria):** reinicio completo del MMR y nueva fórmula basada en **acciones de rendimiento tipo emblemas**, no solo en muertes/escapes; en octubre de 2026 se aumentó el peso de la contribución de Altruismo del superviviente. Lección: medir solo el resultado final (matar/escapar) castigaba conductas valiosas (rescatar, distraer); la métrica tuvo que aprender a ver el **proceso**, no solo el marcador.

### 6.4 Economía y monetización

- **Bloodpoints:** moneda blanda de progresión; sus topes se duplicaron en 6.1.0 (1M → 2M) para no obligar a gastar por miedo a perder (OFICIAL).
- El caso *Barbacoa y Chile* (§4.3) es la decisión de economía más fina del juego: se le quitó poder (lectura de auras) a un perk cuyo verdadero atractivo era su **bonificación de moneda**, porque la economía estaba **contaminando las decisiones de build**. Regla extraíble: si una recompensa económica decide qué se equipa para jugar, la economía ha invadido el diseño de juego (OFICIAL el cambio y su motivo declarado).
- *Shards*, Rift y monetización cosmética: **las cifras concretas de esa economía no se verificaron en fuente primaria en este estudio: NO VERIFICADO** — no se afirma ningún número.

---

## 6B. Mecánicas y sistemas de reglas — el esqueleto del juego

*(Sección añadida por el énfasis de Sr. Stone, 2026-12-19 13:01 AST: el peso del estudio está en las mecánicas y las reglas — estados, temporizadores, interacciones, fin de partida, economía de acciones — y en cómo se hicieron.)*

DbD es, en el fondo, un conjunto pequeño de **máquinas de estado con temporizadores** que se vigilan entre sí:

| Sistema | Estados / regla central | Temporizador o contador | Qué está permitido y qué no |
|---|---|---|---|
| Generador | Incompleto → en reparación → completado; regresión si el killer lo patea | 90 cargas; regresión 0,25 c/s; **máx. 8 eventos de regresión** | No se puede «tocar» para anular la patada sin reparar un 5 %; los fallos de *skill check* no cuentan como evento de regresión |
| Persecución | Sin persecución → persecución → fin (golpe, pérdida de visión, distancia) | Bloodlust a los 15/25/35 s; decaimiento 10 %/s tras 5 s | La velocidad extra no se acumula fuera de persecución; se reinicia al romper un pallet |
| Ventana | Libre → saltada ×3 en una persecución → **bloqueada 30 s para ese jugador** | 30 s de bloqueo; 5 s de gracia al perder al killer | El bloqueo es individual: no castiga al equipo ni borra la ventana del mapa |
| Pallet | En pie → tirado → roto (o permanece como obstáculo) | Rotura: 2,34 s del killer | Un pallet tirado **no vuelve**: es el único recurso de loop verdaderamente consumible |
| Gancho | Etapa 1 → etapa 2 → sacrificio; medidor anti-camp en paralelo | ~70 s por etapa; medidor anti-camp según proximidad del killer | Con el medidor lleno, el colgado se libera solo con 100 % de éxito; el sistema se apaga con las puertas alimentadas |
| Escotilla | Invisible → visible/abierta (solo con 1 superviviente vivo) → cerrada por el killer | Apertura con llave: 2,5 s | Cerrarla no es un fracaso del superviviente: **enciende el final** (puertas + Collapse) |
| Puertas de salida | Sin energía → alimentadas → abiertas | Apertura 20 s, progreso guardado, luces 25/50/75 % | El killer puede abrirlas en 0,75 s para forzar el final: incluso su «ventaja» acelera el desenlace |
| Endgame Collapse | Inactivo → activo al abrirse una puerta o cerrarse la escotilla | 2 min; mitad de velocidad si hay alguien derribado/colgado | Los generadores restantes quedan bloqueados: el juego viejo **se apaga** y solo queda escapar o caer |
| Salud del superviviente | Sano → herido → derribado → colgado (con etapas) → fuera | Endurance basekit 5 s tras el descuelgue | No hay barra de vida numérica visible para el rival: el estado se lee en el cuerpo y el HUD |
| Objeto del superviviente | 1 objeto + hasta 2 add-ons + 1 offering por jugador | Cargas del objeto (p. ej., linterna, caja de herramientas) | Ver nota §6B.1 |

**La gramática común (INFERENCIA sobre reglas OFICIALES):** (1) todo sistema tiene un **contador visible o audible** de su progreso; (2) toda ventaja sostenida tiene un **reloj en contra** (Bloodlust, Collapse, anti-camp); (3) todo recurso fuerte es **consumible o bloqueable**; (4) ninguna interacción deja la partida en un estado del que no se pueda salir — cuando un sistema se atasca, **otro sistema lo cierra por la fuerza** (la escotilla cerrada enciende las puertas; las puertas encienden el Collapse).

### 6B.1 Nota — cómo selecciona el superviviente sus objetos en DbD (contraste para nuestra rueda de arsenal)

En DbD **no hay rueda radial ni inventario en partida**: antes de la partida, cada superviviente equipa **un (1) objeto** (linterna, caja de herramientas, botiquín, mapa, llave…) con **hasta dos add-ons** que lo modifican, más una *offering*. En partida no se cambia de objeto: se usa el equipado, se puede recoger el de un compañero caído, y los cofres (§2.6) entregan objetos nuevos sobre la marcha. La decisión es **de carga previa (loadout), no de momento**: DbD prefiere que pienses antes y ejecutes durante (OFICIAL, sistema de equipamiento documentado en la wiki).

**Contraste con BITCOIN PROTOCOL:** nuestra **rueda de arsenal** (EMP, Flipper, LA HALVIN-GUN, PEACEMAKER, GHOST) es **diseño nuestro, no de DbD** — en nuestro juego las herramientas conviven en el inventario y se eligen *en el momento* porque nuestro jugador es un infiltrado solo (o en co-op) contra un sistema, no un superviviente con un único objeto contra un killer. Lo que sí imitamos de DbD en este punto es la **escasez con contador**: cada herramienta nuestra tiene cargas o disponibilidad limitada y visible (EMP: 2 cargas; Flipper: 1 uso cada dos niveles), igual que las cargas de un objeto de DbD hacen legible cuánto te queda (ver §8).

---

## 7. Errores y decisiones revertidas (casos documentados)

### Caso 1 — El *hatch standoff* → Endgame Collapse (parche 2.7.0)

**Decisión original:** la escotilla como salida del último superviviente sin temporizador de fin de partida. **Qué salió mal:** killer y superviviente podían esperarse mutuamente junto a la escotilla cerrada **indefinidamente**; la estrategia óptima de ambos era no jugar. **Corrección:** Endgame Collapse (2 min, §2.7) — el sistema impone desenlace. **Lección:** si esperar es gratis, alguien esperará para siempre; el final forzado es una regla, no un parche de contenido (OFICIAL).

### Caso 2 — Skull Merchant y el 3-gen llevado al extremo (2023 → rework 7.3.0 y posteriores)

**Decisión original:** una killer de drones de zona (capítulo 27, *Tools of Torment*) cuyo poder, al salir, premiaba plantar drones sobre tres generadores agrupados y no abandonar la zona; combinado con la regresión sin tope de la época, una partida podía quedar **retenida hasta una hora** (relato de comunidad: un jugador mantuvo así a un equipo profesional; MEDICIÓN DE COMUNIDAD). **Qué salió mal:** era, según la propia comunidad y la recepción documentada, «casi universalmente» poco divertida de jugar y de enfrentar; hubo desconexiones inmediatas al verla. El problema no era su potencia bruta: era que su uso óptimo **eliminaba la persecución**, el corazón del juego. **Corrección por capas:** rework en 7.3.0 (drones hackeables con medidor *Lock On*, distancia mínima entre drones 16 m, radio 10 m, drones orientados a presión de persecución), el tope global de 8 eventos de regresión del 7.5.0 que desarmó la estrategia para **todos** los killers, y reworks mayores anunciados después porque Behaviour no quedó satisfecho (OFICIAL los cambios; MEDICIÓN DE COMUNIDAD la recepción). **Lección:** cuando un poder hace óptimo *no interactuar*, no basta nerfear números: hay que cambiar qué conducta premia el poder, y a veces blindar el sistema entero (el tope de regresión) contra la clase entera de abuso.

### Caso 3 — El «pallet vacuum» y la densidad de pallets (1.x → 2.0.0 → 9.3.x)

**Decisión original:** asistencia de «aspirado» al tirar pallets y distancia de aparición de solo 8 m. **Qué salió mal:** aturdimientos a distancia que se sentían injustos y loops encadenados de pallets casi sin coste. **Correcciones sucesivas:** distancia 8 → 10 → 14–20 m; mínimo global de 8 pallets; en 2.0.0 se elimina el vacuum y el aturdimiento se limita al pallet ya caído. Y en 2025, la densidad se subió dos veces pasándose en ambas direcciones hasta el punto medio de la 9.3.2, con monitorización pública de datos (OFICIAL). **Lección:** la densidad de recursos de persecución es una variable de telemetría que se **calibra iterando**, incluso equivocándose en público dos veces seguidas; lo que no se hace es dejarla al azar de la generación.

### Caso 4 — La escotilla antigua y las llaves (→ rework 5.3.0)

**Decisión original:** la escotilla aparecía con generadores = supervivientes + 1, y las llaves la abrían para el equipo. **Qué salió mal:** finales decididos por una llave guardada y una escotilla encontrada por azar, con el killer sin contrajuego real y el resto del equipo abandonado. **Corrección (5.3.0):** la escotilla solo existe como salida **del último superviviente**; cerrarla alimenta las puertas y arranca el Collapse (OFICIAL). **Lección:** una salida de emergencia debe ser el premio a *quedar el último*, no un atajo que anule los objetivos principales a mitad de partida.

### Caso 5 — Dead Hard y el meta de perks «obligatorios» (→ gran revisión 6.1.0)

**Decisión original:** Dead Hard con *dash* (impulso de distancia) y Borrowed Time como perk equipable. **Qué salió mal:** el dash rompía el cálculo de distancias de la persecución (una segunda oportunidad de espacio que el killer no podía jugar alrededor), y Borrowed Time era tan necesario contra el *tunneling* post-descuelgue que no equiparlo era jugar mal: dos «elecciones» que no eran elecciones. **Corrección (6.1.0):** Dead Hard pasa a Endurance breve sin desplazamiento; Borrowed Time se vuelve **regla basekit**; y la revisión aprovechó para rehacer prestigio/teachables y mover generadores y Bloodlust (OFICIAL, §4.3). **Lección:** un perk obligatorio es un sistema averiado disfrazado de build; la corrección honesta es subirlo a regla o quitarle lo que lo hace obligatorio.

*(Caso adicional integrado en su sección: el face-camping → medidor anti-camp del 7.3.0, §2.4.)*

---

## 8. Aplicación a BITCOIN PROTOCOL

**Cómo leer esta sección.** Cada lección lleva: **(a) qué imitamos tal cual en espíritu** — la FUNCIÓN, que es lo transferible; **(b) qué ajustamos y cómo** — porque nuestro juego no es un 1v4 asimétrico sino sigilo y hackeo en solitario/co-op contra una IA; **(c) su reconversión cypher** — cómo la mecánica se re-expresa con los materiales de nuestro universo (criptografía, hashes, vigilancia total, terminales, drones, el Banco Central, oro frío y naranja Bitcoin, brutalismo financiero) para que **parezca de este mundo y se justifique dentro de él**; y **qué NO se transfiere** — la FORMA folk de DbD o lo que choca con las reglas madre del GDD (solo siempre completable; nada de conocimiento mágico de posición — única excepción declarada: WHO KNOWS WHO y la quietud, dictada por Sr. Stone; el Banco nunca cae; identidad propia).

### 8.1 Nodos de hackeo ↔ generadores

| | |
|---|---|
| **Lección DbD** | Más objetivos de los necesarios (7 para 5), uno fijo en el edificio principal, penalización por agruparse a repararlos, y **tope de regresión** contra el estancamiento final (3-gen) |
| **(a) Imitamos en espíritu** | La estructura «sobran nodos, se exige un subconjunto» y el blindaje sistémico del final de partida: ningún sistema nuestro puede dejar la partida en tablas |
| **(b) Ajuste** | Nuestro GDD ya fija **3–5 nodos por nivel, todos exigidos**; el ajuste es de **colocación**: los nodos se reparten por zonas del bloque con dispersión obligada, de modo que los **últimos dos nodos nunca queden en la misma zona patrullable** — el equivalente preventivo del anti-3-gen (DbD lo curó con el tope de regresión; nosotros lo prevenimos con dispersión, porque nuestro «killer» es una IA de patrulla y el atasco sería peor). El temporizador de procesamiento con explosión (GDD §3B) ya es nuestro «reloj en contra» por nodo: si un nodo explota, revela posición aproximada y sube la vigilancia — es nuestra regresión con dientes |
| **(c) Reconversión cypher** | El generador es una máquina ruidosa de reparar; el nodo es una **terminal de la red del Banco** que hay que forzar a firmar un bloque fuera del registro. La «regresión» no es una patada: es el Banco **revirtiendo la transacción** y re-cifrando el nodo. Por eso el anti-atasco se expresa como **confirmaciones**: un nodo con suficientes confirmaciones ya no puede ser revertido — la traducción literal del tope de 8 eventos a lenguaje de cadena de bloques: *pasado cierto número de confirmaciones, la red no reescribe la historia* |
| **NO se transfiere** | La reparación cooperativa con penalización del 15 % tal cual (nuestro co-op es 1–5 contra el sistema, y el hackeo es un puzzle individual bajo presión, no una barra que se llena entre varios); ni el aura permanente de objetivos para el enemigo (ver §8.6) |

### 8.2 Loops de persecución y Threat Director ↔ Bloodlust

| | |
|---|---|
| **Lección DbD** | Bloodlust garantiza que toda persecución termina: velocidad creciente a los 15/25/35 s. El Entity Blocker pone presupuesto a cada ventana. El pallet se gasta |
| **(a) Imitamos en espíritu** | La ley madre: **ninguna persecución es infinita** y todo recurso de loop tiene contador o coste |
| **(b) Ajuste — la DIFERENCIA clave** | Bloodlust es un temporizador ciego que **siempre** acaba dándole la caza al perseguidor: es un sistema que, llegado el límite, *gana por el jugador enemigo*. Nuestro Threat Director (GDD §3D/§3I) **nunca gana automáticamente y nunca contrarresta todo a la vez**: en lugar de velocidad gratis con el tiempo, el Banco **aprende el patrón** (la ventana repetida, la mesa rodeada, la puerta abusada) y responde **cambiando el entorno y sus rutas** — bloquea electrónicamente la puerta abusada, vigila la salida de las escaleras, inspecciona los escondites usados. El trío anti-loop del GDD (resistencia del jugador, adaptación, entorno dinámico) sustituye al temporizador: la persecución se cierra porque el espacio **cambia**, no porque el perseguidor acelere por decreto. La ventana repetida no la bloquea una Entidad: la **sella el sistema de la instalación** tras detectar el patrón — mismo presupuesto por recurso, causa diegética distinta |
| **(c) Reconversión cypher** | Donde DbD pone magia de la Entidad, nosotros ponemos **el Ledger y la red de sensores**: el Banco no «sabe» que abusas de una ventana; lo **registra** — cada cruce por un sensor de marco, cada puerta, cada cámara alimenta su modelo de hábitos, y el jugador puede *ver* ese aprendizaje en el mundo (luces de sensores que cambian, compuertas que se reprograman). El aprendizaje del Director debe ser **legible en la ficción**: si el jugador no puede explicar por qué el Banco cambió de conducta, hemos hecho trampa narrativa |
| **NO se transfiere** | La bonificación de velocidad por tiempo de persecución en sí misma: en nuestro juego regalar velocidad al perseguidor rompería la regla madre de que el jugador pierde por errores propios, nunca por un reloj invisible. Tampoco el aturdimiento por pallet (ver §8.3) |

### 8.3 Recursos que cortan una persecución ↔ pallets

| | |
|---|---|
| **Lección DbD** | Recurso consumible colocado con distancia mínima, densidad acotada por mapa y coste de rotura en tiempo (2,34 s) |
| **(a) Imitamos en espíritu** | Colocación con **distancia mínima y densidad presupuestada por bloque**, y que cortar una persecución siempre **cueste algo** a alguien: al jugador un recurso, al perseguidor tiempo |
| **(b) Ajuste** | Nuestros cortadores son **del entorno y del sistema**, no objetos tirados: puertas que se cierran tras el jugador (el Banco tarda en reabrirlas según su nivel de acceso), compuertas de mantenimiento, descargas del entorno, mobiliario pesado de la instalación que se desplaza. Cada bloque define su **presupuesto** de cortadores por zona (equivalente a min/max de pallets) y su distancia mínima, y el coste de «rotura» del Banco se expresa en segundos de reapertura/recuperación — medible y ajustable como los 2,34 s de DbD |
| **(c) Reconversión cypher** | Un pallet es madera folk; nuestro cortador es **infraestructura financiera bajo control digital**: una puerta de bóveda que se sella, un puente de mantenimiento que se repliega, una descarga de un condensador de la sala de servidores. Funciona porque el Banco *es* la instalación: obligarle a reabrir su propia puerta es obligar al sistema a gastar su propio tiempo de cómputo y control |
| **NO se transfiere** | El gesto físico de «tirar un pallet» ni su estética; ni el aturdimiento como castigo estándar — nuestro Banco es una instalación con cuerpo: lo que se le impone es **tiempo y pérdida de rastro**, no un golpe en la cabeza |

### 8.4 Casilleros y escondites

| | |
|---|---|
| **Lección DbD** | El refugio vive **dentro** de las estructuras de loop; esconderse es una apuesta (el killer puede abrir el casillero), no un estado seguro |
| **(a) Imitamos en espíritu** | Escondite = apuesta con riesgo declarado, colocado junto a las rutas de persecución, no en rincones muertos |
| **(b) Ajuste** | Nuestro GDD §3G ya gradúa escondites (armario, bajo mesas, conductos, cuartos técnicos, zonas oscuras) con ventaja/desventaja. El ajuste desde DbD: el Banco **inspecciona según memoria de hábitos** (si siempre usas armarios, los inspecciona) — el riesgo del escondite **crece con su uso**, como el bloqueo de ventana crece con el suyo. Y al esconderse, nuestra cámara se cierra a casi primera persona: la información se reduce justo cuando la seguridad sube — precio de información, patrón DbD (§5.2) |
| **(c) Reconversión cypher** | Nuestros «casilleros» son **armarios de servidores, taquillas de mantenimiento, conductos de cableado, cuartos de contadores**: esconderse entre la infraestructura que te vigila. El riesgo diegético no es que «el monstruo abra la puerta»: es que el cuarto técnico tiene **sensores** y el armario está **inventariado por el Ledger** — el Banco sabe qué debería haber en cada sitio; un bulto de más es una anomalía que su FSM investiga |
| **NO se transfiere** | El casillero como mueble gótico ni las interacciones de perk asociadas; la FORMA es de la casa de la Entidad, la FUNCIÓN (refugio arriesgado junto al loop) es la que cruza |

### 8.5 Drones y el Banco ↔ patrulla y presión de mapa

| | |
|---|---|
| **Lección DbD** | El killer ve las auras de sus objetivos y patrulla entre ellos; el caso Skull Merchant enseña qué pasa cuando un sistema de zona hace óptimo **no moverse**: drones plantados sobre objetivos = partida retenida |
| **(a) Imitamos en espíritu** | La patrulla se organiza **alrededor de los objetivos** (nodos), y todo sistema de zona nuestro debe premiar el movimiento, no el atrincheramiento |
| **(b) Ajuste** | Nuestros drones (Scout/Hunter/Guardian, GDD §3E) ya tienen roles: el Guardian protege nodos y extracción — es nuestro único elemento «de zona», y la lección Skull Merchant se le aplica como **regla de diseño**: un Guardian nunca puede hacer óptimo quedarse quieto para siempre; su cobertura rota, tiene puntos ciegos explotables y el EMP/Flipper existen como contrajuego con coste. El Banco patrulla con FSM (Patrol/Investigate/Search/Chase/Containment) alimentada solo por canales reales: visión, sonido (§3F), sensores y cámaras |
| **(c) Reconversión cypher** | DbD no necesita justificar cómo sabe el killer dónde están los generadores: es el juicio de la Entidad. Nosotros sí: el Banco conoce el estado de **sus** nodos porque son suyos — están en su red. Lo que no conoce es **al jugador** hasta que un canal declarado se lo dice. Los drones son los ojos *comprables* del sistema: el EMP los apaga 12 s y el Flipper **corrompe su firma** y los pasa a la resistencia — la versión cypher del «hackear el dron» que Behaviour tuvo que añadir a la Skull Merchant en su rework |
| **NO se transfiere** | Que el perseguidor conozca posiciones de jugador por aura o por poder sin canal; en DbD eso lo pagan los perks, en nuestro juego **no existe** fuera de la única excepción dictada (WHO KNOWS WHO y la quietud). Tampoco un killer humano que «decide» campear: nuestra presión es sistémica y debe ser **justa por construcción**, porque no hay un humano al otro lado al que culpar |

### 8.6 Salidas y escape ↔ escotilla y puertas

| | |
|---|---|
| **Lección DbD** | Dos puertas en el muro (no necesariamente opuestas), apertura de 20 s con progreso guardado, escotilla solo para el último, y Endgame Collapse que fuerza el desenlace |
| **(a) Imitamos en espíritu** | El escape final es una **fase con reloj**, no un interruptor; y ninguna partida puede quedarse esperando para siempre |
| **(b) Ajuste** | Nuestro escape ya tiene su fase propia (GDD §3H): completados los nodos, hay que **reconstruir el código final** mientras el Banco se acerca — eso es nuestro «abrir la puerta durante 20 s bajo presión», pero con puzzle en vez de barra. El equivalente del Collapse es el **nivel de contención**: si el jugador se eterniza en la fase final, el Banco escala a CONTAINMENT (bloqueos, sensores, unidades) — el final se fuerza por **escalada de presión**, no por un temporizador que mate al jugador, porque en solitario un reloj de muerte automática rompería la regla de «solo siempre completable» si se combina con mala suerte; la escalada, en cambio, siempre deja una ruta |
| **(c) Reconversión cypher** | La escotilla folk se reconvierte en **la ruta de escape que se abre al reconstruir el código final**: no es una trampilla en el suelo, es una **clave reconstruida** que des-sella la compuerta de extracción y abre un canal fuera del Ledger — sales porque el protocolo te reconoce como una transacción válida que el sistema no puede retener. Las «dos puertas no opuestas» se traducen en que cada bloque ofrece **extracción principal y ruta secundaria** (conductos, muelle de carga, esclusa) sin garantizar simetría: el jugador elige sabiendo que el Banco también conoce ambas |
| **NO se transfiere** | La escotilla como objeto mágico de último hombre (en solitario no hay «último superviviente»: hay un infiltrado y un código); ni el temporizador de colapso que elimina al jugador por tiempo |

### 8.7 Reglas de información ↔ radio de terror, scratch marks, auras

| | |
|---|---|
| **Lección DbD** | Audio que da **distancia sin dirección**; rastros que solo ve el perseguidor y duran 10 s; información de estado gratis, información de posición pagada |
| **(a) Imitamos en espíritu** | Las tres reglas completas: es el sistema de información mejor diseñado de DbD y el más compatible con nuestras reglas madre |
| **(b) Ajuste** | Nuestro «radio de terror» no puede ser un corazón que late: es la **red de vigilancia** respirando. Y nuestros rastros no los deja el cuerpo: los deja la **actividad digital y física** del infiltrado. La asimetría se invierte en un punto: en DbD el perseguidor es un humano que necesita ayuda; en el nuestro, el perseguidor es el dueño de la red — por eso nuestras reglas deben ser **más** estrictas que las de DbD, no menos: todo lo que el Banco «sabe» debe poder rastrearse a un sensor, una cámara, un ruido o un registro con retardo |
| **(c) Reconversión cypher** | **Radio de terror → señal de proximidad de vigilancia:** interferencia creciente en la terminal del jugador, pulso de red que se acelera, cámaras de la zona que giran hacia ti, el zumbido de los servidores que cambia de tono — distancia sí, dirección no, exactamente como el latido de DbD pero hecho de infraestructura. **Scratch marks → rastros de datos:** correr y forzar puertas deja **paquetes anómalos y registros con retardo** que el Banco lee durante unos segundos (nuestro equivalente de los 10 s): huellas térmicas en un pasillo, una sesión fantasma en un terminal, polvo de la instalación removido; caminar agachado y limpio no deja rastro consultable. **Auras → el Ledger:** el jugador consulta información de estado (qué nodos quedan, qué zonas están «calientes») en terminales y con su equipo — información ganada en sitios concretos, nunca un minimapa de posiciones enemigas |
| **NO se transfiere** | El latido/corazón como señal literal ni la música de persecución como banda sonora del enemigo: nuestra capa de audio es el sonido de la instalación (§3F del GDD: el sonido es mecánica, con propagación por habitaciones). Tampoco perks de aura de posición, en ningún bando |

### 8.8 Economía de acciones y progresión ↔ perks, Bloodpoints, MMR

| | |
|---|---|
| **Lección DbD** | Lo obligatorio se vuelve basekit o se nerfea (6.1.0); la economía no debe decidir los builds (caso Barbacoa y Chile); el prestigio dejó de borrar el inventario; el MMR mide proceso, no solo resultado (rework 2026) |
| **(a) Imitamos en espíritu** | Las tres: higiene de opciones obligatorias, separación economía/juego, y medir el proceso en cualquier sistema adaptativo nuestro |
| **(b) Ajuste** | Nuestro Threat Director **es** nuestro MMR interno: si solo midiera «escapó / fue capturado», aprendería mal; debe registrar proceso (rutas, escondites, orden de nodos, uso de EMP) con topes por nivel — exactamente la lección del rework de MMR de 2026 aplicada a una IA. Nuestras «herramientas obligatorias» se vigilan igual: si el EMP se vuelve imprescindible en cada bloque, el problema es del bloque, no del jugador. Y nuestra progresión (componentes de LA HALVIN-GUN, SCRAP FUEL) nunca se vende ni se borra al avanzar: prestigio que borra inventario es la decisión que DbD mismo revirtió |
| **(c) Reconversión cypher** | La Bloodweb folk se reconvierte en la **red de la resistencia**: lo que el jugador desbloquea entre bloques son conocimientos, firmas y rutas del Cipher Protocol — la progresión se cuenta como **lo que la resistencia ha aprendido del sistema**, no como puntos de sangre para una Entidad |
| **NO se transfiere** | Toda la FORMA: Entidad, Bloodweb, sangre como moneda, rituales, *mori*, ganchos de sacrificio, la estética folk/gótica y los nombres. Son el universo de DbD; el nuestro es oro frío, hormigón financiero y naranja Bitcoin. También queda fuera cualquier monetización: es un sistema de otro modelo de negocio, no de nuestro diseño |

### 8.9 Síntesis FUNCIÓN / FORMA

| Función (SÍ cruza) | Forma DbD (NO cruza — se reinventa) |
|---|---|
| Objetivo distribuido con excedente y anti-atasco final | Generador que se repara a golpes de barra de progreso |
| Persecución con fin garantizado por sistema | Bloodlust como velocidad mágica de la Entidad |
| Recurso de loop consumible con densidad presupuestada | Pallet de madera y su aturdimiento |
| Refugio arriesgado junto al loop | Casillero gótico / sótano de ganchos |
| Salida final como fase con presión creciente | Escotilla, puertas de la Entidad, sacrificio en gancho |
| Distancia sin dirección; rastro temporal del que corre | Latido de terror, marcas de arañazo, auras |
| Lo obligatorio → regla base; economía fuera del build | Perks teachables, Bloodweb, Bloodpoints |
| **Todo lo anterior, re-expresado** | **En terminales, hashes, confirmaciones, sensores, el Ledger, drones y brutalismo financiero: terror cypherpunk, no folk** |

---

## 9. Afirmaciones relevantes que quedaron SIN VERIFICAR

1. **Distancia mínima numérica entre generadores** al aparecer: ninguna fuente oficial la publica; el estudio no afirma ninguna cifra (§2.1).
2. **Conteo exacto de cofres y casilleros por mapa** (la cifra comunitaria de 3 cofres por prueba, 1 en el sótano): no verificada en fuente primaria (§2.6).
3. **Detalles del anti-face-camp posteriores al 7.3.0** (ajustes finos del medidor en parches siguientes): verificado el sistema y sus parámetros de lanzamiento; no su historial posterior completo.
4. **Historial de cambios del HUD** (p. ej., revisión de retratos y etapas del 4.5.0): no verificado en fuente primaria (§5.4).
5. **Cronología de la revisión de map offerings**: función registrada, revisión no verificada (§6.2).
6. **Cifras de la economía de shards/Rift y monetización**: no verificadas; el estudio no afirma ningún número (§6.4).
7. **Pasada concreta de ajuste de add-ons con cifras** (p. ej., pasadas de 2023): se registra el principio de los add-ons como capa de ajuste, sin caso numérico (§4.4).
8. **Sistema Mori** (rework y categorías posteriores): mencionado en fuentes secundarias durante la investigación, **no verificado en fuente primaria** y no usado como base de ninguna conclusión.
9. **El relato de la partida de una hora retenida por una Skull Merchant** contra un equipo profesional: procede de la comunidad; se usa como ilustración de recepción, marcado como MEDICIÓN DE COMUNIDAD, no como hecho oficial (§7, caso 2).
10. **Medidas de mapas y tiles**: son MEDICIÓN DE COMUNIDAD (medición manual de los Wiki Guardians); Behaviour no publica medidas oficiales — toda cifra de tamaño de este estudio hereda esa etiqueta.

## Fuentes principales consultadas

- Wiki oficial de Dead by Daylight (deadbydaylight.wiki.gg): generadores, pallets, ventanas y Entity Blocker, ganchos, escotilla, puertas y Endgame Collapse, Bloodlust, radio de terror y capas de música, scratch marks, mapas y tiles.
- Notas de parche de Behaviour Interactive: 1.1.2, 1.7.0, 1.9.0, 2.0.0, 2.3.0, 2.7.0, 3.7.0, 4.2.0, 5.3.0, 5.7.0, 6.1.0, 7.3.0, 7.4.0, 7.5.0, 7.7.0, 9.3.x (incl. nota de desarrollador de la 9.3.2), 10.1.0.
- Behaviour Interactive, *Developer Update — Stats* (objetivo de ~60 % de kill rate y metodología) y artículos de soporte sobre SBMM/MMR y grados.
- Recopilaciones secundarias para recepción y contexto (prensa de parches y trackers de comunidad NightLight/Vortex), siempre etiquetadas como MEDICIÓN DE COMUNIDAD en el texto.

*Fin del estudio. Documento de diseño interno de BITCOIN PROTOCOL — estudia decisiones de Dead by Daylight con identidad propia: ni nombres, ni assets, ni texto de DbD se incorporan al juego.*
