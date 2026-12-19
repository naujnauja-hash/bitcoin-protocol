# BLOQUE CERO — BREAKDOWN / GUION TÉCNICO DE DISEÑO FINAL

## BREAKDOWN FINAL DE DISEÑO — la producción de la cinemática queda sujeta a la aprobación de los supuestos por Sr. Stone

**Proyecto:** BITCOIN PROTOCOL · **Pieza:** cinemática de apertura «BLOQUE CERO»
**Estado:** FINAL DE DISEÑO (documento cerrado de diseño; producción pendiente de la aprobación de los supuestos de la §9 por Sr. Stone)
**Fecha:** 2026-12-19 · **Sustituye como base de producción a:** `DESGLOSE-BLOQUE-CERO-BORRADOR-2026-12-18.md` (borrador v0.1 de la IA paralela, recibido vía Sr. Stone el 2026-12-18)
**Motor:** Godot 4.3, tiempo real, misma imagen que el gameplay (sin vídeo pregrabado como vía principal; el GDD admite pregrabado solo como recurso puntual si una toma concreta lo exigiera)
**Hardware objetivo y presupuesto:** Alienware de entrada (RTX 4050 Laptop 6 GB, 16 GB RAM) — **1080p / 60 FPS promedio, mínimos ≥45 FPS · VRAM ≤5,5 GB · RAM del proceso ≤8 GB · carga de bloque ≤5 s** (Directiva de Elevación de Calidad 2026-12-18; Art Bible v2 §10)
**Duración:** **126 s en cooperativo (2–5 jugadores) · 121 s en solitario** — dentro del rango exigido por el GDD §1: 90–150 s. *(Corrección aritmética sobre el borrador: ver §11, diferencia D-09.)*
**Cuándo se ve:** al iniciar una campaña nueva (NEW PROTOCOL). Saltable solo tras la primera visualización completa (GDD §1; mecánica en §8.3 de este documento).
**Sin spoilers:** presenta el mundo, la fortaleza, al antagonista y la infiltración. Nada del final de la campaña ni de sus secretos (GDD §1).

> **Nota expresa de alcance — final secreto:** este documento es la **apertura** del juego. Nada del final secreto de la campaña — ni su contenido, ni sus nombres, ni sus elementos — aparece en este breakdown ni debe aparecer en la cinemática. El borrador de origen **no lo mencionaba**; se verificó línea a línea y no hubo que retirar pasaje alguno. La ausencia queda registrada aquí como decisión de alcance, no como omisión: cualquier referencia a ese material en «BLOQUE CERO» está prohibida en producción, en tráileres y en material promocional.

---

## 0. Idea rectora y reglas que gobiernan todo el documento

**Idea rectora (del borrador, conservada):** el mundo de arriba grita en verde y dorado de pantalla, la fortaleza calla en piedra fría, y el naranja aparece primero muy alto y lejos (Beat 2), luego abajo y cerca (Beat 5), y al final se enciende en nuestras manos (Beat 8). **El viaje del naranja es la historia.**

Esa idea se produce bajo cuatro reglas cerradas, posteriores al borrador, que prevalecen sobre cualquier formulación anterior de este desglose:

1. **Cooperativo 1–5 jugadores** (decisión de Sr. Stone, 2026-12-19; GDD §7 y actualización del Beat 6 en GDD §1). Toda referencia «1–4» o «2–4» del borrador queda sustituida por «1–5» / «2–5». El Beat 6 refleja el número real de jugadores de la partida, hasta cinco siluetas.
2. **La economía de apuestas y espectáculo vive SOLO en las cinemáticas** (GDD §1B, corrección de Sr. Stone 2026-12-17 18:54 AST; Art Bible v2 §2, capa 3). La sala-casino, la multitud hipnotizada, los tickers y la propaganda son **material de cinemática**. En el gameplay solo queda **rastro ligero** (una pantalla, un cartel, un documento), nunca un escenario de casino jugable. Este breakdown diseña únicamente la cinemática; no autoriza ningún espacio de casino en los niveles.
3. **Paleta cerrada** (decisiones de dirección de arte de Sr. Stone, 2026-12-18; Art Bible v2 §3):
   - **Naranja Bitcoin `#F7931A`: único color cálido del mundo físico.** Todo lo que brilla naranja, importa: el ₿, los nodos, los objetivos. Acento significativo, nunca color dominante.
   - **Oro frío: pálido, tirando a oliva, saturación baja, NUNCA emisivo.** Es el metal noble **físico** (salas ceremoniales del poder). No confundir con el dorado de pantalla del casino (regla siguiente).
   - **Rojo `#B3202C`: solo señal de amenaza.** Puntos pequeños y emisivos (ojos de dron hostil, pilotos, marcas puntuales). **Nunca luz de ambiente, nunca baña una sala, ni siquiera en estado de alarma.**
   - **Neón de casino (verde/dorado de pantalla): solo dentro de pantallas** — tickers, propaganda, terminales estatales (GDD §12f). Es luz de pantalla del régimen, no metal físico: no le aplica la regla del oro frío, y tampoco convierte al dorado de pantalla en color cálido físico.
   - Fríos de base: hormigón `#6B7178`–`#8A9096`, acero oscuro / sombra `#2E3236`–`#3A3F44`, decadencia sumergida `#2F4F45`–`#46685A` con moho `#5A6B3F`, luz fría cenital `#C7D5E0`, verde fósforo Cipher `#33FF66` sobre negro solo en la capa Cipher / terminales de texto.
4. **Los supuestos no son decisiones.** Todo lo que el borrador proponía sin autoridad cerrada queda recogido en la §9 como **SUPUESTO — pendiente de la palabra de Sr. Stone**, con qué cambia si decide lo contrario. Ningún supuesto se produce como si estuviera aprobado.

---

## 1. Tabla maestra de planos

Lentes orientativas en equivalente de 35 mm. Duraciones en segundos. «Transición» es el paso al plano siguiente. Los valores de color son los de producción de la §0, regla 3: donde el borrador traía valores fuera de paleta, esta tabla ya lleva el valor corregido (detalle en §11).

