# CONSTRUCCIÓN — THE BANKER EN PERSONA (Paso 4) · 2026-12-20

**Rama:** `paso4/banker-en-persona` (desde `main` `5337d3f`).
**Orden:** Sr. Stone, 2026-12-20 21:13 AST — «ve haciendo al banquero».
**Diseño que gobierna:** `MANIFESTACION-THE-BANKER-BLOQUE-001-2026-12-19.md`
y su aprobación `APROBACION-MANIFESTACION-BANKER-OPCION-A-2026-12-20.md`
(OPCIÓN A: aparece EN PERSONA en el 001, presentación sin combate).

## Qué quedó construido

### 1. El cuerpo — `scripts/ai/banker_visual.gd` (`BankerVisual`)

- Sobre el esqueleto base único del proyecto (Quaternius, 53 huesos,
  la misma base del jugador), instancia
  `assets/animaciones/quaternius/AnimationLibrary_Godot_Standard.glb`
  (CC0, licencia registrada en `LICENCIAS-ACTIVOS.md`) a escala 1,10.
- Vestuario por geometría simple y materiales, según su retrato
  oficial (`assets/concepto-final/the-banker-oficial.jpg`): el maniquí
  teñido de traje oscuro; la barriga de dueño (esfera sobre
  DEF-spine.001); la cadena de oro frío cruzándola (toro sobre
  DEF-spine.002, metálico mate, SIN emisión: el oro de los nobles es
  frío); chaleco oscuro y corbata (DEF-spine.003); cabeza de piel con
  gafas de cristales oscuros, el puro a la comisura y su brasa mínima
  emisiva (DEF-head); las tarjetas CBDC de pantalla en la mano
  izquierda (DEF-hand.L, con su rótulo); el reloj de oro frío en la
  muñeca derecha (DEF-hand.R).
- Máquina de estados en código, el patrón del jugador
  (AnimationTree, transiciones directas, xfade 0,18), con el mapeo del
  juego de animaciones aprobado para la presentación:
  **Idle → «Idle»** (reposo con el puro) · **Walk → «Walk_Formal»**
  (andar de dueño) · **Count → «Interact»** (contar la cuenta, con el
  balanceo de las tarjetas de `set_counting`) · **Talk →
  «Idle_Talking»** (la anotación).
- SOLO visual: sin CollisionObject3D, sin grupos de objetivo — no
  puede ser herido ni apuntado. Interruptor en un solo lugar:
  `USE_BANKER_BODY`.

### 2. La presentación — `scripts/ai/banker_presentation.gd` (`BankerPresentation`)

La escena guionizada de ≈42 s de la OPCIÓN A, en seis beats
(3/5/8/10/8/8 s), en la Zona J:

0. silencio y el sonido de una bóveda que se despresuriza (ruido
   «vault» real, propagado por el SoundManager desde la puerta);
1. la puerta de bóveda se abre y su silueta está en el vano;
2. sale y pasea el callejón norte hacia el este, inspeccionando;
3. ante su puerta, de cara a ella, cuenta con las tarjetas en la mano;
4. la variante (abajo);
5. regresa a su despacho y la puerta se sella tras él.

- **La puerta**: panel articulado construido en runtime (pivote en la
  jamba oeste, 3 × 3,4 m, con su volante de oro frío) que adopta el
  rótulo BITCOIN del nivel; dos estados (sellada / abierta, giro de
  1,85 rad en 2,8 s). El vano real lo abrió el constructor de la Zona
  J (el muro sur del despacho quedó segmentado; ver el commit de la
  zona). Un **bloqueo invisible permanente** ante el vano mantiene el
  despacho INACCESIBLE para el jugador en todo momento, con la puerta
  abierta o cerrada — el interior es suyo.
- **Detonante** (el del diseño): un nodo tocado (empezado o
  completado) y el jugador dentro de la Zona J. Una sola vez por
  partida del bloque. En repeticiones, sostener interactuar 0,8 s la
  abrevia al beat final. En cooperativo la escena es del mundo (la
  implementación actual es la del juego de hoy: un jugador).
