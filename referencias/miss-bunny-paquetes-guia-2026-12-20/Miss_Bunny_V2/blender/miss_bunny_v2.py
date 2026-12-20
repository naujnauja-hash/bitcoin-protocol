# MISS BUNNY V2 — Blender 4.x procedural character builder
# Creates a more refined editable character base, mask, costume, hair,
# procedural materials, a humanoid armature, camera and lighting.
# Run from Blender's Scripting workspace. Save a copy before running.
import bpy, math, random
from mathutils import Vector
from math import sin, cos, pi
random.seed(33)

# ---------- CLEAN SCENE ----------
bpy.ops.object.select_all(action='SELECT')
bpy.ops.object.delete(use_global=False)
for d in bpy.data.materials:
    if d.users == 0: bpy.data.materials.remove(d)

def principled(name, color, rough=.4, metal=0.0, subsurface=0.0):
    m=bpy.data.materials.new(name); m.diffuse_color=(*color,1); m.use_nodes=True
    n=m.node_tree.nodes; p=n.get("Principled BSDF")
    p.inputs["Base Color"].default_value=(*color,1)
    p.inputs["Roughness"].default_value=rough
    p.inputs["Metallic"].default_value=metal
    if "Subsurface Weight" in p.inputs: p.inputs["Subsurface Weight"].default_value=subsurface
    return m

skin=principled("MB2 | Skin | warm porcelain undertone",(.56,.31,.23),.38,0,.12)
ivory=principled("MB2 | Mask | aged ivory porcelain",(.76,.70,.59),.25,.04)
fabric=principled("MB2 | Corset | champagne satin",(.72,.62,.49),.31,.08)
skirtmat=principled("MB2 | Skirt | ivory silk",(.78,.70,.60),.30,.03)
lace=principled("MB2 | Lace | woven ivory",(.88,.82,.73),.55)
hairmat=principled("MB2 | Hair | warm blonde",(.42,.25,.105),.30)
gold=principled("MB2 | Hardware | antique gold",(.48,.29,.09),.23,.78)
dark=principled("MB2 | Mask eye void",(.008,.006,.006),.18)
rose=principled("MB2 | Ear inset",(.35,.20,.17),.55)

def smooth(o):
    if o.type=='MESH':
        for p in o.data.polygons: p.use_smooth=True
    return o

def mesh_obj(name, verts, faces, material, sub=1, solid=0):
    me=bpy.data.meshes.new(name+"_Mesh"); me.from_pydata(verts,[],faces); me.materials.append(material); me.update()
    ob=bpy.data.objects.new(name,me); bpy.context.collection.objects.link(ob); smooth(ob)
    if solid:
        mod=ob.modifiers.new("Fabric / shell thickness","SOLIDIFY"); mod.thickness=solid
    if sub:
        mod=ob.modifiers.new("Surface refinement","SUBSURF"); mod.levels=sub
    return ob

def uv(name, loc, scale, material, rot=(0,0,0)):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=48,ring_count=24,location=loc)
    o=bpy.context.object; o.name=name; o.scale=scale; o.rotation_euler=rot
    bpy.ops.object.transform_apply(location=False,rotation=False,scale=True)
    o.data.materials.append(material); return smooth(o)

def tube(name, pts, radius, material, resolution=4):
    c=bpy.data.curves.new(name,"CURVE"); c.dimensions="3D"; c.bevel_depth=radius; c.bevel_resolution=resolution
    s=c.splines.new("BEZIER"); s.bezier_points.add(len(pts)-1)
    for b,p in zip(s.bezier_points,pts):
        b.co=p; b.handle_left_type="AUTO"; b.handle_right_type="AUTO"
    o=bpy.data.objects.new(name,c); bpy.context.collection.objects.link(o); o.data.materials.append(material)
    return o

