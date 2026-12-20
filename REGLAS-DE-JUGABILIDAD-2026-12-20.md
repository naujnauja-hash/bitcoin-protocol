# REGLAS DE JUGABILIDAD — BITCOIN PROTOCOL

**Documento de cierre de jugabilidad — Sr. Stone, 2026-12-20.**
Este documento fija cómo se juega BITCOIN PROTOCOL: las reglas vigentes del juego
y del Bloque 001, sin puntos abiertos. Donde una redacción anterior difiera, rige
esta. Donde Sr. Stone aún no ha dictado el diseño final de algo, el documento dice
qué regla rige hasta su dictado. Ninguna sección termina en una pregunta.

---

## 1. El bloque: objetivo y flujo

Cada bloque se juega con el mismo ciclo:

1. **Entrar.** Miss Bunny recibe al jugador en la entrada del bloque (§13).
2. **Explorar** la instalación: zonas, rutas, escondites, hallazgos.
3. **Completar todas las computadoras** del bloque (§7). Cada una entrega una pista.
4. **Derivar la contraseña maestra** con todas las pistas y abrir la **Esclusa**.
5. **Salir** por la Esclusa, donde Miss Bunny despide al jugador (§13).

- **Victoria del bloque:** salir por la Esclusa con la contraseña maestra. El
  progreso se guarda **solo entre bloques**, nunca durante un bloque.
- **Derrota del bloque:** si el jugador es capturado y no escapa de la contención
  (§5), el bloque se reinicia y se pierde todo su progreso. En cooperativo, el
  bloque se reinicia cuando **todos** los jugadores están capturados a la vez.
- **Regla madre:** todo bloque se puede completar **en solitario**. El cooperativo
  añade paralelismo y presión compartida; nunca requisitos.
- Ninguna actividad del ciclo es segura del todo: hackear, recoger y descifrar
  ocurren siempre bajo la posibilidad de ser encontrado.

## 2. Movimiento

| Acción | Regla |
|---|---|
| Caminar | 2,6 m/s. Ruido bajo. No deja rastro. |
| Correr | 4,0 m/s. Ruido alto. Deja **rastros de datos durante 10 s** que el perseguidor puede leer. |
| Agacharse | 1,1 m/s. Ruido muy bajo. Reduce visibilidad. **No dispara los sensores de suelo** (§10). |
| Sprint y stamina | El sprint consume stamina: **10 s** de sprint, recarga en **8 s** caminando. Correr sin administrar el esfuerzo deja al jugador sin su recurso de huida. |
| Brincar | Salto libre desde parado, caminando o corriendo. **No** se puede brincar agachado ni escondido. Ápex ≈1,22 m: supera obstáculos bajos. Sin daño por caída a esa escala. Al caer hace un **ruido leve** por el canal de sonido (§4). |
| Saltar ventanas/obstáculos (vault) | Sistema aparte del brinco: rápido 0,5 s / medio 0,9 s / lento 1,5 s (rápido y medio hacen ruido). El perseguidor salta una ventana en 1,7 s. |
| Esconderse | Entrar con cuidado a un escondite toma **2 s** y es silencioso. Salir de golpe tras 3 s escondido aturde a un secuaz o dron a ≤2,5 m durante 3 s (recarga 40 s) y hace ruido extremo. |
| Conductos | Espacios por donde el Banco Central no cabe. Tránsito a gatas: 1,0 m/s. Pueden tener sensores. |
| Aguantar la respiración | Reduce el ruido del jugador durante momentos críticos mientras se esconde. |
| Asomarse | Observar sin exponerse por completo. |

**Velocidades por estado de salud (corriendo):** Saludable 4,0 · Herido 3,6
(−10 %) · Crítico 3,0 m/s (−25 %).

## 3. Salud y estados

Sin barra de vida. Tres estados, y cada golpe del perseguidor baja uno (§5):

- **Saludable:** capacidades normales.
- **Herido:** corre a 3,6 m/s; respiración más audible.
- **Crítico:** corre a 3,0 m/s; visión afectada. Rige un reloj de inestabilidad de
  **30 s**: mantenerse activo lo mantiene a raya.
- **Estabilizar a un compañero:** Herido→Saludable 16 s · Crítico→Herido 20 s.
  Auto-estabilizarse es más lento y, desde Crítico, ruidoso (32 s / 40 s).
- **Incapacitado** (por un secuaz o un dron, no por el Banco): se arrastra a
  0,7 m/s; puede auto-recuperarse hasta el 95 % en ≈30 s; un compañero completa
  la recuperación en 4 s y la **reanimación** toma 12 s, con ruido moderado.