- **Sin combate**: entidad escénica. No persigue, no golpea, no puede
  ser herido; no referencia al Banco Central ni toca su FSM ni el
  estado del bloque (la prueba lo corre con el Banco congelado).
- **Las tres variantes**, por los canales justos declarados del
  diseño, evaluadas al entrar en el beat 4 con prioridad c > b > a:
  **(c)** una bolsa de monedas pisada durante la escena (canal: la
  señal de las trampas del nivel) → se gira hacia el tintineo y
  anota; **(b)** percibido durante los beats 1–3 por la VISIÓN ÚNICA
  (`Perception.check`, cono 18 m / 55°, ocultación del jugador
  incluida; escondido = no visible, decidido antes de preguntar) o
  por RUIDO propagado (correr, rack, puerta, disparo, explosión, con
  el umbral del SoundManager) → se gira hacia el estímulo y anota;
  **(a)** no percibido → sigue su inspección y se retira.
- **Telemetría**: `banker_presentation_started`,
  `banker_presentation_variant` (con su canal), `banker_presentation_finished`.
- **Frases provisionales** (el contenido es el del diseño — una
  anotación en la cuenta, jamás una amenaza de muerte; la redacción
  final es trabajo de personaje de la Etapa 2): «Queda anotado en la
  cuenta.» y, para la bolsa, «Ese tintineo también queda anotado.»
  Salen por el canal de mensajes del nivel como `THE BANKER: «…»`.

El nivel (`scripts/levels/level_01.gd`) solo crea el sistema, le pasa
el contexto (jugador, bus de sonido, rótulo de la puerta), le avisa de
los dos canales que no son suyos (nodo tocado, bolsa pisada) y mueve
su ciclo en el tick de sistemas, antes de los retornos tempranos: la
escena es del mundo y corre aunque el jugador esté en un conducto.

## La verificación de orientación (defecto heredable de la v13)

Por orden expresa tras el playtest de la v13 (el cuerpo del jugador
quedó mirando al contrario de su desplazamiento), este cuerpo se
verificó ANTES de cerrar, con medición y con capturas — y el defecto
ESTABA, dos veces:

- **La raíz, medida**: la sonda `tools/probe_banker_facing.gd` mide el
  frente anatómico del maniquí sobre el esqueleto (la dirección de los
  dedos del pie, toe − foot) y dicta que apunta a **+Z local** (punto
  con +Z = 0,9998), contra la convención del proyecto (frente = −Z,
  la del controlador del jugador). Es la misma raíz del «moonwalk»
  del jugador: la librería trae el frente a +Z y nada lo giraba.
- **El doble defecto aquí**: con la fórmula de rumbo heredada, el
  Banker habría caminado de espaldas; y el vestuario, colocado con Z
  negativos «al frente», caía a la ESPALDA (la barriga midió Z =
  −0,107 con el frente a +Z).
- **La corrección** (en `BankerVisual`, un solo lugar): la instancia
  del .glb se gira π al construirse — el frente anatómico queda en el
  −Z del proyecto y valen sin tocarlas la fórmula de rumbo y la
  visión por −basis.z — y el vestuario pasa al frente anatómico de
  cada hueso (Z positivos). Sonda tras el arreglo: dedos punto con
  −Z = **0,9998**; lente de las gafas **0,93**; barriga a **−0,091**
  (el frente del nodo).
- **La verificación en ruta**, dentro de `test_banker_presentation`:
  en marcha asentada del paseo real, el producto punto entre el
  frente anatómico y el vector de desplazamiento se mantiene con
  **mínimo 0,91** (> 0,5) en 17 muestras, y la barriga lidera la
  marcha con **mínimo 0,77** (> 0). Las capturas lo confirman a la
  vista (abajo).

### El arreglo de ruta que la medición destapó

