# MISS BUNNY V2 — Procedural Visual Character Foundation

## Files
- `blender/miss_bunny_v2.py`: Blender 4.x procedural character builder.
- `godot/MissBunnyVisual.gd`: Godot 4 movement/visual driver.

## Run
1. Open Blender 4.x.
2. Go to Scripting, open `blender/miss_bunny_v2.py`, Run Script.
3. Blender saves `MissBunny_V2.blend` in its current project output directory.
4. Inspect the generated mesh and rig. The generated rig uses proximity weights and is a starting rig, not a production deformation rig.
5. Refine anatomy, topology and mask in Sculpt Mode; retopologize; unwrap UVs; bake/create texture maps.
6. Export the character collection as glTF 2.0 (.glb), then import into Godot 4.

## Honest production status
This V2 creates a more developed procedural base: lofted torso, limb geometry,
rabbit mask and ears, crack curves, corset seams, pleated skirt, hair curves,
jewelry, a starter humanoid armature, proximity-based weights, materials,
camera and lighting. It is not a finished photoreal AAA character. The source
photographs do not contain depth, hidden surfaces, topology or motion data.
Final quality requires artist-guided sculpting, retopology, UVs, high-resolution
texture painting/baking, corrective weights, cloth/hair simulation and authored
animation. The script intentionally does not claim to automate those artistic
steps completely.