## 4. Percepción y canales justos

**Regla innegociable: ningún enemigo conoce mágicamente la posición del jugador.**
Todo conocimiento llega por canales reales y declarados: visión, sonido, sensores,
cámaras (solo donde son funcionales, §10) y rastros. La única excepción es la
dictada para WHO KNOWS WHO (§11).

- **Visión y exposición:** la detección es por exposición acumulada (0 a 1), no
  instantánea: ser entreveído sube la sospecha; exponerse del todo y de cerca
  identifica al jugador y abre la persecución. Agacharse y la oscuridad reducen
  la exposición; ningún escondite garantiza protección absoluta.
- **Sonido:** cada acción tiene nivel de ruido (agacharse muy bajo · caminar bajo ·
  hackear bajo-moderado · EMP moderado · abrir puertas variable · correr alto ·
  caer objetos alto · explosión de computadora extremo). Cada evento lleva
  posición, intensidad, radio, tipo y duración, y se propaga considerando
  **paredes y habitaciones**, no solo distancia en línea recta. El jugador puede
  usar el sonido como arma: señuelos, alarmas provocadas, maquinaria que tapa
  sus propios pasos.
- **Señal de proximidad (anillos):** el jugador percibe la cercanía del perseguidor
  por anillos de **32 / 16 / 8 m**. La señal reducida es de 24 m. El sigilo total
  (0 m de señal) se paga: 105 % de velocidad y sonido propio audible a ≈20 m.
- **Estados del perseguidor:** PATROL (patrulla) → INVESTIGATE (investiga un ruido
  o anomalía) → SEARCH (busca activamente) → CHASE (persecución) → CONTAINMENT
  (bloqueos y contención).

## 5. El ataque del perseguidor y la captura

**Plantilla de ataque universal** — el Banco Central y cada uno de LOS 7 atacan
con la misma base; lo único de cada killer es su poder:

- **Ataque rápido:** toque corto, de cerca.
- **Embestida (lunge):** al mantener el ataque, el perseguidor se impulsa hacia
  adelante: velocidad **×1,5** durante el impulso, con piso de 4,6 m/s (→ 6,9 m/s),
  alcance ≈6 m y ventana de 0,5 s siguiendo la ruta de navegación. Una embestida
  comprometida **se puede esquivar** rompiendo la distancia.
- **Recuperaciones:** tras acertar **2,7 s** · tras fallar **1,5 s** · si el golpe
  es obstruido **1,5 s**. Durante la recuperación el atacante se mueve muy reducido
  (×0,35): acertar o fallar le cuesta tiempo, y ese tiempo es del jugador.
- **Estanterías:** una estantería que cae sobre el atacante **cancela el ataque en
  curso** y lo aturde **2,0 s**; despejar una estantería caída le toma **2,34 s**.
- El perseguidor **no patea computadoras**: dañar objetivos no es su herramienta.

**Golpes y captura:**

- **No hay captura por contacto.** Tocar al jugador no lo atrapa; lo bajan los golpes.
- Cada golpe que conecta baja **un estado de salud** (§3) con su penalización.
- Cada golpe **no capturante** da al jugador el **impulso del golpeado: +50 % de
  velocidad durante 1,8 s**. El golpe da distancia para escapar; no la quita toda.
- **La captura ocurre solo cuando un golpe conecta sobre un jugador ya en Crítico.**
- Los drones **no bajan estados de salud**; solo el Hunter puede derribar a un
  jugador ya en Crítico (y los drones existen solo en el tramo del Watcher, §10).

**Contención:**

- El capturado va a la celda de contención. Ventana de contención: **60 s + 60 s**.
- Un compañero puede **liberarlo en 6 s** (ruido moderado), llegando a la celda.
- El capturado puede intentar **su propio escape**: un puzzle cuyo fallo cuesta
  15 s de ventana y hace ruido; el traslado a la celda se puede interrumpir en
  una secuencia de 16 s.
- Tras un rescate rige una **protección de 10 s** (sin rastros ni captura); se
  cancela si el rescatado hackea, dispara o usa el EMP.
- Rescatar es siempre una opción, nunca una obligación del diseño: en solitario
  el escape propio basta.

**Velocidades del Banco Central:** patrulla 3,2 · investigación 3,8 · persecución
4,6 m/s. **Clases de killer de tramo:** estándar 4,6 · zona-distancia 4,4 ·
acecho 4,2 m/s.

## 6. El Threat Director y el Protocol Loop

