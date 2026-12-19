# COLISIONES — BITCOIN PROTOCOL (Fase 1.5, Tarea 5)

Definición oficial de capas de colisión 3D, nombradas en `project.godot`
(`[layer_names] 3d_physics`). Este documento es la matriz que manda:
quién está en qué capa y quién choca con quién.

## Capas

| Capa | Nombre | Quién la usa |
|---|---|---|
| 1 | `mundo_estatico` | Geometría del nivel: suelos, muros, pilares, racks, maquinaria (el `StaticBody3D` World de los builders y los cuerpos estáticos de puertas/ventanas) |
| 2 | `jugador` | El cuerpo del jugador (`CharacterBody3D`) |
| 3 | `enemigos_cuerpo` | Banco Central y, cuando tengan cuerpo (Tarea 6), jefes y secuaces |
| 4 | `drones` | Scout, Hunter y Guardian cuando tengan cuerpo (Tarea 6); hoy se mueven por código |
| 5 | `interactuables` | Nodos, estaciones, controles y pickups detectables por proximidad/área |
| 6 | `escondites` | Áreas de escondite (armarios, mesas) |
| 7 | `bloquea_vision` | Geometría que corta la línea de visión de la percepción (visión real, nunca mágica) |
| 8 | `triggers` | Zonas y sensores de suelo que disparan eventos sin bloquear el paso |

## Matriz — quién choca con quién (diseño objetivo de la Tarea 5)

- **Jugador (2)** choca con: mundo_estatico (1), enemigos_cuerpo (3),
  drones (4). No choca físicamente con interactuables, escondites ni
  triggers: los detecta por área/proximidad.
- **Enemigos con cuerpo (3)** chocan con: mundo_estatico (1) y
  jugador (2). Entre ellos no se bloquean (evitación por navegación).
- **Drones (4)** chocan con: mundo_estatico (1) y jugador (2).
- **Mundo estático (1)** es chocado por 2, 3 y 4; no inicia colisiones.
- **Interactuables (5), escondites (6) y triggers (8)** son áreas de
  detección: no bloquean el movimiento de nadie.
- **bloquea_vision (7)** no es una colisión física: la leen los rayos de
  percepción (visión del Banco, drones y secuaces).

## Estado de la asignación (honesto, por incrementos)

- **2026-12-19 (esta sesión):** capas nombradas en `project.godot` y
  esta matriz creada. La asignación en los builders (paso 2 de la
  Tarea 5) y la navmesh horneada (paso 3) quedan como siguiente
  incremento de la misma tarea: hoy todos los cuerpos siguen en la
  capa 1 / máscara 1 por defecto, que es exactamente el estado que
  esta matriz viene a sustituir. Ningún comportamiento cambia todavía
  por las capas.
- La navmesh horneada (paso 3) usará `collision_mask = capa 1`
  (mundo_estatico) como manda la tarea.
- **2026-12-19 (sesión 11:30, paso 2 HECHO):** asignación aplicada en
  los 18 builders y niveles regenerados: todo `StaticBody3D` de
  builder (mundo, puertas de persecución, ventanas, maquinaria de
  loop, cuerpos de jefe/área propios) queda en capa 1
  (`mundo_estatico`) con máscara 0; el jugador queda en capa 2 con
  máscara 13 (capas 1+3+4) y el Banco Central en capa 3 con máscara
  3 (capas 1+2), ambos en las escenas compartidas
  `player.tscn`/`central_bank.tscn`. Verificado: conteo de nodos por
  nivel idéntico antes/después (001:250 … 018:369) y suite en verde.
  Nota: `collision_layer = 1` no se serializa en las `.tscn` por ser
  el valor por defecto; lo visible en las escenas es
  `collision_mask = 0` en los cuerpos estáticos y las capas/máscaras
  del jugador y del Banco. Drones, jefes y secuaces siguen sin cuerpo
  (eso es la Tarea 6): sus capas (4 y 3) quedan definidas y a la
  espera. Quirk detectado: `tools/builder9.tscn` apunta al script del
  nivel 10 (construye `level_10.tscn`); el nivel 09 se regeneró con
  una escena temporal equivalente a su builder, retirada tras el uso.
- **2026-12-19 (sesión 11:30, paso 5 HECHO):** retirada la excepción
  del error de NavigationServer en `tools/run_tests.sh`: desde ahora
  «before first map synchronization» hace fallar la suite.
- **2026-12-19 (sesión 12:00, pasos 3 y 6 HECHOS):** navmesh
  HORNEADA desde la geometría real en los 18 niveles con la
  herramienta `tools/bake_navmeshes.tscn` (flujo de construcción:
  builders → esta herramienta; los builders siguen emitiendo la
  rejilla como base y sin este paso la escena queda con la rejilla).
  Método: el nivel se instancia dentro del árbol con el proceso
  desactivado, se parsean los colisionadores estáticos
  (`PARSED_GEOMETRY_STATIC_COLLIDERS`, `geometry_collision_mask = 1`
  = mundo_estatico, raíz = el propio nivel) y se hornea síncrono con
  `bake_from_source_geometry_data` (cell_size/cell_height 0.25,
  agent_height 2.0, agent_radius 0.4 = radio del Banco). La malla se
  aplica sobre una instancia fuera del árbol para no empaquetar los
  nodos de UI que el `_ready` crea en tiempo de ejecución.
  Resultado por nivel: 218–308 vértices y 220–330 polígonos (Recast
  fusiona las zonas planas y talla muros, pilares, racks y
  maquinaria). Enlaces `NavigationLink3D` del Protocol Loop en la
  columnata norte (z=-16): puertas x=±4 con `travel_cost` 1.5 (el
  Banco puede forzarlas) y ventanas x=±20 con `travel_cost` 10 (el
  Banco no puede saltarlas: el coste alto hace que la ruta prefiera
  los vanos abiertos de x=±12). Conteo de nodos verificado por nivel:
  solo crece en los 4 enlaces. **Paso 6:** prueba nueva
  `tools/test_nav_detour.tscn` integrada en `tools/run_tests.sh` —
  en 001, 005 y 014 la ruta entre (0,0,-10) y (0,0,-22) rodea el
  pilar de x=0 cruzando la columnata solo por los vanos (9/9
  aserciones). Contra la rejilla antigua la misma prueba fallaba
  (ruta recta por el pilar, largo 12.0 = distancia recta).
