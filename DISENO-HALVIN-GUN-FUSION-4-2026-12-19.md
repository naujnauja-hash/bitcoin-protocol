# LA HALVIN-GUN — PROPUESTA DE FUSIÓN DE COMPONENTES 5 → 4

**Fecha:** 2026-12-19 · **Naturaleza:** documento de DISEÑO (papel). No contiene código, no modifica el GDD ni ninguna escena.

> ## ⚠ PROPUESTA — PENDIENTE DE APROBACIÓN DE SR. STONE
>
> **Nada de este documento es diseño vigente hasta que Sr. Stone lo apruebe expresamente.**
> El diseño **vigente** hoy es el de **5 componentes** (GDD §3J y §5), y queda registrado íntegro en la §9 de este documento como **ALTERNATIVA VIGENTE**: si Sr. Stone no aprueba la fusión, el juego sigue con 5 componentes y este documento queda como historia de la propuesta.
>
> Lo único que este documento pide es **una decisión**: ¿se fusionan dos componentes para bajar de 5 a 4, sí o no, y con qué pareja?

**Autoridades y fuentes de este diseño:**

| Fuente | Qué aporta |
|---|---|
| `GDD.md` §3J (El arsenal y el combate) | El arma, su sistema de carga Bitcoin, el SCRAP FUEL, las reglas fundamentales del arsenal |
| `GDD.md` §5 (campaña, Acto III) | Dónde aparecen los componentes (010), el taller completo del 013, las mejoras del 017 |
| `INFORME-DIMENSIONES-ARMAS-2026-12-19.md` §D | La propuesta de dificultad con números: custodia de los 5 componentes, recogida de 5 s, ensamblaje 3 × 20 s, SCRAP FUEL 3 pilas → 1 unidad |
| `INFORME-DIMENSIONES-ARMAS-2026-12-19.md` §F | Cooperativo 1–5 decidido: el balance se juzga también para 5 jugadores |
| `ART-BIBLE-V2-BORRADOR-2026-12-19.md` §8 | La candidata de fusión registrada («kit industrial de conexión») y la identidad visual del arma |
| `DISENO-RUEDA-ARSENAL-2026-12-19.md` (gamepad) | La rueda del arsenal: la Halvin-Gun se muestra con su nivel de carga/combustible |

---

## 1. Decisiones ya tomadas que esta propuesta NO toca

Estas piezas están decididas por Sr. Stone y la fusión se construye **alrededor** de ellas, nunca contra ellas:

1. **El nombre es LA HALVIN-GUN** (grafía dictada por Sr. Stone; antes «FRANKENSTEIN» — toda mención heredada a ese nombre es esta misma arma).
2. **La alusión al Halving manda:** el 4 es deliberado — cada 4 años el Halving vuelve a Bitcoin más fuerte porque lo hace más escaso. Si el arma baja a 4 componentes, **cada componente cuenta**: no hay pieza decorativa ni pieza «de relleno»; cada una de las 4 es escasa, custodiada y necesaria. Sin las 4 no hay arma: no existen versiones «a medias».
3. **Construirla NO debe ser fácil.** Es un logro de campaña, no un trámite de nivel. La fusión no puede abaratar la construcción: si bajar de 5 a 4 piezas la hiciera más fácil, la fusión estaría mal hecha (ver §6, dónde se recupera la dificultad).
4. **La PEACEMAKER es equipo inicial con 2 cartuchos desde el Bloque 001** (decisión de Sr. Stone, 2026-12-19 13:46 AST, GDD §3J): se empieza con ella para poder eliminar a los drones voladores desde el primer bloque, al precio del estruendo que delata la zona y alimenta al Director. La fusión no toca ni su obtención ni su papel.
5. **La GHOST se encuentra en el Bloque 008** (GDD §3J y §5). La fusión no toca ni su obtención ni su papel.
6. **Es la única arma fabricable y la más poderosa** (regla fundamental n.º 1 del arsenal, GDD §3J). La fusión no puede bajarla del trono: el arma construida sigue siendo **el techo del arsenal** (ver §7).
7. **Ninguna arma elimina permanentemente al Banco Central** (regla fundamental n.º 7). La Halvin-Gun tampoco tras la fusión.
8. **El combustible es basura:** SCRAP FUEL procesado desde la basura del nivel en estaciones de procesamiento. La fusión no toca el combustible como sistema (ver §5.2); solo se verifica que siga cuadrando con 4 piezas.
9. **El ensamblaje es solo en el taller completo del Bloque 013** (GDD §5). La fusión no crea talleres nuevos ni permite ensamblar en otro sitio.

---

## 2. La propuesta en una frase

> **Fusionar «cables y conectores» + «piezas industriales» en un solo componente — el «kit industrial de conexión» — aceptando la pareja candidata registrada en la Art Bible v2 §8, con una condición que la salva de su único defecto real: el kit conserva dentro de sí la función de mejora, para que las mejoras del Bloque 017 no se queden sin pieza.**

Quedarían **4 componentes**:

| # | Componente resultante | De qué piezas heredadas sale |
|---|---|---|
| 1 | **Bobina de cobre** | Sin cambio |
| 2 | **Placa electrónica** | Sin cambio |
| 3 | **Estructura de madera** | Sin cambio |
| 4 | **Kit industrial de conexión** | **Cables y conectores + piezas industriales** (la fusión) |

Todo lo demás — dónde se obtiene cada pieza, el taller del 013, las 3 fases de ensamblaje, el SCRAP FUEL, la carga de 3 s y la cadena de ≤3 objetivos — queda como en la propuesta de dificultad del informe (§D), remapado de 5 piezas a 4 sin perder ni un segundo de exposición ni un metro de custodia (§§4–6).

---

## 3. Evaluación de la pareja candidata — y de las alternativas

### 3.1 Por qué cables/conectores + piezas industriales SÍ es la pareja correcta

La candidata registrada en la Art Bible v2 §8 se **acepta**, por cuatro razones que se pueden comprobar contra el GDD:

**Razón 1 — Son las dos únicas piezas sin función propia en el disparo.**
La tabla de componentes del GDD §3J asigna a cada pieza una función:

| Pieza heredada | Función según GDD §3J |
|---|---|
| Bobina de cobre | Parte del mecanismo eléctrico |
| Placa electrónica | Control del dispositivo |
| Estructura de madera | Cuerpo y empuñadura |
| Cables y conectores | Componentes de ensamblaje |
| Piezas industriales | Mejoras y modificaciones |

Bobina (genera), placa (controla) y estructura (sostiene) son los tres órganos del arma: quitar cualquiera de los tres — o disolverlo en otro — borra una parte del ritual de carga (CHARGE → HASH → CONNECT → VALIDATE → DISCHARGE). En cambio, cables/conectores y piezas industriales son las dos piezas de **unión y refuerzo**: ninguna de las dos «hace» algo sola en el arma terminada; las dos sirven para que las demás piezas queden conectadas, fijadas y reforzadas. Fusionarlas no mezcla dos órganos: une dos materiales del mismo oficio.

**Razón 2 — En el mundo, ya vienen juntas.**
Un kit industrial de conexión es un objeto real y reconocible: la caja/maleta de obra con su mazo de cables, conectores, bornes, bridas, terminales y herraje industrial. Nadie en una instalación guarda los cables en una sala y los conectores y herrajes en otra por principio: se guardan y se transportan como **un solo kit de trabajo**. La fusión no fuerza la ficción; la ordena. Visualmente además produce el recogible más «industrial» de los cuatro — la caja pesada del instalador — frente a dos recogibles pequeños y parecidos entre sí (un mazo de cables, un puñado de piezas) que en pantalla se confundían.

**Razón 3 — La custodia ya las tenía juntas.**
En la propuesta de dificultad del informe (§D), cables/conectores y piezas industriales **ya comparten bloque y custodia**: las dos están en el **012 THE BOARDROOM**, en la zona de secuaces en pareja. La fusión no obliga a redibujar la campaña: el kit ocupa exactamente el puesto que las dos piezas ya ocupaban juntas. Ninguna otra pareja candidata puede decir esto (ver §3.3).

**Razón 4 — La alusión al Halving queda más limpia con 4 piezas distintas en naturaleza.**
Con la fusión, los 4 componentes son de cuatro naturalezas irrepetibles — metal conductor (bobina), electrónica (placa), materia orgánica (madera), kit industrial (conexión) — y cada uno se busca, se custodia y se reconoce de forma distinta. «Cada componente cuenta» se cumple mejor con 4 piezas inconfundibles que con 5 donde dos eran primos hermanos.

### 3.2 El único defecto real de la candidata — y la condición que lo corrige

Hay una objeción seria, y este documento no la esconde:

> En el GDD, **«piezas industriales» no es solo un componente: es además la pieza de las mejoras** («Mejoras y modificaciones» en §3J; «puede mejorarse progresivamente con piezas industriales»; y en §5, el Bloque **017 THE MIRROR VAULT** trae «mejoras de FRANKENSTEIN»). Si las piezas industriales desaparecen como recogible independiente al fusionarse, el 017 se queda sin materia prima y la progresión del arma pierde su vía de mejora.

**La condición que salva la fusión (forma parte de esta propuesta):**

- El **kit industrial de conexión** se define como un kit **con excedente**: trae el mazo de conexión completo **y** herraje/piezas industriales de sobra para el ensamblaje. Al ensamblar en el 013 se consume la parte de conexión; **el excedente industrial queda en el inventario como material de mejora**.
- En el **017** se pueden encontrar **piezas industriales sueltas adicionales** (recogible de mejora, no componente del arma): quien ya tiene la Halvin-Gun las usa en las mejoras del 017 como manda el GDD §5; quien aún no la ha construido, las guarda como excedente — nunca como quinto componente. El arma sigue necesitando exactamente 4 componentes para existir; las piezas sueltas del 017 **no** son un componente, son munición de mejora.
- En la rueda del arsenal, el kit se muestra con su doble estado: «conexión: instalado / pendiente» y, tras el ensamblaje, «excedente industrial: n» junto al nivel de combustible — la rueda ya enseña qué falta por construir y qué queda para mejorar.

