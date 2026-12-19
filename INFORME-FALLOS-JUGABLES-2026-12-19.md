# Informe — Corrección de los dos fallos jugables reportados por Sr. Stone (2026-12-19)

Rama `controles/gamepad-ps5-xbox` (worktree `bitcoin-protocol-gamepad`),
continuación de la línea jugable v2 (controles + luz). Sin merge a
`main`: lo decide la sesión principal.

Reportes de Sr. Stone jugando (12:58 AST y precisión 13:08 AST):
(1) «atravieso algunas paredes que no son completamente sólidas»;
(2) «me escondo y cuando pasan por el frente, me ven rápido, como
si vieran a través».

## FALLO 1 — Paredes que se traspasan

### Diagnóstico (desde el código, no de memoria)

Herramienta nueva `tools/diag_walls.gd`: en cada nivel construido
cruza las mallas con forma de muro (caja alta y fina, visible, que
llega al suelo) contra las formas de colisión reales que bloquean
al jugador (cuerpos cuya capa entra en su máscara 13), contando
solo formas habilitadas. Resultado inicial: **40 mallas señaladas,
de las cuales 36 eran falsos positivos y 4 reales**.

- Falsos positivos: el panel ₿ decorativo pegado a la pared norte
  (la pared real está justo detrás), el plano de brillo de la
  puerta de salida (invisible hasta que la salida se abre, y con
  la puerta sólida justo detrás) y paneles elevados sobre la
  cabeza del jugador.
- Las capas/máscaras de la Tarea 5 NO eran el problema: jugador en
  capa 2 con máscara 13 (1+3+4), muros en capa 1 con máscara 0, y
  la gran mayoría de paredes, pilares y estanterías de los 18
  niveles sí tenían colisión (44–60 cajas por nivel). El fallo
  estaba en tres piezas concretas de los builders:

1. **Nivel 002 — compuertas sin cuerpo** (`tools/build_level_02.gd`):
   `GatePanelWest`/`GatePanelEast` se creaban con `_visual_box`
   (solo malla, sin cuerpo físico) y el nivel se limita a mover la
   malla (y = 1.5 cerrada, y = 3.4 abierta). Con la compuerta
   cerrada el jugador la atravesaba andando. Los dos postes de
   cada compuerta también eran solo visuales.
2. **Niveles 003 y 006 — la forma equivocada** (`tools/build_level_03.gd`,
   `tools/build_level_06.gd`): la puerta de la bóveda (003) y la
   de la esclusa (006) nacen con su forma real `disabled = true`
   dentro de su cuerpo (`VaultDoorBody`/`AirlockDoorBody`), pero
   el builder añadía además un **duplicado de la forma como hijo
   directo del nivel, con el mismo nombre**. El script del nivel
   (`get_node_or_null("VaultDoorShape")`) resolvía ese duplicado
   huérfano — un `CollisionShape3D` que no cuelga de ningún cuerpo
   es físicamente inerte — y era a él a quien habilitaba al sellar.
   La forma real quedaba deshabilitada para siempre: **la puerta
   sellada se atravesaba**. (Las barricadas del propio 003 ya
   usaban el patrón correcto: `BarricadeBody/BarricadeShape`.)

### Corrección (en el punto común: builders y código compartido)

- **002**: los postes pasan a `_box` (malla + colisión en el
  cuerpo World) y cada panel gana un cuerpo propio
  `GateBodyWest`/`GateBodyEast` (StaticBody3D, capa 1 mundo
  estático, máscara 0) con su `GateShape` de 0.5×3.0×5.6.
  `scripts/levels/level_02.gd` registra los cuerpos y los mueve
  con los paneles en `_update_floodgate_visuals()` (la misma
  función que ya sincronizaba las mallas al abrir/cerrar).
- **003/006**: eliminado el duplicado huérfano de los builders;
  `level_03.gd` y `level_06.gd` resuelven ahora la forma por su
  ruta completa, `VaultDoorBody/VaultDoorShape` y
  `AirlockDoorBody/AirlockDoorShape`.
- Escenas de 002/003/006 **regeneradas con sus builders** y
  **navmesh rehorneada** con la herramienta oficial
  (`bake_navmeshes --levels=2,3,6`; +4 nodos por nivel, los
  enlaces de navegación, como manda la herramienta).
- Diagnóstico tras la corrección: **0 muros sin colisión en los
  18 niveles**.

Alcance honesto: no todo lo visual es una «pared». El armario de
los escondites y las estaciones del Arsenal son mueble sin cuerpo
a propósito del diseño actual (el jugador entra EN el armario al
esconderse; darle colisión rompería esa entrada y exigiría
rehornear las 18 navmesh). No se tocaron; queda anotado como
posible pulido visual aparte, no como parte de este fallo.

## FALLO 2 — Escondido pero visible («ven a través»)

### Diagnóstico (desde el código)

