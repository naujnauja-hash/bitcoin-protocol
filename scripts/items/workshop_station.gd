extends Node3D
## Estación del Arsenal (GDD §3J): "workshop" ensambla FRANKENSTEIN con
## los 5 componentes; "processor" convierte la basura recogida en
## SCRAP FUEL. La lógica vive en frankenstein.gd; la estación solo es
## el punto físico donde el nivel la aplica con E.

@export var station_id := ""
@export var station_kind := "workshop"  ## "workshop" | "processor"
@export var display_name := ""
