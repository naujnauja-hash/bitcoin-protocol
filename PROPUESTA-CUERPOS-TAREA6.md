# PROPUESTA DE CUERPOS FÍSICOS — FASE 1.5, TAREA 6 (paso 1)

**Fecha:** 2026-12-19 · **Rama:** `fase1-5/cuerpos`
**Estado:** propuesta escrita y registrada. Por la **AUTORIZACIÓN DE
EJECUCIÓN de Sr. Stone (2026-12-19 12:24 AST, «Haz todo lo que tengas
que hacer. Yo confío en ti»)** esta propuesta ya **no es una puerta de
espera**: es una entrega con evidencia. La implementación procede en
las sesiones siguientes bajo esa autorización, en el orden y con las
reglas de esta propuesta. Lo que sigue siendo de Sr. Stone es el
diseño que él dicta (habilidades, aspecto, roster); esta propuesta no
toca nada de eso: solo da cuerpo físico a lo que ya existe.

**Línea base de la sesión (antes de cualquier cambio, sobre `main`):**
suite oficial `./tools/run_tests.sh` → **VERDE, exit 0 — 135
aserciones + huella dorada 18/18 + prioridad 125/125 + rodeo 9/9,
0 errores de NavigationServer**.

---

## 1. Inventario auditado (verificado en código, 2026-12-19)

Solo hay **2 `CharacterBody3D`** en todo el juego: el jugador
(`scripts/player/player_controller.gd`, capa 2, máscara 13, cápsula
r=0.35 h=1.8) y el Banco Central (`scripts/ai/central_bank.gd`,
capa 3 — valor serializado 4 —, máscara 3, cápsula r=0.4 h=2.3,
`NavigationAgent3D` con guarda de primera sincronización de la
Tarea 5). Todo lo demás es `Node3D` movido por código
(`global_position += dir * step`), sin colisión ni navegación:

| Tipo | Scripts | Líneas | Patrón de movimiento actual |
|---|---|---|---|
| Jefes (7) | `bank_boss.gd` (70), `broadcaster.gd` (75), `oil_king.gd` (70), `arms_broker.gd` (70), `harvest_lord.gd` (70), `technocrat.gd` (94), `president.gd` (94) | 543 | Idéntico en los 7: objetivo fijado por el nivel (`set_target`) o patrulla entre puntos autorales; paso directo hacia el destino, `look_at` al moverse. Sin percepción propia salvo la que le da su sistema puro. |
| Secuaces (2) | `auditor.gd` (167), `sentence.gd` (134) | 301 | El mismo patrón de paso directo. Auditor: vigila por radio/ocultación y reporta la última posición vista. Sentence: persigue la última posición vista y captura a 1.7 m como el Banco. |
| Drones (3 clases, 1 base) | `scout_drone.gd` (279, base), `hunter_drone.gd` (64, hereda de Scout), `guardian_drone.gd` (45, hereda de Scout) | 388 | Scout mueve el cuerpo en el plano XZ hacia patrulla / ruido oído / última posición vista, con altura de vuelo (`hover_height` 2.3; Hunter 2.0) gestionada por `move_toward` en Y. Detección por distancia + raycast de línea de vista. Estados: `disabled` (EMP), `flipped` (Flipper, aliado), `destroyed`, `incapacitated` (arsenal). |

**Hecho estructural decisivo:** estos cuerpos **no nacen de escenas
propias**: los crean los builders `tools/build_level*.gd` como
`Node3D.new()` + `set_script(...)` (`_build_drone` en los 18 builders;
`_build_hunter` en los builders 04–18; `_build_bank_boss` en el 03;
`_build_broadcaster` en el 06; `_build_oil_king` + `_build_auditor`
en el 09; `_build_auditor` en el 08/12/18; `_build_arms_broker` en el
12; `_build_harvest_lord` + `_build_guardian` en el 15;
`_build_guardian` en el 10/14; `_build_technocrat`,
`_build_president`, `_build_sentence` y `_build_auditor` en el 18).
Por tanto, cambiar el `extends` de un script **exige** que su builder
cree la raíz como el nuevo tipo de cuerpo; si no, la escena no
compila/carga. La migración es siempre **script + builders + niveles
regenerados**, nunca solo el script. (En la Tarea 4 los builders no se
tocaron por condición expresa de Sr. Stone; esa condición era de la
Tarea 4 y no aplica aquí: la Tarea 6, paso 2–3, no se puede hacer sin
tocar los constructores de estos cuerpos.)

## 2. Decisión por tipo

