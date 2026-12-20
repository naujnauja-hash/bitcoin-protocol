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
