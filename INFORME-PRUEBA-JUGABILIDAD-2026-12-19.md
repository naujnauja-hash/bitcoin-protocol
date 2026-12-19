# INFORME — Prueba de jugabilidad y revisión de incongruencias
**2026-12-19, 01:33–01:40 AST · ordenado por Sr. Stone en el chat principal · sobre main**

## 1. Prueba de jugabilidad ejecutada

Suite oficial completa (`tools/run_tests.sh`), corrida esta noche sobre main:

| Prueba | Resultado |
|---|---|
| Aserciones de comportamiento | **135/135 — 18/18 escenas OK, 0 fallos** |
| Huella dorada (textos y estado por nivel) | **18/18 idénticas** |
| Prioridad de interacción | **125/125** |
| **SUITE** | **VERDE (exit 0)** |

El bucle jugable de cada uno de los 18 bloques construidos — explorar → hackear nodos → reunir fragmentos → reconstruir el código final → salir — completa su lógica de principio a fin sin errores de script (verificado por la suite y por la auditoría de Fase 1). Los bloques 019–021 existen solo como registros de campaña (`scene = ""`): no están construidos, por el orden de prioridades vigente (se construyen en la Prioridad 7).

## 2. Incongruencias encontradas

**INC-1 · Las identidades de jefe en el código son las del escalafón anterior.**
La tabla de campaña (`scripts/managers/campaign.gd`) y los cuerpos de jefe siguen nombrando: `bank_boss`@003, `broadcaster`@006, `oil_king`@009, `arms_broker`@012, `harvest_lord`@015, todos agrupados como «THE FAMILY». Contra el mapa aprobado el 2026-12-19: el 003 debe ser **THE BANKER**, el 006 **THE WATCHER**, el 015 **THE 33RD DEGREE MASON**, y el 009/012 son encuentros contra el aparato de cada casa (sus personas pertenecen al consejo del 020). No existen aún `banker`, `watcher` ni `mason` en el código. **Las mecánicas son las correctas** (son las que el mapa transfiere); lo desfasado es el nombre/etiqueta en código y HUD. Ruta de corrección: armonización del §3K y de la tabla de campaña primero (documento), y el cambio de identidad en código cuando se produzca la capa de personajes (después de la Fase 2) — no es tarea de código de la Fase 1.5, que prohíbe contenido nuevo.

**INC-2 · Cinemáticas de jefe: cero en el código.**
La búsqueda en `scripts/` y `scenes/` no devuelve ningún sistema de cinemáticas ni AnimationPlayer. Requisito registrado por Sr. Stone esta misma noche: **cada boss tendrá sus habilidades y sus cinemáticas**. Estado real: las habilidades existen como núcleo mecánico por encuentro (ver §3); las cinemáticas no existen todavía en ninguna forma jugable — pertenecen a la capa de producción (Dirección de Animación, Fase 4 híbrida, tras la Fase 2 visual). La única cinemática con guion desglosado es la de apertura, «BLOQUE CERO» (borrador de desglose archivado), que no es de ningún jefe.

**INC-3 · El texto del §3K del GDD describe el escalafón anterior.** Ya registrado: su armonización con el mapa aprobado es el paso documental siguiente (las notas de cabecera del GDD ya llevan el mapa vigente).

**INC-4 · El texto de bienvenida del bloque 015 muestra el texto del bloque 014.** Error de copia del código original, conservado literalmente porque la huella dorada prohíbe tocarlo sin aprobación; anotado para la Tarea 4.5. Es visible para el jugador.

**INC-5 · Peculiaridades de texto del HUD en 010–012** (un segmento vacío que conserva el separador literal ` - `). Misma causa y mismo destino: Deuda para la Tarea 4.5, con regeneración de huellas aprobada por Sr. Stone.

**INC-6 · `_try_ghost_fire` sigue en los niveles 008/009** en vez de vivir en la base — la única de las 28 funciones comunes no migrada. Decisión pendiente de Sr. Stone (forzarla a la base o aceptarla como excepción permanente).

**INC-7 · Banco Central vs WHO KNOWS WHO: distinción visual sin definir.** Ambos sin rostro y de abrigo largo; el jugador debe distinguirlos al instante. Debe resolverse en la Biblia de Arte, antes de construir el 021.

**Sin incongruencias en el bucle:** reglas del Director (nada de conocimiento mágico — corregido en la Tarea 3), cadencia del Flipper, alcance del EMP (solo drones/sensores), temporizadores de nodo y reconstrucción del código final se comportan igual en los 18 bloques, bajo aserción.

## 3. Habilidades y cinemáticas por boss — estado contra el requisito

Requisito (Sr. Stone, 2026-12-19): **cada boss tendrá sus habilidades y sus cinemáticas.**

| Boss | Nivel | Habilidad / núcleo mecánico | Cinemática |
|---|---|---|---|
| THE BANKER | 003 | El archivo de la deuda: el papel no se borra a distancia; tormentas y rastros de papel (construido, hoy bajo el nombre Bank Boss) | Ninguna |
| THE WATCHER | 006 | Interceptación de señal: conoce por cámaras, drones y paquetes; se le ciega y se le alimenta señales falsas (construido, hoy bajo el nombre Broadcaster) | Ninguna |
| Aparato casa energía | 009 | Racionamiento de energía del sector (construido, hoy bajo el nombre Oil King) | Ninguna |
| Aparato casa armas | 012 | El expediente de autorización de guerra (construido, hoy bajo el nombre Arms Broker) | Ninguna |
| THE 33RD DEGREE MASON | 015 | El libro maestro de raciones y remedios; al arder, el Director pierde la memoria de hábitos (construido, hoy bajo el nombre Harvest Lord) | Ninguna |
| THE TECHNOCRAT | 018 | Reescribe los sistemas de la cámara en vivo; se le degrada cortando sus canales (construido) | Ninguna |
| THE PRESIDENT | 018 | Firma medidas contra el jugador; cada firma puede interrumpirse antes de que surta efecto (construido) | Ninguna |
| THE FAMILY (consejo) | 020 | **Sin diseñar** — el encuentro conjunto no existe aún | Ninguna |
| WHO KNOWS WHO | 021 | Pelea con lo que sabe de la campaña; el jugador degrada ese conocimiento en vivo (diseñado; bloque sin construir) | Ninguna |

**Conclusión:** jugabilidad verificada y en verde; las incongruencias son de identidad y de capa de producción, no del bucle. Las dos correcciones que mandan: (1) armonizar §3K + tabla de campaña con el mapa aprobado, y (2) producir habilidades con nombre propio y cinemáticas por boss en la capa de personajes/cinemáticas, tras la Fase 2.