| Nº | Beat | Dur. (s) | Encuadre / lente | Movimiento | Acción en pantalla | Luz y color dominantes | Sonido (función; detalle en §6) | Transición |
|---|---|---|---|---|---|---|---|---|
| 0.1 | 0 | 5 | Plano general picado alto / 24 mm | Grúa descendente lenta | Sala de ciudadanos convertida en casino estatal: filas de terminales de apuestas, multitud sentada y encorvada | Neón de pantalla verde `#39FF6A` y dorado de pantalla (solo dentro de pantallas); arquitectura de hormigón frío al fondo, apenas visible | Muro de ruido de casino: campanillas, monedas digitales, voces sin palabras | Corte |
| 0.2 | 0 | 3 | Plano medio lateral de perfil / 50 mm | Fijo, deriva mínima | Hilera de rostros iluminados desde abajo por pantallas; ojos vidriosos, manos que pulsan sin parar | Solo luz de pantalla sobre las caras; fondo negro | Las campanillas se repiten en bucle | Corte |
| 0.3 | 0 | 2 | Insert / 85 mm | Fijo | Ticker de meme coins: cifras verdes subiendo, flechas, «+340 %» | Verde casino saturado de pantalla, scanlines | Pitido de ticker | Corte |
| 0.4 | 0 | 5 | Contrapicado general / 28 mm | Push-in lento | Cartel monumental «BITCOIN IS ILLEGAL» con el ₿ del cartel según SUPUESTO S-03 (§9): blanco hueso con tachadura roja; la multitud diminuta debajo | Letras en luz de pantalla del régimen; tachadura roja como gráfico de propaganda (no luz de ambiente); arquitectura fría | Todo el ruido sube hasta saturarse… | **Corte seco a negro** al pico de ruido |
| 1.1 | 1 | 8 | Negro absoluto | — | Nada | Negro | Silencio de 1 s → zumbido grave de servidores → agua lejana goteando → alarma que nace, llega a medio volumen y muere | Fundido desde negro |
| 2.1 | 2 | 8 | Plano general extremo contrapicado desde nivel de calle / 21 mm | Tilt-up lento continuo | Fachada brutalista de escala imposible, pisos que se pierden en niebla nocturna; la cámara sube buscando la cima | Blanco frío ≈7.000 K, niebla gris azulada | Viento en hormigón y zumbido lejano | Corte por eje |
| 2.2 | 2 | 4 | Tele / 135 mm | Fijo con compresión atmosférica | En la cima, entre niebla, un ₿ encendido: **el primer naranja verdadero** (bajo el SUPUESTO S-03; si Sr. Stone decide lo contrario, es el segundo naranja y el viaje se reordena — ver §9) | Único punto cálido físico `#F7931A` en un mar frío | El viento se apaga; entra el motivo naranja, tono sostenido muy bajo (SUPUESTO S-10) | Corte |
| 3.1 | 3 | 4 | Plano medio de pasillo / 35 mm | Travelling lateral | Cámaras de seguridad encendiéndose en cadena, piloto rojo tras piloto rojo | Pasillo frío; pilotos rojos `#B3202C` puntuales y emisivos (señal de amenaza, nunca ambiente) | «Clac» eléctrico en cadena, cada vez más rápido | Corte |
| 3.2 | 3 | 4 | Contrapicado medio / 24 mm | Fijo, vibración leve | Compuerta monumental de bóveda que se sella; cae polvo | Luz cenital fría con polvo en el haz | Golpe metálico enorme con cola de reverberación | Corte |
| 3.3 | 3 | 5 | Plano general de bahía de drones / 28 mm | Travelling hacia atrás | Escotillas que se abren; ojos rojos que se encienden uno a uno; drones Scout que salen al aire | Oscuridad con ojos rojos `#B3202C` puntuales; luz de servicio azulada fría | Rotores arrancando en capas | Corte |
| 4.1 | 4 | 5 | Plano general cenital del atrio / 18 mm | Grúa descendente lenta | Atrio monumental; la figura del Banco Central diminuta en el centro, bajo un haz cenital | Haz blanco frío duro en niebla; resto en penumbra | Silencio casi total, solo el zumbido grave | Corte |
| 4.2 | 4 | 3 | Plano medio frontal / 50 mm | Fijo | La figura inmóvil; rostro liso sin rasgos | Haz cenital frío; superficie negra mineral con brillos fríos | Nada nuevo (el silencio inquieta) | Corte |
| 4.3 | 4 | 3 | Plano medio lateral / 40 mm | Fijo | Un dron desciende y se detiene frente al rostro liso, como si reportara; su ojo rojo se refleja en la superficie | Rojo `#B3202C` del ojo, puntual, reflejado en negro pulido | Rotor que baja de tono, pitidos de datos | Corte |
| 4.4 | 4 | 4 | Primer plano frontal / 85 mm | Fijo absoluto | La figura **gira la cabeza hacia cámara** | Haz cenital frío; el rostro liso llena el cuadro | **Todo el sonido se corta** en el giro | Corte seco |
| 5.1 | 5 | 4 | Plano a ras de agua / 24 mm | Fijo, cámara mecida por el agua | Zona inundada; una rejilla en la pared bajo el agua se abre desde dentro | Verde-teal de decadencia (`#2F4F45`–`#46685A`), cáusticas en el techo | Agua quieta, goteo, chirrido de metal oxidado | Corte |
| 5.2 | 5 | 5 | Plano medio de espaldas / 35 mm | La cámara sube con él | El Infiltrado emerge del agua de espaldas; capucha empapada; **parche ₿ en la mochila** | Luz filtrada por agua; el parche es el único cálido físico del plano (`#F7931A`, sin emisivo dominante: es tela, no luz) | Agua que se rompe, respiración contenida | Corte |
| 5.3 | 5 | 3 | Insert de manos / 85 mm | Fijo | Comprueba el EMP: indicador de carga | Frío; indicador blanco-azulado (luz práctica de equipo, no compite con el naranja) | Clic de comprobación | Corte |
| 5.4 | 5 | 2 | Insert / 85 mm | Fijo | Terminal portátil que se enciende con interfaz sobria | Hueso frío `#D9DCDF` | Pitido corto de arranque | Corte |
| 5.5 | 5 | 4 | Sobre el hombro / 50 mm | Leve push-in | Al fondo del pasillo inundado, un resplandor naranja pulsante: el primer nodo | Naranja Bitcoin `#F7931A` emisivo, lejano y puntual | Pulso grave que coincide con el brillo; motivo naranja (S-10) | Corte (en solitario puede enlazar directo con 6.1-solo: ver §5) |
| 6.1 | 6 | 7 (coop) / 5 (solo) | Plano general picado sobre la rejilla / 24 mm | Fijo | **Coop (2–5 jugadores):** de dos a cinco siluetas emergen y se separan en direcciones distintas sin hablar. **Solo:** el Infiltrado ante las bocas de pasillo; elige una | Verde-teal de decadencia; cada mochila con su parche ₿ `#F7931A` como punto cálido pequeño | Agua, pasos que se separan y se apagan | Corte |
| 6.2 | 6 | 3 (solo coop) | Plano medio / 50 mm | Fijo | Coop: dos de ellos cruzan una mirada y un gesto de cabeza antes de separarse | Igual que 6.1 | Silencio de pasos | Corte |
| 7.1 | 7 | 5 | Seguimiento de espaldas / 35 mm | Steadicam simulada | El Infiltrado avanza por un pasillo inundado hasta una terminal abandonada | Frío; terminal apagada | Pasos en agua, goteo | Corte |
| 7.2 | 7 | 4 | Insert de pantalla / 85 mm | Fijo | Código a medias en la terminal, cursor parpadeando; un ₿ dibujado sin encender | Pantalla tenue hueso frío | El zumbido de la pantalla | Corte |
| 7.3 | 7 | 4 | Plano detalle / 50 mm | Panorámica lenta | Restos del que lo intentó antes: una mochila abandonada con un parche ₿ desteñido (naranja apagado, desaturado, sin emisivo), medio sumergida. Sin cuerpo y sin gore (SUPUESTO S-05) | Frío; el naranja apagado como luto — no es luz, no compite con el `#F7931A` vivo | Silencio; solo agua | Corte |
| 7.4 | 7 | 3 | Primer plano de perfil bajo la capucha / 85 mm | Fijo | Rostro en sombra; solo se ve la respiración | Casi negro, borde de luz fría | **Respiración**, y nada más | Corte |
| 7.5 | 7 | 3 | Plano lejano / 135 mm | Fijo | Muy al fondo, una compuerta se cierra | Haz frío lejano | Golpe metálico lejano con eco largo | Corte |
| 7.6 | 7 | 3 | Plano detalle de pies / 35 mm | Fijo, cámara a ras de suelo | Atrio: la figura del Banco Central **da el primer paso** | Haz cenital frío | Un paso: sonido seco, pesado y artificial | Corte |
| 8.1 | 8 | 4 | Insert de terminal / 85 mm | Push-in | La mano del Infiltrado toca la terminal; el ₿ se enciende por completo. Terminal: la misma del Beat 7 bajo el SUPUESTO S-06 (§9) | Naranja `#F7931A` que llena el cuadro | Pulso grave que crece; motivo naranja (S-10) | Corte seco a negro |
| 8.2 | 8 | 1 | Negro | — | — (el negro tapa el cambio de escena: ver §8.4) | Negro | Silencio de 1 s | — |
| 8.3 | 8 | 6 | Título | Fijo | **BITCOIN PROTOCOL** grabado en naranja; debajo «SURVIVE · DECRYPT · ESCAPE» | Naranja `#F7931A` sobre negro | Un golpe grave con cola larga | Fundido |
| 8.4 | 8 | 2 | Cámara de juego sobre el hombro (tercera persona oficial) | La cámara de la cinemática entrega a la cámara del jugador ya colocada en su rig | Fundido desde negro al Bloque 001; el control pasa al jugador **sin corte visible** (procedimiento completo en §8.4) | Iluminación del nivel | El ambiente del nivel entra bajo el fundido y continúa | — (gameplay) |

