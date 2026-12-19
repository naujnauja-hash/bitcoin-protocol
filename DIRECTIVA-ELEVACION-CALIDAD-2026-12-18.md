# DIRECTIVA DE ELEVACIÓN DE CALIDAD — BITCOIN PROTOCOL
**Emitida por Juan (Sr. Stone) el 2026-12-18. Autoridad de producción: este documento reordena las prioridades de construcción. El GDD.md sigue siendo la autoridad de DISEÑO; esta directiva es la autoridad de ORDEN Y ESTÁNDAR DE PRODUCCIÓN.**

## Objetivo
Elevar BITCOIN PROTOCOL desde su estado actual hasta un estándar de producción comercial de alta calidad, mejorando todos los sistemas existentes sin sacrificar estabilidad, identidad, rendimiento ni coherencia. No se trata de añadir contenido indiscriminadamente: cada elemento que ya existe debe alcanzar su mejor versión posible.

## FASE 1 — AUDITORÍA COMPLETA DEL PROYECTO (PRIMERO, antes de modificar código)
Examinar: arquitectura y organización del código; dependencias entre sistemas; calidad y reutilización de componentes; sistemas duplicados o innecesariamente complejos; errores potenciales y problemas de memoria; rendimiento CPU/GPU; física, colisiones y navegación; comportamiento de la IA; calidad de animaciones y transiciones; estado de los 17 bloques construidos; estado de los 4 bloques pendientes; cobertura y limitaciones de las 209 pruebas existentes.
**No suponer que algo está bien porque existe o porque una prueba pasa.**
Entregable: informe de auditoría que clasifique CADA sistema: **Aprobado / Funcional, pero mejorable / Necesita rediseño / Incompleto / No validado**. Identificar los **diez problemas de mayor impacto** y priorizarlos. No eliminar sistemas funcionales sin demostrar que existe una alternativa mejor.

## FASE 2 — ELEVACIÓN VISUAL Y ARTÍSTICA
Dirección artística unificada: identidad visual propia, sensación de mundo abierto, escala, profundidad, tecnología y realismo.
- **Escenarios** (auditar cada entorno individualmente): geometría y composición arquitectónica, escala y proporciones, distribución de objetos, materiales PBR, texturas de alta calidad, iluminación global, sombras y reflejos, niebla y profundidad atmosférica, desgaste/suciedad/deterioro, señalización y elementos narrativos, vegetación cuando corresponda, partículas y efectos ambientales. Cada escenario cuenta una historia visual sin depender de explicaciones. Evitar habitaciones vacías, repetición evidente de módulos, superficies genéricas, decoración sin propósito.
- **Identidad Bitcoin orgánica** (no solo el símbolo ₿ en paredes): infraestructura de minería y procesamiento, centros de datos, redes de comunicación, terminales y nodos, representaciones visuales de bloques y transacciones, arquitectura financiera, identidad corporativa, sistemas económicos y tecnológicos, cultura clandestina y resistencia. Bitcoin integrado en la economía, arquitectura, tecnología y cultura del mundo.
- **Personajes y enemigos**: anatomía y proporciones, modelado y topología, texturas y materiales, ropa y equipamiento, expresiones faciales, animaciones corporales, movimiento y comportamiento, siluetas reconocibles, diferenciación visual entre jefes. **Cada jefe con identidad visual y lenguaje de movimiento propios. No reutilizar una misma silueta para amenazas diferentes.**
- **Calidad de producción**: ningún modelo se acepta por verse bien en una imagen estática. Revisar cada modelo: en movimiento, con iluminación diferente, a distintas distancias, durante animaciones, en interacción con el entorno, dentro de la cámara real del juego. Evaluar herramientas externas (Blender, Substance 3D, escultura, captura de movimiento, bibliotecas de materiales) solo con licencias compatibles. No sustituir una producción coherente por recursos aleatorios descargados.

