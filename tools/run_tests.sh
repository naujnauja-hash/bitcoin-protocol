#!/bin/bash
# Suite oficial de pruebas de BITCOIN PROTOCOL (Fase 1.5, Tarea 2).
# Corre las 18 escenas de prueba headless con el Godot del proyecto.
# Una escena FALLA si: su proceso devuelve exit != 0, aparece
# "SCRIPT ERROR" en su salida, o aparece alguna línea "FAIL "
# de TestAssert. Al final imprime una tabla por escena y este
# script devuelve exit 1 si cualquier escena falla.
#
# Ruido conocido que NO hace fallar la suite (y solo ese):
#  - 'Parameter "m" is null' del renderer dummy headless al liberar
#    escenas con mallas (no es un error del juego con renderer real).
#    No contiene "SCRIPT ERROR" ni "FAIL ", así que queda ignorado
#    por las reglas de fallo de arriba.
# Tarea 5 (paso 5): la excepción del error de NavigationServer
# "before first map synchronization" queda RETIRADA — el paso 4 lo
# corrigió (espera de la primera sincronización en el Banco Central)
# y desde ahora ese error hace FALLAR la suite (conteo NAVERR).
set -u
cd "$(dirname "$0")/.."
GODOT="./tools/godot-4.3/Godot_v4.3-stable_linux.x86_64"
# Importar primero: registra las clases globales (class_name, p. ej.
# TestAssert) en .godot/; sin esto, en un clon limpio las escenas de
# prueba no parsean. Si la importación falla, la suite falla.
IMPORT_LOG="$(mktemp)"
if ! timeout 120 "$GODOT" --headless --path . --import > "$IMPORT_LOG" 2>&1 || grep -q "SCRIPT ERROR" "$IMPORT_LOG"; then
	echo "SUITE: FALLO en la importación del proyecto"
	cat "$IMPORT_LOG"
	rm -f "$IMPORT_LOG"
	exit 1
fi
rm -f "$IMPORT_LOG"
SCENES="test_scene test_scene_02 test_scene_03 test_scene_04 test_scene_05 test_scene_06 test_scene_07 test_scene_08 test_scene_09 test_scene_10 test_scene_11 test_scene_12 test_scene_13 test_scene_14 test_scene_15 test_scene_16 test_scene_17 test_scene_18"
OUT_DIR="$(mktemp -d)"
TOTAL_FAIL=0
TOTAL_ASSERT=0
printf "%-16s %10s %7s %8s %s\n" "ESCENA" "ASERCIONES" "FALLOS" "TIEMPO" "RESULTADO"
for s in $SCENES; do
	START=$(date +%s)
	timeout 120 "$GODOT" --headless --path . "res://tools/$s.tscn" > "$OUT_DIR/$s.log" 2>&1
	CODE=$?
	END=$(date +%s)
	ELAPSED=$((END - START))
	PASSES=$(grep -c "^PASS " "$OUT_DIR/$s.log" || true)
	FAILS=$(grep -c "^FAIL " "$OUT_DIR/$s.log" || true)
	SCRIPTERR=$(grep -c "SCRIPT ERROR" "$OUT_DIR/$s.log" || true)
	NAVERR=$(grep -c "before first map synchronization" "$OUT_DIR/$s.log" || true)
	RESULT="OK"
	if [ "$CODE" -ne 0 ] || [ "$FAILS" -ne 0 ] || [ "$SCRIPTERR" -ne 0 ] || [ "$NAVERR" -ne 0 ]; then
		RESULT="FALLA (exit=$CODE fail=$FAILS script_error=$SCRIPTERR nav_error=$NAVERR)"
		TOTAL_FAIL=1
		# Conservar el registro de la escena que falló para revisarlo.
		cp "$OUT_DIR/$s.log" "/tmp/run_tests-$s.log"
		echo "  registro de la falla: /tmp/run_tests-$s.log"
	fi
	TOTAL_ASSERT=$((TOTAL_ASSERT + PASSES + FAILS))
	printf "%-16s %10s %7s %7ss %s\n" "$s" "$((PASSES + FAILS))" "$FAILS" "$ELAPSED" "$RESULT"
