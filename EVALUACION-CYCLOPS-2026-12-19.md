# EVALUACIÓN — Cyclops Level Builder para BITCOIN PROTOCOL

**Fecha:** 2026-12-19 · **Política:** «Open source primero» (POLITICA-OPEN-SOURCE-2026-12-19.md)
**Veredicto: SÍ SIRVE** para construir la cáscara de LA BÓVEDA DE LOS DEUDORES,
con la versión **1.0.2 fijada** y con la regla de convertir cada zona a malla
estándar de Godot al cerrarla (ruta de salida probada, ver §4).

La evaluación se hizo sobre una copia desechable del proyecto
(`~/workspace/evaluacion-cyclops/proyecto/`); el proyecto real no se tocó.

---

## 1. Versión de Godot del proyecto → versión de Cyclops elegida

- **El proyecto corre en Godot 4.3 estable.** Evidencia: `project.godot`
  declara `config/features=PackedStringArray("4.3", "Forward Plus")`;
  FASE-1.5-CIMIENTOS.md fija «Godot 4.3» como contexto; el informe de
  auditoría registra las mediciones con «Godot 4.3 estable del propio
  proyecto»; el binario usado es `Godot_v4.3-stable_linux.x86_64`.
- **Cyclops elegido: 1.0.2** (release oficial `v1.0.2` de
  github.com/blackears/cyclopsLevelBuilder, asset
  `cyclops_level_builder_1_0_2.zip`, 1.488.660 bytes).
  - Por qué: el README oficial ata cada versión a su Godot — **1.0.2 sirve
    para Godot 4.2 en adelante**; la línea **1.5.x exige Godot 4.7+** y es
    incompatible con nuestro 4.3.
  - Licencia: **MIT** (verificada en la fuente y en el `LICENSE.md` del
    paquete descargado).

## 2. Instalación en la copia (reproducible)

1. `addons/cyclops_level_builder/` copiado desde el zip oficial.
2. Plugin habilitado en `project.godot`:
   `[editor_plugins] enabled=PackedStringArray("res://addons/cyclops_level_builder/plugin.cfg")`.
3. Autoload `CyclopsAutoload` →
   `res://addons/cyclops_level_builder/cyclops_global_scene.tscn`. En la
   1.0.2 el propio plugin lo registra al habilitarse en el editor
   (`add_autoload_singleton` en su script principal); en la copia se escribió
   a mano con esos mismos valores por ser un entorno sin GUI.
4. Importación headless con el Godot 4.3 del proyecto:
   - 1.ª pasada: errores «No loader found» sobre el arte propio del addon
     (sus PNG/SVG/GLB aún importándose cuando el plugin los carga) —
     artefacto de orden de primera importación.
   - **2.ª pasada: 0 errores. 3.ª pasada (tras añadir la escena de prueba):
     0 errores.**

## 3. Prueba real — sala blockout con puerta

Sala de 10 × 10 m construida con 7 bloques Cyclops (suelo, muro norte en dos
tramos + dintel dejando **puerta de 1,0 × 2,1 m**, muros sur/este/oeste),
creados por el **mismo camino de datos que usa el editor**
(`ConvexVolume.init_block(bounds)` → `to_convex_block_data()`, idéntico a
`CommandAddBlock.do_it()`), guardada como escena y recargada en una corrida
normal del motor. Cuerpo de prueba: `CharacterBody3D` con cápsula
(r = 0,3, h = 1,8), capa 2 «jugador» contra capa 1 «mundo_estatico», las
capas del propio proyecto. **15/15 comprobaciones PASS, 0 errores de script:**

| # | Comprobación | Resultado |
|---|---|---|
| a1 | El bloque nace con cuerpo físico | `StaticBody3D` creado por el propio `CyclopsBlock` en `_ready()`, con `ConvexPolygonShape3D` |
| a2 | El cuerpo cae y se apoya en el suelo-bloque | apoya en **y = 0,900** (centro de la cápsula sobre el suelo en y = 0) |
| a3 | El muro detiene el cuerpo | se detiene en **z = −4,300** = cara interior (−4,6) + radio de la cápsula (0,3), exacto |
| a4 | La puerta deja pasar | cruza el vano y llega a **z = −5,80** |
| b1 | Material asignable y persistente | `materials[0]` = el `StandardMaterial3D` de prueba tras guardar y recargar la escena |
| b2 | La malla generada lleva el material | 1 superficie con material en superficie |
| c1 | La escena se guarda y recarga | `sala_prueba.tscn` (12.203 B) carga e instancia sin errores |

