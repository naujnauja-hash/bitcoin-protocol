# DIAGNÓSTICO DE ILUMINACIÓN — BLOQUE 001 (2026-12-21)

**Defecto reportado por Sr. Stone jugando la v14:** «Aún sigue muy
obscura la iluminación».

**Método:** inventario de todos los valores que gobiernan la luz del
nivel (archivo y línea) + medición objetiva sobre capturas con
encuadre fijo y el Environment de la escena intacto, con el renderer
que ve Sr. Stone en la web (Compatibility / OpenGL 3, 1280×720).
Herramienta: `tools/capture_iluminacion.gd` (no toca el Environment;
imprime luminancia media y % de píxeles casi negros — luminancia
< 0,05 — de cada encuadre). Capturas en
`~/workspace/iluminacion-capturas-2026-12-21/antes/` y `despues/`.

## Medición ANTES (valores de la v14, main 473533e)

| Encuadre | Luminancia media | % casi negro |
|---|---|---|
| 01 · Zona H — recepción (spawn) | 0,133 | 30,8 % |
| 02 · Pasillo A | 0,094 | 38,8 % |
| 03 · Sala B — servidores | 0,085 | 39,9 % |
| 04 · Sala central F/G | **0,057** | **54,4 %** |
| 05 · Archivo J | 0,070 | 19,4 % |
| 06 · Tesorería K | 0,087 | 11,6 % |

La sala central — el corazón del bloque — tiene más de la mitad del
encuadre en negro casi puro: el suelo no se lee, las columnas son
siluetas y solo respiran los emisivos (el panel ₿, las consolas).
No es una impresión: es el número.

## Qué gobierna la oscuridad (todo vive en `tools/build_level.gd`)

### 1. El Environment — `_build_level()`, líneas 1194–1223
(serializado en `scenes/levels/level_01.tscn` al construir)

| Valor | Línea | Efecto |
|---|---|---|
| `background_color = (0.006, 0.010, 0.009)` | 1197 | Fondo casi negro: lo que no tapa geometría es un vacío negro. |
| `ambient_light_color = (0.44, 0.54, 0.50)`, `ambient_light_energy = 2.6` | 1199–1200 | La luz de relleno plana de todo el nivel: es la «variante oscura» traída con la entrada vestida (antes: ambiente azul ×3,2 y brillo 1,15). |
| `tonemap_mode = FILMIC` (ACES) | 1201 | Aplasta los medios-bajos: lo poco que llega, se hunde más. |
| `adjustment_brightness = 1.08`, `contrast = 1.08`, `saturation = 0.92` | 1203–1205 | El contraste 1,08 hunde las sombras otro paso; la saturación baja apaga el resto. |
| `fog_light_color = (0.045, 0.075, 0.065)`, `fog_density = 0.008` | 1206–1210 | La niebla tira todo lo que está a 20–30 m hacia un verde casi negro: la profundidad se lee como más oscuridad. |
| `ssao_intensity = 1.6`, `glow_*` | 1211–1217 | Solo actúan en Forward+; en la web (Compatibility) ni existen: la oscuridad que ve Sr. Stone no depende de ellos. |

### 2. Los materiales base — líneas 6–8
`MAT_FLOOR = (0.10, 0.10, 0.12)`, `MAT_CONCRETE = (0.16, 0.16, 0.18)`,
`MAT_PILLAR = (0.13, 0.13, 0.15)`. El albedo multiplica TODA la luz:
el suelo devuelve ~10 % de la que recibe. Con poca luz incidente y
albedo 0,10, el suelo es negro por aritmética, no por intención.

### 3. Los prácticos (luces del nivel, todas en `build_level.gd`)
- **Núcleo A–G:** 4 SpotLight cenitales a 11 m, energía **2,2**
  (líneas 1327–1334) + 1 spot norte **1,8** (1336–1342). Con la
  atenuación por distancia, al suelo llega una fracción: charcos de
  luz con negro entre charco y charco.
- **Lámparas enjauladas** (`_caged_lamp`, líneas 357–363): OmniLight
  energía **0,85**, rango 13, atenuación 1,1, colgando a ~8 m — al
  suelo llega muy poco. Son las luces del pasillo A (×2) y de la
  sala B vestida (×2).
- **Zonas:** spots I/J/K energía **2,0** (líneas 1730, 1804, 1956);
  L energía **1,2** (2035 — tenue por diseño, anillo de
  mantenimiento a ciegas); H muelle **3,1** / recepción **2,0**
  (1677 — calibración aprobada de la entrada vestida; no se toca);
  omni cálida de recepción **1,35**, rango 7 (1647–1649).
- **Acentos que no son el problema:** omni naranja del panel ₿ 1,6
  (1318), omnis de puerta de salida y de la Esclusa 1,2 (1573,
  1885), omni de cada computadora 0,7 (1002), luz de alarma 0,0
  (apagada por diseño, 1532).

