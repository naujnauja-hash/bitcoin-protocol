# LICENCIAS DE ACTIVOS DE TERCEROS — BITCOIN PROTOCOL

Registro de activos externos incorporados al proyecto, con su
licencia verificada en la fuente oficial antes de entrar (regla de
la POLITICA-OPEN-SOURCE-2026-12-19.md: licencia verificada en la
fuente; sin licencia clara y comercial, no entra).

---

## Quaternius — Universal Animation Library (Standard)

- **Activo:** Universal Animation Library, versión **Standard-1.0**
  (edición gratuita «Standard» del kit de 120+ animaciones; la
  edición Standard trae 46 animaciones sobre un único rig
  humanoide).
- **Autor:** Quaternius (https://quaternius.com).
- **Fuente oficial de la página del paquete:**
  https://quaternius.com/packs/universalanimationlibrary.html
  — la página declara: «Free to use in personal, educational and
  commercial projects. (CC0 License)».
- **Fuente oficial de descarga usada:** Godot Asset Store (tienda
  oficial de Godot), ficha del activo de Quaternius:
  https://store.godotengine.org/asset/quaternius/universal-animation-library/
  (descarga de la versión Standard-1.0, 2026-12-20).
- **Licencia verificada:** **CC0 1.0 Universal (CC0 1.0) — Public
  Domain Dedication**, https://creativecommons.org/publicdomain/zero/1.0/
  El `License.txt` incluido dentro del propio paquete descargado
  (copiado junto al activo en
  `assets/animaciones/quaternius/License.txt`) dice textualmente:
  «CC0 1.0 Universal (CC0 1.0) Public Domain Dedication».
  Uso comercial libre, sin atribución obligatoria.
- **Archivo importado (listo para Godot):**
  `assets/animaciones/quaternius/AnimationLibrary_Godot_Standard.glb`
  (6.671.104 bytes; el `.glb` de la carpeta «Godot» del paquete).
- **Contenido:** 1 esqueleto humanoide (53 huesos, rig tipo Rigify
  con prefijo `DEF-`, hueso raíz `root`) con malla «Mannequin» y
  46 animaciones. Es el **esqueleto base del proyecto** desde el
  Paso 4 (cuerpos y animación).
- **Conjunto de locomoción que usa la prueba
  `tools/test_quaternius.gd`** (nombres tal como los importa
  Godot 4.3): `Idle`, `Walk`, `Jog_Fwd`, `Sprint`, `Crouch_Idle`,
  `Crouch_Fwd`.
- **Fecha de incorporación:** 2026-12-20 (rama
  `paso4/quaternius-base`).

---

## Kit AAA de aspecto — Poly Haven (HDRI y texturas)

- **Fuente oficial:** Poly Haven (https://polyhaven.com).
- **Licencia verificada:** **CC0 1.0 Universal** —
  https://polyhaven.com/license («All assets… are licensed as
  CC0»). Uso comercial libre, sin atribución obligatoria.
- **Descarga:** CDN oficial `dl.polyhaven.org`, resolución 2K
  (techo fijado por el presupuesto de hardware: Alienware de
  entrada, VRAM ≤5,5 GB; nada de 8K).
- **Fecha de incorporación:** 2026-12-20 (rama
  `activos/kit-aaa-exterior`), por orden y aprobación expresa de
  Sr. Stone («busca lo mejor que puedas conseguir para hacerlo ver
  AAA»; aprobación de integración 23:40 AST).

### HDRI (`assets/kit-aaa/hdri/`)

| Archivo | Bytes | Uso previsto |
|---|---|---|
| `sunset_jhbcentral_2k.hdr` | 6.099.369 | Cielo/iluminación del exterior: atardecer dorado sobre torres, el registro de las imágenes de referencia de Sr. Stone. |
| `approaching_storm_2k.hdr` | 6.388.690 | Cielo de tormenta pesado: ambiente de amenaza sobre el perímetro y la plaza. |

### Texturas PBR (`assets/kit-aaa/materiales/`)

- **`large_sandstone_blocks`** — bloques monumentales de arenisca:
  la fachada del Banco. Mapas 2K: `diff` 2.700.600 B · `nor_gl`
  2.517.711 B · `rough` 2.070.646 B · `ao` 1.252.998 B · `arm`
  2.581.346 B · `disp` (PNG) 6.700.835 B. Material del proyecto:
  `large_sandstone_blocks.tres` (ARM en canal azul como metálico).
- **`brushed_concrete`** — hormigón cepillado gastado: el lado
  deteriorado del contraste deterioro/lujo (calle y zonas de paso).
  Mapas 2K: `diff` 3.590.812 B · `nor_gl` 3.524.683 B · `rough`
  3.219.426 B · `ao` 2.856.456 B · `arm` 3.636.383 B · `disp` (PNG)
  6.809.254 B. Material del proyecto: `brushed_concrete.tres`.

---

## Kit AAA de aspecto — ambientCG (texturas)

- **Fuente oficial:** ambientCG (https://ambientcg.com).
- **Licencia verificada:** **CC0 1.0 Universal** —
  https://docs.ambientcg.com/license/ («All ambientCG assets are
  provided under the Creative Commons CC0 1.0 Universal License»).
  Uso comercial libre, sin atribución obligatoria.
- **Descarga:** paquetes oficiales `*_2K-JPG.zip` desde
  ambientcg.com, resolución 2K. Del paquete solo entraron los mapas
  JPG (Color, NormalGL, Roughness y, según el set, AmbientOcclusion,
  Metalness, Displacement); los `.blend`/`.usdc`/`.mtlx` y la
  previsualización quedaron fuera (peso muerto para el proyecto).
- **Fecha de incorporación:** 2026-12-20 (rama
  `activos/kit-aaa-exterior`).

### Sets (`assets/kit-aaa/materiales/`)

- **`marble012`** — mármol: el lujo mantenido del Banco y del
  Banquero (salón redondo, bóveda, zonas de ELLOS). Mapas: `Color`
  5.139.092 B · `NormalGL` 1.418.258 B · `Roughness` 2.166.701 B ·
  `Displacement` 3.211.210 B. Material: `marble012.tres`.
- **`concrete034`** — hormigón monumental: estructuras del
  perímetro y masas del exterior. Mapas: `Color` 1.156.573 B ·
  `NormalGL` 3.325.261 B · `Roughness` 879.275 B · `Displacement`
  572.145 B. Material: `concrete034.tres`.
- **`metal_plates013`** — metal oscuro en placas: las verjas y el
  portón. Mapas: `Color` 5.012.238 B · `NormalGL` 5.565.707 B ·
  `Roughness` 2.527.741 B · `Metalness` 1.457.279 B ·
  `AmbientOcclusion` 494.654 B · `Displacement` 902.279 B.
  Material: `metal_plates013.tres` (Metalness como textura
  metálica).
- **`paving_stones036`** — pavimento de plaza: su rugosidad baja
  vende el suelo mojado de las referencias. Mapas: `Color`
  7.260.169 B · `NormalGL` 9.264.625 B · `Roughness` 3.029.283 B ·
  `AmbientOcclusion` 1.614.119 B · `Displacement` 1.816.370 B.
  Material: `paving_stones036.tres`.

En los seis materiales `.tres` del kit, los valores de
`heightmap_scale` (0,5–2,0) y `ao_light_affect` (0,3) son valores
iniciales de partida, ajustables por las construcciones que los
consuman.

---

## ProtonScatter 4.2.0 (addon de Godot)

- **Activo:** ProtonScatter, addon de dispersión procedural de
  props/vegetación para Godot 4, versión **4.2.0**, fijado al commit
  `7198cc00078ebde61307578137c3f35223c6e438`.
- **Autor:** HungryProton.
- **Fuente oficial:** https://github.com/HungryProton/scatter
  (`plugin.cfg` declara versión 4.2.0; el `LICENSE` incluido en el
  propio addon dice «MIT License — Copyright (c) 2019
  HungryProton»).
- **Licencia verificada:** **MIT**. Uso comercial libre con
  atribución (el archivo `LICENSE` viaja dentro del addon
  instalado).
- **Instalado:** `addons/proton_scatter/` — 335 archivos,
  ~0,66 MB, habilitado en `project.godot`. **Sin su carpeta
  `demos/`** (12 MB excluidos a propósito: sus texturas tienen
  restricción de Textures.com; ningún código del addon fuera de
  `demos/` la referencia, verificado).
- **Uso previsto:** dispersión de props y vegetación de la plaza
  del exterior y de la Etapa 5.
- **Compatibilidad verificada:** importación real con el Godot
  4.3 del proyecto el 2026-12-20: segunda pasada de importación
  con **0 errores** (la primera pasada mostró solo el ruido
  transitorio habitual de un plugin que carga antes que sus
  propios iconos, incluido su shader de cómputo
  `compute_relax.glsl`, que importó limpio en la segunda).
- **Fecha de incorporación:** 2026-12-20 (rama
  `activos/kit-aaa-exterior`).
