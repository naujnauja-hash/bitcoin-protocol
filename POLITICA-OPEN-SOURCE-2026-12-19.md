# POLÍTICA «OPEN SOURCE PRIMERO» — adoptada por Sr. Stone, 2026-12-19 14:44 AST

## La política

Antes de construir cualquier sistema desde cero, se busca primero si existe un
proyecto **open source probado** que lo resuelva para Godot 4. Construir desde
cero es la última opción, no la primera.

## Protocolo de entrada (obligatorio para cada candidato)

1. **Licencia verificada** en la fuente oficial: MIT, BSD, Apache-2.0 o CC0
   (usable en un juego comercial). Sin licencia clara, no entra.
2. **Versión fijada** compatible con la versión de Godot del proyecto
   (cada plugin declara sus versiones soportadas; se usa la que nos toca).
3. **Mantenimiento vivo**: actividad reciente en el repositorio oficial.
4. **Integración por rama** con la suite completa en verde, como todo en la
   Fase 1.5; si la huella dorada se mueve, se detiene y se reporta.
5. El código de terceros se trata con la misma cautela que cualquier código
   externo: se lee antes de ejecutarse dentro del proyecto.

## Lista verificada (2026-12-19, fuentes oficiales)

| Proyecto | Licencia | Para qué en BITCOIN PROTOCOL | Etapa |
|---|---|---|---|
| **LimboAI** (limbonaut/limboai) | MIT | Árboles de comportamiento + máquinas de estado: cerebro de THE BANKER, drones y Director | Etapa 2 |
| **Phantom Camera** (ramokz/phantom-camera) | MIT | Cámara tercera persona sobre el hombro + acercamiento al esconderse | Etapa 3 |
| **GodotSteam** (godotsteam) | MIT | Steamworks + multijugador por Steam (co-op 1–5, host, sin servidores) | Etapa 3 / red |
| **Dialogic** | MIT | Diálogos: líneas de MISS BUNNY y cinemáticas | Etapas 1–2 |
| **Maaack's Godot Game Template** | MIT | Menú principal, opciones, flujo de pantallas | Tarea 7 |
| **Material Maker** | MIT | Texturas procedurales para el acabado | Etapa 5 |
| **Kenney / Quaternius** | CC0 | Modelos y props provisionales para vestir el greybox | Etapas 1 y 5 |
| **ProtonScatter** | MIT | Dispersión de props al construir el mapa | Etapa 1 (construcción) |
| **Netfox** | MIT | Red con rollback (candidato a evaluar junto a GodotSteam) | Red |

| **Cyclops Level Builder** (blackears/cyclopsLevelBuilder) | MIT | Construcción de niveles dentro del editor: bloques con colisión incluida — la cáscara de 10.012 m² sin la clase de fallo «pared sin cuerpo» | Etapa 1 (construcción) |
| **G.U.I.D.E** (godotneers) | MIT | Entrada unificada teclado/PS/Xbox con contextos, remapeo en vivo y **avisos en pantalla según el dispositivo** (iconos Xelu CC0) — cierra la tarea pendiente de prompts por dispositivo. Ojo: su README admite poco uso todavía; entra como candidato a evaluar, no como hecho | Etapa 3 |
| **GLoot** (peter-kish/gloot) | MIT | Inventario universal: pilas, prototipos de objeto, restricciones y guardado — la gestión de munición, componentes y equipo detrás de la rueda del arsenal | Etapas 3–4 |
| **Godot State Charts** (derkork/godot-statecharts) | MIT | Máquinas de estado jerárquicas para mecánicas complejas: estados del jugador (sano/herido/crítico, escondido, contenido) y del Banco sin explosión de estados | Etapas 2–3 |
| **godotshaders.com** | Por shader (verificar cada uno) | Biblioteca comunitaria de shaders: agua de LA CISTERNA, hologramas, glitch cypher | Etapa 5 |

La lista crece por la misma vía: candidato → verificación → esta tabla.