Con esta condición, la fusión no le quita nada al 017: le cambia el nombre al material, no la existencia.

### 3.3 Las otras parejas, evaluadas y descartadas

| Pareja alternativa | Por qué NO |
|---|---|
| Bobina de cobre + placa electrónica («módulo eléctrico») | Son los dos órganos del ritual de carga — generación y control. Fundirlos convierte dos búsquedas con custodias distintas dentro del 010 en una sola y aplana la primera mitad de la caza de componentes. Además borra la lectura visual del arma: la bobina es su silueta; la placa, su cerebro. |
| Placa electrónica + cables y conectores («placa cableada») | Es la segunda menos mala, pero deja a «piezas industriales» sola con su función de mejora intacta a costa de una fusión artificial: una placa no se encuentra «ya cableada» en una bóveda de liquidación, y la pareja no comparte custodia en el informe §D (placa en el 010, cables en el 012): obligaría a mover una custodia aprobada en propuesta y a reescribir el reparto. |
| Estructura de madera + cualquiera | La estructura es el cuerpo y la empuñadura: es la pieza que el jugador «ve» como arma antes de que el arma exista. Fusionarla con algo la convierte en un mueble con adornos y rompe el gesto fundacional del ensamblaje (la Fase 1 es estructura + placa, §5.1). Además es la única pieza del **011 THE TRADING FLOOR**: fusionarla arrastraría su custodia fuera del piso de operaciones y dejaría el 011 sin componente. |
| Bobina de cobre + cables y conectores («haces de cobre») | Materialmente tentadora (el cable es cobre), pero el GDD separa con intención la bobina — mecanismo eléctrico — de los cables — ensamblaje —, y su custodia está en bloques distintos (010 frente a 012): la fusión obligaría a elegir qué bloque pierde su componente y rompería el reparto 2-1-2 → 2-1-1 ya equilibrado (ver §4.2). |

**Veredicto de la evaluación:** la pareja de la Art Bible es la única que (a) une piezas del mismo oficio, (b) no toca ningún órgano del arma, (c) no mueve ninguna custodia del informe §D, y (d) con la condición del excedente, no le cuesta nada al sistema de mejoras.

---

## 4. Los 4 componentes resultantes — obtención, bloque y custodia

### 4.1 La tabla de obtención (propuesta, coherente con el informe §D)

| # | Componente | Bloque | Dónde / custodia | Qué cuesta obtenerlo |
|---|---|---|---|---|
| 1 | **Bobina de cobre** | **010 THE SETTLEMENT VAULT** (como ya dice el GDD §5) | Zona de nodo protegida por **dron Guardian** | Llegar al nodo custodiado, resolver la custodia (sigilo, EMP o PEACEMAKER) y sostener la recogida bajo la doctrina del Guardian: protege objetivos y no se atrinchera, pero su zona es suya |
| 2 | **Placa electrónica** | **010 THE SETTLEMENT VAULT** (como ya dice el GDD §5) | Zona de nodo protegida por **dron Guardian** (nodo distinto del de la bobina) | La segunda custodia del mismo bloque: el 010 no regala las dos piezas en una sola incursión limpia; el jugador sale de la bóveda de liquidación con los dos órganos eléctricos habiendo pagado dos veces |
| 3 | **Estructura de madera** | **011 THE TRADING FLOOR** | Entre el **caos sonoro** del piso de operaciones (alarmas y timbres como eventos de ruido que el Banco escucha, GDD §5) | Recogerla hace ruido en el bloque donde el ruido es el sistema: la recogida compite con las alarmas del piso y cada pulso puede taparse — o delatarse — según el momento elegido |
| 4 | **Kit industrial de conexión** (la fusión) | **012 THE BOARDROOM** | Zona de **secuaces en pareja** | Es la pieza más custodiada de las cuatro: donde las dos piezas heredadas compartían pareja de secuaces, el kit hereda esa custodia **entera**. Una pareja no se distrae como un dron ni se apaga con un EMP: hay que separar a los dos, engañarlos o pagar el precio de un combate en la sala ceremonial del poder |

**Reglas de recogida (sin cambio respecto al informe §D):**

- Recoger cada componente: **interacción sostenida de 5 segundos** con un **pulso de ruido al completarla** (el sistema registra que algo se movió). El perfil de ruido de recogida ya existe en el build (`pickup`: intensidad 0,25, **radio 8 m**).
- Los 4 son **obligatorios**: sin los 4 no hay ensamblaje. No existen versiones «a medias» del arma.
- Los componentes son **únicos**: no hay copias repartidas por el mapa (el arma «es única: no hay copias», GDD §3J). En cooperativo (1–5), los componentes los porta quien los porta: quién lleva qué es una decisión de equipo, como con el resto del arsenal único.
- La rueda del arsenal muestra los 4 huecos desde el principio, **apagados/bloqueados** los que falten: la rueda enseña la caza entera de un vistazo (regla de la rueda: lo que no se tiene aparece en su hueco, apagado).