### Causa, en una frase
La receta suma cuatro factores que se multiplican: relleno ambiental
bajo (×2,6 frío verdoso), albedos de 0,10–0,16, prácticos cenitales
cuya luz se atenúa antes de llegar al suelo, y una postproducción
(ACES + contraste 1,08 + niebla casi negra) que hunde lo poco que
queda. Cada factor solo sería «ambiente tenebroso»; juntos son un
nivel que no se lee.

## La corrección (calibrada, en un solo lugar)

Todos los valores nuevos viven como constantes `ILUM_*` al inicio de
`tools/build_level.gd` (junto a los `MAT_*`): reajustar la luz del
nivel es tocar una línea. El registro se mantiene — Banco Central
tenebroso y lujoso, nunca de día ni plano —: se sube la LEGIBILIDAD
(relleno, exposición y prácticos), no se cambia la receta de color.

| Constante | Antes | Después |
|---|---|---|
| `ILUM_AMBIENTE_ENERGIA` | 2,6 | 3,4 |
| `ILUM_AMBIENTE_COLOR` | (0.44, 0.54, 0.50) | (0.50, 0.60, 0.56) |
| `ILUM_BRILLO` | 1,08 | 1,16 |
| `ILUM_CONTRASTE` | 1,08 | 1,03 |
| `ILUM_SATURACION` | 0,92 | 0,95 |
| `ILUM_FONDO` | (0.006, 0.010, 0.009) | (0.012, 0.018, 0.016) |
| `ILUM_NIEBLA_COLOR` | (0.045, 0.075, 0.065) | (0.10, 0.135, 0.12) |
| `ILUM_NIEBLA_DENSIDAD` | 0,008 | 0,005 |
| `ILUM_SPOT_NUCLEO` | 2,2 | 2,7 |
| `ILUM_SPOT_NUCLEO_N` | 1,8 | 2,2 |
| `ILUM_SPOT_ZONA` (I, J, K) | 2,0 | 2,45 |
| `ILUM_SPOT_ZONA_L` | 1,2 | 1,5 |
| `ILUM_LAMPARA_OMNI` (enjauladas) | 0,85 | 1,25 |

Sin tocar: los focos de la Zona H (calibración aprobada), la omni
cálida de recepción, el acento ₿, las omnis de puerta/Esclusa y de
computadora, la luz de alarma y los materiales (el albedo oscuro es
el carácter del Banco; lo que faltaba era luz que devolver).

## Medición DESPUÉS (mismos encuadres, misma herramienta)

| Encuadre | Luma antes | Luma después | % casi negro antes | % casi negro después |
|---|---|---|---|---|
| 01 · Zona H — recepción | 0,133 | **0,224** | 30,8 % | **1,0 %** |
| 02 · Pasillo A | 0,094 | **0,157** | 38,8 % | 26,3 % |
| 03 · Sala B — servidores | 0,085 | **0,162** | 39,9 % | **4,8 %** |
| 04 · Sala central F/G | 0,057 | **0,134** | 54,4 % | **2,3 %** |
| 05 · Archivo J | 0,070 | **0,147** | 19,4 % | **0,0 %** |
| 06 · Tesorería K | 0,087 | **0,167** | 11,6 % | **2,3 %** |

(Medición final re-hecha sobre el árbol ya mergeado con la `main`
del 2026-12-21 — Zona C vestida, EMP visible y apuntar L2/R2 —:
los valores se sostienen; la escena mergeada conserva además el
inventario completo de nodos de esa `main`, 1075.)

La luminancia media sube entre ×1,7 y ×2,4 según la sala, y el
negro casi puro prácticamente desaparece del nivel. Verificado
visualmente encuadre a encuadre: el nivel se lee — suelos,
columnas, consolas, señalética y rutas — y el registro se mantiene:
frío verdoso, sombras profundas en los bordes, el ₿ como único
acento cálido. No es un nivel «de día»: es la misma bóveda, con luz
suficiente para jugarla.

**El resto honesto del encuadre 02:** el 26,2 % de «casi negro» que
queda en el pasillo A es casi todo la lámina de agua del corredor
inundado: su material es casi un espejo (`roughness 0.07`,
`metallic 0.1` en `_dress_zone_a`) y refleja el hueco oscuro del
techo, así que se ve negra aunque el corredor ya se lee entero —
muros, tuberías, marcas del suelo y el salón al fondo. Es el
carácter del material, no falta de luz; si Sr. Stone quiere el agua
menos negra, el ajuste es de ese material, no de la iluminación.

**Reajuste futuro:** si Sr. Stone pide más o menos luz, se toca UNA
línea de las constantes `ILUM_*` de `tools/build_level.gd`, se
reconstruye (constructor → `bake_navmeshes --levels=1`) y se
repite esta medición.
