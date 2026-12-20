# Contraste — recomendación completa de la guía para «llevar el juego al máximo nivel» (2026-12-20)

Texto traído por Sr. Stone, escrito por su guía tras leer el PDF del GDD (versión
**anterior a la armonización** en curso — eso explica sus partes desactualizadas).
Se clasifica contra el proyecto real antes de adoptar nada, como siempre.

## Alineado — ya es nuestro diseño o ya está construido

- La identidad que la guía resume es la del propio GDD: su lectura es fiel.
- Cámara al hombro que se cierra a casi-primera persona al esconderse: decidido.
- «Aguantar la respiración»: ya está en el diseño de sigilo.
- Amenaza justa, sin trampa: todo conocimiento del Banco viene de sensores reales
  (visión, sonido) — es nuestro pilar de canales justos, construido y probado.
- El Threat Director que aprende hábitos (escondites, ventanas, rutas) con
  ejemplos casi idénticos a los de nuestro diseño — con nuestro límite vigente:
  nunca contrarresta todo a la vez y nunca gana automáticamente.
- Sonido como mecánica con niveles de ruido por acción y propagación: construido
  (modelo por zonas con coberturas); lo que falta es el material (Paso 3 del plan).
- Forward+, paleta fría con el naranja Bitcoin como única calidez, Material Maker:
  ya son el camino fijado.
- Multiplayer con la API nativa de Godot y GodotSteam como relay de Steam: la
  ruta estándar que nuestro Paso 6 evaluará (con Netfox/Nakama como candidatos);
  autoridad del servidor, roles suaves, recursos compartidos y Director que escala
  con el grupo: todo coincide con el diseño vigente. Y el orden también: primero el
  núcleo en solitario, el cooperativo después — es el plan aprobado hoy.
- Minijuegos: distinguir «fallar el puzzle» de «dejar explotar la máquina» y la
  presión que sube mientras se resuelve ya es el comportamiento construido
  (30 s por intento, progreso persistente, explosión y alerta al agotar el tiempo).
- Variación estructural por tramo de killer, lore descubrible de la hipocresía del
  régimen, progresión sin power fantasy, cinemática BLOQUE CERO en tiempo real en
  el motor: alineado con el diseño.

## Ya evaluado por el proyecto (la guía llega a lo mismo por su lado)

- **LimboAI**: evaluado el 2026-12-19 — veredicto ADOPTAR DESPUÉS (v1.3.1 fijada
  para Godot 4.3; fricción con las escenas construidas por código). La guía lo cita
  «para Godot 4.8»: nuestra versión fijada es la 4.3. El Banco actual es una
  máquina de estados en código, construida y probada con su suite; reescribirlo en
  LimboAI hoy destruiría trabajo verificado. Queda como candidato para cuando los
  comportamientos de LOS 7 lo pidan, no como reescritura del Banker.
- **Material Maker, GodotSteam**: ya están en la lista corta verificada.

## Adoptado como refinamiento de método (sin decisión de diseño nueva)

- **Coyote time + jump buffering + altura de brinco variable** para el brinco
  recién construido: es pulido del verbo ya decidido, entra como ajuste de
  afinación en la cola (con la suite y la medición de ápex actualizadas).
- Juice medido (hit-stop sutil, screen shake, FOV dinámico en persecución) como
  candidatos de los Pasos 2/4 del plan de cierre, siempre bajo el presupuesto de
  rendimiento aprobado.

## Conflictos y propuestas — LISTADOS, sin resolver en silencio (decisión de Sr. Stone cuando él quiera)

- **C-1 · Jolt Physics / subir a Godot 4.6+**: el proyecto está fijado en Godot
  4.3 verificado (suite, herramientas, exportaciones). Jolt nativo pide versiones
  posteriores. Subir el motor es una decisión mayor con su propia evaluación;
  no se adopta de paso.
- **C-2 · Verbos parkour (wall-run, climb, slide, crouch-slide)**: el set de
  movimiento aprobado es sigilo pesado (caminar/correr/agacharse/brincar/
  esconderse + vault de obstáculos como sistema aparte). Wall-run y la familia
  parkour cambian el género del movimiento; el crouch-slide es un verbo nuevo.
  Ninguno entra sin su palabra.
- **C-3 · GOAP para el Banco**: arquitectura alternativa a la construida y
  probada; se registra como alternativa evaluable si el Director se queda corto,
  no como sustitución.
- **C-4 · Memoria del Director entre niveles que «cierra rutas» del jugador**:
  nuestro Director aprende dentro de sus límites (nunca todo a la vez, nunca gana
  solo) y el entorno dinámico ya sella puertas con la regla de las dos rutas como
  protección. Extender la memoria entre niveles tocando rutas favoritas es una
  extensión de diseño: su decisión.
- **C-5 · Eventos dinámicos nuevos (fallos de energía, alarmas falsas)**: las
  manifestaciones del killer ya están decididas (Banker, Opción A); los demás
  eventos son contenido nuevo — candidatos registrados, sin adoptar.
- **C-6 · Slow-motion breve en escapes críticos**: en solitario es viable; en
  cooperativo choca con la regla ya decidida (en co-op el tiempo no se frena).
  Quedaría, como mucho, solo-solo. Listado.

## Desactualizado en el texto (porque leyó el GDD anterior a la armonización)

- El orden «drones + EMP + Flipper» como paso del 001: los drones ya son del
  Watcher (decisión del 2026-12-20) y el 001 no tiene drones.
- Los nombres de los minijuegos que cita (Hash Puzzle, Block Sequence,
  Transaction Routing, Nonce, Private Key Fragment) son los del GDD viejo; los
  tipos adoptados con el Sistema de Descripción son otros (Hash Alignment,
  Network Reconstruction, Code Reconstruction, Signal Decryption, Blockchain
  Validation). La armonización del GDD en curso corrige la base para su guía.
- SpatialAudio3D/GigaAudio/Steam Audio quedan como candidatos a verificar
  (licencia y existencia real) en el Paso 3 del plan, no como hechos: la
  atribución «SpatialAudio3D (Claude)» es rara y se comprobará en su momento.
