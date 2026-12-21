# MAPA DE CONTROLES — Teclado · PS5 (DualSense) · Xbox

Implementado el 2026-12-19 en la rama `controles/gamepad-ps5-xbox`
(orden directa de Sr. Stone, 12:43 AST). Los tres esquemas conviven:
ningún binding de teclado se quitó, y los eventos de mando usan
`device = -1` (cualquier mando conectado vale: DualSense, Xbox o
genérico). Tabla tal como quedó en `project.godot` y
`scripts/player/player_controller.gd`.

| Acción | Teclado | PS5 (DualSense) | Xbox |
|---|---|---|---|
| Moverse | WASD / flechas | Stick izquierdo (analógico) | Stick izquierdo (analógico) |
| Cámara | Ratón | Stick derecho | Stick derecho |
| Correr | Shift (mantener) | L3 — pulsar el stick izquierdo (mantener) | L3 — pulsar el stick izquierdo (mantener) |
| Agacharse | Ctrl (mantener) | ○ (mantener) | B (mantener) |
| Brincar | Espacio | ✕ | A |
| Interactuar (nodos, escondites, puertas, recoger) | E | □ | X |
| EMP | F | △ | Y |
| Flipper (dominar un dron) | R | △ | Y |
| Cargar LA HALVIN-GUN (mantener; soltar = descargar) | Q (mantener) | L2 (mantener; soltar = descargar) | LT (mantener; soltar = descargar) |
| Apuntar con la pistola (mantener; solo con pistola en mano) | Clic derecho (mantener) | L2 (mantener) | LT (mantener) |
| Disparar arma convencional (GHOST / PEACEMAKER) | V / clic izquierdo | R2 | RT |
| Inventario / Rueda del arsenal (mantener; soltar confirma) | Tab | Panel táctil o L1 | View (⧉) o LB |
| Pausa | Esc | Options | Menu (☰) |

## Brinco del jugador (decisión de Sr. Stone, 2026-12-20)

Jugando la v9, Sr. Stone notó que el personaje no brincaba y
decidió que tenga la capacidad de dar brincos
(`DECISION-SALTO-DEL-JUGADOR-2026-12-20.md`). La acción nueva
`jump` entra con la misma paridad que el resto: **Espacio** en
teclado y el botón estándar de brinco de cada mando, **✕ (Cross)**
en PlayStation y **A** en Xbox (botón 0). El brinco sale
desde parado, caminando o corriendo; no se puede brincar agachado
ni escondido; su ápex (~1,18 m) supera obstáculos bajos y al caer
hace un ruido leve por el canal de ruido de siempre. La mecánica
vive en `scripts/player/player_controller.gd` (constantes
`JUMP_VELOCITY`, `LAND_NOISE_LEVEL`, `LAND_NOISE_DURATION`) y la
verifica `tools/test_jump.gd`; la paridad de la acción, la
prueba de paridad.

## Separación brinco / interactuar (decisión de Sr. Stone, 2026-12-20)

El brinco nació compartiendo el botón 0 (✕/A) con `interact`.
Ese mismo día Sr. Stone ordenó separarlos: **el brinco se queda
en ✕/A (botón 0)** e **interactuar pasa a □ en PlayStation y X
en Xbox (botón 2)**. El teclado no cambia: interactuar sigue en
**E** y el brinco en **Espacio**. La prueba de paridad verifica
la separación en los dos sentidos: el botón 2 se reconoce como
`interact` y el botón 0 ya no. (El botón 2 es también el del EMP:
□/X queda compartido entre EMP e interactuar, como antes el
botón 0 entre brinco e interactuar.)

## EMP a su botón propio (decisión de Sr. Stone, 2026-12-20)

La separación anterior dejó □/X (botón 2) compartido entre
interactuar y el EMP — la misma situación que antes existía en
el botón 0, mudada de pareja. Ese mismo día Sr. Stone ordenó
mover el EMP: **el EMP pasa a △ en PlayStation y Y en Xbox
(botón 3)**. El teclado no cambia: el EMP sigue en **F**. Con
esto, entre brinco, interactuar y EMP cada verbo queda en su
botón: **✕/A (0) brinco · □/X (2) interactuar · △/Y (3) EMP**.
La prueba de paridad verifica el movimiento en los dos
sentidos: el botón 3 se reconoce como `emp` y el botón 2 ya no.

**Solape registrado (pendiente de decisión):** el botón 3 ya
era el botón del **Flipper** (△/Y desde el mapa original), así
que el EMP y el Flipper quedan compartiendo △/Y — la pareja
compartida se mudó otra vez en vez de desaparecer. Ni el EMP
ni el Flipper se movieron más allá de esta orden; si Sr. Stone
quiere el Flipper en otro botón, es un cambio de un binding
como este.