## TRANSFORMACIÓN DE ESCENARIOS (GREYBOX → PRODUCCIÓN)
- **CONSERVAR LO QUE FUNCIONA**: dimensiones funcionales, rutas de navegación, puntos de interacción, posiciones de rompecabezas, escondites, rutas de persecución, puertas y ventanas funcionales, zonas de aparición y navegación de enemigos. No destruir mecánicas por una imagen más bonita. Si una modificación arquitectónica afecta la jugabilidad, documentar el cambio y volver a probarlo.
- **Rediseño arquitectónico**: estructuras con profundidad, columnas y vigas, paneles metálicos, puertas industriales, ventilación, tuberías, cableado, pasarelas, maquinaria, consolas, refrigeración, estructuras de mantenimiento, señalización, elementos de seguridad, sistemas eléctricos, componentes financieros y tecnológicos. Cada objeto con razón funcional o narrativa.
- **Materiales PBR coherentes**: hormigón, acero, aluminio, vidrio, pintura industrial, superficies desgastadas, suelos húmedos, plásticos técnicos, compuestos. Mapas de normales, roughness, metallic y AO cuando corresponda. Nada de superficies completamente lisas, colores planos ni repetición evidente.
- **Iluminación cinematográfica**: indirecta, sombras coherentes, fuentes industriales, iluminación de emergencia, reflejos, contraste de profundidad, volumétrica cuando esté justificada, iluminación de terminales y maquinaria. **El naranja Bitcoin es un acento significativo, no el color dominante.**
- **Cada bloque con composición propia**: no repetir la misma habitación con otros colores. Recorridos, alturas, transiciones, espacios abiertos y estrechos, puntos de interés. El escenario debe funcionar como espacio jugable, no solo como imagen.
- **Estándar de validación del bloque de referencia**: vista general, vista desde la cámara real del jugador, vista de persecución, vista de interacción con terminales, vista con iluminación alternativa, prueba de rendimiento. Comparar con la versión anterior y verificar que todas las mecánicas siguen funcionando.
- **Definir presupuestos de rendimiento** según el hardware objetivo y la calidad gráfica seleccionada. Cada mejora debe demostrar que no deterioró otro sistema.

## FASE 3 — FÍSICAS Y MOVIMIENTO
- **Personaje**: aceleración, desaceleración, velocidad, inercia, salto, caída, aterrizaje, crouch, deslizamiento (si existe), escaleras, puertas, ventanas, obstáculos, escondites, interacciones, colisiones. Movimiento preciso, fluido y consistente. Nada de atravesar objetos, quedarse atrapado, deslizarse sin control, saltos artificiales ni animaciones desconectadas de la física.
- **Entorno**: colisiones estáticas y dinámicas, objetos desplazables, puertas y ventanas, destructibles (si existen), interacciones físicas, escaleras y desniveles, navegación de enemigos, detección de obstáculos. Reglas consistentes: un objeto no puede ser sólido en una situación y atravesable en otra sin razón definida.
- **BITCOIN MÓVIL** (revisión técnica independiente): suspensión, dirección, tracción, aceleración, frenado, transferencia de peso, colisiones, daños, cámara, control durante disparos, interacción con obstáculos. Conducción intencional y cinematográfica, no un objeto flotando.

## FASE 4 — INTELIGENCIA ARTIFICIAL Y MECÁNICAS
- **CENTRAL BANK**: visión, audición, investigación, memoria, búsqueda, predicción limitada de rutas, coordinación con vigilancia, reacción ante distracciones, adaptación, pérdida de contacto, reanudación de patrullas. Respeta las reglas del mundo: **nunca conoce mágicamente la posición del jugador ni atraviesa paredes por decisión de IA**.
- **Threat Director**: adaptación gradual, medible, coherente, limitada y justa. Reconoce patrones sin convertir cada partida en dificultad artificialmente creciente.
- **Protocol Loop**: probar persecuciones con comportamientos distintos (vueltas a obstáculos, cambio de habitación, ventanas, puertas, bloqueo de rutas, esconderse, distracciones, manipular el entorno). **No debe existir una única estrategia dominante; el jugador debe poder improvisar.**
- **Arsenal**: auditar Frankenstein, Peacemaker y Ghost — daños, tiempos, animaciones, sonido, impactos, retroceso, recarga, consumo de recursos y comportamiento de los enemigos. El Frankenstein conserva su identidad artesanal y su descarga en cadena.