### 4.2 El reparto por bloques, antes y después

| | 010 | 011 | 012 | Total |
|---|---|---|---|---|
| Vigente (5) | 2 (bobina, placa) | 1 (estructura) | 2 (cables, piezas) | 5 |
| Propuesta (4) | 2 (bobina, placa) | 1 (estructura) | **1 (kit)** | **4** |

El reparto resultante — **2 · 1 · 1 a lo largo de 3 bloques** — conserva la forma de la caza: un bloque doble que abre el Acto III, un bloque de ruido que la pone a prueba, y un bloque de secuaces que la cierra justo antes del taller del 013. La campaña sigue dándole al jugador **3 bloques enteros** para reunir las piezas antes de llegar al taller: quien llega al 013 sin las 4 tiene el taller delante y las manos vacías, igual que con 5.

### 4.3 Qué NO cambia de sitio

- La **GHOST** sigue encontrándose en el **008**, antes de que exista el primer componente: el combate silencioso se abre un acto antes de que empiece la caza de la Halvin-Gun.
- La **PEACEMAKER** sigue siendo inicial desde el **001** con 2 cartuchos: es la herramienta que hace posibles las custodias de drones del 010 (un cartucho = un dron derribado), si el jugador decide pagar su estruendo.
- Las **mejoras del 017** siguen existiendo, alimentadas por el excedente del kit y las piezas sueltas de mejora de ese bloque (§3.2).

---

## 5. Ensamblaje y combustible con 4 piezas

### 5.1 El ensamblaje — taller del 013, 3 fases de 20 s, remapadas

El ensamblaje **no se acorta ni se abarata**: siguen siendo **3 fases de 20 segundos cada una (60 segundos totales de trabajo expuesto)**, solo en el **taller completo del Bloque 013 THE FREEZE** (GDD §5). Lo que cambia es qué pieza entra en cada fase:

| Fase | Con 5 piezas (informe §D) | **Con 4 piezas (esta propuesta)** | Qué ocurre |
|---|---|---|---|
| **1** (20 s) | Estructura + placa | **Estructura de madera + placa electrónica** | Nace el cuerpo: la empuñadura recibe el cerebro. Sin cambio |
| **2** (20 s) | Bobina + cables | **Bobina de cobre + kit industrial de conexión** | El kit hace aquí su trabajo doble: conecta la bobina al control (los cables y conectores heredados) y refuerza el conjunto con su herraje industrial (las piezas heredadas). La fase donde antes entraban dos recogibles ahora entra **el recogible más pesado y custodiado** |
| **3** (20 s) | Calibración y primera carga | **Calibración y primera carga** (consume la primera unidad de SCRAP FUEL) | El arma despierta: primer ciclo CHARGE → HASH → CONNECT → VALIDATE → DISCHARGE en vacío, sobre el banco del taller. Sin cambio |

**Reglas del ensamblaje (sin cambio respecto al informe §D):**

- Cada fase completada **se conserva** si el jugador huye o es interrumpido; la fase en curso se pierde. Volver al taller reanuda donde quedó.
- Cada fase emite **pulsos de ruido periódicos** (herramienta, chispazos) que alimentan al Threat Director (perfil de ruido de fabricación ya existente en el build: `craft`, intensidad 0,45, **radio 12 m**). Construir en el 013 — el bloque de las oleadas de bloqueo por sectores — es anunciar dónde estás, una y otra vez, durante un minuto acumulado.
- El excedente industrial del kit (§3.2) queda registrado en el inventario **al completar la Fase 2**: es el momento en que el kit se abre y se reparte entre conexión y mejora.

### 5.2 El combustible — SCRAP FUEL, intacto

El combustible no depende del número de componentes y **no cambia**:

| Parámetro | Valor (propuesta del informe §D, que esta fusión adopta tal cual) |
|---|---|
| Materia prima | **Basura** del nivel: pilas de basura repartidas por los bloques (recurso ya existente en el diseño) |
| Procesamiento | **3 pilas de basura → 1 unidad de SCRAP FUEL**, en la **estación de procesamiento** |
| Coste de procesado | **15 segundos por unidad**, con **ruido continuo de máquina** (procesar es anunciarse) |
| Consumo | **1 unidad por objetivo conectado** en cada descarga encadenada (1–3 objetivos = 1–3 unidades), coherente con el GDD §3J: «cuantos más objetivos conectes, mayor consumo» |
| Capacidad de carga | **4 unidades** — con el depósito lleno, el jugador elige entre dos descargas triples o cuatro simples; nunca le sobra. (El 4 de la capacidad es el mismo 4 del Halving: también es propuesta, y también cuenta) |
| Carga del arma | **3 segundos** de carga sostenida hasta el 100 % (parámetro inicial del GDD §3J), vulnerable durante la carga; interrumpirla voluntariamente pierde parte de la energía acumulada |
| Cadena | **≤3 objetivos** inicialmente (BLOCKCHAIN TARGETING: nodo → bloque → bloque) |

