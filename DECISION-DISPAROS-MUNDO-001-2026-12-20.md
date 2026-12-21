# DECISIÓN — DISPAROS AL MUNDO EN EL BLOQUE 001 (2026-12-20)

**Diseño dictado por Sr. Stone, 2026-12-20 19:49 AST.** Tres usos del
arma desde el Bloque 001, construidos SIN cambiar ninguna regla
establecida: la munición normal jamás afecta al Banco Central, los
drones siguen siendo del Watcher, las cámaras del 001 siguen siendo
visuales por la regla del killer, y sin blanco válido no se gasta
ningún cartucho — como manda el sistema de armas existente.

## 1. Disparar a las cámaras

Las cámaras de la cáscara (`ShellCamera`) son blanco válido de la
PEACEMAKER, con el mismo criterio de rango (12 m) y de selección de
blanco del sistema existente (FoundWeapon). Una cámara alcanzada
queda **destruida de forma permanente** en la partida: ojo apagado
y carcasa caída, sin emisión ni estados.

- En el Bloque 001 las cámaras son solo visuales (regla del killer:
  con el Banker no detectan): el valor aquí es el verbo y el estado
  del mundo — lo que el jugador rompe, roto queda.
- El sistema queda correcto para los tramos donde las cámaras SÍ
  detectan (THE WATCHER 004–006, THE TECHNOCRAT 010–012): una
  cámara funcional destruida deja de ver, de acumular exposición
  y de alertar, igual que si nunca hubiera estado.
- El disparo conserva su ruido extremo habitual: romper una cámara
  se oye en todo el bloque. Telemetría: `camera_destroyed`.

## 2. La bala dorada

**Un hallazgo único en el Bloque 001**: UNA bala dorada, escondida
como hallazgo de coste alto según la lógica de escondites del
proyecto — lejos de la ruta principal, con la señal única (destello
cálido de cerca, solo con línea de vista).

- **Escondite elegido**: la Tesorería (Zona K), en una caja fuerte
  menor contra el muro este, al fondo de la sala — el punto más
  alejado de la entrada dentro del dominio del Banquero, sobre su
  propia pierna de patrulla y bajo la cámara de la tesorería. El
  coste es exposición: cruzar el mapa, entrar en la sala del tesoro
  del killer y demorarse en su fondo.
- Al recogerla, el arsenal la guarda como **munición especial
  separada**: no se mezcla con los cartuchos normales ni ocupa la
  recámara. La rueda del arsenal la muestra cuando se tiene, y
  cargarla/descargarla sigue la **regla de la mano**: un botón
  activa lo que hay en mano; el cambio se hace en la rueda.
- **Efecto (interpretación de trabajo, registrada aquí)**: si el
  jugador dispara con la bala dorada cargada y el blanco es EL
  KILLER, el killer queda **CIEGO 7 SEGUNDOS**: su percepción
  VISUAL cae a cero durante ese tiempo — no ve al jugador aunque
  lo tenga enfrente — y **el oído y el resto de sentidos quedan
  intactos** (amenaza justa: el ruido sigue delatando). Si está en
  persecución, pierde el rastro visual como cuando deja de ver.
- La bala dorada es la **única excepción** a la exclusión del Banco
  como blanco, y **se gasta al dispararla**: si el disparo alcanza
  otro blanco válido (cámara, cadena, secuaz), produce ese efecto
  y también se gasta; si no hay ningún blanco válido, no se gasta,
  como el resto del sistema.
- Feedback: mensaje «EL BANCO ESTÁ CIEGO: 7 s» y telemetría
  `golden_blind` al cegar; `golden_bullet_collected` al recogerla.

## 3. Cadenas disparables

Puertas o gabinetes cerrados con una **cadena visible que actúa de
cerradura**: disparar a la cadena la rompe y abre el acceso de forma
permanente. La cadena es blanco válido con el mismo sistema de
rango y selección; romperla hace el ruido del disparo (sin ruido
extra) y queda en telemetría (`chain_broken`).

Dos colocaciones en el 001, con sentido de mundo:

| Cadena | Sitio | Contenido |
|---|---|---|
| Gabinete de suministros del Taller | Zona C, junto al banco del taller | 2 cartuchos de PEACEMAKER |
| Archivador encadenado | Zona J, sala del Ledger | 2 cartuchos de PEACEMAKER |

El contenido suma 4 cartuchos extra: exactamente el máximo que el
diseño de la Etapa 4 prevé para el bloque (≤4). El arma se paga a
sí misma: romper cada cadena cuesta un cartucho y devuelve dos.

## Lo que NO cambia

- La munición normal jamás afecta al Banco Central (la exclusión
  por grupo de FoundWeapon queda intacta; la dorada no pasa por
  ese camino).
- Sin blanco válido no se gasta cartucho ni bala dorada.
- Las reglas del EMP, el FLIPPER y la rueda de la mano no se tocan.
