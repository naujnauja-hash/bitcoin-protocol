# PLAN DE PRODUCCIÓN — Cierre de brechas al nivel élite (Bloque 001)

**Aprobado por Sr. Stone el 2026-12-20** («Sí: convierte esa lista en el plan de
producción, en ese orden»). Nace de la auditoría `EVALUACION-NIVEL-ELITE-2026-12-20.md`:
cada paso cierra brechas concretas de esa evaluación y se verifica con la misma vara
(suite oficial, telemetría y la prueba de Sr. Stone). El orden es el aprobado; no se
salta ningún paso, conforme a la orden de producción vigente.

**Estado de la evaluación al aprobarse el plan:** A LA ALTURA — topología del mapa,
sigilo/percepción, persecución/escape, dirección de dificultad (proceso). CERCA —
experiencia del mapa, el Banker sistémico, objetivos/puzzles, arsenal, sonido-modelo.
POR DEBAJO — movimiento/sensación, hallazgos, cooperativo, HUD/retroalimentación,
presentación como legibilidad.

---

## Paso 1 — Coherencia y sistemas en el juego (EN CONSTRUCCIÓN al aprobarse)

Cierra: objetivos/puzzles (CERCA →), hallazgos (inicio), presentación-legibilidad
(regla de cámaras), reglas contra código.

1. **Sistema de Descripción unido al juego** (cinco computadoras paso 2): las 5
   terminales con su tipo de desafío, las pistas híbridas en el HUD y la contraseña
   maestra de la Esclusa derivable solo con las cinco.
2. **Etapa 4 · hallazgos**: los escondites aprobados de las 5 piezas de LA HALVIN-GUN
   (colocación, destello de cerca, registro por zona, aviso de la Esclusa) y el resto
   de recogibles del mapa (cartuchos extra, materiales).
3. **Cámaras solo visuales en el 001** (regla de Sr. Stone del 2026-12-20): el sistema
   se conserva; funcional solo con The Watcher y The Technocrat.
4. **Reconciliación de velocidades**: el código vuelve a la tabla aprobada (jugador
   2,6 / 4,0 / 1,1 m/s y sus estados) y la persecución se vuelve a medir con sonda
   hasta re-entrar en su banda (8–45 s). Ninguna otra divergencia regla/código queda
   abierta: el temporizador de terminal queda en 30 s (decisión de Sr. Stone del
   2026-12-20; el documento que decía 45 s se corrige).

**Aceptación:** suite verde con huella dorada, telemetría de persecución en banda y
las cinco computadoras jugables de principio a fin en una pasada real.

## Paso 2 — La capa de retroalimentación

Cierra: HUD/retroalimentación (POR DEBAJO →), experiencia del mapa (CERCA →).

- La proximidad del killer se **oye** (latido/tensión sonora por anillos) en vez de
  leerse como texto; el texto queda como apoyo, no como canal principal.
- Avisos en pantalla **según el dispositivo** (teclado / PlayStation / Xbox), con el
  botón correcto en cada momento — la paridad de entrada ya es total; la de los
  avisos es esta tarea.
- Los estados del jugador y del killer se comunican con imagen y sonido, no con
  etiquetas.

**Aceptación:** una pasada completa sin leer una sola etiqueta de estado para saber
qué está pasando; avisos correctos en los tres dispositivos.

## Paso 3 — Audio real

Cierra: sonido (CERCA →, su mitad material), retroalimentación.

- Sustituir los tonos procedurales por material producido: pasos por superficie,
  metal, papel, agua, la tensión del killer, la recepción de Miss Bunny.
- La propagación por zonas ya construida se conserva: cambia el material, no el
  modelo.
- **Decisión de Sr. Stone en este paso:** la ruta de producción de audio (bibliotecas
  con licencia, grabación propia o encargo) con sus costos reales sobre la mesa.

**Aceptación:** la pasada de prueba se juega con los ojos cerrados en los tramos de
sigilo y se entiende dónde está el peligro.

## Paso 4 — Cuerpos y animación

Cierra: movimiento/sensación (POR DEBAJO →), el Banker (CERCA →), Miss Bunny.

- El jugador visible (JUAN STONE primero) con la locomoción completa de la guía AAA
  adoptada (sus fases 0–10 como plan interno): caminar, correr, agacharse, brincar —
  hoy sin animación —, esconderse, conectar la laptop.
- THE BANKER en persona: su presentación aprobada en el Archivo y su cuerpo con la
  animación de su ataque (embestida y recuperación hoy se leen solo en números).
- MISS BUNNY construida: figura, recepción de entrada y presencia de salida, con su
  línea y su vórtice (directiva del 2026-12-20).
- **Decisión de Sr. Stone en este paso:** la ruta de animación (captura de movimiento
  o trabajo artesanal sobre referencias abiertas) con sus costos reales.

**Aceptación:** cada verbo del jugador y del killer se lee en el cuerpo, sin
telemetría ni etiquetas; Sr. Stone lo juega y lo aprueba.

## Paso 5 — El aspecto final (Etapa 5)

Cierra: presentación como legibilidad (POR DEBAJO →), experiencia del mapa.

- Vestir las 12 zonas con el método de la Zona H calibrada: deterioro en las zonas
  de paso, mármol y orden en las del poder (Archivo/Tesorería), señalética CENTRAL
  BANK / CBDC, el agua solo en la llegada.
- La iluminación final como sistema de lectura: la luz guía y la sombra esconde,
  con la gramática de señal única del juego.

**Aceptación:** capturas por zona contra las imágenes objetivo aprobadas y la pasada
de Sr. Stone sin perderse ni una vez por ilegibilidad.

## Paso 6 — El cooperativo 1–5

Cierra: cooperativo (POR DEBAJO →). El bloque de ingeniería mayor del plan.

- La cadena única campaña = co-op (decisión vigente): red, sincronización de
  estados, rescate y reanimación con los números aprobados, registro de pistas
  compartido y la contraseña de la Esclusa en equipo (regla cerrada el 2026-12-20).
- Orden fijado al aprobarse el plan: **después de cerrar el 001 en solitario y antes
  del Bloque 002** — el menú ya lo promete y la campaña es la misma cadena.
- Evaluación previa de la ruta abierta (Netfox y alternativas) antes de construir,
  por la política «open source primero».

**Aceptación:** dos jugadores completan el Bloque 001 en la misma cadena, con
rescate y Esclusa en equipo, sin romper la pasada en solitario.

---

## Reglas del plan

- Cada paso se da por cerrado con evidencia (suite, telemetría, captura o la pasada
  de Sr. Stone), nunca por declaración.
- Las decisiones de diseño siguen siendo de Sr. Stone; el método es de Jarvis.
- Los demás bloques y killers siguen congelados en papel hasta que Sr. Stone juegue
  y apruebe el Bloque 001 cerrado, según su orden vigente — con la única excepción
  ya decidida: el cooperativo del paso 6 entra antes del Bloque 002.