**Por qué el combustible no se toca al fusionar:** la dificultad de la Halvin-Gun nunca estuvo solo en contar piezas. Está en tres costes que la fusión deja intactos: la **caza** (3 bloques, custodias), la **exposición** (60 s de taller + 15 s por unidad de combustible, todo ruidoso) y la **escasez de uso** (cada descarga cuesta basura procesada bajo riesgo). Fusionar dos piezas de unión no reduce ninguno de los tres.

---

## 6. Dónde se recupera la dificultad que la fusión podría quitar

Sería deshonesto no contar el coste: con 4 componentes hay **una recogida menos** (5 s y un pulso de ruido menos en toda la campaña) y **una custodia menos que resolver por separado** en el 012. Esta propuesta lo compensa en el mismo bloque donde ocurre, sin inventar sistemas nuevos:

1. **La custodia del kit es la custodia de las dos piezas, entera y a la vez.** En el diseño de 5, el jugador podía robar los cables en un descuido de la pareja y volver luego a por las piezas industriales: dos robos pequeños en dos momentos. El kit es **un solo objeto pesado en un solo sitio**: se roba una vez, pero esa vez hay que resolver la posición completa de la pareja — no hay «media custodia» que aprovechar.
2. **El kit es voluminoso (regla propuesta para esta pieza):** mientras se transporta el kit sin ensamblar, el jugador no puede correr con él sin hacer ruido de herraje (el kit «suena» al sprint: perfil de pasos metálicos). La pieza más valiosa se lleva despacio o se lleva anunciándose — la misma moneda de siempre en este juego: tiempo o información. *(Regla nueva de esta propuesta; si Sr. Stone aprueba la fusión sin esta regla, el resto de la propuesta se sostiene sin ella.)*
3. **El tiempo total de exposición no baja ni un segundo:** 60 s de ensamblaje y 15 s por unidad de combustible quedan como estaban (§5). Lo que la fusión quita es un desplazamiento entre dos puntos del mismo bloque, no exposición.
4. **La escasez se mantiene por el combustible, no por el conteo:** con capacidad 4 y consumo por objetivo, el arma construida sigue sin poder dispararse a la ligera. Construirla es el logro; **alimentarla** sigue siendo la disciplina.

**El riesgo, en una frase (versión de 4):** construir la Halvin-Gun exige reunir 4 piezas custodiadas a lo largo de 3 bloques — la última guardada por una pareja de secuaces en la sala donde decide el poder —, quedarse quieto y ruidoso ~60 segundos en el taller del 013 y otros 15 segundos por cada unidad de combustible, todo ello con el Banco cazando y el Director aprendiendo que el taller es un punto caliente. Sigue siendo un logro de campaña, no un trámite de nivel.

---

## 7. Balance — contra los números aprobados y contra la PEACEMAKER inicial

### 7.1 Contra la PEACEMAKER (equipo inicial, 2 cartuchos, desde el 001)

La pregunta de balance que manda: si el jugador **ya empieza** con una escopeta de doble cañón, ¿para qué construir durante 3 bloques? La fusión debe responderla igual de bien que el diseño de 5:

| | **PEACEMAKER** (inicial) | **LA HALVIN-GUN** (construida, propuesta de 4) |
|---|---|---|
| Obtención | En la mano desde el Bloque 001, con **2 cartuchos** | 4 componentes custodiados (010–012) + taller del 013 + combustible procesado |
| Papel | Herramienta desesperada y **antidron**: cada disparo derriba un dron | El techo del arsenal: incapacitación superior contra secuaces (GDD §3J) |
| Objetivos por uso | **1** por cartucho | **Hasta 3 encadenados** por descarga (BLOCKCHAIN DISCHARGE) |
| Munición | Cartuchos: hallazgo escaso, no se fabrican; 2 iniciales y techo de diseño de ≤4 extra por bloque (diseño del mapa del 001, §6.9) | SCRAP FUEL: se fabrica de la basura, pero cada unidad cuesta 3 pilas y 15 s de procesado ruidoso; capacidad 4 |
| Ruido | **Extremadamente alto** — perfil del build: intensidad 1,0, **radio 40 m**: puede generar una respuesta de seguridad importante y alimenta al Director | Alto — carga: intensidad 0,55, **radio 16 m** durante 3 s; descarga: intensidad 0,85, **radio 28 m**. Hace «bastante ruido» (GDD §3J) pero menos que la escopeta: el arma construida también es **más fina** que la regalada |
| Coste en el momento | Instantánea: el precio se paga después (el estruendo) | Ritual previo: 3 s de carga **vulnerable**; si te golpean, pierdes la carga; el precio se paga antes y durante |
| Contra el Banco Central | No lo elimina (regla madre) | No lo elimina (regla madre); su descarga puede atraerlo |
| Reutilización | Hasta que se acaban los cartuchos | Mientras haya basura que procesar: es la única arma con economía propia |