- **El Director aprende hábitos:** escondites favoritos, rutas y ventanas
  repetidas, orden de hackeo, uso del EMP y del Flipper, patrones de loop. Con lo
  aprendido inspecciona, intercepta y refuerza — y el riesgo de un escondite
  **crece con su uso**.
- **Topes innegociables:** el Director **nunca contrarresta todo a la vez** y
  **nunca gana automáticamente**. Siempre existe una oportunidad real de escapar:
  el jugador pierde por un error propio, jamás porque el sistema haga trampa.
  Por esta regla **no rige el Bloodlust de Dead by Daylight** (subida fija de
  velocidad por tiempo de persecución): rige el Director con sus topes, hasta
  dictado en contrario de Sr. Stone.
- **Anti-pasividad:** quedarse 60 s en el mismo escondite o zona estrecha el
  sector de búsqueda sobre el jugador.
- **Protocol Loop:** huir no es solo correr en línea recta. Tres estilos conviven:
  **looping** (ventanas, obstáculos, puertas y habitaciones conectadas para
  mantener distancia), **stealth escape** (romper la línea de visión y esconderse
  hasta perder el rastro) y **environmental escape** (luces, maquinaria,
  compuertas y distracciones del entorno).
- **Contra los loops infinitos:** la stamina se agota (§2), el Director aprende
  el patrón y busca interceptar, y el entorno es dinámico (puertas y rutas pueden
  cambiar durante la persecución). Correr diez minutos alrededor de una mesa no
  es una estrategia: es un reloj en contra.

## 7. Las computadoras y el Sistema de Descripción

### 7.1 Colocación — la lógica de los generadores de Dead by Daylight

Las computadoras se colocan por todo el mapa **con la misma lógica que los
generadores de Dead by Daylight**, y esta lógica gobierna el Bloque 001 y
**todos los bloques futuros**:

- **Repartidas por zonas distintas**, separadas entre sí: ningún par de terminales
  comparte una patrulla corta.
- Obligan a **recorrer el mapa entero** y a **cruzar las rutas de patrulla** del
  perseguidor: completar el bloque es atravesarlo, no acampar en una esquina.
- Cada terminal está en un lugar que **tiene sentido en el mundo** (la sala que
  gobierna, el sistema que controla), y su zona define su precio: cobertura,
  escondites cercanos y rutas de salida.

### 7.2 La regla de presión — 30 segundos

- Cada computadora trabaja con una ventana de **30 segundos por intento**.
- Si el temporizador llega a cero, la computadora **explota**: ruido extremo,
  alerta general, la ubicación aproximada del jugador llega al enemigo, algunas
  puertas pueden bloquearse y la vigilancia sube.
- Si el jugador se desconecta antes — huye o lo interrumpen —, **el progreso se
  conserva** y el temporizador se reinicia al reconectar. Los desafíos largos se
  resuelven en varias sesiones cortas bajo presión, nunca de una sentada segura.
- Fallar un desafío y dejar explotar la computadora **no son lo mismo**: no todo
  error paga la misma penalización.
- Cada conexión empieza con la **animación de conectar la laptop** del personaje.
  Cada personaje jugable tiene su laptop personalizada; su estilo concreto lo
  define Sr. Stone — hasta su dictado rige la laptop base de cada personaje, sin
  variación funcional.

### 7.3 Los cinco tipos de desafío

Cada terminal plantea un tipo distinto; ninguno se repite dentro del bloque:

1. **Hash Alignment** — encontrar la combinación correcta de caracteres.
2. **Network Reconstruction** — reconstruir la red conectando sus rutas.
3. **Code Reconstruction** — reconstruir el código desde sus fragmentos.
4. **Signal Decryption** — sintonizar la señal hasta su frecuencia objetivo.
5. **Blockchain Validation** — validar la cadena ordenando sus bloques.

Son simulaciones jugables de conceptos reales de criptografía y Bitcoin: ninguna
opera sobre claves ni fondos reales.

### 7.4 Las pistas — sistema híbrido

- Cada computadora completada entrega **una pista**. Hay dos clases: **piezas**
  (fragmentos de la contraseña) y **lógica** (cómo se ordenan o cómo se
  transforman las piezas).
- Las pistas viven **en el mundo y en el inventario a la vez**: la terminal
  muestra su pista en su pantalla al completarse, y el **inventario criptográfico**
  las recoge y las organiza en su orden canónico, ya interpretadas. El mundo
  proporciona; el inventario organiza.
- Sin **todas** las pistas, la contraseña **no se deriva a medias**: la Esclusa
  exige la cadena completa.

### 7.5 La Esclusa y la contraseña maestra

