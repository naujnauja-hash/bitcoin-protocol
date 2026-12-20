# Miss Bunny Visual Pipeline

Incluye:
- Blender 4.x: generador procedural de una base visual editable.
- Godot 4: controlador básico de movimiento visual.

Uso:
1. Abre Blender 4.x > Scripting.
2. Ejecuta blender/miss_bunny_generator.py.
3. Se guarda MissBunny_visual_foundation.blend en la carpeta de trabajo de Blender.
4. Refina la geometría con sculpting, retopología y UVs.
5. Exporta el personaje como glTF 2.0 (.glb) e impórtalo en Godot.

Límite técnico:
Este código crea una base procedural con volúmenes, máscara, orejas, grietas,
corsé, falda, cabello, materiales, cámara e iluminación. No reconstruye fielmente
la fotografía ni produce por sí solo un modelo AAA, topología final, UVs,
texturas fotográficas, rig humanoide completo o animaciones de captura de movimiento.
Para ese acabado hacen falta modelado/escultura, retopología, texturizado y rigging.