### 2.1 Jefes y secuaces → `CharacterBody3D` + `NavigationAgent3D` (capa 3)

- **Cuerpo:** `CharacterBody3D`, modo de movimiento por defecto
  (con suelo), `floor_snap_length` 0.3 y `floor_max_angle` por
  defecto. Es el mismo cuerpo que ya funciona en el Banco Central:
  mismo patrón probado, mismo `move_and_slide()`, misma guarda de
  primera sincronización del mapa (Tarea 5).
- **Capa/máscara (docs/colisiones.md):** capa 3 `enemigos_cuerpo`
  (valor serializado **4**), máscara **3** (1 `mundo_estatico` +
  2 `jugador`): chocan con el mundo y con el jugador, **no entre
  ellos** (la evitación entre enemigos es por navegación, no por
  empuje físico, igual que hoy decide la matriz).
- **Forma:** `CapsuleShape3D` con el origen a ras de suelo, como el
  Banco: radio 0.4 y altura 2.0 para Auditor, Sentence, Broadcaster,
  Oil King, Arms Broker, Harvest Lord, Technocrat y President;
  **Bank Boss: radio 0.55, altura 2.0** (su malla es ancha:
  esfera r=0.62 escalada ×1.25 en X; una cápsula de 0.4 lo dejaría
  atravesar esquinas con los hombros visuales fuera).
- **Navegación:** un `NavigationAgent3D` hijo por cuerpo, con los
  mismos valores del Banco (`path_desired_distance` 0.6,
  `target_desired_distance` 0.8, `max_speed` 6.0) y
  `avoidance_enabled = false` en esta tarea: el Banco ya corre así
  por defecto y activar evitación RVO cambiaría trayectorias y
  tiempos de llegada que las pruebas actuales miden; la evitación
  queda anotada como mejora posterior, fuera de la Tarea 6.
- **Movimiento:** el destino sigue siendo el que manda hoy (objetivo
  del sistema del nivel o punto de patrulla autoral, paso 3 de la
  tarea); lo que cambia es el desplazamiento: en vez de
  `global_position += dir * step`, el cuerpo fija
  `nav_agent.target_position = destino`, toma
  `get_next_path_position()`, pone `velocity` horizontal a la
  velocidad propia de cada clase (se conservan los valores actuales:
  jefes 3.0–3.2, Auditor 3.0, Sentence patrulla 2.2 / persecución 4.2)
  y llama `move_and_slide()`. Sin ruta o sin sincronizar: velocidad
  cero ese frame (misma guarda que el Banco). Los umbrales de llegada
  actuales (0.15 / 0.8 / 1.2 según clase) se conservan, evaluados
  sobre la distancia plana al destino final, no al siguiente punto
  de ruta.
- **Por qué no `Area3D`:** un área detecta solapes pero no impide
  atravesar paredes; habría que resolver el desplazamiento a mano y
  se reinventaría `move_and_slide` peor. **Por qué no
  `AnimatableBody3D`/`RigidBody3D`:** nadie los empuja ni necesitan
  inercia física; su movimiento es dirigido por IA, que es
  exactamente el caso de `CharacterBody3D`.

### 2.2 Drones → `CharacterBody3D` volador (capa 4). NO `Area3D`

- **Cuerpo:** `CharacterBody3D` con
  `motion_mode = MOTION_MODE_FLOATING` (sin gravedad ni snap al
  suelo), porque el dron ya vuela a altura controlada por código
  (Scout 2.3, Hunter 2.0, Guardian en órbita a ~2.6) y debe chocar
  también en vertical (techos bajos, pasarela del 004).
- **Capa/máscara:** capa 4 `drones` (valor serializado **8**),
  máscara **3** (1 `mundo_estatico` + 2 `jugador`), como manda la
  matriz de `docs/colisiones.md`.
- **Forma:** `SphereShape3D` radio **0.45** (la malla del cuerpo es
  una esfera r=0.42; 0.45 da margen sin inflar el dron), centrada en
  el origen del nodo (el dron ya vive a su altura de vuelo; no hay
  desplazamiento de forma como en los cuerpos de suelo).