def ring_body(name, rings, material, n=48, sub=2):
    # rings: z, radius_x, radius_y, center_y
    v=[]; f=[]
    for z,rx,ry,cy in rings:
        for j in range(n):
            a=2*pi*j/n
            v.append((rx*cos(a),cy+ry*sin(a),z))
    for i in range(len(rings)-1):
        for j in range(n):
            a=i*n+j; b=i*n+(j+1)%n
            f.append((a,b,b+n,a+n))
    f.append(tuple(range(n-1,-1,-1)))
    f.append(tuple((len(rings)-1)*n+j for j in range(n)))
    return mesh_obj(name,v,f,material,sub,0)

def limb(name, a, b, r1, r2, material, sides=24):
    A=Vector(a); B=Vector(b); axis=(B-A).normalized()
    u=axis.cross(Vector((0,1,0)))
    if u.length<.01: u=axis.cross(Vector((1,0,0)))
    u.normalize(); v=axis.cross(u).normalized()
    verts=[]; faces=[]
    for t,r in ((0,r1),(.12,r1*.98),(.5,(r1+r2)*.5),(.88,r2), (1,r2*.9)):
        center=A.lerp(B,t)
        for j in range(sides):
            q=2*pi*j/sides
            p=center+r*(u*cos(q)+v*sin(q)); verts.append(tuple(p))
    for k in range(4):
        for j in range(sides):
            x=k*sides+j; y=k*sides+(j+1)%sides
            faces.append((x,y,y+sides,x+sides))
    return mesh_obj(name,verts,faces,material,2,0)

# ---------- ANATOMY BASE ----------
# Refined continuous torso silhouette using lofted cross-sections.
torso=ring_body("MB2_BODY_Torso",[
 (1.20,.19,.14,.015),(1.30,.235,.155,.01),(1.43,.265,.16,0),
 (1.57,.29,.17,0),(1.68,.255,.15,0),(1.77,.15,.12,0),
 (1.84,.105,.10,0)],skin)
pelvis=ring_body("MB2_BODY_Pelvis",[
 (.91,.20,.15,0),(1.00,.255,.17,0),(1.12,.27,.17,0),(1.23,.23,.15,0)],skin)
neck=ring_body("MB2_BODY_Neck",[(1.77,.09,.09,0),(1.91,.085,.085,0)],skin)
head=uv("MB2_BODY_Head",(0,-.015,2.04),(.17,.155,.225),skin)
# Facial structure visible below mask
uv("MB2_FACE_Jaw",(0,-.055,1.91),(.13,.12,.105),skin)
uv("MB2_FACE_Nose",(0,-.166,1.99),(.027,.025,.018),skin)
for side in (-1,1):
    uv("MB2_FACE_Cheek",(side*.105,-.105,1.99),(.055,.05,.06),skin)
    # arms and hands
    limb("MB2_BODY_UpperArm",(side*.25,0,1.68),(side*.40,-.015,1.39),.085,.068,skin)
    uv("MB2_BODY_Elbow",(side*.40,-.015,1.39),(.07,.07,.07),skin)
    limb("MB2_BODY_Forearm",(side*.40,-.015,1.39),(side*.45,-.06,1.12),.066,.048,skin)
    uv("MB2_BODY_Hand",(side*.45,-.065,1.07),(.055,.035,.085),skin)
    # legs, slightly elegant tapered silhouette
    limb("MB2_BODY_Thigh",(side*.14,0,1.02),(side*.16,-.005,.58),.12,.095,skin)
    uv("MB2_BODY_Knee",(side*.16,-.005,.57),(.085,.09,.085),skin)
    limb("MB2_BODY_Calf",(side*.16,-.005,.56),(side*.16,-.02,.14),.085,.052,skin)
    uv("MB2_BODY_Foot",(side*.16,-.105,.09),(.075,.16,.065),skin)

