# Rastreo — usos de la posición real del jugador en scripts/ai/, scripts/managers/ y scripts/drones/

**Fase 1.5, Tarea 3 (2026-12-18).** Comando: `grep -rn "_player.global_position\|player.global_position" scripts/ai/ scripts/managers/ scripts/drones/`

Arreglado en esta tarea: `scripts/ai/central_bank.gd::get_chase_target()` decidía la intercepción con `_player.global_position` (conocimiento mágico). Ahora decide solo con `last_known_position`.

## Lista completa (solo reporte; no se arregla nada más en esta tarea)

| Archivo:línea | Uso | Clasificación |
|---|---|---|
| ai/central_bank.gd:220 | `player_spotted(_player.global_position)` dentro de la comprobación de visión | Percepción misma (solo tras pasar visión/raycast): legítimo |
| ai/central_bank.gd:228 | Distancia de captura física | Contacto físico, no decisión: legítimo |
| ai/central_bank.gd:246, 259 | Vector y raycast de visión hacia el jugador | Percepción misma: legítimo |
| ai/sentence.gd:65, 67 | Comprobación de visión del secuaz Sentence y registro de `last_known_position` | Percepción misma: legítimo |
| ai/sentence.gd:76 | Distancia de captura | Contacto físico: legítimo |
| drones/scout_drone.gd:190 | Vector de visión del Scout | Percepción misma: legítimo |
| drones/scout_drone.gd:226 | Ancla de seguimiento del dron ALIADO (Flipper) junto al jugador | Dron propio del jugador: por diseño |
| drones/scout_drone.gd:262, 266, 273 | Distancia/raycast de visión y `player_spotted` al Banco | Percepción misma: legítimo |
| drones/hunter_drone.gd:55 | Distancia del pulso de expulsión de escondites | Percepción por proximidad (radio del pulso): legítimo |

**Conclusión del rastreo:** fuera del caso arreglado, ningún uso restante toma decisiones de IA con la posición real sin pasar por un canal de percepción (visión, raycast, radio o contacto). scripts/managers/ no contiene ningún uso.
