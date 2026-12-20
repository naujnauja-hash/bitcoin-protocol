# CONTRASTE — PAQUETES DE MISS BUNNY TRAÍDOS POR SR. STONE (2026-12-20)

**Estado: material de REFERENCIA. No es código de producción: nada de estos
paquetes está conectado al juego, a la suite ni a ninguna escena.**

Sr. Stone trajo el 2026-12-20 dos paquetes generados por su guía:

- `Miss_Bunny_V2/` — la versión más desarrollada. **Es la que rige como referencia.**
  - `blender/miss_bunny_v2.py` — generador procedural del personaje en Blender.
  - `godot/MissBunnyVisual.gd` — driver visual para Godot.
  - `README.md` — descripción del paquete.
- `Miss_Bunny_Visual_Pipeline/` — la versión anterior del mismo trabajo.
  - `blender/miss_bunny_generator.py`
  - `godot/MissBunnyVisual.gd`
  - `README.md`

## LO QUE ENCAJA

El generador de Blender reproduce la **imagen oficial** de Miss Bunny pieza por
pieza:

- La máscara de porcelana agrietada **con orejas de conejo y el interior rosa** de
  la oreja.
- Los ojos oscuros y huecos.
- Las grietas de la porcelana trazadas como curvas puestas a mano.
- El corsé con costuras de varillas (boning) y su lazo.
- La falda en capas con la enagua de encaje.
- Los guantes y las bandas de encaje.
- Los pendientes.
- El pelo rubio miel ondulado.
- La luz cálida de presentación (rim light).

**Su papel en el proyecto:** es el **volumen inicial de esculpido** para su
construcción en el Paso 4 — ahorra la etapa de blocking (el volumen base ya
viene resuelto con las proporciones y piezas de la imagen oficial).

## LO QUE NO APLICA TAL CUAL

- **(a) La armadura inicial y los pesos por proximidad que traen los scripts.**
  El proyecto tiene **UN solo esqueleto base** (Quaternius, adoptado el
  2026-12-20) y el rig final de Miss Bunny será ese esqueleto. La armadura de
  los paquetes no se usa.
- **(b) Los drivers de deambulación (roaming) de Godot.** Miss Bunny **no
  deambula**: es la anfitriona del umbral — recepción a la entrada y presencia en
  la Esclusa a la salida —, una presencia guionizada. Los drivers de roaming no
  aplican a su función.
- **(c) La malla procedural de esferas es una base de esculpido, no un personaje
  terminado** — los propios README de ambos paquetes lo admiten. El acabado
  (esculpido fino, materiales, pelo real) sigue siendo trabajo del Paso 4.

## LO QUE NO CAMBIA

El diseño oficial de Miss Bunny sigue siendo el que dictó Sr. Stone (ver
`MISS-BUNNY-OJO-VORTICE-2026-12-20.md` y el guion de recepción del Bloque 001).
**Estos paquetes no cambian nada de su diseño**: aportan un punto de partida
de volumen para construirla, y nada más.
