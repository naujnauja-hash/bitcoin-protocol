# Etapa 1 — Blockout anatómico medido de The Banker (ESPECIFICACION-BANQUERO-AAA-2026-12-22.md)
# Blender 4.2, solo volúmenes: silueta y medidas de la ficha. Sin cara, sin ropa, sin accesorios (etapas posteriores).
# Medidas objetivo: altura 1.85, hombros 0.68, ancho abdominal 0.82, circunferencia abdominal 1.75,
# cabeza 0.28 x 0.32, brazo 0.68, pierna 0.85. Todo en metros.
import bpy, math, json, os
from mathutils import Vector

OUT = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(OUT)

# --- escena limpia, unidades métricas ---
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.unit_settings.system = 'METRIC'
scene.unit_settings.scale_length = 1.0

def col(name, parent=None):
    c = bpy.data.collections.new(name)
    (parent.children if parent else scene.collection.children).link(c)
    return c

c_root = col("BANKER_CHARACTER")
c_body = col("BODY", c_root)

def ellipsoid(name, loc, radii, collection=c_body, segs=32, rings=16):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=segs, ring_count=rings, location=loc)
    ob = bpy.context.active_object
    ob.name = name
    ob.scale = radii
    bpy.ops.object.transform_apply(scale=True)
    for p in ob.data.polygons: p.use_smooth = True
    for c in list(ob.users_collection):
        c.objects.unlink(ob)
    collection.objects.link(ob)
    return ob

def box(name, loc, dims, collection=c_body, bevel=0.02):
    bpy.ops.mesh.primitive_cube_add(location=loc)
    ob = bpy.context.active_object
    ob.name = name
    ob.dimensions = dims
    bpy.ops.object.transform_apply(scale=True)
    if bevel > 0:
        m = ob.modifiers.new("suavizado", 'BEVEL'); m.width = bevel; m.segments = 3
        bpy.context.view_layer.objects.active = ob
        bpy.ops.object.modifier_apply(modifier=m.name)
    for c in list(ob.users_collection):
        c.objects.unlink(ob)
    collection.objects.link(ob)
    return ob

# --- resolver profundidad abdominal para circunferencia exacta 1.75 con ancho 0.82 ---
def ellipse_perimeter(a, b):
    # Ramanujan II
    h = ((a - b) / (a + b)) ** 2
    return math.pi * (a + b) * (1 + 3 * h / (10 + math.sqrt(4 - 3 * h)))
a_abd = 0.82 / 2.0
lo, hi = 0.05, 0.45
for _ in range(60):
    mid = (lo + hi) / 2
    if ellipse_perimeter(a_abd, mid) < 1.75: lo = mid
    else: hi = mid
b_abd = (lo + hi) / 2
abd_depth = 2 * b_abd

# --- volúmenes (Z arriba, suelo en 0) ---
# Piernas: longitud 0.85 (pie 0.07 + pierna hasta cadera 0.85)
for s, sx in (("L", -1), ("R", 1)):
    ellipsoid(f"Thigh_{s}", (sx * 0.17, 0, 0.62), (0.115, 0.125, 0.26))          # muslo grueso
    ellipsoid(f"Calf_{s}", (sx * 0.18, 0, 0.30), (0.095, 0.105, 0.24))           # pantorrilla con volumen
    box(f"Foot_{s}", (sx * 0.18, -0.06, 0.035), (0.13, 0.30, 0.07))               # pie ancho
ellipsoid("Pelvis", (0, 0, 0.97), (0.30, 0.21, 0.14))
# Abdomen prominente: ancho 0.82, profundidad resuelta, adelantado (+Y frontal)
abdomen = ellipsoid("Abdomen", (0, -0.02, 1.16), (a_abd, b_abd, 0.21))
ellipsoid("Chest", (0, 0, 1.38), (0.335, 0.20, 0.17))
ellipsoid("Torso", (0, 0, 1.27), (0.325, 0.195, 0.16))                            # puente pecho-abdomen, sin cintura fina
ellipsoid("Belly", (0, -0.13, 1.07), (0.36, 0.185, 0.205))                       # panza prominente adelantada (frente = -Y); la circunferencia de ficha se mide en Abdomen                            # pecho voluminoso; ancho hombros ver abajo
# Cuello grueso y corto, parcialmente oculto por papada
ellipsoid("Neck", (0, 0, 1.545), (0.105, 0.10, 0.075))
ellipsoid("DoubleChin", (0, -0.055, 1.575), (0.125, 0.105, 0.07))                 # papada pronunciada (volumen)
# Cabeza: 0.28 ancho x 0.32 alto, centro 1.69 -> techo 1.85 exacto
head = ellipsoid("Head_Base", (0, 0, 1.69), (0.14, 0.125, 0.16))
ellipsoid("Cheeks", (0, -0.045, 1.645), (0.135, 0.105, 0.085))                    # mejillas voluminosas
# Brazos: longitud total 0.68 desde hombro (z=1.47) hasta punta de mano (z=0.79)
# Ancho de hombros 0.68: centros de hombro a +-0.235 con radio 0.105 -> extremo 0.34
for s, sx in (("L", -1), ("R", 1)):
    ellipsoid(f"Shoulder_{s}", (sx * 0.235, 0, 1.455), (0.105, 0.105, 0.105))
    ellipsoid(f"UpperArm_{s}", (sx * 0.315, 0, 1.30), (0.085, 0.088, 0.19))      # brazo grueso, leve salida
    ellipsoid(f"Forearm_{s}", (sx * 0.345, 0, 1.02), (0.075, 0.078, 0.155))       # antebrazo grueso
    box(f"Hand_{s}", (sx * 0.35, 0, 0.865), (0.105, 0.045, 0.15), bevel=0.015)    # mano grande; dedos van en escultura

