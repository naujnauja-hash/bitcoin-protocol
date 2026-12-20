# CONTRASTE DE JARVIS — PROPUESTA «DECRYPTION SYSTEM» DE LA GUÍA CONTRA EL PROYECTO REAL

**Fecha:** 2026-12-20
**Documento contrastado:** `PROPUESTA-GUIA-SISTEMA-DESCRIPCION-2026-12-20.md` (borrador de la guía asesora externa de Sr. Stone, reenviado por él el 2026-12-20 11:07 AST).
**Método:** la propuesta se cruza contra el código construido, el mapa diseñado y el GDD vigente. Lo que coincide se dice; lo que choca se lista **sin resolver**; lo que decide Sr. Stone queda marcado como **PENDIENTE**. Este contraste no aprueba ni integra nada.

---

## 1. Lo que COINCIDE con lo construido y diseñado

- **La lógica de presión es EXACTAMENTE la del código vigente.** La tabla de reglas que la guía «conservaría» es, punto por punto, el comportamiento ya construido en `scripts/computers/bitcoin_node.gd`:
  - 30 segundos por intento (`time_limit := 30.0`).
  - Temporizador a cero → **explosión** del nodo, con evento de ruido extremo y alerta.
  - Máquina de estados IDLE → HACKING → COMPLETED / EXPLODED.
  - **Desconexión conserva el progreso** (0.0–1.0) y **la reconexión reinicia el temporizador** — la presión ya está construida así.
  - El estado de cada nodo es independiente por diseño de la máquina de estados.
  La guía no pide reinventar el sistema: pide evolucionar la experiencia sobre él, y en eso el contraste es favorable.
- **Las familias de rompecabezas ya son las del juego.** Los cinco tipos propuestos (hash, red/nodos, código, señal, cadena de bloques) se corresponden con los **cinco tipos criptográficos del GDD §3C** y con la arquitectura de rompecabezas existente: el nodo controla tiempo y estado y el rompecabezas resuelve (`scripts/puzzles/node_puzzle.gd`, `cipher_protocol.gd`, `final_code_puzzle.gd`; el nodo declara su `puzzle_type`, «hash» por defecto). La propuesta da forma jugable y personalidad a familias que el diseño ya contempla.
- **La «interrupción inteligente» ya es el comportamiento construido.** Conectar, huir a mitad, esconderte y regresar a continuar donde estabas no es una idea nueva por implementar: es exactamente lo que la máquina de estados del nodo ya permite (progreso conservado, temporizador reiniciado al volver).
- **La filosofía de canales justos coincide con las reglas vigentes del Director y del Banco Central:** el enemigo **nunca sabe la posición del jugador mágicamente** (única excepción registrada: Who Knows Who sobre el jugador quieto), percibe por canales declarados (vista, oído, sensores, cámaras) con sospecha que sube antes de la certeza, y el Threat Director aprende hábitos **con topes** y sin ganar automáticamente. Las reacciones que la guía pide (ruido, permanencia, repetición, comportamiento, interrupciones) entran por esos mismos canales.

## 2. ERROR DE PARTIDA DE LA GUÍA — el conteo de computadoras

La guía parte de que el Bloque 001 tiene **CINCO** computadoras y construye sobre eso el sistema de cinco pistas y la filosofía de «105 computadoras».

**El Bloque 001 diseñado y construido tiene TRES nodos** — zonas **B, D y F** del mapa aprobado (10.012 m², 12 zonas). El rango del GDD es **3–5 nodos por bloque**; el «105» (21 × 5) es el **máximo teórico** si todos los bloques llevaran cinco, no la cifra del diseño bloque a bloque.

**Consecuencia:** el sistema de pistas y la contraseña maestra **no pueden amarrarse a «cinco»**. O funcionan con un **número variable de pistas por bloque** (3 en el 001, otros conteos después), o el Bloque 001 cambia de tres nodos a cinco. **Es decisión de Sr. Stone y queda registrada como PENDIENTE** (ver §4).

## 3. CONFLICTOS LISTADOS — sin resolver

1. **La ventana de 30 s por intento contra desafíos de 40–90 s.** Las duraciones orientativas de la guía (reconstrucción lógica 40–70 s, investigación digital 45–90 s) no caben en un solo intento de 30 s. *Lectura armoniosa posible:* el progreso persiste entre intentos, así que un desafío largo se resuelve en **varias sesiones cortas bajo presión** — que es justo la filosofía de interrupción que la propia guía propone. Esta lectura se registra como **PROPUESTA de armonización, no como hecho**: nadie la ha decidido.
2. **El rompecabezas final EN la Esclusa cambia el flujo del final del bloque.** Hoy el flujo construido es: completar los nodos **activa** la puerta de extracción, que se abre con su **fase de presión** (`scripts/items/extraction_gate.gd`, prueba 46/46). La propuesta añade un paso nuevo entre medias — descifrar la contraseña maestra con las pistas, en la propia Esclusa. Es **compatible en principio** (la fase de presión puede coexistir con el descifrado), pero el manejo en **cooperativo** (quién descifra, si las pistas son del grupo o de cada jugador, qué pasa si un jugador cae durante el descifrado) está **por definir**.
3. **El conteo de computadoras del Bloque 001** — el punto de §2: tres nodos construidos contra el sistema de cinco pistas de la propuesta.

## 4. DECISIONES PENDIENTES DE SR. STONE

1. **Conteo del Bloque 001:** quedarse en **3 nodos** como está diseñado y construido (y que el sistema de pistas funcione con conteo variable), o **subir el 001 a 5 nodos** como asume la guía.
2. **Sistema de pistas:** **A** deducción · **B** combinación · **C** híbrido — y su presentación: en el mundo · en inventario criptográfico · **en ambos**. *La guía recomienda C + ambos; la recomendación es suya, la decisión es de Sr. Stone.*

## 5. Estado

- La propuesta queda registrada como **borrador de la guía**. Nada de ella se integra al GDD ni a la construcción hasta que Sr. Stone decida los puntos de §4.
- Este contraste no tocó código ni escenas: es un documento de análisis.
