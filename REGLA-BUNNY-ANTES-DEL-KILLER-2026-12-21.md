# REGLA — MISS BUNNY APARECE ANTES DE ENTRAR A DONDE ESTÁ EL KILLER

**Dictada por Sr. Stone el 2026-12-21:**

> «Bunny me debe de aparecer antes de entrar a donde está el Killer
> ya que ella es la que da la bienvenida a cada nuevo bloque»

## La regla

1. **Miss Bunny da la bienvenida en el umbral de cada bloque,
   ANTES de que el jugador entre al territorio del killer de ese
   bloque.** Su aparición es la bienvenida oficial del bloque:
   primero ella, después el territorio del killer. Nunca al revés.
2. **Nunca dentro de su área de patrulla.** Su punto queda fuera
   de la ruta de patrulla del killer del bloque y del espacio
   donde el killer se presenta o caza: ella es presencia de
   umbral, no parte del encuentro.
3. La regla gobierna la colocación en TODOS los bloques, no solo
   en el 001: al construir cada bloque nuevo, su punto de
   bienvenida se fija en la entrada, del lado por el que el
   jugador llega, antes del primer punto de patrulla.

## Relación con lo ya decidido

- Es la misma anfitriona de **MISS-BUNNY-ENTRADA-Y-SALIDA-2026-12-20**:
  está en la entrada y en la salida de cada bloque (la forma de
  la puerta varía por bloque; en el 001, su telón rojo).
- Y es la extensión natural de su directiva del 2026-12-20
  22:28 AST: **ella está en la entrada de TODO** — abre el juego
  entero al inicio del tramo de llegada, además de recibir en el
  umbral de cada bloque. Esta regla cierra el hueco que quedaba:
  su cuerpo en el puesto del tramo de llegada (ver «Construcción»
  abajo).

## Verificación — cómo cumple el Bloque 001 hoy (2026-12-21)

Verificado contra el código y la escena versionados
(`tools/build_level.gd`, `scenes/levels/level_01.tscn`,
`scripts/levels/level_01.gd`, `scripts/ai/banker_presentation.gd`):

- **El jugador nace en (0, +44)**, en el muelle de la Zona H.
- **Su recepción está en (0, +30,5)**, en el borde norte de la
  recepción de la Zona H, de frente a la desembocadura del
  corredor A, tras su telón rojo. El jugador la encuentra a los
  ~13,5 m de nacer, antes que cualquier otra cosa del bloque:
  ella es lo primero del bloque, como manda la regla.
- **El Banquero en persona está en la Zona J**: su presentación
  guionizada ocurre junto a su despacho sellado en (0, −44)
  (posiciones de la presentación entre z = −40,8 y −46), a
  ~74 m al norte de su punto, con el núcleo del bloque entero
  entre ambos. Ella aparece mucho antes de entrar a su zona.
- **La patrulla del Banco Central** (la entidad de persecución)
  corre 9 puntos; el diseño fijó el punto de la Zona H en el
  muelle (−20, +38) con la nota expresa «NUNCA la sala de
  recepción» (`tools/build_level.gd`). El punto de patrulla más
  cercano a su recepción queda a ~21 m ((−20, +38)) y el
  siguiente a ~28 m ((28, +30)): **la sala de recepción no es
  ruta de patrulla** — ella recibe fuera del área patrullada,
  del lado del spawn, y el jugador pasa por ella antes de entrar
  al territorio patrullado.

**Veredicto: el Bloque 001 CUMPLE la regla tal como está
construido.** No hizo falta mover nada.

## Construcción de esta sesión (el hueco que sí faltaba)

Su puesto del tramo de llegada (`scenes/levels/arrival_001.tscn`)
tenía el marcador `MissBunnyEntrada` en (−8.5, 0.5, 57.6), la
plataforma, el dosel y su telón (`TelonMissBunny`) construidos
desde el 2026-12-20, pero **su cuerpo no estaba**: el constructor
del tramo lo dejó anotado («su cuerpo y su sistema viven en su
propia construcción… se instanciarán sobre este punto cuando
ambas ramas se encuentren»).

Desde esta sesión, `scripts/levels/arrival_001.gd` la instancia
al nacer la escena — el mismo sistema completo de la recepción
(`MissBunny` + `MissBunnyVisual`: cuerpo sobre el esqueleto base
único, su telón propio, su recepción guionizada y su
ojo-vórtice), sin locomoción: presencia de umbral, como en la
recepción. Queda en el marcador, mirando hacia la calle de la
que llega el jugador (su frente es +Z y el spawn está a +Z de
ella: sin rotación ya lo encara). Como el tramo no tiene HUD,
sus líneas se muestran en un rótulo sobre su puesto (el tramo ya
habla con rótulos `Label3D`: el portón y la placa del Banco).

Cobertura: `tools/test_arrival_001.gd` verifica su presencia en
el marcador (instancia, cuerpo con esqueleto, telón, frente
hacia la llegada) además de todo lo que ya verificaba del tramo.

## Lo que NO hace esta sesión (paso aparte, ya declarado)

- **La conexión del flujo menú → tramo de llegada → Bloque 001**
  sigue siendo el paso siguiente declarado: la escena del tramo
  existe y su puerta ya declara `NEXT_SCENE = level_01`, pero el
  flujo de campaña aún no la encadena como apertura. No se toca
  en esta sesión.
- Su presencia de **salida** en la Esclusa de la Zona K sigue
  pendiente de su diseño de puesta en escena al cierre del
  bloque, como quedó registrado en su construcción.
