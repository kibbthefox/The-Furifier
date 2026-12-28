extends FileDialog

var image
var scale =[0,0,0,0]


func _on_upload_pressed() -> void:
	self.popup()


func _on_file_selected(path: String) -> void:
	image = ImageTexture.create_from_image(Image.load_from_file(path))
	if image != null:
		$"../Container/Photo".texture = image
		if image.get_width() >= image.get_height():
			scale = [image.get_height(),image.get_width(),1,0]
		else:
			scale = [image.get_width(),image.get_height(),0,1]
		$"../Container/Photo".scale = Vector2(540.0/scale[0],540.0/scale[0])
		$"../Offset".value = 0
		$"../Container/Photo".position = Vector2(280.0, 280.0)
		$"../Offset".max_value = floor(((540.0/scale[0])*scale[1] - 540.0)/2.0)
		$"../Offset".min_value = ceil(((540.0/scale[0])*scale[1] - 540.0)/-2.0)


func _on_offset_value_changed(value: float) -> void:
	$"../Container/Photo".position = Vector2(value * scale[2] + 280.0,value * scale[3] + 280.0)