**Lectura de balance:** la PEACEMAKER gana en inmediatez y pierde en todo lo demás — alcance de efecto (1 frente a 3), ruido (40 m frente a 28 m), sostenibilidad (cartuchos que no vuelven frente a combustible que se procesa) y techo de poder. La Halvin-Gun construida sigue siendo **estrictamente superior** en cuanto existe; la PEACEMAKER es el puente que hace sobrevivible la caza de sus componentes, no su sustituta. La fusión a 4 no altera esta relación en ningún renglón: ningún parámetro de combate cambia.

### 7.2 Contra la GHOST (se encuentra en el 008)

La GHOST es el polo contrario: menor potencia, mayor precisión, **menor ruido** (perfil del build: intensidad 0,35, **radio 10 m**) para neutralizar secuaces con menor probabilidad de alertar al enemigo principal. La Halvin-Gun no compite con ella: la GHOST es el cuchillo silencioso de mitad de campaña; la Halvin-Gun es el martillo ritual del Acto III. Entre las dos queda la PEACEMAKER como estruendo inicial. El triángulo del arsenal — silencio (GHOST) / desesperación (PEACEMAKER) / techo construido (HALVIN-GUN) — queda intacto con 4 componentes.

### 7.3 Contra los números aprobados («NUESTROS NÚMEROS»)

- La fusión **no toca ningún valor** de la tabla «NUESTROS NÚMEROS» (ESTUDIO-DBD §7, aprobada por Sr. Stone el 2026-12-19 13:21 AST): ni velocidades, ni anillos de señal, ni tiempos de salud/contención, ni la bolsa de monedas del Banker. Los únicos tiempos que maneja son los de la propuesta de dificultad del informe §D (recogida 5 s, fases de 20 s, procesado de 15 s), que ya eran propuesta y aquí se conservan.
- Los perfiles de ruido citados (recogida 8 m, fabricación 12 m, carga 16 m, descarga 28 m, PEACEMAKER 40 m, GHOST 10 m) son los **perfiles del build** (`scripts/audio/sound_manager.gd`, PROFILES del GDD §3F): la fusión no propone cambiar ni uno.
- En **cooperativo 1–5** (decisión de Sr. Stone, informe §F): el arma sigue siendo **única** y la porta un jugador; con 4 componentes la caza en equipo se reparte en 4 porteos en vez de 5, sin que sobre nadie: el quinto jugador sigue siendo el que vigila, distrae o procesa combustible mientras los demás cargan piezas. La escasez del arma no se diluye con el grupo, porque el cuello de botella pasa a ser el taller y el combustible, que no se paralelizan sin ruido.

### 7.4 Contra la dificultad exigida («no debe ser fácil»)

Resumen de la cuenta completa, 5 frente a 4:

| Coste | 5 componentes (informe §D) | **4 componentes (esta propuesta)** |
|---|---|---|
| Bloques de caza | 3 (010–012) | 3 (010–012) — igual |
| Recogidas sostenidas | 5 × 5 s | 4 × 5 s, y la del kit con custodia doble y transporte ruidoso al sprint (§6) |
| Custodias | Guardian ×2, caos sonoro, pareja de secuaces ×2 visitas | Guardian ×2, caos sonoro, pareja de secuaces ×1 objeto con custodia entera |
| Ensamblaje | 3 × 20 s en el 013 | 3 × 20 s en el 013 — igual |
| Combustible | 3 pilas → 1 unidad, 15 s/unidad, capacidad 4 | Idéntico |
| Mejoras (017) | Piezas industriales como material | Excedente del kit + piezas sueltas de mejora del 017 (§3.2) |

La diferencia total de la fusión es **una recogida y una visita al 012**. Todo lo que hace difícil a la Halvin-Gun — la dispersión en 3 bloques, las custodias, los 60 s expuesto, el combustible procesado bajo ruido, la carga vulnerable de 3 s — permanece cifra a cifra.

---

## 8. Qué pasaría si se aprueba (consecuencias documentales, no ejecutadas aquí)

1. El GDD §3J pasaría a listar 4 componentes con el kit y su condición de excedente; la tabla heredada de 5 quedaría como texto histórico.
2. La Art Bible v2 §8 cerraría su punto pendiente: la identidad visual del kit (caja industrial de conexión con mazo y herraje visibles) pasaría a ser el cuarto recogible hero del arma.
3. El diseño del mapa del Bloque 001 (§2.2 y §6.9), que hoy registra «5 recogibles en el build, fusión pendiente», actualizaría su registro a 4 cuando toque su capa — el build actual del 001 conserva los 5 recogibles del prototipo hasta que la producción del capítulo 010–013 fije los definitivos (ver tensión T3 en §10).
4. La rueda del arsenal pasaría a mostrar 4 huecos de componente para la Halvin-Gun.
5. Los identificadores internos del código con «frankenstein» se renombran cuando toque la capa de código (ya anotado en el GDD); eso no es parte de esta propuesta ni se ejecuta aquí.

**Si no se aprueba:** no pasa nada de lo anterior. Manda la §9 siguiente.

---

## 9. ALTERNATIVA VIGENTE — el diseño de 5 componentes, íntegro