## Apuntar con L2, disparar con R2 (decisión de Sr. Stone, 2026-12-21)

Sr. Stone dictó: «Apuntar con las pistolas L2 y para disparar
R2» (`DECISION-APUNTAR-L2-DISPARAR-R2-2026-12-21.md`). Entra
la acción nueva **`weapon_aim`** (mantener): **L2** en
PlayStation, **LT** en Xbox (eje 4) y **clic derecho** en
teclado+ratón. Disparar ya era R2/RT y V; gana el **clic
izquierdo** como alternativa, sin quitar nada.

El eje 4 ya era el de **cargar LA HALVIN-GUN**
(`weapon_charge`): los dos verbos lo comparten y **la regla
de la mano decide** — con una pistola en la mano (PEACEMAKER
o GHOST, según la rueda del arsenal) L2 **apunta**; con
cualquier otra pieza, L2 **carga** la Halvin como siempre. Es
el mismo patrón que EMP y Flipper compartiendo △/Y. Sin
pistola en mano, apuntar no hace nada. (En teclado no hay
gesto compartido: Q sigue cargando y el clic derecho apunta,
y ambos verbos conviven.)

Apuntando: la cámara se cierra sobre el hombro (brazo a
1,8 m), el paso queda topado a caminar (2,6 m/s) y aparece la
retícula de puntería. Disparar funciona apuntando o sin
apuntar (interpretación de trabajo registrada en la
decisión: apuntar mejora precisión y control, no es
requisito). Lo verifican `tools/test_aim.gd`, el §10 de la
prueba de paridad y las etiquetas de `weapon_aim` en
`tools/test_input_prompts.gd` (L2 / LT / clic derecho).

## Paridad de la rueda del arsenal (Etapa 3 — cierre, 2026-12-20)

El diseño de la rueda (`DISENO-RUEDA-ARSENAL-2026-12-19.md`) manda
mantener **L1/LB** para abrirla, pero la acción `inventory` solo
traía el panel/View (botón 4) en mando: la rueda se abría con Tab
o con panel/View, no con L1/LB. Se añadió el botón 9
(`JOY_BUTTON_LEFT_SHOULDER`) a `inventory`, **sin quitar** el
panel/View ni Tab: los tres gestos abren la rueda y soltar
confirma, que es el ciclo que `BaseLevel` ya consumía. La prueba
`tools/test_controls_parity.gd` (63 aserciones, en la suite
oficial) verifica la paridad completa: cada acción jugable con
teclado y mando, los botones concretos, los gatillos analógicos
(ejes 4/5), los sticks (0/1 y 2/3), el ciclo sintético
pulsar/soltar L1 reconocido como `inventory`, el brinco
(Espacio y botón 0 reconocidos como `jump`), la separación
brinco/interactuar (botón 2 reconocido como `interact` y
botón 0 ya no) y el EMP en su botón propio (botón 3 reconocido
como `emp` y botón 2 ya no).

## Notas de implementación

- **Movimiento analógico real:** las acciones `move_*` reciben el
  stick izquierdo como `InputEventJoypadMotion` (ejes 0/1, zona
  muerta 0.2, la misma de todo el mapa) y el controlador ya leía el
  movimiento con `Input.get_vector`, así que la magnitud del stick
  manda: inclinar poco = andar despacio.
- **Cámara:** acciones nuevas `look_left/right/up/down` (stick
  derecho, ejes 2/3) aplicadas en `_process` con sensibilidad propia
  (`gamepad_sensitivity = 2.2` rad/s), con el mismo sentido que el
  ratón y activas también dentro de un escondite. El ratón no cambia.
- **Gatillos (semántica verificada en el código antes de bindear):**
  `weapon_charge` se consume en `base_level.gd` con
  `is_action_pressed` → empezar a cargar e `is_action_released` →
  descargar; un eje analógico genera ambos eventos al cruzar la zona
  muerta (0.2), así que **mantener L2/LT carga y soltarlo descarga**,
  idéntico a Q. `weapon_fire` se consume con `is_action_pressed`
  (niveles 008, 009 y 011–018): **apretar R2/RT dispara**, idéntico
  a V. No hizo falta ningún ajuste de código para los gatillos.
- **Pendiente (no forzado):** los textos de ayuda del HUD siguen
  mostrando la tecla («[E] …», «Pulsa E para salir») — son ~40
  apariciones en 16 archivos y las captura la huella dorada; mostrar
  el botón del último dispositivo usado exige un helper de prompts
  con memoria de dispositivo y tocar todos los sitios. Queda anotado
  para una tarea propia.