La visión del Banco Central (`scripts/ai/central_bank.gd`,
`_can_see_player()`) y la de los drones (`scripts/drones/scout_drone.gd`,
`_update_detection()`; Hunter y Guardian heredan de Scout) **sí
tiene oclusión real**: cono de visión + distancia + raycast físico
contra la geometría con máscara completa — las paredes bloquean
la línea de vista (probado en la nueva prueba de oclusión). El
fallo era la regla del escondite:

- Solo el armario (ocultación ≥ 0.99) hacía invisible al jugador.
  En la mesa (0.55) y la zona oscura (0.7) la ocultación solo
  **acortaba la distancia de visión** (Banco: de 18 m a ~11 m y
  ~9 m; dron: de 11 m a ~6,8 m y ~5,6 m). El enemigo que pasaba
  por delante, a pocos metros, lo detectaba enseguida.
- El raycast no lo salvaba: el mueble del escondite no tiene
  cuerpo de colisión (el armario es solo malla; la mesa es baja)
  y el rayo del Banco va de 1,6 m a 1,2 m de altura — pasa por
  encima de la mesa. De ahí la sensación exacta de «ven a través».
- La captura en persecución usaba la misma puerta ≥ 0.99: el
  Banco podía atrapar por proximidad a un jugador escondido en
  mesa/zona oscura sin haberlo visto.

### Corrección (código compartido: vale para los 18 niveles)

- `central_bank.gd`: `_can_see_player()` devuelve `false` de
  inmediato si el jugador `is_hiding`, en cualquier escondite; y
  la captura en CHASE tampoco puede ocurrir con el jugador
  escondido. Todo lo demás queda intacto: cono, distancia,
  raycast de oclusión y ocultación graduada cuando NO está
  escondido (agachado/sala).
- `scout_drone.gd`: si el jugador `is_hiding`, la detección decae
  y no hay visión (cubre Scout, Hunter y Guardian por herencia).
- `hiding_spot.gd`: documentación actualizada. Los valores de
  ocultación (armario 1.0, mesa 0.55, zona oscura 0.7) **no
  cambian**: siguen mandando en cámaras (sistema wiretap),
  auditores y la sentencia, que leen la ocultación efectiva y no
  son la visión directa del Banco/drones.
- Se mantiene lo que manda el GDD: tras perder al jugador, el
  Banco pasa a SEARCH y el Director puede mandar **inspeccionar
  el escondite** (búsqueda física), y el Hunter conserva su
  expulsión por proximidad (flush). Eso es búsqueda/contacto, no
  visión a través del escondite.

## Pruebas (nuevas, headless, integradas en `tools/run_tests.sh`)

- `test_fallos_01` (001, **28 aserciones**): en CADA tipo de
  escondite (armario, mesa, zona oscura), con el Banco de frente a
  4 m y línea de vista despejada sobre el mueble, el jugador
  escondido NO es visto y el Scout NO acumula detección; control
  sin esconder en la misma posición: ambos SÍ detectan. Oclusión
  real: jugador sin esconder tras la pared norte a 4,5 m → ni
  Banco ni dron detectan; sin la pared → ambos detectan. Pared
  sólida: el jugador camina contra la pared norte y se detiene en
  z = −27,65 (la cara de la pared está en z = −28, radio de la
  cápsula 0,35).
- `test_fallos_02` (002, **8 aserciones**): la compuerta oeste
  cerrada detiene al jugador en x = −11,11 (cara del panel en
  −10,75 menos el radio 0,35); al abrirla, el cuerpo sube con el
  panel (y = 3,4) y el jugador pasa por debajo.
- `test_fallos_03` (003+006, **12 aserciones**): la forma que
  controla cada nivel es la real (sin duplicado huérfano); con la
  bóveda sellada, la cápsula del jugador (r = 0,35, h = 1,8)
  colocada en el vano choca contra `VaultDoorBody`; abierta y
  reabierta, no choca.

**Suite completa** (`tools/run_tests.sh`): línea base de la rama
antes de tocar nada = VERDE (135 aserciones + huella dorada 18/18
+ prioridad 125/125 + rodeo 9/9). Resultado final = **VERDE,
exit 0**: 135 + 18/18 + 125/125 + 9/9 **idénticos a la línea
base**, más las 48 aserciones nuevas (28+8+12). La huella dorada
**no se movió**; no se regeneró ninguna huella.

## Exportación v3

- `builds/pagina-jugable-v3/` con el preset «Web» y
  `builds/bitcoin-protocol-jugable-v3.zip` con los 9 archivos en
  la raíz, como en v2 (index.html 4,852 B · index.js 331,495 B ·
  index.wasm 35,376,909 B · index.pck 53,670,288 B — v2:
  53,625,856 B — · `_headers` copiado del paquete v2).
- Verificación dentro del paquete: `GateBodyWest` presente en el
  nivel 002 y una sola `VaultDoorShape` en el 003 (el duplicado
  huérfano ya no está).
- Sin merge a `main` y sin despliegue a la página pública: lo
  decide la sesión principal.
