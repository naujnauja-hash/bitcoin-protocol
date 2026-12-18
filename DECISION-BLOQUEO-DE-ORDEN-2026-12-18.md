# DECISIÓN — BLOQUEO DE ORDEN (Tarea 4, lote 002–006)

**Sr. Stone · 2026-12-18** (respuesta al ENTREGABLE-TAREA4-LOTE-002-006.md)

1. Lote 002–006: APROBADO lo hecho (004 y 005 migrados, ampliaciones genéricas de la base, cambio de firma de _on_hunter_flush). Registra esta aprobación.

2. Bloqueo de orden: NO apruebo la opción (A) tal como está ni la (B). Apruebo la opción (A+):
   - Modifica tools/test_golden.gd para que, en los niveles migrados, el extractor de orden EXPANDA cada marcador de gancho (_try_level_interact_first, _try_level_interact_mid, _try_level_interact_last) con los candidatos que evalúa la versión que sobrescribe el nivel en su level_XX.gd, en la posición exacta del marcador.
   - Si el nivel no sobrescribe el gancho, el marcador desaparece sin dejar nada (igual que hoy).
   - Resultado esperado: la huella de un nivel migrado debe coincidir con la huella guardada SIN ninguna diferencia permitida nueva. Si first/last hoy se "retiran" por normalización, pásalos también a expansión y elimina esa normalización si ya no hace falta. La única diferencia permitida que queda es la cadena de versión del HUD.
   - Las huellas guardadas en tools/golden/ NO se regeneran. Siguen siendo las del código original.

3. Orden de trabajo:
   a) Commit propio solo con el cambio de test_golden.gd. Corre la suite: 18/18 huellas idénticas (con 001, 004 y 005 ya migrados).
   b) Prueba de sabotaje (en rama temporal, sin merge): migra el 002 poniendo _nearest_flood_control en el gancho FIRST en vez de MID. La huella DEBE fallar. Muéstrame la salida y descarta esa rama.
   c) Prueba nueva de prioridad en ejecución para 002, 003 y 006 (con TestAssert): coloca al jugador dentro del radio de una estación del Arsenal Y de su control propio a la vez, ejecuta la interacción real (_try_interact) y comprueba que se usa la estación (el orden original). Una segunda aserción: con solo el control propio en radio, se usa el control. Esta prueba se agrega ANTES de migrar y debe pasar con el código original.
   d) Migra 002, 003 y 006 con el gancho mid, un nivel por commit, suite + huella + prueba de prioridad tras cada uno.
   e) Si los tres pasan, sigue con el lote 007–012 sin detenerte entre los dos bloques de trabajo; al terminar el 012, DETENTE y entrégame el reporte del lote 002/003/006 + 007–012 en el formato de este entregable (tabla de líneas, revertidos con motivo, posiciones de interacción de la Condición 3, ganchos nuevos que añadiste a la base).

4. Ganchos de la base: lleva una lista viva en el entregable con cada gancho, qué niveles lo usan y su orden de llamada. Al cerrar los 18 revisaremos si hay ganchos que sobran o que se pueden fusionar.

5. Sin merge a main hasta cerrar los 18, como estaba acordado.

---

## Razonamiento de Sr. Stone (de su mensaje, 2026-12-18 14:51 AST)

- La (A) va en la dirección correcta, pero afloja la red de seguridad: si la huella simplemente borra el marcador mid, deja de comprobar qué hay dentro del gancho — un control fuera de lugar o una interacción de más seguiría saliendo idéntica.
- La (A+) es más estricta sin costar más: expandir el marcador con los candidatos reales del nivel hace que la huella salga idéntica a la guardada sin excepciones nuevas, y comprueba de verdad que el control quedó en medio de la cadena. Lo mismo para first/last.
- La huella lee código fuente; no demuestra la prioridad real de la tecla. Por eso la prueba de comportamiento en ejecución para 002/003/006.
- Lo demás del lote está bien: «De 1.146 a 113 líneas es exactamente lo que se buscaba». El error de los fragmentos del 001 en _open_final prueba que valía la pena migrar con cuidado: era un fallo latente del patrón.
- Vigilancia: la base ya tiene 7 ganchos nuevos; por ahora bien, pero al cerrar los 18 hay que revisar si sobra alguno (de ahí el punto 4: lista viva de ganchos).

Cuando llegue el reporte del 007–012, Sr. Stone lo revisará mirando primero la lista de ganchos y si algún bloque se revirtió.
