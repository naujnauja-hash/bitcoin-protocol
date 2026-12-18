# APROBACIÓN — LOTE 007–012 Y ORDEN PARA EL LOTE FINAL 013–018

**Sr. Stone · 2026-12-18**

1. Lote 007–012 y etapa A+: APROBADOS. Ganchos nuevos aprobados (_extra_objective_lines_early, _can_open_final, _on_exit_blocked_level, _try_level_interact_after_pickups, _effective_player_noise, _on_frankenstein_discharged_level). Registra esta aprobación.

2. ANTES del lote final — ampliar la prueba de prioridad (commit propio):
   - Agrega a tools/test_priority.gd casos para cada nivel con interacción propia en la cadena: 007, 008, 009, 010, 011, 012.
     · Interacciones mid: con una estación del Arsenal Y el control propio en radio → gana la estación; solo el control en radio → se usa el control.
     · 011 y 012 (after_pickups): con un pickup del Arsenal Y la PEACEMAKER en radio → gana el pickup; con la PEACEMAKER Y una estación en radio → gana la PEACEMAKER; solo la PEACEMAKER → se recoge.
     · 009: comprueba el orden interno (GHOST antes que los controles de la cámara).
   - Valida la prueba contra el código ORIGINAL: usa git worktree en el tag v0.30 (o en el último commit anterior a cada migración), corre ahí los casos nuevos y muéstrame que pasan. Después córrelos en la rama actual.
   - Si algún caso pasa en el original y falla en la rama actual, el nivel migrado tiene un error: repórtamelo y NO sigas al lote final.

3. Lote final 013–018: autorizado con estas reglas:
   - Orden: 013 → 016 → 017 → 015 → 014 → 018 (los de más riesgo al final).
   - Antes de migrar cada nivel con interacción propia en la cadena, agrega su caso a test_priority.gd y valídalo contra el original (mismo método del punto 2).
   - Cada gancho nuevo va en su propio commit, con la suite en verde, antes de migrar el nivel que lo necesita (como hiciste en este lote).
   - 014: la variante de puzzle en dos etapas va en PuzzlePanel como parámetro de etapa, no como copia.
   - 018: si necesita MÁS DE 3 ganchos nuevos, DETENTE antes de migrarlo y entrégame la lista con su llamador común. No lo migres sin mi OK.

4. Cierre de la Tarea 4 (al terminar el 018), en este orden:
   - Saca _on_auditor_report de la base (sin llamador ni uso).
   - Suite completa: aserciones + huella 18/18 + prioridad (nuevo total).
   - Búsqueda que demuestre que las 28 funciones de la categoría (a) ya no existen en ningún level_XX.gd.
   - Tabla final: líneas antes/después de los 18 niveles + líneas de base_level.gd, level_hud.gd y puzzle_panel.gd, y el total del proyecto antes/después.
   - Lista final de ganchos con llamador y niveles.
   - Merge a main SOLO si todo está en verde. Sin tag todavía.
   - DETENTE y entrégame el reporte.

5. No hagas todavía la limpieza de ganchos ni de textos del HUD. Será una tarea aparte después del merge (fusionar los pares _early/normal, quitar los separadores vacíos que copian rarezas del original y regenerar las huellas con mi aprobación). Por ahora solo anótalos en una sección "Deuda para la Tarea 4.5" del reporte final.

---

## Notas de Sr. Stone al aprobar (2026-12-18 19:24 AST)

- **Lo que falta: la prueba de prioridad no creció con el lote.** Sigue en 12/12, cubriendo solo 002/003/006, pero el lote añadió interacciones a mitad de cadena en 007–012 — sobre todo `_try_level_interact_after_pickups` (011/012), que decide si la tecla E recoge la PEACEMAKER o usa una estación. La huella comprueba el orden leyendo el código; nada lo prueba jugando. Como el código original ya no está en HEAD, la prueba se valida contra el tag v0.30 (git worktree) y después corre en la rama actual.
- **Para después del merge (Tarea 4.5, solo anotada):** la huella está obligando a copiar rarezas del original (el «segmento vacío que preserva el separador literal ` - `» en 010–012). Durante la migración es lo correcto — la identidad exacta demuestra que nada cambió — pero el resultado imita defectos de formato del HUD. Tras el merge: arreglar esos textos a propósito, regenerar las huellas con aprobación de Sr. Stone y fusionar los pares de ganchos (_extra_status_early/_extra_status, _extra_objective_lines_early/_extra_objective_lines, _extra_prompts_early/_extra_prompts). Ya van unos 30 ganchos; es la parte del patrón que más se puede simplificar.
- **Riesgo del lote final:** el 018 (1.521 líneas, dos jefes seguidos) y el 014 (puzzles en dos etapas) son los de más riesgo — van al final del orden, y el 018 tiene freno: más de 3 ganchos nuevos = detenerse antes de migrarlo.
- `_on_auditor_report` puede esperar a la revisión final; no estorba.
