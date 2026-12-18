# ART BIBLE — BITCOIN PROTOCOL
**Documento maestro de dirección artística. Versión 1.0 — 2026-12-18.**
**Autoridad:** Directiva de Elevación de Calidad (Sr. Stone, 2026-12-18), Fase de Dirección Artística, paso 3. El GDD.md (§12) sigue siendo la autoridad de diseño; esta Biblia convierte esa dirección en estándares medibles de producción. Todo recurso nuevo la respeta; ningún recurso se declara terminado sin probarse en el motor según §10 de este documento.

---

## 1. Identidad en una frase
**Brutalismo financiero monumental frío, con el vientre inferior sumergido en decadencia verde, y el naranja Bitcoin como único color cálido del mundo físico.** Sensación buscada: escala y mundo de GTA, integración tecnológica de Cyberpunk 2077 — con identidad propia: ni copia de *Control* ni cyberpunk genérico de neón. La referencia alterna de ciudad neón (`assets/referencias/alterna-ciudad-neon-cypherion.jpg`) **no** es dirección (GDD §12e, pendiente de Sr. Stone).

## 2. Las tres capas del mundo (GDD §12a–c)
1. **Arriba — el poder monumental:** atrios de hormigón de escala imposible, geometrías masivas, luz fría cenital, simetría ritual, salas ceremoniales clásicas/doradas donde el Banco decide (§12c). El edificio es el antagonista hecho espacio: debe hacer sentir pequeño al infiltrado.
2. **Abajo — el vientre podrido (§12b):** niveles inferiores inundados, tonos verde-teal, moho, agua, luz roja de emergencia. Casa natural de THE UNDERGROUND (Bloque 001).
3. **La piel mediática (§12f):** neón de casino verde/dorado **solo en pantallas** (tickers, propaganda, terminales estatales). Es sobre todo material de cinemáticas; en el juego es rastro ligero (una pantalla, un cartel, un documento), nunca escenario jugable. No cambia la paleta arquitectónica.

## 3. Paleta oficial (valores de producción en Godot, sRGB)
| Rol | Color | Uso |
|---|---|---|
| Hormigón frío | `#6B7178`–`#8A9096` (albedo base, con variación) | Estructura monumental |
| Hormigón en sombra / acero oscuro | `#2E3236`–`#3A3F44` | Profundidad, maquinaria, Banco Central |
| Decadencia sumergida | `#2F4F45`–`#46685A` (verde-teal) + moho `#5A6B3F` | Capa inferior, agua, vegetación |
| Luz fría cenital | `#C7D5E0` (temperatura fría) | Iluminación principal de atrios |
| Emergencia | `#B3202C` rojo | Solo luz de emergencia / alarma; nunca decoración |
| Dorado ceremonial | `#8C7134` metálico apagado | Solo salas del poder (§12c), nunca en niveles inferiores |
| **Naranja Bitcoin** | **`#F7931A`** | **Único acento cálido físico:** ₿, nodos Bitcoin, objetivos, Frankenstein en carga. Acento significativo, no color dominante (Directiva Fase 2) |
| Verde fósforo Cipher | `#33FF66` sobre negro | Solo capa Cipher / terminales de texto (menú oficial) |
| Neón casino | verde/dorado de pantalla | Solo dentro de pantallas (§12f) |

Regla dura: si un elemento brilla naranja, importa. Nada más compite en cálido.

## 4. Materiales PBR (estándar mínimo)
- Todo material de producción lleva **albedo + normal + roughness**; metallic y AO cuando el material lo pide. Prohibido en producción: color plano sin mapas, superficies completamente lisas, repetición evidente de módulo.
- Catálogo base obligatorio: hormigón (con desgaste, manchas de humedad y juntas), acero, aluminio, vidrio técnico, pintura industrial desgastada, suelo húmedo, plástico técnico, compuesto oscuro del Banco.
- Desgaste coherente con la capa: arriba = desgaste institucional mínimo y suciedad en juntas; abajo = humedad, moho, corrosión y sedimento.
- Texturas: resolución mínima 1024² en props cercanos, 2048² en superficies hero; texel density consistente dentro de un bloque.

## 5. Arquitectura y composición
- Cada bloque, composición propia: recorridos, alturas, espacios abiertos y estrechos, puntos de interés. Prohibido repetir la misma habitación con otros colores.
- Todo objeto tiene razón funcional o narrativa: columnas, vigas, paneles, puertas industriales, ventilación, tuberías, cableado, pasarelas, maquinaria, consolas, refrigeración, señalización, seguridad, sistemas eléctricos/financieros.
- **Bitcoin orgánico (no solo el ₿ en paredes):** infraestructura de minería y procesamiento, centros de datos, redes, terminales y nodos, representaciones de bloques/transacciones, arquitectura financiera, identidad corporativa del Banco, cultura clandestina de la resistencia (semillas en paredes, billeteras frías escondidas — ver GDD §1B).
- Señalización diegética del Banco: sobria, institucional, fría. La resistencia deja marcas pequeñas, escondidas, naranjas.

