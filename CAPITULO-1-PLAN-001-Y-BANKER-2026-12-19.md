# CAPÍTULO 1 — PAQUETE DE ARRANQUE: BLOQUE 001 + THE BANKER (2026-12-19)

**Orden de Sr. Stone (2026-12-19 11:27 AST):** «Empecemos con el primer mapa y con The Banker, eso es lo que tenemos que empezar».

Este paquete deja el Capítulo 1 listo para producirse: qué se construye, en qué orden y con qué validación. La preparación (este documento y sus insumos) arranca hoy, en paralelo. La producción dentro del motor queda sujeta a la decisión de Sr. Stone sobre la puerta de la Fase 1.5 (ver §5).

## 1. El primer mapa — Bloque 001 THE UNDERGROUND

**Identidad del mapa (de las referencias oficiales):** la bóveda inundada de los niveles bajos — decadencia verde-azulada sumergida, la terminal con el ₿ encendido como único punto cálido, el Banco patrullando al fondo, el haz de luz como firma. Referencias que mandan: keyframe objetivo de THE UNDERGROUND (`assets/concepto-final/`), `decadencia-inundado-verde.jpg`, `decadencia-tunel-sumergido.jpg` y el umbral a la niebla (`ref-umbral-niebla-dron-esferico-2026-12-19.jpg`) para la entrada.

**Intocable:** dimensiones funcionales, rutas de navegación, puntos de interacción, posiciones de los 3 nodos y del código final, escondites (armarios/mesa) y rutas de persecución. La transformación es de piel.

**Capas, en orden, suite en verde y evidencia tras cada una:**
1. Entorno e iluminación (niebla, haz de luz, tonos fríos)
2. Materiales PBR (concreto húmedo, metal envejecido, oro frío donde aplique)
3. Props y vestimenta (terminales, mobiliario, restos del mundo inundado)
4. Agua e inundación (superficie, reflejos de la capa cypher, goteos)
5. Atmósfera (partículas, humedad, grano; rojo solo como señal de amenaza)

**Validación:** las 6 vistas de la Directiva + antes/después + prueba de rendimiento contra el presupuesto Alienware de entrada.

## 2. THE BANKER — hoja de producción del personaje

**Aspecto (su imagen oficial, `the-banker-oficial.jpg`):** banquero obeso, de gafas y puro, reclinado entre fajos de billetes, tarjetas holográficas CBDC en la mano, anillos y gemelos de templo bancario, la bóveda rotulada BITCOIN a su espalda. Silueta: masa y riqueza inmóvil — el poder que no se levanta porque el mundo viene a él.

**Animación (Dirección de Animación — Cinematic Stylized Realism):** set propio del personaje: reposo con el puro, gesto de ofrecer/contar billetes, el lanzamiento de la trampa, el golpe, reacción al perder el rastro, y su presencia en las cinemáticas. Nada de movimientos que revelen información que el personaje no conoce.

**Cinemáticas del capítulo:** presentación del Banker (su primera aparición, antes o al abrirse el 003) y cierre del capítulo tras su caída. Guion visual a partir de su retrato y del mundo de la Gran Prohibición: el banquero rodeado de lo que el pueblo tiene prohibido tocar.

## 3. El encuentro del 003 — con su habilidad DEFINITIVA

**Habilidad (aprobada por Sr. Stone, 2026-12-19):** golpes que reducen un **15 % la velocidad de reparar computadoras** + **trampas de bolsas de monedas** atadas a la pierna hasta cortarlas con una cuchilla.

**Diseño del encuentro (a construir sobre esa habilidad):**
- Las trampas de bolsas son el peligro del espacio: pisar su radio o ser alcanzado ata la bolsa a la pierna — hace ruido al moverse (alimenta la detección) y obliga a detenerse a cortarla con la cuchilla, quieto y expuesto.
- Su golpe no busca matar: busca **hacerte lento** — cada golpe baja tu velocidad de reparación un 15 %, así que hackear bajo su presión se vuelve una carrera más larga contra los temporizadores de los nodos.
- El andamiaje provisional actual del 003 (archivo de papel, tormenta de papel) se mantiene como ambiente del archivo de la deuda; la pelea se rige por la habilidad definitiva, no por el andamiaje.
- Reglas intactas: no conoce tu posición por magia (te detecta por sus medios: trampas, ruido, visión); puede caer permanentemente en su capítulo; el Banco Central sigue presente en el nivel y nunca cae.

## 4. Orden de producción del capítulo

1. Contraste y cierre de la Art Bible (Prompt 1) — con las 12 referencias + keyframes
2. Bloque 001 por capas (§1) → juicio del estándar
3. Bloques 002 y 003 al mismo estándar
4. THE BANKER: modelo → animaciones → encuentro del 003 (§3) → cinemáticas
5. Paquete de vitrina del capítulo cerrado → juicio de Sr. Stone → Capítulo 2

## 5. La puerta — DECIDIDA (2026-12-19 11:29 AST)

Sr. Stone pidió la recomendación de Jarvis para la perfección y ordenó ejecutarla («Haz eso entonces»): **la puerta se mantiene.** La producción visual dentro del motor arranca al cerrar los cimientos (Tarea 7, tag v0.31); toda la preparación corre desde ya en paralelo.

Motivo técnico registrado: la Tarea 5, en su paso 2, **regenera las escenas de los 18 niveles desde los builders** — empezar la transformación visual del 001 hoy chocaría con esa regeneración (la misma escena tocada por dos lados) y obligaría a rehacer trabajo. La preparación — este paquete, el contraste de la Art Bible y el catálogo de assets — no choca y avanza desde hoy.

## ADENDA — TAMAÑO OBJETIVO DEL BLOQUE (2026-12-19 11:47 AST)

Sr. Stone fijó el tamaño objetivo en **~10.000 m² por bloque** (hoy el 001 tiene 2.592 m²). La transformación del 001 incluye por tanto una capa previa: la **ampliación por cáscara** — anillo perimetral nuevo alrededor del núcleo validado, que queda intacto (ver `INFORME-DIMENSIONES-ARMAS-2026-12-19.md`). El orden de capas del §1 se aplica sobre el mapa ya ampliado.

## IMAGEN OBJETIVO DEL 001 AMPLIADO (2026-12-19 12:05 AST)

Generada y mostrada a Sr. Stone como imagen objetivo del Bloque 001 a la nueva escala (~10.000 m²): `assets/concepto-final/media-generation-photorealistic-cinematic-conce-0-6b32da6e-a356-4476-b238-5dbd81ed68dc.webp` — la bóveda inundada con anillo perimetral de cámaras y pasarelas, la terminal ₿ naranja como único color cálido, el Banco sin rostro bajo el haz de luz, drones de ojo rojo puntual, el infiltrado de espaldas con el parche ₿ y la capa cypher verde reflejada en el agua. Es concepto para aprobación visual de Sr. Stone, no una captura del juego.
