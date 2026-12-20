# DECISIÓN — EL BLOQUE 001 SUBE A CINCO COMPUTADORAS

**Fecha y hora:** 2026-12-20, 11:14 AST (America/Puerto_Rico)
**Decidido por:** Sr. Stone, en el chat principal, respondiendo a las opciones presentadas.

> «El Bloque 001 sube a 5 computadoras»

## La decisión

El Bloque 001 pasa de **tres** computadoras a **cinco**.

Hasta hoy, el bloque diseñado y construido tenía 3 nodos (zonas B, D y F). La propuesta «Decryption System» de la guía asesora — registrada en `PROPUESTA-GUIA-SISTEMA-DESCRIPCION-2026-12-20.md`, con su contraste en `CONTRASTE-SISTEMA-DESCRIPCION-2026-12-20.md` — asumía 5 computadoras. Sr. Stone resolvió la diferencia **a favor de la propuesta**: el conteo del 001 queda en 5.

**Efecto inmediato:** la pregunta de conteo abierta en el contraste queda **RESUELTA**. La pregunta del sistema de pistas (A/B/C + presentación) sigue **abierta**.

## Consecuencias registradas

### (a) Dos computadoras nuevas en el mapa

El mapa del Bloque 001 gana **dos computadoras nuevas**. Su colocación es una tarea de diseño y ejecución **pendiente**:

- Las zonas candidatas son las que hoy no tienen nodo, evaluadas contra el diseño vigente del mapa: cobertura de cámaras, escondites y ritmo del bloque.
- La colocación concreta **no se decide en este documento**: se ejecuta en una sesión de construcción y se le muestra a Sr. Stone.

### (b) Los cinco tipos de desafío, uno por computadora

Con 5 computadoras en el 001, los cinco tipos de desafío de la propuesta se asignan **uno a uno** en el bloque:

1. **Hash Alignment**
2. **Network Reconstruction**
3. **Code Reconstruction**
4. **Signal Decryption**
5. **Blockchain Validation**

Y la contraseña maestra de la Esclusa del 001 se construye con **cinco pistas** — una por computadora.

### (c) Ejecución pendiente, sin ejecutar ahora

La ejecución de esta decisión — constructor del nivel, nivel regenerado y pruebas — queda registrada como **tarea decidida y pendiente** para una sesión de construcción. No se ejecuta en este registro y **no interfiere** con la retirada de drones en curso en el worktree `~/workspace/bitcoin-protocol-drones`.

## Lectura de armonización: 30 segundos contra desafíos de 40–90 segundos

La propuesta plantea desafíos con duraciones orientativas de 40–90 s, mientras el sistema construido trabaja con una ventana de **30 segundos por intento** (`scripts/computers/bitcoin_node.gd`). Se registra la siguiente interpretación de trabajo de Jarvis, bajo la regla «resultado primero» de Sr. Stone:

- **El valor de 30 segundos por intento NO cambia.**
- Los desafíos largos se resuelven en **varias sesiones cortas**: el progreso **persiste entre intentos** (comportamiento ya construido en `bitcoin_node.gd`), así que el jugador avanza por partes, interrumpe, huye y regresa — que es exactamente la filosofía de interrupción inteligente de la propia propuesta.

Esta lectura es una interpretación de trabajo. Si Sr. Stone prefiere otra, **su corrección manda sobre este registro**.

## Lo que sigue abierto

- **Sistema de pistas:** A (deducción criptográfica) / B (combinación de códigos) / C (híbrido), y su presentación (en el mundo / en inventario criptográfico / en ambos). La guía recomienda C + ambos; la decisión es de Sr. Stone.
- **Rompecabezas final de la Esclusa en cooperativo:** cómo se maneja el descifrado de la contraseña maestra cuando hay varios jugadores.

---

*Registro documental de la decisión. No se tocó código ni escenas. La ejecución queda pendiente para una sesión de construcción.*