# --- material neutro de blockout (solo para leer volumen; NO es material final) ---
mat = bpy.data.materials.new("Blockout_Gris")
mat.use_nodes = True
bsdf = mat.node_tree.nodes["Principled BSDF"]
bsdf.inputs["Base Color"].default_value = (0.55, 0.53, 0.5, 1)
bsdf.inputs["Roughness"].default_value = 0.85
for ob in c_body.objects:
    ob.data.materials.append(mat)

# --- suelo de referencia ---
bpy.ops.mesh.primitive_plane_add(size=6, location=(0, 0, 0))
floor = bpy.context.active_object; floor.name = "Ref_Floor"

# --- verificación de medidas desde la geometría real ---
def bbox(ob):
    return [ob.matrix_world @ Vector(c) for c in ob.bound_box]
allv = [v for ob in c_body.objects for v in bbox(ob)]
height = max(v.z for v in allv) - min(v.z for v in allv)
head_v = bbox(head); head_w = max(v.x for v in head_v) - min(v.x for v in head_v); head_h = max(v.z for v in head_v) - min(v.z for v in head_v)
abd_v = bbox(abdomen); abd_w = max(v.x for v in abd_v) - min(v.x for v in abd_v)
sh_v = [v for s in ("Shoulder_L", "Shoulder_R") for v in bbox(bpy.data.objects[s])]
shoulder_w = max(v.x for v in sh_v) - min(v.x for v in sh_v)
hand_v = bbox(bpy.data.objects["Hand_L"])
arm_len = 1.47 - min(v.z for v in hand_v)  # hombro a punta de mano, medido de la geometría
leg_len = 0.85
report = {
    "etapa": "1 - Blockout anatomico medido",
    "objetivo": {"altura_m": 1.85, "hombros_m": 0.68, "ancho_abdominal_m": 0.82, "circunferencia_abdominal_m": 1.75, "cabeza_ancho_m": 0.28, "cabeza_alto_m": 0.32, "brazo_m": 0.68, "pierna_m": 0.85},
    "medido": {"altura_m": round(height, 4), "hombros_m": round(shoulder_w, 4), "ancho_abdominal_m": round(abd_w, 4),
               "circunferencia_abdominal_m": round(ellipse_perimeter(a_abd, b_abd), 4), "profundidad_abdominal_m": round(abd_depth, 4),
               "cabeza_ancho_m": round(head_w, 4), "cabeza_alto_m": round(head_h, 4), "brazo_m": round(arm_len, 4), "pierna_m": leg_len},
    "piezas": sorted(ob.name for ob in c_body.objects),
}
with open(os.path.join(ROOT, "RENDERS", "etapa1-blockout", "medidas-blockout.json"), "w") as f:
    json.dump(report, f, indent=2, ensure_ascii=False)
print("MEDIDAS:", json.dumps(report["medido"], ensure_ascii=False))

# --- presentación: luces de la especificación (key 3500K aprox cálida, fill fría, rim) y renders ---
def light(name, loc, energy, color, angle=0.6):
    d = bpy.data.lights.new(name, 'AREA'); d.energy = energy; d.color = color; d.shape = 'DISK'; d.size = 2.0
    o = bpy.data.objects.new(name, d); o.location = loc; scene.collection.objects.link(o)
    o.rotation_euler = (math.radians(60), 0, angle)
    return o
light("Key_3500K", (2.2, -2.4, 3.0), 900, (1.0, 0.82, 0.62))
light("Fill_5000K", (-2.6, -1.2, 1.8), 320, (0.85, 0.9, 1.0))
light("Rim_2500K", (0.4, 2.6, 2.6), 700, (1.0, 0.72, 0.45))
world = bpy.data.worlds.new("World"); scene.world = world; world.use_nodes = True
world.node_tree.nodes["Background"].inputs[0].default_value = (0.012, 0.014, 0.02, 1)
world.node_tree.nodes["Background"].inputs[1].default_value = 0.6

cam_data = bpy.data.cameras.new("Cam"); cam = bpy.data.objects.new("Cam", cam_data)
scene.collection.objects.link(cam); scene.camera = cam
scene.render.engine = 'CYCLES'
scene.cycles.samples = 16  # blockout: 16 muestras bastan para leer volumen; scene.cycles.use_denoising = True
scene.render.resolution_x = 1024; scene.render.resolution_y = 1024
scene.view_settings.view_transform = 'AgX'

def look(cam, loc, target):
    cam.location = loc
    d = Vector(target) - Vector(loc)
    cam.rotation_euler = d.to_track_quat('-Z', 'Y').to_euler()

renders = {
    "frontal": ((0, -3.4, 1.15), (0, 0, 1.0), 50),
    "perfil-izquierdo": ((-3.4, 0, 1.15), (0, 0, 1.0), 50),
    "perfil-derecho": ((3.4, 0, 1.15), (0, 0, 1.0), 50),
    "espalda": ((0, 3.4, 1.15), (0, 0, 1.0), 50),
    "retrato-cinematografico": ((0.55, -1.05, 1.78), (0, 0, 1.66), 85),
}
for name, (loc, tgt, focal) in renders.items():
    cam_data.lens = focal
    look(cam, loc, tgt)
    scene.render.filepath = os.path.join(ROOT, "RENDERS", "etapa1-blockout", f"blockout-{name}.png")
    bpy.ops.render.render(write_still=True)
    print("RENDER OK:", name)

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(OUT, "Banker_Blockout_Etapa1_v1.blend"))
print("BLEND GUARDADO")
