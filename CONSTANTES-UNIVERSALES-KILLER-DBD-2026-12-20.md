# Constantes universales del Killer en Dead by Daylight — iguales para TODOS los killers

Directiva de Sr. Stone (2026-12-20): buscar las mecánicas del Killer que son CONSTANTES,
las que siempre son iguales sin importar qué killer sea — empezando por el empujón hacia
el frente al golpear (el lunge). Fuentes: wiki oficial de Dead by Daylight (página Attacks;
página Pallets) y notas del parche 6.1.0. Valores vigentes tras el 6.1.0.

## Las constantes (DbD, tal cual)

1. **EL LUNGE (el empujón hacia el frente).** El ataque básico tiene dos formas: toque
   rápido (corto alcance) y **ataque con embestida (mantener)**: el killer se impulsa hacia
   adelante. Está ESTANDARIZADO: todos los killers tienen el mismo lunge por defecto.
   Durante el lunge la velocidad se multiplica **×1.5**; si el killer es más lento que
   4.6 m/s, su base se eleva al estándar 4.6 durante el lunge → **6.9 m/s**; alcance
   típico **≈ 6 metros**; ventana del lunge 0.5 s. Control rotacional completo al atacar.
2. **Recuperación tras el ataque (cooldowns), iguales para todo ataque básico:**
   golpe acertado **2.7 s** · golpe fallado **1.5 s** · golpe obstruido (pega a un objeto)
   **1.5 s**. Durante la recuperación la velocidad del killer se reduce notablemente
   (es el momento en que «limpia el arma»; el % exacto no lo publica la wiki).
3. **Velocidades por clase:** 4.6 / 4.4 / 4.2 m/s (115 / 110 / 105 % del superviviente,
   que corre a 4.0). Radio de terror estándar 32 m (24 m en la clase 110 %).
4. **Aturdimiento por paleta: 2.0 s.**
5. **Romper paleta o pared: 2.34 s. Dañar un generador (patada): 1.8 s.**
6. **Saltar una ventana (el killer): 1.7 s.**
7. **Cargando a un superviviente: el killer baja a 3.68 m/s** (80 % de 4.6).
8. **El superviviente golpeado recibe +50 % de velocidad durante 1.8 s** (impulso base,
   sin perks): el golpe le da distancia, no se lo quita todo.
9. **Bloodlust:** en persecución continua, +0.2 / +0.4 / +0.6 m/s a los **15 / 25 / 35 s**;
   se pierde al golpear, al romper/d dañar algo, al usar el poder o al perder la persecución.

## Cómo cae en BITCOIN PROTOCOL (reconversión: la función sí, la forma nuestra)

- **El lunge y los cooldowns son de TODOS nuestros killers**: el Banco Central y cada uno
  de LOS 7 atacan con la misma base — toque corto o embestida ×1.5 (piso 4.6 → 6.9 m/s,
  ≈ 6 m), 2.7 s de recuperación al acertar con la velocidad reducida, 1.5 s al fallar.
  Lo ÚNICO de cada killer sigue siendo su poder (regla ya vigente). Se incorpora a la
  construcción del ataque del Banker (pendiente de su Etapa 2/modelo) y queda como la
  plantilla de ataque para los demás.
- **Nuestros números aprobados ya coinciden** con las clases de DbD: killers 4.6/4.4/4.2
  por clase (el Banker es clase 4.4) y anillos de 32/16/8 m contra el radio de 32 m.
- **Aturdimiento 2.0 s y romper 2.34 s** → nuestros análogos: la estantería que cae sobre
  el Banker lo aturde 2.0 s; despejar una estantería caída le toma 2.34 s. Adoptado como
  valor por defecto (regla «DbD por defecto») para cuando se construya esa interacción.
- **Impulso del jugador golpeado (+50 %, 1.8 s)** → se incorpora a la respuesta del
  jugador al recibir un golpe (Etapa 3, cuerpo del jugador), encima de los estados de
  salud ya aprobados.
- **Dañar generador 1.8 s** → en nuestro diseño el killer no patea computadoras; queda
  listado como referencia sin forzar un análogo.
- **Cargar 3.68 m/s** → referencia para el traslado en contención si algún día aplica;
  nuestro sistema de contención aprobado no usa carga. Listado, sin forzar.

## Conflicto listado (NO resuelto, por la regla vigente)

- **C-1 (ya estaba en el catálogo DbD): Bloodlust vs Threat Director.** DbD sube la
  velocidad por tiempo de persecución con valores fijos (15/25/35 s, +0.2/0.4/0.6 m/s);
  nuestro Director aprende hábitos con tope y nunca gana automáticamente. Ahora el
  conflicto tiene los valores exactos de DbD registrados; se resuelve cuando Sr. Stone
  lo decida, no antes.

## Estado
Registrado el 2026-12-20. Pendiente de construcción: el ataque con lunge en el Banker
(con su aparición en persona aprobada) y el impulso del jugador golpeado en el cuerpo
del jugador — ambos ya estaban en la cola de sus etapas; estas constantes son ahora
su especificación.
