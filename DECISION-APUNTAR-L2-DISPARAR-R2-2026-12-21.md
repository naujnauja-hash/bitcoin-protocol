# DECISIÓN — APUNTAR CON L2, DISPARAR CON R2 (2026-12-21)

## La regla dictada

Sr. Stone, jugando, dictó hoy 2026-12-21 la regla de controles
de las pistolas:

> «Apuntar con las pistolas L2 y para disparar R2»

## El mapa que queda

| Verbo | PlayStation | Xbox | Teclado + ratón |
|---|---|---|---|
| Apuntar (mantener) — acción nueva `weapon_aim` | **L2** (eje 4) | **LT** (eje 4) | **Clic derecho** (mantener) |
| Disparar — acción `weapon_fire` (ya existía) | **R2** (eje 5) | **RT** (eje 5) | **V** (ya existía) + **clic izquierdo** (nuevo) |

Ningún binding existente se quita: disparar ya era R2/RT y V;
lo nuevo es el verbo **apuntar** y el clic izquierdo como
alternativa de disparo. Las etiquetas de ayuda salen del
sistema de avisos por dispositivo (`InputPrompts`): la acción
`weapon_aim` se nombra **L2** en PlayStation, **LT** en Xbox y
**clic derecho** en teclado, derivadas del InputMap real.

## Comportamiento al apuntar

Con una pistola en la mano y `weapon_aim` mantenido:

- la cámara se cierra más sobre el hombro (el brazo pasa de
  3,4 m a 1,8 m: `camera_aim_distance` en el controlador);
- el jugador se mueve **a velocidad de caminar** (2,6 m/s):
  apuntando no se corre;
- aparece la **retícula de puntería** en el centro de la
  pantalla (etiqueta propia del HUD, creada por código como
  la de proximidad: no toca las escenas ni la huella dorada);
- al soltar, todo vuelve al estado normal.

Disparar funciona **apuntando o sin apuntar**, con el mismo
gesto de siempre (R2 / clic izquierdo / V).

## Relación con la REGLA DE LA MANO

Apuntar y disparar aplica a **las pistolas**: PEACEMAKER,
GHOST y las futuras armas de fuego que se lleven en la mano.
La pieza en mano la decide la rueda del arsenal
(`ArsenalSystem.selected`), como manda la regla de la mano.

El eje 4 (L2/LT) ya era el gesto de **cargar LA HALVIN-GUN**
(acción `weapon_charge`). No hay conflicto: es el mismo patrón
que EMP y Flipper compartiendo △/Y — **el botón activa lo que
la mano lleva**:

- **pistola en mano** → L2/LT **apunta** (la carga de la
  Halvin no se atiende en ese gesto);
- **LA HALVIN-GUN en mano** (o cualquier otra pieza) →
  L2/LT **carga** la Halvin, como hasta hoy.

El reparto es solo del gesto del mando: en teclado no hay
gesto compartido — **Q sigue cargando y el clic derecho
apunta**, dos gestos distintos que conviven como siempre.

**Sin pistola en mano, apuntar no hace nada**: ni cámara, ni
velocidad, ni retícula.

## Interpretaciones de trabajo (corregibles por Sr. Stone)

1. **Apuntar NO es requisito para disparar.** Apuntar mejora
   precisión y control (cámara cerrada, paso de caminar,
   retícula); el disparo sin apuntar sigue existiendo con el
   mismo efecto de hoy. Sr. Stone no dictó que el disparo
   exija apuntar, así que no se le impone.
2. **LA HALVIN-GUN no apunta con L2**: su L2 es la carga
   (sistema ya construido y probado). Si Sr. Stone quiere que
   la Halvin también apunte, hará falta otro gesto para
   cargar, y es su decisión.
3. En los bloques antiguos (002–018, contenido congelado) el
   verbo apuntar no se conecta: su `weapon_fire` sigue como
   estaba y su L2 sigue siendo la carga. La conexión vive en
   el Bloque 001 (el sistema de arsenal con regla de la mano);
   cuando un bloque futuro use ese sistema, hereda el verbo.

## Implementación

- `project.godot`: acción nueva `weapon_aim` (eje 4 + clic
  derecho) y clic izquierdo añadido a `weapon_fire`.
- `scripts/player/player_controller.gd`: estado `is_aiming`
  (lo alimenta `aim_pistol_in_hand`, que fija el nivel, como
  `is_charging_weapon`), tope de velocidad al caminar,
  `camera_aim_distance` y su aplicación en `_update_camera`.
- `scripts/levels/base_level.gd`: virtual `_hand_is_pistol()`
  (la mano manda), sincronización por tick de
  `aim_pistol_in_hand` y de la retícula del HUD, y puerta de
  la carga: con pistola en mano, el gesto `weapon_charge` no
  arranca la carga de la Halvin.
- `scripts/levels/level_01.gd`: `_hand_is_pistol()` desde el
  ArsenalSystem (seleccionada = peacemaker o ghost, y se
  tiene).
- `scripts/ui/level_hud.gd`: retícula de puntería
  (`set_aim_reticle`), creada en `setup()` como la etiqueta
  de proximidad.
- `scripts/ui/input_prompts.gd`: la etiqueta de teclado cae
  al botón del ratón cuando la acción no tiene tecla (así
  `weapon_aim` se nombra «Clic derecho» en teclado).

## Pruebas

- `tools/test_controls_parity.gd` §10: la acción `weapon_aim`
  existe con eje 4 y clic derecho; el eje 4 se reconoce como
  `weapon_aim` Y como `weapon_charge` (compartido: la mano
  decide); el clic izquierdo se reconoce como `weapon_fire`
  y la V sigue; el eje 5 no es `weapon_aim`.
- `tools/test_input_prompts.gd`: etiquetas de `weapon_aim`
  (L2 / LT / Clic derecho) y de `weapon_fire` en teclado (V,
  sin cambio).
- `tools/test_aim.gd` (nueva, en la suite oficial): con el
  jugador real — sin pistola en mano apuntar no activa nada;
  con pistola, apuntar entra y sale, la cámara se cierra y
  vuelve, la velocidad queda topada a caminar apuntando y
  corre de nuevo al soltar; la retícula del HUD se enciende
  y se apaga.
