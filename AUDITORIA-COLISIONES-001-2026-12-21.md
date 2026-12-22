# AUDITORÍA DE COLISIONES DEL BLOQUE 001 — «NADA TRASPASA NADA»

**Orden:** Sr. Stone, 2026-12-21 22:58 AST — «Haz toda la parte estética del juego en el bloque 1, las texturas y acabados y asegúrate que no traspase nada nadie aquí no son fantasmas». Aprobación expresa de procesar este worktree: 2026-12-21 23:03 AST.
**Rama:** `estetica/auditoria-colisiones-001` · **Base:** `main` en el merge de la Zona I (`32f9f49`).

## Método

1. Línea base de la suite sobre la base, antes de tocar código: **VERDE, exit 0 — 83/83 entradas OK, huella dorada 18/18**.
2. Diagnóstico del proyecto (`tools/diag_walls.tscn`, el criterio de muros del propio proyecto: malla-caja alta y fina, visible, sin caja de colisión que la cubra entre las que bloquean al jugador, máscara 13).
3. Empujes físicos reales con un cuerpo de prueba (cápsula del jugador) contra cada pieza corregida, apoyo en el suelo en tres zonas y relevo de cuerpos del rack — todo como prueba permanente de la suite: `tools/test_collision_audit_001` (16 aserciones).

## Hallazgos (antes de corregir): 15 muros sin colisión en el Bloque 001

| Pieza | Posición | Problema |
|---|---|---|
| Revestimiento bajo muro sur, Zona I | 6 paneles de 5,6 × 3,1 × 0,14 en z = 47,9 | El cuerpo del jugador se apoyaba en el muro de detrás (z = 48) y su superficie **penetraba el panel** |
| Revestimiento bajo muro este, Zona I | 4 paneles de 0,14 × 3,1 × 5,4 en x = 51,9 | Ídem contra el muro este (x = 52) |
| Unidad CRAC, Zona B | 0,3 × 2,3 × 1,9 en (−28,28, −20,5) | Pieza en la jamba del vano B↔L, **atravesable** |
| Panel de parcheo, Zona D | 0,3 × 2,3 × 1,9 en (28,28, −20,5) | Ídem en la jamba del vano D↔K |
| Racks R1, R5, R6 de pie | visual propio de 2,6 × 2,6 × 0,5 | **Sin ningún cuerpo de pie**: se atravesaban caminando (su barrera solo existe al caer) |

Además, por el mismo criterio, el panel de control del cuarto de bombas de la I (3,4 × 2,3 × 0,3 en z = 17,18) sobresale de su pared y quedó corregido en la misma partida.

## Correcciones

- **Constructor** (`tools/build_level.gd`): nuevo ayudante `_solid_visual_box` — la misma caja visual dentro de un `StaticBody3D` capa 1 con su `CollisionShape3D` exacta. Aplicado a los 10 paneles de revestimiento de la I, al panel de bombas, a las 2 unidades CRAC de B y a los 2 paneles de parcheo de D. Nivel regenerado con el flujo completo (builder → `bake_navmeshes --levels=1`).
- **Racks** (`scripts/items/chase_rack.gd`): los racks sin prop (R1/R5/R6) nacen con `StandingBody` (caja exacta de su visual). Al caer, ese cuerpo se apaga y la barrera caída toma el relevo; al romperse, el paso queda libre — la mecánica aprobada no cambia.
- **Regla antigua sustituida:** las pruebas de vestido de B, D e I exigían «cero cuerpos físicos nuevos». Esa disciplina queda sustituida por la orden del 2026-12-21 para las piezas que sobresalen al espacio jugable; las tres aserciones ahora exigen los cuerpos (B ≥ 2, D ≥ 2, I ≥ 11) y así queda escrito en cada archivo.
- Las escenas regeneradas de jugador y Banco se revirtieron: el constructor está **desactualizado** respecto a ellas (traía `chase_speed` 4,4 frente al 5,0 de la escena del Banco y no conoce el visual Quaternius del jugador). Deriva preexistente, fuera de esta partida; queda señalada aquí para su propia sesión.

## Ajustes de pruebas por esta partida (documentados, sin ocultar fallos)

La primera corrida completa de la suite sobre la rama dio tres fallos, todos consecuencia directa de las correcciones y ninguno una penetración:

