extends Control


func _ready() -> void:
	
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func _process(delta: float) -> void:
	
	$custom_cursor.global_position = get_global_mouse_position()


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://table/table.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
