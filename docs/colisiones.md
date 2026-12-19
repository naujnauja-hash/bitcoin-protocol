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