> **Este es el diseño que manda hoy.** Si Sr. Stone no aprueba la fusión de la §2, la Halvin-Gun se construye exactamente así, con lo ya escrito en el GDD §3J/§5 y los números propuestos en el informe §D. Se registra aquí completo para que la decisión sea entre dos diseños cerrados, no entre un diseño y una idea.

### 9.1 Los 5 componentes y su función (GDD §3J)

| Componente | Función |
|---|---|
| Bobina de cobre | Parte del mecanismo eléctrico |
| Placa electrónica | Control del dispositivo |
| Estructura de madera | Cuerpo y empuñadura |
| Cables y conectores | Componentes de ensamblaje |
| Piezas industriales | Mejoras y modificaciones |

### 9.2 Obtención — los 5, todos obligatorios, repartidos en 3 bloques (informe §D)

| Componente | Dónde | Custodia |
|---|---|---|
| Bobina de cobre | 010 THE SETTLEMENT VAULT (como ya dice el GDD) | Zona de nodo con dron Guardian |
| Placa electrónica | 010 THE SETTLEMENT VAULT (como ya dice el GDD) | Zona de nodo con dron Guardian |
| Estructura de madera | 011 THE TRADING FLOOR | Entre el caos sonoro del piso (recogerla hace ruido) |
| Cables y conectores | 012 THE BOARDROOM | Zona de secuaces en pareja |
| Piezas industriales | 012 THE BOARDROOM | Zona de secuaces en pareja; es además la pieza de las mejoras futuras |

- Recoger cada componente: interacción sostenida de **5 segundos** con un pulso de ruido al completarla (el sistema registra que algo se movió).
- Sin los 5 no hay ensamblaje: no existen versiones «a medias» del arma. El jugador que llega al 013 sin las 5 piezas tiene el taller delante y las manos vacías — la campaña le ha dado 3 bloques para reunirlas.

### 9.3 Ensamblaje — solo en el taller completo del 013 (informe §D)

- **3 fases de 20 segundos cada una (60 segundos totales de trabajo expuesto):** (1) estructura + placa, (2) bobina + cables, (3) calibración y primera carga.
- Cada fase completada **se conserva** si el jugador huye o es interrumpido; la fase en curso se pierde. Volver al taller reanuda donde quedó.
- Cada fase emite **pulsos de ruido periódicos** (herramienta, chispazos) que alimentan al Threat Director: construir en el 013 — el bloque de las oleadas de bloqueo por sectores — es anunciar dónde estás, una y otra vez, durante un minuto acumulado.

### 9.4 SCRAP FUEL — el combustible también cuesta (informe §D)

- Recolección: pilas de basura repartidas por los bloques (ya existen en el diseño como recurso).
- Procesamiento: **3 pilas de basura → 1 unidad de SCRAP FUEL**, en la estación de procesamiento, **15 segundos por unidad** con ruido continuo de máquina.
- Consumo (coherente con el GDD §3J: «cuantos más objetivos conectes, mayor consumo»): **1 unidad por objetivo conectado** en cada descarga encadenada (1–3 objetivos = 1–3 unidades).
- Capacidad de carga propuesta: **4 unidades**. Con el depósito lleno, el jugador elige entre dos descargas triples o cuatro simples — nunca le sobra.

### 9.5 El riesgo, en una frase (texto del informe §D)

Construir el arma exige reunir 5 piezas custodiadas a lo largo de 3 bloques, quedarse quieto y ruidoso ~60 segundos en el taller del 013 y otros 15 segundos por cada unidad de combustible — todo ello con el Banco cazando y el Director aprendiendo que el taller es un punto caliente. Es un logro de campaña, no un trámite de nivel.

### 9.6 Reglas del arsenal que la alternativa mantiene (GDD §3J)

1. Es la única arma fabricable, y es la más poderosa.
2. La PEACEMAKER es el equipo inicial del jugador (con dos cartuchos; decisión de Sr. Stone, 2026-12-19); la GHOST es un arma convencional que se encuentra durante la campaña (008).
3. Las armas tienen recursos limitados.
4. Cada arma tiene una identidad sonora distinta.
5. El combate es una alternativa, no una obligación.
6. Los secuaces pueden ser incapacitados.
7. El Banco Central no puede ser eliminado permanentemente con ninguna de estas armas.

Y su sistema de uso, intacto en ambas versiones: carga sostenida de **3 s** con el ₿ y el anillo de progreso, apuntado por cadena de nodos (**≤3 objetivos**), descarga encadenada que no es bala ni láser sino una transacción ejecutada en el mundo físico, vulnerabilidad durante la carga e interrupción voluntaria con pérdida parcial de energía (GDD §3J, Bitcoin Charge System). Las **mejoras progresivas** llegan en el 017 alimentadas por las piezas industriales (GDD §5), que en esta alternativa son a la vez componente y material de mejora.

---

## 10. Verificación cruzada

**Afirmaciones de esta propuesta y su fuente:**

