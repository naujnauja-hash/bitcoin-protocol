# PROPUESTA DE LA GUÍA ASESORA — «DECRYPTION SYSTEM» PARA LAS COMPUTADORAS

**Fecha de registro:** 2026-12-20
**Origen:** propuesta elaborada por la **guía asesora externa** de Sr. Stone (capturas de una conversación de ChatGPT), reenviada por él al chat principal el **2026-12-20 a las 11:07 AST**, tras revisar la estructura real del Bloque 001.
**Estado:** **BORRADOR DE LA GUÍA — NO es diseño aprobado, NO se integra al GDD.** Las decisiones que abre quedan **pendientes de Sr. Stone** (ver el contraste de Jarvis en `CONTRASTE-SISTEMA-DESCRIPCION-2026-12-20.md`).
**Capturas archivadas:** `referencias/propuesta-descripcion-2026-12-20/` (tipos de minijuegos, HUD, tipos de rompecabezas, pantalla de terminal, minijuego de teclado).

---

## 1. La propuesta en una frase

Convertir las computadoras de cada bloque en una **experiencia de infiltración criptográfica**: cada terminal es un desafío diferente, cada una entrega una **pista**, y la puerta final (la Esclusa) exige usar todas las pistas para **descifrar la contraseña maestra** — un rompecabezas final, no una simple apertura. La guía recomienda **mantener intacta la lógica de presión ya construida** y evolucionar la experiencia jugable y visual sobre ella.

## 2. Estructura del objetivo (por bloque)

- Objetivo: **penetrar el sistema y escapar**.
- N computadoras (nodos), cada una con su desafío; cada desafío resuelto entrega **una pista criptográfica**.
- **Puerta final — Esclusa:** descifrar la contraseña maestra con las pistas reunidas; activación y apertura **bajo presión**; escape.

## 3. Los cinco tipos de computadora

La guía insiste en que no sean cinco versiones del mismo minijuego: cada terminal con personalidad visual y mecánica distinta.

| # | Tipo | Mecánica | Recompensa |
|---|------|----------|------------|
| 01 | **Hash Alignment** | Manipular anillos criptográficos y alinear símbolos para reconstruir un hash válido | Pista 1 — una clave |
| 02 | **Network Reconstruction** | Conectar nodos y reconstruir una ruta de comunicación sin interrumpir el flujo | Pista 2 — el orden de los símbolos |
| 03 | **Code Reconstruction** | Ordenar fragmentos de código y reconstruir una secuencia criptográfica | Pista 3 — una secuencia |
| 04 | **Signal Decryption** | Ajustar frecuencias y sincronizar una señal para revelar información oculta | Pista 4 — una regla de sustitución |
| 05 | **Blockchain Validation** | Validar una cadena de bloques identificando la secuencia correcta de datos | Pista 5 — el último componente |

La gracia del diseño, según la guía: las pistas **no son cinco números sueltos** — son piezas de un rompecabezas mayor (una clave, un orden, una secuencia, una regla, un componente). En la Esclusa el jugador debe **entender cómo se relacionan** para descubrir la contraseña maestra. Dos niveles de habilidad: superar los desafíos individuales y relacionar sus resultados.

## 4. Lógica de presión que la propuesta conserva (la vigente)

| Sistema | Comportamiento |
|---|---|
| Computadoras | N nodos por bloque |
| Tiempo | 30 segundos por intento |
| Fallo | Explosión y alerta del bloque |
| Desconexión | Conserva el progreso |
| Reconexión | Reinicia el temporizador |
| Recompensa | Una pista por computadora |
| Puerta | Requiere todas las pistas |
| Escape | Fase de presión durante la apertura |

Mejora adicional que propone: **cada computadora guarda su estado independientemente** — completar tres y abandonar la zona no obliga a repetirlas.

## 5. Tres estados visuales por terminal

1. **Inactivo** — terminal esperando interacción.
2. **En proceso** — código activo, temperatura y alerta.
3. **Completado** — pista desbloqueada y datos transferidos.

## 6. Filosofía: «inteligencia bajo persecución»