- Con todas las pistas, el jugador deriva la **contraseña maestra** y la introduce
  en la Esclusa: es el rompecabezas final del bloque, y se resuelve con lo que el
  jugador **entendió**, no con lo que recogió sin mirar. Mientras descifra, el
  perseguidor puede acercarse: la última parte del bloque es una carrera.
- **En cooperativo:** el registro de pistas es **compartido por todo el equipo** y
  **cualquier jugador puede introducir la contraseña** en la Esclusa mientras los
  demás lo cubren. En solitario, el mismo sistema sin cambios.

### 7.6 El Bloque 001, en concreto

Cinco computadoras, orden canónico **B → D → F → J → I**:

| Terminal | Zona | Desafío | Pista |
|---|---|---|---|
| NodeB | B · Server Room | Hash Alignment | Pieza `7F` |
| NodeD | D · Network Room | Blockchain Validation | Pieza `A3` |
| NodeF | F · Core Terminal | Code Reconstruction | Pieza `9C` |
| NodeJ | J · El Archivo de la Deuda | Network Reconstruction | Lógica de orden + pieza `E1` |
| NodeI | I · La Cisterna | Signal Decryption | Lógica de transformación + pieza cifrada |

La pieza de la Cisterna se lee en el mundo como `B4`; su propia terminal enseña la
regla — la señal llega invertida, se lee al revés — y vale `4B`. Contraseña
maestra del Bloque 001: **`7F-A3-9C-E1-4B`**. Las terminales se pueden completar
en cualquier orden de visita; el orden canónico es de la contraseña, no del
recorrido.

## 8. Escondites y hallazgos

### 8.1 Esconderse

- **Armarios:** ocultación visual total; pueden ser inspeccionados. Inspeccionar
  un escondite vacío le toma al perseguidor **2,3 s**.
- **Bajo mesas y escritorios:** acceso rápido, poca protección.
- **Conductos:** cambio de zona (§2); pueden tener sensores.
- **Cuartos técnicos y zonas oscuras:** buena ocultación, sin garantía.
- La quietud prolongada estrecha la búsqueda (§6): ningún escondite es una casa.

### 8.2 La lógica de los hallazgos

- **Una sola señal para todo lo escondido:** un destello cálido breve — el naranja
  Bitcoin, el único color cálido del mundo — visible **solo de cerca (< ~8 m)** y
  con línea de vista. Nunca faros lejanos ni marcadores en pantalla para lo no
  visto. La señal se aprende una vez y se respeta siempre.
- **La dificultad escala por coste, nunca oscureciendo la señal:** cada hallazgo
  cuesta una decisión distinta — tiempo, ruido, riesgo, un rodeo, un recurso o
  atención. El lugar mismo es la pista: lo escondido vive donde el mundo dice que
  debería vivir.
- **Colocación fija, nunca aleatoria**, para las piezas únicas; solo los
  consumibles pueden sortearse.
- **Registro por pieza y por zona**, con tres estados: **sin ver / vista en… /
  recogida**. El registro dice dónde se vio algo; nunca regala lo no encontrado.
- **Nada necesario se pierde para siempre:** antes de que la Esclusa se selle,
  el registro muestra las piezas que queden sin recoger — con su zona si fueron
  vistas; de las no vistas, solo el conteo — y el jugador decide si vuelve por
  ellas o sale sin ellas.

### 8.3 Las cinco piezas de LA HALVIN-GUN en el Bloque 001

| # | Pieza | Zona | Escondite | Coste |
|---|---|---|---|---|
| 1 | Estructura | C · West Hall | Sobre el banco del taller, iluminado, en la ruta de entrada | Nada: es la lección |
| 2 | Bobina | D · Network Room | Armario eléctrico al fondo; se ve desde la puerta entre los racks | Rodeo corto + abrir armarios iguales |
| 3 | Placa | I · La Cisterna | Caja de control sellada del cuarto de bombas, tras el vaso inundado | **Ruido:** vadear chapotea; se avanza al ritmo de las bombas |
| 4 | Cables y conectores | L · Anillo de Mantenimiento | Casillero técnico entreabierto con una orden de trabajo colgando — la anomalía es la pista | **Paciencia y riesgo:** sensores de suelo y patrulla, sin cámaras |
| 5 | Piezas industriales | J · El Archivo de la Deuda | Sala del Ledger, al borde del despacho sellado del Banker; se ve desde temprano | **Riesgo:** el corazón de la patrulla del Banker — maquinaria embargada que el banco guarda como garantía |

## 9. El arsenal

