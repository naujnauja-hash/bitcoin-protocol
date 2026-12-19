# BITCOIN PROTOCOL — PLAN PARA TENER EL BLOQUE 1 JUGABLE Y DIVERTIDO

Preparado para Sr. Stone y para Jarvis · 2026-12-19
Todo lo marcado **PROPUESTA** lo decide Sr. Stone. Lo demás es método de trabajo.

---

## 0. Antes de nada (5 minutos, solo usted puede hacerlo)

El repositorio de GitHub hoy es **público** y contiene el final secreto completo (README.md y GDD.md §10–11: respuestas de las pruebas, homenajes, nombres). Póngalo **privado** (Settings → General → Danger Zone → Change visibility), saque ese contenido a un documento que nunca se suba, y limpie el historial de git. Los ZIP de muse.ai también lo llevan: trate cada enlace como público.

## 1. Qué significa «terminado hoy» (sin maquillaje)

Su propio cálculo para un bloque con buen diseño y gráficos decentes es de 3–5 semanas. Hoy **no** se alcanza el bloque final con arte y 10.000 m². Lo que sí se alcanza hoy, y es lo que le dice si el juego es divertido:

> **Bloque 1 jugable de principio a fin, con el bucle completo y medible: sigilo → hackeo → detección → persecución con herramientas → escape, con un informe automático de cómo se sintió.**

### Criterio de «listo hoy» (DoD-HOY) — todo debe cumplirse

1. Se puede jugar el Bloque 1 completo, de la entrada a la salida, sin errores.
2. Escondido = invisible. Pared = bloquea la vista. Vale para **todos** los enemigos que ven (prueba automática).
3. Hay al menos una persecución que se pueda **perder con habilidad** (ventana, puerta, escondite, bloqueo) y una que se pueda **perder por error**.
4. Hay 3–4 bloqueos finitos (racks) colocados donde cuesta decidir si gastarlos.
5. Hay señal de proximidad del Banco (distancia sin dirección) antes de que lo vea.
6. La telemetría genera el informe de playtest al terminar.
7. La suite de pruebas está en verde y cada fallo de su playtest tiene su prueba.
8. Teclado + ratón y **un** mando funcionan, con textos de ayuda según el dispositivo.
9. Hay un build que usted pueda abrir y jugar hoy (la página v3 o un ejecutable).
10. Usted jugó 10 minutos y anotó dónde se aburrió, dónde sintió injusticia y dónde sintió miedo.

## 2. Reglas de trabajo para Jarvis

1. **Una tarea por sesión de 30 minutos**, con criterio de aceptación escrito antes de empezar.
2. **Nada se cierra sin prueba.** Si no hay prueba automática ni evidencia jugable, no está hecho.
3. **Todo hallazgo del playtest de Sr. Stone se convierte en prueba** antes de arreglarlo.
4. **Los valores de juego viven en un solo lugar** (variables exportadas o un archivo de ajustes), marcados PROPUESTA hasta que Sr. Stone los apruebe.
5. **Jarvis propone, Sr. Stone dispone.** Habilidades de LOS 7, nombres y estética: no se inventan; se proponen.
6. **Las reglas madre no se tocan** (Banco nunca sabe dónde está sin canal declarado; solo siempre completable; nada elimina al Banco; escondido = no visible).
7. **No se amplía el mapa hasta que el bucle pase el playtest.** Primero divertido en pequeño, luego grande.
8. **Cada sesión termina con algo jugable**, no con código a medias. Si una tarea no cabe, se parte.
9. **El informe de estado dice solo lo hecho y lo que falta**, con evidencia (suite en verde, informe de telemetría).
10. **El final secreto no aparece en ningún documento ni archivo del repositorio.**

## 3. Cola de tareas (en orden)

Cada una es del tamaño de una sesión. El código de T1–T3 ya está escrito y probado (ver `INTEGRACION-JARVIS.md`).

| # | Tarea | Criterio de aceptación |
|---|---|---|
| T1 | **Percepción unificada.** Que todo enemigo que ve use `Perception.check`. | Ningún enemigo calcula visión por su cuenta (`grep intersect_ray` solo en `perception.gd` y cámaras); matriz de prueba por tipo de enemigo: escondido/no × pared/no × cerca/lejos. |
| T2 | **Telemetría enganchada.** Eventos en el Bloque 1 y tecla para ver/guardar el informe. | Al terminar el bloque se imprime y guarda el informe; prueba con el Banco real. |
| T3 | **Bloqueos finitos (racks).** `apply_stun` en el Banco, 3–4 racks colocados, aviso en pantalla, ruido y telemetría. | Se derriba una vez, el Banco pierde ~3 s rompiéndolo, queda aturdido si está pegado; prueba en verde. |
| T4 | **Señal de proximidad.** Pulso/interferencia según distancia al Banco, sin dirección. | Cambia de intensidad en 3 tramos de distancia; no revela la posición exacta; prueba de que no depende de línea de vista. |
| T5 | **Ajuste de la persecución** con el informe de telemetría. | Tres partidas seguidas con persecución media entre 8 y 45 s y sin alertas graves. |
| T6 | **Guion de ritmo del bloque** (calma → primer hackeo → alerta → persecución → escondite → alivio → presión final). | Cada tramo tiene un disparador y un tiempo objetivo; el informe muestra el tiempo real. |
| T7 | **Build jugable** con los fallos del playtest arreglados (v3). | Sr. Stone lo abre y juega los 10 minutos. |
| T8 | **Mando y textos de ayuda** (un perfil de mando primero). | Mismos controles con teclado y mando; el aviso cambia según el último dispositivo usado. |
| T9 | **Ampliar el mapa en pasos** (≈2.600 → ≈5.000 → ≈10.000 m²), solo si T5 pasó. | En cada paso, playtest y informe antes de seguir; carga ≤5 s y 60 FPS en el equipo objetivo. |
| T10 | **Miss Bunny en la entrada** (versión simple, saltable en repeticiones). | Escena de 8–12 s con información real del nivel; se puede saltar. |

