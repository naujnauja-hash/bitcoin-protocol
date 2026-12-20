# DISEÑO DETALLADO — LAS CINCO COMPUTADORAS DEL BLOQUE 001 Y LA CONTRASEÑA MAESTRA HÍBRIDA

**Fecha:** 2026-12-20 · **Ejecuta las decisiones de Sr. Stone:** Bloque 001 a cinco computadoras (11:14 AST, `DECISION-BLOQUE-001-CINCO-COMPUTADORAS-2026-12-20.md`) y sistema de pistas híbrido, en el mundo y en el inventario (11:16 AST, `DECISION-SISTEMA-PISTAS-HIBRIDO-2026-12-20.md`).
**Naturaleza:** diseño detallado + sistema puro construido y probado (`scripts/puzzles/decryption_system.gd`, tipo de puzzle `signal` en `scripts/puzzles/node_puzzle.gd`, prueba `tools/test_decryption.gd`). La colocación física de los dos terminales nuevos en el constructor y el nivel, y el paso del código final de 3 a 5 fragmentos en el nivel, son la sesión siguiente, sobre esta base.

---

## 1. Las cinco terminales — una por tipo de desafío

| # | Terminal | Zona | Tipo de desafío (propuesta adoptada) | Puzzle en el motor | Pista que entrega |
|---|---|---|---|---|---|
| 1 | NodeB | B · Server Room (núcleo, intacto) | Hash Alignment | `hash` ● | **Pieza** directa: `7F` |
| 2 | NodeD | D · Network Room (núcleo, intacto) | Blockchain Validation | `block_sequence` ● | **Pieza** directa: `A3` |
| 3 | NodeF | F · Core Terminal (núcleo, intacto) | Code Reconstruction | `key_chain` ● | **Pieza** directa: `9C` |
| 4 | NodeJ | J · Archivo de la Deuda (cáscara, NUEVO) | Network Reconstruction | `transaction_routing` ● (el del 003) | **Lógica de orden** + pieza `E1` |
| 5 | NodeI | I · La Cisterna (cáscara, NUEVO) | Signal Decryption | `signal` ○ NUEVO | **Lógica de transformación** + pieza cifrada |

Los tres terminales del núcleo no cambian ni de posición, ni de puzzle, ni de fragmento: la jugabilidad validada queda intacta y la huella dorada no se toca en esta sesión.

## 2. Colocación de los dos terminales nuevos (decidida en este diseño; se construye en la sesión siguiente)

- **NodeJ — (18, 0, −37), callejón central del Archivo (J).** Porqués: (a) el Archivo es la retaguardia de los nodos y el corazón del dominio del Banquero — la computadora que guarda el orden de la cadena vive entre su papel; (b) el callejón central es el **hueco deliberado** de las cámaras J-1/J-2 (diseño del mapa §4.5): se llega sin ser visto, pero las filas de estanterías son territorio de patrulla extendida del Banco; (c) tiene dos rutas independientes (arcos de B y de D, §3.5) y un escondite de zona oscura a ~23 m (−14, −41) y armarios del archivo en ambos extremos; (d) dista ~20 m del Nodo F y ~40 m del Nodo B: ningún par de terminales comparte patrulla corta (regla anti-3-gen del diseño del mapa §4.1).
- **NodeI — (12, 0, 20,5), cuarto de bombas de la Cisterna (I).** Porqués: (a) la señal se descifra donde hay señal que oír: el ritmo de las bombas de la cisterna es la firma acústica de la zona y tapa los errores suaves (carácter de la zona I, §3.4); (b) el cuarto de bombas lleva su propio armario (ocultación total, §4.2) — el terminal más «de pensar» del bloque tiene su refugio en la misma sala; (c) es la única terminal del sur: obliga a cruzar el mapa entero y rompe la concentración norte de B/D/F/J; (d) la cámara I-1 vigila la sala de bombas y la pasarela — su cono es el precio de acercarse, y bajo la pasarela queda su hueco deliberado.

## 3. El puzzle nuevo: Signal Decryption (`signal`)

