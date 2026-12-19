extends Node
## Captura del menú principal (Fase 1.5, Tarea 7, paso 1): carga la
## escena del menú y guarda una imagen del viewport para compararla
## con la imagen oficial aprobada (assets/ui/menu-principal-oficial.png).
## Uso (con render real, p. ej. bajo xvfb):
##   godot --path . res://tools/capture_menu.tscn -- <ruta_salida.png>

var _out := "/tmp/bp_menu.png"


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_out = args[0]
	var menu: Node = load("res://scenes/main/main.tscn").instantiate()
	add_child(menu)
	for i in 30:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var err := img.save_png(_out)
	print("CAPTURE ", _out, " err=", err, " size=", img.get_size())
	get_tree().quit()