**Lo realista para hoy: T1–T6 y el build de T7.** T8 en adelante, mañana. T9 y T10 no entran hoy. La decisión de cómo se manifiesta The Banker en el Bloque 1 (decisión abierta nº 8) queda congelada hasta que usted vea la imagen.

## 4. Reglas del bucle del Bloque 1 (resumen jugable)

**Detección.** El Banco solo ve con cono de visión, distancia y línea de vista real. Escondido en ocultación total no se ve nunca. Agachado cuenta como ocultación parcial y permite taparse tras un muro bajo. Ver una parte del cuerpo expone poco; ver todo, mucho.

**Sonido.** Correr, saltar ventanas, derribar racks y abrir puertas hacen ruido que llega al Banco como evento, nunca como posición exacta.

**Persecución.** Empieza cuando el Banco lo ve. Se pierde: rompiendo la línea de vista (puerta cerrada, ventana, bloqueo) y luego escondiéndose o alejándose. La resistencia limita el esprint.

**Herramientas de huida.**
- Ventana: infinita, cuesta resistencia, el Banco rodea.
- Puerta: se cierra; puede bloquearse electrónicamente un tiempo.
- Rack (bloqueo): **un solo uso por rack**, aturde 1,5 s si el Banco está pegado y obliga a perder ~3 s rompiéndolo.
- Escondite: invisible si es total; el Director aprende cuáles usa y los inspecciona.
- EMP / Flipper: solo contra drones, como ya está diseñado.

**Hackeo.** 3–5 nodos con temporizador. Si llega a cero, explota y delata la zona.

**Fallo.** Tres estados de salud, sin barra; guardado solo entre niveles.

## 5. Valores a decidir (PROPUESTA, para afinar jugando)

| Valor | Hoy en el código (copia de GitHub) | Propuesta | Qué se mira |
|---|---|---|---|
| Caminar / esprintar | 3,5 / 6,0 m/s | dejar igual | — |
| Banco en persecución | 4,5 m/s | probar 5,0 | Con 6,0 de esprint el jugador le saca ventaja durante ~6 s de resistencia; luego el Banco lo alcanza. ¿Se siente justo o se siente fácil? |
| Aturdimiento del rack | — | 1,5 s | Debe premiar el riesgo, no regalar la huida |
| Tiempo para romper el rack | — | 3,0 s | Debe pesar lo bastante para ser una decisión |
| Racks en el bloque | — | 3–4 | Pocos y bien repartidos; tensión de «¿lo gasto ahora?» |
| Radio de la señal de proximidad | — | 24 m | Distancia, no dirección |
| Persecución sana (media) | — | 8–45 s | El informe lo mide |
| Atrapado por bloque | — | ≤3 | Más es injusticia o falta de herramientas |

No apruebe de golpe la tabla de 30 valores de Dead by Daylight: apruebe estos y deje el resto ajustable según lo que sienta jugando.

## 6. Su prueba de 10 minutos (guion)

1. Juegue el bloque como lo haría un jugador nuevo. No lea nada antes.
2. Anote **solo tres cosas**, con la hora:
   - Dónde me **aburrí**.
   - Dónde sentí **injusticia** (me atraparon sin poder hacer nada).
   - Dónde sentí **miedo**.
3. Pegue el informe de telemetría debajo de sus notas.
4. Regla de decisión: si una mecánica no se siente en 5 minutos de juego, se **recorta o se rehace**; no se defiende.

## 7. Orden en que construir el Nivel 1 después de hoy

1. Bucle y persecución (T1–T6).
2. Escondites y detección sin fallos.
3. Nodos y presión final.
4. Rueda del arsenal.
5. Controles completos (Xbox/PlayStation).
6. Mapa grande, Miss Bunny, The Banker, arte final.

El arte no se toca hasta que el bucle pase su playtest. El terror se siente en el latido, la interferencia y la oscuridad, y eso es barato.