**Totales por beat (suma de planos):**

| Beat | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | Total |
|---|---|---|---|---|---|---|---|---|---|---|
| Cooperativo (2–5) | 15 | 8 | 12 | 13 | 15 | 18 | 10 | 22 | 13 | **126 s** |
| Solitario | 15 | 8 | 12 | 13 | 15 | 18 | 5 | 22 | 13 | **121 s** |

Ambos totales quedan dentro del rango del GDD (90–150 s). El margen de montaje en el motor es de ±10 s sin salir del rango (SUPUESTO S-09).

---

## 2. Intención por beat

| Beat | Intención emocional | Lo único que el espectador debe recordar | Función en el viaje del naranja |
|---|---|---|---|
| 0 | Ruido que adormece: la gente juega mientras le prohíben lo único real | «BITCOIN IS ILLEGAL» sobre una multitud hipnotizada | El naranja **no** aparece como luz verdadera: solo hay verde/dorado de pantalla y, bajo S-03, un ₿ de propaganda en blanco hueso tachado |
| 1 | Vaciado: del ruido del casino al silencio de la máquina | La alarma que nace y muere | Sin imagen: el oído llega a la fortaleza antes que el ojo |
| 2 | Pequeñez ante el poder | El ₿ encendido en la cima: el poder tiene lo que prohíbe | Primer naranja verdadero: muy alto, muy lejos, en manos del enemigo |
| 3 | El sistema es una máquina que se cierra sola | La cadena de ojos rojos | Sin naranja: solo frío y rojo-señal de amenaza (`#B3202C` puntual) |
| 4 | Terror frío: algo sin cara manda aquí | El giro de cabeza hacia nosotros | Sin naranja: el antagonista se presenta en frío absoluto y silencio |
| 5 | Esperanza contenida: alguien entró | El parche ₿ en la mochila saliendo del agua | El naranja baja y se acerca: primero en la espalda del Infiltrado, luego en el nodo al fondo |
| 6 | No están solos (o sí): una célula | Las siluetas que se separan sin hablar (hasta cinco en cooperativo) | El naranja se multiplica con la célula: un parche pequeño por jugador presente |
| 7 | El precio: otros ya fallaron | La mochila con el parche desteñido | El naranja apagado: lo que queda cuando la resistencia fracasa |
| 8 | Decisión: empieza | El ₿ que se enciende en sus manos | El naranja se enciende bajo la mano del jugador y se convierte en título y en control |

**Orden de apertura (GDD §1, fijo):** el mundo de arriba → la fortaleza → la infiltración. Ningún beat cambia de posición sin decisión de Sr. Stone.

---

## 3. Assets y escenarios por beat

**C** = exclusivo de la cinemática · **R** = reutilizado o adaptado de los niveles del juego.

| Beat | Escenario | Assets |
|---|---|---|
| 0 | **C** — Sala del casino estatal *(solo cinemática: jamás espacio jugable — §0, regla 2)* | **C:** terminal de apuestas modular (1 modelo, instanciado con MultiMesh); multitud de 40–80 ciudadanos sentados (ver Riesgo 1, §7); pantallas con shader de ticker (texturas animadas por UV, no viewports en tiempo real); cartel monumental «BITCOIN IS ILLEGAL» (tratamiento del ₿ según S-03). **R:** kit de hormigón de la zona A para muros y columnas |
| 1 | — | Solo audio |
| 2 | **C** — Exterior de la fortaleza | **C:** fachada monumental (modular, repetición vertical con niebla que esconde el remate); ₿ luminoso de la cima (`#F7931A`). **R:** materiales de hormigón |
| 3 | **R** — Pasillo, compuerta y bahía | **R:** kit de pasillo zona A, compuerta de bóveda, drones Scout. **C:** cámara de seguridad de pared (prop pequeño) y bahía de drones con escotillas |
| 4 | **R/C** — Atrio | **R:** kit monumental zona A. **C:** composición del atrio con haz cenital. **R:** modelo del Banco Central y un dron Scout |
| 5 | **R** — Zona inundada del Bloque 001 (SUPUESTO S-01) | **R:** agua, kit inundado, Infiltrado, EMP, terminal portátil, nodo. **C:** rejilla sumergida practicable |
| 6 | **R** — Misma zona, salida de la rejilla con las bocas de pasillo | **R:** Infiltrado ×5 (el protagonista + hasta cuatro variantes de la célula; variantes de color de tela **dentro de la paleta fría**, parche ₿ `#F7931A` en cada mochila). La composición debe funcionar con 1, 2, 3, 4 o 5 figuras (ver §5) |
| 7 | **R** — Pasillo inundado | **C:** terminal abandonada con pantalla de código a medias; mochila abandonada con parche desteñido. **R:** compuerta, atrio y Banco Central |
| 8 | **R** — Terminal del Beat 7 (S-06) → Bloque 001 | **C:** tarjeta de título (texto y material naranja `#F7931A`). **R:** Bloque 001 como destino, con su cámara de jugador sobre el hombro ya colocada |