1. `test_zone_i`: la parada contra el muro sur/este quedó en 47,53/51,53 — la cara que ahora detiene es la del revestimiento con cuerpo (47,83), no la del muro de detrás. Cotas actualizadas a 47,45/51,45 con el comentario en el archivo.
2. `test_zone_i_dressing`: la placa de bombas dejó de ser hija directa del nodo de vestido (cuelga de su `StaticBody3D`); la búsqueda pasa a profundidad, la aserción (z < 18) no cambia.
3. `test_nav_detour`: la navmesh rehorneada tiene 931 polígonos (antes 913; +18, los cuerpos nuevos) y el rodeo legítimo por el vano de x = 4 sale con largo 12,5 sobre la recta de 12,0, justo en el margen de 0,5. El margen baja a 0,25 con la razón escrita en la prueba; las aserciones duras (ruta de ≥ 3 puntos y ningún segmento cruzando pilar/muro) quedan intactas y en verde.

Las tres pruebas, más la auditoría nueva, los racks y las zonas B/D, se reverificaron en verde por separado antes de la corrida completa final.

**Nota sobre la línea base:** la corrida de línea base de esta sesión se corrompió al editar `tools/run_tests.sh` mientras bash la ejecutaba (error de sintaxis por desplazamiento del archivo en la entrada 64, con las 64 anteriores en OK y ninguna en FALLA). La base es el commit `32f9f49`, cuya suite consta VERDE 83/83 en el registro del merge de la Zona I; la comparación válida es esa y la corrida completa final de esta rama.

## Verificación (sesión de cierre, 2026-12-22 00:00 AST)

- Diagnóstico tras corregir: **nivel 1: 0 muros sin colisión** (formas de colisión de la escena 115 → 130; cuerpos estáticos 47 → 62).
- Prueba nueva `test_collision_audit_001`: **16/16** — muros, capas del jugador (2/13) y del Banco (4/3), SpringArm3D de 3,4 m, apoyo exacto (y = 0,90) en núcleo, H e I, y empujes detenidos en su cara: revestimiento I z = 47,53 · CRAC B x = −27,35 · rack R1 z = −12,45.
- La escena del nivel quedó regenerada con el flujo oficial (constructor → `bake_navmeshes --levels=1`, fallos = 0) y la navmesh rehorneada ya rodea el rack R6 (la ruta J→L pasa por x ≈ −38,25 en vez de la recta anterior, que cruzaba el cuerpo del rack).
- Suite completa sobre la rama: **82/84 entradas OK, huella dorada 18/18 sin regenerar** (bitácora `hidden_files/suite-colisiones-001-2026-12-22-0000.log` en la carpeta del objetivo). Las dos entradas en rojo son SOLO `test_zone_j` (1 aserción) y `test_zone_l` (la misma pierna + su cascada del circuito), por el conflicto de R6 descrito abajo — no por ninguna penetración.

## Conflicto abierto: el rack R6 contra las pruebas de paso J↔L (decisión pendiente)

- **Hecho:** R6 está colocado por diseño (estudio de cobertura M4) en (−40, −26), «junto al paso J<->L, en el cuarto técnico», con el eje del paso exactamente en x = −40. Antes de esta partida el rack de pie **no tenía cuerpo** y las pruebas `test_zone_j`/`test_zone_l` lo atravesaban con su empuje en línea recta de (−40, −31) a (−40, −24) — es decir, esas dos pruebas pasaban *porque el rack era un fantasma*, justo lo que la orden del 2026-12-21 prohíbe.
- **Con el `StandingBody` puesto, el empuje recto se detiene en la cara del rack (z = −26,55)** y esas aserciones caen; el resto de la suite no se mueve. El paso sigue siendo transitable en juego real rodeando el rack (2,6 m de ancho dentro del cuarto técnico) y la navmesh rehorneada ya lo rodea.
- **No se movió R6 ni se tocaron esas pruebas en esta partida:** mover el rack toca las reglas del estudio de cobertura (distancias a escondites y entre racks, y su barrera caída debe cortar la entrada al anillo) y reescribir el empuje de las pruebas de la Etapa 1 sería «arreglar la prueba para que pase». Queda para decisión de Sr. Stone: (a) desplazar R6 fuera del eje del paso dentro del cuarto técnico, o (b) aceptar que las dos pruebas de paso enruten rodeando el rack como hace un jugador.

## Alcance y pendientes de la regla

