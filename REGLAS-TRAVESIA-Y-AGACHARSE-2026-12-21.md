# REGLAS DE TRAVESÍA Y AGACHARSE — dictado de Sr. Stone, 2026-12-21

Paquete dictado por Sr. Stone el 2026-12-21:

> A) «Copia la animación de Dead by Daylight cuando te metes por una
> ventana, y que el killer tenga la opción de hacerlo pero más lento.»
> B) «Tenemos que establecer las reglas de lo que se puede brincar así
> con el botón de brincar y lo que tiene un Motion o animación.»
> C) «Para el botón de agacharse: que con presionarlo se quede agachado
> y que para levantarse haya que presionarlo nuevamente.»

Este documento fija las reglas que de ahí salen y cómo quedan en el
código. Las interpretaciones de trabajo van marcadas como tales:
son corregibles por Sr. Stone en cualquier momento.

---

## 1. Qué se brinca y qué se cruza con motion (regla B)

Hay dos verbos de travesía y no se mezclan:

### 1.1 El botón de brincar (salto libre)

- Cubre **obstáculos bajos y abiertos que el salto supera sin
  marco**: bordillos, escombros bajos, desniveles cortos — todo lo
  que el ápex medido del brinco (**1,22 m**; `JUMP_VELOCITY` del
  controlador) libra en parábola libre.
- Es un gesto instantáneo del jugador: sin compromiso, sin coste
  de resistencia, con su ruido leve de aterrizaje ya en vigor.
- El brinco **no** atraviesa ventanas ni vanos con marco: esos
  tienen dueño (el vault, §1.2) y su propio gesto.

### 1.2 El vault (motion comprometido)

- Las **ventanas y vanos con marco** y los **puntos marcados de
  vault** (`VaultWindow`) se cruzan con su motion propio: el
  cuerpo pasa POR la abertura con trayectoria continua (arco sobre
  la barrera), **comprometido** de principio a fin — no se puede
  cancelar, disparar, agacharse ni interactuar a mitad — y **sin
  teletransporte** (regla ya dictada el 2026-12-20 y en vigor).
- Tiempos del jugador, los del estudio DbD ya aprobados: **0,5 s**
  llegando en carrera (rápido, con ruido), **0,9 s** andando
  (medio), **1,5 s** agachado (lento, silencioso).
- El vault del jugador paga su coste de resistencia fijo
  (`VaultWindow.stamina_cost`, anti-loop) — el brinco no paga.

### 1.3 El killer también cruza ventanas — más lento

- La entidad de persecución (Banco Central / killer del bloque)
  **también puede cruzar las ventanas de vault** en su ruta de
  persecución, ejecutando el mismo cruce por el vano a **su
  tiempo: 1,7 s** — el registrado en las constantes universales
  DbD (`CONSTANTES-UNIVERSALES-KILLER-DBD-2026-12-20`: vault de
  ventana del killer 1,7 s).
- Durante su vault el killer **no ataca** (ni toque ni embestida):
  está comprometido con el cruce, igual que el jugador con el
  suyo. Una vez empezado, el vault se completa.
- Esto **sustituye** la regla anterior de la `VaultWindow` («el
  Banco Central NO puede saltarla: debe rodear»): la ventaja del
  loop ya no es que el killer no pueda pasar, sino el **tiempo**
  — el jugador cruza en 0,5–1,5 s y el killer en 1,7 s — más el
  coste de resistencia del jugador como freno anti-loop.
- Disparo del vault del killer (implementación): en CHASE, si el
  objetivo de persecución (la última posición conocida — nunca
  conocimiento mágico) está al otro lado de una ventana y el
  killer está junto a ella (≤ 3,0 m y alineado con el vano), el
  killer ejecuta el vault en vez de rodear.

### 1.4 El killer NO brinca — *interpretación de trabajo, corregible*

- El killer no tiene brinco libre: su travesía es caminar, rodear
  o el vault de ventana de §1.3. El brinco queda como verbo solo
  del jugador. *(Interpretación de trabajo de Jarvis al ejecutar
  el dictado: Sr. Stone solo le dio al killer el vault; si quiere
  brinco para el killer, se añade.)*

---

## 2. La animación del vault del jugador, hacia DbD (regla A)

- Lo que DbD vende en el gesto: **apoyar las manos en el marco,
  impulsar el cuerpo y pasar las piernas por el vano**, con una
  fase clara de apoyo y una salida que absorbe la caída.
- La librería integrada (Quaternius Universal Animation Library,
  edición Standard-1.0, CC0) **no trae un clip de vault/climb/
  step-over**: su catálogo (46 clips verificados uno a uno) no
  contiene ninguno de cruzar marcos.
- Lo que se compone con lo disponible: el estado «Vault» del
  cuerpo visible pasa a ser una **secuencia de tres fases** con
  los clips de salto de la propia librería —
  **Jump_Start** (anticipación y apoyo, primer 35 %) →
  **Jump** (el paso por el vano, 35–80 %) →
  **Jump_Land** (absorción de la salida, último 20 %) —
  conducida por el progreso real del vault del controlador.
- **Límite honesto:** la composición reproduce el *ritmo* del
  gesto de DbD (apoyo → paso → salida) pero no el contacto exacto
  de las manos con el marco ni el paso de piernas de un clip
  dedicado. El gesto literal exige un clip externo de vault
  (ruta Mixamo, ya registrada como complemento de Paso 4) y queda
  pendiente de esa ruta; no se presenta como logrado aquí.

---

## 3. Agacharse = ALTERNAR (regla C)

- El botón de agacharse pasa de **MANTENER** a **ALTERNAR
  (toggle)** en los tres esquemas, con paridad total: **Ctrl** en
  teclado, **○ (botón 1)** en PlayStation, **B (botón 1)** en
  Xbox. Una pulsación agacha y el jugador **se queda agachado**
  al soltar; otra pulsación lo levanta.
- Esta dictación **manda sobre** la regla anterior (mantener,
  heredada del estudio DbD aprobado): el estudio sigue gobernando
  los números; el gesto de entrada es el que Sr. Stone acaba de
  dictar.
- Todo lo que lee el estado agachado sigue funcionando igual,
  porque el estado sigue siendo el mismo (`is_crouching`): la
  velocidad de agachado (1,1 m/s), el ruido bajo, la ocultación
  de 0,3, la entrada a conductos, el cruce silencioso de
  sensores de suelo, la imposibilidad de brincar agachado y el
  nivel «lento» del vault llegando agachado.
- Durante el vault, escondido o dentro de un conducto, la
  pulsación no se lee (el compromiso de esos estados ya regía):
  el alternado se aplica al recuperar el control, sin colas.

---

## 4. Dónde vive cada cosa

| Regla | Código |
|---|---|
| Brinco libre (ápex 1,22 m) | `scripts/player/player_controller.gd` (`JUMP_VELOCITY`) |
| Vault del jugador (tiempos 0,5/0,9/1,5 s, arco, compromiso) | `player_controller.gd` (`begin_vault`, `_advance_vault`) |
| Fases visuales del vault (Start/Jump/Land) | `scripts/player/quaternius_visual.gd` (estados `VaultStart`/`Vault`/`VaultLand` por progreso) |
| Vault del killer (1,7 s, sin ataque, disparo en CHASE) | `scripts/ai/central_bank.gd` (`KILLER_VAULT_DURATION`, `_try_begin_window_vault`) |
| Agacharse toggle | `player_controller.gd` (`_crouch_latched`) |
| Pruebas | `tools/test_vault_animado.gd` (fases), `tools/test_killer_vault.gd` (killer), `tools/test_controls_parity.gd` (toggle) |
