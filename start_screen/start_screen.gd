extends Control

var explosion_clicks: int = 0

func _ready() -> void:
	SFX.play(SFX.Id.SPACE, true)

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("uid://bpglkvxcgxpra")

func _on_volume_h_slider_value_changed(value: float) -> void:
	GameState.volume = value
	var db_value = linear_to_db(value)
	var bus_index = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus_index, db_value)


func _on_explosion_button_pressed() -> void:
	SFX.play_random([SFX.Id.EXPLOSION1, SFX.Id.EXPLOSION2, SFX.Id.EXPLOSION3, SFX.Id.EXPLOSION4, SFX.Id.EXPLOSION5, SFX.Id.EXPLOSION6, SFX.Id.EXPLOSION7, SFX.Id.FUN_EXPLOSION])
	explosion_clicks += 1
	if explosion_clicks >= 100:
		SFX.play(SFX.Id.YAY)
		get_tree().change_scene_to_file("res://win_screen/win_screen.tscn")