# ---------- MASK SHELL / RABBIT EARS ----------
mask=uv("MB2_MASK_MainPorcelain",(0,-.158,2.045),(.188,.075,.225),ivory)
# tapered custom ears with front inset
def ear_mesh(name, side, material, width_scale=1.0, depth=.045, zbase=2.20):
    # tapered pointed ear profile in XZ plane
    outline=[(-.065,0),(-.082,.12),(-.075,.27),(-.045,.43),(0,.52),(.045,.43),(.075,.27),(.082,.12),(.065,0)]
    verts=[]
    for y in (-depth,depth):
        for x,z in outline:
            verts.append((side*.075+side*x*width_scale,y,zbase+z))
    n=len(outline); faces=[]
    faces.append(tuple(range(n))); faces.append(tuple(range(n,2*n)))
    for i in range(n): faces.append((i,(i+1)%n,(i+1)%n+n,i+n))
    ob=mesh_obj(name,verts,faces,material,2,.012)
    return ob
for side in (-1,1):
    ear_mesh("MB2_MASK_Ear",side,ivory,1,.05)
    # inner ear inset elongated tapered capsule
    uv("MB2_MASK_EarInset",(side*.075,-.212,2.43),(.034,.012,.17),rose,(0,side*.08,0))
    uv("MB2_MASK_EyeShadow",(side*.082,-.226,2.065),(.052,.014,.078),dark,(0,side*.18,0))
# Mask crack network, irregular and branching
crack_paths=[
 [(-.13,-.218,2.20),(-.10,-.231,2.15),(-.12,-.235,2.10),(-.08,-.236,2.04)],
 [(-.10,-.235,2.15),(-.055,-.238,2.13),(-.035,-.238,2.09)],
 [(.13,-.218,2.19),(.095,-.232,2.14),(.12,-.235,2.08),(.075,-.235,2.00)],
 [(.095,-.232,2.14),(.045,-.238,2.15),(.02,-.238,2.11)],
 [(-.015,-.232,2.25),(.015,-.238,2.18),(-.005,-.239,2.13)]
]
for i,p in enumerate(crack_paths): tube("MB2_MASK_Crack_%02d"%i,p,.0028,dark,2)

# ---------- CORSET ----------
corset=ring_body("MB2_COSTUME_Corset",[
 (1.25,.235,.165,-.005),(1.32,.25,.17,-.005),(1.43,.285,.18,-.005),
 (1.56,.30,.175,-.005),(1.67,.26,.155,-.005),(1.72,.22,.13,-.005)],fabric)
# Corset front boning and seam piping
for x in (-.19,-.14,-.07,0,.07,.14,.19):
    tube("MB2_COSTUME_Boning",[(x,-.174,1.67),(x*.92,-.195,1.48),(x*.75,-.17,1.29)],.0045,gold,2)
# Shoulder straps, bow and waist belt
for side in (-1,1):
    tube("MB2_COSTUME_ShoulderStrap",[(side*.18,-.10,1.64),(side*.23,-.09,1.76),(side*.30,-.02,1.69)],.014,fabric)
    tube("MB2_COSTUME_SideStrap",[(side*.22,-.04,1.48),(side*.27,-.02,1.35),(side*.25,0,1.25)],.012,gold,2)
for side in (-1,1):
    uv("MB2_COSTUME_BowLoop",(side*.045,-.192,1.68),(.052,.014,.032),fabric)
uv("MB2_COSTUME_BowKnot",(0,-.205,1.68),(.022,.014,.022),gold)

# Pleated skirt, asymmetric drape panel
def skirt_mesh():
    n=96; rings=[(1.28,.235,.17),(1.18,.27,.19),(.98,.39,.27)]
    verts=[]; faces=[]
    for ri,(z,rx,ry) in enumerate(rings):
        for j in range(n):
            a=2*pi*j/n
            pleat=1.0 + (0.055 if ri else .018)*cos(12*a)
            verts.append((rx*cos(a)*pleat,ry*sin(a)*pleat,z))
    for k in range(len(rings)-1):
        for j in range(n):
            a=k*n+j; b=k*n+(j+1)%n
            faces.append((a,b,b+n,a+n))
    ob=mesh_obj("MB2_COSTUME_PleatedSkirt",verts,faces,skirtmat,2,.012)
    # Lace hem
    pts=[]
    for j in range(97):
        a=2*pi*j/96; pts.append((.395*cos(a),.275*sin(a),.985))
    tube("MB2_COSTUME_LaceHem",pts,.012,lace,3)