**Resumen:** escenarios exclusivos = casino estatal, exterior de la fortaleza, bahía de drones y composición del atrio. Todo lo demás sale del kit del juego, por eso **la cinemática se produce después del bloque de referencia de la Fase 2** (cuando existan el Infiltrado, el Banco Central y los drones finales). Hoy no hay modelos de personajes ni sistema de animación en el proyecto (auditoría de Fase 1; SUPUESTO S-08): este documento es diseño final, no orden de producción inmediata.

**Regla de capa mediática aplicada a los assets:** todo asset de casino (terminales de apuestas, tickers, cartelería del régimen, pantallas) se etiqueta en producción como **asset de cinemática**. Su presencia en un nivel jugable queda limitada a rastro ligero reutilizado como prop suelto (una pantalla, un cartel), nunca como sala ni sistema de juego.

---

## 4. Animaciones necesarias

| Elemento | Animación | Dificultad |
|---|---|---|
| Ciudadanos (Beat 0) | Bucles sentados: pulsar, oscilar y mirar pantalla; 3–4 variantes con desfase aleatorio | Media (por volumen, no por complejidad) |
| Banco Central | Inmóvil con microajustes antinaturales; giro de cabeza (4.4); primer paso (7.6) | **Alta**: lo inquietante está en el tempo; requiere animación a mano |
| Infiltrado | Emerger del agua (5.2), revisar EMP (5.3), activar terminal (5.4), caminar en agua (7.1), respiración en primer plano (7.4), tocar terminal (8.1) | **Alta** en 5.2 (agua + cuerpo + tela mojada); media en el resto |
| Célula (Beat 6) | Emerger y separarse (hasta 5 figuras); gesto de cabeza (6.2) | Media; reutiliza las animaciones del Infiltrado. Cada silueta tiene ruta de salida propia y fija (ver §5) |
| Drones | Salir de la bahía, descender ante el Banco, flotar | Baja-media (procedural + curvas) |
| Cámaras de seguridad | Encendido y giro de cabeza en cadena | Baja |
| Compuertas | Cierre con desaceleración pesada | Baja |
| Rejilla sumergida | Apertura | Baja |
| Agua | Superficie con ondas al emerger y cáusticas animadas | Media (shader + partículas de salpicadura) |
| Cámara virtual | Todos los movimientos de la tabla maestra | Media (curvas en AnimationPlayer) |
| Título | Encendido del grabado naranja | Baja |

**Dirección de animación aplicable:** la cinemática se anima bajo la dirección de animación vigente del proyecto (realismo cinematográfico estilizado, `DIRECCION-ANIMACION-2026-12-18.md` en el repositorio): quietud antinatural para el Banco Central, peso y agua reales para el Infiltrado, nada de movimientos «de videojuego» genéricos en primer plano.

---

## 5. Beat 6 variable — cooperativo 1–5 jugadores (corrección cerrada)

Esta sección sustituye íntegramente la §6.2 del borrador, que trabajaba con «1–4».

- La cinemática recibe `party_size` al iniciar, con rango **1–5** (número real de jugadores de la partida; GDD §1, actualización 2026-12-19, y §7).
- **Dos versiones autoradas en el mismo AnimationPlayer maestro:** `beat6_solo` (6.1 de 5 s, sin 6.2) y `beat6_coop` (6.1 de 7 s + 6.2 de 3 s). No se autora una versión por cada tamaño de partida.
- **En cooperativo hay cinco posiciones de silueta compuestas de antemano** (una por jugador posible), cada una con su posición en el encuadre y su dirección de salida fijas. Las siluetas que excedan `party_size` se ocultan: con 2 jugadores se ven 2, con 3 se ven 3, con 4 se ven 4 y con 5 se ven las 5. La composición del plano picado alto (6.1) está pensada para que ningún hueco se lea como «falta alguien»: las rutas de separación divergen desde la rejilla y el encuadre no depende de que estén las cinco.
- **En solitario** (`party_size = 1`) se reproduce `beat6_solo`: el Infiltrado solo ante las bocas de pasillo, elige una. Es la misma cinemática; solo cambia este beat (GDD §1).
- **Estado en código:** el cooperativo en red **no existe hoy en el código** (auditoría de Fase 1; se construye tras el núcleo en solitario, GDD §13). Hasta que exista, se produce y se prueba `beat6_solo`; `beat6_coop` queda autorada en este guion y preparada en la estructura de la escena, sin probarse en partida real (SUPUESTO S-07).

---

## 6. Diseño de sonido por beat (solo la cinemática)

Alcance: esta sección fija la **función** sonora de cada beat de la cinemática. El detalle sonoro fino del gameplay (detección por ruido, Threat Director, mezcla en partida) vive en su propio documento y no se duplica aquí.

Sin música licenciada. El carácter musical de diseño son **drones electrónicos graves y fríos con un único motivo de dos notas asociado al naranja**, que suena solo en 2.2, 5.5, 8.1 y 8.3 — como **propuesta del desglose, no del GDD**: queda recogido como SUPUESTO S-10 (§9) y no se produce como decisión hasta que Sr. Stone lo apruebe.