## FASE 5 — AUDIO Y RESPUESTA SENSORIAL
Sustituir progresivamente los sonidos provisionales por audio de calidad. Identidad sonora para: cada entorno, cada enemigo, cada jefe, cada arma, cada interacción, cada rompecabezas, cada estado de alerta, cada persecución, cada transición narrativa. Audio espacial cuando corresponda; la propagación respeta materiales, puertas, paredes, distancias y espacios. Revisar mezcla, volumen, claridad, repetición y prioridades: ningún efecto importante enterrado bajo música o ambiente.

## FASE 6 — INTERFAZ Y EXPERIENCIA
Auditar HUD, menús, inventario, terminales, rompecabezas y pantallas de transición. Interfaz legible, consistente y parte de la identidad del universo. Nada de interfaces genéricas, exceso de información ni distracciones. Cada interacción comunica: qué ocurre, qué puede hacer el jugador, qué recurso usa, qué resultado consiguió y qué consecuencias existen. El menú principal con presentación de calidad comercial, sin convertirse en panel de estadísticas ni tienda.

## FASE 7 — PRUEBAS PROFESIONALES
Ampliar la suite más allá de pruebas unitarias: (1) integración, (2) comportamiento de IA, (3) físicas y colisiones, (4) navegación, (5) persecuciones, (6) progresión entre bloques, (7) guardado y recuperación, (8) rendimiento, (9) regresión, (10) sesiones completas de juego. Registrar métricas reales: FPS promedio y mínimos, tiempo de carga, uso de memoria, tiempo de respuesta de IA, errores de colisión, bloqueos de progresión, errores de guardado, problemas de navegación.

## FASE 8 — PROTOCOLO DE PRODUCCIÓN
Trabajar por etapas, no con cambios masivos sin control. Para cada mejora: 1) identificar el problema, 2) documentar el comportamiento actual, 3) diseñar la solución, 4) implementar un cambio controlado, 5) ejecutar pruebas automatizadas, 6) comprobar el resultado dentro del motor, 7) registrar evidencias, 8) comparar con el estado anterior, 9) conservar o revertir según resultados. **Control de versiones y puntos de restauración: no sobrescribir una versión estable sin conservar una copia recuperable.** No introducir dependencias, recursos comerciales ni herramientas externas sin comprobar licencias, compatibilidad y coste.

## FASE DE DIRECCIÓN ARTÍSTICA (inicio inmediato, en paralelo tras la auditoría)
1. Auditar el motor y las capacidades actuales. 2. Establecer la dirección artística definitiva (arquitectura del universo, identidad visual de Bitcoin, edificios, personajes, enemigos y jefes, materiales, paleta, iluminación, efectos, interfaz, animación, fotografía/composición). Referencia de sensación: mundo/escala/libertad de GTA e integración tecnológica de Cyberpunk 2077, **con identidad propia — ni copia ni cyberpunk genérico**. 3. Crear el **ART BIBLE oficial** (documento maestro: referencias, materiales, dimensiones, proporciones, estándares de modelado, iluminación, texturas, animaciones y calidad esperada; todo recurso nuevo lo respeta). 4. Seleccionar el bloque de referencia. 5. Transformarlo a calidad definitiva. 6. Primeros modelos definitivos de personajes y enemigos. 7. Integrar animaciones, físicas, materiales, iluminación y audio. 8. Probar el bloque completo. 9. Corregir y establecer el estándar definitivo. 10. Replicar en los demás bloques. **La programación y el arte avanzan coordinados; ningún recurso se declara terminado sin probarse en el motor, desde la cámara del jugador, en movimiento, con distinta iluminación, durante interacciones y persecuciones, con rendimiento registrado.**

## FASE 9 — ORDEN DE PRIORIDADES (OBLIGATORIO)
1. **Auditoría, estabilidad y arquitectura.**
2. **Vertical slice visual de máxima calidad en un bloque ya construido.**
3. **Personaje, animaciones, físicas y cámaras.**
4. **CENTRAL BANK, Threat Director y persecuciones.**
5. **Armas, efectos, sonido y mecánicas.**
6. **Aplicar el estándar visual y técnico al resto de los bloques.**
7. **Completar los cuatro bloques restantes y los tres jefes pendientes.**
8. **Cooperativo, una vez estabilizada y terminada la campaña individual.**
9. **Pulido, balance, optimización y publicación.**

