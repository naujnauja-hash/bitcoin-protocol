# Lógica profesional para esconder piezas de armas en videojuegos de terror y sigilo
## Aplicada a una pistola artesanal que se arma juntando componentes repartidos por el nivel

**Fecha de investigación:** 2026-12-20 · **Método:** índice web; wikis detalladas de cada juego, guías verificadas contra varias fuentes y literatura de diseño de niveles (Unity, GDC/Game Developer). Las afirmaciones importantes llevan su fuente. Cuando una fuente es una wiki comunitaria se indica como tal; no se presenta ninguna guía de fans como documento oficial del estudio.

---

## Summary — Resumen ejecutivo y receta directa para tu juego

**El problema no es que las piezas “estén a la vista”: es que, si están en el camino principal, sin coste, sin señal que aprender y sin registro, encontrarlas no es un verbo de juego, es recoger basura del suelo.** Los juegos que lo hacen bien combinan siempre cinco capas:

1. **Una gramática de señal que se enseña una vez y se respeta siempre** — luz, color reservado, brillo breve, sonido de proximidad, contenedor con aspecto buscable. El jugador aprende a *leer* el nivel; la dificultad sube retirando obviedad, no rompiendo la gramática.
2. **Escalado por coste, no por tamaño del píxel:** pieza 1 casi regalada y tutelada → piezas medias fuera del camino crítico, en contenedores o tras una cerradura menor → piezas finales tras riesgo, acertijo, backtracking con habilidad nueva o zona custodiada.
3. **Ubicación con lógica del mundo:** un percutor en un taller, un cañón junto a un cadáver de contrabandista, un muelle en una caja de herramientas. La narrativa ambiental *es* la pista.
4. **Redundancia anti-frustración:** más copias de las necesarias o duplicados convertidos en recurso (Subnautica), mapa que marca habitaciones sin limpiar (Resident Evil 2 Remake), registro con progreso parcial (Subnautica, Zelda, Hollow Knight), detector sonoro tardío (Scanner Room, Metal Detector de Metro, Stone of Agony de Zelda).
5. **Nunca perdible para siempre si es obligatoria.** Lo opcional puede ser difícil; lo necesario para progresar debe poder recuperarse, reaparecer o comprarse después.

**Receta concreta sugerida para la pistola artesanal (5–6 piezas):**

| Pieza | Dificultad buscada | Colocación tipo | Señal |
|---|---|---|---|
| 1. Armazón | Tutorial, imposible de no entender | En el camino, sobre un banco de trabajo iluminado, sin enemigos | Luz cálida + brillo estándar; el diario registra “1/6” |
| 2. Cañón | Fácil | Desvío visible: se ve desde el camino tras una verja/ventana, se entra por un rodeo corto | Línea de visión + contenedor buscable |
| 3. Tambor/cargador | Media | Gaveta/casillero en zona opcional; requiere abrir varios contenedores iguales (ruido = riesgo en sigilo) | Solo brilla al acercarse / al abrir; sonido leve |
| 4. Percutor | Media-alta | Tras cerradura, código en una nota/foto en otra sala (modelo RE2) o custodiada por un enemigo en patrulla | Pista documental, no brillo |
| 5. Muelle / pieza interna | Alta | Zona de peligro alto (oscuridad, enemigo fuerte, suelo ruidoso), vista antes de poder alcanzarla; backtracking con herramienta obtenida después | Sonido de proximidad débil o destello intermitente |
| 6. Culata / pieza final | Alta pero justa | Recompensa de acertijo secundario o miniboss; si se abandona la zona, la pieza **no** se pierde: queda marcada en el registro como “vista en…” | Registro + pista parcial tras X minutos |

Y una regla de oro que se repite en todos los ejemplos: **cada pieza debe costar una decisión distinta** — tiempo, ruido, riesgo, inventario, un rodeo, un recurso (una ganzúa, una daga/shiv, munición) o atención. Si dos piezas seguidas cuestan lo mismo, la segunda ya se siente trivial.

---

## Findings

### 1. LÓGICA DE OCULTACIÓN: principios y escalado de dificultad

#### 1.1. Guiar sin flechas: la señal es un lenguaje, no un adorno

La literatura básica de diseño de niveles —en la versión en español de Unity— resume las herramientas para guiar sin instrucciones: usar la luz para resaltar salidas y puntos de interés, el contraste y el color como lenguaje visual consistente para lo interactuable, los puntos de referencia (*landmarks*), las líneas guía y dejar “un rastro de migas de pan” (*breadcrumbs*); a ello se suman movimiento y sonido. Fuente: Unity, *Conceptos básicos de diseño de niveles* — https://unity.com/es/blog/level-design-basics

En la mesa redonda de diseño de niveles de la GDC 2018, recogida por Game Developer, David Shaver (Naughty Dog) lo formula casi igual y añade los ejemplos que nos interesan: oscurecer todo lo que rodea al objetivo y ponerle luz (“la gente va hacia la luz”), reservar un color guía que destaque —cita el amarillo en *Uncharted* y *The Last of Us* para saber que vas por el buen camino—, usar formas, *affordances* (que algo parezca interactuable al mirarlo), movimiento y sonido (pájaros, cintas que ondean, chispas, una puerta que golpea) y usar enemigos, compañeros, salud, munición o coleccionables como migas de pan. En la misma mesa se recupera el concepto de parque temático del *weenie*: un objeto grande y distintivo visible desde lejos que tira del jugador y le sirve de brújula. Fuente: https://www.gamedeveloper.com/design/gdc-2018-level-design-workshop-an-expert-roundtable-q-a

**Traducción a ocultación:** esconder no es lo contrario de guiar. Es guiar *un nivel por debajo*: el camino principal se guía con señales fuertes; el escondite se guía con señales débiles, parciales o que solo se activan de cerca. Si el escondite no tiene ninguna señal, no es difícil: es invisible. Si tiene la misma señal fuerte que el objetivo principal, no es escondite: es otro objetivo.

#### 1.2. Cinco principios que se repiten en los juegos estudiados