## 4. Ruta de salida — «Convert To Godot Mesh» (probada)

La 1.0.2 trae la acción de editor **Convert To Godot Mesh**
(`actions/action_convert_to_mesh.gd`): por cada bloque produce un `Node3D`
con `MeshInstance3D` estándar + cuerpo (`StaticBody3D` según el tipo de
colisión) con `CollisionShape3D`/`ConvexPolygonShape3D` — **nodos puros de
Godot, sin dependencia del addon**. Se replicó su `clone_branch` sobre la
sala de prueba: **7/7 bloques convertidos**, y el cuerpo de prueba volvió a
caer y chocar **con valores idénticos** (suelo y = 0,900; muro z = −4,300).

## 5. Convivencia con nuestro pipeline

Con el addon instalado y la escena Cyclops dentro del proyecto, la **suite
oficial completa (`tools/run_tests.sh`) quedó VERDE** en la copia:
135 aserciones en 18 escenas + huella dorada 18/18 + prioridad 125/125 +
rodeo 9/9 + drones 13/13 + Auditor 10/10 + Sentence 10/10 + Bank Boss 10/10.

## 6. Riesgos y mitigaciones

1. **Las actualizaciones de Cyclops pueden romper escenas** (el propio autor
   lo advierte; la 1.5.0 cambia el formato de datos de los bloques).
   → *Mitigación:* versión **fijada en 1.0.2**, prohibido actualizar a mitad
   de producción; cada zona se convierte a malla estándar al cerrarse (§4),
   así el nivel terminado no depende del addon en tiempo de ejecución.
2. **Acoplamiento a la versión del motor:** si el proyecto saltara a
   Godot 4.7+, Cyclops exigiría saltar a 1.5.x con su cambio de formato.
   → *Mitigación:* la misma conversión por zona; el addon es herramienta de
   construcción, no cimiento.
3. **Mantenedor único** (Mark McKay), proyecto activo (commits recientes,
   ~1.600 estrellas). El riesgo se acota con la ruta de salida del punto 1.
4. **Observado (no bloqueante):** en una corrida con script suelto (`-s`,
   modo SceneTree) varios scripts *de editor* del addon dieron
   «Identifier not found: CyclopsAutoload» al compilar; en la **corrida
   normal del juego: 0 errores**. Son scripts de la interfaz del editor que
   referencian el singleton; las clases de ejecución (`CyclopsBlock`,
   `ConvexVolume`) funcionan limpias. Al integrar, abrir el proyecto una vez
   en el editor real y confirmar que el plugin activa sin errores.
5. Avisos «invalid UID» del arte interno del addon (cae a la ruta de texto):
   ruido benigno del empaquetado upstream.
6. **Alcance honesto de esta evaluación:** entorno headless, sin GUI — los
   bloques se crearon por el camino de datos del propio addon (el mismo que
   ejecuta su comando de editor), no arrastrando con el ratón. Lo probado:
   datos, ejecución, colisión, materiales, conversión, guardado e
   importación, y la suite. Lo no probado: la ergonomía del arrastre en el
   editor visual.

## 7. Plan de uso — Etapa 1 de construcción (tras cerrar la Fase 1.5)

1. Integrar el addon **fijado en 1.0.2** en su propia rama; suite verde
   antes de mergear (protocolo de la política open source).
2. Construir la cáscara zona a zona según DISENO-MAPA-BLOQUE-001 (losa
   104 × 96 m; zonas H, I, J, K, L) con bloques Cyclops en capa 1
   («mundo_estatico»), snap de rejilla del addon y los materiales del
   proyecto. Los bloques nacen con colisión: desaparece de raíz la clase de
   fallo «pared sin cuerpo» que Sr. Stone encontró jugando.
3. **Al cerrar cada zona: Convert To Godot Mesh** → rehornear la navmesh →
   suite + diagnóstico de muros en verde → siguiente zona.
4. El núcleo validado de 2.592 m² no se reconstruye con Cyclops: se conserva
   como está; Cyclops es solo para la cáscara nueva.

**Evidencia en la copia de evaluación:** `evaluacion/build_sala.gd`,
`evaluacion/test_runner.gd` / `test_runner.tscn`,
`evaluacion/sala_prueba.tscn`, `evaluacion/material_prueba.tres`
(en `~/workspace/evaluacion-cyclops/proyecto/`).