| Beat | Capas | Silencios y entradas (función) |
|---|---|---|
| 0 | Ambiente de casino (campanillas, jingles digitales, murmullo sin palabras), clics de botones y ticker | Crece sin pausa hasta saturar; **corte total** en el corte a negro: el contraste ruido→nada es la primera información del juego |
| 1 | Zumbido de servidores (subgrave), goteo lejano y alarma que nace y muere | **1 s de silencio absoluto** al inicio; el resto entra por capas: la instalación se oye antes de verse |
| 2 | Viento en hormigón y zumbido lejano | El viento se apaga en 2.2; entra el motivo naranja muy bajo (S-10): el sonido marca el primer naranja como el ojo lo ve |
| 3 | Clacs eléctricos en cadena (acelerando), golpe de compuerta y rotores | Ritmo mecánico creciente; ningún silencio: el sistema no duda |
| 4 | Zumbido grave, rotor que baja y pitidos de datos | **Silencio total en el giro de cabeza (4.4)**: el momento más silencioso de la cinemática; el terror se hace con ausencia, no con golpe |
| 5 | Agua (romper la superficie, goteo) y respiración; clic del EMP y pitido de la terminal | Motivo naranja en 5.5 (S-10) sincronizado con el pulso del nodo: sonido y luz dicen «esto es lo mismo que lo de la cima, pero cerca» |
| 6 | Agua y pasos que se separan y se apagan en distintas direcciones (panoramizados; en cooperativo, una dirección por silueta presente, hasta cinco) | Termina en silencio de pasos: la célula se dispersa y el jugador se queda solo con el espacio |
| 7 | Pasos en agua, zumbido de pantalla, respiración, compuerta lejana y el paso del Banco | **7.3 y 7.4 casi en silencio** (el costo se escucha como vacío); el paso del Banco (7.6) es seco y **sin reverberación**: antinatural a propósito |
| 8 | Pulso grave que crece, golpe del título y ambiente del nivel | **1 s de silencio** antes del título (8.2); el ambiente del nivel entra bajo el fundido de 8.4 para que la entrega del control no tenga salto sonoro (ver §8.4) |

**Mezcla y entrega:** todas las capas se autoran como pistas del AnimationPlayer maestro (§8.1), con los silencios marcados como eventos de la línea de tiempo — no como «huecos» de mezcla — para que un salto de cinemática (§8.3) corte también el audio de forma limpia en el fundido de salida.

---

## 7. Riesgos: los 5 planos más difíciles y su alternativa barata

| Plano | Por qué es difícil | Alternativa que conserva la intención |
|---|---|---|
| **0.1–0.2 — Multitud del casino** | 40–80 personajes animados más pantallas: mucho modelado, variantes y rendimiento | Pocas figuras en primer término (6–10) y el resto como **siluetas recortadas planas** contra las pantallas; la sobreexposición del neón de pantalla esconde el detalle. Encuadres más cerrados que sugieren la escala |
| **5.2 — Emerger del agua** | Cuerpo, tela mojada, salpicaduras e interacción con el agua | Encuadrar **desde la espalda a ras de agua**: la superficie tapa la cintura; salpicadura con partículas y un anillo de ondas por shader. La capucha empapada se resuelve con material (roughness más baja), no con simulación de tela |
| **2.1 — Fachada a escala imposible** | Modelar algo «infinito» sin reventar el presupuesto | Módulo de fachada repetido verticalmente; la niebla volumétrica esconde el remate y el fondo. La escala la vende el tilt-up lento, no los polígonos |
| **4.4 — Giro de cabeza del Banco** | Todo depende del tempo: si se ve mecánico o torpe, el plano muere | Animación a mano con referencias de quietud y aceleración seca, iterada en el motor. Si no convence: **corte en el instante del giro** (la cabeza ya girada en 4.4, sin ver el movimiento) más el silencio total |
| **6.1 coop — Siluetas que se separan** | Hasta cinco personajes coordinados y un plano que funciona con cualquier número entre 2 y 5 | Plano picado alto donde las figuras son pequeñas: basta un ciclo de caminar por figura y rutas distintas precompuestas. Producir solo la versión en solitario hasta que exista el cooperativo (S-07) |

Ninguna alternativa cambia la intención del beat (§2): si una alternativa obligara a cambiar lo que el espectador debe recordar, deja de ser alternativa válida y el plano vuelve a diseño.

---

## 8. Notas técnicas — Godot 4.3 (tiempo real)

### 8.1 Estructura recomendada
- **Escena `cinematic_bloque_cero.tscn` con un AnimationPlayer maestro** que gobierna cámara (Camera3D por plano o una sola Camera3D con cortes por pista), personajes (llamando a sus AnimationPlayer propios), luces, audio (pistas de audio) y eventos (pistas de método). *Motivo:* AnimationPlayer ya integra todo en una sola línea de tiempo editable; un sistema propio sería trabajo innecesario.
- **Cada beat es una subescena** instanciada y liberada a su turno. Así se mantiene la memoria baja y cada escenario solo existe mientras se ve.
- **Los cortes son cambios de cámara activa**, no cargas. Cargar en mitad de la cinemática produce tirones.
- El Beat 6 se implementa como dos animaciones del maestro — `beat6_solo` y `beat6_coop` — seleccionadas por `party_size` (1–5) al iniciar la escena (§5).

### 8.2 Cuándo se ve
- Solo al iniciar una campaña nueva (NEW PROTOCOL), según GDD §1. No se reproduce en continuaciones ni al cargar partida.

### 8.3 Saltar la cinemática
- Saltable **solo tras la primera visualización completa**: al terminar la primera reproducción íntegra se guarda la marca `bloque_cero_visto = true` en los ajustes del jugador (en `user://`, no en el guardado de una partida concreta).
- **Mantener pulsado** el botón de saltar 1,5 s, con un indicador circular discreto. *Motivo:* evita saltarla por accidente.
- Al saltar: fundido a negro de 0,5 s (con fundido de audio sincronizado) y luego **el mismo camino que el final normal** (§8.4): el nivel debe estar cargado o cargarse bajo ese fundido; nunca se entrega el control sobre una escena a medio cargar.

### 8.4 Transición sin corte visible al gameplay (Beat 8)
El GDD §1 cierra el Beat 8 con «Corte al Bloque 001, con el control en manos del jugador». Este breakdown lo ejecuta **sin corte visible** mediante el negro y el título que el propio guion ya contiene — el cambio de escena ocurre tapado, y la entrega al jugador es un fundido:

1. **Carga en segundo plano** del Bloque 001 con `ResourceLoader.load_threaded_request()` desde el Beat 5. Cuando llega el Beat 8, el nivel ya está en memoria (y siempre dentro del presupuesto de carga de bloque ≤5 s de la §8.5: la carga solapada con la cinemática no puede convertirse en espera al final).
2. Durante el **negro de 8.2 y el título de 8.3** se instancia el nivel y se libera la escena de la cinemática. El negro tapa el cambio.
3. El nivel arranca con la **cámara del jugador ya en su rig sobre el hombro** (tercera persona oficial del proyecto), en la posición inicial, y el plano 8.4 es solo el fundido desde negro sobre esa cámara. No hay reposicionamiento visible de cámara entre cinemática y gameplay.
4. El ambiente de audio del nivel empieza a sonar bajo el final del título para que no haya un salto sonoro.
5. El control se entrega al terminar el fundido. La entrada del jugador permanece bloqueada durante el fundido para no mover al personaje a ciegas.
6. En cooperativo, la entrega se hace cuando todos los jugadores presentes (1–5) tienen el nivel instanciado; el fundido de 8.4 no se abre por jugador por separado.

