# Contraste — respuesta de la guía al GDD armonizado v1.1 (2026-12-20)

La guía leyó ya el GDD correcto y recomienda: controladores FSM con coyote/buffer,
Jolt (Godot 4.6+), Material Maker, LimboAI como arquitectura de IA, Beehave,
GDQuest Steering, plantillas de sigilo 3D, y construir a medida el sistema de
computadoras y el inventario de pistas. Clasificación contra el proyecto:

## Confirmado por tercera vez — ya es nuestro

- **Material Maker**: en la lista corta verificada del proyecto; será la
  herramienta de materiales de la Etapa 5. La guía ofrece además un pipeline
  concreto (hormigón inundado + señalética + bóveda) — se le pedirá cuando la
  Etapa 5 arranque.
- **El sistema de 5 computadoras y el inventario híbrido se construyen a medida**:
  la guía coincide con lo hecho (Sistema de Descripción propio; su paso 2 está en
  construcción). No hay librería que lo sustituya y no hace falta.

## Ya adoptado como refinamiento (del texto anterior de la guía)

- **Coyote time + jump buffering + control aéreo** sobre el brinco construido:
  en la cola de afinación. Las bases de controlador que cita (expressobits,
  Jeheno/Gtibo) son referencias de patrón; nuestro controlador es propio,
  construido y probado con los números aprobados — no se sustituye la base, se
  pule el verbo.

## Posición afinada — LimboAI

- La guía lo empuja como arquitectura de IA. Nuestro veredicto registrado
  (2026-12-19) se mantiene: **ADOPTAR DESPUÉS** — v1.3.1 fijada para Godot 4.3,
  con fricción frente a escenas construidas por código.
- El Banker NO se reescribe: su cerebro está construido, medido y probado.
- El punto natural de adopción queda fijado: **el cerebro del siguiente killer
  (The Watcher, bloque 004) y la capa profunda del Threat Director** — sistemas
  que aún no existen en código y donde los Behavior Trees + Blackboard de LimboAI
  pagan su costo de entrada. Beehave queda como alternativa en la misma
  evaluación; GDQuest Steering, como candidato si el pathing de persecución
  pidiera suavizado (hoy está medido y en banda).

## No aplicable

- **Plantillas de sigilo 3D** (DYSTOSTORM y similares): son bases para proyectos
  que empiezan de cero. Nuestra percepción unificada, propagación de sonido por
  zonas y anillos están construidos y graduados A LA ALTURA en la evaluación de
  nivel élite; una plantilla sería un paso atrás.

## El conflicto que se repite — C-1, decisión de Sr. Stone

- **Jolt Physics nativo pide Godot 4.6+; el proyecto está fijado en 4.3
  verificado.** Es la segunda recomendación de la guía que pasa por subir el
  motor. Recomendación de Jarvis: **no ahora** — cerrar el Bloque 001 sobre la
  base verificada y evaluar la subida como proyecto propio ENTRE bloques, cuando
  la suite pueda cazar regresiones bloque a bloque y la subida además desbloquee
  cosas reales (Jolt nativo, Cyclops 1.5.x, LimboAI reciente). La decisión es de
  Sr. Stone: aparcarla hasta el cierre del 001 o abrir la evaluación ya.
