# Reporte de juego de Sr. Stone — «si el killer me ve, me atrapa de una» (2026-12-20)

Jugando la v8, Sr. Stone reporta: si el killer lo ve, lo atrapa enseguida; no tiene
«break» de escapar; eso no puede ser. Tiene razón, y la causa está identificada contra
las constantes de DbD registradas hoy mismo (CONSTANTES-UNIVERSALES-KILLER-DBD-2026-12-20):

## Por qué pasa en la v8

En DbD ser visto NO es sentencia: el superviviente escapa porque existen piezas
concretas. En nuestra v8 faltan dos de las principales y una tercera está desajustada:

1. **Falta el impulso del golpeado** (+50 % de velocidad por 1.8 s al recibir un golpe):
   en DbD el golpe le DA distancia al jugador; aquí el golpe solo le quita.
2. **Falta la recuperación del killer al golpear** (2.7 s con la velocidad reducida al
   acertar; 1.5 s al fallar, más el lunge estandarizado): aquí el Banker puede encadenar
   golpes sin pausa, así que el primer golpe garantiza el segundo.
3. **Velocidad de persecución en 5.0 m/s** (ajuste T5 contra el defecto del pilar):
   está por encima de la clase aprobada del Banker (4.4). El defecto del pilar se
   corrigió también con lose_sight 6.0 s e inercia de rastro; hay que re-medir si con
   esas dos correcciones la clase 4.4 mantiene persecuciones sanas (banda 8–45 s)
   SIN volver al atasco, y a la vez da aire al jugador.

## El arreglo (paquete de escape, especificación = constantes DbD de hoy)

- Impulso del jugador al recibir un golpe: +50 % × 1.8 s.
- Ataque del Banker con lunge (×1.5, piso 4.6) y recuperación 2.7 s / 1.5 s con
  movimiento reducido durante la recuperación.
- Re-medición de la persecución con telemetría desde los DOS lados: el caso del pilar
  (−12, z≈7.3–8.1) y el tiempo hasta atrapar desde avistamientos a 10 m y 20 m.
  Si la clase 4.4 pasa ambas mediciones, se adopta; si no, se reporta la tensión con
  la evidencia, no se tapa.
- Suite completa verde y huella dorada intacta; las pruebas solo se ajustan donde la
  especificación cambió hoy (constantes + este reporte), documentado en cada archivo.

Estado: registrado y en ejecución el 2026-12-20. La v8 publicada hoy todavía tiene el
defecto; el arreglo entra en la próxima versión.

## Resultado (2026-12-20, rama etapa2/paquete-escape)

CONSTRUIDO: el impulso del golpeado (+50 % × 1,8 s) y los estados de salud
(Saludable → Herido → Crítico → Captura, 1 golpe = 1 estado, −10 %/−25 % por
estado) en el jugador; el ataque del Banco con toque y lunge estandarizado
(×1,5, piso 4,6, ≈6 m), recuperación 2,7 s/1,5 s con movimiento reducido
(×0,35, valor propio declarado: la wiki no publica el %) y captura SOLO con
el golpe que cae sobre un jugador en Crítico — fuera la captura por
proximidad. RE-MEDIDO con sonda (MEDICION-PAQUETE-ESCAPE-2026-12-20): la
clase 4,4 pasa las dos mediciones (el pilar no vuelve: atasco 0,0 s con el
lose_sight 6,0 y la inercia del T5 intactos; campo abierto en banda
10,0–19,2 s con más aire para el jugador) y queda ADOPTADA como
`chase_speed` (script y Bloque 001); el 5,0 del T5 queda superado.
