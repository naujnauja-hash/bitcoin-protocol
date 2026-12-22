# Etapa 2 — Escultura high poly de The Banker (ESPECIFICACION-BANQUERO-AAA-2026-12-22.md)
# Blender 4.2, gratis. Parte del blockout medido de la Etapa 1 (Banker_Blockout_Etapa1_v1.blend):
# unifica los volumenes en una sola masa esculpible (remesh por voxeles), anade los volumenes
# faciales de la ficha (nariz ancha, arco de cejas, orejas completas, mandibula) y aplica pases
# de escultura programatica medibles: papada con su pliegue, mejillas, pliegues abdominales,
# pliegues de cuello, cuencas de ojos y comisuras de la sonrisa arrogante.
# Sin ropa ni accesorios (etapas 6 y 7). Sin ojos/dientes como piezas (van en la arquitectura
# FACE de etapas posteriores); aqui se esculpen sus cuencas y volumenes.
# Frente del personaje = -Y. Todo en metros.
import bpy, math, json, os
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
SRC = os.path.join(HERE, "Banker_Blockout_Etapa1_v1.blend")
OUTDIR = os.path.join(ROOT, "RENDERS", "etapa2-escultura")
os.makedirs(OUTDIR, exist_ok=True)

bpy.ops.wm.open_mainfile(filepath=SRC)
scene = bpy.context.scene

body_col = bpy.data.collections["BODY"]
base_objs = list(body_col.objects)

# --- volumenes faciales nuevos (se fusionan en la masa unica) ---
def ellipsoid(name, loc, radii, segs=48, rings=32):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=segs, ring_count=rings, location=loc)
    ob = bpy.context.active_object
    ob.name = name
    ob.scale = radii
    bpy.ops.object.transform_apply(scale=True)
    for p in ob.data.polygons:
        p.use_smooth = True
    for c in list(ob.users_collection):
        c.objects.unlink(ob)
    body_col.objects.link(ob)
    return ob

# Nariz ancha y redondeada con base amplia (ficha seccion 2)
ellipsoid("Sculpt_Nose", (0, -0.118, 1.662), (0.034, 0.030, 0.040))
# Arco de cejas grueso (volumen bajo el que iran las cejas de la etapa de cara)
ellipsoid("Sculpt_Brow", (0, -0.104, 1.738), (0.098, 0.028, 0.020))
# Orejas completas
for s, sx in (("L", -1), ("R", 1)):
    ellipsoid(f"Sculpt_Ear_{s}", (sx * 0.140, 0.004, 1.682), (0.016, 0.034, 0.048))
# Mandibula ancha bajo la papada (volumen de soporte, la papada la cubre)
ellipsoid("Sculpt_Jaw", (0, -0.030, 1.600), (0.118, 0.100, 0.055))

# --- unificar: join + remesh por voxeles = una sola masa esculpible ---
bpy.ops.object.select_all(action='DESELECT')
for ob in body_col.objects:
    ob.select_set(True)
bpy.context.view_layer.objects.active = body_col.objects[0]
bpy.ops.object.join()
sculpt = bpy.context.active_object
sculpt.name = "Banker_Sculpt_HighPoly"
sculpt.data.remesh_voxel_size = 0.0075
sculpt.data.use_remesh_fix_poles = True
bpy.ops.object.voxel_remesh()
for p in sculpt.data.polygons:
    p.use_smooth = True
verts_base = len(sculpt.data.vertices)
print("REMESH OK verts:", verts_base)

# --- pases de escultura programatica (desplazamiento a lo largo de la normal, pesos gaussianos) ---
me = sculpt.data
me.calc_loop_triangles()

def gauss(d2, sigma):
    return math.exp(-d2 / (2.0 * sigma * sigma))

def displace(center, sigma, depth, front_only=False, axis_mask=None):
    """depth>0 empuja hacia fuera; depth<0 hunde (pliegues/cuencas)."""
    c = Vector(center)
    moved = 0
    for v in me.vertices:
        p = v.co
        if front_only and p.y > -0.02:
            continue
        d = p - c
        if axis_mask:
            d = Vector((d.x * axis_mask[0], d.y * axis_mask[1], d.z * axis_mask[2]))
        w = gauss(d.length_squared, sigma)
        if w < 0.01:
            continue
        v.co = p + v.normal * (depth * w)
        moved += 1
    return moved

def crease_band(z_center, y_front_max, depth, sigma_z=0.012, x_half=0.30):
    """Pliegue horizontal: hunde los vertices frontales cerca de z_center."""
    moved = 0
    for v in me.vertices:
        p = v.co
        if p.y > y_front_max or abs(p.x) > x_half:
            continue
        w = gauss((p.z - z_center) ** 2, sigma_z)
        if w < 0.01:
            continue
        v.co = p + v.normal * (-depth * w)
        moved += 1
    return moved

log = {}
# Cuencas de los ojos (bajo el arco de cejas)
for s, sx in (("L", -1), ("R", 1)):
    log[f"cuenca_ojo_{s}"] = displace((sx * 0.052, -0.112, 1.700), 0.020, -0.006)