Al medir el paseo apareció un defecto propio: el tramo del vano del
beat 2 se reenganchaba al alejarse (la distancia al vano volvía a
superar el umbral de llegada) y, con pasos grandes, el cuerpo
oscilaba en la puerta sin pasear jamás — a ritmo real el paso es
pequeño y el defecto dormía. Los tramos del beat 2 llevan ahora
pestillo (sale al vano y DESPUÉS pasea, sin volver atrás).

## Adaptaciones de puesta en escena (declaradas)

- **La ruta va por el callejón norte** (entre la fila 3 y la fila 2):
  el eje central del despacho hacia el sur lo bloquea la fila 2, que
  no tiene hueco central; el callejón es el paseo natural del archivo
  y deja la cuenta ante la puerta, como manda el guion.
- **La cuenta se escenifica ante la puerta** (0, −40,8), de cara a
  ella: la posición lógica del terminal Ledger de J es (0, −44),
  DENTRO del despacho sellado, y se consulta a distancia; contar
  «ante su Ledger» es contar ante su puerta.
- **El rótulo BITCOIN viaja con la puerta** (se reparenta al pivote y
  vuelve a su sitio exacto al sellarse): la puerta es la de la bóveda
  y su rótulo es suyo.

## Lo que NO se hizo, y por qué

- **El Banco Central NO se vistió con este cuerpo.** El diseño los
  distingue (§5.5 del manifiesto): el Banco es el sistema de la
  instalación — nunca cae — y el Banquero es el dueño del tramo, que
  cae en el 003. Ponerle la cara del Banquero al perseguidor
  contradice el diseño aprobado; la cápsula del Banco queda como
  está, intacta, y su vestido es otra decisión.
- **Sin activos externos nuevos**: todo es la librería CC0 ya
  integrada y geometría/materiales del proyecto.

## Pruebas y capturas

- `tools/test_banker_presentation.gd` en la suite oficial:
  **23/23** — cuerpo y esqueleto, puerta y bloqueo, detonante,
  escena completa con variante (a), telemetría única, sello final,
  no repetición, y la orientación en marcha (arriba).
- `tools/test_zone_j.gd`: conteos 31 → 32 con la razón escrita (el
  muro segmentado y el panel que sale); el empuje contra la puerta
  verifica la misma cara de siempre, ahora contra el bloqueo.
- Capturas reales (`tools/capture_banker.gd`, render con luz de
  evidencia solo en memoria) en `~/workspace/banker-capturas/`:
  `00-banker-puerta.png` (la puerta abierta al fondo del callejón),
  `01-banker-paseo.png` (el paseo al este, de frente: cara, barriga
  y tarjetas liderando la marcha), `02-banker-cuenta.png` (la cuenta
  de perfil: puro, corbata y barriga hacia su puerta, la puerta
  abierta a su lado).
- **Suite completa de la rama: VERDE, exit 0 — 67 entradas OK**
  (las 66 de la línea base sobre `5337d3f` más la prueba nueva),
  huella dorada 18/18 SIN regenerar. La corrida cazó un defecto
  real: las pruebas de zona apagan los nodos con scripts de
  `scripts/ai/` para congelar al Banco, y el bloqueo del vano
  heredaba el apagado de su padre (la presentación) y dejaba el
  despacho franco; el bloqueo queda en `PROCESS_MODE_ALWAYS`
  — es geometría del mundo, no conducta — y `test_zone_j` volvió
  a 41/41 dentro de la suite verde.

## Qué falta para dar el punto por cerrado

1. **Su aspecto propio**: hoy viste el maniquí teñido y piezas
   simples; la cabeza esférica se lee provisional. Su pasada de
   materiales/look es trabajo del Paso 4 / la Etapa 5, como la del
   jugador.
2. Una **animación dedicada de contar billetes** si Sr. Stone la
   quiere: hoy la cuenta es «Interact» de la librería con el balanceo
   de las tarjetas.
3. La **redacción final de la frase de anotación** (Etapa 2 /
   personaje): las dos actuales son provisionales con el contenido
   del diseño.
4. La escena de **salida del 001** con Miss Bunny en la Esclusa
   (Zona K) se diseña al cierre del bloque; esta construcción cubre
   la entrada, que es la suya.
