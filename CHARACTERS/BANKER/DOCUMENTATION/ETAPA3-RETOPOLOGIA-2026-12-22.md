# Etapa 3 — Retopología game ready · The Banker

Fecha: 2026-12-22 · Rama: `estetica/banker-retopologia-etapa3` · Herramienta: Blender 4.2.3 LTS (gratis, `~/workspace/tools-blender/`).

## Qué es esta etapa

Tercera de las 12 etapas de `ESPECIFICACION-BANQUERO-AAA-2026-12-22.md`, sin saltos: sobre la escultura high poly de la Etapa 2 (74.325 vértices) se construye la **malla limpia y económica de juego**. Sin UV (Etapa 4), sin texturizado PBR (Etapa 5), sin ropa (Etapa 6) ni accesorios (Etapa 7). El material sigue siendo el gris neutro de lectura de volumen; esta malla NO es el cuerpo final: es la base game ready sobre la que las etapas 4 y 5 ponen UV y piel, y la 8–9 el rig. La ruta de malla generada con textura (Hunyuan3D en Colab) sigue pendiente del paso de sesión de Google de Sr. Stone, como quedó registrado en la Etapa 2.

## Cómo se construyó

Script `BLENDER/build_retopologia_etapa3.py`, reproducible:

1. Abre `Banker_Sculpt_Etapa2_v1.blend` y **duplica** la escultura: la retopología trabaja sobre la copia (objeto nuevo `Banker_Retopo_GameReady`); la escultura original queda intacta y oculta en el mismo .blend como referencia high poly para el horneado de normales de la Etapa 5.
2. **Quadriflow** (remallado de cuadriláteros de Blender), modo FACES con objetivo de 22.000 caras y simetría de malla activada. Nota de entorno: en Blender 4.2 el operador no expone eje de simetría como parámetro (la primera corrida falló por ese argumento y se corrigió el script; la escultura no se tocó).
3. El .blend se guarda ANTES de renderizar, para que una interrupción del entorno no pierda la malla.

## Medidas (sobre la malla retopologizada real)

Ver `RENDERS/etapa3-retopologia/medidas-retopologia.json` — todo calculado desde la geometría en el propio script:

- **19.423 vértices / 19.421 caras, el 100 % cuadriláteros** (0 triángulos nativos, 0 n-gonos), **38.842 triángulos equivalentes** y **0 aristas no múltiples** (malla cerrada y limpia).
- **Altura: 1,8496 m** (ficha: 1,85 m; escultura: 1,8494 m — desviación de 0,2 mm).
- **Ancho total: 0,839 m** (idéntico a la escultura).
- **Circunferencia abdominal: 1,970 m** con la misma medición de la Etapa 2 (envoltura convexa de la sección a z = 1,16 m; escultura: 1,976 m — la masa «mucho más gordo» del dictado de Sr. Stone se conserva; la desviación frente a los 1,75 m de la ficha quedó registrada en la Etapa 2).
- Presupuesto de la ficha (§4): cuerpo 35–55k tris + rostro 15–25k tris. La masa única cuerpo+rostro queda en 38.842 tris equivalentes — dentro de la banda del cuerpo y con margen amplio para ropa (25–40k), cabello (10–20k) y accesorios (5–15k) sin salir del total de 90–155k tris de la versión gameplay.

## Límites declarados de esta etapa

- La retopología es **automática** (Quadriflow): flujo de cuadriláteros regular y simétrico, pero los **edge loops faciales dedicados** que pide la ficha §2 (bucles circulares en ojos y boca para deformación) no se fuerzan aquí; se refuerzan en la Etapa 9 (rig facial) si la deformación lo exige, y queda dicho en el JSON de medidas.
- La silueta y los pliegues de la escultura se conservan (ver renders comparables con los de la Etapa 2); el detalle fino de poro/arruga no vive en esta malla: volverá como mapas horneados desde la escultura en la Etapa 5.

## Renders de aprobación

Cinco vistas en `RENDERS/etapa3-retopologia/` (frontal, perfil izquierdo, perfil derecho, espalda, retrato cinematográfico 85 mm), con la misma iluminación de presentación y la misma desviación de entorno ya registrada (1024×1024, 64 muestras adaptativas, Cycles con denoising y AgX).

## Reproducir

```
~/workspace/tools-blender/blender/blender -b --python CHARACTERS/BANKER/BLENDER/build_retopologia_etapa3.py
```

## Siguiente etapa

4 — UV: despliegue de la malla retopologizada con las resoluciones de textura de la ficha (rostro 4096, cuerpo 4096, …), en sesiones siguientes, una etapa por sesión. La Etapa 3 queda cerrada en su rama; su merge a `main` corre tras la validación con la suite, como la Etapa 2.