## REGLAS NO NEGOCIABLES
- No sacrificar calidad por velocidad artificial.
- No añadir mecánicas sin una función clara.
- No romper sistemas previamente validados.
- No confundir una prueba automatizada exitosa con una experiencia de juego satisfactoria.
- No utilizar recursos visuales de baja calidad para llenar escenarios.
- No copiar directamente diseños protegidos de otros videojuegos.
- No presentar una mejora como completada sin evidencia.
- No inventar resultados de pruebas.
- No declarar un bloque terminado si no se puede completar de principio a fin.
- No introducir cambios de diseño importantes sin documentar sus consecuencias.
- No permitir que una mejora visual reduzca la legibilidad o el rendimiento sin justificación técnica.
- No generar una imagen conceptual y declarar el escenario terminado: el resultado debe existir realmente dentro del motor.
- No modificar simultáneamente los 21 bloques: primero un escenario de referencia excelente, después un sistema reutilizable de producción artística aplicado al resto.

## RESULTADO FINAL ESPERADO
Un videojuego coherente, visualmente impresionante, técnicamente sólido y con mecánicas profundas. Cada bloque diseñado, no ensamblado. Cada enemigo inteligente, no programado para perseguir. Cada arma física y diferente. Cada escenario con personalidad. Cada interacción con respuesta. Cada sistema con reglas consistentes. Comparable con exigencia a producciones comerciales modernas en las áreas que corresponden a su escala y presupuesto.

## HARDWARE OBJETIVO Y PRESUPUESTO DE RENDIMIENTO (definido por Juan, 2026-12-18)
Juan fijó el hardware objetivo: **«una Alienware del año, la más sencilla pero que esté vigente»**. Verificado el 2026-12-18 contra la línea actual de Dell: el modelo de entrada vigente es la **Alienware 15 (2026)**, configuración base de EE. UU.: GPU **NVIDIA RTX 4050 Laptop (6 GB VRAM)**, CPU Ryzen 5 220 / Intel Core 5 210H, **16 GB DDR5**, SSD 512 GB, pantalla 1920×1200. (La desktop de entrada, Aurora ACT1250, parte de una RTX 5060 Ti 8 GB — más fuerte; diseñar contra la laptop base cubre toda la línea vigente.)

**Presupuesto de rendimiento oficial del proyecto (en ese hardware, ajustes de calidad alta del juego):**
- Resolución objetivo: 1920×1080 / 1920×1200.
- **60 FPS promedio; mínimos ≥ 45 FPS** en las escenas más pesadas (persecuciones con varios drones y efectos activos).
- **VRAM en uso ≤ 5.5 GB** (margen sobre los 6 GB del modelo base).
- **RAM del proceso ≤ 8 GB.**
- CPU: clase laptop de 6–8 núcleos (Ryzen 5 / Core 5) — IA, físicas y sistemas deben caber en ese sobre sin picos que rompan el frame.
- Carga de bloque desde SSD: ≤ 5 s.
Toda prueba de rendimiento de la Fase 7 se mide contra este presupuesto y se reporta con el método usado. Si un bloque no cumple, no se declara terminado: se optimiza o se documenta la justificación técnica ante Juan.

---

## CORRECCIÓN FECHADA — ORDEN POR CAPÍTULOS (2026-12-19, Sr. Stone)

A partir del cierre de la Fase 1.5, el orden de producción pasa a ser **por capítulos**: cada capítulo (3 bloques + su killer) se cierra completo y final — aspecto, modelo, animaciones, habilidad definitiva y cinemáticas — antes de pasar al siguiente. La Fase 2 es el Capítulo 1 completo (001–003 + THE BANKER). Sustituye el orden por capas (visual → replicar → personajes) en lo que toca a la secuencia de producción; el resto de esta Directiva sigue vigente. Decisión íntegra: `DECISION-ORDEN-POR-CAPITULOS-2026-12-19.md`.