## 6. Iluminación cinematográfica
- Indirecta y coherente; fuentes industriales motivadas (cada luz tiene una fuente visible o plausible).
- Contraste de profundidad: primer plano legible, fondo en penumbra fría; niebla/volumétrica solo cuando está justificada (agua, vapor, polvo de papel).
- `Environment` de producción: tonemap, glow contenido, niebla por capa, SSAO/SDFGI según presupuesto (§9). El estado auditado (ambiente mínimo sin glow/niebla/tonemap) es el punto de partida a corregir en el bloque de referencia, no el estándar.
- Iluminación de terminales y maquinaria como luz práctica secundaria; emergencia roja solo en estados de alarma.

## 7. Personajes y enemigos
- Siluetas reconocibles y diferenciadas por clase y por jefe: **ninguna silueta se reutiliza para amenazas diferentes** (Directiva Fase 2).
- Infiltrado: capucha, mochila, parche ₿; proporciones humanas realistas; ropa y equipo con materiales PBR.
- Banco Central: presencia monumental, sin rostro (portada oficial), compuesto oscuro; su escala se lee contra la arquitectura.
- Cada killer con identidad visual y lenguaje de movimiento propios (ya definidos por casa en GDD §3K: banquero, broadcaster, etc.).
- Drones: ojo de sensor — rojo para hostiles; naranja solo para el dron aliado del Flipper (regla ya jugable).
- Ningún modelo se acepta por una imagen estática: se revisa en movimiento, con otra iluminación, a varias distancias, en animación, en interacción y desde la cámara real.

## 8. Interfaz
- Menú principal oficial aprobado (2026-12-17): bóveda inundada de THE UNDERGROUND, panel izquierdo de opciones, panel derecho CAMPAIGN CHAIN, capa cypher en verde fósforo. Referencia: `assets/ui/menu-principal-oficial.png`.
- HUD: legible, mínimo, parte del universo; nada genérico ni panel de estadísticas. Tipografía de terminal con prompt «> » para la capa Cipher.

## 9. Presupuesto de rendimiento (Directiva, hardware objetivo)
Alienware 15 (2026) base — RTX 4050 Laptop 6 GB, 16 GB RAM, 1920×1080/1200:
**60 FPS promedio, mínimos ≥45 FPS · VRAM ≤5.5 GB · RAM del proceso ≤8 GB · carga de bloque ≤5 s.**
Toda mejora visual se mide contra este presupuesto en el bloque de referencia antes de replicarse.

## 10. Validación del bloque de referencia (estándar de aceptación)
Seis vistas obligatorias, capturadas en el motor: (1) vista general, (2) cámara real del jugador, (3) persecución, (4) interacción con terminales, (5) iluminación alternativa, (6) prueba de rendimiento registrada. Comparación antes/después obligatoria y verificación de que **todas** las mecánicas siguen funcionando (dimensiones funcionales, rutas, interacciones, puzzles, escondites y rutas de persecución conservados).

## 11. Bloque de referencia seleccionado (P2, paso siguiente)
**Bloque 001 — THE UNDERGROUND.** Justificación: (a) es el bloque con el bucle completo y la suite de pruebas más amplia (216 líneas TEST), así que cualquier regresión visual/técnica se detecta; (b) es la casa de la capa de decadencia (§12b), la capa más distintiva frente al brutalismo genérico; (c) su bóveda inundada es el fondo oficial del menú principal aprobado — el estándar que se fije aquí define la cara pública del juego; (d) es el primer bloque que juega cualquier persona. La transformación conservará dimensiones funcionales, rutas, interacciones, puzzles, escondites y rutas de persecución, y se validará con §10 antes de tocar ningún otro bloque (P6).

## 12. Estado y siguiente paso
- Hecho en esta sesión (2026-12-18 11:00 AST): punto de restauración `snapshots/2026-12-18-1100-v0.30-pre-P2/` + repositorio git inicializado con baseline v0.30 etiquetado (resuelve el Problema 1 de la auditoría) y esta Biblia v1.0.
- Siguiente paso P2: transformación del Bloque 001 en bloque de referencia, por capas y un cambio controlado por vez (Fase 8): primero `Environment`/iluminación cinematográfica + materiales PBR base sobre la geometría existente, validando suite del 001 y las 6 vistas tras cada capa. Sin tocar otros bloques.