# Pliegue de la papada (compresion bajo la mandibula) y segundo pliegue de cuello
log["pliegue_papada"] = crease_band(1.560, -0.03, 0.007, sigma_z=0.010, x_half=0.13)
log["pliegue_cuello"] = crease_band(1.520, -0.02, 0.005, sigma_z=0.010, x_half=0.12)
# Pliegues abdominales: dos bandas sobre la panza prominente (ficha: abdomen con pliegues)
log["pliegue_abdomen_1"] = crease_band(1.045, -0.10, 0.009, sigma_z=0.014, x_half=0.30)
log["pliegue_abdomen_2"] = crease_band(0.955, -0.08, 0.007, sigma_z=0.014, x_half=0.28)
# Comisuras de la sonrisa arrogante: leve elevacion asimetrica (derecha mas alta)
log["comisura_L"] = displace((-0.055, -0.118, 1.618), 0.016, 0.0035)
log["comisura_R"] = displace((0.055, -0.118, 1.622), 0.016, 0.0045)
# Surco de la sonrisa (linea de boca)
log["linea_boca"] = crease_band(1.617, -0.10, 0.0035, sigma_z=0.006, x_half=0.055)
# Pliegues nasolabiales
for s, sx in (("L", -1), ("R", 1)):
    log[f"nasolabial_{s}"] = displace((sx * 0.048, -0.120, 1.640), 0.014, -0.003)

me.update()
print("ESCULTURA:", json.dumps(log, ensure_ascii=False))

# Material neutro de escultura (solo lectura de volumen/luz; el texturizado PBR es la Etapa 5)
for m in list(sculpt.data.materials):
    sculpt.data.materials.pop()
mat = bpy.data.materials.get("Blockout_Gris") or bpy.data.materials.new("Escultura_Gris")
sculpt.data.materials.append(mat)

# --- verificacion de medidas sobre la malla esculpida real ---
bb = [sculpt.matrix_world @ Vector(c) for c in sculpt.bound_box]
height = max(v.z for v in bb) - min(v.z for v in bb)
width = max(v.x for v in bb) - min(v.x for v in bb)
# Circunferencia abdominal: seccion horizontal a z=1.16, perimetro de la envoltura convexa (monotone chain)
import bmesh
bm = bmesh.new(); bm.from_mesh(me)
sec = sorted({(round(v.co.x, 4), round(v.co.y, 4)) for v in bm.verts if abs(v.co.z - 1.16) < 0.004})
bm.free()
per = None
if len(sec) > 8:
    def cross(o, a, b):
        return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])
    lower = []
    for p in sec:
        while len(lower) >= 2 and cross(lower[-2], lower[-1], p) <= 0:
            lower.pop()
        lower.append(p)
    upper = []
    for p in reversed(sec):
        while len(upper) >= 2 and cross(upper[-2], upper[-1], p) <= 0:
            upper.pop()
        upper.append(p)
    hull = lower[:-1] + upper[:-1]
    per = sum(math.hypot(hull[(i + 1) % len(hull)][0] - hull[i][0], hull[(i + 1) % len(hull)][1] - hull[i][1]) for i in range(len(hull)))
report = {
    "etapa": "2 - Escultura high poly",
    "base": "Banker_Blockout_Etapa1_v1.blend (Etapa 1, medidas 8/8)",
    "vertices_remesh": verts_base,
    "vertices_final": len(me.vertices),
    "caras_final": len(me.polygons),
    "altura_m_medida": round(height, 4),
    "ancho_total_m": round(width, 4),
    "circunferencia_abdominal_aprox_m": (round(per, 3) if per else None),
    "pases_vertices_tocados": log,
    "nota": "Masa unica unificada por remesh de voxeles 0.0075 m; volumenes faciales fusionados (nariz, cejas, orejas, mandibula); pliegues por desplazamiento gaussiano medido. Retopologia, UV y PBR son etapas 3-5.",
}
with open(os.path.join(OUTDIR, "medidas-escultura.json"), "w") as f:
    json.dump(report, f, indent=2, ensure_ascii=False)
print("MEDIDAS ESCULTURA:", json.dumps({k: report[k] for k in ("vertices_final", "caras_final", "altura_m_medida")}, ensure_ascii=False))

# Guardar el .blend ANTES de renderizar (una interrupcion no debe perder la escultura)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "Banker_Sculpt_Etapa2_v1.blend"))
print("BLEND GUARDADO (pre-renders)")

# --- renders de aprobacion (presentacion de la especificacion, Cycles con denoising, AgX) ---
# Nota de entorno: 1024x1024 a 64 muestras adaptativas (la especificacion pide 2048/128;
# en esta VM 2048/128 tarda ~12 min por vista y una corrida completa ya se perdio por
# interrupcion del entorno; se deja constancia en el documento de la etapa).
scene.render.engine = 'CYCLES'
scene.cycles.samples = 64
scene.cycles.use_denoising = True
scene.cycles.use_adaptive_sampling = True
scene.render.resolution_x = 1024
scene.render.resolution_y = 1024
scene.view_settings.view_transform = 'AgX'
cam = bpy.data.objects.get("Cam")
cam_data = cam.data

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
    scene.render.filepath = os.path.join(OUTDIR, f"escultura-{name}.png")
    bpy.ops.render.render(write_still=True)
    print("RENDER OK:", name, flush=True)

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "Banker_Sculpt_Etapa2_v1.blend"))
print("BLEND GUARDADO (final)")
