import bpy, math, random
from mathutils import Vector
from math import sin, cos, pi

# MISS BUNNY — procedural visual foundation, Blender 4.x
# Creates editable visual geometry/materials/stage. Not a final AAA sculpt.

bpy.ops.object.select_all(action="SELECT")
bpy.ops.object.delete(use_global=False)
random.seed(21)

def material(name, color, metallic=0.0, roughness=0.4):
    m=bpy.data.materials.new(name); m.diffuse_color=(*color,1); m.use_nodes=True
    p=m.node_tree.nodes.get("Principled BSDF")
    p.inputs["Base Color"].default_value=(*color,1)
    p.inputs["Metallic"].default_value=metallic
    p.inputs["Roughness"].default_value=roughness
    return m

ivory=material("MB Porcelain | aged ivory",(0.72,.66,.54),.05,.28)
fabric=material("MB Satin | warm ivory",(.78,.69,.58),.05,.34)
lace=material("MB Lace | ivory",(.88,.82,.72),0,.58)
skin=material("MB Skin | warm",(.62,.37,.26),0,.42)
hair=material("MB Hair | honey blonde",(.34,.19,.075),0,.3)
gold=material("MB Jewelry | antique gold",(.48,.29,.09),.75,.24)
dark=material("MB Mask | eye cavity",(.012,.009,.008),0,.25)
crack=material("MB Mask | fissure",(.12,.095,.075),0,.8)

def sphere(name, loc, scale, mat, rot=None):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=48, ring_count=24, location=loc)
    o=bpy.context.object; o.name=name; o.scale=scale
    if rot: o.rotation_euler=rot
    bpy.ops.object.transform_apply(location=False,rotation=False,scale=True)
    o.data.materials.append(mat)
    for f in o.data.polygons: f.use_smooth=True
    return o

def tube(name, points, radius, mat):
    c=bpy.data.curves.new(name,"CURVE"); c.dimensions="3D"; c.bevel_depth=radius; c.bevel_resolution=4
    s=c.splines.new("BEZIER"); s.bezier_points.add(len(points)-1)
    for b,p in zip(s.bezier_points,points):
        b.co=p; b.handle_left_type="AUTO"; b.handle_right_type="AUTO"
    o=bpy.data.objects.new(name,c); bpy.context.collection.objects.link(o); o.data.materials.append(mat)
    return o

# Body masses (visual base to refine/sculpt and retopologize)
sphere("MB Body Pelvis",(0,0,1.0),(.27,.17,.25),skin)
sphere("MB Body Torso",(0,0,1.43),(.28,.17,.43),skin)
sphere("MB Body Neck",(0,-.005,1.82),(.105,.11,.17),skin)
sphere("MB Body Head",(0,-.015,2.03),(.19,.17,.25),skin)
for side in (-1,1):
    sphere("MB Shoulder",(side*.29,0,1.67),(.13,.14,.15),skin)
    sphere("MB Upper Arm",(side*.39,-.005,1.48),(.095,.10,.25),skin,(0,side*-.18,0))
    sphere("MB Elbow",(side*.43,-.015,1.26),(.085,.09,.09),skin)
    sphere("MB Forearm",(side*.46,-.04,1.12),(.075,.08,.20),skin)
    sphere("MB Hand",(side*.47,-.08,.91),(.075,.045,.11),skin)
    sphere("MB Thigh",(side*.15,0,.69),(.14,.15,.36),skin)
    sphere("MB Shin",(side*.15,-.015,.29),(.095,.105,.29),skin)
    sphere("MB Foot",(side*.15,-.10,.08),(.105,.19,.075),skin)

# Porcelain rabbit mask, eye recesses, ears and hand-laid fissures
sphere("MB Mask Porcelain Shell",(0,-.18,2.055),(.205,.075,.245),ivory)
for side in (-1,1):
    sphere("MB Mask Eye Opening",(side*.09,-.245,2.08),(.061,.018,.095),dark, (0,side*.22,0))
    sphere("MB Mask Ear",(side*.105,-.17,2.39),(.075,.055,.29),ivory,(0,side*.20,0))
    sphere("MB Mask Ear Inner",(side*.105,-.218,2.39),(.039,.012,.225),
           material("MB Ear Inner Rose",(.34,.20,.17),0,.65),(0,side*.20,0))
for i,pts in enumerate([
 [(-.12,-.245,2.23),(-.08,-.25,2.17),(-.11,-.252,2.11),(-.07,-.253,2.04)],
 [(.13,-.245,2.20),(.09,-.254,2.14),(.12,-.254,2.08),(.08,-.25,2.00)],
 [(-.02,-.255,2.27),(.015,-.257,2.19),(-.005,-.258,2.13)]
]): tube("MB Mask Crack %02d"%i,pts,.0035,crack)

