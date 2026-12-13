extends Control

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("uid://bpglkvxcgxpra")

func _on_volume_h_slider_value_changed(value: float) -> void:
	GameState.volume = value
	var db_value = linear_to_db(value)
	var bus_index = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus_index, db_value)
