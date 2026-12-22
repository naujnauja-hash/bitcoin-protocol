# Etapa 1 — Blockout anatómico medido · The Banker

Fecha: 2026-12-22 · Rama: `estetica/banker-blockout-etapa1` · Herramienta: Blender 4.2.3 LTS (gratis, instalado en `~/workspace/tools-blender/` desde espejo oficial de blender.org; la descarga directa estaba bloqueada por Cloudflare y se usó el mirror OCF de Berkeley, mismo archivo oficial).

## Qué es esta etapa

Primera de las 12 etapas de `ESPECIFICACION-BANQUERO-AAA-2026-12-22.md`, sin saltos: solo volúmenes y silueta con las medidas exactas de la ficha. Sin cara esculpida, sin ropa, sin accesorios — eso va en sus etapas (2 escultura, 6 vestuario, 7 accesorios). Este blockout es la base medida sobre la que se esculpe; NO es el cuerpo final ni sustituye la ruta de malla generada con textura (Hunyuan3D en Colab sigue pendiente del paso de sesión de Google de Sr. Stone): sirve de guía de proporciones verificable y de referencia de escala para esa malla cuando llegue.

## Medidas (objetivo de la ficha vs. medido de la geometría)

Ver `RENDERS/etapa1-blockout/medidas-blockout.json` — las medidas se calculan desde las cajas envolventes reales de las piezas en el propio script, no se declaran a mano. La profundidad abdominal se resuelve numéricamente para que la circunferencia elíptica sea exactamente 1.75 m con el ancho fijado en 0.82 m. Nota de interpretación: con esos dos números, la sección elíptica del abdomen queda relativamente plana de perfil, así que el blockout añade la pieza **Belly** (panza adelantada hacia el frente) como volumen separado: la circunferencia de la ficha se mide sobre la pieza Abdomen y la prominencia visual de la barriga — exigida por el retrato y por el dictado «mucho más gordo» — la aporta Belly; la escultura de la Etapa 2 unificará ambas en una sola masa. Primera pasada de renders corrigió además el frente del cuerpo (estaba hacia +Y; el frente es −Y) y añadió la pieza Torso de puente entre pecho y abdomen para que no se lea cintura fina.

## Piezas

Pelvis, abdomen prominente adelantado, pecho voluminoso, cuello grueso y corto, papada (volumen), cabeza con mejillas voluminosas, hombros, brazos y antebrazos gruesos, manos grandes, muslos y pantorrillas gruesas, pies anchos. 23 piezas en la colección BODY bajo BANKER_CHARACTER, según la arquitectura por componentes de la especificación.

## Renders de aprobación

Cinco vistas en `RENDERS/etapa1-blockout/`: frontal, perfil izquierdo, perfil derecho, espalda y retrato cinematográfico (85 mm), con la iluminación de presentación de la especificación (key cálida, fill fría, rim) en Cycles con denoising. Resolución de esta etapa: 1024×1024 (blockout); la especificación pide 2048×2048 para etapas de aprobación de escultura en adelante.

## Reproducir

```
~/workspace/tools-blender/blender/blender -b --python CHARACTERS/BANKER/BLENDER/build_blockout_etapa1.py
```

Genera el .blend, los cinco renders y el JSON de medidas.

## Siguiente etapa

2 — Escultura high poly sobre este blockout (volumen de papada, mejillas y abdomen según el retrato oficial `REFERENCES/the-banker-oficial-2026-12-20.jpg`), en sesiones siguientes, una etapa por sesión.
