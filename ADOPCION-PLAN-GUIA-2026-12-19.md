# ADOPCIÓN DEL PLAN DE LA GUÍA ASESORA (Sr. Stone, 2026-12-19 13:45 AST)

Sr. Stone recibió el paquete de su otra guía (la IA paralela) — `PLAN-BLOQUE-1-HOY.md`, `INTEGRACION-JARVIS.md` y el código de las tareas T1–T3 — y ordenó: **«Adopta el plan y el código de la guía»**. Queda adoptado como sigue.

## Qué se adopta

- **La cola de tareas T1–T10** del plan como el orden de trabajo del Bloque 1: T1 percepción unificada → T2 telemetría → T3 bloqueos finitos (racks) → T4 señal de proximidad → T5 ajuste de persecución con el informe → T6 guion de ritmo → T7 build jugable → T8 mando y textos de ayuda → T9 mapa por pasos (≈2.600 → ≈5.000 → ≈10.000 m², solo si el bucle pasa el playtest) → T10 Miss Bunny en la entrada (versión simple, saltable).
- **El código entregado** (`guia-asesora/bitcoin-protocol-bloque1-codigo.zip`: `perception.gd`, `telemetry.gd`, `chase_blocker.gd` y las pruebas de la escena 19), escrito y probado por la guía contra la copia de GitHub (atrasada): al integrarlo se adaptan los **nombres** a la versión local vigente, nunca la lógica, y cada fragmento de enganche se cierra con su propia prueba, como manda la propia guía.
- **La mecánica de los RACKS queda APROBADA** como parte de esta adopción: bloqueos finitos de un solo uso que cortan una persecución (el Banco pierde ~3 s rompiéndolos; aturdimiento de 1,5 s si está pegado; hacen ruido). Es el equivalente funcional del palé de DbD, reconvertido a este mundo — su colocación sigue la regla propuesta por la guía (rodeo del Banco ≥15 m, >20 m entre sí, no pegados a un escondite) hasta que el playtest dicte otra cosa.
- **El método**: nada se cierra sin prueba; cada hallazgo del playtest de Sr. Stone se convierte en prueba antes de arreglarlo; el informe de telemetría manda en el ajuste (T5); la prueba de 10 minutos de Sr. Stone (aburrimiento / injusticia / miedo) es el criterio de diversión.

## Conciliación con lo vigente (lo que NO cambia)

- **La Fase 1.5 se cierra primero.** La puerta de cimientos que Sr. Stone aprobó sigue en pie: la Tarea 6 (cuerpos físicos) está a 4 de 6 tipos migrados y la T1 adoptada se construye precisamente sobre esos cuerpos; después va la Tarea 7 (menú/flujo/exportación) y el tag v0.31. **Al cerrarse la Fase 1.5, la cola T1–T10 pasa a gobernar el Bloque 1**, dentro de la orden «NIVEL 1 AL 100 %», que sigue vigente.
- **La tabla «NUESTROS NÚMEROS»** (aprobada hoy 13:21) queda como **especificación de partida**: la guía aconseja no aprobarla de golpe y afinar jugando — la conciliación es que los valores se ajustan con el informe de telemetría y el playtest de Sr. Stone (T5), que es para lo que la telemetría existe.
- **Las reglas madre no se tocan** (la propia guía lo respeta en su regla 6).
- La ampliación del mapa por pasos (T9) sustituye al salto directo: primero divertido en pequeño, luego grande — compatible con el objetivo de ~10.000 m² ya decidido.

## Pendiente que la guía señaló y que sigue abierto

- La guía advierte que el repositorio público contiene el final secreto completo y recomienda volverlo privado y sacar ese contenido del repositorio. **El repositorio seguía público al momento de esta adopción**; la decisión y el cambio de visibilidad son de Sr. Stone (la llave de Jarvis no tiene ese permiso).

---

**DECISIÓN 2026-12-19 (Sr. Stone, regla «resultado primero»):** la espera sobre el código quedó levantada por su orden de optimizar el método; vía escogida por Jarvis: reescribir los tres sistemas desde la especificación escrita. Detalle: `DECISION-CODIGO-GUIA-2026-12-19.md`.