- La terminal presenta una **frecuencia desalineada**: un desplazamiento actual (empieza en 0) y cuatro ajustes (−3, −1, +1, +3). El jugador suma ajustes y observa la señal resultante; el desafío se resuelve cuando el desplazamiento coincide con la **frecuencia objetivo**, determinista por semilla (6604 en el 001) y nunca 0.
- Cada intento hace ruido de hackeo por el canal de siempre (lo aplica el nivel al integrarlo, como en el Nonce Challenge); el progreso crece al acercarse al objetivo, así que interrumpir y volver conserva el avance — la ventana de **30 s por intento no cambia** (lectura de armonización registrada en la decisión de las cinco computadoras).
- Es el quinto tipo y no repite a ninguno: hash elige, block_sequence ordena, key_chain encadena punteros, transaction_routing enruta saltos, signal **sintoniza**.

## 4. El sistema híbrido, en concreto

- **Piezas (B, D, F):** fragmentos tal como se leen — `7F`, `A3`, `9C`.
- **Orden (J):** la pista de red fija la secuencia canónica de la cadena: **B → D → F → J → I**. La pieza de J (`E1`) solo tiene sentido en su sitio: cuarta.
- **Transformación (I):** la pieza de la Cisterna se lee en el mundo como **`B4`** (así aparecerá en su pantalla y en su documento del entorno), pero la regla que la propia terminal enseña al completarla — *la señal llega invertida; se lee al revés* — la convierte en **`4B`**. Sin completar la terminal no hay regla, y sin regla la pieza no sirve: por eso la contraseña **no se deriva a medias** — `master_fragments()` devuelve vacío hasta tener las cinco pistas.
- **Contraseña maestra del Bloque 001:** `7F-A3-9C-E1-4B` (cinco fragmentos; el `FinalCodePuzzle` ya acepta listas arbitrarias de fragmentos, así que la Esclusa pasa de 3 a 5 sin tocar su lógica).

## 5. Presentación doble (mundo + inventario)

- **En el mundo:** cada terminal muestra su pista en su pantalla al completarse (la de señal, invertida: `B4`), y el diseño de la Etapa 5 podrá sembrar los documentos del entorno que la anticipan.
- **En el inventario criptográfico:** `DecryptionSystem.inventory_entries()` devuelve las pistas recogidas **en orden canónico**, cada una con su texto del mundo (`world_text`) y su pieza ya interpretada (`piece`): el mundo proporciona, el inventario organiza — tal como se decidió.

## 6. Lo que NO cambia

- Ventana de 30 s por intento, explosión al agotarse, progreso que persiste entre intentos (la lógica de presión construida).
- El Banco nunca conoce la posición del jugador por este sistema: las pistas son del jugador, no un canal del enemigo.
- Solo siempre completable: las cinco terminales se pueden hacer en cualquier orden de visita; el orden canónico es de la contraseña, no del recorrido.
- **Punto abierto que sigue abierto:** el descifrado de la contraseña maestra en cooperativo (quién descifra y cómo se reparte) — registrado en la decisión del sistema híbrido; no lo resuelve este diseño.

## 7. Siguiente paso (sesión siguiente)

1. Constructor: crear NodeJ y NodeI en el nivel (posiciones de §2) con sus nodos `BitcoinNode`.
2. `level_01.gd`: registrar los cinco terminales (fragmentos, puzzles y semillas desde `DecryptionSystem.TERMINALS_001`), código final de 5 fragmentos y regeneración de la huella dorada del 001 con su motivo registrado.
3. HUD/inventario criptográfico: mostrar `inventory_entries()` al recoger cada pista.

---

## Addenda del paso 2 (integración, 2026-12-20)

- **NodeI se coloca en (15,5, 0, 19), no en (12, 0, 20,5).** Corrección de
  integración detectada por la prueba de caminabilidad de la Zona I: en la
  coordenada de §2, el escritorio del terminal (1,8 × 0,8 m) tapaba la
  aproximación al armario del cuarto de bombas — el escondite está en
  (12, 0, 19) y su aproximación en (12, 0, 20) — y el propio §2 manda que ese
  armario sea el refugio del terminal en su misma sala. La corrección mueve el
  terminal dentro de la misma sala (junto al tabique este), sin tocar zona,
  desafío, pista ni semilla; el registro `DecryptionSystem.TERMINALS_001` y el
  constructor reflejan la coordenada corregida.
- El paso 2 quedó ejecutado el 2026-12-20: terminales en el constructor y en
  el nivel, código final de 5 fragmentos con el orden canónico
  (`_ordered_fragments()` del 001), inventario criptográfico en el HUD
  (`scripts/ui/crypto_inventory.gd`) y huella dorada del 001 regenerada con
  este motivo.
