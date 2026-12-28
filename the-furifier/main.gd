extends Node2D

# Left side image code
func _on_download_pressed() -> void:
	get_viewport().get_texture().get_image().get_region(Rect2(36,36,540,540)).save_png("res://Downloads/pfp_"+str(DirAccess.get_files_at("res://Downloads/").size())+".png")