La guía subraya que esto **no es un juego de rompecabezas con tranquilidad para pensar**: es survival horror, donde pensar correctamente puede significar sobrevivir. Filosofía propuesta para las computadoras de toda la campaña (la guía habla de «105 computadoras» = 21 bloques × 5; ver la corrección de conteo en el contraste):

- **Tres tensiones en equilibrio en cada computadora:** dificultad intelectual alta · presión constante del killer · tiempo de interacción variable según la complejidad.
- **Interrupción inteligente:** el jugador conecta, empieza a resolver, escucha pasos, desconecta, huye, se esconde, regresa y **continúa donde estaba**. El mundo **no se detiene** mientras descifra: el killer sigue patrullando, investigando sonidos, revisando escondites y aprendiendo patrones.
- **El killer reacciona por canales justos y perceptibles**, nunca apareciendo mágicamente frente al jugador por estar resolviendo un puzzle:
  - *Ruido* — detecta errores y explosiones.
  - *Tiempo de permanencia* — aumenta la probabilidad de investigar terminales activos.
  - *Repetición* — aprende qué computadoras visita frecuentemente el jugador.
  - *Comportamiento* — puede anticipar rutas y revisar escondites habituales.
  - *Interrupciones* — puede encontrar al jugador cuando intenta regresar a una computadora.
- **Duraciones orientativas por tipo de desafío** (objetivos iniciales de balance, no tiempos obligatorios; todo interrumpible):

| Experiencia | Tiempo orientativo | Presión |
|---|---|---|
| Reconocimiento de patrones | 20–40 s | Alta |
| Reconstrucción lógica | 40–70 s | Alta |
| Investigación digital | 45–90 s | Media-alta |
| Ingeniería mecánica | 30–60 s | Alta |
| Análisis de señales | 25–50 s | Alta |
| Desafíos de timing | 15–30 s | Muy alta |

- **Cuatro principios de diseño:**
  1. Ninguna computadora debe exigir que el jugador permanezca inmóvil demasiado tiempo.
  2. Ningún rompecabezas debe depender exclusivamente de la velocidad de reacción.
  3. Cada desafío debe poder entenderse mediante información visual y sonora, sin tutorial extenso.
  4. El jugador debe sentir que **toma un riesgo** al continuar, no que el juego lo castiga arbitrariamente.
- Distinción de la guía: **difícil no significa lento ni complicado por complicarlo** — un desafío puede ser intelectualmente exigente y resolverse rápido si el jugador comprende sus reglas.
- La meta emocional: que el jugador tenga **miedo de quedarse pensando demasiado tiempo**. Momentos buscados: «tengo que resolver esto, pero escuché algo detrás de mí» · «me falta una conexión y el killer está cerca» · «puedo escapar ahora o arriesgarme a terminar» · «ya sé cómo funciona este mecanismo, pero necesito encontrar el momento».

## 7. HUD minimalista (de las capturas)

La guía propone una interfaz sin indicadores innecesarios: objetivo actual (computadoras completadas), indicador de detección/sospecha, inventario (cargas EMP), estado físico del jugador, indicador de proximidad sonora del enemigo, temporizador de las computadoras y fragmentos del código de escape.

## 8. Decisiones que la guía deja abiertas (con su recomendación)

1. **¿Cómo funcionan las pistas?**
   - **A. Deducción criptográfica** — las pistas son información que el jugador interpreta para descubrir la contraseña.
   - **B. Combinación de códigos** — cada computadora entrega una parte y hay que unirlas en el orden correcto.
   - **C. Sistema híbrido** — algunas pistas entregan caracteres y otras explican cómo ordenarlos o transformarlos.
   - **La guía recomienda C.**
2. **¿Cómo se presentan las pistas?**
   - En documentos, pantallas y archivos del mundo.
   - En un inventario criptográfico de la interfaz.
   - **En ambos** — el mundo proporciona pistas y el inventario las organiza.
   - **La guía recomienda ambos.**

**Ambas decisiones son de Sr. Stone y quedan PENDIENTES.** Este documento no las resuelve ni integra la propuesta al diseño vigente.