### 8.5 Rendimiento (presupuesto cerrado)
La cinemática corre en la misma máquina y al mismo objetivo que el juego (Art Bible v2 §10). Presupuesto que ningún beat puede romper:

- **1080p · 60 FPS promedio, mínimos ≥45 FPS · VRAM ≤5,5 GB · RAM del proceso ≤8 GB · carga de bloque ≤5 s** (la carga del Bloque 001 durante la cinemática cuenta contra este último límite).
- El Beat 0 es el más pesado (multitud + pantallas). Medidas obligatorias: MultiMesh para las terminales de apuestas, LODs agresivos en la multitud, pantallas con shader barato (texturas animadas por UV, **no** viewports en tiempo real), y la alternativa barata del Riesgo 1 (§7) como primera palanca si el beat no entra en presupuesto.
- La medición se hace en el hardware objetivo (Alienware de entrada, RTX 4050 Laptop 6 GB), en el motor, con la cinemática completa de principio a fin — no por planos sueltos — antes de dar cualquier beat por terminado. Un beat que solo entra en presupuesto recortando su intención (§2) vuelve a diseño (§7).

---

## 9. SUPUESTOS — pendientes de la palabra de Sr. Stone

> **Regla de esta sección:** nada de lo siguiente es una decisión. Es la lista completa de los supuestos del §8 del borrador, trasladados sin perder ninguno, más los dos supuestos señalados expresamente en el encargo de este documento final (S-03 y S-06, que ya eran los supuestos 3 y 6 del borrador) y un supuesto derivado detectado en la verificación cruzada (S-11). La producción de cada punto afectado queda sujeta a la palabra de Sr. Stone. Para cada supuesto se dice **qué cambia si decide lo contrario**.

**S-01 — El vientre inundado de los Beats 5–7 es el Bloque 001 (THE UNDERGROUND) o un espacio construido con su kit**, para que la transición del Beat 8 llegue a ese nivel.
*Si decide lo contrario:* los Beats 5–7 necesitan un escenario inundado propio (exclusivo de cinemática), la rejilla y las bocas de pasillo dejan de reutilizar el kit del 001, y la transición de 8.4 exige un corte o un espacio intermedio nuevo; suben coste de assets (§3) y riesgo de la transición (§8.4).

**S-02 — El ₿ encendido en la cima de la fortaleza (Beat 2) se interpreta como la señal de que la élite acumula en secreto lo que prohíbe.** Por eso es naranja auténtico, a diferencia del ₿ tachado del cartel.
*Si decide lo contrario:* el Beat 2 pierde su lectura narrativa («el poder tiene lo que prohíbe», §2) y hay que redefinir qué significa ese ₿ — otra función exigiría reescribir la intención del beat y, probablemente, su tratamiento de luz y sonido.

**S-03 — (Supuesto señalado expresamente) El ₿ del cartel «BITCOIN IS ILLEGAL» NO es naranja: va en blanco hueso con tachadura roja**, para que el primer naranja verdadero de la obra aparezca después, en el Beat 2 («el viaje del naranja»). Es propuesta del desglose en borrador, no del GDD; la Art Bible v2 (§9) lo recoge igualmente como **pendiente de decisión de Sr. Stone** y no lo da por estándar.
*Si decide lo contrario (el ₿ del cartel en naranja `#F7931A`):* el primer naranja deja de ser el de la cima (2.2) y pasa a ser el de la propaganda del régimen en 0.4; el viaje del naranja se reordena (la resistencia y el régimen compartirían color desde el primer minuto), y hay que reescribir la idea rectora (§0), la intención del Beat 0 y del Beat 2 (§2) y el plano 2.2, que ya no podría presentarse como «el primer naranja».

**S-04 — La luz de las pantallas sobre las caras del Beat 0 se acepta como neón permitido**: sale de pantallas del régimen y ocurre en cinemática. La arquitectura del casino sigue fría.
*Si decide lo contrario:* el Beat 0 pierde su fuente de luz principal sobre la multitud; los planos 0.1–0.2 necesitan otra motivación lumínica fría y el contraste «pantallas que gritan / piedra que calla» se debilita o se rediseña.

**S-05 — «El que lo intentó antes» (Beat 7) se representa con una mochila abandonada y su parche desteñido, sin cuerpo ni gore**, de acuerdo con el tono de la Art Bible.
*Si decide lo contrario:* el Beat 7 gana un elemento de presencia humana caída que hoy no existe en assets ni en animación (§3–§4), cambia el tono del beat más silencioso de la cinemática y exige revisar la clasificación de contenido del juego.

**S-06 — (Supuesto señalado expresamente) La terminal del Beat 8 es la misma terminal abandonada del Beat 7**: el Infiltrado retoma el intento del anterior, y por eso el plano 8.1 vuelve sobre ella.
*Si decide lo contrario (es otra terminal):* hay que cambiar 8.1 (nueva posición de cámara y nuevo recorrido del Infiltrado entre 7.6 y 8.1, o un corte que lo justifique), se pierde el sentido de «retomar el intento» que cierra el Beat 7, y la intención del Beat 8 (§2) debe reescribirse.

**S-07 — El cooperativo no existe aún en el código**: el Beat 6 se produce primero en su versión solitaria; la versión cooperativa (ahora 1–5, §5) queda autorada en guion y preparada en estructura, sin producirse ni probarse en partida hasta que exista el cooperativo.
*Si decide lo contrario (producir el cooperativo del Beat 6 antes que el sistema cooperativo del juego):* se animarían hasta cinco siluetas sin partida real donde validarlas, con riesgo de rehacer la coreografía cuando el cooperativo exista; el orden de producción de la Fase 2 cambiaría.

**S-08 — No hay assets de personajes ni sistema de animación hoy** (auditoría de Fase 1: cero modelos y cero AnimationPlayer). Este breakdown es diseño final: la producción empieza después de la Fase 2, cuando existan el Infiltrado, el Banco Central y los drones finales.
*Si decide lo contrario (adelantar la producción de la cinemática a antes de la Fase 2):* habría que modelar y animar el elenco dos veces — una versión provisional para la cinemática y la final para el juego — o aceptar que la cinemática quede visualmente por debajo del gameplay, rompiendo la regla de «misma imagen que el gameplay».

**S-09 — Las duraciones son orientativas**: el montaje final en el motor puede mover ±10 s sin salir del rango de 90–150 s del GDD.
*Si decide lo contrario (duraciones cerradas plano a plano):* cualquier ajuste de montaje en el motor exigiría volver a aprobación, y los totales de la §1 (126 s / 121 s) pasarían a ser compromiso exacto de producción.