**Reglas fundamentales:** el combate es **una alternativa, nunca una obligación**;
los recursos son limitados; cada arma tiene identidad sonora propia; los secuaces
pueden ser incapacitados; **ninguna arma elimina permanentemente al Banco
Central**.

### 9.1 PEACEMAKER — equipo inicial

Escopeta de doble cañón. **El jugador empieza con ella y con 2 cartuchos**, desde
el Bloque 001. Dos disparos antes de recargar; gran impacto a corta distancia;
**ruido extremadamente alto** — cada disparo delata la zona y alimenta al
Director. Los cartuchos adicionales se encuentran durante la campaña. Su valor
antidron vive desde el territorio del Watcher: en el Bloque 001 no hay drones
(§10), y ahí la PEACEMAKER es dos decisiones desesperadas con estruendo.

### 9.2 GHOST — pistola con silenciador

Se **encuentra**, no se fabrica: es el arma del **Bloque 008**. Menor potencia,
mayor precisión, **ruido bajo** — no es silenciosa del todo: el Banco puede oírla
si está cerca.

### 9.3 LA HALVIN-GUN — la única arma fabricable

- Se construye con **CINCO componentes** — Bobina de cobre · Placa electrónica ·
  Estructura de madera · Cables y conectores · Piezas industriales — **más su
  combustible, el SCRAP FUEL** (producido desde basura en estaciones de
  procesamiento). **Rigen los cinco componentes.** La fusión 5→4 (unir cables y
  piezas industriales en un «kit industrial de conexión») es una propuesta
  registrada que **no rige hasta que Sr. Stone la dicte**; si algún día la dicta,
  el kit ocuparía el escondite 5 de §8.3 y el 4 quedaría para otro hallazgo.
- **Es única:** no hay copias. Se ensambla en un taller o estación de
  mantenimiento cuando se tienen todos los componentes y el combustible.
  Construirla es un logro, no un trámite.
- **Ritual de disparo — CHARGE → HASH → CONNECT → VALIDATE → DISCHARGE:** se
  mantiene el disparo y el arma carga (3 s a carga completa; el ₿ se ilumina en
  la mira); mientras carga, el jugador conecta objetivos como nodos de una cadena
  (máximo 3 al inicio); al 100 %, la descarga recorre la cadena y los
  incapacita. No es una bala ni un láser: es una transacción convertida en ataque.
- Cargar expone: el Banco puede detectar al jugador cargando, y recibir un ataque
  puede hacerle perder la carga. La carga se puede interrumpir voluntariamente,
  perdiendo parte de la energía. Más objetivos conectados, más SCRAP FUEL.
- Ruido **alto**: dispararla puede atraer al Banco Central.

### 9.4 EMP

- **2 cargas** por nivel, **12 s** de desactivación, **radio 8 m**. No se
  recuperan instantáneamente.
- **Objetivos válidos:** los drones y los sensores electrónicos. Puede abrir una
  ventana de escape o evitar una detección.
- **Nunca funciona contra el Banco Central** ni contra un killer.

### 9.5 FLIPPER

- **Domina un dron enemigo** y lo vuelve aliado: acompaña y apoya al jugador
  **hasta que lo destruyan** (su fin no es un reloj: es la destrucción).
- **Cadencia dura: 1 uso cada dos niveles** — en solitario, por jugador; en
  cooperativo, **por grupo**. La carga no se recupera dentro del nivel ni en el
  siguiente.
- **Nunca funciona contra el Banco Central** ni contra un killer.
- En el Bloque 001 **no tiene objetivo válido**: los drones son del Watcher (§10).
  Su primer uso real llega con ese tramo.

### 9.6 La regla de la mano

**El jugador solo puede tener UNA herramienta de mano a la vez.** Por eso las
herramientas de mano **pueden compartir botón**: el botón activa la herramienta
que esté en la mano, y cambiar de herramienta se hace con la **rueda del arsenal**
(§9.7). Aplicación vigente: **el EMP y el Flipper comparten △/Y en el mando**
(en teclado conservan sus teclas propias, F y R). La regla está **decidida**; su
implementación fina — el botón sensible a lo que hay en mano — queda **diferida
por palabra de Sr. Stone** («por ahora no importa mucho») y no bloquea ninguna
otra regla de este documento.

### 9.7 La rueda del arsenal

Rueda radial con forma de anillo de nodos de blockchain. Muestra el arsenal y las
herramientas con su estado (incluida la cadencia del Flipper y el registro de
piezas). **Mantener L1/LB** (mando) o **Tab** (teclado) la abre; el stick derecho
o el ratón apunta; soltar confirma. **En solitario, el tiempo se frena mucho**
mientras la rueda está abierta; **en cooperativo no se frena**: el mundo es
compartido. Abrir la rueda no pausa el peligro.

