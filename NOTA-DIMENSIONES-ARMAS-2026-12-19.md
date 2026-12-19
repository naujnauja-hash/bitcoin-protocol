# NOTA DE DISEÑO — ARMAS Y DIMENSIONES DE LOS MAPAS (Sr. Stone, 2026-12-19 11:42 AST)

Dictado de Sr. Stone: «Recuerda que el arma que se construye no debe de ser muy fácil hacerlo y además hay otras armas que hay que ver cómo se obtendrán o si ya entrarán con ellas al juego y revisa bien las dimensiones y tamaños que deben de tener estos mapas ya que es de 1 jugador hasta 5 jugadores más hay killer más el killer tiene a veces secuaces como si fuese también un juego de zombie así que debe ser algo espacioso aunque no abismal tampoco como un mapa de zombie de Call of Duty, solo uno un poco más grande que el de Dead by Daylight».

## 1. El arma que se construye (FRANKENSTEIN)

- **No debe ser muy fácil de construir.** Construirla es un logro del nivel, no un trámite: componentes repartidos, estaciones de taller y procesamiento de combustible chatarra, con tiempo y riesgo reales mientras el sistema caza. Los parámetros concretos (cuántos componentes, dónde, cuánto tarda cada paso) van en la propuesta del informe (§4) para aprobación de Sr. Stone.

## 2. Las demás armas (PEACEMAKER y GHOST)

- **Decisión a revisar:** cómo se obtienen — ¿se encuentran en el mundo (diseño actual del GDD: GHOST aparece en el 008, PEACEMAKER en el 011) o el jugador **ya entra con ellas** al juego? Sr. Stone pide verlo; la propuesta fundamentada va en el informe (§4) y la decisión final es suya.

## 3. Dimensiones de los mapas

- **Ocupación de diseño:** de **1 jugador hasta 5 jugadores, más el killer, más los secuaces** que el killer tenga a veces (drones, robots, piezas-zombie) — el mapa debe respirar como un mapa con hordas puntuales, no como un pasillo.
- **Tamaño objetivo:** **espacioso, pero no abismal** — NO como un mapa de zombies de Call of Duty; **un poco más grande que un mapa de Dead by Daylight**.
- **DECIDIDO (2026-12-19 11:46 AST): máximo de 5 JUGADORES** — cooperativo de 1 a 5, más el killer y sus secuaces. Sustituye el «1 a 4» del diseño vigente: el GDD (§7 y la tabla de identidad) y el texto «CO-OP 1-4» del menú oficial aprobado deberán armonizarse a «1-5» en la capa documental/de implementación (la imagen del menú no se altera; el menú en el juego se construye con el número correcto).

## 4. Encargo

Informe de dimensiones y armas: (a) medir los tamaños reales de los 18 bloques construidos desde los builders/escenas; (b) contrastar con la escala de referencia de los mapas de Dead by Daylight (fuentes citadas); (c) veredicto por bloque — cuáles cumplen la ocupación 1–5 + killer + secuaces y cuáles habría que ampliar, sin tocar el esqueleto funcional validado; (d) propuesta de dificultad de construcción del FRANKENSTEIN (parámetros concretos) y de obtención de PEACEMAKER/GHOST, para aprobación de Sr. Stone. Sin cambios de código: es papel, como manda la puerta de la Fase 1.5.

## TAMAÑO OBJETIVO — DECIDIDO (Sr. Stone, 2026-12-19 11:47 AST)

**Objetivo: ~10.000 m² por bloque** — más grande que el mapa promedio de Dead by Daylight (~9.149 m² según la medición de comunidad citada en el informe). Hoy cada bloque tiene 2.592 m²: la ampliación es de casi 4×, por la vía del informe: **cáscara nueva (anillo perimetral) alrededor del núcleo validado**, sin tocar nodos, escondites ni rutas actuales. Este tamaño objetivo pasa a ser parte del estándar de producción de cada bloque (entra con la Art Bible v2 y con la producción bloque a bloque tras la Fase 1.5).

## FRANKENSTEIN — 4 COMPONENTES (Sr. Stone, 2026-12-19 11:52 AST)

Sr. Stone corrigió el número: el FRANKENSTEIN se construye con **4 componentes** (no 5, como decía el GDD y repetía la propuesta del informe) **más el combustible, que es basura** (SCRAP FUEL procesado de la basura del nivel) para que funcione.

**El porqué del 4, en sus palabras:** las 4 piezas hacen alusión al **Halving de Bitcoin** — cada 4 años el halving vuelve a Bitcoin más fuerte porque lo hace más escaso. El arma insignia del juego lleva el número de la escasez programada: cuatro piezas, ni una más.

**Ajuste pendiente de su visto bueno:** la lista actual de 5 (bobina de cobre, placa electrónica, estructura de madera, cables/conectores, piezas industriales) debe bajar a 4; la fusión natural propuesta es unir **cables/conectores + piezas industriales** en un solo componente («kit industrial de conexión»), dejando: bobina de cobre · placa electrónica · estructura de madera · kit industrial de conexión. La propuesta de dificultad del informe (reparto custodiado, ensamblaje en fases con ruido, combustible caro) se recalcula sobre 4 piezas cuando Sr. Stone confirme la fusión.

## NOMBRE DEL ARMA — DECIDIDO (Sr. Stone, 2026-12-19 11:54 AST)

El arma construible **ya no se llama FRANKENSTEIN: se llama «LA HALVIN-GUN»** (nombre dictado por Sr. Stone, con esa grafía). El nombre cierra el círculo del diseño: 4 componentes como el Halving de cada 4 años, y el arma misma lleva el nombre del evento que la inspira. Toda mención a «FRANKENSTEIN» en los documentos de diseño se refiere a esta misma arma y deberá armonizarse a LA HALVIN-GUN en la capa documental; los identificadores internos del código (funciones y hooks con «frankenstein») se renombran cuando toque la capa de código, sin prisa y sin romper la red de seguridad.