done
echo "TOTAL: $TOTAL_ASSERT aserciones en 18 escenas"
rm -rf "$OUT_DIR"
# Huella dorada (Fase 1.5, Tarea 4 Fase B, paso 0 — Condición 2):
# tras migrar un nivel, su huella debe salir IDÉNTICA a la guardada
# en tools/golden/ (única diferencia permitida: la cadena de versión
# del HUD, que la comparación de test_golden.gd normaliza).
GOLD_LOG="$(mktemp)"
GOLD_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_golden.tscn" -- --golden=check > "$GOLD_LOG" 2>&1
GOLD_CODE=$?
GOLD_END=$(date +%s)
GOLD_FAILS=$(grep -c "^GOLDEN FAIL" "$GOLD_LOG" || true)
GOLD_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$GOLD_LOG" || true)
if [ "$GOLD_CODE" -ne 0 ] || [ "$GOLD_FAILS" -ne 0 ] || [ "$GOLD_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_golden" "-" "$GOLD_FAILS" "$((GOLD_END - GOLD_START))" "FALLA (exit=$GOLD_CODE fail=$GOLD_FAILS script_error=$GOLD_SCRIPTERR)"
	cp "$GOLD_LOG" "/tmp/run_tests-golden.log"
	echo "  registro de la falla: /tmp/run_tests-golden.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_golden" "18" "0" "$((GOLD_END - GOLD_START))" "OK"
fi
rm -f "$GOLD_LOG"
# Prueba de prioridad en ejecución (Tarea 4, decisión A+ paso c
# y ampliación ordenada el 2026-12-18 al aprobar el lote 007–012):
# en 002/003/006/007/008/009/010 la estación del Arsenal gana a
# su control propio cuando ambos están en radio, y el control se
# usa cuando está solo; en 009 la GHOST gana al control de la
# cámara (orden interno); en 011/012 la PEACEMAKER (after_pickups)
# pierde contra un pickup del Arsenal y gana a la estación, y sus
# controles mid siguen el mismo patrón que el resto; en el lote
# final, el 013 suma su PEACEMAKER (after_pickups) y su control
# de deshielo (mid, con la oleada avanzada a sector congelado),
# y el 016 suma su PEACEMAKER (after_pickups) y su control de
# caldera (mid, con el calor fijado en 50 para que ventile).
# La prueba se validó contra el código original (worktree en el
# tag v0.30: 75/75) antes de correr en la rama de migración
# (75/75).
PRI_LOG="$(mktemp)"
PRI_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_priority.tscn" > "$PRI_LOG" 2>&1
PRI_CODE=$?
PRI_END=$(date +%s)
PRI_PASSES=$(grep -c "^PASS " "$PRI_LOG" || true)
PRI_FAILS=$(grep -c "^FAIL " "$PRI_LOG" || true)
PRI_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$PRI_LOG" || true)
if [ "$PRI_CODE" -ne 0 ] || [ "$PRI_FAILS" -ne 0 ] || [ "$PRI_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_priority" "$((PRI_PASSES + PRI_FAILS))" "$PRI_FAILS" "$((PRI_END - PRI_START))" "FALLA (exit=$PRI_CODE fail=$PRI_FAILS script_error=$PRI_SCRIPTERR)"
	cp "$PRI_LOG" "/tmp/run_tests-priority.log"
	echo "  registro de la falla: /tmp/run_tests-priority.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_priority" "$PRI_PASSES" "0" "$((PRI_END - PRI_START))" "OK"
fi
rm -f "$PRI_LOG"
# Prueba de rodeo de navegación (Tarea 5, paso 6): en 001, 005 y 014
# la ruta entre dos puntos separados por la columnata norte debe
# RODEAR el pilar de x=0 cruzando solo por los vanos (puertas ±4,
# vanos abiertos ±12, ventanas ±20). Con la rejilla plana antigua
# esta prueba fallaba (la ruta cruzaba por el pilar).
NAV_LOG="$(mktemp)"
NAV_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_nav_detour.tscn" > "$NAV_LOG" 2>&1
NAV_CODE=$?
NAV_END=$(date +%s)
NAV_PASSES=$(grep -c "^PASS " "$NAV_LOG" || true)
NAV_FAILS=$(grep -c "^FAIL " "$NAV_LOG" || true)
NAV_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$NAV_LOG" || true)
NAV_NAVERR=$(grep -c "before first map synchronization" "$NAV_LOG" || true)
if [ "$NAV_CODE" -ne 0 ] || [ "$NAV_FAILS" -ne 0 ] || [ "$NAV_SCRIPTERR" -ne 0 ] || [ "$NAV_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_nav_detour" "$((NAV_PASSES + NAV_FAILS))" "$NAV_FAILS" "$((NAV_END - NAV_START))" "FALLA (exit=$NAV_CODE fail=$NAV_FAILS script_error=$NAV_SCRIPTERR nav_error=$NAV_NAVERR)"
	cp "$NAV_LOG" "/tmp/run_tests-nav_detour.log"
	echo "  registro de la falla: /tmp/run_tests-nav_detour.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_nav_detour" "$NAV_PASSES" "0" "$((NAV_END - NAV_START))" "OK"
fi
rm -f "$NAV_LOG"
# Pruebas de los fallos jugables 2026-12-19 (reportados por
# Sr. Stone): paredes sólidas (pared norte de 001, compuertas de
# 002, bóveda de 003 y esclusa de 006) y escondido = no visible
# para el Banco ni los drones, con oclusión real por pared.
for fs in test_fallos_01 test_fallos_02 test_fallos_03; do
	F_LOG="$(mktemp)"
	F_START=$(date +%s)
	timeout 120 "$GODOT" --headless --path . "res://tools/$fs.tscn" > "$F_LOG" 2>&1
	F_CODE=$?
	F_END=$(date +%s)
	F_PASSES=$(grep -c "^PASS " "$F_LOG" || true)
	F_FAILS=$(grep -c "^FAIL " "$F_LOG" || true)
	F_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$F_LOG" || true)
	F_NAVERR=$(grep -c "before first map synchronization" "$F_LOG" || true)
	if [ "$F_CODE" -ne 0 ] || [ "$F_FAILS" -ne 0 ] || [ "$F_SCRIPTERR" -ne 0 ] || [ "$F_NAVERR" -ne 0 ]; then
		printf "%-16s %10s %7s %7ss %s\n" "$fs" "$((F_PASSES + F_FAILS))" "$F_FAILS" "$((F_END - F_START))" "FALLA (exit=$F_CODE fail=$F_FAILS script_error=$F_SCRIPTERR nav_error=$F_NAVERR)"
		cp "$F_LOG" "/tmp/run_tests-$fs.log"
		echo "  registro de la falla: /tmp/run_tests-$fs.log"
		TOTAL_FAIL=1
	else
		printf "%-16s %10s %7s %7ss %s\n" "$fs" "$F_PASSES" "0" "$((F_END - F_START))" "OK"
	fi
	rm -f "$F_LOG"
done
# Prueba de pared de drones (Tarea 6, migración Scout): el dron del
# 001, lanzado contra el pilar de la columnata, ya no lo atraviesa
# (cuerpo CharacterBody3D flotante, capa 4); el Hunter del 004
# hereda el cuerpo y el dron incapacitado deja de bloquear.
DRONE_LOG="$(mktemp)"
DRONE_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_drone_wall.tscn" > "$DRONE_LOG" 2>&1
DRONE_CODE=$?
DRONE_END=$(date +%s)
DRONE_PASSES=$(grep -c "^PASS " "$DRONE_LOG" || true)
DRONE_FAILS=$(grep -c "^FAIL " "$DRONE_LOG" || true)
DRONE_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$DRONE_LOG" || true)
DRONE_NAVERR=$(grep -c "before first map synchronization" "$DRONE_LOG" || true)
if [ "$DRONE_CODE" -ne 0 ] || [ "$DRONE_FAILS" -ne 0 ] || [ "$DRONE_SCRIPTERR" -ne 0 ] || [ "$DRONE_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_drone_wall" "$((DRONE_PASSES + DRONE_FAILS))" "$DRONE_FAILS" "$((DRONE_END - DRONE_START))" "FALLA (exit=$DRONE_CODE fail=$DRONE_FAILS script_error=$DRONE_SCRIPTERR nav_error=$DRONE_NAVERR)"
	cp "$DRONE_LOG" "/tmp/run_tests-drone_wall.log"
	echo "  registro de la falla: /tmp/run_tests-drone_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_drone_wall" "$DRONE_PASSES" "0" "$((DRONE_END - DRONE_START))" "OK"
fi
rm -f "$DRONE_LOG"
# Prueba de rodeo del Auditor (Tarea 6, migración Auditor): el
# Auditor del 008, con objetivo al otro lado del pilar de la
# columnata, lo rodea por la ruta de navegación y llega; el
# cuerpo incapacitado deja de bloquear.
AUD_LOG="$(mktemp)"
AUD_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_auditor_wall.tscn" > "$AUD_LOG" 2>&1
AUD_CODE=$?
AUD_END=$(date +%s)
AUD_PASSES=$(grep -c "^PASS " "$AUD_LOG" || true)
AUD_FAILS=$(grep -c "^FAIL " "$AUD_LOG" || true)
AUD_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$AUD_LOG" || true)
AUD_NAVERR=$(grep -c "before first map synchronization" "$AUD_LOG" || true)
if [ "$AUD_CODE" -ne 0 ] || [ "$AUD_FAILS" -ne 0 ] || [ "$AUD_SCRIPTERR" -ne 0 ] || [ "$AUD_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_auditor_wall" "$((AUD_PASSES + AUD_FAILS))" "$AUD_FAILS" "$((AUD_END - AUD_START))" "FALLA (exit=$AUD_CODE fail=$AUD_FAILS script_error=$AUD_SCRIPTERR nav_error=$AUD_NAVERR)"
	cp "$AUD_LOG" "/tmp/run_tests-auditor_wall.log"
	echo "  registro de la falla: /tmp/run_tests-auditor_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_auditor_wall" "$AUD_PASSES" "0" "$((AUD_END - AUD_START))" "OK"
fi
rm -f "$AUD_LOG"
# Prueba de rodeo de Sentence (Tarea 6, migración Sentence): el
# Sentence del 018, con punto de patrulla al otro lado del pilar
# de la columnata, lo rodea por la ruta de navegación y llega;
# el cuerpo incapacitado deja de bloquear.
SEN_LOG="$(mktemp)"
SEN_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_sentence_wall.tscn" > "$SEN_LOG" 2>&1
SEN_CODE=$?
SEN_END=$(date +%s)
SEN_PASSES=$(grep -c "^PASS " "$SEN_LOG" || true)
SEN_FAILS=$(grep -c "^FAIL " "$SEN_LOG" || true)
SEN_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$SEN_LOG" || true)
SEN_NAVERR=$(grep -c "before first map synchronization" "$SEN_LOG" || true)
if [ "$SEN_CODE" -ne 0 ] || [ "$SEN_FAILS" -ne 0 ] || [ "$SEN_SCRIPTERR" -ne 0 ] || [ "$SEN_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_sentence_wall" "$((SEN_PASSES + SEN_FAILS))" "$SEN_FAILS" "$((SEN_END - SEN_START))" "FALLA (exit=$SEN_CODE fail=$SEN_FAILS script_error=$SEN_SCRIPTERR nav_error=$SEN_NAVERR)"
	cp "$SEN_LOG" "/tmp/run_tests-sentence_wall.log"
	echo "  registro de la falla: /tmp/run_tests-sentence_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_sentence_wall" "$SEN_PASSES" "0" "$((SEN_END - SEN_START))" "OK"
fi
rm -f "$SEN_LOG"
# Prueba de rodeo del Bank Boss (Tarea 6, migración Bank Boss): el
# Bank Boss del 003, con punto de patrulla al otro lado del pilar
# de la columnata, lo rodea por la ruta de navegación y llega;
# el cuerpo derrotado deja de bloquear.
BB_LOG="$(mktemp)"
BB_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_bank_boss_wall.tscn" > "$BB_LOG" 2>&1
BB_CODE=$?
BB_END=$(date +%s)
BB_PASSES=$(grep -c "^PASS " "$BB_LOG" || true)
BB_FAILS=$(grep -c "^FAIL " "$BB_LOG" || true)
BB_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$BB_LOG" || true)
BB_NAVERR=$(grep -c "before first map synchronization" "$BB_LOG" || true)
if [ "$BB_CODE" -ne 0 ] || [ "$BB_FAILS" -ne 0 ] || [ "$BB_SCRIPTERR" -ne 0 ] || [ "$BB_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_bank_boss_wall" "$((BB_PASSES + BB_FAILS))" "$BB_FAILS" "$((BB_END - BB_START))" "FALLA (exit=$BB_CODE fail=$BB_FAILS script_error=$BB_SCRIPTERR nav_error=$BB_NAVERR)"
	cp "$BB_LOG" "/tmp/run_tests-bank_boss_wall.log"
	echo "  registro de la falla: /tmp/run_tests-bank_boss_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_bank_boss_wall" "$BB_PASSES" "0" "$((BB_END - BB_START))" "OK"
fi
rm -f "$BB_LOG"
# Prueba de rodeo del Broadcaster (Tarea 6, migración Broadcaster):
# el Broadcaster del 006, con punto de patrulla al otro lado del
# pilar de la columnata, lo rodea por la ruta de navegación y
# llega; el cuerpo derrotado deja de bloquear.
BC_LOG="$(mktemp)"
BC_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_broadcaster_wall.tscn" > "$BC_LOG" 2>&1
BC_CODE=$?
BC_END=$(date +%s)
BC_PASSES=$(grep -c "^PASS " "$BC_LOG" || true)
BC_FAILS=$(grep -c "^FAIL " "$BC_LOG" || true)
BC_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$BC_LOG" || true)
BC_NAVERR=$(grep -c "before first map synchronization" "$BC_LOG" || true)
if [ "$BC_CODE" -ne 0 ] || [ "$BC_FAILS" -ne 0 ] || [ "$BC_SCRIPTERR" -ne 0 ] || [ "$BC_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_broadcaster_wall" "$((BC_PASSES + BC_FAILS))" "$BC_FAILS" "$((BC_END - BC_START))" "FALLA (exit=$BC_CODE fail=$BC_FAILS script_error=$BC_SCRIPTERR nav_error=$BC_NAVERR)"
	cp "$BC_LOG" "/tmp/run_tests-broadcaster_wall.log"
	echo "  registro de la falla: /tmp/run_tests-broadcaster_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_broadcaster_wall" "$BC_PASSES" "0" "$((BC_END - BC_START))" "OK"
fi
rm -f "$BC_LOG"
# Prueba de rodeo del jefe del 009 (Tarea 6; identidad vigente:
# THE PRESIDENT, encuentros 007–009 de LOS 7 — el código aún lo
# nombra OilKing hasta el renombrado INC-1): con punto de
# patrulla al otro lado del pilar de la columnata, lo rodea por
# la ruta de navegación y llega; el cuerpo derrotado deja de
# bloquear.
OK_LOG="$(mktemp)"
OK_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_oil_king_wall.tscn" > "$OK_LOG" 2>&1
OK_CODE=$?
OK_END=$(date +%s)
OK_PASSES=$(grep -c "^PASS " "$OK_LOG" || true)
OK_FAILS=$(grep -c "^FAIL " "$OK_LOG" || true)
OK_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$OK_LOG" || true)
OK_NAVERR=$(grep -c "before first map synchronization" "$OK_LOG" || true)
if [ "$OK_CODE" -ne 0 ] || [ "$OK_FAILS" -ne 0 ] || [ "$OK_SCRIPTERR" -ne 0 ] || [ "$OK_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_oil_king_wall" "$((OK_PASSES + OK_FAILS))" "$OK_FAILS" "$((OK_END - OK_START))" "FALLA (exit=$OK_CODE fail=$OK_FAILS script_error=$OK_SCRIPTERR nav_error=$OK_NAVERR)"
	cp "$OK_LOG" "/tmp/run_tests-oil_king_wall.log"
	echo "  registro de la falla: /tmp/run_tests-oil_king_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_oil_king_wall" "$OK_PASSES" "0" "$((OK_END - OK_START))" "OK"
fi
rm -f "$OK_LOG"
# Prueba de rodeo del jefe del 012 (Tarea 6; identidad vigente:
# THE TECHNOCRAT, encuentros 010–012 de LOS 7 — el código aún lo
# nombra ArmsBroker hasta el renombrado INC-1): con punto de
# patrulla al otro lado del pilar de la columnata, lo rodea por
# la ruta de navegación y llega; el cuerpo derrotado deja de
# bloquear.
AB_LOG="$(mktemp)"
AB_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_arms_broker_wall.tscn" > "$AB_LOG" 2>&1
AB_CODE=$?
AB_END=$(date +%s)
AB_PASSES=$(grep -c "^PASS " "$AB_LOG" || true)
AB_FAILS=$(grep -c "^FAIL " "$AB_LOG" || true)
AB_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$AB_LOG" || true)
AB_NAVERR=$(grep -c "before first map synchronization" "$AB_LOG" || true)
if [ "$AB_CODE" -ne 0 ] || [ "$AB_FAILS" -ne 0 ] || [ "$AB_SCRIPTERR" -ne 0 ] || [ "$AB_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_arms_broker_wall" "$((AB_PASSES + AB_FAILS))" "$AB_FAILS" "$((AB_END - AB_START))" "FALLA (exit=$AB_CODE fail=$AB_FAILS script_error=$AB_SCRIPTERR nav_error=$AB_NAVERR)"
	cp "$AB_LOG" "/tmp/run_tests-arms_broker_wall.log"
	echo "  registro de la falla: /tmp/run_tests-arms_broker_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_arms_broker_wall" "$AB_PASSES" "0" "$((AB_END - AB_START))" "OK"
fi
rm -f "$AB_LOG"
# Prueba de rodeo del jefe del 015 (Tarea 6; identidad vigente:
# THE MASON, encuentros 013–015 de LOS 7 — el código aún lo
# nombra HarvestLord hasta el renombrado INC-1): su nivel lo
# dirige cada frame desde el sistema del libro, así que la
# prueba lo envía tras el pilar con una entrada falsa legible
# (el señuelo del propio juego); rodea el pilar por la ruta de
# navegación y llega; el cuerpo derrotado deja de bloquear.
HL_LOG="$(mktemp)"
HL_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_harvest_lord_wall.tscn" > "$HL_LOG" 2>&1
HL_CODE=$?
HL_END=$(date +%s)
HL_PASSES=$(grep -c "^PASS " "$HL_LOG" || true)
HL_FAILS=$(grep -c "^FAIL " "$HL_LOG" || true)
HL_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$HL_LOG" || true)
HL_NAVERR=$(grep -c "before first map synchronization" "$HL_LOG" || true)
if [ "$HL_CODE" -ne 0 ] || [ "$HL_FAILS" -ne 0 ] || [ "$HL_SCRIPTERR" -ne 0 ] || [ "$HL_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_harvest_lord_wall" "$((HL_PASSES + HL_FAILS))" "$HL_FAILS" "$((HL_END - HL_START))" "FALLA (exit=$HL_CODE fail=$HL_FAILS script_error=$HL_SCRIPTERR nav_error=$HL_NAVERR)"
	cp "$HL_LOG" "/tmp/run_tests-harvest_lord_wall.log"
	echo "  registro de la falla: /tmp/run_tests-harvest_lord_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_harvest_lord_wall" "$HL_PASSES" "0" "$((HL_END - HL_START))" "OK"
fi
rm -f "$HL_LOG"
# Pruebas de rodeo de los dos jefes del 018 (Tarea 6; identidad
# vigente del capítulo 016–018: THE FAMILY, de LOS 7 — el código
# aún los nombra Technocrat y President hasta el renombrado
# INC-1): cada uno, con punto de patrulla al otro lado del pilar
# de la columnata, lo rodea por la ruta de navegación y llega;
# el cuerpo derrotado deja de bloquear. El segundo cuerpo se
# activa con su enter_chamber(), como hace el nivel al caer el
# primero.
TC_LOG="$(mktemp)"
TC_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_technocrat_wall.tscn" > "$TC_LOG" 2>&1
TC_CODE=$?
TC_END=$(date +%s)
TC_PASSES=$(grep -c "^PASS " "$TC_LOG" || true)
TC_FAILS=$(grep -c "^FAIL " "$TC_LOG" || true)
TC_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$TC_LOG" || true)
TC_NAVERR=$(grep -c "before first map synchronization" "$TC_LOG" || true)
if [ "$TC_CODE" -ne 0 ] || [ "$TC_FAILS" -ne 0 ] || [ "$TC_SCRIPTERR" -ne 0 ] || [ "$TC_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_technocrat_wall" "$((TC_PASSES + TC_FAILS))" "$TC_FAILS" "$((TC_END - TC_START))" "FALLA (exit=$TC_CODE fail=$TC_FAILS script_error=$TC_SCRIPTERR nav_error=$TC_NAVERR)"
	cp "$TC_LOG" "/tmp/run_tests-technocrat_wall.log"
	echo "  registro de la falla: /tmp/run_tests-technocrat_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_technocrat_wall" "$TC_PASSES" "0" "$((TC_END - TC_START))" "OK"
fi
rm -f "$TC_LOG"
PR_LOG="$(mktemp)"
PR_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_president_wall.tscn" > "$PR_LOG" 2>&1
PR_CODE=$?
PR_END=$(date +%s)
PR_PASSES=$(grep -c "^PASS " "$PR_LOG" || true)
PR_FAILS=$(grep -c "^FAIL " "$PR_LOG" || true)
PR_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$PR_LOG" || true)
PR_NAVERR=$(grep -c "before first map synchronization" "$PR_LOG" || true)
if [ "$PR_CODE" -ne 0 ] || [ "$PR_FAILS" -ne 0 ] || [ "$PR_SCRIPTERR" -ne 0 ] || [ "$PR_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_president_wall" "$((PR_PASSES + PR_FAILS))" "$PR_FAILS" "$((PR_END - PR_START))" "FALLA (exit=$PR_CODE fail=$PR_FAILS script_error=$PR_SCRIPTERR nav_error=$PR_NAVERR)"
	cp "$PR_LOG" "/tmp/run_tests-president_wall.log"
	echo "  registro de la falla: /tmp/run_tests-president_wall.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_president_wall" "$PR_PASSES" "0" "$((PR_END - PR_START))" "OK"
fi
rm -f "$PR_LOG"
# Caminabilidad de la Zona H (Etapa 1 del Bloque 001): spawn del
# muelle, recepción de Miss Bunny, malla estándar sin Cyclops,
# caminatas con cuerpo de prueba y navmesh muelle->Nodo F.
ZH_LOG="$(mktemp)"
ZH_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_h.tscn" > "$ZH_LOG" 2>&1
ZH_CODE=$?
ZH_END=$(date +%s)
ZH_PASSES=$(grep -c "^PASS " "$ZH_LOG" || true)
ZH_FAILS=$(grep -c "^FAIL " "$ZH_LOG" || true)
ZH_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZH_LOG" || true)
if [ "$ZH_CODE" -ne 0 ] || [ "$ZH_FAILS" -ne 0 ] || [ "$ZH_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_h" "$((ZH_PASSES + ZH_FAILS))" "$ZH_FAILS" "$((ZH_END - ZH_START))" "FALLA (exit=$ZH_CODE fail=$ZH_FAILS script_error=$ZH_SCRIPTERR)"
	cp "$ZH_LOG" "/tmp/run_tests-zone_h.log"
	echo "  registro de la falla: /tmp/run_tests-zone_h.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_h" "$ZH_PASSES" "0" "$((ZH_END - ZH_START))" "OK"
fi
rm -f "$ZH_LOG"
# Vestido de la Zona A (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cero cuerpos físicos nuevos, lámina de
# agua, zona de sonido intacta y el corredor caminable de boca a salón.
ZA_LOG="$(mktemp)"
ZA_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_a.tscn" > "$ZA_LOG" 2>&1
ZA_CODE=$?
ZA_END=$(date +%s)
ZA_PASSES=$(grep -c "^PASS " "$ZA_LOG" || true)
ZA_FAILS=$(grep -c "^FAIL " "$ZA_LOG" || true)
ZA_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZA_LOG" || true)
if [ "$ZA_CODE" -ne 0 ] || [ "$ZA_FAILS" -ne 0 ] || [ "$ZA_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_a" "$((ZA_PASSES + ZA_FAILS))" "$ZA_FAILS" "$((ZA_END - ZA_START))" "FALLA (exit=$ZA_CODE fail=$ZA_FAILS script_error=$ZA_SCRIPTERR)"
	cp "$ZA_LOG" "/tmp/run_tests-zone_a.log"
	echo "  registro de la falla: /tmp/run_tests-zone_a.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_a" "$ZA_PASSES" "0" "$((ZA_END - ZA_START))" "OK"
fi
rm -f "$ZA_LOG"
# Vestido de la Zona B (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cero cuerpos físicos nuevos, placa del pasillo frío,
# zona de sonido intacta y la sala caminable de la columnata al NodeB.
ZB_LOG="$(mktemp)"
ZB_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_b.tscn" > "$ZB_LOG" 2>&1
ZB_CODE=$?
ZB_END=$(date +%s)
ZB_PASSES=$(grep -c "^PASS " "$ZB_LOG" || true)
ZB_FAILS=$(grep -c "^FAIL " "$ZB_LOG" || true)
ZB_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZB_LOG" || true)
if [ "$ZB_CODE" -ne 0 ] || [ "$ZB_FAILS" -ne 0 ] || [ "$ZB_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_b" "$((ZB_PASSES + ZB_FAILS))" "$ZB_FAILS" "$((ZB_END - ZB_START))" "FALLA (exit=$ZB_CODE fail=$ZB_FAILS script_error=$ZB_SCRIPTERR)"
	cp "$ZB_LOG" "/tmp/run_tests-zone_b.log"
	echo "  registro de la falla: /tmp/run_tests-zone_b.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_b" "$ZB_PASSES" "0" "$((ZB_END - ZB_START))" "OK"
fi
rm -f "$ZB_LOG"
# Vestido de la Zona C (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cero cuerpos físicos nuevos, placa del
# taller, zona de sonido intacta y el pasillo caminable del salón a
# la zona oscura, con el muro oeste deteniendo al cuerpo en su cara.
ZC_LOG="$(mktemp)"
ZC_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_c.tscn" > "$ZC_LOG" 2>&1
ZC_CODE=$?
ZC_END=$(date +%s)
ZC_PASSES=$(grep -c "^PASS " "$ZC_LOG" || true)
ZC_FAILS=$(grep -c "^FAIL " "$ZC_LOG" || true)
ZC_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZC_LOG" || true)
if [ "$ZC_CODE" -ne 0 ] || [ "$ZC_FAILS" -ne 0 ] || [ "$ZC_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_c" "$((ZC_PASSES + ZC_FAILS))" "$ZC_FAILS" "$((ZC_END - ZC_START))" "FALLA (exit=$ZC_CODE fail=$ZC_FAILS script_error=$ZC_SCRIPTERR)"
	cp "$ZC_LOG" "/tmp/run_tests-zone_c.log"
	echo "  registro de la falla: /tmp/run_tests-zone_c.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_c" "$ZC_PASSES" "0" "$((ZC_END - ZC_START))" "OK"
fi
rm -f "$ZC_LOG"
# Vestido de la Zona D (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cero cuerpos físicos nuevos, placa del
# pasillo de red, zona de sonido intacta y la sala caminable de la
# columnata al NodeD, con el muro este deteniendo al cuerpo en su cara.
ZD_LOG="$(mktemp)"
ZD_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_d.tscn" > "$ZD_LOG" 2>&1
ZD_CODE=$?
ZD_END=$(date +%s)
ZD_PASSES=$(grep -c "^PASS " "$ZD_LOG" || true)
ZD_FAILS=$(grep -c "^FAIL " "$ZD_LOG" || true)
ZD_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZD_LOG" || true)
if [ "$ZD_CODE" -ne 0 ] || [ "$ZD_FAILS" -ne 0 ] || [ "$ZD_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_d" "$((ZD_PASSES + ZD_FAILS))" "$ZD_FAILS" "$((ZD_END - ZD_START))" "FALLA (exit=$ZD_CODE fail=$ZD_FAILS script_error=$ZD_SCRIPTERR)"
	cp "$ZD_LOG" "/tmp/run_tests-zone_d.log"
	echo "  registro de la falla: /tmp/run_tests-zone_d.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_d" "$ZD_PASSES" "0" "$((ZD_END - ZD_START))" "OK"
fi
rm -f "$ZD_LOG"
# Vestido de la Zona E (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cero cuerpos físicos nuevos, placa del
# procesador, zona de sonido intacta y el pasillo caminable del
# salón a la zona oscura, con el muro este deteniendo al cuerpo en su cara.
ZE_LOG="$(mktemp)"
ZE_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_e.tscn" > "$ZE_LOG" 2>&1
ZE_CODE=$?
ZE_END=$(date +%s)
ZE_PASSES=$(grep -c "^PASS " "$ZE_LOG" || true)
ZE_FAILS=$(grep -c "^FAIL " "$ZE_LOG" || true)
ZE_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZE_LOG" || true)
if [ "$ZE_CODE" -ne 0 ] || [ "$ZE_FAILS" -ne 0 ] || [ "$ZE_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_e" "$((ZE_PASSES + ZE_FAILS))" "$ZE_FAILS" "$((ZE_END - ZE_START))" "FALLA (exit=$ZE_CODE fail=$ZE_FAILS script_error=$ZE_SCRIPTERR)"
	cp "$ZE_LOG" "/tmp/run_tests-zone_e.log"
	echo "  registro de la falla: /tmp/run_tests-zone_e.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_e" "$ZE_PASSES" "0" "$((ZE_END - ZE_START))" "OK"
fi
rm -f "$ZE_LOG"
# Vestido de la Zona F (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cero cuerpos físicos nuevos, placa de
# la terminal, zona de sonido intacta y la cámara caminable del
# salón al NodeF por el vano abierto, con el muro norte deteniendo
# al cuerpo en su cara.
ZF_LOG="$(mktemp)"
ZF_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_f.tscn" > "$ZF_LOG" 2>&1
ZF_CODE=$?
ZF_END=$(date +%s)
ZF_PASSES=$(grep -c "^PASS " "$ZF_LOG" || true)
ZF_FAILS=$(grep -c "^FAIL " "$ZF_LOG" || true)
ZF_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZF_LOG" || true)
if [ "$ZF_CODE" -ne 0 ] || [ "$ZF_FAILS" -ne 0 ] || [ "$ZF_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_f" "$((ZF_PASSES + ZF_FAILS))" "$ZF_FAILS" "$((ZF_END - ZF_START))" "FALLA (exit=$ZF_CODE fail=$ZF_FAILS script_error=$ZF_SCRIPTERR)"
	cp "$ZF_LOG" "/tmp/run_tests-zone_f.log"
	echo "  registro de la falla: /tmp/run_tests-zone_f.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_f" "$ZF_PASSES" "0" "$((ZF_END - ZF_START))" "OK"
fi
rm -f "$ZF_LOG"
# Vestido de la Zona G (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cero cuerpos físicos nuevos, placa del
# directorio y señalética CENTRAL BANK, zona de sonido intacta y el
# hall caminable de sur a norte y de este a oeste, con el muro sur
# deteniendo al cuerpo en su cara.
ZG_LOG="$(mktemp)"
ZG_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_g.tscn" > "$ZG_LOG" 2>&1
ZG_CODE=$?
ZG_END=$(date +%s)
ZG_PASSES=$(grep -c "^PASS " "$ZG_LOG" || true)
ZG_FAILS=$(grep -c "^FAIL " "$ZG_LOG" || true)
ZG_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZG_LOG" || true)
if [ "$ZG_CODE" -ne 0 ] || [ "$ZG_FAILS" -ne 0 ] || [ "$ZG_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_g" "$((ZG_PASSES + ZG_FAILS))" "$ZG_FAILS" "$((ZG_END - ZG_START))" "FALLA (exit=$ZG_CODE fail=$ZG_FAILS script_error=$ZG_SCRIPTERR)"
	cp "$ZG_LOG" "/tmp/run_tests-zone_g.log"
	echo "  registro de la falla: /tmp/run_tests-zone_g.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_g" "$ZG_PASSES" "0" "$((ZG_END - ZG_START))" "OK"
fi
rm -f "$ZG_LOG"
# Vestido de la Zona I (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cuerpos en las piezas que sobresalen
# (regla «nada traspasa nada», 2026-12-21), materiales
# del kit AAA de verdad, placa del cuarto de bombas, cubierta de la
# pasarela y señalética LA CISTERNA, zona de sonido intacta y el
# vaso caminable (muelle->centro, perímetro sur, bajo la pasarela),
# con el muro sur deteniendo al cuerpo en su cara. La prueba de
# caminabilidad de la Etapa 1 (test_zone_i) sigue vigente aparte.
ZID_LOG="$(mktemp)"
ZID_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_i_dressing.tscn" > "$ZID_LOG" 2>&1
ZID_CODE=$?
ZID_END=$(date +%s)
ZID_PASSES=$(grep -c "^PASS " "$ZID_LOG" || true)
ZID_FAILS=$(grep -c "^FAIL " "$ZID_LOG" || true)
ZID_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZID_LOG" || true)
if [ "$ZID_CODE" -ne 0 ] || [ "$ZID_FAILS" -ne 0 ] || [ "$ZID_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_i_dress" "$((ZID_PASSES + ZID_FAILS))" "$ZID_FAILS" "$((ZID_END - ZID_START))" "FALLA (exit=$ZID_CODE fail=$ZID_FAILS script_error=$ZID_SCRIPTERR)"
	cp "$ZID_LOG" "/tmp/run_tests-zone_i_dressing.log"
	echo "  registro de la falla: /tmp/run_tests-zone_i_dressing.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_i_dress" "$ZID_PASSES" "0" "$((ZID_END - ZID_START))" "OK"
fi
rm -f "$ZID_LOG"
# Auditoría de colisiones del Bloque 001 (regla «nada traspasa
# nada» de Sr. Stone, 2026-12-21 22:58): ningún muro visible sin
# colisión, cuerpos del jugador y del Banco con sus capas, cámara
# con SpringArm3D, apoyo exacto en el suelo en tres zonas y
# empujes físicos contra el revestimiento de la I, la CRAC de la
# B y el rack R1 de pie, con su relevo al caer.
CA_LOG="$(mktemp)"
CA_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_collision_audit_001.tscn" > "$CA_LOG" 2>&1
CA_CODE=$?
CA_END=$(date +%s)
CA_PASSES=$(grep -c "^PASS " "$CA_LOG" || true)
CA_FAILS=$(grep -c "^FAIL " "$CA_LOG" || true)
CA_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$CA_LOG" || true)
if [ "$CA_CODE" -ne 0 ] || [ "$CA_FAILS" -ne 0 ] || [ "$CA_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_collision_audit" "$((CA_PASSES + CA_FAILS))" "$CA_FAILS" "$((CA_END - CA_START))" "FALLA (exit=$CA_CODE fail=$CA_FAILS script_error=$CA_SCRIPTERR)"
	cp "$CA_LOG" "/tmp/run_tests-collision_audit.log"
	echo "  registro de la falla: /tmp/run_tests-collision_audit.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_collision_audit" "$CA_PASSES" "0" "$((CA_END - CA_START))" "OK"
fi
rm -f "$CA_LOG"
# Vestido de la Zona J (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cuerpos exactos en las piezas que
# sobresalen (regla «nada traspasa nada»), materiales
# del kit AAA de verdad, placa del Ledger, marco de la puerta de
# bóveda y señalética EL ARCHIVO DE LA DEUDA, zona de sonido intacta
# y el Archivo caminable de punta a punta (callejón sur -> filas ->
# sala del Ledger), con el muro norte y la fila 1 deteniendo al
# cuerpo en su cara. La prueba de caminabilidad de la Etapa 1
# (test_zone_j) sigue vigente aparte.
ZJD_LOG="$(mktemp)"
ZJD_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_j_dressing.tscn" > "$ZJD_LOG" 2>&1
ZJD_CODE=$?
ZJD_END=$(date +%s)
ZJD_PASSES=$(grep -c "^PASS " "$ZJD_LOG" || true)
ZJD_FAILS=$(grep -c "^FAIL " "$ZJD_LOG" || true)
ZJD_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZJD_LOG" || true)
if [ "$ZJD_CODE" -ne 0 ] || [ "$ZJD_FAILS" -ne 0 ] || [ "$ZJD_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_j_dress" "$((ZJD_PASSES + ZJD_FAILS))" "$ZJD_FAILS" "$((ZJD_END - ZJD_START))" "FALLA (exit=$ZJD_CODE fail=$ZJD_FAILS script_error=$ZJD_SCRIPTERR)"
	cp "$ZJD_LOG" "/tmp/run_tests-zone_j_dressing.log"
	echo "  registro de la falla: /tmp/run_tests-zone_j_dressing.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_j_dress" "$ZJD_PASSES" "0" "$((ZJD_END - ZJD_START))" "OK"
fi
rm -f "$ZJD_LOG"
# Vestido de la Zona K (Etapa 5 del Bloque 001): nodo de vestido
# presente con su densidad, cuerpos exactos en las piezas que
# sobresalen (regla «nada traspasa nada»), materiales
# del kit AAA de verdad, placa de la tesorería y señalética
# LA TESORERÍA, zona de sonido intacta y la banda caminable de
# punta a punta (arco D<->K -> tesorería -> esclusa -> antesala
# -> paso K<->I), con el revestimiento este y el tabique norte
# deteniendo al cuerpo en su cara. La prueba de caminabilidad
# de la Etapa 1 (test_zone_k) sigue vigente aparte.
ZKD_LOG="$(mktemp)"
ZKD_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_k_dressing.tscn" > "$ZKD_LOG" 2>&1
ZKD_CODE=$?
ZKD_END=$(date +%s)
ZKD_PASSES=$(grep -c "^PASS " "$ZKD_LOG" || true)
ZKD_FAILS=$(grep -c "^FAIL " "$ZKD_LOG" || true)
ZKD_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZKD_LOG" || true)
if [ "$ZKD_CODE" -ne 0 ] || [ "$ZKD_FAILS" -ne 0 ] || [ "$ZKD_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_k_dress" "$((ZKD_PASSES + ZKD_FAILS))" "$ZKD_FAILS" "$((ZKD_END - ZKD_START))" "FALLA (exit=$ZKD_CODE fail=$ZKD_FAILS script_error=$ZKD_SCRIPTERR)"
	cp "$ZKD_LOG" "/tmp/run_tests-zone_k_dressing.log"
	echo "  registro de la falla: /tmp/run_tests-zone_k_dressing.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_k_dress" "$ZKD_PASSES" "0" "$((ZKD_END - ZKD_START))" "OK"
fi
rm -f "$ZKD_LOG"
# Caminabilidad de la Zona I (Etapa 1 del Bloque 001): malla
# estándar sin Cyclops, puertas H<->I, vano E<->I, cuarto de bombas,
# muros que detienen en su cara y navmesh muelle->vaso.
ZI_LOG="$(mktemp)"
ZI_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_i.tscn" > "$ZI_LOG" 2>&1
ZI_CODE=$?
ZI_END=$(date +%s)
ZI_PASSES=$(grep -c "^PASS " "$ZI_LOG" || true)
ZI_FAILS=$(grep -c "^FAIL " "$ZI_LOG" || true)
ZI_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZI_LOG" || true)
if [ "$ZI_CODE" -ne 0 ] || [ "$ZI_FAILS" -ne 0 ] || [ "$ZI_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_i" "$((ZI_PASSES + ZI_FAILS))" "$ZI_FAILS" "$((ZI_END - ZI_START))" "FALLA (exit=$ZI_CODE fail=$ZI_FAILS script_error=$ZI_SCRIPTERR)"
	cp "$ZI_LOG" "/tmp/run_tests-zone_i.log"
	echo "  registro de la falla: /tmp/run_tests-zone_i.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_i" "$ZI_PASSES" "0" "$((ZI_END - ZI_START))" "OK"
fi
rm -f "$ZI_LOG"
# Caminabilidad de la Zona J (Etapa 1 del Bloque 001): malla
# estándar sin Cyclops, arcos B<->J y D<->J, puerta sellable
# F<->J, callejones del Archivo, despacho SELLADO, sello del
# paso J<->L, paso J<->K abierto y navmesh muelle->Archivo.
ZJ_LOG="$(mktemp)"
ZJ_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_j.tscn" > "$ZJ_LOG" 2>&1
ZJ_CODE=$?
ZJ_END=$(date +%s)
ZJ_PASSES=$(grep -c "^PASS " "$ZJ_LOG" || true)
ZJ_FAILS=$(grep -c "^FAIL " "$ZJ_LOG" || true)
ZJ_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZJ_LOG" || true)
if [ "$ZJ_CODE" -ne 0 ] || [ "$ZJ_FAILS" -ne 0 ] || [ "$ZJ_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_j" "$((ZJ_PASSES + ZJ_FAILS))" "$ZJ_FAILS" "$((ZJ_END - ZJ_START))" "FALLA (exit=$ZJ_CODE fail=$ZJ_FAILS script_error=$ZJ_SCRIPTERR)"
	cp "$ZJ_LOG" "/tmp/run_tests-zone_j.log"
	echo "  registro de la falla: /tmp/run_tests-zone_j.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_j" "$ZJ_PASSES" "0" "$((ZJ_END - ZJ_START))" "OK"
fi
rm -f "$ZJ_LOG"
# Caminabilidad de la Zona K (Etapa 1 del Bloque 001): malla
# estándar sin Cyclops, arco D<->K, tesorería, esclusa por su
# regla (portal macizo, extracción cerrada, tabiques con
# puertas), pasos J<->K y K<->I abiertos, sellable E<->K,
# ventana en X, Guardian y navmesh muelle->tesorería.
ZK_LOG="$(mktemp)"
ZK_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_k.tscn" > "$ZK_LOG" 2>&1
ZK_CODE=$?
ZK_END=$(date +%s)
ZK_PASSES=$(grep -c "^PASS " "$ZK_LOG" || true)
ZK_FAILS=$(grep -c "^FAIL " "$ZK_LOG" || true)
ZK_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZK_LOG" || true)
if [ "$ZK_CODE" -ne 0 ] || [ "$ZK_FAILS" -ne 0 ] || [ "$ZK_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_k" "$((ZK_PASSES + ZK_FAILS))" "$ZK_FAILS" "$((ZK_END - ZK_START))" "FALLA (exit=$ZK_CODE fail=$ZK_FAILS script_error=$ZK_SCRIPTERR)"
	cp "$ZK_LOG" "/tmp/run_tests-zone_k.log"
	echo "  registro de la falla: /tmp/run_tests-zone_k.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_k" "$ZK_PASSES" "0" "$((ZK_END - ZK_START))" "OK"
fi
rm -f "$ZK_LOG"
# Caminabilidad de la Zona L (Etapa 1 del Bloque 001): LA
# ÚLTIMA ZONA — malla estándar sin Cyclops, puerta de servicio
# B<->L, arco y sellable C<->L, ventana en X, LA COMPUERTA de
# la espina (6,0 s), pasos J<->L y L<->H abiertos, las bocas
# de conducto que detienen al cuerpo de pie, y EL CIRCUITO
# COMPLETO del bloque (muelle -> núcleo -> archivo -> anillo
# -> muelle -> cisterna -> tesorería -> archivo -> núcleo)
# en un solo recorrido sin teletransportes.
ZL_LOG="$(mktemp)"
ZL_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_zone_l.tscn" > "$ZL_LOG" 2>&1
ZL_CODE=$?
ZL_END=$(date +%s)
ZL_PASSES=$(grep -c "^PASS " "$ZL_LOG" || true)
ZL_FAILS=$(grep -c "^FAIL " "$ZL_LOG" || true)
ZL_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$ZL_LOG" || true)
if [ "$ZL_CODE" -ne 0 ] || [ "$ZL_FAILS" -ne 0 ] || [ "$ZL_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_l" "$((ZL_PASSES + ZL_FAILS))" "$ZL_FAILS" "$((ZL_END - ZL_START))" "FALLA (exit=$ZL_CODE fail=$ZL_FAILS script_error=$ZL_SCRIPTERR)"
	cp "$ZL_LOG" "/tmp/run_tests-zone_l.log"
	echo "  registro de la falla: /tmp/run_tests-zone_l.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_zone_l" "$ZL_PASSES" "0" "$((ZL_END - ZL_START))" "OK"
fi
rm -f "$ZL_LOG"
# Bolsas de monedas de THE BANKER (Etapa 2 del Bloque 001):
# constantes aprobadas, lógica por distancia, el campo de 8 en
# el 001 (y ninguno en el 002) y el ciclo pisar → atada → corte.
CB_LOG="$(mktemp)"
CB_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_coin_bags.tscn" > "$CB_LOG" 2>&1
CB_CODE=$?
CB_END=$(date +%s)
CB_PASSES=$(grep -c "^PASS " "$CB_LOG" || true)
CB_FAILS=$(grep -c "^FAIL " "$CB_LOG" || true)
CB_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$CB_LOG" || true)
if [ "$CB_CODE" -ne 0 ] || [ "$CB_FAILS" -ne 0 ] || [ "$CB_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_coin_bags" "$((CB_PASSES + CB_FAILS))" "$CB_FAILS" "$((CB_END - CB_START))" "FALLA (exit=$CB_CODE fail=$CB_FAILS script_error=$CB_SCRIPTERR)"
	cp "$CB_LOG" "/tmp/run_tests-coin_bags.log"
	echo "  registro de la falla: /tmp/run_tests-coin_bags.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_coin_bags" "$CB_PASSES" "0" "$((CB_END - CB_START))" "OK"
fi
rm -f "$CB_LOG"
# El cuchillo de las trampas (DECISIÓN de Sr. Stone 2026-12-20):
# no se lleva encima; al caer alguien en una bolsa aparece en el
# punto más lejano de los 4 POR RUTA (extremos L→K y K→L sobre
# el navmesh real), sin él no se corta, con él sí en los tiempos
# aprobados, la segunda trampa no lo mueve y tras cortar se
# retira del mundo. Telemetría knife_spawn/pickup/cut.
TK_LOG="$(mktemp)"
TK_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_trap_knife.tscn" > "$TK_LOG" 2>&1
TK_CODE=$?
TK_END=$(date +%s)
TK_PASSES=$(grep -c "^PASS " "$TK_LOG" || true)
TK_FAILS=$(grep -c "^FAIL " "$TK_LOG" || true)
TK_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$TK_LOG" || true)
TK_NAVERR=$(grep -c "before first map synchronization" "$TK_LOG" || true)
if [ "$TK_CODE" -ne 0 ] || [ "$TK_FAILS" -ne 0 ] || [ "$TK_SCRIPTERR" -ne 0 ] || [ "$TK_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_trap_knife" "$((TK_PASSES + TK_FAILS))" "$TK_FAILS" "$((TK_END - TK_START))" "FALLA (exit=$TK_CODE fail=$TK_FAILS script_error=$TK_SCRIPTERR nav_error=$TK_NAVERR)"
	cp "$TK_LOG" "/tmp/run_tests-trap_knife.log"
	echo "  registro de la falla: /tmp/run_tests-trap_knife.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_trap_knife" "$TK_PASSES" "0" "$((TK_END - TK_START))" "OK"
fi
rm -f "$TK_LOG"
# Sensores de suelo (Etapa 2 del Bloque 001, diseño §4.5):
# constantes (#26/#29), cruce de pie/agachado, consola de
# desactivación, sensor dormido, las 5 zonas en el 001 (y
# ninguna en el 002) y el Director contando los pasos.
FS_LOG="$(mktemp)"
FS_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_floor_sensors.tscn" > "$FS_LOG" 2>&1
FS_CODE=$?
FS_END=$(date +%s)
FS_PASSES=$(grep -c "^PASS " "$FS_LOG" || true)
FS_FAILS=$(grep -c "^FAIL " "$FS_LOG" || true)
FS_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$FS_LOG" || true)
if [ "$FS_CODE" -ne 0 ] || [ "$FS_FAILS" -ne 0 ] || [ "$FS_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_floor_sensors" "$((FS_PASSES + FS_FAILS))" "$FS_FAILS" "$((FS_END - FS_START))" "FALLA (exit=$FS_CODE fail=$FS_FAILS script_error=$FS_SCRIPTERR)"
	cp "$FS_LOG" "/tmp/run_tests-floor_sensors.log"
	echo "  registro de la falla: /tmp/run_tests-floor_sensors.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_floor_sensors" "$FS_PASSES" "0" "$((FS_END - FS_START))" "OK"
fi
rm -f "$FS_LOG"
# Señal de proximidad de vigilancia (Etapa 2 del Bloque 001,
# T4 de la guía; NN #21/#22): geometría de anillos 32/16/8,
# reducida 24/12/6, sigilo 0 y Scout interior a 12 m; distancia
# sin dirección (el mismo anillo desde +X, −X y −Z); en el 001
# real, el Banco a 5 m y el Scout a 10 m alimentan el interior
# y el Scout desactivado deja de emitir.
PX_LOG="$(mktemp)"
PX_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_proximity.tscn" > "$PX_LOG" 2>&1
PX_CODE=$?
PX_END=$(date +%s)
PX_PASSES=$(grep -c "^PASS " "$PX_LOG" || true)
PX_FAILS=$(grep -c "^FAIL " "$PX_LOG" || true)
PX_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$PX_LOG" || true)
if [ "$PX_CODE" -ne 0 ] || [ "$PX_FAILS" -ne 0 ] || [ "$PX_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_proximity" "$((PX_PASSES + PX_FAILS))" "$PX_FAILS" "$((PX_END - PX_START))" "FALLA (exit=$PX_CODE fail=$PX_FAILS script_error=$PX_SCRIPTERR)"
	cp "$PX_LOG" "/tmp/run_tests-proximity.log"
	echo "  registro de la falla: /tmp/run_tests-proximity.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_proximity" "$PX_PASSES" "0" "$((PX_END - PX_START))" "OK"
fi
rm -f "$PX_LOG"
# Racks derribables (Etapa 2 del Bloque 001, T3 de la guía;
# diseño §4.3): constantes 3 s/1,5 s y un solo uso, derribo
# solo de cerca, ruido de evento, aturdimiento solo con el
# Banco pegado, ruptura a los ~3 s con el Banco retenido, el
# Banco real detenido por apply_stun/apply_obstacle_hold, y
# el ciclo del 001 ([E] derriba R1, telemetría cuenta) sin
# racks en el 002.
RK_LOG="$(mktemp)"
RK_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_racks.tscn" > "$RK_LOG" 2>&1
RK_CODE=$?
RK_END=$(date +%s)
RK_PASSES=$(grep -c "^PASS " "$RK_LOG" || true)
RK_FAILS=$(grep -c "^FAIL " "$RK_LOG" || true)
RK_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$RK_LOG" || true)
if [ "$RK_CODE" -ne 0 ] || [ "$RK_FAILS" -ne 0 ] || [ "$RK_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_racks" "$((RK_PASSES + RK_FAILS))" "$RK_FAILS" "$((RK_END - RK_START))" "FALLA (exit=$RK_CODE fail=$RK_FAILS script_error=$RK_SCRIPTERR)"
	cp "$RK_LOG" "/tmp/run_tests-racks.log"
	echo "  registro de la falla: /tmp/run_tests-racks.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_racks" "$RK_PASSES" "0" "$((RK_END - RK_START))" "OK"
fi
rm -f "$RK_LOG"
# Terminales del Ledger (Etapa 2 del Bloque 001, diseño §4.8):
# constantes 3 s / ruido 0,5, posiciones J (0,−44) y K (+44,−26),
# consulta sostenida con reinicio al soltar o alejarse, el
# Director anotando la costumbre y el calor por zona
# (fría/templada/caliente), el informe SOLO con estados por
# zona (sin coordenadas ni posiciones), el ciclo del 001
# ([E] sostenido consulta, telemetría cuenta) y ningún
# terminal en el 002.
LD_LOG="$(mktemp)"
LD_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_ledger.tscn" > "$LD_LOG" 2>&1
LD_CODE=$?
LD_END=$(date +%s)
LD_PASSES=$(grep -c "^PASS " "$LD_LOG" || true)
LD_FAILS=$(grep -c "^FAIL " "$LD_LOG" || true)
LD_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$LD_LOG" || true)
if [ "$LD_CODE" -ne 0 ] || [ "$LD_FAILS" -ne 0 ] || [ "$LD_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_ledger" "$((LD_PASSES + LD_FAILS))" "$LD_FAILS" "$((LD_END - LD_START))" "FALLA (exit=$LD_CODE fail=$LD_FAILS script_error=$LD_SCRIPTERR)"
	cp "$LD_LOG" "/tmp/run_tests-ledger.log"
	echo "  registro de la falla: /tmp/run_tests-ledger.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_ledger" "$LD_PASSES" "0" "$((LD_END - LD_START))" "OK"
fi
rm -f "$LD_LOG"
# Cámaras de la cáscara (Etapa 2 del Bloque 001, diseño §4.5):
# 6 cámaras solo en la cáscara (J×2, K×2, H×1, I×1), ninguna en
# el núcleo y cero en L; barrido de 45 s; alerta a 1,5 s de
# exposición CONTINUA (salir del cono reinicia; la ocultación
# total nunca se ve y la parcial alarga); el reporte lleva la
# posición de LA CÁMARA y el Banco la investiga — nunca la del
# jugador; huecos deliberados (recepción de MISS BUNNY y
# callejón central de J fuera de cono); EMP apaga 12 s en 8 m;
# el ciclo del 001 y ningún cámara en el 002.
SC_LOG="$(mktemp)"
SC_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_shell_cameras.tscn" > "$SC_LOG" 2>&1
SC_CODE=$?
SC_END=$(date +%s)
SC_PASSES=$(grep -c "^PASS " "$SC_LOG" || true)
SC_FAILS=$(grep -c "^FAIL " "$SC_LOG" || true)
SC_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$SC_LOG" || true)
if [ "$SC_CODE" -ne 0 ] || [ "$SC_FAILS" -ne 0 ] || [ "$SC_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_shell_cameras" "$((SC_PASSES + SC_FAILS))" "$SC_FAILS" "$((SC_END - SC_START))" "FALLA (exit=$SC_CODE fail=$SC_FAILS script_error=$SC_SCRIPTERR)"
	cp "$SC_LOG" "/tmp/run_tests-shell-cameras.log"
	echo "  registro de la falla: /tmp/run_tests-shell-cameras.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_shell_cameras" "$SC_PASSES" "0" "$((SC_END - SC_START))" "OK"
fi
rm -f "$SC_LOG"
# Tránsito por conductos (Etapa 2 del Bloque 001, diseño §4.2):
# 2 enlaces (bombas→C y técnico→J); de pie no se entra (boca de
# 1,1 m), agachado sí; gateo lento temporizado (1,0 m/s, 4,0 s
# por enlace) con el jugador en el vano del muro y ocultación
# total; salida por la otra boca con telemetría de entrada y
# salida; solo en el 001.
DC_LOG="$(mktemp)"
DC_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_ducts.tscn" > "$DC_LOG" 2>&1
DC_CODE=$?
DC_END=$(date +%s)
DC_PASSES=$(grep -c "^PASS " "$DC_LOG" || true)
DC_FAILS=$(grep -c "^FAIL " "$DC_LOG" || true)
DC_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$DC_LOG" || true)
if [ "$DC_CODE" -ne 0 ] || [ "$DC_FAILS" -ne 0 ] || [ "$DC_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_ducts" "$((DC_PASSES + DC_FAILS))" "$DC_FAILS" "$((DC_END - DC_START))" "FALLA (exit=$DC_CODE fail=$DC_FAILS script_error=$DC_SCRIPTERR)"
	cp "$DC_LOG" "/tmp/run_tests-ducts.log"
	echo "  registro de la falla: /tmp/run_tests-ducts.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_ducts" "$DC_PASSES" "0" "$((DC_END - DC_START))" "OK"
fi
rm -f "$DC_LOG"
# Sistema de las cinco computadoras del Bloque 001 (decisiones
# de Sr. Stone, 2026-12-20: cinco computadoras e híbrido):
# 5 terminales, un tipo de desafío por terminal, los tres del
# núcleo intactos, los dos nuevos en la cáscara (J e I); el
# puzzle nuevo "signal"; las pistas híbridas (piezas, orden y
# transformación B4→4B); la contraseña maestra 7F-A3-9C-E1-4B
# solo se deriva con las cinco pistas; inventario en orden.
DE_LOG="$(mktemp)"
DE_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_decryption.tscn" > "$DE_LOG" 2>&1
DE_CODE=$?
DE_END=$(date +%s)
DE_PASSES=$(grep -c "^PASS " "$DE_LOG" || true)
DE_FAILS=$(grep -c "^FAIL " "$DE_LOG" || true)
DE_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$DE_LOG" || true)
if [ "$DE_CODE" -ne 0 ] || [ "$DE_FAILS" -ne 0 ] || [ "$DE_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_decryption" "$((DE_PASSES + DE_FAILS))" "$DE_FAILS" "$((DE_END - DE_START))" "FALLA (exit=$DE_CODE fail=$DE_FAILS script_error=$DE_SCRIPTERR)"
	cp "$DE_LOG" "/tmp/run_tests-decryption.log"
	echo "  registro de la falla: /tmp/run_tests-decryption.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_decryption" "$DE_PASSES" "0" "$((DE_END - DE_START))" "OK"
fi
rm -f "$DE_LOG"
# Espera rotativa del Guardian (Etapa 2 del Bloque 001, diseño
# §4.6): 20 s por puesto en la ruta corta de la Zona K
# (tesorería ↔ esclusa), nunca atrincherado; el mecanismo de
# espera del cuerpo compartido solo actúa con patrol_wait_time
# > 0 (Scouts y Guardianes de nodo no cambian), un ruido fuerte
# la cancela y el nivel anota cada puesto en telemetría.
GR_LOG="$(mktemp)"
GR_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_guardian_rotation.tscn" > "$GR_LOG" 2>&1
GR_CODE=$?
GR_END=$(date +%s)
GR_PASSES=$(grep -c "^PASS " "$GR_LOG" || true)
GR_FAILS=$(grep -c "^FAIL " "$GR_LOG" || true)
GR_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$GR_LOG" || true)
if [ "$GR_CODE" -ne 0 ] || [ "$GR_FAILS" -ne 0 ] || [ "$GR_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_guardian_rotation" "$((GR_PASSES + GR_FAILS))" "$GR_FAILS" "$((GR_END - GR_START))" "FALLA (exit=$GR_CODE fail=$GR_FAILS script_error=$GR_SCRIPTERR)"
	cp "$GR_LOG" "/tmp/run_tests-guardian_rotation.log"
	echo "  registro de la falla: /tmp/run_tests-guardian_rotation.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_guardian_rotation" "$GR_PASSES" "0" "$((GR_END - GR_START))" "OK"
fi
rm -f "$GR_LOG"
# Punto de extracción y fase de presión (Etapa 2 del Bloque 001,
# diseño §4.9/§5.6): el 001 no se completa en el portal — el
# portal da a la esclusa y el cierre es la extracción (+50, 0),
# activa solo con el código reconstruido; al completarse el
# último nodo el Banco entra en SEARCH sostenido sobre el
# sector de la salida (sin expiración por temporizador) y al
# iniciarse la reconstrucción una sola escalada sella la
# F<->J y fija al Guardian en la esclusa.
EX_LOG="$(mktemp)"
EX_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_extraction.tscn" > "$EX_LOG" 2>&1
EX_CODE=$?
EX_END=$(date +%s)
EX_PASSES=$(grep -c "^PASS " "$EX_LOG" || true)
EX_FAILS=$(grep -c "^FAIL " "$EX_LOG" || true)
EX_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$EX_LOG" || true)
if [ "$EX_CODE" -ne 0 ] || [ "$EX_FAILS" -ne 0 ] || [ "$EX_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_extraction" "$((EX_PASSES + EX_FAILS))" "$EX_FAILS" "$((EX_END - EX_START))" "FALLA (exit=$EX_CODE fail=$EX_FAILS script_error=$EX_SCRIPTERR)"
	cp "$EX_LOG" "/tmp/run_tests-extraction.log"
	echo "  registro de la falla: /tmp/run_tests-extraction.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_extraction" "$EX_PASSES" "0" "$((EX_END - EX_START))" "OK"
fi
rm -f "$EX_LOG"
# Ajuste de persecución T5 (Etapa 2 — PLAN-BLOQUE-1-HOY §3/T5):
# tres partidas guionizadas sobre el 001 real con huida a esprint
# y resistencia real; la media de persecución debe caer en la
# banda sana de la telemetría (8–45 s), sin capturas y sin alerta
# de persecución media en el informe.
CT_LOG="$(mktemp)"
CT_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_chase_tuning.tscn" > "$CT_LOG" 2>&1
CT_CODE=$?
CT_END=$(date +%s)
CT_PASSES=$(grep -c "^PASS " "$CT_LOG" || true)
CT_FAILS=$(grep -c "^FAIL " "$CT_LOG" || true)
CT_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$CT_LOG" || true)
CT_NAVERR=$(grep -c "before first map synchronization" "$CT_LOG" || true)
if [ "$CT_CODE" -ne 0 ] || [ "$CT_FAILS" -ne 0 ] || [ "$CT_SCRIPTERR" -ne 0 ] || [ "$CT_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_chase_tuning" "$((CT_PASSES + CT_FAILS))" "$CT_FAILS" "$((CT_END - CT_START))" "FALLA (exit=$CT_CODE fail=$CT_FAILS script_error=$CT_SCRIPTERR nav_error=$CT_NAVERR)"
	cp "$CT_LOG" "/tmp/run_tests-chase_tuning.log"
	echo "  registro de la falla: /tmp/run_tests-chase_tuning.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_chase_tuning" "$CT_PASSES" "0" "$((CT_END - CT_START))" "OK"
fi
rm -f "$CT_LOG"
# Cerebro del Banquero (Etapa 2, sesión 1 — T1/T2 reescritas):
# percepción unificada (matriz de visión con negativas: pared,
# cono, distancia, ocultación, agachado tras pared baja; anillos
# 32/16/8) y telemetría (registro, informe, guardado), con el
# Banco REAL del 001: patrulla sin saber dónde está el jugador,
# oye un evento y va a su posición (no a la del jugador), ve y
# caza, y al perder el rastro no aprende la nueva posición.
PC_LOG="$(mktemp)"
PC_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_perception.tscn" > "$PC_LOG" 2>&1
PC_CODE=$?
PC_END=$(date +%s)
PC_PASSES=$(grep -c "^PASS " "$PC_LOG" || true)
PC_FAILS=$(grep -c "^FAIL " "$PC_LOG" || true)
PC_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$PC_LOG" || true)
PC_NAVERR=$(grep -c "before first map synchronization" "$PC_LOG" || true)
if [ "$PC_CODE" -ne 0 ] || [ "$PC_FAILS" -ne 0 ] || [ "$PC_SCRIPTERR" -ne 0 ] || [ "$PC_NAVERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_perception" "$((PC_PASSES + PC_FAILS))" "$PC_FAILS" "$((PC_END - PC_START))" "FALLA (exit=$PC_CODE fail=$PC_FAILS script_error=$PC_SCRIPTERR nav_error=$PC_NAVERR)"
	cp "$PC_LOG" "/tmp/run_tests-perception.log"
	echo "  registro de la falla: /tmp/run_tests-perception.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_perception" "$PC_PASSES" "0" "$((PC_END - PC_START))" "OK"
fi
rm -f "$PC_LOG"
# Flujo completo de la Tarea 7 (menú → 001 → pausa → transición
# → 002 → menú → Continuar): cierra la suite porque recorre el
# arranque real del juego de principio a fin.
FL_LOG="$(mktemp)"
FL_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_flow.tscn" > "$FL_LOG" 2>&1
FL_CODE=$?
FL_END=$(date +%s)
FL_PASSES=$(grep -c "^PASS " "$FL_LOG" || true)
FL_FAILS=$(grep -c "^FAIL " "$FL_LOG" || true)
FL_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$FL_LOG" || true)
if [ "$FL_CODE" -ne 0 ] || [ "$FL_FAILS" -ne 0 ] || [ "$FL_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_flow" "$((FL_PASSES + FL_FAILS))" "$FL_FAILS" "$((FL_END - FL_START))" "FALLA (exit=$FL_CODE fail=$FL_FAILS script_error=$FL_SCRIPTERR)"
	cp "$FL_LOG" "/tmp/run_tests-flow.log"
	echo "  registro de la falla: /tmp/run_tests-flow.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_flow" "$FL_PASSES" "0" "$((FL_END - FL_START))" "OK"
fi
rm -f "$FL_LOG"
# Arsenal y PEACEMAKER inicial (Etapa 3, EL JUGADOR): el sistema
# ArsenalSystem con sus valores en un solo lugar y el ciclo del
# 001 — empieza con 2 cartuchos y 0 de reserva, dispara con el
# flujo del nivel, gasta 1 por disparo y sin reserva no pasa nada.
AR_LOG="$(mktemp)"
AR_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_arsenal.tscn" > "$AR_LOG" 2>&1
AR_CODE=$?
AR_END=$(date +%s)
AR_PASSES=$(grep -c "^PASS " "$AR_LOG" || true)
AR_FAILS=$(grep -c "^FAIL " "$AR_LOG" || true)
AR_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$AR_LOG" || true)
if [ "$AR_CODE" -ne 0 ] || [ "$AR_FAILS" -ne 0 ] || [ "$AR_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_arsenal" "$((AR_PASSES + AR_FAILS))" "$AR_FAILS" "$((AR_END - AR_START))" "FALLA (exit=$AR_CODE fail=$AR_FAILS script_error=$AR_SCRIPTERR)"
	cp "$AR_LOG" "/tmp/run_tests-arsenal.log"
	echo "  registro de la falla: /tmp/run_tests-arsenal.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_arsenal" "$AR_PASSES" "0" "$((AR_END - AR_START))" "OK"
fi
rm -f "$AR_LOG"
# Rueda radial del arsenal (Etapa 3, EL JUGADOR): Tab/L1 abre la
# rueda con la foto viva del arsenal, el apuntado por sectores
# elige pieza, soltar confirma solo lo que se tiene y el tiempo
# frenado en solitario se restaura al cerrar.
AW_LOG="$(mktemp)"
AW_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_arsenal_wheel.tscn" > "$AW_LOG" 2>&1
AW_CODE=$?
AW_END=$(date +%s)
AW_PASSES=$(grep -c "^PASS " "$AW_LOG" || true)
AW_FAILS=$(grep -c "^FAIL " "$AW_LOG" || true)
AW_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$AW_LOG" || true)
if [ "$AW_CODE" -ne 0 ] || [ "$AW_FAILS" -ne 0 ] || [ "$AW_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_arsenal_wheel" "$((AW_PASSES + AW_FAILS))" "$AW_FAILS" "$((AW_END - AW_START))" "FALLA (exit=$AW_CODE fail=$AW_FAILS script_error=$AW_SCRIPTERR)"
	cp "$AW_LOG" "/tmp/run_tests-arsenal-wheel.log"
	echo "  registro de la falla: /tmp/run_tests-arsenal-wheel.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_arsenal_wheel" "$AW_PASSES" "0" "$((AW_END - AW_START))" "OK"
fi
rm -f "$AW_LOG"
# LA HALVIN-GUN sobre el arsenal (Etapa 3, EL JUGADOR): nace
# bloqueada en el arsenal del 001, ensamblarla la desbloquea en
# la rueda y la foto vuelca su estado vivo (piezas, combustible
# y carga); la descarga gasta 1 de fuel por objetivo.
HA_LOG="$(mktemp)"
HA_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_halvin_arsenal.tscn" > "$HA_LOG" 2>&1
HA_CODE=$?
HA_END=$(date +%s)
HA_PASSES=$(grep -c "^PASS " "$HA_LOG" || true)
HA_FAILS=$(grep -c "^FAIL " "$HA_LOG" || true)
HA_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$HA_LOG" || true)
if [ "$HA_CODE" -ne 0 ] || [ "$HA_FAILS" -ne 0 ] || [ "$HA_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_halvin_arsenal" "$((HA_PASSES + HA_FAILS))" "$HA_FAILS" "$((HA_END - HA_START))" "FALLA (exit=$HA_CODE fail=$HA_FAILS script_error=$HA_SCRIPTERR)"
	cp "$HA_LOG" "/tmp/run_tests-halvin-arsenal.log"
	echo "  registro de la falla: /tmp/run_tests-halvin-arsenal.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_halvin_arsenal" "$HA_PASSES" "0" "$((HA_END - HA_START))" "OK"
fi
rm -f "$HA_LOG"
# Los escondites de las 5 piezas (Etapa 4, LOS HALLAZGOS —
# propuesta aprobada por Sr. Stone, 2026-12-20): el registro
# sin ver/vista/recogida con línea de visión real, la señal
# única de cerca, la recogida que concede el componente, el
# registro en la rueda y la esclusa que avisa y retiene la
# salida si quedan piezas (confirmación deliberada).
HP_LOG="$(mktemp)"
HP_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_halvin_pieces.tscn" > "$HP_LOG" 2>&1
HP_CODE=$?
HP_END=$(date +%s)
HP_PASSES=$(grep -c "^PASS " "$HP_LOG" || true)
HP_FAILS=$(grep -c "^FAIL " "$HP_LOG" || true)
HP_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$HP_LOG" || true)
if [ "$HP_CODE" -ne 0 ] || [ "$HP_FAILS" -ne 0 ] || [ "$HP_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_halvin_pieces" "$((HP_PASSES + HP_FAILS))" "$HP_FAILS" "$((HP_END - HP_START))" "FALLA (exit=$HP_CODE fail=$HP_FAILS script_error=$HP_SCRIPTERR)"
	cp "$HP_LOG" "/tmp/run_tests-halvin-pieces.log"
	echo "  registro de la falla: /tmp/run_tests-halvin-pieces.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_halvin_pieces" "$HP_PASSES" "0" "$((HP_END - HP_START))" "OK"
fi
rm -f "$HP_LOG"
# Paridad de los tres controles (Etapa 3, EL JUGADOR — cierre):
# ninguna acción existe en un esquema que falte en otro; la rueda
# responde a Tab, al panel/View y a L1/LB (gesto de su diseño),
# y los gatillos L2/LT y R2/RT cargan y disparan.
CP_LOG="$(mktemp)"
CP_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_controls_parity.tscn" > "$CP_LOG" 2>&1
CP_CODE=$?
CP_END=$(date +%s)
CP_PASSES=$(grep -c "^PASS " "$CP_LOG" || true)
CP_FAILS=$(grep -c "^FAIL " "$CP_LOG" || true)
CP_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$CP_LOG" || true)
if [ "$CP_CODE" -ne 0 ] || [ "$CP_FAILS" -ne 0 ] || [ "$CP_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_controls_parity" "$((CP_PASSES + CP_FAILS))" "$CP_FAILS" "$((CP_END - CP_START))" "FALLA (exit=$CP_CODE fail=$CP_FAILS script_error=$CP_SCRIPTERR)"
	cp "$CP_LOG" "/tmp/run_tests-controls-parity.log"
	echo "  registro de la falla: /tmp/run_tests-controls-parity.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_controls_parity" "$CP_PASSES" "0" "$((CP_END - CP_START))" "OK"
fi
rm -f "$CP_LOG"
# Brinco del jugador (Etapa 3, decisión de Sr. Stone 2026-12-20):
# despega, ápex útil ~1 m, aterriza con ruido leve; agachado y
# escondido no brinca.
JP_LOG="$(mktemp)"
JP_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_jump.tscn" > "$JP_LOG" 2>&1
JP_CODE=$?
JP_END=$(date +%s)
JP_PASSES=$(grep -c "^PASS " "$JP_LOG" || true)
JP_FAILS=$(grep -c "^FAIL " "$JP_LOG" || true)
JP_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$JP_LOG" || true)
if [ "$JP_CODE" -ne 0 ] || [ "$JP_FAILS" -ne 0 ] || [ "$JP_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_jump" "$((JP_PASSES + JP_FAILS))" "$JP_FAILS" "$((JP_END - JP_START))" "FALLA (exit=$JP_CODE fail=$JP_FAILS script_error=$JP_SCRIPTERR)"
	cp "$JP_LOG" "/tmp/run_tests-jump.log"
	echo "  registro de la falla: /tmp/run_tests-jump.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_jump" "$JP_PASSES" "0" "$((JP_END - JP_START))" "OK"
fi
rm -f "$JP_LOG"
# Pulso de proximidad (Paso 2 del plan de cierre de brechas):
# la cercanía del perseguidor se oye — latido por anillos con
# ritmo y volumen monótonos, silencio fuera de anillo, y el
# nodo integrado en el Bloque 001 siguiendo a la señal.
PP_LOG="$(mktemp)"
PP_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_proximity_pulse.tscn" > "$PP_LOG" 2>&1
PP_CODE=$?
PP_END=$(date +%s)
PP_PASSES=$(grep -c "^PASS " "$PP_LOG" || true)
PP_FAILS=$(grep -c "^FAIL " "$PP_LOG" || true)
PP_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$PP_LOG" || true)
if [ "$PP_CODE" -ne 0 ] || [ "$PP_FAILS" -ne 0 ] || [ "$PP_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_proximity_pulse" "$((PP_PASSES + PP_FAILS))" "$PP_FAILS" "$((PP_END - PP_START))" "FALLA (exit=$PP_CODE fail=$PP_FAILS script_error=$PP_SCRIPTERR)"
	cp "$PP_LOG" "/tmp/run_tests-proximity-pulse.log"
	echo "  registro de la falla: /tmp/run_tests-proximity-pulse.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_proximity_pulse" "$PP_PASSES" "0" "$((PP_END - PP_START))" "OK"
fi
rm -f "$PP_LOG"
# Base Quaternius (Paso 4 — cuerpos y animación, ruta aprobada
# por Sr. Stone el 2026-12-20): la Universal Animation Library
# (CC0) carga sobre el esqueleto base del proyecto y reproduce
# la locomoción (Idle/Walk/Jog/Sprint/Crouch) por AnimationPlayer
# y por AnimationTree.
QT_LOG="$(mktemp)"
QT_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_quaternius.tscn" > "$QT_LOG" 2>&1
QT_CODE=$?
QT_END=$(date +%s)
QT_PASSES=$(grep -c "^PASS " "$QT_LOG" || true)
QT_FAILS=$(grep -c "^FAIL " "$QT_LOG" || true)
QT_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$QT_LOG" || true)
if [ "$QT_CODE" -ne 0 ] || [ "$QT_FAILS" -ne 0 ] || [ "$QT_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_quaternius" "$((QT_PASSES + QT_FAILS))" "$QT_FAILS" "$((QT_END - QT_START))" "FALLA (exit=$QT_CODE fail=$QT_FAILS script_error=$QT_SCRIPTERR)"
	cp "$QT_LOG" "/tmp/run_tests-quaternius.log"
	echo "  registro de la falla: /tmp/run_tests-quaternius.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_quaternius" "$QT_PASSES" "0" "$((QT_END - QT_START))" "OK"
fi
rm -f "$QT_LOG"
# Avisos según el dispositivo (Paso 2, punto 2 — la capa de
# retroalimentación): los prompts del HUD muestran el glifo
# del dispositivo en uso, derivado del InputMap real; en
# teclado el texto sale idéntico (huella dorada intacta).
IP_LOG="$(mktemp)"
IP_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_input_prompts.tscn" > "$IP_LOG" 2>&1
IP_CODE=$?
IP_END=$(date +%s)
IP_PASSES=$(grep -c "^PASS " "$IP_LOG" || true)
IP_FAILS=$(grep -c "^FAIL " "$IP_LOG" || true)
IP_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$IP_LOG" || true)
if [ "$IP_CODE" -ne 0 ] || [ "$IP_FAILS" -ne 0 ] || [ "$IP_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_input_prompts" "$((IP_PASSES + IP_FAILS))" "$IP_FAILS" "$((IP_END - IP_START))" "FALLA (exit=$IP_CODE fail=$IP_FAILS script_error=$IP_SCRIPTERR)"
	cp "$IP_LOG" "/tmp/run_tests-input-prompts.log"
	echo "  registro de la falla: /tmp/run_tests-input-prompts.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_input_prompts" "$IP_PASSES" "0" "$((IP_END - IP_START))" "OK"
fi
rm -f "$IP_LOG"
# Estados con imagen y sonido (Paso 2, punto 3 — la capa de
# retroalimentación): la salud se lee en la viñeta fría que
# respira/late y el estado del Banco en el marco cálido por
# régimen, con señales sonoras solo en las transiciones; las
# etiquetas del HUD quedan como apoyo (huella dorada intacta).
SF_LOG="$(mktemp)"
SF_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_state_feedback.tscn" > "$SF_LOG" 2>&1
SF_CODE=$?
SF_END=$(date +%s)
SF_PASSES=$(grep -c "^PASS " "$SF_LOG" || true)
SF_FAILS=$(grep -c "^FAIL " "$SF_LOG" || true)
SF_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$SF_LOG" || true)
if [ "$SF_CODE" -ne 0 ] || [ "$SF_FAILS" -ne 0 ] || [ "$SF_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_state_feedback" "$((SF_PASSES + SF_FAILS))" "$SF_FAILS" "$((SF_END - SF_START))" "FALLA (exit=$SF_CODE fail=$SF_FAILS script_error=$SF_SCRIPTERR)"
	cp "$SF_LOG" "/tmp/run_tests-state-feedback.log"
	echo "  registro de la falla: /tmp/run_tests-state-feedback.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_state_feedback" "$SF_PASSES" "0" "$((SF_END - SF_START))" "OK"
fi
rm -f "$SF_LOG"
# Menú principal nuevo (2026-12-20): los cinco botones reales
# sobre la imagen oficial de las banderas CBDC, CAMPAÑA con
# sus dos opciones (solitario / cooperativo en desarrollo),
# los paneles honestos de ONLINE y WALLET, y SETTINGS con
# ajustes aplicados de verdad (volumen, sensibilidad, calidad).
MN_LOG="$(mktemp)"
MN_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_menu.tscn" > "$MN_LOG" 2>&1
MN_CODE=$?
MN_END=$(date +%s)
MN_PASSES=$(grep -c "^PASS " "$MN_LOG" || true)
MN_FAILS=$(grep -c "^FAIL " "$MN_LOG" || true)
MN_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$MN_LOG" || true)
if [ "$MN_CODE" -ne 0 ] || [ "$MN_FAILS" -ne 0 ] || [ "$MN_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_menu" "$((MN_PASSES + MN_FAILS))" "$MN_FAILS" "$((MN_END - MN_START))" "FALLA (exit=$MN_CODE fail=$MN_FAILS script_error=$MN_SCRIPTERR)"
	cp "$MN_LOG" "/tmp/run_tests-menu.log"
	echo "  registro de la falla: /tmp/run_tests-menu.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_menu" "$MN_PASSES" "0" "$((MN_END - MN_START))" "OK"
fi
rm -f "$MN_LOG"
# Arreglos del playtest 2026-12-20 (Paquete 1): la pose visual
# agachada contra el suelo, la salida rotada de los escondites,
# el cierre diferido de las puertas de persecución, el cruce
# validado de las ventanas y el EMP contra sensores de suelo
# (con su regla de no gastar la carga sin blancos).
PF_LOG="$(mktemp)"
PF_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_playtest_fixes.tscn" > "$PF_LOG" 2>&1
PF_CODE=$?
PF_END=$(date +%s)
PF_PASSES=$(grep -c "^PASS " "$PF_LOG" || true)
PF_FAILS=$(grep -c "^FAIL " "$PF_LOG" || true)
PF_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$PF_LOG" || true)
if [ "$PF_CODE" -ne 0 ] || [ "$PF_FAILS" -ne 0 ] || [ "$PF_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_playtest_fixes" "$((PF_PASSES + PF_FAILS))" "$PF_FAILS" "$((PF_END - PF_START))" "FALLA (exit=$PF_CODE fail=$PF_FAILS script_error=$PF_SCRIPTERR)"
	cp "$PF_LOG" "/tmp/run_tests-playtest-fixes.log"
	echo "  registro de la falla: /tmp/run_tests-playtest-fixes.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_playtest_fixes" "$PF_PASSES" "0" "$((PF_END - PF_START))" "OK"
fi
rm -f "$PF_LOG"
# La aparición de THE BANKER (Paso 4, OPCIÓN A): su cuerpo
# sobre el esqueleto base instancia y anima, su puerta tiene
# los dos estados, la presentación corre de principio a fin
# sin combate y sin repetir, y la puerta se sella al cierre.
BK_LOG="$(mktemp)"
BK_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_banker_presentation.tscn" > "$BK_LOG" 2>&1
BK_CODE=$?
BK_END=$(date +%s)
BK_PASSES=$(grep -c "^PASS " "$BK_LOG" || true)
BK_FAILS=$(grep -c "^FAIL " "$BK_LOG" || true)
BK_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$BK_LOG" || true)
if [ "$BK_CODE" -ne 0 ] || [ "$BK_FAILS" -ne 0 ] || [ "$BK_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_banker_pres" "$((BK_PASSES + BK_FAILS))" "$BK_FAILS" "$((BK_END - BK_START))" "FALLA (exit=$BK_CODE fail=$BK_FAILS script_error=$BK_SCRIPTERR)"
	cp "$BK_LOG" "/tmp/run_tests-banker.log"
	echo "  registro de la falla: /tmp/run_tests-banker.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_banker_pres" "$BK_PASSES" "0" "$((BK_END - BK_START))" "OK"
fi
rm -f "$BK_LOG"
# El Banker sobre la entidad que persigue (FOCO ESTÉTICO
# 100 %, partida 1 de la cola, 2026-12-21): la entidad de
# persecución se ve como The Banker, la cápsula negra
# desapareció, y el cuerpo anda liderando con el frente.
BC_LOG="$(mktemp)"
BC_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_banker_chase_visual.tscn" > "$BC_LOG" 2>&1
BC_CODE=$?
BC_END=$(date +%s)
BC_PASSES=$(grep -c "^PASS " "$BC_LOG" || true)
BC_FAILS=$(grep -c "^FAIL " "$BC_LOG" || true)
BC_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$BC_LOG" || true)
if [ "$BC_CODE" -ne 0 ] || [ "$BC_FAILS" -ne 0 ] || [ "$BC_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_banker_chase" "$((BC_PASSES + BC_FAILS))" "$BC_FAILS" "$((BC_END - BC_START))" "FALLA (exit=$BC_CODE fail=$BC_FAILS script_error=$BC_SCRIPTERR)"
	cp "$BC_LOG" "/tmp/run_tests-banker-chase.log"
	echo "  registro de la falla: /tmp/run_tests-banker-chase.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_banker_chase" "$BC_PASSES" "0" "$((BC_END - BC_START))" "OK"
fi
rm -f "$BC_LOG"
# Locomoción Quaternius del jugador (Paso 4, paso 1 — conectar
# la locomoción al jugador): el cuerpo animado responde al
# estado real del controlador (Idle/Walk/Jog/Sprint/Crouch) y
# los pies quedan plantados (fondo >= −0,05 m) de pie,
# corriendo y agachado, medido sobre el jugador real.
LC_LOG="$(mktemp)"
LC_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_locomocion.tscn" > "$LC_LOG" 2>&1
LC_CODE=$?
LC_END=$(date +%s)
LC_PASSES=$(grep -c "^PASS " "$LC_LOG" || true)
LC_FAILS=$(grep -c "^FAIL " "$LC_LOG" || true)
LC_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$LC_LOG" || true)
if [ "$LC_CODE" -ne 0 ] || [ "$LC_FAILS" -ne 0 ] || [ "$LC_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_locomocion" "$((LC_PASSES + LC_FAILS))" "$LC_FAILS" "$((LC_END - LC_START))" "FALLA (exit=$LC_CODE fail=$LC_FAILS script_error=$LC_SCRIPTERR)"
	cp "$LC_LOG" "/tmp/run_tests-locomocion.log"
	echo "  registro de la falla: /tmp/run_tests-locomocion.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_locomocion" "$LC_PASSES" "0" "$((LC_END - LC_START))" "OK"
fi
rm -f "$LC_LOG"
# Disparos al mundo (Paquete 6, decisión de Sr. Stone
# 2026-12-20): cámaras destruidas que dejan de detectar,
# la bala dorada (separada, ciega 7 s solo la vista, se
# gasta una vez; la normal jamás afecta al Banco) y las
# cadenas que solo un disparo rompe, con su contenido.
DM_LOG="$(mktemp)"
DM_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_disparos_mundo.tscn" > "$DM_LOG" 2>&1
DM_CODE=$?
DM_END=$(date +%s)
DM_PASSES=$(grep -c "^PASS " "$DM_LOG" || true)
DM_FAILS=$(grep -c "^FAIL " "$DM_LOG" || true)
DM_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$DM_LOG" || true)
if [ "$DM_CODE" -ne 0 ] || [ "$DM_FAILS" -ne 0 ] || [ "$DM_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_disparos_mundo" "$((DM_PASSES + DM_FAILS))" "$DM_FAILS" "$((DM_END - DM_START))" "FALLA (exit=$DM_CODE fail=$DM_FAILS script_error=$DM_SCRIPTERR)"
	cp "$DM_LOG" "/tmp/run_tests-disparos-mundo.log"
	echo "  registro de la falla: /tmp/run_tests-disparos-mundo.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_disparos_mundo" "$DM_PASSES" "0" "$((DM_END - DM_START))" "OK"
fi
rm -f "$DM_LOG"
# Salto de ventana ANIMADO (dictado de Sr. Stone 2026-12-20:
# el cruce deja de ser un teletransporte y pasa a ser un
# movimiento continuo a través del vano, como en Dead by
# Daylight): trayectoria muestreada por el vano con su arco,
# duraciones del estudio DbD (0,5/0,9/1,5 s), compromiso
# total durante el salto y la cancelación por aterrizaje
# bloqueado intacta en el nivel real.
VA_LOG="$(mktemp)"
VA_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_vault_animado.tscn" > "$VA_LOG" 2>&1
VA_CODE=$?
VA_END=$(date +%s)
VA_PASSES=$(grep -c "^PASS " "$VA_LOG" || true)
VA_FAILS=$(grep -c "^FAIL " "$VA_LOG" || true)
VA_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$VA_LOG" || true)
if [ "$VA_CODE" -ne 0 ] || [ "$VA_FAILS" -ne 0 ] || [ "$VA_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_vault_animado" "$((VA_PASSES + VA_FAILS))" "$VA_FAILS" "$((VA_END - VA_START))" "FALLA (exit=$VA_CODE fail=$VA_FAILS script_error=$VA_SCRIPTERR)"
	cp "$VA_LOG" "/tmp/run_tests-vault-animado.log"
	echo "  registro de la falla: /tmp/run_tests-vault-animado.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_vault_animado" "$VA_PASSES" "0" "$((VA_END - VA_START))" "OK"
fi
rm -f "$VA_LOG"
# Puertas de armario animadas (dictado 2026-12-20): los
# escondites con puertas del Bloque 001 abren y cierran sus
# hojas al entrar y al salir, con el estado del jugador
# aplicado en el mismo frame de siempre.
LD_LOG="$(mktemp)"
LD_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_locker_doors.tscn" > "$LD_LOG" 2>&1
LD_CODE=$?
LD_END=$(date +%s)
LD_PASSES=$(grep -c "^PASS " "$LD_LOG" || true)
LD_FAILS=$(grep -c "^FAIL " "$LD_LOG" || true)
LD_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$LD_LOG" || true)
if [ "$LD_CODE" -ne 0 ] || [ "$LD_FAILS" -ne 0 ] || [ "$LD_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_locker_doors" "$((LD_PASSES + LD_FAILS))" "$LD_FAILS" "$((LD_END - LD_START))" "FALLA (exit=$LD_CODE fail=$LD_FAILS script_error=$LD_SCRIPTERR)"
	cp "$LD_LOG" "/tmp/run_tests-locker-doors.log"
	echo "  registro de la falla: /tmp/run_tests-locker-doors.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_locker_doors" "$LD_PASSES" "0" "$((LD_END - LD_START))" "OK"
fi
rm -f "$LD_LOG"
# Miss Bunny (Paso 4, construcción del personaje): su cuerpo
# sobre el esqueleto base con las piezas de su imagen oficial,
# el ojo-vórtice que se traga los proyectiles sin que ella
# reciba daño (con su línea verbatim al segundo disparo) y su
# recepción del Bloque 001 con el guion cerrado — en unidad y
# dentro del nivel real.
MB_LOG="$(mktemp)"
MB_START=$(date +%s)
timeout 180 "$GODOT" --headless --path . "res://tools/test_miss_bunny.tscn" > "$MB_LOG" 2>&1
MB_CODE=$?
MB_END=$(date +%s)
MB_PASSES=$(grep -c "^PASS " "$MB_LOG" || true)
MB_FAILS=$(grep -c "^FAIL " "$MB_LOG" || true)
MB_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$MB_LOG" || true)
if [ "$MB_CODE" -ne 0 ] || [ "$MB_FAILS" -ne 0 ] || [ "$MB_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_miss_bunny" "$((MB_PASSES + MB_FAILS))" "$MB_FAILS" "$((MB_END - MB_START))" "FALLA (exit=$MB_CODE fail=$MB_FAILS script_error=$MB_SCRIPTERR)"
	cp "$MB_LOG" "/tmp/run_tests-miss_bunny.log"
	echo "  registro de la falla: /tmp/run_tests-miss_bunny.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_miss_bunny" "$MB_PASSES" "0" "$((MB_END - MB_START))" "OK"
fi
rm -f "$MB_LOG"
# Tramo de llegada al Bloque 001 (el exterior, el portón y el
# Salón Redondo): la escena carga con su conexión al 001, el
# punto de Miss Bunny está en la entrada de todo, las verjas y
# la puerta se abren, el globo y los seis colosos están en su
# sitio, no hay sistemas de bloque y un cuerpo de prueba camina
# el tramo entero hasta el umbral.
TA_LOG="$(mktemp)"
TA_START=$(date +%s)
timeout 300 "$GODOT" --headless --path . "res://tools/test_arrival_001.tscn" > "$TA_LOG" 2>&1
TA_CODE=$?
TA_END=$(date +%s)
TA_PASSES=$(grep -c "^PASS " "$TA_LOG" || true)
TA_FAILS=$(grep -c "^FAIL " "$TA_LOG" || true)
TA_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$TA_LOG" || true)
if [ "$TA_CODE" -ne 0 ] || [ "$TA_FAILS" -ne 0 ] || [ "$TA_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_arrival_001" "$((TA_PASSES + TA_FAILS))" "$TA_FAILS" "$((TA_END - TA_START))" "FALLA (exit=$TA_CODE fail=$TA_FAILS script_error=$TA_SCRIPTERR)"
	cp "$TA_LOG" "/tmp/run_tests-arrival_001.log"
	echo "  registro de la falla: /tmp/run_tests-arrival_001.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_arrival_001" "$TA_PASSES" "0" "$((TA_END - TA_START))" "OK"
fi
rm -f "$TA_LOG"
# Vault de ventana del KILLER (dictado de Sr. Stone
# 2026-12-21): en persecución, el Banco cruza la ventana
# por el vano a 1,7 s (constantes universales DbD), sin
# atacar durante el cruce y con trayectoria continua —
# REGLAS-TRAVESIA-Y-AGACHARSE-2026-12-21 §1.3.
KV_LOG="$(mktemp)"
KV_START=$(date +%s)
timeout 180 "$GODOT" --headless --path . "res://tools/test_killer_vault.tscn" > "$KV_LOG" 2>&1
KV_CODE=$?
KV_END=$(date +%s)
KV_PASSES=$(grep -c "^PASS " "$KV_LOG" || true)
KV_FAILS=$(grep -c "^FAIL " "$KV_LOG" || true)
KV_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$KV_LOG" || true)
if [ "$KV_CODE" -ne 0 ] || [ "$KV_FAILS" -ne 0 ] || [ "$KV_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_killer_vault" "$((KV_PASSES + KV_FAILS))" "$KV_FAILS" "$((KV_END - KV_START))" "FALLA (exit=$KV_CODE fail=$KV_FAILS script_error=$KV_SCRIPTERR)"
	cp "$KV_LOG" "/tmp/run_tests-killer-vault.log"
	echo "  registro de la falla: /tmp/run_tests-killer-vault.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_killer_vault" "$KV_PASSES" "0" "$((KV_END - KV_START))" "OK"
fi
rm -f "$KV_LOG"
# Apuntar con las pistolas (decisión de Sr. Stone, 2026-12-21:
# L2 apunta, R2 dispara): sin pistola en mano el gesto no hace
# nada; con pistola, el estado de apuntar entra y sale, la
# cámara se cierra sobre el hombro y vuelve, la velocidad
# queda topada a caminar y la retícula del HUD se enciende y
# se apaga.
AIM_LOG="$(mktemp)"
AIM_START=$(date +%s)
timeout 120 "$GODOT" --headless --path . "res://tools/test_aim.tscn" > "$AIM_LOG" 2>&1
AIM_CODE=$?
AIM_END=$(date +%s)
AIM_PASSES=$(grep -c "^PASS " "$AIM_LOG" || true)
AIM_FAILS=$(grep -c "^FAIL " "$AIM_LOG" || true)
AIM_SCRIPTERR=$(grep -c "SCRIPT ERROR" "$AIM_LOG" || true)
if [ "$AIM_CODE" -ne 0 ] || [ "$AIM_FAILS" -ne 0 ] || [ "$AIM_SCRIPTERR" -ne 0 ]; then
	printf "%-16s %10s %7s %7ss %s\n" "test_aim" "$((AIM_PASSES + AIM_FAILS))" "$AIM_FAILS" "$((AIM_END - AIM_START))" "FALLA (exit=$AIM_CODE fail=$AIM_FAILS script_error=$AIM_SCRIPTERR)"
	cp "$AIM_LOG" "/tmp/run_tests-aim.log"
	echo "  registro de la falla: /tmp/run_tests-aim.log"
	TOTAL_FAIL=1
else
	printf "%-16s %10s %7s %7ss %s\n" "test_aim" "$AIM_PASSES" "0" "$((AIM_END - AIM_START))" "OK"
fi
rm -f "$AIM_LOG"
if [ "$TOTAL_FAIL" -ne 0 ]; then
	echo "SUITE: FALLO"
	exit 1
fi
echo "SUITE: VERDE"
exit 0