## 10. Cámaras, sensores y drones

- **Cámaras:** son funcionales — detectan y alertan — **solo en los tramos de
  THE WATCHER (004–006) y THE TECHNOCRAT (010–012)**, los únicos killers con
  «como quien dice omnipresencia» de cámaras. Con **cualquier otro killer**,
  incluido THE BANKER en el Bloque 001, las cámaras son **puramente visuales**:
  decoración del edificio, sin detección y sin alertas — y sin nada que el EMP
  pueda apagar en ellas. El sistema de cámaras existe completo y se activa por
  bloque/killer con un solo parámetro.
- **Sensores de suelo:** sistemas del edificio, **siempre funcionales**: detectan
  y alimentan la alerta general. **Agachado no se disparan.** Una zona de sensor
  se desarma en **4 s**, agachado en su consola. El EMP puede interrumpirlos
  (§9.4).
- **La Tesorería del Bloque 001 (Zona K)** la cuidan sus sensores de suelo y la
  ruta de patrulla del Banker. Sin enemigos de relleno: cada enemigo tiene nombre
  y función o no entra.
- **Drones: son de THE WATCHER.** Responden a los poderes del killer del bloque,
  nunca al entorno del banco. **Ningún dron de ningún tipo aparece antes de su
  territorio**: el debut es el Hunter al final del Bloque 004; su tramo es
  004–006, con el encuentro en el 006. Velocidades: Scout 5,2 · Hunter 4,8 ·
  Guardian 3,6 m/s. El código de drones se conserva intacto para su tramo.

## 11. LOS 7 — tramos y constantes

**El roster, en orden de poder:** WHO KNOWS WHO · THE FAMILY (cinco casas, un
solo killer) · THE 33RD DEGREE MASON · THE PRESIDENT · THE TECHNOCRAT ·
THE BANKER · THE WATCHER. El orden es de poder, no de aparición.

**Mapa de tramos** — cada killer es dueño de sus 3 bloques y su encuentro de
cierre está en el tercero:

| Tramo | Killer | Cierre |
|---|---|---|
| 001–003 | THE BANKER | 003 |
| 004–006 | THE WATCHER | 006 |
| 007–009 | THE PRESIDENT | 009 |
| 010–012 | THE TECHNOCRAT | 012 |
| 013–015 | THE 33RD DEGREE MASON | 015 |
| 016–018 | THE FAMILY (junta) | 018 |
| 019–021 | WHO KNOWS WHO | 021 |

**Reglas de los killers:**

- Los killers **sí pueden caer**, incapacitados de forma permanente, en el
  encuentro de cierre de su tramo. Incapacitado queda incapacitado: no reaparece.
  Si el jugador reinicia el bloque, el killer sigue activo: la derrota solo
  cuenta al completar el bloque de cierre.
- **El Banco Central nunca cae** — ni siquiera en el bloque final — y ningún
  killer es el Banco ni lo reemplaza. El Banco sigue presente en los bloques de
  killer con sus reglas intactas (§5).
- Cada killer ataca con la **plantilla universal** (§5); lo único suyo es su poder.
- Cada killer detecta **por sus medios** — trazas, sensores de su dominio,
  registros con retardo, visión y sonido —, nunca por magia. **Única excepción
  dictada:** WHO KNOWS WHO sabe dónde está el jugador **solo si está quieto**;
  su contra-juego es no dejar de moverse y usar las herramientas. Es una
  excepción declarada del jefe final y manda sobre cualquier redacción general.
- El EMP **no incapacita a un killer**. Las armas sí pueden incapacitar personas,
  pero **siempre existe además una ruta sistémica o ambiental** para derrotar a
  cada killer: el combate directo nunca es la única vía.
- **Habilidades dictadas (definitivas):** THE BANKER (§12) · THE FAMILY — se
  mueven y pelean **juntos como un solo killer**; cadenas que lanzan y acercan al
  jugador, tipo Scorpion; niebla acumulable que se disipa muy lentamente y a
  través de la cual **ellos sí ven** (ventaja limitada a su propia niebla, no
  conocimiento mágico del mapa); cuando falta **una sola computadora**, se
  separan y cazan por separado · WHO KNOWS WHO — el saber condicional de arriba,
  y **todos los ayudantes secundarios de los jefes anteriores, uno a la vez**
  (puede deshacer el desplegado para desplegar otro).
