class_name TestBody
extends CharacterBody3D
## Cuerpo de prueba para la matriz de percepción (test_perception):
## una cápsula de jugador exacta (r=0,35, h=1,8, origen en los
## pies) sin controlador — el jugador real descansa con el origen
## a ~0,89 m y su controlador reescribe is_crouching cada frame,
## así que la geometría fina de muestras se mide con este cuerpo
## y la integración con el jugador real se prueba en la parte C
## (el nivel 001 entero) y en test_fallos_03.

var is_crouching := false
var is_hiding := false