skirt_mesh()
# Decorative drape panel on one hip
tube("MB2_COSTUME_DrapeEdge",[(-.20,-.10,1.25),(-.30,-.12,1.12),(-.34,-.08,1.00),(-.22,-.02,.96)],.018,fabric,4)

# Gloves, thigh lace bands, jewelry
for side in (-1,1):
    limb("MB2_COSTUME_Glove",(side*.40,-.015,1.39),(side*.45,-.06,1.12),.070,.052,lace)
    for z,rx,ry in ((.49,.105,.11),(1.12,.052,.06)):
        pts=[(side*.16+rx*cos(2*pi*j/48),-.01+ry*sin(2*pi*j/48),z) for j in range(49)]
        tube("MB2_COSTUME_LaceBand",pts,.008,lace,2)
    uv("MB2_JEWEL_Earring",(side*.18,-.16,1.91),(.014,.014,.035),gold)
    uv("MB2_JEWEL_Drop",(side*.18,-.16,1.87),(.009,.009,.022),gold)

# ---------- HAIR ----------
uv("MB2_HAIR_Cap",(0,.055,2.12),(.185,.17,.20),hair)
for side in (-1,1):
    for j in range(7):
        x=side*(.10+j*.009)
        tube("MB2_HAIR_LongWavyLock",[
          (x,.015,2.22),(x+side*.055,.065,2.08),
          (x+side*.075,.085,1.92),(x+side*.045,.07,1.76),
          (x+side*.09,.025,1.65)],.018+random.random()*.006,hair,4)
# front fringe strands
for i in range(5):
    x=-.10+i*.05
    tube("MB2_HAIR_FrontStrand",[(x,-.08,2.22),(x+.015,-.12,2.13),(x+.025,-.13,2.04)],.012,hair,3)

# ---------- ARMATURE ----------
arm_data=bpy.data.armatures.new("MB2_HumanoidRig")
arm=bpy.data.objects.new("MB2_RIG",arm_data); bpy.context.collection.objects.link(arm)
bpy.context.view_layer.objects.active=arm; arm.select_set(True)
bpy.ops.object.mode_set(mode='EDIT')
bones=[
 ("root",(0,0,.05),(0,0,.95),None),
 ("pelvis",(0,0,.95),(0,0,1.15),"root"),
 ("spine",(0,0,1.15),(0,0,1.58),"pelvis"),
 ("chest",(0,0,1.58),(0,0,1.75),"spine"),
 ("neck",(0,0,1.75),(0,0,1.91),"chest"),
 ("head",(0,0,1.91),(0,0,2.20),"neck"),
 ("upper_arm.L",(0,0,1.68),(-.40,0,1.39),"chest"),
 ("forearm.L",(-.40,0,1.39),(-.45,-.05,1.12),"upper_arm.L"),
 ("hand.L",(-.45,-.05,1.12),(-.45,-.06,1.02),"forearm.L"),
 ("upper_arm.R",(0,0,1.68),(.40,0,1.39),"chest"),
 ("forearm.R",(.40,0,1.39),(.45,-.05,1.12),"upper_arm.R"),
 ("hand.R",(.45,-.05,1.12),(.45,-.06,1.02),"forearm.R"),
 ("thigh.L",(-.14,0,1.0),(-.16,0,.57),"pelvis"),
 ("shin.L",(-.16,0,.57),(-.16,-.02,.14),"thigh.L"),
 ("foot.L",(-.16,-.02,.14),(-.16,-.18,.08),"shin.L"),
 ("thigh.R",(.14,0,1.0),(.16,0,.57),"pelvis"),
 ("shin.R",(.16,0,.57),(.16,-.02,.14),"thigh.R"),
 ("foot.R",(.16,-.02,.14),(.16,-.18,.08),"shin.R")
]
for name,h,t,parent in bones:
    b=arm_data.edit_bones.new(name); b.head=h; b.tail=t
    if parent: b.parent=arm_data.edit_bones.get(parent)
