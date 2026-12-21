# REGISTRO — LA ENTRADA VESTIDA (Zona H a main, reconciliada)

**Fecha:** 2026-12-20 (noche) · **Rama:** `etapa5/entrada-vestida`
(desde main `539e48d`) · **Origen:** veredicto de Sr. Stone,
2026-12-20 22:28 AST: «la entrada está fea».

## Qué se trajo de la calibración (`etapa5/calibracion-muelle`)

- Los 5 materiales PBR del muelle (`assets/materials/muelle/`:
  suelo húmedo, hormigón frío, acero oscuro, caja industrial,
  lámpara de recepción) con sus 16 texturas procedurales, su
  generador (`tools/gen_muelle_assets.*`) y la herramienta de
  capturas de la muestra (`tools/capture_muelle.*`).
- La cáscara de la Zona H pasa a esos materiales
  (`tools/build_zone_h.gd`); la geometría vigente de main (con los
  vanos actuales hacia L e I) no se tocó.
- Las utilidades de vestido y `_dress_zone_h` (~300 piezas: techo,
  tuberías con codos y válvulas, barriles, bolardos, palés,
  letreros, haces de luz, polvo, lámparas enjauladas, estanterías
  de archivo y el telón rojo de la recepción) insertadas en
  `tools/build_level.gd`, llamadas con el nivel entero construido,
  antes del HUD, como en la calibración.
- La variante oscura y sucia del Environment de la muestra
  (ambiente ×2,6 frío verdoso, niebla ligera, SSAO/glow Forward+).
- Sección H: acero PBR en el rack R4 y en los escondites, acento
  cálido de la recepción (barra + `LuzCalidaRecepcion`) y focos
  reajustados (3,1 el muelle / 2,0 la recepción, 47°).

## Adaptaciones sobre la calibración (y por qué)

- **La taquilla de galería del Paquete 2 (M2, −45, 19)** es
  posterior a la calibración: recibe el mismo acero que las demás
  taquillas de la zona, sin moverla. Su vecina estantería de
  archivo queda a ~1,2 m; verificado en captura 05 y por la suite.
- El comentario de energías de los focos se escribió según el
  código de la calibración (3,1/2,0); el comentario original de la
  rama quedó desactualizado frente a su propio código (2,3/1,5).
- La reconstrucción (build_zone_h → convert_zone_h → builder →
  bake) regeneró también player, Banco Central y los niveles
  02–18 con deriva de serialización ajena a este cambio (IDs de
  recursos, `gamepad_sensitivity`): **revertidos**. Solo quedan
  `zone_h_cyclops.tscn`, `zone_h.tscn` y `level_01.tscn`.
- `project.godot`: los constructores lo reescriben en este
  worktree (autoload de Cyclops, pérdida de layer_names) — efecto
  del entorno, revertido; el de main queda intacto.
- Los `.import` de las texturas quedan con su `source_file`
  correcto (`res://assets/materials/muelle/…`).

## Verificación

- **Auditoría de nodos de `level_01.tscn`:** el conjunto de nodos
  con nombre es idéntico al de main salvo dos altas —
  `ZoneHDressing` y `LuzCalidaRecepcion`. Total: 501 → 798 nodos
  (+297 del vestido). Ningún objeto de juego se pierde ni se
  renombra: spawn, recepción de Miss Bunny (0, +30,5) y su
  marcador, escondites, sensores, trampas (incluido el punto del
  cuchillo en H) y rutas quedan como estaban.
- **Suite ANTES** (main `539e48d`, este worktree): VERDE, exit 0,
  66 bloques. **Suite DESPUÉS** (esta rama): VERDE, exit 0, los
  mismos 66 bloques — `test_golden` 18/18 sin regenerar,
  `test_zone_h` 21/21, `test_trap_knife` 45/45.
- **Capturas** en `~/workspace/entrada-vestida-capturas/`
  (01 llegada desde el spawn, 02 galería→muelle, 03 recepción con
  su telón, 04 muelle, 05 galería oeste), con los mismos encuadres
  de la herramienta de la muestra.

## Estado

**Rama aparcada, sin merge.** Al cerrar, main había avanzado
(merge del arreglo de orientación del cuerpo y del documento de
reglas, sesión continua de las 23:00) y su worktree estaba en uso
por otra sesión. El merge debe hacerse sobre main en reposo y con
la suite corrida sobre el resultado, como manda la orden de la
tarea. El telón de esta rama es el del NIVEL; el que trae la rama
aparcada de Miss Bunny (con su interruptor) se reconcilia en el
merge de ella, no aquí.