# Corset and seams
sphere("MB Costume Corset",(0,-.012,1.47),(.295,.185,.31),fabric)
for x in (-.19,-.095,0,.095,.19):
    tube("MB Corset Boning",[(x,-.184,1.68),(x*.82,-.20,1.48),(x*.70,-.17,1.29)],.006,gold)

# Layered skirt mesh
def skirt(name, top, bottom, rtop, rbottom, mat):
    n=64; v=[]; f=[]
    for z,r in ((top,rtop),(bottom,rbottom)):
        for j in range(n):
            a=2*pi*j/n; v.append((r*cos(a),r*.72*sin(a),z))
    for j in range(n):
        k=(j+1)%n; f.append((j,k,n+k,n+j))
    me=bpy.data.meshes.new(name); me.from_pydata(v,[],f); me.materials.append(mat)
    ob=bpy.data.objects.new(name,me); bpy.context.collection.objects.link(ob)
    so=ob.modifiers.new("Fabric thickness","SOLIDIFY"); so.thickness=.012
    su=ob.modifiers.new("Soft fabric","SUBSURF"); su.levels=2
skirt("MB Costume Outer Skirt",1.22,.98,.24,.39,fabric)
skirt("MB Costume Lace Underskirt",1.20,.96,.245,.405,lace)

for side in (-1,1):
    for z,r in ((1.12,.085),(.45,.105)):
        pts=[(side*.15+r*cos(2*pi*j/32),-.01+r*.75*sin(2*pi*j/32),z) for j in range(33)]
        tube("MB Lace Band",pts,.009,lace)
    sphere("MB Lace Glove",(side*.45,-.045,1.13),(.082,.087,.19),lace)
    sphere("MB Earring",(side*.20,-.14,1.91),(.018,.018,.045),gold)
    sphere("MB Earring Drop",(side*.20,-.14,1.86),(.012,.012,.025),gold)
for side in (-1,1):
    sphere("MB Corset Bow Loop",(side*.045,-.205,1.68),(.055,.018,.035),fabric)
sphere("MB Corset Bow Knot",(0,-.22,1.68),(.025,.018,.025),gold)

# Hair mass and long wavy locks
sphere("MB Hair Main Mass",(0,.075,2.10),(.205,.19,.27),hair)
for side in (-1,1):
    for j in range(5):
        x=side*(.13+j*.012)
        tube("MB Hair Wavy Lock",[(x,.02,2.22),(x+side*.06,.07,2.03),
             (x+side*.04,.09,1.82),(x+side*.08,.02,1.68)],.025,hair)

# Stage, camera and cinematic lights
groundmat=material("MB Stage | charcoal",(.025,.035,.055),.15,.55)
bpy.ops.mesh.primitive_plane_add(size=200,location=(0,0,0))
bpy.context.object.name="MB Stage Ground"; bpy.context.object.data.materials.append(groundmat)
bpy.ops.object.camera_add(location=(3.4,-6.5,2.0)); cam=bpy.context.object
cam.name="MB Preview Camera"; target=Vector((0,0,1.25))
cam.rotation_euler=(target-cam.location).to_track_quat("-Z","Y").to_euler()
cam.data.lens=58; bpy.context.scene.camera=cam
def area(name,loc,power,color,size,target):
    bpy.ops.object.light_add(type="AREA",location=loc); l=bpy.context.object
    l.name=name; l.data.energy=power; l.data.color=color; l.data.shape="DISK"; l.data.size=size
    l.rotation_euler=(Vector(target)-l.location).to_track_quat("-Z","Y").to_euler()
area("MB Key Light",(2,-4,5),850,(.72,.82,1),4,(0,0,1.3))
area("MB Warm Rim",(-3,1,3.5),1100,(1,.48,.25),3,(0,0,1.4))
area("MB Fill",(0,-3,1.5),250,(1,.82,.66),2,(0,0,1.4))

scene=bpy.context.scene; scene.render.engine="CYCLES"; scene.cycles.samples=48
scene.render.resolution_x=1200; scene.render.resolution_y=1600
scene.render.image_settings.file_format="PNG"; scene.render.filepath="//MissBunny_preview.png"
bpy.ops.wm.save_as_mainfile(filepath=bpy.path.abspath("//MissBunny_visual_foundation.blend"))
print("Miss Bunny visual foundation generated.")
