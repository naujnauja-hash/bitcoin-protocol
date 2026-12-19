# PROMPTS DE LA FASE 2 — PREPARADOS EN PARALELO (2026-12-19)

**Autorización:** Sr. Stone, 2026-12-19 10:58 AST — «Doy mi OK a la Tarea 4 y prepara la Fase 2 en paralelo desde ya».

**Qué es esto:** los prompts de trabajo de la Fase 2 (Art Bible + un bloque de referencia), preparados mientras la Fase 1.5 termina (Tareas 5–7). Es preparación documental: **no se toca arte, materiales ni código del juego hasta que la Tarea 7 cierre con el tag v0.31 «cimientos»**. El día que eso ocurra, la Fase 2 arranca con el Prompt 1 esa misma sesión, sin días de preparación intermedios.

**Reglas que mandan en todos los prompts:** Directiva de Elevación de Calidad (orden de prioridades), GDD (diseño), decisiones de arte del 2026-12-18 (oro frío; rojo = señal de amenaza; el naranja Bitcoin es el único color cálido del mundo físico), presupuesto de la Alienware de entrada vigente (1920×1080/1200 · 60 FPS promedio, mínimos ≥45 · VRAM ≤5,5 GB · RAM ≤8 GB · carga de bloque ≤5 s), tercera persona oficial, y la red de seguridad (suite con aserciones + huella dorada + prioridad en verde tras cada cambio; si algo que pasaba falla, se revierte ese cambio, nunca se «arregla» la prueba).

---

## PROMPT 1 — Contraste y cierre de la Art Bible

**Objetivo:** dejar UNA Art Bible final, aprobada por Sr. Stone, antes de producir un solo asset.

**Entradas:**
- `ART-BIBLE.md` (v1.0, ya en el proyecto)
- El borrador de la IA paralela `ART-BIBLE-BITCOIN-PROTOCOL-BORRADOR.md` — **pendiente de que Sr. Stone lo pase**; sin ese archivo, el contraste se hace solo contra la v1 y queda anotado
- `GDD.md`, `DIRECTIVA-ELEVACION-CALIDAD-2026-12-18.md`, `DECISIONES-DIRECCION-DE-ARTE-2026-12-18.md`
- Imágenes oficiales de los 7 y de La Anfitriona en `assets/concepto-final/`; menú oficial y portada oficial en `assets/ui/`
- Referencias de mapas en `assets/referencias/` — las 10 originales **más las 2 nuevas de Sr. Stone (2026-12-19)**: la sala de espejos de monolitos (inspiración directa para 017 THE MIRROR VAULT) y el umbral a la niebla con el dron esférico (transiciones y silueta de dron); lectura completa en `REFERENCIAS-MAPAS-2026-12-19.md`
- Habilidades ya fijadas: las dictadas por Sr. Stone (The Family, Who Knows Who) y las 5 descritas pendientes de su aprobación — la Art Bible no inventa habilidades

**Trabajo:** contrastar sección por sección (las 11 del brief); marcar cada punto como *conforme / en conflicto / supuesto sin decidir*; resolver conflictos a favor del GDD y de las decisiones fechadas de Sr. Stone; los supuestos que necesiten su decisión se le presentan en una lista corta, no se resuelven solos.

**Entregable:** `ART-BIBLE.md` v2 (final para su aprobación) + lista de supuestos decididos/pendientes. Sin producción de assets en esta sesión.

## PROMPT 2 — Bloque de referencia: Bloque 001 THE UNDERGROUND

**Objetivo:** llevar SOLO el Bloque 001 al estándar visual completo de la Art Bible v2. Ningún otro bloque se toca en esta fase.

**Intocable (del bloque actual):** dimensiones funcionales, rutas de navegación, puntos de interacción, posiciones de puzzles y nodos, escondites y rutas de persecución. La transformación es de piel, no de esqueleto.

**Orden por capas, un cambio por vez, suite en verde y evidencia tras cada capa:**
1. Entorno e iluminación (ambiente, niebla, tonos; el haz de luz como firma)
2. Materiales PBR base (superficies de la instalación; oro frío en metales nobles)
3. Props y vestimenta del espacio (mobiliario, terminales, señalética del régimen solo en pantallas)
4. Agua e inundación (el nivel vive inundado; reflejos de la capa cypher en el agua)
5. Atmósfera y acabado (partículas, humedad, grano; rojo solo como señal de amenaza, pequeño y emisivo)

**Validación obligatoria al cerrar (las 6 vistas de la Directiva):** vista general · cámara del jugador (tercera persona) · persecución · interacción con terminal · iluminación alterna · prueba de rendimiento contra el presupuesto Alienware. Antes/después lado a lado.

**Entregable:** Bloque 001 transformado + paquete de evidencia (6 vistas + antes/después + métricas) para el juicio de Sr. Stone en la vitrina de las 22:00. Si él no aprueba el estándar, no se replica a ningún otro bloque.

## PROMPT 3 — Catálogo de assets (vía 2)

**Objetivo:** candidatos reales y licenciables para alimentar el Prompt 2 sin improvisar.

**Categorías:** materiales PBR · props de instalación · agua/ambiente inundado · audio · tipografías · herramientas de bajo costo para Godot 4. Mínimo 5 candidatos reales por categoría, formato compatible con Godot y dentro del presupuesto de rendimiento.

**Regla de licencias (acordada el 2026-12-18, sin excepción):** cada entrada trae enlace directo al asset y a su licencia, nombre exacto de la licencia y la frase literal que permite uso comercial copiada de la fuente, texto de crédito literal si exige atribución, fecha de consulta y estado **«PENDIENTE DE VERIFICACIÓN HUMANA»**. Ningún asset pasa a «verificado» hasta que una persona abra la fuente, guarde copia de la licencia en el proyecto y firme la revisión con fecha. Licencias ambiguas, «personal use only», «editorial» o invisibles van a la sección de descartados, con el motivo.

**Cuándo corre:** en cuanto el Prompt 1 cierre. Puede correr en paralelo al Prompt 2.

## PROMPT 4 — Vitrina y juicio del estándar

**Objetivo:** que Sr. Stone juzgue el bloque de referencia con evidencia, no con promesas.

**Paquete:** video recorrido en tercera persona del Bloque 001 transformado + las 6 vistas + antes/después + métricas de rendimiento + lista honesta de lo que el estándar todavía NO incluye (personajes y cinemáticas son capas posteriores: Prioridades 3 y 4).

**Regla de cierre:** solo con su aprobación del estándar se abre la Prioridad 6 (replicar a los demás bloques, uno por uno). Sin su sí, la Fase 2 itera sobre el 001.

---

## Pendientes de Sr. Stone que alimentan esta fase (no bloquean el Prompt 2 salvo el primero)

1. **El archivo del borrador de la Art Bible de la IA paralela** — alimenta el Prompt 1
2. Aprobar o corregir las 5 habilidades descritas (Banker, Watcher, Technocrat, Mason, President) — alimenta la capa de personajes, no el bloque de referencia
3. Imagen oficial de The Watcher — solo él la tiene; alimenta la capa de personajes
4. La distinción visual Banco Central vs. Who Knows Who — debe cerrarse en la Art Bible (Prompt 1) antes de construir el 021
