# Contraste — lista open source traída por Sr. Stone (texto de su guía, 2026-12-20)

Texto recibido: panorama de proyectos open source para desarrollar videojuegos
(motores, gráficos/física/animación, IA de NPC con LLM, pipeline). Se contrasta
contra BITCOIN PROTOCOL (Godot 4.3 fijado, política «open source primero» vigente)
antes de adoptar nada. Nada se adopta por esta lista sola: cada candidato útil pasa
por la evaluación de siempre (licencia verificada, versión fijada, rama de
integración, suite verde).

## Ya es nuestro (la lista confirma el camino, no lo cambia)

- **Godot 4.x** — nuestro motor. La lista habla de 4.7/4.8; el proyecto está fijado
  en **4.3 stable** a mitad de producción (herramientas y suite verificadas sobre
  esa versión). Subir de versión es una decisión aparte, con su evaluación — no se
  hace en caliente.
- **Material Maker** — ya está en nuestra lista corta verificada (materiales
  procedurales, Etapa 5).
- **meshoptimizer / Recast** — Godot ya los usa por dentro (importación de mallas y
  navegación); nuestra navmesh es la del motor y está verificada (767 polígonos).

## Sirve — anotado como candidato a evaluar en su paso

- **Nakama** (backend de red open source) — candidato para el Paso 6 (cooperativo),
  a evaluar junto a Netfox, que ya era el candidato registrado.
- **Blockbench** — candidato para modelado de props/personajes en los Pasos 4–5.
- **Effekseer** — candidato de partículas para la Etapa 5 / presentación.
- **Jolt Physics** — en Godot llegó como opción en versiones posteriores a la
  nuestra; se evalúa solo si algún día se evalúa subir el motor. Hoy la física del
  proyecto pasa su suite; no se toca lo que funciona.

## No encaja (con el porqué, sin descartar por reflejo)

- **NPCs con LLM (Mindcraft, SuperNPC, OpenNPC y similares)** — chocan con tres
  pilares cerrados del juego: (1) la IA del Banco Central es **justa y
  determinista** — nunca sabe la posición por arte de magia y sus reglas se prueban
  con telemetría y suite; un LLM no es probabile así; (2) el juego es **totalmente
  offline** y los LLM útiles piden red o hardware que el objetivo (Alienware de
  entrada, 60 FPS) no tiene de sobra; (3) el presupuesto de rendimiento está fijado.
  Nuestra IA va por el camino clásico que la propia lista también cita (árboles de
  comportamiento + utilidad + el Director de Amenaza que aprende hábitos con
  límites): ahí sí hay un candidato ya evaluado, LimboAI, con veredicto «adoptar
  después».
- **Terrenos y voxel (Terrain3D, Voxel Tools)** — el juego es interior
  (un banco subterráneo); no hay terreno abierto que construir.
- **Cambiar de motor (Bevy, O3DE, Stride…)** — el proyecto entero (código, suite,
  herramientas, exportaciones verificadas) vive en Godot; cambiar de motor es
  empezar de cero. Registrado como no aplicable a este proyecto.
- **ozz-animation / The Forge** — piezas de nivel motor en C++ para motores
  propios; no se conectan a Godot como librería usable en nuestro pipeline.

## Nota sobre la «realidad importante» del texto

El texto dice que el AAA fotorealista puro sigue siendo más fácil en Unreal. Es
cierto y ya está respondido en el proyecto: nuestro objetivo visual no es
fotorealismo de Unreal, es el estándar aprobado por Sr. Stone (sus imágenes
objetivo, hardware Alienware de entrada, 1080p/60). Dentro de ese objetivo, el
ecosistema open source de Godot es el camino ya elegido y verificado.