- **Habilidades descritas, pendientes de dictado:** las de THE WATCHER (salvo los
  drones, **ratificados**: §10), THE PRESIDENT, THE TECHNOCRAT y THE 33RD DEGREE
  MASON. **Hasta que Sr. Stone las dicte, no rige ninguna parte descrita de esas
  habilidades**: cada uno de esos killers se juega con la plantilla universal, su
  detección por sus medios y las mecánicas construidas de su tramo.

## 12. THE BANKER en el Bloque 001

- **Sus trampas están activas:** el campo de **8 trampas de bolsas de monedas**
  está colocado en el bloque. Pisarla ata la bolsa a la pierna del jugador:
  **−40 % de velocidad y ruido continuo** hasta cortarla con una cuchilla —
  cortar toma **3,5 s en solitario / 1,5 s con un compañero**.
- **Su manifestación — Opción A:** el Banker **sale en persona una vez por
  partida** del bloque, en una aparición guionizada de ≈42 s en la Zona J (El
  Archivo de la Deuda): sale de su despacho sellado, inspecciona su archivo con
  el puro y las tarjetas CBDC, cuenta dinero y vuelve a entrar; la puerta se
  sella tras él. Es **presentación sin combate**: en el 001 no golpea, no
  persigue y no puede caer. Tiene tres variantes por canales declarados (no
  percibido / percibido por visión o ruido / una bolsa pisada durante la escena)
  y es **saltable en repeticiones**. También aparece en la cinemática de apertura.
- **Su golpe con −15 %:** sus golpes reducen un **15 % la velocidad de reparar
  computadoras**. Esa habilidad se ejerce donde él golpea: su **encuentro del
  Bloque 003**. En el 001 no se ejerce.
- **Sin drones:** no están entre sus poderes (§10).
- La Tesorería (Zona K) se defiende con sensores y su ruta de patrulla (§10).

## 13. Miss Bunny

- **Es la puerta de cada bloque, en los dos extremos:** está en persona en un
  umbral físico a la **entrada** y a la **salida** de cada uno de los 21 bloques.
  Su recepción de entrada es una escena corta y **forma parte de completar el
  bloque**: ningún bloque se da por terminado sin su recepción. **La forma de la
  puerta varía por bloque** — no siempre es un telón rojo; cada bloque diseña la
  suya cuando le toca. En el Bloque 001: telón rojo en la recepción de la Zona H;
  su presencia en la salida es la Esclusa de la Zona K.
- **Su máscara oficial:** porcelana agrietada con forma de cara humana. (La
  cabeza completa de conejo es una máscara rechazada: solo referencia de
  ambiente.)
- **Su registro:** sensual, sexy, provocativa y tenebrosa — **nunca dulce**. Entre
  el coqueteo deja **información real y útil** para el bloque que empieza: sus
  consejos son verdaderos, no trampas del Banco.
- **El vórtice en su ojo:** si alguien le **dispara**, en su ojo se forma un
  pequeño agujero negro — como el Kamui de Obito y Kakashi — y el vórtice **se
  traga la bala**: ella no recibe daño; la bala deja de existir dentro de su ojo.
  Si el jugador insiste y le dispara **más de una vez**, ella se traga las balas
  y suelta su línea, con una risa morbosa:

  > «Te sorprendería todo lo que puede entrar en estos agujeros»

  La regla rige para **disparos (proyectiles)** en sus apariciones de entrada y de
  salida. Ninguna extensión a otros ataques rige hasta que Sr. Stone la dicte.

## 14. El mundo que se juega

- **El agua:** hay áreas con agua y sus sistemas se conservan, pero **nunca hay
  agua dentro del banco**: el despacho del Banker, la Tesorería, la Esclusa y las
  salas de poder son **secas**. El agua vive en el camino — pasillos, alrededores
  y el acceso: en el Bloque 001, la Cisterna (Zona I) y los puntos bajos de
  tránsito son infraestructura y acceso. Vadear hace ruido (§8.3).
- **La señalética:** la cara pública de la institución es **CENTRAL BANK + CBDC**
  — la placa dice «Central Bank»; banderas, estandartes y pantallas llevan CBDC.
  **Lo único con marca Bitcoin es la bóveda**: su puerta lleva el ₿ porque es la
  puerta de la bóveda. Como regla de juego: el naranja Bitcoin sigue siendo la
  única luz cálida del mundo físico y la señal de los hallazgos (§8.2) — la
  marca pública nunca compite con la señal.
