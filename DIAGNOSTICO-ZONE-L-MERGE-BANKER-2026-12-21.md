# DIAGNÓSTICO — `test_zone_l` en el merge de `paso4/banker-en-persona`

**Sesión de diagnóstico dedicada, 2026-12-21 01:00 AST** (la que ordenó el
registro del intento de merge revertido del 2026-12-20 23:30 AST).
Worktree: `bp-diag-zonel`, rama `diag/banker-zone-l-2026-12-21`.
Árbol mergeado reproducido en el commit `b563da3` (merge de `main`
`54e1f2c` con `paso4/banker-en-persona` `84bce5b`, mismos dos conflictos
y misma resolución por composición que el intento revertido).

## Veredicto

**No hay regresión de geometría en el merge.** El fallo es un roce de
margen ≈ 0 en la ruta de la propia prueba, que se vuelca por un
desplazamiento milimétrico de la aproximación cuando cambia la
composición del mundo físico (+2 cuerpos estáticos, ambos en la puerta
del despacho del Banquero, fuera de la ruta). La causa raíz y la cadena
de evidencia están abajo; la vía de arreglo recomendada, al final.

## Evidencia (todo ejecutado en esta sesión)

1. **Línea base:** `main` solo (`54e1f2c`) → `test_zone_l` **80/80,
   exit 0** (dos corridas: la prueba y su copia con traza).
2. **Árbol mergeado:** `test_zone_l` **79/80, determinista**, misma
   aserción: «circuito: cámara D -> ante la columnata este», 0 errores
   de script (reproducido de nuevo; con el intento del 23:30 van tres).
3. **El colisionador es el pedestal del propio NodeD**
   (`tools/probe_bodies.gd`): caja en (19.1, 0.005, −23.9), tamaño
   (1.8, 0.85, 0.8). Su AABB es **idéntica en `main` solo** — la sonda
   da el mismo resultado en ambos árboles. La geometría de D no se
   movió.
4. **La Zona J reconstruida tampoco se movió en la ruta:** el diff de
   `transform` de `zone_j.tscn` entre `main` y el merge tiene solo dos
   cambios, ambos en la puerta del despacho (z = −42/−43). El circuito
   no pasa por ahí (su tramo más al sur en J va por z = −31).
5. **El tramo aislado pasa en ambos árboles**
   (`tools/probe_zonel_diag.gd`, arranque fresco en (40, 0, −31),
   mismas tres piernas): posiciones idénticas frame a frame; en `main`
   el cuerpo roza la esquina sur del pedestal con la cápsula a
   z = −24.20 frente a la cara en −23.9 (radio 0.3: margen ≈ 0).
6. **La traza del circuito completo localiza la divergencia**
   (`tools/test_zone_l_trace.gd`, copia instrumentada de la prueba que
   imprime inicio/fin de cada `_drive_to`): las trazas de `main` y del
   merge son **idénticas en las primeras 81 líneas** — incluida la
   llegada a (20, 0, −31): (20.79502, −30.9697) en f288 en ambos. La
   primera diferencia es la llegada del tramo siguiente, «el cuerpo
   rodea el Nodo D por el este»: `main` llega a (22.31577, −24.75306)
   en f96; el merge llega a (22.32482, −24.71646) en **f97** (Δz ≈
   3.7 cm, un frame más). Desde esa aproximación, el tramo final hacia
   (12, 0, −20) se acuña en la esquina suroeste del pedestal y se
   detiene en (18.94617, −24.15782) — el punto de atasco ya conocido.
7. **No hay actor dinámico implicado:** la propia `test_zone_l`
   deshabilita (`PROCESS_MODE_DISABLED`) todos los scripts de
   `scripts/ai/` y `scripts/drones/` antes de conducir, en ambos
   árboles. La presentación del Banquero queda apagada; lo único que
   aporta al mundo físico es su `BloqueoDespacho` estático (a propósito
   `PROCESS_MODE_ALWAYS`, verificado por `test_zone_j`).
8. **El mundo físico del merge tiene 137 StaticBody3D frente a 135 en
   `main`** (sonda): +1 el `BloqueoDespacho` de la presentación y +1
   porque el muro sur del despacho pasó de 2 bloques (muro + panel) a
   3 (oeste + este + dintel) al abrirse el vano real de su puerta.
   Ambos en el despacho (z ≈ −42/−43), lejos de la ruta.

## Causa raíz

El tramo «cámara D -> ante la columnata este» conduce en línea recta
rozando la esquina suroeste del pedestal de NodeD con margen
prácticamente cero. `move_and_slide` resuelve ese roce deslizándose o
acuñándose según el estado de aproximación a escala milimétrica. Al
cambiar la composición del mundo físico (+2 cuerpos estáticos en otra
zona), el orden de resolución de contactos del motor desplaza la
aproximación unos centímetros en el tramo anterior y el roce se
vuelca: en `main` desliza, en el merge se acuña. El paso **es**
transitable (lo demuestran la sonda aislada en ambos árboles y el
circuito completo en `main`); lo frágil es la ruta recta de la prueba,
no el nivel ni el merge.

## Vía de arreglo recomendada (para la sesión de consolidación)

- **Corregir la ruta del circuito en `test_zone_l`, no la aserción:**
  intercalar un punto de paso al sur del pedestal (p. ej. tras
  (22.5, 0, −24) pasar por (19, 0, −26) antes de (12, 0, −20)), de
  modo que la aproximación a la columnata libre la esquina con margen
  real. La aserción de llegada y su exigencia quedan intactas; lo que
  se corrige es un trazado que ya hoy pasa con margen cero y que
  cualquier etapa futura (más cuerpos en el mundo) volvería a romper.
  El commit del arreglo debe citar este diagnóstico, para que no se
  lea como «arreglar la prueba para que pase»: la prueba sigue
  verificando lo mismo (el circuito completo es caminable); cambia el
  camino recto que lo recorría pegado a una esquina.
- **No tocar la geometría de NodeD** (idéntica en ambos árboles; sale
  de los builders compartidos).
- Tras el arreglo, correr la **suite completa** sobre el árbol
  mergeado; solo con ella en verde, rehacer la consolidación de
  `paso4/banker-en-persona` a `main` y después el espejo a GitHub
  (pendiente desde el 23:00). Después sigue aparcada
  `paso4/miss-bunny` en las mismas condiciones.

## Artefactos de esta sesión (en esta rama)

- `tools/probe_bodies.gd/.tscn` — sonda de cuerpos contra el punto de
  atasco y el segmento (recreada: la original se perdió al limpiarse
  el worktree `bp-diag-banker` de la sesión anterior).
- `tools/probe_zonel_diag.gd/.tscn` — sonda del tramo aislado
  (recreada en los mismos términos).
- `tools/test_zone_l_trace.gd/.tscn` — copia instrumentada de la
  prueba (solo `print` de traza en `_drive_to`; lógica intacta).
- `tools/diag-zone-l/traza_main.txt` y `traza_merge.txt` — las dos
  trazas comparadas (idénticas hasta la línea 81).

Nota de entorno: el import `--headless --import` en un worktree nuevo
reescribe `project.godot` (autoload de Cyclops y nombres de capas);
se revirtió en este worktree y no forma parte de este commit.
