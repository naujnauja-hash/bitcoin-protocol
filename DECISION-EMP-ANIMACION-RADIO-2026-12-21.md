# DECISIÓN — El EMP se ve: animación en el aparato, en lo dañado y onda con su radio real (2026-12-21)

**Dictada por Sr. Stone, 2026-12-21:**

> «El EMP debe tener alguna animación para saber que se está usando, tanto
> en lo que se daña como en el mismo EMP, y que sea visible el radio que
> cubre, como si fuese un golpe magnético.»

## La regla

Al activarse el EMP, el pulso se VE en tres capas, sincronizadas:

1. **En el aparato:** el dispositivo EMP en mano del jugador muestra su
   activación — destello/arco eléctrico y un gesto breve del aparato en el
   mismo instante en que sale el pulso.
2. **En lo dañado:** cada objetivo que el EMP desactiva muestra el golpe —
   chispas/arco, parpadeo y paso visible a su estado desactivado durante el
   tiempo de desactivación que ya tenía. En el Bloque 001 son los sensores
   de piso; el gancho es genérico (`play_emp_hit_visual()`) para que los
   drones lo reciban igual cuando entren en el tramo del Watcher.
3. **El radio:** una onda magnética expansiva nace en el jugador y crece
   hasta el **radio real** del EMP y se disipa. La onda no es decoración:
   lee el mismo número que usa el efecto — `emp_radius` de
   `scripts/items/emp_device.gd` (hoy **8.0 m**, la única fuente de verdad)
   — de modo que lo que el jugador ve cubierto es exactamente lo que el
   pulso alcanza.

## Lo que NO cambia

- Ni las cargas (2), ni la duración de desactivación (12 s), ni el
  enfriamiento, ni qué afecta el EMP (drones del grupo
  `electronic_enemies` y sensores del grupo `floor_sensors`), ni la regla
  de no gastar carga sin blancos en rango. Solo cambia la capa visible.

## Implementación (resumen)

- `scripts/items/emp_wave.gd` — la onda: esfera translúcida de pulso + anillo
  sobre el suelo, crece de 0 al radio dado en ~0,55 s y se desvanece.
- `scripts/items/emp_device.gd` — al activarse con éxito: nace la onda con
  `emp_radius`, el aparato reproduce su activación (destello emisivo, luz
  breve y gesto de retroceso) y cada blanco recibe, además de su
  `disable_for()` de siempre, el aviso visual genérico.
- `scripts/items/floor_sensor.gd` — `play_emp_hit_visual()`: chispas y
  parpadeo del piloto al recibir el golpe; el piloto atenuado durante el
  apagado ya existía y se conserva.