- **Sin `NavigationAgent3D` en los drones en esta tarea.** Justificación:
  (a) los drones vuelan **por encima** de gran parte de la geometría
  baja que la navmesh horneada de suelo recorta (racks, maquinaria
  de loop), así que la ruta de suelo les cerraría pasos que hoy son
  legítimos en vuelo; (b) su corrección pedida por la tarea es que el
  **desplazamiento respete colisiones**, y eso lo da
  `move_and_slide()` en modo flotante: el dron sigue yendo directo a
  su destino autoral (patrulla / ruido / última posición vista),
  pero una pared alta, una columna o una puerta cerrada ya lo
  detienen/deslizan en vez de ser atravesados. Darles navegación
  aérea real (grafo 3D o navmesh de vuelo) es otro sistema, no
  existe en Godot como navmesh 3D, y queda **fuera** de la Tarea 6,
  anotado como limitación conocida: un dron puede quedarse apoyado
  contra un obstáculo alto sin rodearlo; su lógica de patrulla
  avanza al siguiente punto por proximidad/tiempo como hoy hace el
  nivel con los destinos inalcanzables, y ningún nivel actual pone
  un destino de dron tras un muro de altura completa sin vano.
- **Movimiento:** se sustituye `global_position += dir * step` por
  `velocity = dir * speed` (con la Y de vuelo gestionada como hoy:
  `move_toward` hacia `hover_height` incorporado a la velocidad
  vertical) + `move_and_slide()`. Al quedar `disabled` (EMP),
  `destroyed` o `incapacitated`, velocidad cero y sin llamada de
  movimiento — y el cuerpo pasa a no bloquear: ver §3.
- **Por qué no `Area3D` con movimiento por código (la otra opción
  que la tarea pedía justificar):** el `Area3D` solo *avisa* de
  solapes; el dron seguiría atravesando la pared el frame en que se
  detecta el solape y habría que inventar la respuesta (retroceso,
  deslizamiento) a mano, con riesgo de atascos y de romper la
  detección por raycast que ya funciona. El `CharacterBody3D`
  flotante da la respuesta de colisión del motor, probada, y
  conserva intacta la identidad del nodo raíz (grupos
  `electronic_enemies`/`ally_drones`, señales, API pública), que es
  lo que EMP, Flipper, el arsenal y las pruebas usan.

## 3. Reglas comunes a todos los cuerpos nuevos

1. **Estados sin cuerpo activo:** cuando un jefe queda `defeated`,
   un secuaz/dron `incapacitated` o un dron `destroyed`, su
   `CollisionShape3D` se desactiva (`disabled = true`) y su capa se
   pone a 0 en el mismo método que hoy marca el estado
   (`mark_defeated()`, `incapacitate()`, `damage_ally()` al llegar
   a 0): un cuerpo caído no debe bloquear una puerta ni la ruta del
   jugador. Un dron `disabled` por EMP **conserva** su colisión
   (sigue siendo un objeto físico caído en el sitio; el EMP dura
   segundos y reactivar formas en bucle invita a solapes).
2. **Capturas y contactos se quedan como están:** la captura de
   Sentence (1.7 m) y la del Banco se siguen decidiendo por
   distancia en su lógica, no por contacto físico — el contacto
   físico nuevo (máscara con capa 2) es para no atravesarse, no
   para cambiar las reglas de captura ya probadas.
3. **Las teletransportaciones de las pruebas:** fijar
   `global_position` en un `CharacterBody3D` sigue funcionando,
   pero si el punto cae dentro de un colisionador, el primer
   `move_and_slide()` lo expulsa. Las aserciones que colocan drones
   junto al jugador se revisan en la migración de cada tipo: si una
   falla por expulsión, se ajusta **el punto de colocación de la
   prueba** a un punto libre equivalente y se anota — nunca se
   «arregla» la aserción (regla del Prompt 0).
4. **Huella dorada y suite tras cada tipo:** la migración va de un
   tipo por vez con suite completa tras cada uno (paso 2 de la
   tarea). Si la huella de un bloque cambia por el nuevo cuerpo, se
   detiene ese tipo, se revierte y se anota, como en la Tarea 4.
5. **Builders y regeneración:** cada tipo migrado regenera solo los
   niveles que lo contienen, verificando conteo de nodos antes/
   después (solo puede crecer en los hijos nuevos: forma de
   colisión y, en jefes/secuaces, el `NavigationAgent3D`) y que la
   geometría del nivel no cambia. Tras regenerar, la navmesh
   horneada **no** se rehace: los cuerpos nuevos no son geometría
   estática y no entran en el horneado (máscara de parseo = capa 1).

## 4. Orden de migración propuesto (paso 2, sesiones siguientes)

1. **Scout** (base de drones; Hunter y Guardian heredan el cuerpo
   sin tocar su código salvo el builder) — builders: los 18.
2. **Auditor** (secuaz con más bloques: 008, 09
...[truncated 3077 chars]