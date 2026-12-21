# DECISIÓN — EL CUCHILLO DE LAS TRAMPAS DE MONEDAS (2026-12-20)

**Dictado de Sr. Stone, 2026-12-20 19:50 AST:**

> «El cuchillo para lo de las monedas siempre tiene que aparecer en
> el punto más lejos de donde está la persona que cayó en la
> trampa. Haz 4 puntos en el mapa donde puede aparecer.»

## La regla

1. **El cuchillo no se lleva encima.** No es arma de inventario ni
   se puede guardar: es una pieza del sistema de las trampas de
   monedas de THE BANKER, y vive en el mundo solo cuando hace
   falta.
2. **Al caer un jugador en una trampa de monedas, el cuchillo
   APARECE en el punto de aparición MÁS LEJANO** — entre los 4
   puntos del mapa — respecto a la posición de la persona
   atrapada.
3. **«Más lejano» se mide por distancia de RUTA** sobre la malla
   de navegación (el camino real que hay que caminar), no en
   línea recta: un punto tras un muro puede estar cerca en el
   plano y lejos a pie, y manda lo que se camina.
4. **La trampa no cambia en lo demás:** −40 % de velocidad y
   ruido continuo, sin inmovilizar. Cortar sigue costando 3,5 s
   en solitario / 1,5 s con aliado, quieto y expuesto — y a
   partir de esta decisión **cortar EXIGE tener el cuchillo**: el
   atrapado llega cojeando hasta él, o un compañero lo trae.
5. **Una sola instancia en el mundo.** Si otra trampa se dispara
   mientras el cuchillo está fuera (en el mundo o en una mano),
   el cuchillo no se mueve ni se duplica.
6. **Tras cortar, el cuchillo se retira del mundo** (vuelve al
   sistema). Si aparece y nadie cae en otra trampa, queda donde
   está hasta el próximo evento.
7. **Telemetría completa:** `knife_spawn` (punto elegido y las
   distancias a los 4 puntos), `knife_pickup`, `knife_cut`.

## Los 4 puntos

Un extremo por zona de la coraza, cada uno sobre un objeto con
sentido de mundo. La colocación exacta la fijó Jarvis por
delegación de Sr. Stone, verificada contra la malla de
navegación real del nivel construido:

| Punto | Zona | Objeto | Posición |
|---|---|---|---|
| H | El Muelle de Recepción | Caja de herramientas junto al mostrador de recepción | (−10, 0, 34) |
| J | El Archivo de la Deuda | Escritorio de seguridad del Archivo, fondo oeste | (−38, 0, −40) |
| K | La Tesorería y la Esclusa | Carro de mantenimiento de la Tesorería | (42, 0, −14) |
| L | El Anillo de Mantenimiento | Carro de mantenimiento del Anillo, mitad sur | (−44, 0, 14) |

El cuchillo es visible y recogible como los demás hallazgos:
gesto deliberado a corta distancia (≤ 1,3 m, [E]) y la señal de
siempre — el destello cálido breve visible solo de cerca
(< 8 m), la misma gramática que enseñan las piezas de la
Halvin-Gun.

## Interpretaciones de trabajo (Jarvis, corregibles por Sr. Stone)

- **Distancia de ruta** = longitud de la polilínea que devuelve
  `NavigationServer3D.map_get_path` con el funnel estándar
  (optimize): es la distancia caminable mínima sobre la malla.
  Si un punto no tuviera ruta (path vacío), cuenta como
  inalcanzable y no puede ganar; si ninguno la tuviera — no es
  el caso en el 001, las cuatro zonas están conectadas — se cae
  a la distancia euclidiana para que el cuchillo nunca deje de
  aparecer.
- **El consumo tras el corte** lo hace el sistema del cuchillo,
  suscrito a la señal `cut_free` de las trampas: al completarse
  un corte, el cuchillo se retira de quien lo lleve.
- **La recogida no entra en la cadena de interacción del
  nivel** (`_try_interact`): el sistema la resuelve en su propio
  ciclo leyendo el mismo gesto [E] a ≤ 1,3 m, para no alterar
  el orden de interacción validado del Bloque 001 (el que mide
  la huella dorada). Los puntos del cuchillo no se solapan con
  ningún escondite de pieza.
- **Quién aporta la hoja al cortar** lo decide el nivel con una
  sola pregunta al sistema (`is_held_by(jugador)`): la trampa
  solo sabe que sin hoja no hay corte — `cut_tick` sin hoja no
  acumula progreso.
- **Los objetos de los 4 puntos son marcadores funcionales
  mínimos** (una caja de herramientas sobria, como las trampas
  usan su bolsa): el vestido diferenciado por zona — carro,
  escritorio — es Etapa 5, como todo el aspecto final.
- **El mensaje en pantalla al pisar la trampa** («mantén [E]
  para cortarla») queda como está esta noche por reparto de
  territorios entre paquetes; su actualización («ve por el
  cuchillo») pertenece al paquete de textos y queda anotada
  aquí como pendiente.

## Implementación

- `scripts/items/knife_system.gd` — `TrapKnifeSystem`: la tabla
  de los 4 puntos, el estado (ausente / en el mundo / en una
  mano), la elección del más lejano por ruta, la recogida, el
  consumo y la telemetría. Todos los valores viven ahí.
- `scripts/items/coin_bag_trap.gd` — `cut_tick` exige la hoja:
  sin cuchillo no hay corte ni progreso.
- `scripts/levels/level_01.gd` — integración mínima: el nivel
  crea el sistema junto al campo de trampas, lo cicla y aporta
  la hoja al corte.
- `tools/test_trap_knife.gd` — la prueba del sistema: el más
  lejano por ruta verificado en los dos extremos del mapa
  (junto a L aparece en K; junto a K aparece en L), sin
  cuchillo no se corta, con cuchillo sí en los tiempos
  aprobados, la segunda trampa no mueve el cuchillo, y tras
  cortar el cuchillo desaparece del mundo.