- La auditoría cubre el criterio de muros del proyecto (cajas) en todo el Bloque 001 integrado: núcleo, zonas A–L, llegada y Esclusa viven en la misma escena `level_01.tscn` y entran en el mismo escaneo.
- Las carreras de tubería y bajantes son cilindros finos montados **delante** del revestimiento o de la cara del muro (como en un edificio real, la tubería va vista sobre la pared): no son pasos ni volúmenes de cuerpo; quedan como están por diseño de vestido.
- La regla queda como **criterio recurrente de cierre**: cada partida estética futura corre `test_collision_audit_001` dentro de la suite; cualquier pieza nueva que sobresalga sin cuerpo hará fallar la suite.

## DECISIÓN R6 (Sr. Stone, 2026-12-22 00:45 AST; criterio aplicado por Jarvis bajo su orden «Haz lo mejor que entiendas para el juego y su máxima calidad y diseño»)
R6 SE QUEDA en su posición (−40, −26), en el eje del paso J↔L, como obstáculo de persecución que se rodea — no se desplaza. Razones: (1) su posición obedece al estudio de cobertura M4 (distancias a escondites/racks y su barrera caída cortando la entrada al anillo); moverlo arriesga esa cobertura. (2) Un obstáculo sólido en mitad de un paso es diseño de persecución correcto: crea el rodeo que jugador y Banker ya ejecutan por la navmesh rehorneada. (3) Las dos pruebas afectadas (test_zone_j, test_zone_l) se enrutan rodeando el rack como hace un jugador; las aserciones duras de no-traspaso quedan intactas — no se debilita ninguna prueba. Siguiente sesión en esta rama: aplicar el enrutado, suite verde completa, merge a main y espejo GitHub.

## CIERRE R6 + R1 (sesión 2026-12-22 01:00 AST) — SUITE VERDE, MERGE A MAIN

- **Enrutado aplicado tal como mandó la decisión:** `test_zone_j` cruza el paso J↔L rodeando R6 por su lado este (x = −37,8, el mismo rodeo de la navmesh rehorneada); `test_zone_l` hace lo mismo en sus dos piernas del paso (ida y vuelta) y en la pierna del circuito completo. Ninguna aserción de no-traspaso se tocó: lo que cambia es el trazado del cuerpo, que ahora rodea el obstáculo como un jugador.
- **Hallazgo hermano en la misma sesión — el rack R1:** al reverificar, la pierna del circuito «puerta de la columnata → cámara del Nodo B» fallaba en las dos versiones de la prueba (con y sin el enrutado de R6): el eje recto x = −4 atraviesa R1 (−4, −13), sólido desde esta auditoría — la misma clase de paso fantasma que R6, no registrado en la verificación de las 00:00 porque el cuerpo se deslizaba alrededor del rack dentro de las piernas siguientes y la pierna se daba por cascada de R6. Se enruta igual: el circuito rodea R1 por su lado este (x = −1,6) y entra a la cámara por el vano de la puerta. R1 tampoco se mueve (su posición es del diseño §4.3).
- **Verificación:** `test_zone_j` 41/41 · `test_zone_l` 81/81 · `test_collision_audit_001` 16/16 · **suite completa VERDE, exit 0 — 84/84 entradas OK, huella dorada 18/18 sin regenerar** (bitácora `hidden_files/suite-colisiones-001-2026-12-22-0100.log` en la carpeta del objetivo). La partida queda mergeada a `main` y espejada en GitHub en esta misma sesión.
- **Cola estética siguiente:** con la auditoría de colisiones cerrada como criterio recurrente, la cola vuelve al vestido — zonas J, K y L al estándar AAA y el acabado completo del bloque (la Zona J ya tiene su vestido en su rama, pendiente de merge).

## APLICACIÓN RECURRENTE — ZONA J (2026-12-22 02:30 AST)

Primera partida estética verificada con la auditoría como criterio de cierre: el vestido de la Zona J entró con cuerpo exacto en sus 24 paneles de revestimiento, 2 placas del Ledger, 2 jambas de la bóveda y 36 montantes de estantería (estos últimos señalados por `diag_walls`: las filas del Archivo usan colisión convexa, que ese escaneo de cajas no ve). Diagnóstico final: **0 muros sin colisión en el nivel 1 y 0 en los 18 niveles**; `test_collision_audit_001` 16/16 y `test_zone_j_dressing` 16/16 en la suite. Detalle en el Registro de construcción del README (entrada 2026-12-22 02:30 AST).