- **El gradiente:** las zonas de tránsito pueden verse deterioradas; donde están
  ELLOS, todo es lujo y mantenimiento — mármol imponente, tenebroso, **nunca
  arruinado**. El contraste es deliberado y el jugador lo lee al cruzar cada umbral.

## 15. Cooperativo 1–5 — la campaña misma

- **No hay modo aparte: la campaña ES el cooperativo.** Los mismos 21 bloques, la
  misma historia, en solitario o con hasta 5 jugadores; cada jugador entra desde
  su propia PC y el anfitrión invita. La campaña en solitario se juega completa
  **sin conexión**. Su implementación en red es el **Paso 6 del plan de cierre de
  brechas** — tras cerrar el Bloque 001 en solitario y antes del Bloque 002 — y
  ese orden no cambia ninguna regla de este documento.
- **Regla madre (repetida de §1):** en solitario se puede completar todo.
- **Nodos en paralelo:** cada jugador puede hackear un nodo distinto a la vez;
  la actividad simultánea se nota antes: velocidad a cambio de exposición.
- **Escalado por presión, no por contenido:** los nodos base son los mismos para
  1 o 5 jugadores; con más jugadores el Director responde más rápido y los
  temporizadores se ajustan levemente. Nunca aparecen nodos obligatorios extra.
- **Killers en equipo:** la resistencia base de cada killer es la misma para 1 o
  5 — sin barras de vida infladas. Escala su **presión**: secuaces de apoyo
  adicionales, ciclos más rápidos y más frentes simultáneos.
- **Director de equipo:** perfila al equipo y a cada jugador; el cuerpo físico
  del Banco persigue a **un objetivo a la vez** — normalmente el más expuesto o
  el más ruidoso — mientras su capa digital hostiga a todos por zonas.
- **Contención y rescate:** §5, con liberación aliada en 6 s y escape propio
  siempre disponible. Sin fuego amigo: las armas no incapacitan compañeros; el
  ruido que hacen, el Banco lo escucha igual.
- **Recursos compartidos y por jugador:** el EMP es **por jugador**. El Flipper
  es **por grupo** (1 uso cada dos niveles para todo el equipo). LA HALVIN-GUN
  sigue siendo **única**: la construye y la porta un jugador. El registro de
  pistas es **del equipo entero** (§7.5).
- **Comunicación:** sistema de marcas (ping) sobre nodos, drones, escondites y
  rutas; la voz nunca es obligatoria. **Roles emergentes, no clases:** el equipo
  decide quién hackea, quién distrae y quién vigila en cada bloque.
- **Los personajes jugables** comparten estas reglas: ningún personaje tiene
  habilidades propias dictadas; hasta que Sr. Stone las dicte, todos se juegan
  con las mismas capacidades base de este documento.

## 16. Controles — mapa final

Paridad total entre teclado+ratón, PlayStation y Xbox; los avisos en pantalla
siguen el último dispositivo usado.

| Acción | Teclado | PlayStation | Xbox |
|---|---|---|---|
| Moverse | WASD / flechas | Stick izquierdo | Stick izquierdo |
| Cámara | Ratón | Stick derecho | Stick derecho |
| Correr | Shift (mantener) | L3 (mantener) | L3 (mantener) |
| Agacharse | Ctrl (mantener) | ○ (mantener) | B (mantener) |
| Brincar | Espacio | ✕ | A |
| Interactuar | E | □ | X |
| EMP | F | △ (compartido, §9.6) | Y (compartido, §9.6) |
| Flipper | R | △ (compartido, §9.6) | Y (compartido, §9.6) |
| Cargar LA HALVIN-GUN | Q (mantener; soltar = descargar) | L2 (mantener; soltar = descargar) | LT (mantener; soltar = descargar) |
| Disparar arma convencional | V | R2 | RT |
| Rueda del arsenal | Tab (mantener; soltar confirma) | L1 (también panel táctil) | LB (también botón View) |
| Pausa | Esc | Options | Menu |

**Historia de las separaciones (2026-12-20):** el brinco nació compartiendo
✕/A con interactuar; Sr. Stone ordenó separarlos — brinco en ✕/A, interactuar
en □/X —. El EMP pasó después a △/Y por su orden, y ahí coincidió con el
Flipper; esa coincidencia **se queda**, porque la regla de la mano (§9.6) la
hace válida: en la mano solo cabe una herramienta, y el botón activa esa.

---

*Cierre de jugabilidad: estas son las reglas vigentes de BITCOIN PROTOCOL a
2026-12-20. Lo que Sr. Stone dicte en adelante las sustituye en el punto que
dicte; mientras tanto, rigen tal como están escritas.*
