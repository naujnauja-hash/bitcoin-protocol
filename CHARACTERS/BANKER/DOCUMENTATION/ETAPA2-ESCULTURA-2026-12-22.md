# Etapa 2 — Escultura high poly · The Banker

Fecha: 2026-12-22 · Rama: `estetica/banker-escultura-etapa2` · Herramienta: Blender 4.2.3 LTS (gratis, `~/workspace/tools-blender/`).

## Qué es esta etapa

Segunda de las 12 etapas de `ESPECIFICACION-BANQUERO-AAA-2026-12-22.md`, sin saltos: sobre el blockout medido de la Etapa 1, los volúmenes se unifican en **una sola masa esculpible** y se aplican los pases de escultura de la ficha. Sin ropa ni accesorios (etapas 6 y 7), sin ojos ni dientes como piezas separadas (van en la arquitectura FACE de etapas posteriores): aquí se esculpen sus cuencas y volúmenes. El material es el gris neutro de escultura — solo lectura de volumen y luz; el texturizado PBR es la Etapa 5. Esta escultura es la base de alta poligonación sobre la que la Etapa 3 hará la retopología; NO es el cuerpo final ni sustituye la ruta de malla generada con textura (Hunyuan3D en Colab sigue pendiente del paso de sesión de Google de Sr. Stone).

## Cómo se construyó

Script `BLENDER/build_escultura_etapa2.py`, reproducible, en tres pasos medidos:

1. **Volúmenes faciales nuevos** que se fusionan en la masa: nariz ancha y redondeada de base amplia, arco de cejas grueso, orejas completas y mandíbula ancha bajo la papada (volumen de soporte).
2. **Unificación**: join de las piezas de la colección BODY + remesh por vóxeles de 0,0075 m con polos corregidos → el objeto único `Banker_Sculpt_HighPoly`. El .blend se guarda ANTES de renderizar, para que una interrupción del entorno no pierda la escultura (así ocurrió: la sesión de las 14:30 se cortó por timeout tras el primer render y la escultura sobrevivió en disco).
3. **Pases de escultura programática** (desplazamiento a lo largo de la normal con pesos gaussianos; cada pase registra cuántos vértices tocó): cuencas de los ojos bajo el arco de cejas (334/337 vértices), pliegue de la papada (647), segundo pliegue de cuello (579), dos pliegues abdominales sobre la panza prominente (1.227 y 1.800), comisuras de la sonrisa arrogante con elevación asimétrica — la derecha más alta — (161/159), surco de la línea de boca (95) y pliegues nasolabiales (130/131).

## Medidas (sobre la malla esculpida real)

Ver `RENDERS/etapa2-escultura/medidas-escultura.json` — todo se calcula desde la geometría en el propio script, no se declara a mano:

- **74.325 vértices / 74.323 caras** tras el remesh (los pases desplazan vértices; no añaden ni quitan).
- **Altura: 1,8494 m** (ficha: 1,85 m).
- **Ancho total: 0,839 m**.
- **Circunferencia abdominal: 1,976 m**, medida como perímetro de la **envoltura convexa** de la sección horizontal a z = 1,16 m. Nota de medición: la primera pasada automática de la sesión dio 2,854 m siguiendo el contorno dentado vóxel a vóxel (artefacto angular, descartado); el valor válido es el de la envoltura convexa, y es el que quedó en el JSON.
- Nota de interpretación: la ficha fija 1,75 m, que en la Etapa 1 se midieron sobre la pieza Abdomen elíptica sola. Al unificar la panza adelantada (pieza Belly) con el abdomen en una sola masa, la sección real a la altura del ombligo crece a 1,976 m: es la prominencia que piden el retrato oficial y el dictado «mucho más gordo». Queda registrada como desviación medida, no escondida; si Sr. Stone prefiere ceñir la masa unificada a 1,75 m exactos, el ajuste es un pase de reducción abdominal previo a la Etapa 3.

## Renders de aprobación

Cinco vistas en `RENDERS/etapa2-escultura/`: frontal, perfil izquierdo, perfil derecho, espalda y retrato cinematográfico (85 mm), con la iluminación de presentación de la especificación (key 3500 K, fill 5000 K, rim 2500 K) en Cycles con denoising y AgX. Nota de entorno (desviación de la especificación ya registrada en la sesión de las 14:30, no se reabre): 1024×1024 a 64 muestras adaptativas en vez de 2048×2048/128, porque en esta VM cada vista a 2048/128 tarda ~12 minutos y una corrida completa ya se perdió por interrupción del entorno. La sesión de las 14:30 dejó solo el frontal; la reparación del 2026-12-22 15:33 AST completó las cuatro vistas restantes desde el .blend guardado, con la misma configuración y las mismas cámaras del script, sin re-esculpir nada, y verificó el .blend íntegro (objeto único con el conteo exacto del JSON y la escena de presentación completa).

## Reproducir

```
~/workspace/tools-blender/blender/blender -b --python CHARACTERS/BANKER/BLENDER/build_escultura_etapa2.py
```

Regenera el .blend, los cinco renders y el JSON de medidas desde el blockout de la Etapa 1.

## Siguiente etapa

3 — Retopología: malla limpia y económica de juego construida sobre esta escultura high poly, en sesiones siguientes, una etapa por sesión. La Etapa 2 queda cerrada en su rama, SIN merge a `main` (sin suite verde no se mergea; el resultado de la validación corre en la entrada del registro de construcción del README).