**S-10 — El motivo musical de dos notas asociado al naranja es propuesta de este desglose, no del guion (GDD).**
*Si decide lo contrario:* desaparece el hilo sonoro que une 2.2, 5.5, 8.1 y 8.3; el diseño de sonido (§6) conserva drones graves y silencios, pero el viaje del naranja se cuenta solo con imagen, y hay que buscar — o renunciar a — otra marca sonora de reconocimiento.

**S-11 — (Derivado de la verificación cruzada, §10) El nombre diegético «ONE» para la stablecoin del Banco.** El GDD §1 (Beat 0) y §1B lo usan al describir el mundo («la stablecoin ONE en todas las manos»), pero la Art Bible v2 (§9) lo registra expresamente como **nombre propuesto pendiente de aprobación de Sr. Stone** y prohíbe usarlo en señalética y pantallas hasta que él lo decida. Este breakdown, por tanto, **no fija «ONE» en ningún texto visible** de la cinemática (ni en pantallas del Beat 0, ni en el ticker de 0.3, ni en cartelería): las pantallas muestran apuestas, cifras y meme coins sin nombre de stablecoin.
*Si lo aprueba:* «ONE» entra en las pantallas y la propaganda del Beat 0 en la siguiente revisión de este documento. *Si lo rechaza o lo sustituye:* se usa el nombre que él dicte, sin tocar ningún otro plano.

---

## 10. Verificación cruzada

Contraste de este documento final contra las autoridades del proyecto, hecho el 2026-12-19 sobre el checkout de `main` en `/tmp/bp-sprint/`:

| Fuente | Qué se verificó | Resultado |
|---|---|---|
| **GDD §1 — «BLOQUE CERO»** (diseño de Juan, 2026-12-17) | Los 9 beats y su orden (mundo de arriba → fortaleza → infiltración); duración 90–150 s; se ve al iniciar campaña nueva; saltable tras la primera visualización completa; sin spoilers; tiempo real en Godot con la misma imagen que el gameplay; Beat 6 refleja el número real de jugadores | **Conforme.** Los 9 beats, el orden y cada acción de guion están en la tabla maestra (§1) sin añadidos de historia. Totales 126 s / 121 s dentro de rango |
| **GDD §1 — actualización del Beat 6 (2026-12-19)** | El máximo cooperativo pasa a 5: las siluetas del Beat 6 son **hasta cinco** y la referencia «(1–4)» se lee «(1–5)» | **Aplicada en todo el documento** (§0 regla 1, §1 planos 6.1–6.2, §5, §8.4 punto 6). No queda ninguna referencia «1–4» / «2–4» como norma vigente |
| **GDD §1B + §12f** (corrección 2026-12-17, 18:54 AST) | La economía de gambling/espectáculo es capa animada (cinemáticas); en el juego, solo rastro ligero; el neón de casino vive solo en pantallas y no cambia la paleta arquitectónica | **Conforme.** §0 regla 2, §3 (assets de casino etiquetados como exclusivos de cinemática) y §1 (Beat 0 como único escenario-casino, marcado «jamás espacio jugable») |
| **Decisiones de dirección de arte 2026-12-18** (`DECISIONES-DIRECCION-DE-ARTE-2026-12-18.md`) | Oro frío (pálido, oliva, saturación baja, nunca emisivo); rojo como categoría «señal de amenaza» (pequeño, emisivo, nunca ambiente) | **Aplicadas.** §0 regla 3 y toda la columna «Luz y color» de la §1. El borrador ya trabajaba el rojo como señal; este final lo fija al valor oficial `#B3202C` |
| **Art Bible v2 (borrador, 2026-12-19) §2** | Tres capas del mundo; la piel mediática es sobre todo material de cinemáticas, en el juego rastro ligero | **Conforme** (§0 regla 2, §3) |
| **Art Bible v2 §3** | Paleta oficial: naranja `#F7931A` único cálido físico; oro frío nunca emisivo; rojo `#B3202C` solo señal de amenaza; verde Cipher `#33FF66`; neón casino solo en pantallas | **Conforme.** Todos los valores de la tabla maestra son los de esta paleta; los valores fuera de paleta del borrador se corrigieron (ver §11, D-04 y D-05) |
| **Art Bible v2 §9** | El ₿ del cartel de «BLOQUE CERO» en blanco hueso es **propuesta de un borrador, no estándar**: entra solo si Sr. Stone lo aprueba. El nombre «ONE» tampoco se usa hasta su decisión | **Conforme y reforzado.** Ambos quedan como supuestos expresos (S-03 y S-11), no como diseño cerrado |
| **Art Bible v2 §10 + Directiva de Elevación de Calidad (2026-12-18)** | Presupuesto Alienware de entrada: 1080p, 60 FPS promedio, mínimos ≥45, VRAM ≤5,5 GB, RAM ≤8 GB, carga ≤5 s | **Conforme.** §8.5 lo fija como presupuesto cerrado de la cinemática, con medición completa en el hardware objetivo |
| **Decisiones del día 2026-12-19** | Cooperativo **1–5** (sustituye 1–4); orden de producción por bloques con foco en el Bloque 001 tras la Fase 1.5; tercera persona oficial (cámara sobre el hombro) | **Aplicadas.** Coop 1–5 en §0/§1/§5; la cinemática se produce tras el bloque de referencia de la Fase 2 (§3, S-08); la entrega de 8.4 se hace sobre el rig de cámara sobre el hombro (§8.4 punto 3) |
| **Alcance — final secreto** | Nada del final secreto de la campaña en la apertura, ni en este documento ni en la cinemática | **Verificado.** El borrador no lo mencionaba; este final tampoco lo contiene: solo consta la nota de exclusión, sin nombrar su contenido |

**Tensiones detectadas en la verificación (hechos, no decisiones de este documento):**

- **T-1 — «ONE»:** el texto del GDD (§1 Beat 0 y §1B) usa el nombre «ONE» como si fuera el nombre de la stablecoin, mientras la Art Bible v2 (§9) lo mantiene como propuesta pendiente de aprobación. Este breakdown sigue a la Art Bible en lo visible (ningún rótulo «ONE» en pantalla) y lo deja como SUPUESTO S-11. La armonización del texto del GDD queda fuera del alcance de este documento.
- **T-2 — Cierre del Beat 8:** el GDD §1 dice literalmente «Corte al Bloque 001». El borrador — y este final, por encargo expreso — ejecutan la entrega **sin corte visible**, usando el negro (8.2) y el título (8.3) que el propio guion contiene como tapa del cambio de escena (§8.4). Si Sr. Stone prefiere el corte seco literal del GDD, el cambio es de una línea en §8.4 y no afecta a ningún otro plano.
- **T-3 — Texto residual «1–4» en el GDD:** la nota de producción de tiempo real de GDD §1 aún dice «(1–4)» al explicar por qué el Beat 6 se hace en tiempo real; la propia actualización 2026-12-19 del Beat 6 ordena leerla «(1–5)». Este documento aplica la lectura actualizada en todas partes.
- **T-4 — Rojo del GDD §12b:** el texto antiguo de la capa de decadencia menciona «luz roja de emergencia»; la decisión fechada 2026-12-18 (rojo = señal de amenaza, nunca ambiente) prevalece y es la aplicada aquí. La armonización de ese texto del GDD es tarea documental menor, ajena a este breakdown (ya anotada en el contraste de la Art Bible).