1. **Enseñar → variar → combinar → examinar (escalado clásico).** La primera aparición de un tipo de escondite es segura y evidente; después se repite con un coste nuevo; al final se combinan dos costes. Es el mismo patrón con el que Subnautica pide 2 fragmentos para el Seaglide en las zonas iniciales seguras y 9 escaneos en total (3+3+3: casco, motor y puente) para el Cyclops, repartidos por biomas peligrosos y pecios lejanos. Fuente (wiki comunitaria): https://subnautica.fandom.com/wiki/Fragments_(Subnautica)
2. **El valor determina el coste, no al revés.** En Hollow Knight, 4 fragmentos de máscara = 1 máscara extra y hay 16; 3 fragmentos de vasija = 1 vasija extra y hay 9. Los primeros se compran baratos en la tienda de Sly (150 geo el primer fragmento de máscara) y los últimos exigen jefes opcionales, rescates acumulados (el Padre Larva da uno al rescatar 5 larvas), habilidades tardías o entregas frágiles sin poder descansar. Fuentes: https://expertgamereviews.com/hollow-knight-mask-shards-vessel-fragments-guide/ y listado en https://listium.com/@Topher/52380/hollow-knight/88/charms
3. **Una pieza por “pregunta de diseño”, no una por metro cuadrado.** Cada escondite debe plantear una pregunta distinta: ¿te atreves a hacer ruido abriendo cajones?, ¿gastas la llave?, ¿vuelves aquí con la herramienta nueva?, ¿cruzas la zona del enemigo? Si la pregunta es siempre “¿miraste a la derecha?”, el sistema colapsa.
4. **Colocación fija para lo importante, aleatoriedad solo para lo fungible.** Las piezas de armas y objetos clave de RE2 Remake, The Last of Us, Prey, Dead Space 3 y Metro Exodus están en sitios fijos y aprendibles —eso permite pistas, speedruns, segundas partidas y diseño fino del riesgo—. La aleatoriedad aparece en recursos genéricos (botín de enemigos, materiales de Control, botín del Scavenger Bot) o en códigos concretos (en Prey algunos códigos cambian por partida, según la guía de Shacknews del plan de Neuromods: https://www.shacknews.com/article/99902/prey-how-to-find-the-neuromod-fabrication-plans). Regla práctica: **fijo = pieza única; aleatorio = consumible.**
5. **El escondite debe ser re-visitable en la cabeza.** El jugador debe poder formar la frase “eso estaba en el taller, detrás de…”. Por eso funcionan los lugares con identidad (taller, armería, cadáver con nombre, pecio) y fracasan los “en una esquina cualquiera”.

#### 1.3. Cómo escala la dificultad: primera pieza vs. últimas

| Fase | Qué aprende el jugador | Coste típico | Ejemplo verificable |
|---|---|---|---|
| Pieza 1 (tutorial) | “Existen piezas; así brillan/suenan; así se registra” | Ninguno; en el camino, sin peligro | Manual de entrenamiento nº 1 de The Last of Us está sobre la barra del refugio de Bill, en la primera sala del capítulo. Fuente: https://thelastofus.fandom.com/wiki/Training_manual |
| Piezas 2–3 | “Hay que desviarse y registrar contenedores” | Rodeo corto, abrir cajones/casilleros, inventario | Piezas (parts) de TLOU en cajones, armarios y casilleros; 460 de las partes totales están tras puertas de shiv y 200 en cajas fuertes: el juego ya está cobrando un recurso por abrir. Fuente: https://thelastofus.fandom.com/wiki/Part |
| Piezas medias | “Algunas exigen una llave, un código o volver después” | Cerradura, código en nota, herramienta previa | En RE2, el cargador de alta capacidad de la Matilda está en el escritorio de Leon en la Oficina Oeste, tras dos candados de letras (NED / MRG) cuyas iniciales salen de las placas de los compañeros. Fuente: https://gamewith.net/residentevil2/article/show/3502 |
| Piezas tardías | “Hay que cruzar peligro o resolver una cadena” | Enemigo custodio, zona tóxica/oscuridad, cadena de 3–4 pasos, backtracking entre zonas | El plan de fabricación de Neuromods de Prey exige, en cadena: conseguir la Huntress Boltcaster, hallar el código de los Volunteer Quarters, volver a la División de Neuromods, subir con GLOO por el hueco del ascensor, atravesar un conducto, romper un cristal, disparar con la Boltcaster al interruptor de anulación manual dentro de la oficina cerrada de Graves. Fuente: https://www.shacknews.com/article/99902/prey-how-to-find-the-neuromod-fabrication-plans |
| Pieza final | “Examen: combina dos costes ya aprendidos” | Riesgo + acertijo, o riesgo + regreso | En RE2, la mira de punto rojo / cargador oculto solo aparece tras encontrar el carrete “Hiding Place” en las alcantarillas, volver a la comisaría, revelar la foto en el cuarto oscuro y reconocer el cajón del despacho de Wesker en la oficina S.T.A.R.S. Fuente: https://www.polygon.com/resident-evil-2-remake-guide/2019/1/26/18198549/re2-film-hiding-place-locations-police-station-darkroom-press-room-stars-office |

**Error de escalado a evitar:** subir la dificultad *oscureciendo la señal* (menos brillo, píxel más pequeño) en vez de *subiendo el coste* (más riesgo, más pasos, más decisión). Lo primero genera *pixel hunting*; lo segundo genera tensión, que es lo que busca un juego de terror y sigilo.

---

### 2. CÓMO ESCONDEN: técnicas concretas

#### 2.1. Señales visuales

- **Brillo/destello intermitente, no faro permanente.** La norma profesional es un destello breve y periódico o un brillo que solo aparece a corta distancia / con la herramienta adecuada. En Subnautica, con el escáner en la mano, los fragmentos sin escanear brillan débilmente en azul y el escáner muestra puntos amarillos de objetos sin escanear cercanos (descrito para el escáner en la wiki de Subnautica 2, que hereda el sistema; para el primer juego, la wiki confirma el icono de aviso cuando llevas algo escaneable cerca sin el escáner equipado). Fuentes: https://subnautica2.guide/wikis/scanner y https://subnautica.fandom.com/wiki/Scanner_(Subnautica)
- **Luz como imán y como delator.** Una lámpara práctica sobre el banco donde está la pieza, una rendija de luz bajo una puerta, una zona iluminada en un nivel oscuro. Es la técnica de Shaver/Unity citada en §1.1. En terror funciona al revés también: la pieza en el *único* sitio oscuro obliga a elegir entre linterna (te delata) y oscuridad (no ves).
- **Color reservado.** Un único color/material para “pieza de arma” (p. ej., latón aceitado, cinta amarilla de armero) que no se usa en decoración. Si el mismo brillo se usa para munición, hierbas y piezas, el jugador deja de creer en la señal.
- **Líneas de visión y encuadre:** ver la pieza a través de una ventana, una reja o desde una pasarela *antes* de poder llegar. El deseo se crea con la vista; el camino se busca después (ver §2.6).
- **Anomalía en el patrón:** un cajón entreabierto entre diez cerrados, papeles desparramados que llevan a Cornifer en Hollow Knight, un mueble desplazado. La guía de Kotaku sobre Hollow Knight lo resume: si oyes un enemigo donde no lo ves, probablemente hay una pared rompible cerca; las señales son anomalías sonoras y visuales, no carteles. Fuente: https://kotaku.com/tips-for-playing-hollow-knight-1827243656

#### 2.2. Señales sonoras (clave en sigilo: oír también te expone)

- **Ping de proximidad creciente — Dead Space 3:** los escondites de recursos emiten un ping audible; el Scavenger Bot tiene radar/brújula con flechas que indican si el punto está en tu planta, arriba o abajo, y su pantalla pulsa y suena al acercarte. Es un “caliente/frío” sonoro + verticalidad resuelta. Fuente: manual del juego reproducido en https://archive.org/stream/manualsbase-id-544128/544128_djvu.txt y guía en https://steamcommunity.com/sharedfiles/filedetails/?id=2431213320
- **Rascado nocturno — Zelda: Ocarina of Time:** las Gold Skulltulas se localizan por su “distinctive scraping sound”, solo aparecen en superficie de noche, y la recompensa de las 20 primeras, la Stone of Agony, vibra cerca de secretos (en 3DS, la Shard of Agony tintinea y se muestra en pantalla). Fuentes (Zelda Wiki): https://zeldawiki.wiki/w/index.php?title=Gold_Skulltula&oldid=667563 y https://en.wikibooks.org/wiki/The_Legend_of_Zelda:_Ocarina_of_Time/Gold_Skulltulas
- **Llanto y tarareo — Hollow Knight:** las larvas (Grubs) lloran pidiendo ayuda desde dentro de frascos, a veces tras paredes rompibles; Cornifer, el cartógrafo de cada zona, se encuentra siguiendo su tarareo y el rastro de papeles. Fuente: https://kotaku.com/tips-for-playing-hollow-knight-1827243656
- **Clic de prismáticos — Metro Exodus:** al barrer el paisaje con los prismáticos, un lugar de interés hace un clic; si mantienes y haces zoom, un zumbido lo marca en el mapa con un “?”. Fuente: https://www.gamesradar.com/metro-exodus-map-location-guide
- **Aplicación al sigilo:** el sonido de proximidad debe ser *diegetico y arriesgado de seguir*: para escucharlo hay que bajar la guardia, acercarse o quedarse quieto. Nunca un pitido de interfaz constante: destruye el terror y se convierte en radar.

#### 2.3. Contenedores buscables (gavetas, casilleros, cajas)

- **The Last of Us es el modelo:** las *parts* (tornillos/tuercas, en cantidades 1/5/10/25/50) están en cajones de cocina, escritorios, casilleros, armarios y estanterías, con valores mayores en cajas fuertes y tras puertas de shiv. El acto de buscar es lento y expone; abrir un cajón equivocado “cuesta” tiempo y atención, no vida —por eso funciona—. Fuente: https://thelastofus.fandom.com/wiki/Part
- **Resident Evil 2 Remake:** casilleros con candado de letras (CAP, DCM, SZF), taquillas de la Sala de Depósitos que exigen recuperar las dos teclas que faltan en el teclado, cajas fuertes de ruleta y cajas fuertes portátiles cuyo patrón es aleatorio por partida y se resuelve por memoria/error. Fuentes: https://www.gamespot.com/articles/resident-evil-2-walkthrough-safe-codes-locker-comb/1100-6464555/ y https://gamewith.net/residentevil2/article/show/3502
- **Regla de densidad:** si hay contenedores buscables, *la mayoría deben contener algo menor* (munición, recurso, nada con sonido de “vacío” distinto). Si solo el contenedor “bueno” se puede abrir, el jugador lo detecta por la interfaz, no por exploración: trivialidad por *affordance* filtrada.

#### 2.4. Tras cerraduras y objetivos secundarios

- **Cadena llave→pieza:** en RE2, la culata de la Matilda está en el maletero de un coche patrulla en el garaje, y la llave de ese coche está en una caja amarilla en el campo de tiro; el cañón largo de la Lightning Hawk está en una vitrina especial que se abre con la insignia S.T.A.R.S. usada como USB, insignia que a su vez sale de una caja joyero tras resolver la estatua del cetro. Fuente: https://gamewith.net/residentevil2/article/show/3502
- **Puertas de recurso consumible:** las *shiv doors* de TLOU gastan una daga artesanal (recurso escaso y también arma de sigilo) y concentran el mejor botín: es una apuesta, no una cerradura decorativa. Detrás de una de ellas, en el edificio de ciencias de la Universidad, están las Herramientas nivel 4, un manual y 50 partes. Fuente: https://gamefaqs.gamespot.com/ps3/652686-the-last-of-us/faqs/67221?page=2
- **Objetivo secundario que “paga” la pieza:** en Metro Exodus, rescatar a los prisioneros de un campamento bandido da la llave de la sala donde están las gafas de visión nocturna, además de las bolsas de munición en el mismo campamento. Fuente: https://www.gamesradar.com/metro-exodus-map-location-guide

#### 2.5. Custodiadas por enemigos o en zonas de peligro

- **Riesgo alto = recompensa alta, y marcado como tal:** en el mapa de Metro Exodus, el icono de calavera roja no significa solo “enemigos”, significa “enemigos y, sobre todo, equipo que saquear”. El jugador *elige* el riesgo sabiendo que hay pago. Fuente: https://www.gamesradar.com/metro-exodus-map-location-guide
- **En Prey**, los planes de fabricación valiosos están en despachos con Mimics, zonas con Fantasmas o tras cadáveres en rutas de objetivos opcionales como “The Blackbox Lab” (planes de la Q-Beam). Fuente: https://www.polygon.com/prey-guide-walkthrough/2017/5/11/15617894/fabrication-plans-locations-weapons-ammo-q-cell-shotgun-9mm-gloo-batteries-shotgun-pistol-gun-medkit
- **En Hollow Knight**, un fragmento de máscara es recompensa del jefe opcional Brooding Mawlek, tras una pared agrietada en el extremo oeste de Forgotten Crossroads, “genuinamente duro con la aguijón base” según la guía de la zona: el juego te deja volver más fuerte. Fuente: https://hollowknightinteractivemap.com/areas/forgotten-crossroads
- **En sigilo**, la custodia ideal no es un jefe: es una *patrulla con ruta legible* y suelo ruidoso alrededor de la pieza. El coste es esperar, observar y decidir; no disparar.

#### 2.6. Ver antes de alcanzar: backtracking y “promesas”

- **Prey / Talos I** es un espacio continuo e interconectado: se vuelve a zonas ya visitadas, pero las habilidades nuevas abren partes antes inaccesibles, y el exterior en gravedad cero crea atajos entre sectores. La GLOO Cannon permite fabricar escaleras de espuma y llegar a sitios “antes de tiempo”. Fuente (resumen con citas a Colantonio/Bare): https://en.wikipedia.org/wiki/Prey_(2017_video_game)
- **Control:** la mayoría de sus localizaciones ocultas exigen Levitate, que se obtiene a mitad de la historia (capítulo 6, según GameFAQs): el juego siembra techos, cornisas y agujeros en el techo desde el principio para cobrarlos después. Fuente: https://gamefaqs.gamespot.com/pc/241193-control/faqs/78194/hidden-locations
- **Zelda:** piezas de corazón visibles en tejados, cornisas o islas que solo se alcanzan con Hookshot/Longshot, Cucco para planear, bombas en paredes agrietadas o volviendo de adulto; en *Link's Awakening* las 32 piezas exigen, entre todo el set, espada, pluma, brazalete, botas, bombas, aletas y gancho. Fuente: https://zeldacentral.com/games/links-awakening-remake/heart-piece-locations/
- **Regla:** toda pieza vista-y-no-alcanzada debe quedar *anotable* (mapa, diario o marca mental fuerte: “la del tejado de la comisaría”). Si no, la promesa se olvida y al volver no hay recompensa emocional.

#### 2.7. Verticalidad y líneas de visión

- Mirar **arriba** es el escondite más barato y más eficaz en primera/tercera persona: cornisas, vigas, altillos, agujeros en el techo. Control lo explota sistemáticamente (p. ej., desde el punto de control de Logistics, mirar arriba, atravesar el agujero del techo y entrar en una oficina oculta con contenedores). Fuente: https://questcompendium.com/guides/control-ultimate-edition/items/
- El radar del Scavenger Bot de Dead Space 3 resuelve la verticalidad con flechas △/▽: si tu pista sonora no distingue planta, el jugador dará vueltas en el piso equivocado y lo llamará injusto. Fuente: https://en.namu.wiki/w/%EC%8A%A4%EC%BA%90%EB%B9%88%EC%A0%80%20%EB%B4%87
- **Líneas de visión en sigilo:** coloca la pieza donde el jugador la ve *desde su escondite* (detrás de cobertura, al final del cono visual de un enemigo). La pieza premia la posición paciente, no el sprint.

#### 2.8. Camuflaje con el entorno

- Camuflar no es hacer invisible: es hacer que la pieza **pertenezca** al lugar y se distinga solo por un detalle: la pieza de arma entre herramientas reales en un taller, el plan entre papeles en un despacho (Prey pone planes sobre escritorios, en cadáveres y en ordenadores, mimetizados con el papeleo de la estación), el fragmento de Subnautica entre los restos de un pecio —son, literalmente, restos del objeto roto—.
- En Dead Rising 2, las recetas (Combo Cards) se camuflan como cultura del mundo: se obtienen examinando pósteres de películas repartidos por Fortune City (p. ej., el póster de *Revenginator 7* en el Food Court da el Blambow: arco + dinamita). Fuente: https://deadrising.fandom.com/wiki/Combo_Cards
- **Límite:** camuflaje sin ninguna anomalía = pixel hunting. Siempre debe quedar *un* hilo del que tirar: forma reconocible de la pieza, brillo al acercarse, sonido, o contexto (“aquí reparaban armas”).

#### 2.9. Aleatoriedad vs. colocación fija

- **Fija:** piezas únicas, objetos clave, mejoras de arma (RE2, TLOU, Metro, Prey, Zelda, Hollow Knight). Permite pistas documentales exactas y balance de riesgo.
- **Aleatoria / por botín:** materiales y consumibles (Control: el material de un cofre/enemigo es aleatorio dentro de la familia de la zona; Dead Space 3: recursos de cadáveres y del Scavenger Bot). Fuente Control: https://chiquichiquis.netlify.app/post/3vhb279/
- **Aleatoria controlada (híbrido Subnautica):** los fragmentos aparecen en pecios y biomas definidos por tipo, en número *superior* al necesario; la posición exacta varía lo bastante para obligar a explorar la zona, pero la zona y el tipo de pecio son una pista fiable. Es el mejor modelo para un nivel de terror rejugable: **zona fija, rincón variable entre 2–3 posiciones authored.**

---

### 3. DÓNDE ESCONDEN: patrones de ubicación

1. **Fuera del camino principal, pero a la vista de él.** Desvíos cortos en bucle que devuelven al camino (no callejones sin salida largos). El jugador debe *notar* el desvío: una puerta lateral iluminada, un rastro de migas, un sonido.
2. **Zonas opcionales enteras.** Pecios y bases Degasi en Subnautica; salas opcionales y misiones secundarias en Prey y Dead Space 3 (las misiones secundarias “esconden secretos y salas ricas en recursos”, ideales para soltar el Scavenger Bot, según la guía completa de DS3: https://game.lhg100.com/Article/gameguides/D/201512/12592.html); campamentos bandidos en Metro.
3. **Alto riesgo / alta recompensa, señalizado.** Icono de calavera en Metro; Dunes/Mountains/Crash Zone (con Reapers) para fragmentos del Cyclops/Prawn en Subnautica. Fuente fragmentos: https://subnautica.fandom.com/wiki/Fragments_(Subnautica)
4. **Recompensa de acertijo.** La caja fuerte del hotel de Pittsburgh en TLOU guarda un manual y su código está en la *Note to Staff* que hay que encontrar antes: acertijo documental en dos pasos. Fuente: https://thelastofus.fandom.com/wiki/Training_manual
5. **Recompensa de exploración vertical / de habilidad.** Tejados de Kakariko (Zelda), cornisas con Levitate (Control), plataformas con Mantis Claw / Monarch Wings (Hollow Knight).
6. **En rutas de regreso (backtracking con contexto cambiado).** RE2 te hace volver a la comisaría desde las alcantarillas con la manivela en T, con amenazas nuevas, a cobrar los escondites de la foto; Prey y Hollow Knight reabren atajos para que el regreso sea corto y distinto. **Regla: el regreso debe tener un atajo recién abierto o un peligro nuevo; repetir el mismo pasillo vacío es relleno.**
7. **Repartidas por zonas — ¿una por zona?** Es el patrón dominante y recomendable:
   - Subnautica: cada bioma/pecio “posee” ciertos fragmentos; no puedes completar el Seamoth sin salir de Safe Shallows.
   - Metro Exodus: cada región (Volga, Caspio, Taiga) tiene su set de mejoras de traje/armas.
   - Hollow Knight / Zelda: cada área aporta 1–3 fragmentos/piezas; el mapa por zonas permite saber dónde te falta algo.
   - Control: los materiales son *de sector* (House Memory en Executive, Ritual Impulse en Maintenance, Entropic Echo en Containment…), lo que obliga a cazar en cada sector. Fuente: https://Gamefaqs.gamespot.com/ps4/241157-control/faqs/78194/items
   - **Para tu pistola:** sí, una pieza por zona/subzona, y que el registro lo diga (“Zona: taller — 1/1 · Zona: cisternas — 0/1”). Eso convierte un nivel en 5 búsquedas acotadas en vez de una angustia global.
8. **Cerca de narrativa ambiental (el lugar cuenta por qué está ahí):**
   - Cadáveres con nombre e historia: en Prey, planes y códigos están en cadáveres identificables de la tripulación; la guía de Polygon lista planes “en un cadáver junto al ascensor del Arboretum” (pilas del Disruptor) o flotando en el G.U.T.S. (carga EMP). Fuente: https://www.polygon.com/prey-guide-walkthrough/2017/5/11/15617894/fabrication-plans-locations-weapons-ammo-q-cell-shotgun-9mm-gloo-batteries-shotgun-pistol-gun-medkit
   - Talleres y bancos de trabajo: en TLOU las herramientas de nivel están junto a bancos o en salas de mantenimiento; en Dead Space 3 y Metro, el banco es donde la pieza *cobra sentido*, así que las piezas tienden a estar en el radio de exploración de un banco o en la ruta hacia el siguiente.
   - Armerías y lugares “de armas”: el cañón largo de la W-870 de RE2 está, simplemente, en una estantería de la armería de Kendo: el lugar más lógico del mundo, y por eso memorable. Fuente: https://gamewith.net/residentevil2/article/show/3502
   - En Dying Light, los planos están en cajas de herramientas amarillas, tejados, camiones y como recompensa de misiones de protección/secundarias: el contenedor y el contexto anuncian “aquí hay oficio”. Fuente: https://www.thegamer.com/dying-light-blueprint-location-guide/

---

### 4. SISTEMAS ANTI-FRUSTRACIÓN

#### 4.1. Registro / lista de encontradas y faltantes

- **Subnautica:** al escanear el primer fragmento de algo, el plano aparece en el PDA/menú con la barra segmentada: sabes que existe, cuántos llevas y cuántos faltan, sin saber dónde están los demás. Es el equilibrio perfecto entre información y misterio. Fuente: https://subnautica.fandom.com/wiki/Scanner_(Subnautica)
- **Zelda / Hollow Knight:** contadores por colección (tokens, larvas rescatadas, fragmentos 4→1) y recompensas por hitos (a las 10/20/30… Skulltulas, la familia te paga; el Padre Larva paga por tramos). El hito intermedio evita la sensación de “todo o nada”.
- **Dead Rising 2:** la lista de Combo Cards / Scratch Cards registra qué armas combinadas conoces y cuáles has improvisado; incluso sin carta puedes crear el arma por prueba y error y te queda una *scratch card* (versión inferior, sin ataque pesado ni bonus de PP): **el fracaso parcial también registra progreso.** Fuente: https://deadrising.fandom.com/wiki/Combo_Cards

#### 4.2. Mapa que recuerda por ti

- **RE2 Remake es el estándar de oro:** las habitaciones con algo por recoger o resolver se tiñen de **rojo** (“currently searching”) y pasan a **azul** cuando están limpias; el mapa anota los objetos que viste pero dejaste por falta de inventario, las cerraduras y los acertijos pendientes. Fuentes: https://www.pcgamesn.com/resident-evil-2/resident-evil-2-remake-capcom-map y https://www.gamespot.com/gallery/resident-evil-2-remake-guide-11-essential-tips-to/2900-2524/
- **Zelda OoT:** un icono de Gold Skulltula aparece junto al nombre de la zona en el mapa cuando has limpiado esa zona: información *por zona*, no punto exacto. Fuente: https://zeldawiki.wiki/w/index.php?title=Gold_Skulltula&oldid=667563
- **Hollow Knight:** el mapa se compra por zona a Cornifer, la pluma (Quill) permite que el mapa se dibuje al descansar y la brújula (Wayward Compass) muestra tu posición —todo comprado, todo diegético—. Si pierdes a Cornifer en una zona, su mujer Iselda vende ese mapa en Dirtmouth: recuperación incorporada. Fuente: https://kotaku.com/tips-for-playing-hollow-knight-1827243656

#### 4.3. Pistas parciales (documentos, fotos, prismáticos)

- **Foto-pista de RE2** (“Hiding Place”): sin la foto, los cajones ni siquiera muestran interacción; con la foto, sabes la habitación y el mueble, pero debes reconocerlos. Es ayuda *ganada dentro del mundo*, no un marcador. Fuente: https://www.polygon.com/resident-evil-2-remake-guide/2019/1/26/18198549/re2-film-hiding-place-locations-police-station-darkroom-press-room-stars-office
- **Prismáticos de Metro Exodus:** convierten la exploración en marcar “?” en el mapa: sabes que *hay algo* en ese edificio, no qué ni en qué piso. Fuente: https://www.gamesradar.com/metro-exodus-map-location-guide
- **Detector tardío como recompensa:** Scanner Room de Subnautica (radio base 300 m, puede buscar específicamente “Fragments” de planos no desbloqueados, y con el HUD Chip ves los círculos en el mundo), Metal Detector de Metro (pita cerca de chatarra/recursos), Stone of Agony de Zelda. Patrón: **el detector se gana a mitad de juego**, cuando el jugador ya aprendió a buscar a mano; no sustituye el aprendizaje, rescata el final. Fuentes: https://subnautica.fandom.com/wiki/Scanner_Room_(Subnautica) y https://gameranx.com/features/id/170420/article/metro-exodus-where-to-find-all-suit-upgrades-locations-guide/

#### 4.4. Pistas auditivas al acercarse

Ver §2.2: ping del Scavenger Bot, rascado de Skulltula, llanto de larva, tarareo de Cornifer. Condición: la pista debe tener **gradiente** (más fuerte/frecuente al acercarte, y con indicación vertical si el nivel es 3D). Un sonido que solo dice “hay algo en esta sala de 40 m” sin gradiente frustra más que ayuda.

#### 4.5. Nunca perdible para siempre + duplicados útiles

- **Duplicados que se convierten en recurso — Subnautica:** escanear un fragmento cuyo plano ya tienes lo convierte automáticamente en **2 piezas de titanio** en tu inventario. Nunca hay un “escaneo inútil”. Fuente: https://subnautica.fandom.com/wiki/Fragments_(Subnautica)
- **Excedente deliberado:** hay más fragmentos colocados que los necesarios para cada plano, así que perderte unos no bloquea el plano. Misma lógica en Prey: existen múltiples copias de muchos planes de fabricación (Polygon aclara que lista solo la primera y más accesible de cada uno). Fuente: https://www.polygon.com/prey-guide-walkthrough/2017/5/11/15617894/fabrication-plans-locations-weapons-ammo-q-cell-shotgun-9mm-gloo-batteries-shotgun-pistol-gun-medkit
- **Lo obligatorio no se pone en zonas de un solo paso.** La crítica de diseño a los coleccionables permanentemente perdibles (*missables*) —que obligan a cargar partida o reiniciar— está formulada en Game Developer: son una fuente desproporcionada de frustración, y las soluciones habituales son permitir volver, o que una tienda/local especial venda después lo que perdiste, o que en las zonas sin retorno solo haya objetos obtenibles en otro sitio. Fuentes: https://www.gamedeveloper.com/design/miss-able-collectibles-i-want-it-but-not-so-bad-i-ll-start-the-game-over-again y (marco secundario) https://tvtropes.org/pmwiki/pmwiki.php/Main/PermanentlyMissableContent
- **Advertencia con contraejemplo real:** en el DLC *Sam's Story* de Metro Exodus, las mejoras de traje están en un único sitio y “si las pierdes, se han ido para siempre”, según Gameranx —funciona como contenido opcional para completistas, sería inaceptable para la pieza obligatoria de una pistola de historia—. Fuente: https://gameranx.com/features/id/192502/article/metro-exodus-sams-story-dlc-all-suit-upgrades-locations-customization-guide/
- **Progreso que exige segunda partida, declarado:** mejorar todo en TLOU cuesta 2.510 partes y en una partida hay 1.620: el juego lo asume como sistema de New Game+, no como trampa. Si tu pistola necesita todas las piezas en una sola pasada, no uses este modelo. Fuente: https://thelastofus.fandom.com/wiki/Part

#### 4.6. Ayuda tras cierto tiempo / esfuerzo (patrón recomendado, con precedentes parciales)

Ninguno de los juegos clásicos estudiados regala la posición exacta por temporizador; lo que hacen es **escalonar la ayuda en capas que el jugador desbloquea**: mapa por zonas (RE2/Zelda) → pista documental (foto/nota) → detector (Scanner Room, Metal Detector, Stone of Agony) → excedente de copias. Para tu juego, la traducción segura es:

1. Al entrar en una zona: el registro dice si allí hay una pieza (sin decir la sala).
2. Tras explorar el ~70 % de la zona o tras X minutos: un NPC, nota o el propio diario añade la sala (“se oyeron herramientas en el taller este”).
3. Solo para la pieza obligatoria atascada: tras mucho tiempo, activa el destello/sonido de proximidad a mayor distancia. Nunca un marcador exacto permanente: rompe el terror y enseña a esperar ayuda en vez de buscar.

---

### 5. EJEMPLOS POR JUEGO

> Lectura de la tabla y las fichas: **qué se esconde · cómo se encuentra · dificultad · señal que recibe el jugador.**

| Juego | Qué se esconde | Cómo se encuentra | Dificultad | Señal principal |
|---|---|---|---|---|
| **Subnautica** | Fragmentos de planos (herramientas, vehículos, módulos) | Escanear 1–4 fragmentos (Cyclops: 9 en 3 subplanos) en pecios, biomas y bases | Baja al inicio (Safe Shallows), alta en Crash Zone/Dunes | Brillo azul con escáner, barra segmentada en PDA, Scanner Room + HUD Chip tardíos |
| **Resident Evil 2 Remake** | Piezas personalizadas de armas + objetos clave | Cajas fuertes, candados de letras, maletero con llave, vitrina con insignia, foto-pista | Media, en cadena de llaves | Mapa rojo/azul, notas con códigos, foto “Hiding Place” |
| **Dead Space 3** | Partes de arma: frame, tool, tip, attachment, circuits + recursos | Encontrar partes fijas en el mundo o fabricarlas con recursos en el banco; bots buscan recursos | Media; el coste es recurso/tiempo | Ping + radar del Scavenger Bot con flechas verticales |
| **The Last of Us** | Parts (moneda de mejora), herramientas por nivel, 12 manuales | Registrar cajones/casilleros; safes con código en nota; shiv doors | Media-alta por escasez y coste de abrir | Contexto buscable consistente; sin radar: memoria y registro de capítulos |
| **Dead Rising 2** | Combo Cards (recetas de armas combinadas) | Subir de nivel, rescatar, matar psicópatas, examinar pósteres; o improvisar y obtener Scratch Card | Variable; la receta, no el objeto, es el tesoro | Pósteres del mundo, lista de cartas |
| **Prey (2017)** | Planes de fabricación (armas, munición, Neuromods) | Despachos cerrados, cadáveres, ordenadores, zonas opcionales; múltiples copias | Alta en cadenas (plan de Neuromods) | Narrativa ambiental, códigos en e-mails/notas, múltiples rutas (GLOO, hackeo, Mimic) |
| **Control** | Formas de la Service Weapon (se construyen), mods, 20+ localizaciones ocultas | Construir formas en puntos de control con Source + materiales por sector; ocultas tras Levitate | Media; las ocultas, alta sin Levitate | Materiales ligados a sector; agujeros en techos/cornisas como promesa |
| **Zelda (OoT / serie)** | Piezas de corazón (4 = 1 corazón), Gold Skulltulas (100) | Minijuegos, tiendas, cuevas, paredes con bombas, tejados, volver de adulto / con Hookshot | De regalada (comprar) a muy alta | Rascado sonoro, icono de zona limpia en mapa, Stone of Agony |
| **Hollow Knight** | Mask Shards (16; 4=1), Vessel Fragments (9; 3=1), Pale Ore, amuletos | Comprar, jefes opcionales, rescates de larvas, exploración con habilidades nuevas | Escalada: tienda → exploración → jefe/entrega frágil | Llanto de larvas, tarareo de Cornifer, grietas en paredes |
| **Dying Light** | Planos (blueprints) de mods/armas | Cajas de herramientas, tejados, interiores, recompensas de misión y tiendas | Media; mucho es ruta parkour | Contenedor amarillo reconocible, mapa de distritos |
| **Metro Exodus** | Mejoras de traje y de armas, gadgets (NVG, brújula, detector) | Explorar puntos “?” marcados con prismáticos; campamentos con calavera; safehouses con banco | Media-alta; única copia por mejora | Clic/zumbido de prismáticos, “?” en mapa, pitido del Metal Detector |

#### 5.1. Subnautica — el modelo “fragmentos + excedente + detector tardío”
Qué: fragmentos rotos de la propia tecnología. Cómo: escanear con el Scanner; el número varía por plano (2 para Battery Charger, Beacon, Seaglide…; 3 para Laser Cutter, Seamoth, Scanner Room…; 4 para Prawn Suit en la Aurora/pecio; Cyclops = 3 subplanos × 3). Dónde: dentro y alrededor de pecios, esparcidos por biomas y en las bases Degasi. Señal: icono de escáner cuando estás cerca, brillo con el escáner equipado, y progreso segmentado en el PDA. Anti-frustración: sobran fragmentos y el duplicado se convierte en 2× titanio; la Scanner Room (ella misma cuesta 3 fragmentos) puede buscar fragmentos de planos no desbloqueados en 300 m y proyectarlos con el HUD Chip. Fuentes: https://subnautica.fandom.com/wiki/Fragments_(Subnautica) · https://subnautica.fandom.com/wiki/Scanner_(Subnautica) · https://subnautica.fandom.com/wiki/Scanner_Room_(Subnautica)

#### 5.2. Resident Evil 2 Remake (y la saga) — el modelo “cadena de cerraduras + mapa que recuerda”
Qué: *custom parts* que transforman el arma (culata de ráfaga de 3 para Matilda, cañón largo que sube capacidad de la W-870 a 8, freno de boca, cargadores extendidos, regulador del lanzallamas…). Cómo/dificultad — todo fijo y en cadena:
- Escritorio de Leon (Oficina Oeste): dos candados de letras, NED/MRG → cargador de alta capacidad / Speed Loader de Claire.
- Caja fuerte de la Sala de Espera (6-2-11) → freno de boca / cargador JMB Hp3.
- Maletero del coche patrulla (llave en el campo de tiro) → culata Matilda / pistola JMB Hp3 de Claire.
- Armería S.T.A.R.S. (insignia-USB) → Lightning Hawk / MQ 11; vitrina de las escaleras subterráneas (misma insignia, al volver de las alcantarillas) → cañón largo / supresor.
- Caja fuerte de Treatment Pool (código escrito en el lateral de la propia caja: 2-12-8) → culata de escopeta / armazón reforzado SLS 60.
- Armería de Kendo (en el camino, pero en una estantería: hay que mirar) → cañón largo W-870.
- Foto “Hiding Place” → mira de punto rojo / cargador MQ 11 en un cajón que *antes no era interactuable*.
Señal: documentos con códigos, el mapa rojo/azul y las anotaciones de objetos dejados. Otros RE heredan la lógica: cajas fuertes y candados con la pista en otro documento, y objetos clave que al agotarse reciben una marca roja de “ya no sirve, descártalo”. Fuentes: https://gamewith.net/residentevil2/article/show/3502 · https://www.gamespot.com/gallery/resident-evil-2-remake-gun-parts-guide-heres-where/2900-2527/ · https://www.pcgamesn.com/resident-evil-2/resident-evil-2-remake-capcom-map · https://www.polygon.com/resident-evil-2-remake-guide/2019/1/26/18198549/re2-film-hiding-place-locations-police-station-darkroom-press-room-stars-office

#### 5.3. Dead Space 3 — el modelo “la pistola ES un conjunto de piezas”
Qué: un arma = *frame* (compacto/pesado, nº de ranuras) + *tool* superior (+ inferior opcional) + *tip* por tool + *attachments* + *circuits* (daño/recarga/cargador/cadencia). Cómo: las partes son coleccionables en lugares fijos del mundo *y* fabricables con 5 recursos (chatarra, semiconductores, gel somático, transductores, tungsteno) en el banco; hallar una parte desbloquea poder fabricar más copias con recursos. Recursos: en casilleros, contenedores rompibles, cadáveres y —clave— con hasta 3 Scavenger Bots que tardan 10 min y vuelven solos al banco. Señal: el bot y los *hotspots* usan ping audible + radar con dirección y planta. Dificultad: media; el diseño traslada la dificultad de “encontrar el píxel” a “gestionar recursos y decidir qué construir”. Fuentes: https://primagames.com/eguides/dead-space-3-with-interactive-map-eguide/essentials/tools-of-the-trade/tools-of-the-trade · https://www.trueachievements.com/walkthroughfull.aspx?walkthroughid=1006 · https://archive.org/stream/manualsbase-id-544128/544128_djvu.txt
**Lección directa para tu pistola artesanal:** DS3 demuestra que “armar un arma por piezas” funciona si cada pieza tiene una *función legible* en el resultado (el frame decide tamaño, el tool qué dispara, el tip cómo sale). Tu jugador debe poder mirar la pieza y anticipar qué cambiará al montarla.

#### 5.4. The Last of Us — el modelo “buscar es el gameplay”
Qué: *parts* como moneda de mejora en el banco (cada mejora exige además un nivel de Herramientas: 0–5), 12 manuales de entrenamiento que mejoran fabricación (duración de shivs, botiquines +33 %, radio de molotov ×1,5…). Cómo: registrarlo todo —cajones, armarios, casilleros, estanterías—; los montones grandes están en cajas fuertes (código en una nota previa) y tras shiv doors (460 partes) que gastan un recurso de sigilo. Dificultad: no es difícil *ver* las partes; es costoso *llegar, abrir y cargar* con enemigos cerca. Señal: consistencia total del mundo buscable + brillo discreto de los objetos; sin mapa de botín ni detector: la anti-frustración es que el botín menor está en todas partes y perderse un manual no bloquea el juego. Fuentes: https://thelastofus.fandom.com/wiki/Part · https://thelastofus.fandom.com/wiki/Workbench · https://thelastofus.fandom.com/wiki/Training_manual

#### 5.5. Dead Rising (2 en detalle) — el modelo “la receta es el tesoro, improvisar también vale”
Qué: Combo Weapons hechas con 2 objetos en salas de mantenimiento. Cómo se aprende la receta: Combo Cards por subir de nivel (la mayoría), rescatar supervivientes, derrotar psicópatas o examinar pósteres del mundo; sin carta, puedes combinar por prueba y error y recibes una Scratch Card (receta registrada pero sin ataque pesado ni bonus de PP). Hay 50 cartas en DR2. En DR3/DR4 el sistema pasa a *blueprints* físicos repartidos por el mapa (p. ej., en DR4, enterrados tras estatuas —detectables con el modo Spectrum Analyzer de la cámara—, tras mostradores, en taquillas con llave). Señal: el mundo mismo (pósteres, cultura pop) y la experimentación premiada. Fuentes: https://deadrising.fandom.com/wiki/Combo_Cards · https://deadrisingwiki.fandom.com/wiki/Combo_Weapons · https://gameranx.com/features/id/84136/article/dead-rising-4-combo-weapons-blueprint-locations-guide/
**Lección:** si tu jugador puede *intuir* una pieza (“esto parece un percutor”) antes de que el juego se lo confirme, dale crédito parcial: que el diario la registre como “pieza sin identificar” en vez de ignorarla.

#### 5.6. Prey (2017) — el modelo “immersive sim: muchas puertas, ninguna obligatoria”
Qué: planes de fabricación para fabricar en Fabricators armas, munición, consumibles y Neuromods. Cómo: planes en escritorios de despachos, cadáveres con nombre, ordenadores, armerías y almacenes ocultos (el de la escopeta está en un almacén escondido al que se entra rompiendo desde el pasillo del ascensor del Arboretum); a menudo hay varias copias. El plan estrella, el de Neuromods, es una cadena de 6–7 pasos con herramientas y códigos (ver §1.3) y con *licencia limitada*: tras fabricar cierto número debes volver al ordenador de Graves a renovarla —el escondite sigue importando después de encontrado—. Dificultad: la más alta de esta lista, compensada porque casi cada cerradura admite 3–4 soluciones (código, hackeo, GLOO, vent, transformarse en objeto con Mimic Matter). Señal: e-mails, notas y narrativa ambiental; sin marcadores. Fuentes: https://www.polygon.com/prey-guide-walkthrough/2017/5/11/15617894/fabrication-plans-locations-weapons-ammo-q-cell-shotgun-9mm-gloo-batteries-shotgun-pistol-gun-medkit · https://www.shacknews.com/article/99902/prey-how-to-find-the-neuromod-fabrication-plans · https://en.wikipedia.org/wiki/Prey_(2017_video_game)

#### 5.7. Control — el modelo “construir formas + mirar arriba”
Qué: la Service Weapon no se encuentra por piezas: sus *formas* (Grip, Shatter, Spin, Pierce, Charge, Surge en AWE) se construyen en los puntos de control con Source + materiales, y cada mejora (2 por forma) abre una ranura de mod y exige materiales más raros; el material *Untapped Potential*, necesario para el nivel máximo, solo sale de jefes de misiones secundarias. Los materiales son propios de cada sector, lo que fuerza a cazar en toda la Oldest House. En paralelo, las localizaciones ocultas (20 en el juego base según PowerPyx; las guías con DLC/Ultimate listan hasta 34 —ver “Could not verify”—) dan 1 punto de habilidad cada una y casi todas exigen Levitate: son el “coleccionable de exploración vertical” puro. Señal: ninguna en el mapa; la señal es arquitectónica (cornisas, huecos en techos, cristal rompible). Fuentes: https://Gamefaqs.gamespot.com/ps4/241157-control/faqs/78194/items · https://www.powerpyx.com/control-all-hidden-locations-guide/ · https://gamefaqs.gamespot.com/pc/241193-control/faqs/78194/hidden-locations

#### 5.8. The Legend of Zelda — el modelo “4 fragmentos, mil verbos”
Qué: Piezas de Corazón (4 = 1 contenedor) y, en OoT, 100 Gold Skulltulas con recompensas por hitos. Cómo: *cada pieza pide un verbo distinto* —comprarla (200 rupias en la tienda de Mabe Village), ganar un minijuego de pesca o de grúa, mover cajas y arrastrarse a una sala oculta (Lon Lon Ranch), tocar una canción a un Skull Kid, bombardear una pared agrietada, planear con un Cucco a un tejado, volver de adulto con el Longshot—. Dificultad: de trivial a muy alta, pero siempre *legible*: ves la pieza o el lugar raro mucho antes de poder cobrarla. Señal: el rascado de las Skulltulas, el icono de zona completada en el mapa y la Stone/Shard of Agony como detector por hitos. Fuentes: https://zeldacentral.com/games/links-awakening-remake/heart-piece-locations/ · https://www.keengamer.com/articles/guides/zelda-ocarina-of-time-remake-all-36-heart-piece-locations/ · https://zeldawiki.wiki/w/index.php?title=Gold_Skulltula&oldid=667563

#### 5.9. Hollow Knight — el modelo “fragmentos + mapa comprado + oír el mundo”
Qué: 16 Mask Shards, 9 Vessel Fragments, 6 Pale Ore (para mejorar el aguijón en el banco del Herrero), amuletos y llaves. Cómo: comprar en tienda (con precios crecientes: 150/500/800/1.500 geo…), jefes opcionales, recompensas acumuladas del Padre Larva y de la Vidente (esencia), exploración tras paredes rompibles y con habilidades nuevas (Mantis Claw, Monarch Wings, Crystal Heart), y una entrega frágil contrarreloj sin bancos (la Flor Delicada) para el último fragmento. Dificultad: la curva más limpia de esta lista: nunca te pide una habilidad que no tengas *para progresar*, pero los fragmentos tardíos sí exigen casi todo el kit. Señal: sonido (llantos, tarareo, enemigos tras paredes), grietas, y mapas por zona comprados a Cornifer. Fuentes: https://expertgamereviews.com/hollow-knight-mask-shards-vessel-fragments-guide/ · https://guideworlds.com/guides/hollow-knight-crossroads-to-city-of-tears · https://kotaku.com/tips-for-playing-hollow-knight-1827243656

#### 5.10. Dying Light y Metro Exodus — planos por distrito / mejoras por región
- **Dying Light:** los planos se hallan en cajas de herramientas (a menudo amarillas), sobre camiones y tejados, dentro de casas seguras y como recompensa de misiones (proteger a un superviviente, completar *Witch Queen*, *Siblings*…); algunos se compran en tiendas al subir el nivel de superviviente, y uno oculto (SiCK Bomb) exige jugar a las damas en el tejado de la Torre. El parkour *es* la cerradura: llegar al tejado es el acertijo. Fuente: https://www.thegamer.com/dying-light-blueprint-location-guide/
- **Metro Exodus:** las mejoras de traje y los accesorios de armas están en copias únicas en zonas opcionales de cada región abierta; el flujo es prismáticos (clic → “?” en el mapa) → asaltar el punto (calavera = peligro + botín) → montar la mejora en el banco de la casa segura o del Aurora. El Metal Detector, una mejora en sí mismo, pita cerca de recursos: el detector también se esconde. Fuentes: https://www.gamesradar.com/metro-exodus-map-location-guide · https://gameranx.com/features/id/170420/article/metro-exodus-where-to-find-all-suit-upgrades-locations-guide/ · https://www.gamesradar.com/metro-exodus-tips/

---

### 6. ERRORES COMUNES

#### 6.1. Errores que lo hacen “estúpido” o trivial

1. **Brillo de faro:** destello grande, continuo y visible a 30 m, igual para todo el botín. El jugador ya no explora: sigue luces. *Corrección:* destello breve intermitente, solo a corta distancia o con la herramienta/modo adecuado (modelo escáner de Subnautica).
2. **Siempre en el camino principal y en orden:** si las piezas aparecen 1-2-3 siguiendo el pasillo, no hay búsqueda, hay recogida. *Corrección:* al menos la mitad fuera del camino, en bucles opcionales (ver §3.1).
3. **Sin riesgo ni coste:** pieza a plena luz, sin enemigos, sin ruido al cogerla, sin peso en inventario. En terror/sigilo, una pieza gratis *baja* la tensión en vez de premiar. *Corrección:* cada pieza cobra algo distinto (ruido, tiempo, rodeo, recurso, exposición).
4. **Sin relación con el mundo:** un cañón en una cocina sin historia, un muelle en un baño porque “faltaba un hueco”. El jugador lo nota y el mundo se vuelve decorado. *Corrección:* lógica de oficio y de dueño anterior (taller, cadáver, armería, escondite de contrabandista).
5. **Contenedor único interactuable:** si solo se abre *ese* cajón, la interfaz delata el escondite. *Corrección:* todos los cajones se abren; la mayoría dan botín menor (modelo TLOU).
6. **Señal que no se aprende nunca:** brillo distinto en cada zona, contenedores que cambian de aspecto sin motivo. *Corrección:* una gramática, siempre igual; la dificultad sube por coste, no por ambigüedad de la señal.
7. **Recompensa que no se nota:** montar la pieza no cambia nada visible/sonoro hasta tener el arma completa y el jugador no puede probar nada. *Corrección:* feedback parcial —el diario muestra el arma fantasma completándose, el banco permite “presentar” las piezas, cada pieza pesa/suena distinto en la mochila (modelo DS3: cada tipo de pieza tiene función legible).
8. **Piezas idénticas en escondites idénticos:** tres piezas seguidas “en un casillero” enseñan al jugador a abrir casilleros sin pensar. *Corrección:* un verbo por pieza (ver tabla del Summary).

#### 6.2. Errores opuestos que lo hacen frustrante

1. **Pixel hunting:** pieza pequeña, camuflada al 100 %, sin brillo, sin sonido, sin contexto. Es el fallo nº 1: la dificultad debe estar en *llegar y salir*, no en *ver un objeto de 4 píxeles*.
2. **Sin ninguna pista de zona:** ni registro, ni mapa por zonas, ni documento. El jugador no sabe si le falta buscar en este nivel o en otro planeta. *Corrección mínima:* registro “hay una pieza en esta zona” (modelo PDA de Subnautica / icono por zona de Zelda).
3. **Perdible para siempre (missable) siendo obligatoria:** pieza en una zona que se destruye o se cierra. La literatura de diseño lo señala como fuente desproporcionada de abandono/reinicio. *Corrección:* la pieza reaparece en un escondite secundario, la vende un NPC después, o la zona no se cierra hasta cobrarla. Fuentes: https://www.gamedeveloper.com/design/miss-able-collectibles-i-want-it-but-not-so-bad-i-ll-start-the-game-over-again · https://tvtropes.org/pmwiki/pmwiki.php/Main/PermanentlyMissableContent
4. **Pista sin gradiente o sin verticalidad:** un pitido que suena igual a 2 m que a 20 m, o que no dice si es arriba o abajo (lo que DS3 sí resuelve con flechas △/▽).
5. **Backtracking vacío:** obligar a volver por el mismo pasillo, sin atajo nuevo, sin peligro nuevo y sin cambios. Prey/Hollow Knight/RE2 siempre *pagan* el regreso con un atajo o una amenaza nueva.
6. **Castigar la exploración:** pieza en una zona con daño inevitable, temporizador oculto o enemigo imposible para tu nivel actual, sin avisar de que “vuelve luego”. Si es para más tarde, *dilo con el diseño* (puerta que exige la herramienta X, vista tras cristal).
7. **Aleatoriedad en lo único:** que la pieza obligatoria dependa de un drop aleatorio o de una posición generada sin authored fallback. Aleatorio solo para recursos fungibles.
8. **Ayuda que llega como castigo:** tras fallar, un marcador exacto permanente que insulta la inteligencia del jugador y destruye el ambiente. La ayuda debe ser escalonada y diegética (nota, foto, detector), como en §4.6.

#### 6.3. Test rápido de calidad para cada pieza (aplicable en playtest)

- ¿Puede un jugador que ya encontró la pieza 1 *explicar* cómo supo buscar la 2? Si no, falta gramática.
- ¿La pieza se puede describir en una frase con lugar y coste (“la del taller, tras la patrulla”)? Si es “la de la esquina”, falta identidad.
- ¿Qué pierde el jugador si la ignora y sigue? Si la respuesta es “nada hasta el final”, falta feedback parcial.
- ¿Qué pasa si abandona la zona sin ella? Si la respuesta es “se pierde”, hay un bug de diseño, no un reto.
- Tiempo objetivo orientativo: pieza 1 < 1 min; medias 3–7 min de búsqueda activa; finales 10–15 min con cadena. Si un playtester supera el doble sin ninguna pista nueva del sistema, el escondite está roto, no “es hardcore”.

---

## Could not verify / Open questions

- **Número de localizaciones ocultas de Control:** las fuentes discrepan —PowerPyx cuenta 20 en el juego base; GameFAQs y el centro de ayuda de Remedy para la Ultimate Edition listan 34 incluyendo expansiones—. En el informe se citan ambas cifras con su alcance; no se afirma una como única.
- **Subnautica 2** está en acceso anticipado y sus datos de fragmentos cambian por parche; solo se ha usado como apoyo del comportamiento del escáner, no como fuente de cifras del primer juego.
- No se localizaron documentos primarios públicos (GDC Vault de pago, postmortems completos) de Capcom, Naughty Dog o Unknown Worlds que detallen *cuantitativamente* su colocación de piezas; los principios de §1 se apoyan en la mesa de la GDC 2018 y en Unity, y el resto en el comportamiento verificable de los juegos vía wikis/guías cruzadas.
- La misión no especifica nº de piezas, tamaño del nivel ni si la pistola es obligatoria para terminar el juego; la receta del Summary asume 5–6 piezas y arma importante pero recuperable. Si fuera obligatoria para el final, debe aplicarse con más fuerza la regla anti-missable de §4.5.

## Sources

Todas consultadas el 2026-12-20 vía índice web:

**Diseño de niveles (teoría)**
- Unity — Conceptos básicos de diseño de niveles — https://unity.com/es/blog/level-design-basics
- Game Developer — GDC 2018 Level Design Workshop roundtable — https://www.gamedeveloper.com/design/gdc-2018-level-design-workshop-an-expert-roundtable-q-a
- Game Developer — Miss-able Collectibles — https://www.gamedeveloper.com/design/miss-able-collectibles-i-want-it-but-not-so-bad-i-ll-start-the-game-over-again

**Subnautica**
- Fragments (wiki) — https://subnautica.fandom.com/wiki/Fragments_(Subnautica)
- Scanner (wiki) — https://subnautica.fandom.com/wiki/Scanner_(Subnautica)
- Scanner Room (wiki) — https://subnautica.fandom.com/wiki/Scanner_Room_(Subnautica)

**Resident Evil 2 Remake**
- GameWith — Custom Parts — https://gamewith.net/residentevil2/article/show/3502
- GameSpot — Gun Parts Guide — https://www.gamespot.com/gallery/resident-evil-2-remake-gun-parts-guide-heres-where/2900-2527/
- PCGamesN — el mapa de RE2 — https://www.pcgamesn.com/resident-evil-2/resident-evil-2-remake-capcom-map
- Polygon — Film: Hiding Place — https://www.polygon.com/resident-evil-2-remake-guide/2019/1/26/18198549/re2-film-hiding-place-locations-police-station-darkroom-press-room-stars-office

**Dead Space 3**
- Prima Games — Tools of the Trade — https://primagames.com/eguides/dead-space-3-with-interactive-map-eguide/essentials/tools-of-the-trade/tools-of-the-trade
- Manual del juego (Scavenger Bot) — https://archive.org/stream/manualsbase-id-544128/544128_djvu.txt
- TrueAchievements — walkthrough / sistema de banco y bots — https://www.trueachievements.com/walkthroughfull.aspx?walkthroughid=1006

**The Last of Us**
- Part (wiki) — https://thelastofus.fandom.com/wiki/Part
- Training manual (wiki) — https://thelastofus.fandom.com/wiki/Training_manual
- Workbench (wiki) — https://thelastofus.fandom.com/wiki/Workbench

**Dead Rising**
- Combo Cards (wiki) — https://deadrising.fandom.com/wiki/Combo_Cards
- Combo Weapons (wiki) — https://deadrisingwiki.fandom.com/wiki/Combo_Weapons

**Prey (2017)**
- Polygon — Fabrication plans — https://www.polygon.com/prey-guide-walkthrough/2017/5/11/15617894/fabrication-plans-locations-weapons-ammo-q-cell-shotgun-9mm-gloo-batteries-shotgun-pistol-gun-medkit
- Shacknews — Neuromod Fabrication Plan — https://www.shacknews.com/article/99902/prey-how-to-find-the-neuromod-fabrication-plans

**Control**
- PowerPyx — Hidden Locations — https://www.powerpyx.com/control-all-hidden-locations-guide/
- GameFAQs — Items / materiales por sector — https://Gamefaqs.gamespot.com/ps4/241157-control/faqs/78194/items
- GameFAQs — Hidden Locations — https://gamefaqs.gamespot.com/pc/241193-control/faqs/78194/hidden-locations

**Zelda**
- Zelda Wiki — Gold Skulltula — https://zeldawiki.wiki/w/index.php?title=Gold_Skulltula&oldid=667563
- Zelda Central — Heart Pieces, Link's Awakening — https://zeldacentral.com/games/links-awakening-remake/heart-piece-locations/

**Hollow Knight**
- Expert Game Reviews — Mask Shards & Vessel Fragments — https://expertgamereviews.com/hollow-knight-mask-shards-vessel-fragments-guide/
- Kotaku — Tips (audio, Cornifer, Grubs) — https://kotaku.com/tips-for-playing-hollow-knight-1827243656

**Dying Light / Metro Exodus**
- TheGamer — Dying Light blueprints — https://www.thegamer.com/dying-light-blueprint-location-guide/
- GamesRadar+ — Metro Exodus map locations — https://www.gamesradar.com/metro-exodus-map-location-guide
- Gameranx — Metro Exodus suit upgrades — https://gameranx.com/features/id/170420/article/metro-exodus-where-to-find-all-suit-upgrades-locations-guide/

**Secundaria (marco)**
- TV Tropes — Permanently Missable Content — https://tvtropes.org/pmwiki/pmwiki.php/Main/PermanentlyMissableContent