| Afirmación | Fuente |
|---|---|
| 5 componentes vigentes con sus funciones | GDD §3J, tabla de componentes |
| Nombre LA HALVIN-GUN y alusión al Halving (el 4 deliberado) | GDD §3J, actualización 2026-12-19; Art Bible v2 §8 |
| Candidata de fusión: cables/conectores + piezas industriales → «kit industrial de conexión»; 4 resultantes: bobina · placa · estructura · kit | Art Bible v2 §8 (pendiente de decisión, allí y aquí) |
| Componentes aparecen desde el 010 (bobina y placa); taller completo en el 013; mejoras en el 017 | GDD §5 (010, 013, 017) |
| Custodias por bloque, recogida 5 s con pulso, fases 3 × 20 s con conservación parcial, fases ruidosas | Informe §D (propuesta de dificultad) |
| SCRAP FUEL: 3 pilas → 1 unidad, 15 s de procesado ruidoso, consumo 1/objetivo, capacidad 4 | Informe §D |
| PEACEMAKER inicial con 2 cartuchos desde el 001, antidron, estruendo que alimenta al Director | GDD §3J (decisión 2026-12-19 13:46 AST); diseño del mapa del 001 §5.5 |
| GHOST en el 008 | GDD §3J y §5 |
| Carga 3 s, cadena ≤3, lenguaje CHARGE → HASH → CONNECT → VALIDATE → DISCHARGE, naranja #F7931A moderado | GDD §3J (Bitcoin Charge System) |
| Perfiles de ruido: pickup 8 m · craft 12 m · carga 16 m · descarga 28 m · PEACEMAKER 40 m · GHOST 10 m | Build, `scripts/audio/sound_manager.gd` (PROFILES, GDD §3F) |
| La rueda muestra la Halvin-Gun con carga/combustible, y los huecos no obtenidos apagados | `DISENO-RUEDA-ARSENAL-2026-12-19.md` |
| Cooperativo 1–5 para juzgar el balance | Informe §F (decidido por Sr. Stone, 2026-12-19 11:46 AST) |
| Ningún valor de «NUESTROS NÚMEROS» se toca | ESTUDIO-DBD §7 (aprobada 2026-12-19 13:21 AST) |

**Tensiones encontradas en las fuentes (hechos, no opiniones):**

- **T1 — El GDD se contradice a sí mismo sobre si la fusión ya está decidida.** La nota de cabecera del GDD (actualización 2026-12-19) dice que el arma «se construye con **4 componentes** + combustible de basura» como decisión aplicada de Sr. Stone; pero el propio §3J, en su actualización de las 11:52–11:54 AST, dice que bajar a 4 fusionando cables/conectores + piezas industriales es una «**propuesta pendiente del visto bueno de Sr. Stone**», y la Art Bible v2 §8 y el diseño del mapa del 001 (§2.2, §9) la tratan igualmente como **pendiente**. Este documento sigue la lectura más estricta — la del §3J y la Art Bible —: **propuesta pendiente**, con el diseño de 5 como vigente (§9). Si Sr. Stone confirma que la cabecera manda, este documento pasa a ser el desarrollo de una decisión ya tomada y la §9 queda como historia.
- **T2 — El informe §E quedó superado por una decisión posterior.** El informe recomendaba que la PEACEMAKER se encontrara en el 011 (opción A, «diseño vigente» en su momento); la decisión de Sr. Stone de las 13:46 AST la convirtió en **equipo inicial desde el 001**. Este documento juzga el balance con la decisión posterior, que es la que manda.
- **T3 — El build del Bloque 001 no coincide con la campaña en los componentes.** El diseño del mapa del 001 (§2.2) registra que en el build actual hay **5 recogibles de componente dentro del propio 001**, más taller y procesador, mientras el GDD §5 sitúa los primeros componentes en el **010** y el taller en el **013**. Es el estado del prototipo/vertical slice, no el reparto de campaña; esta propuesta usa el reparto de campaña (GDD §5 + informe §D) en ambas versiones, la de 4 y la de 5.
- **T4 — El rendimiento del SCRAP FUEL difiere entre el build y la propuesta.** El diseño del mapa del 001 (§6.9) registra para el build «2 de SCRAP por pila» de basura, mientras el informe §D propone **3 pilas → 1 unidad** con 15 s de procesado. Este documento adopta la cifra del informe §D — la que la tarea de diseño fija como propuesta de dificultad — en ambas versiones; la del build es un valor de prototipo pendiente de igualar al construir.
- **T5 — «Piezas industriales» cumple dos papeles en el GDD** (componente del arma y material de las mejoras del 017). Es el único punto donde la fusión candidata, tomada al pie de la letra, rompería algo; la condición del excedente (§3.2) es la respuesta de esta propuesta, y forma parte de lo que se somete a aprobación.

---

**Decisión que se pide a Sr. Stone (una sola):** aprobar o no la fusión cables/conectores + piezas industriales → **kit industrial de conexión**, con la condición del excedente para las mejoras del 017 (§3.2) y la compensación de dificultad del kit (§6). Si no se aprueba, manda íntegra la **Alternativa Vigente de 5 componentes** (§9) y no hay que tocar nada más.