---

## 11. Diferencias contra el borrador (2026-12-18)

| # | Diferencia | Borrador v0.1 | Este documento final |
|---|---|---|---|
| D-01 | **Cooperativo** | «1–4 jugadores» / «2–4 jugadores»: cabecera, Beat 6 (§6.2 del borrador), plano 6.1 («2–4 siluetas») y totales («cooperativo 2–4») | **1–5 / 2–5 en todo el documento**: cabecera, §0 regla 1, planos 6.1–6.2 (hasta cinco siluetas), §5 reescrita (cinco posiciones compuestas, ocultación por `party_size` 1–5) y totales |
| D-02 | **Capa mediática / gambling** | La regla «el espectáculo es de las cinemáticas» estaba implícita en el Beat 0, sin formular | Formulada como **regla cerrada** (§0 regla 2): la economía de apuestas vive solo en cinemáticas; en el juego, rastro ligero. Los assets de casino quedan etiquetados como exclusivos de cinemática (§3) y el escenario del Beat 0 marcado «jamás espacio jugable» |
| D-03 | **Oro** | «Dorado `#FFD23F`» sin distinguir dorado de pantalla de oro físico; riesgo de leerlo como metal cálido | Distinción expresa: el dorado del Beat 0 es **luz de pantalla** (piel mediática, §12f) y no le aplica la regla del oro físico; el **oro físico es frío, nunca emisivo** (§0 regla 3). Ningún plano de la cinemática usa oro físico emisivo |
| D-04 | **Rojo — valor** | Pilotos y ojos en `#E0262F` (plano 3.1) y «rojo de mercado» sin valor en la decisión del cartel | Valor oficial único **`#B3202C`** en todos los planos (3.1, 3.3, 4.3), siempre puntual y emisivo, categoría señal de amenaza, nunca luz de ambiente |
| D-05 | **Naranja — valor** | El nodo del Beat 5 brillaba en `#FF9A1F` (plano 5.5), distinto del `#F7931A` de 2.2 y 8.1 | Valor oficial único **`#F7931A`** para todo naranja físico y emisivo de la cinemática (2.2, 5.2 como tela, 5.5, 6.1, 8.1, 8.3). El parche desteñido de 7.3 queda descrito como naranja apagado desaturado **sin emisivo**, sin valor inventado |
| D-06 | **Supuestos** | §8 con 10 supuestos numerados, mezclados con notas de producción | Sección propia y cerrada (§9): los **10 supuestos completos**, con los dos señalados expresamente (el ₿ del cartel → S-03; la terminal Beat 8 = Beat 7 → S-06) destacados como tales, **cada uno con qué cambia si Sr. Stone decide lo contrario**, más el supuesto derivado S-11 («ONE»). Ningún supuesto se presenta ya como decisión en el cuerpo del documento: el tratamiento del cartel en 0.4 y la identidad de la terminal en 8.1 remiten a S-03 y S-06 |
| D-07 | **Cabecera y estado** | «Borrador v0.1», con la nota de que la producción va tras la Fase 2 | **Breakdown final de diseño**, con la línea de cabecera exigida: «la producción de la cinemática queda sujeta a la aprobación de los supuestos por Sr. Stone». La dependencia de la Fase 2 se conserva como supuesto S-08 y en §3 |
| D-08 | **Presupuesto de rendimiento** | «RTX 4050 6 GB, 1080p, 60 FPS» genérico y remisión a la Art Bible | Presupuesto cerrado y completo (§8.5): **1080p/60 promedio, mínimos ≥45 FPS, VRAM ≤5,5 GB, RAM ≤8 GB, carga ≤5 s**, con la carga del Bloque 001 contando contra el límite y medición completa en el hardware objetivo |
| D-09 | **Totales de duración (corrección aritmética)** | «127 s coop / 122 s solo», con la suma del Beat 4 contada como 16 s | Los planos del Beat 4 suman **15 s** (5+3+3+4), no 16: el borrador arrastraba **1 s de más**. Totales corregidos y verificados plano a plano: **126 s cooperativo / 121 s solitario**, ambos dentro del rango 90–150 s del GDD. Ningún plano cambió de duración |
| D-10 | **Transición al gameplay** | §6.4 del borrador: procedimiento en 5 pasos bajo el negro y el título | Conservado y completado (§8.4): se añade la entrega sincronizada en cooperativo 1–5 (punto 6), la precisión de la cámara sobre el hombro (tercera persona oficial) y la tensión T-2 con la redacción literal del GDD («Corte al Bloque 001») |
| D-11 | **Sonido** | Tabla por beat con el motivo de dos notas presentado dentro del diseño | Misma tabla y misma función por beat (§6), pero el motivo de dos notas queda **degradado a supuesto** (S-10) en cada mención, y el alcance se limita expresamente a la cinemática: el detalle sonoro fino del gameplay queda fuera, en su documento |
| D-12 | **Final secreto** | Sin menciones (verificado) | Sin menciones, y con **nota expresa de exclusión** en cabecera y en §10: nada de ese material entra en la apertura ni en este documento. No hubo pasaje que retirar; la retirada queda anotada como innecesaria tras la verificación |
| D-13 | **Verificación cruzada** | El borrador declaraba «pendiente de contraste formal contra el GDD» | Contraste hecho y cerrado en §10 (GDD §1, §1B, §12f; decisiones 2026-12-18; Art Bible v2 §2, §3, §9, §10; decisiones del 2026-12-19), con cuatro tensiones de hecho registradas (T-1 a T-4) sin resolver por cuenta de este documento |

**Lo que no cambió:** los 9 beats y su orden, la tabla de planos en su estructura y duraciones individuales (salvo la corrección aritmética de totales, D-09), la intención por beat, el inventario de assets y animaciones, los cinco riesgos con sus alternativas, y la estructura técnica de Godot 4.3 (AnimationPlayer maestro, subescenas por beat, carga enhebrada desde el Beat 5, salto con marca en `user://`). El borrador era sólido; este documento lo cierra contra las decisiones posteriores y separa, por fin, lo decidido de lo supuesto.

---

*Fin del breakdown final de diseño de «BLOQUE CERO» — 2026-12-19. La producción de la cinemática queda sujeta a la aprobación de los supuestos de la §9 por Sr. Stone.*
