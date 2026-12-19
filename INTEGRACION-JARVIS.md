# INTEGRACIÓN — instrucciones para Jarvis (T1–T3)

Código **escrito y probado** contra la copia de GitHub (411 archivos, Godot 4.3): suite completa en **verde, 168 aserciones**, de las cuales 39 son de esta entrega. La versión local de Jarvis es más nueva; si algún nombre difiere, adapte el nombre, no la lógica. Los fragmentos de abajo son de enganche y **no se probaron** contra el código nuevo: cada uno debe cerrarse con su propia prueba.

## 0. Instalar (2 minutos)

```bash
unzip paquete/bitcoin-protocol-bloque1-codigo.zip -d <raíz del repositorio>
sed -i 's/test_scene_18"/test_scene_18 test_scene_19"/' tools/run_tests.sh
bash tools/run_tests.sh      # debe seguir en verde
```

Archivos nuevos (no modifican nada existente):

| Archivo | Para qué |
|---|---|
| `scripts/systems/perception.gd` | Una sola función de visión para todos los enemigos |
| `scripts/systems/chase_blocker.gd` | Rack finito de bloqueo (equivalente del palé) |
| `scripts/systems/telemetry.gd` | Eventos del playtest + informe con alertas de ritmo |
| `tools/test_run_19.gd`, `tools/test_scene_19.tscn` | 39 pruebas, incluido el Banco real de `level_01` |

## T1. Percepción unificada

En la copia de GitHub solo `central_bank.gd` y `scout_drone.gd` trazan rayo contra la geometría; `sentence.gd`, `guardian_drone.gd`, `hunter_drone.gd` y `auditor.gd` no. En su versión nueva compruébelo con `grep -rn intersect_ray scripts`. Todo enemigo que «ve» debe pasar por aquí.

Reemplazo de `_can_see_player()` en `central_bank.gd` (mismo comportamiento, más cobertura del cuerpo):

```gdscript
func _can_see_player() -> bool:
	var view := view_distance * view_multiplier * room_view_multiplier
	var exclude: Array[RID] = [get_rid()]
	var r := Perception.check(
		get_world_3d().direct_space_state,
		global_position + Vector3.UP * 1.6,
		-global_transform.basis.z,
		_player, view, view_angle_degrees, exclude)
	return bool(r["visible"])
```

Diferencia a vigilar: ahora la distancia se mide desde los ojos y se prueban tres alturas del cuerpo (pies, pecho, cabeza; agachado, más bajas). Quien quiera detección gradual usa `r["exposure"]` (0..1) para subir `suspicion` en vez de detectar al instante.

Aceptación: ningún enemigo con visión calcula su propio rayo; prueba por tipo de enemigo con la matriz escondido/no × pared/no × cerca/lejos.

## T2. Telemetría

En `level_01.gd`, dentro de `_ready()` (después de fijar `_bank`):

```gdscript
	Telemetry.reset()
	Telemetry.record("level_start", {"level": 1})
	Telemetry.attach_bank(_bank)
```

Eventos sueltos (una línea en cada sitio que ya existe):

```gdscript
# al saltar la ventana (cerca de la línea 350):   Telemetry.record("vault", {"id": String(win.get("window_id"))})
# al usar una puerta (cerca de la línea 332):     Telemetry.record("door", {"id": String(door.get("door_id"))})
# en _enter_hiding(spot):                         Telemetry.record("hide_enter")
# en _on_node_completed(n):                       Telemetry.record("node_done", {"id": n.name})
# en _on_node_exploded(n):                        Telemetry.record("node_fail", {"id": n.name})
# donde el nivel se marca completado:             Telemetry.record("level_done")
```

Informe en pantalla y en archivo (tecla F10 y al completar):

```gdscript
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_F10:
		_show_message(Telemetry.report(), 8.0)
		print(Telemetry.report())
		print("Guardado en: ", Telemetry.save())
```

(Si el nivel ya define `_unhandled_input`, agregue el bloque dentro.) Aceptación: al terminar una partida existe `telemetry_last.json` y el informe lista primera persecución, persecuciones, capturas y alertas.

## T3. Bloqueos finitos (racks)

**1) Aturdir al Banco** — `central_bank.gd`:

```gdscript
var _stun_left := 0.0

func apply_stun(seconds: float) -> void:
	_stun_left = maxf(_stun_left, seconds)
	velocity = Vector3.ZERO
```

Al inicio de `_physics_process(delta)`, justo después de `_state_time += delta`:

```gdscript
	if _stun_left > 0.0:
		_stun_left -= delta
		velocity = Vector3.ZERO
		return
```

Un Banco aturdido no percibe ni captura. (Sin este método, `ChaseBlocker` usa un modo de respaldo que congela al enemigo; funciona, pero es tosco.)

**2) Colocar** 3–4 nodos `ChaseBlocker` en el Bloque 1 (script `scripts/systems/chase_blocker.gd`; se registran solos en el grupo `chase_blockers`). En la barrera de 3 m, gire el nodo para cruzar el pasillo. Regla de colocación (PROPUESTA): donde el Banco tenga un rodeo de **al menos 15 m**, a más de 20 m entre sí y no pegados a un escondite. Puntos de partida en `level_01` (verifique contra el mapa y la malla de navegación): `(-12, 0, -10)`, `(12, 0, -10)`, `(0, 0, 8)`.

**3) Usarlos** — en `level_01.gd`:

```gdscript
func _nearest_blocker() -> Node3D:
	for b in get_tree().get_nodes_in_group("chase_blockers"):
		if b.can_use(_player.global_position):
			return b
	return null
```

En `_try_interact()`, justo antes del bloque de la puerta de persecución (prioridad de huida):

```gdscript
	var blk := _nearest_blocker()
	if blk != null:
		if blk.try_drop(_player, get_tree().get_nodes_in_group("central_bank")):
			Telemetry.record("blocker_drop", {"id": blk.blocker_id})
			_show_message("Derribaste el rack. El Banco tendrá que romperlo.", 2.5)
		return
```

En `_ready()`, para que haga ruido real:

```gdscript
	for b in get_tree().get_nodes_in_group("chase_blockers"):
		b.made_noise.connect(func(pos: Vector3, l: float) -> void: _emit_noise("blocker", pos, l))
```

El aviso de pantalla va junto al de la ventana (cerca de la línea 824) usando `blk.get_prompt()`.

Aceptación: se derriba una vez, el Banco pierde ~3 s rompiéndolo, queda aturdido 1,5 s si estaba pegado, el rack hace ruido, y la telemetría cuenta el uso.

## Orden de las tareas y criterio de cierre

T1 → T2 → T3 → T4 (señal de proximidad) → T5 (ajuste con el informe) → T6 (guion de ritmo). Cada una con su prueba y la suite en verde antes de pasar a la siguiente. Detalle y criterios en `PLAN-BLOQUE-1-HOY.md`.