bpy.ops.object.mode_set(mode='OBJECT')
arm.show_in_front=True; arm.display_type='WIRE'

# Assign simple proximity weights to meshes to make the base poseable.
# Each mesh gets groups based on nearest bone segment.
def seg_dist(p,a,b):
    ab=b-a
    if ab.length_squared==0: return (p-a).length
    t=max(0,min(1,(p-a).dot(ab)/ab.length_squared))
    return (p-(a+t*ab)).length
bone_segments={}
for name,h,t,parent in bones:
    bone_segments[name]=(Vector(h),Vector(t))
for ob in list(bpy.context.scene.objects):
    if ob.type!='MESH' or ob==arm: continue
    # Keep stage objects out of the rig.
    if ob.name.startswith("MB2_STAGE"): continue
    groups={n:ob.vertex_groups.new(name=n) for n in bone_segments}
    for vert in ob.data.vertices:
        p=ob.matrix_world @ vert.co
        ds=sorted((seg_dist(p,a,b),n) for n,(a,b) in bone_segments.items())[:2]
        weights=[1.0/(d+.04) for d,n in ds]; total=sum(weights)
        for (d,n),w in zip(ds,weights):
            groups[n].add([vert.index],w/total,'REPLACE')
    mod=ob.modifiers.new("MB2 Armature","ARMATURE"); mod.object=arm
    ob.parent=arm

# ---------- STAGE / CAMERA ----------
stage=principled("MB2 | Stage charcoal",(.018,.026,.045),.25,.5)
bpy.ops.mesh.primitive_plane_add(size=200,location=(0,0,0))
floor=bpy.context.object; floor.name="MB2_STAGE_Floor"; floor.data.materials.append(stage)
bpy.ops.object.camera_add(location=(2.8,-6.2,2.05)); camera=bpy.context.object
camera.name="MB2_STAGE_Camera"; target=Vector((0,0,1.15))
camera.rotation_euler=(target-camera.location).to_track_quat("-Z","Y").to_euler()
camera.data.lens=58; bpy.context.scene.camera=camera
def area(name,loc,power,color,size,target):
    bpy.ops.object.light_add(type="AREA",location=loc); l=bpy.context.object
    l.name=name; l.data.energy=power; l.data.color=color; l.data.shape="DISK"; l.data.size=size
    l.rotation_euler=(Vector(target)-l.location).to_track_quat("-Z","Y").to_euler()
area("MB2_LIGHT_Key",(2,-4,4.5),950,(.68,.79,1),3.5,(0,0,1.35))
area("MB2_LIGHT_WarmRim",(-3,1,3.2),1200,(1,.43,.22),2.5,(0,0,1.4))
area("MB2_LIGHT_Fill",(0,-3,1.7),300,(1,.82,.68),2,(0,0,1.4))
scene=bpy.context.scene; scene.render.engine="CYCLES"; scene.cycles.samples=64
scene.render.resolution_x=1200; scene.render.resolution_y=1600
scene.render.resolution_percentage=100
scene.render.image_settings.file_format="PNG"; scene.render.filepath="//MissBunny_V2_preview.png"
scene.world.color=(.018,.018,.018)

# Group generated character assets into collection
collection=bpy.data.collections.new("MISS_BUNNY_V2_CHARACTER")
scene.collection.children.link(collection)
for ob in list(scene.objects):
    if ob.name.startswith("MB2_") and ob.name!="MB2_STAGE_Floor":
        for c in list(ob.users_collection): c.objects.unlink(ob)
        collection.objects.link(ob)

bpy.ops.wm.save_as_mainfile(filepath=bpy.path.abspath("//MissBunny_V2.blend"))
print("MISS BUNNY V2 generated. Refine sculpt, retopo, UV and textures for final production.")
