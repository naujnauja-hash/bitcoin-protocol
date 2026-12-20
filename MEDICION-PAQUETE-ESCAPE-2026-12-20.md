# Medición del paquete de escape — re-medición de la persecución (2026-12-20)

Lo que pide el REPORTE-JUGADOR-PERSECUCION-SIN-ESCAPE-2026-12-20: re-medir la
persecución desde los DOS lados antes de decidir entre la clase aprobada del
Banker (4,4) y el 5,0 del ajuste T5. Herramienta: `tools/probe_escape.tscn`
(sonda de medición, NO forma parte de la suite oficial). Método: Bloque 001
real; el jugador se mueve por guion (física congelada, como en
test_chase_tuning) pero su velocidad de guion aplica las reglas reales del
controlador — penalización por estado de salud (`health_speed_mult()`) e
impulso tras golpe (+50 % × 1,8 s desde cada golpe) — y los golpes los da el
Banco de verdad, con el ataque nuevo (lunge/toque/recuperaciones). El
manejador de captura del nivel se desconecta dentro de la sonda (si no, su
recarga de escena a los 3,5 s reiniciaría la medición); la telemetría sigue
enganchada al Banco.

Casos: **PILAR** (quiebres de vista repetidos alrededor del pilar de
(−12, z≈8); métrica clave = tiempo de ATASCO del Banco: en CHASE, sin
atacar ni recuperarse ni estar aturdido, con velocidad real < 0,5 m/s — el
defecto T5 original) y **CAMPO ABIERTO** (salón sur, bucle abierto del T5;
avistamiento a 10 m y a 20 m; perfiles caminando 3,5 — el jugador agotado,
el caso mortal del reporte — y esprint con el modelo de resistencia real).
El avistamiento a 20 m se modela con `player_spotted` (la vista llega a
18 m): el tiempo se mide desde el avistamiento con la brecha íntegra.

## Resultados (sistema de ataque nuevo ya activo en ambas corridas)

| Caso | 5,0 (T5) | 4,4 (clase aprobada) |
|---|---|---|
| PILAR | huida · 13,5 s · 1er golpe 2,7 s · 2 golpes · **atasco 0,0 s** | huida · 13,3 s · 1er golpe 2,7 s · 2 golpes · **atasco 0,0 s** |
| ABIERTO-10 caminando | huida · 18,7 s · 1er golpe 10,4 s · 1 golpe · atasco 0,0 s | huida · 19,2 s · sin golpes · atasco 0,0 s |
| ABIERTO-20 caminando | huida · 16,5 s · sin golpes · atasco 0,0 s | huida · 12,6 s · sin golpes · atasco 0,0 s |
| ABIERTO-10 esprint | huida · 11,7 s · sin golpes · atasco 0,0 s | huida · 10,0 s · sin golpes · atasco 0,0 s |

Sin capturas en ningún caso a ninguna de las dos velocidades (con el modelo
antiguo, el caso caminando era captura segura al contacto).

## Veredicto

**La clase 4,4 pasa las dos mediciones y se adopta** (`chase_speed` = 4,4
en el script y en el Bloque 001):

- El pilar NO vuelve a 4,4: atasco 0,0 s y persecución de 13,3 s, idéntica
  a la de 5,0 (13,5 s). Lo que sostiene la persecución tras el quiebre de
  vista es el lose_sight de 6,0 s y la inercia de rastro del T5 — que se
  quedan —, no el 5,0.
- En campo abierto, a 4,4 todas las persecuciones quedan dentro de la
  banda sana (10,0–19,2 s; ninguna muere por debajo de 8 s: el Banco sigue
  presionando) y el jugador tiene el aire que el reporte pedía: caminando
  a 10 m no recibe ni un golpe (a 5,0 el primero caía a los 10,4 s).
- El 5,0 era el parche de un modelo sin ataque: con captura instantánea
  por contacto, la velocidad era la única presión. Con el ataque DbD, la
  presión la ponen el lunge y las recuperaciones; la velocidad vuelve a
  su clase.

Nota de alcance: la sonda mide huidas guionizadas (el suelo de la banda,
como el T5: un jugador que no se equivoca). La media oficial de la banda
sigue siendo la de test_chase_tuning sobre la suite completa.
