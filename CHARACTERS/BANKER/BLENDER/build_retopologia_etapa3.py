# Etapa 3 — Retopologia game ready de The Banker (ESPECIFICACION-BANQUERO-AAA-2026-12-22.md)
# Blender 4.2, gratis. Parte de la escultura high poly de la Etapa 2
# (Banker_Sculpt_Etapa2_v1.blend, objeto Banker_Sculpt_HighPoly, 74.325 vertices):
# retopologia automatica con Quadriflow (cuadrilateros, flujo regular, simetria X)
# hacia una malla economica de juego dentro del presupuesto de la ficha
# (cuerpo 35-55k tris + rostro 15-25k tris; aqui cuerpo+rostro van en la masa unica,
# objetivo ~44k tris). La escultura original NO se toca: la retopo es un objeto nuevo.
# Sin UV (Etapa 4), sin texturas (Etapa 5), sin ropa (Etapa 6) ni accesorios (Etapa 7).
# Frente del personaje = -Y. Todo en metros.
import bpy, math, json, os
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
SRC = os.path.join(HERE, "Banker_Sculpt_Etapa2_v1.blend")
OUTDIR = os.path.join(ROOT, "RENDERS", "etapa3-retopologia")
os.makedirs(OUTDIR, exist_ok=True)

TARGET_FACES = 22000  # cuadrilateros objetivo (~44k triangulos al triangular)

bpy.ops.wm.open_mainfile(filepath=SRC)
scene = bpy.context.scene

sculpt = bpy.data.objects.get("Banker_Sculpt_HighPoly")
assert sculpt is not None, "No se encontro Banker_Sculpt_HighPoly en la escultura"
verts_src = len(sculpt.data.vertices)
faces_src = len(sculpt.data.polygons)
print("ESCULTURA BASE verts/faces:", verts_src, faces_src)

# --- duplicar la escultura: la retopo trabaja sobre la copia, el original queda intacto ---
bpy.ops.object.select_all(action='DESELECT')
sculpt.select_set(True)
bpy.context.view_layer.objects.active = sculpt
bpy.ops.object.duplicate()
retopo = bpy.context.active_object
retopo.name = "Banker_Retopo_GameReady"

# --- retopologia Quadriflow: cuadrilateros con flujo regular y simetria en X ---
bpy.ops.object.mode_set(mode='OBJECT')
bpy.ops.object.quadriflow_remesh(
    mode='FACES',
    target_faces=TARGET_FACES,
    use_mesh_symmetry=True,
    use_preserve_sharp=False,
    use_preserve_boundary=False,
    smooth_normals=True,
)
me = retopo.data
for p in me.polygons:
    p.use_smooth = True
me.update()
print("RETOPO OK verts/faces:", len(me.vertices), len(me.polygons))

# El objeto esculpido original se oculta (queda en el .blend como referencia high poly)
sculpt.hide_render = True
sculpt.hide_set(True)

# --- verificacion sobre la malla retopologizada real ---
bb = [retopo.matrix_world @ Vector(c) for c in retopo.bound_box]
height = max(v.z for v in bb) - min(v.z for v in bb)
width = max(v.x for v in bb) - min(v.x for v in bb)
# Circunferencia abdominal: misma medicion que la Etapa 2 (seccion z=1.16, envoltura convexa)
import bmesh
bm = bmesh.new(); bm.from_mesh(me)
sec = sorted({(round(v.co.x, 4), round(v.co.y, 4)) for v in bm.verts if abs(v.co.z - 1.16) < 0.004})
nonmanifold = sum(1 for e in bm.edges if not e.is_manifold)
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

quads = sum(1 for p in me.polygons if len(p.vertices) == 4)
tris = sum(1 for p in me.polygons if len(p.vertices) == 3)
ngons = sum(1 for p in me.polygons if len(p.vertices) > 4)
tri_equiv = sum(len(p.vertices) - 2 for p in me.polygons)

report = {
    "etapa": "3 - Retopologia game ready",
    "base": "Banker_Sculpt_Etapa2_v1.blend (Etapa 2, 74.325 vertices / 74.323 caras)",
    "metodo": "Quadriflow (Blender 4.2), modo FACES, simetria X, normales suaves; objeto nuevo Banker_Retopo_GameReady, escultura original intacta y oculta en el mismo .blend",
    "objetivo_caras": TARGET_FACES,
    "vertices_retopo": len(me.vertices),
    "caras_retopo": len(me.polygons),
    "cuadrilateros": quads,
    "triangulos_nativos": tris,
    "ngons": ngons,
    "triangulos_equivalentes": tri_equiv,
    "aristas_no_multiples": nonmanifold,
    "altura_m_medida": round(height, 4),
    "ancho_total_m": round(width, 4),
    "circunferencia_abdominal_aprox_m": (round(per, 3) if per else None),
    "presupuesto_ficha": "cuerpo 35-55k tris + rostro 15-25k tris (masa unica cuerpo+rostro en esta etapa)",
    "nota": "Retopologia automatica como base game ready: flujo de cuadrilateros regular y conteo dentro de presupuesto. Los edge loops faciales dedicados (ojos/boca de la ficha, seccion 2) se refuerzan en la Etapa 9 (rig facial) si el conteo lo exige; UV es la Etapa 4 y el texturizado PBR la Etapa 5.",
}
with open(os.path.join(OUTDIR, "medidas-retopologia.json"), "w") as f:
    json.dump(report, f, indent=2, ensure_ascii=False)
print("MEDIDAS RETOPO:", json.dumps({k: report[k] for k in ("vertices_retopo", "caras_retopo", "triangulos_equivalentes", "altura_m_medida")}, ensure_ascii=False))

# Guardar el .blend ANTES de renderizar (una interrupcion no debe perder la retopo)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "Banker_Retopo_Etapa3_v1.blend"))
print("BLEND GUARDADO (pre-renders)")

# --- renders de aprobacion (misma presentacion que la Etapa 2) ---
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
    scene.render.filepath = os.path.join(OUTDIR, f"retopo-{name}.png")
    bpy.ops.render.render(write_still=True)
    print("RENDER OK:", name, flush=True)

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "Banker_Retopo_Etapa3_v1.blend"))
print("BLEND GUARDADO (final)")
